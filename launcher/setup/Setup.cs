using System;
using System.Diagnostics;
using System.IO;
using System.IO.Compression;
using System.Net;
using System.Reflection;
using System.Security.Cryptography;
using System.Windows.Forms;

internal static class Setup
{
    private const string Product = "Nightmare Cobblemon Beta";
    private const string NodeUrl = "https://nodejs.org/dist/v24.19.0/win-x64/node.exe";
    private const string NodeHash = "3602f2bb1a10f2cbab4c36886218a33c1ab3db87290e73b033c46c77147d0237";
    private const string Icon = "Nightmare Decidueye - Retrato.ico";

    [STAThread]
    public static int Main(string[] args)
    {
        bool test = args.Length == 2 && args[0] == "--test-dir";
        if (args.Length != 0 && !test) return 2;
        try
        {
            if (!Environment.Is64BitOperatingSystem)
                throw new InvalidOperationException("O instalador beta exige Windows de 64 bits.");

            string root = test ? Path.GetFullPath(args[1]) : Path.Combine(
                Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), Product);
            if (!test && MessageBox.Show("Instalar o Nightmare Cobblemon neste PC? O modpack começa a baixar ao abrir o launcher.",
                Product, MessageBoxButtons.OKCancel, MessageBoxIcon.Question) != DialogResult.OK) return 0;

            string launcher = Install(root);
            string shortcuts = test ? root : Environment.GetFolderPath(Environment.SpecialFolder.Programs);
            AddShortcut(shortcuts, launcher);
            if (!test) Process.Start(new ProcessStartInfo(Path.Combine(launcher, "Abrir Launcher.cmd")) {
                WorkingDirectory = launcher, UseShellExecute = true, WindowStyle = ProcessWindowStyle.Hidden
            });
            return 0;
        }
        catch (Exception exception)
        {
            if (test) Console.Error.WriteLine(exception.Message);
            else MessageBox.Show(exception.Message, Product, MessageBoxButtons.OK, MessageBoxIcon.Error);
            return 1;
        }
    }

    private static string Install(string root)
    {
        Directory.CreateDirectory(root);
        string launcher = Path.Combine(root, "Launcher");
        string staging = Path.Combine(root, ".setup-" + Guid.NewGuid().ToString("N"));
        string previous = staging + "-anterior";
        Directory.CreateDirectory(staging);
        try
        {
            using (Stream payload = Assembly.GetExecutingAssembly().GetManifestResourceStream("launcher.zip"))
            using (var zip = new ZipArchive(payload, ZipArchiveMode.Read))
            {
                foreach (ZipArchiveEntry entry in zip.Entries)
                {
                    if (entry.FullName != Path.GetFileName(entry.FullName) || entry.FullName.Length == 0)
                        throw new InvalidDataException("Arquivo inesperado no instalador.");
                    entry.ExtractToFile(Path.Combine(staging, entry.FullName));
                }
            }
            PrepareNode(staging, launcher);
            if (Directory.Exists(launcher)) Directory.Move(launcher, previous);
            try { Directory.Move(staging, launcher); }
            catch
            {
                if (Directory.Exists(previous)) Directory.Move(previous, launcher);
                throw;
            }
            if (Directory.Exists(previous))
            {
                try { Directory.Delete(previous, true); }
                catch (IOException) { }
                catch (UnauthorizedAccessException) { }
            }
            return launcher;
        }
        finally
        {
            if (Directory.Exists(staging)) Directory.Delete(staging, true);
        }
    }

    private static void PrepareNode(string staging, string launcher)
    {
        string bin = Path.Combine(staging, "bin");
        Directory.CreateDirectory(bin);
        string node = Path.Combine(bin, "node.exe");
        string[] candidates = {
            Path.Combine(launcher, "bin", "node.exe"),
            Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFiles), "nodejs", "node.exe")
        };
        foreach (string candidate in candidates)
        {
            if (!File.Exists(candidate) || !MatchesNode(candidate)) continue;
            File.Copy(candidate, node);
            return;
        }
        ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
        using (var client = new WebClient()) client.DownloadFile(NodeUrl, node);
        if (!MatchesNode(node)) throw new InvalidDataException("A verificação SHA-256 do Node.js falhou.");
    }

    private static bool MatchesNode(string path)
    {
        using (var sha = SHA256.Create())
        using (Stream stream = File.OpenRead(path))
        {
            string hash = BitConverter.ToString(sha.ComputeHash(stream)).Replace("-", "");
            return String.Equals(hash, NodeHash, StringComparison.OrdinalIgnoreCase);
        }
    }

    private static void AddShortcut(string directory, string launcher)
    {
        Directory.CreateDirectory(directory);
        Type shellType = Type.GetTypeFromProgID("WScript.Shell", true);
        dynamic shell = Activator.CreateInstance(shellType);
        dynamic shortcut = shell.CreateShortcut(Path.Combine(directory, Product + ".lnk"));
        shortcut.TargetPath = Path.Combine(Environment.SystemDirectory, @"WindowsPowerShell\v1.0\powershell.exe");
        shortcut.Arguments = "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -STA -File " + (char)34 +
            Path.Combine(launcher, "Launcher.ps1") + (char)34;
        shortcut.WorkingDirectory = launcher;
        shortcut.IconLocation = Path.Combine(launcher, Icon) + ",0";
        shortcut.Description = Product;
        shortcut.Save();
    }
}
