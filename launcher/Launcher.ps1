param([switch]$ValidateLayout)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase

[xml]$layout = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="Nightmare Cobblemon Elite Group" Width="1120" Height="700" MinWidth="900" MinHeight="610"
        WindowStartupLocation="CenterScreen" Background="#100C18" Foreground="#F4EDE0"
        FontFamily="Segoe UI" UseLayoutRounding="True" SnapsToDevicePixels="True">
  <Window.Resources>
    <Style TargetType="Button">
      <Setter Property="FontSize" Value="15"/>
      <Setter Property="FontWeight" Value="SemiBold"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Foreground" Value="#F4EDE0"/>
      <Setter Property="Background" Value="#291C44"/>
      <Setter Property="BorderBrush" Value="#7155A3"/>
      <Setter Property="BorderThickness" Value="2"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border x:Name="Surface" Background="{TemplateBinding Background}"
                    BorderBrush="{TemplateBinding BorderBrush}" BorderThickness="{TemplateBinding BorderThickness}"
                    Padding="{TemplateBinding Padding}" CornerRadius="6">
              <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True"><Setter TargetName="Surface" Property="Opacity" Value=".82"/></Trigger>
              <Trigger Property="IsKeyboardFocused" Value="True"><Setter TargetName="Surface" Property="BorderBrush" Value="#E0C9FF"/><Setter TargetName="Surface" Property="BorderThickness" Value="2"/></Trigger>
              <Trigger Property="IsEnabled" Value="False"><Setter TargetName="Surface" Property="Opacity" Value=".47"/></Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>
    <Style TargetType="RadioButton">
      <Setter Property="Foreground" Value="#F2EDDE"/>
      <Setter Property="FontSize" Value="15"/>
      <Setter Property="FontWeight" Value="SemiBold"/>
      <Setter Property="Padding" Value="10,8"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="RadioButton">
            <Border x:Name="Mark" Background="#15101F" BorderBrush="#49365D" BorderThickness="1"
                    CornerRadius="5" Padding="{TemplateBinding Padding}">
              <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center" RecognizesAccessKey="True"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsChecked" Value="True">
                <Setter TargetName="Mark" Property="Background" Value="#392452"/>
                <Setter TargetName="Mark" Property="BorderBrush" Value="#A180CE"/>
              </Trigger>
              <Trigger Property="IsMouseOver" Value="True"><Setter TargetName="Mark" Property="BorderBrush" Value="#BEA1E2"/></Trigger>
              <Trigger Property="IsKeyboardFocused" Value="True"><Setter TargetName="Mark" Property="BorderBrush" Value="#F3E8FF"/></Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>
  </Window.Resources>
  <Grid Background="#100C18">
    <Grid.ColumnDefinitions>
      <ColumnDefinition Width="2*" MinWidth="360" MaxWidth="540"/>
      <ColumnDefinition Width="3*"/>
    </Grid.ColumnDefinitions>
    <Grid Grid.Column="1" ClipToBounds="True">
      <Grid.Background>
        <RadialGradientBrush Center=".65,.5" GradientOrigin=".65,.5" RadiusX=".8" RadiusY=".7">
          <GradientStop Color="#322052" Offset="0"/>
          <GradientStop Color="#130D23" Offset="1"/>
        </RadialGradientBrush>
      </Grid.Background>
      <Image x:Name="Artwork" Stretch="Uniform" HorizontalAlignment="Center" VerticalAlignment="Center"
             RenderOptions.BitmapScalingMode="HighQuality" IsHitTestVisible="False">
        <Image.OpacityMask>
          <LinearGradientBrush StartPoint="0,0" EndPoint="0,1">
            <GradientStop Offset="0" Color="#00FFFFFF"/>
            <GradientStop Offset=".08" Color="#FFFFFFFF"/>
            <GradientStop Offset=".92" Color="#FFFFFFFF"/>
            <GradientStop Offset="1" Color="#00FFFFFF"/>
          </LinearGradientBrush>
        </Image.OpacityMask>
      </Image>
      <Rectangle IsHitTestVisible="False">
        <Rectangle.Fill>
          <LinearGradientBrush StartPoint="0,0.5" EndPoint="1,0.5">
            <GradientStop Color="#CF100C18" Offset="0"/>
            <GradientStop Color="#18100C18" Offset=".22"/>
            <GradientStop Color="#00100C18" Offset=".5"/>
          </LinearGradientBrush>
        </Rectangle.Fill>
      </Rectangle>
    </Grid>
    <Border BorderBrush="#423054" BorderThickness="0,0,1,0">
      <Grid Margin="32,34,32,24" MaxWidth="430">
        <Grid.RowDefinitions>
          <RowDefinition Height="Auto"/>
          <RowDefinition Height="*"/>
          <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>
        <StackPanel>
          <TextBlock Text="NIGHTMARE" FontFamily="Garamond" FontWeight="Bold" FontSize="44" Foreground="#FBF0E7"/>
          <TextBlock Text="COBBLEMON ELITE GROUP" FontFamily="Garamond" FontWeight="Bold" FontSize="20" Foreground="#D9BBF8" Margin="1,-3,0,0"/>
        </StackPanel>
        <Border Grid.Row="1" VerticalAlignment="Top" MaxHeight="325" Margin="0,25,0,12" Background="#181124"
                BorderBrush="#48365B" BorderThickness="1" CornerRadius="7" Padding="16,13">
          <Grid>
            <Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition Height="*"/></Grid.RowDefinitions>
            <TextBlock Text="Notas da versão" Foreground="#EFE4FC" FontSize="16" FontWeight="SemiBold" Margin="0,0,0,7"/>
            <ScrollViewer x:Name="PatchNotesScroll" Grid.Row="1" VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled">
              <TextBlock x:Name="PatchNotes" Foreground="#CCBDD9" TextWrapping="Wrap" LineHeight="21" FontSize="14"/>
            </ScrollViewer>
          </Grid>
        </Border>
        <StackPanel Grid.Row="2" Margin="0,0,0,28">
          <Border Background="#1A1226" BorderBrush="#5C4873" BorderThickness="1" CornerRadius="8" Padding="15,14">
          <StackPanel>
            <Grid Margin="0,0,0,12">
              <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="8"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
              <RadioButton x:Name="Offline" IsChecked="True" GroupName="Account" AutomationProperties.Name="Perfil offline">
                <StackPanel Orientation="Horizontal">
                  <Path Width="14" Height="14" Margin="0,0,7,0" Stretch="Uniform" Stroke="#EFE5FB" StrokeThickness="1.5"
                        VerticalAlignment="Center" Data="M 3,4 L 1,4 1,13 10,13 M 4,1 L 13,1 13,10 4,10 Z M 6,5.5 L 11,5.5 M 8.5,3 L 8.5,8"/>
                  <TextBlock Text="Perfil offline" VerticalAlignment="Center"/>
                </StackPanel>
              </RadioButton>
              <RadioButton x:Name="Microsoft" Grid.Column="2" GroupName="Account" AutomationProperties.Name="Microsoft">
                <StackPanel Orientation="Horizontal">
                  <UniformGrid Width="14" Height="14" Rows="2" Columns="2" Margin="0,0,7,0" VerticalAlignment="Center">
                    <Rectangle Fill="#F25022" Margin="0,0,1,1"/><Rectangle Fill="#7FBA00" Margin="0,0,0,1"/>
                    <Rectangle Fill="#00A4EF" Margin="0,0,1,0"/><Rectangle Fill="#FFB900"/>
                  </UniformGrid>
                  <TextBlock Text="Microsoft" VerticalAlignment="Center"/>
                </StackPanel>
              </RadioButton>
            </Grid>
            <Grid Height="63">
              <Grid.ColumnDefinitions><ColumnDefinition Width="56"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
              <Button x:Name="AvatarButton" Width="44" Height="44" HorizontalAlignment="Left" VerticalAlignment="Center"
                      ToolTip="Escolher skin do perfil offline" AutomationProperties.Name="Avatar do jogador">
                <Button.Template>
                  <ControlTemplate TargetType="Button">
                    <Grid>
                      <Ellipse Fill="#302340" Stroke="#70508F"/>
                      <TextBlock Text="&#xE77B;" FontFamily="Segoe MDL2 Assets" FontSize="22" Foreground="#E3CBF6"
                                 HorizontalAlignment="Center" VerticalAlignment="Center"/>
                      <Image x:Name="AvatarImage" RenderOptions.BitmapScalingMode="NearestNeighbor">
                        <Image.Clip><EllipseGeometry Center="22,22" RadiusX="21" RadiusY="21"/></Image.Clip>
                      </Image>
                    </Grid>
                    <ControlTemplate.Triggers>
                      <Trigger Property="IsKeyboardFocused" Value="True">
                        <Setter Property="Opacity" Value=".82"/>
                      </Trigger>
                    </ControlTemplate.Triggers>
                  </ControlTemplate>
                </Button.Template>
              </Button>
              <StackPanel x:Name="OfflineOptions" Grid.Column="1">
                <TextBlock Text="Nome do jogador" Foreground="#D0BDE4" FontSize="13" Margin="0,0,0,5"/>
                <TextBox x:Name="UserName" Height="36" MaxLength="16" Padding="9,0" FontSize="15" VerticalContentAlignment="Center"
                         Background="#10091C" Foreground="#F4EAFF" CaretBrush="#F4EAFF" BorderBrush="#7155A3" BorderThickness="1"/>
              </StackPanel>
              <StackPanel x:Name="MicrosoftOptions" Grid.Column="1" Visibility="Collapsed" VerticalAlignment="Center">
                <TextBlock x:Name="MicrosoftName" Foreground="#F5EAF9" FontSize="15" FontWeight="SemiBold" TextTrimming="CharacterEllipsis"/>
                <TextBlock x:Name="MicrosoftHint" TextWrapping="Wrap" Foreground="#DBC8EE" FontSize="13"
                           Text="Entre com sua conta pelo HMCL."/>
              </StackPanel>
            </Grid>
            <Grid Margin="0,5,0,0">
              <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="8"/><ColumnDefinition Width="90"/><ColumnDefinition Width="8"/><ColumnDefinition Width="42"/></Grid.ColumnDefinitions>
              <Button x:Name="Play" Content="Jogar" IsDefault="True" Height="45"
                      Background="#D8B9F6" Foreground="#211230" BorderBrush="#E8D1FB"/>
              <Button x:Name="Install" Grid.Column="2" Content="Verificar" Height="45" AutomationProperties.Name="Verificar ou reparar instalação"/>
              <Button x:Name="Settings" Grid.Column="4" Content="&#xE713;" FontFamily="Segoe MDL2 Assets" FontSize="18" Height="45"
                      ToolTip="Configurações" AutomationProperties.Name="Configurações"/>
            </Grid>
          </StackPanel>
          </Border>
          <ProgressBar x:Name="Progress" Height="3" Margin="0,9,0,0" Visibility="Hidden" IsIndeterminate="True" Foreground="#D0B3F2" Background="#2A1B43"/>
          <TextBlock x:Name="Status" Foreground="#DBCCE8" FontSize="13" MinHeight="31" Margin="1,4,0,0" TextWrapping="Wrap"/>
        </StackPanel>
      </Grid>
    </Border>
  </Grid>
</Window>
'@

$reader = [Xml.XmlNodeReader]::new($layout)
try { $window = [Windows.Markup.XamlReader]::Load($reader) } finally { $reader.Dispose() }
foreach ($name in 'Artwork','PatchNotes','Offline','Microsoft','OfflineOptions','MicrosoftOptions','MicrosoftName','MicrosoftHint','AvatarButton','Settings','UserName','Play','Install','Progress','Status') {
    Set-Variable -Name $name -Value $window.FindName($name)
}
$iconPath = Join-Path $PSScriptRoot 'Nightmare Decidueye - Retrato.ico'
$icon = [Windows.Media.Imaging.IconBitmapDecoder]::new(
    [uri]$iconPath, [Windows.Media.Imaging.BitmapCreateOptions]::None, [Windows.Media.Imaging.BitmapCacheOption]::OnLoad
)
$window.Icon = $icon.Frames[0]
$notesPath = Join-Path $PSScriptRoot 'Notas da Versao.txt'
if (Test-Path -LiteralPath $notesPath) {
    $PatchNotes.Text = [IO.File]::ReadAllText($notesPath).Trim()
}
$image = Join-Path $PSScriptRoot 'Decidueye - Arte do Launcher.png'
if (Test-Path -LiteralPath $image) {
    $bitmap = [Windows.Media.Imaging.BitmapImage]::new()
    $bitmap.BeginInit()
    $bitmap.CacheOption = [Windows.Media.Imaging.BitmapCacheOption]::OnLoad
    $bitmap.UriSource = [uri]$image
    $bitmap.EndInit()
    $Artwork.Source = $bitmap
}
if ($ValidateLayout) {
    if (!$Play -or !$Install -or !$Offline -or !$Microsoft -or !$UserName -or !$AvatarButton -or !$Settings -or !$Artwork.Source -or !$PatchNotes.Text -or !$window.Icon) {
        throw 'Controles, notas da versão, arte ou ícone da tela inicial ausentes.'
    }
    Write-Output 'Interface WPF validada.'
    exit 0
}

$bundledNode = Join-Path $PSScriptRoot 'bin\node.exe'
$isBeta = Test-Path -LiteralPath (Join-Path $PSScriptRoot 'beta.json')
$nodePath = if (Test-Path -LiteralPath $bundledNode) { $bundledNode } else { (Get-Command node.exe -ErrorAction SilentlyContinue).Source }
$enginePath = Join-Path $PSScriptRoot 'engine.mjs'
if ($isBeta -and !$env:NIGHTMARE_DATA) { $env:NIGHTMARE_DATA = Join-Path (Split-Path $PSScriptRoot -Parent) 'Jogo' }
$dataPath = if ($env:NIGHTMARE_DATA) { $env:NIGHTMARE_DATA } else { Join-Path $env:LOCALAPPDATA 'Nightmare Cobblemon' }
$profilePath = Join-Path $dataPath 'offline-profile.txt'
if (Test-Path -LiteralPath $profilePath) { $UserName.Text = (Get-Content -LiteralPath $profilePath -Raw).Trim() }
$preferencesPath = Join-Path $dataPath 'game-preferences.json'
$offlineSkins = Join-Path $dataPath 'offline-skins'
$normalBrush = $Status.Foreground
$errorBrush = [Windows.Media.BrushConverter]::new().ConvertFromString('#F3AC99')
$state = @{ Process = $null; Output = $null; ErrorOutput = $null }

function Write-LauncherFile([string]$Path, [byte[]]$Bytes) {
    $null = [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($Path))
    $temporary = "$Path.$([Guid]::NewGuid()).tmp"
    try {
        [IO.File]::WriteAllBytes($temporary, $Bytes)
        if ([IO.File]::Exists($Path)) {
            [IO.File]::Replace($temporary, $Path, [NullString]::Value)
        } else {
            [IO.File]::Move($temporary, $Path)
        }
    } finally {
        if ([IO.File]::Exists($temporary)) { [IO.File]::Delete($temporary) }
    }
}

function Get-SkinFace([string]$Path) {
    if (!$Path -or !(Test-Path -LiteralPath $Path -PathType Leaf)) { return }
    if ((Get-Item -LiteralPath $Path).Length -gt 1MB) { throw 'A skin PNG deve ter até 1 MB.' }
    $stream = [IO.File]::OpenRead($Path)
    try {
        $skin = [Windows.Media.Imaging.PngBitmapDecoder]::new($stream,
            [Windows.Media.Imaging.BitmapCreateOptions]::None,
            [Windows.Media.Imaging.BitmapCacheOption]::OnLoad).Frames[0]
    } finally { $stream.Dispose() }
    if ($skin.PixelWidth -ne 64 -or $skin.PixelHeight -notin 32,64) {
        throw 'Escolha uma skin PNG do Minecraft de 64 × 64 ou 64 × 32 pixels.'
    }
    $visual = [Windows.Media.DrawingVisual]::new()
    $drawing = $visual.RenderOpen()
    try {
        $destination = [Windows.Rect]::new(0,0,8,8)
        foreach ($left in 8,40) {
            $face = [Windows.Media.Imaging.CroppedBitmap]::new($skin,[Windows.Int32Rect]::new($left,8,8,8))
            $drawing.DrawImage($face,$destination)
        }
    } finally { $drawing.Close() }
    $avatar = [Windows.Media.Imaging.RenderTargetBitmap]::new(8,8,96,96,[Windows.Media.PixelFormats]::Pbgra32)
    $avatar.Render($visual)
    $avatar.Freeze()
    return $avatar
}

function Set-Avatar([string]$Path) {
    $null = $AvatarButton.ApplyTemplate()
    $image = $AvatarButton.Template.FindName('AvatarImage',$AvatarButton)
    if ($image) {
        $image.Source = $null
        try { $image.Source = Get-SkinFace $Path } catch { }
    }
}

function Set-OfflineAvatar {
    if (!$Offline.IsChecked) { return }
    $name = $UserName.Text.Trim()
    $path = if ($name -cmatch '^[A-Za-z0-9_]{3,16}$') { Join-Path $offlineSkins "$name.png" }
    Set-Avatar $path
}

function Show-GameSettings {
    $dialog = [Windows.Markup.XamlReader]::Parse(@'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="Configurações" Width="400" SizeToContent="Height" ResizeMode="NoResize"
        WindowStartupLocation="CenterOwner" Background="#181124" Foreground="#F5EAF9" FontFamily="Segoe UI">
  <Window.Resources>
    <Style TargetType="TextBox">
      <Setter Property="Background" Value="#10091C"/><Setter Property="Foreground" Value="#F5EAF9"/>
      <Setter Property="BorderBrush" Value="#795B9C"/><Setter Property="Padding" Value="8,4"/>
      <Setter Property="Margin" Value="0,5,0,10"/><Setter Property="MaxLength" Value="5"/>
    </Style>
    <Style TargetType="Button">
      <Setter Property="Padding" Value="14,6"/><Setter Property="Background" Value="#D8B9F6"/>
      <Setter Property="Foreground" Value="#211230"/><Setter Property="Margin" Value="8,0,0,0"/>
    </Style>
  </Window.Resources>
  <StackPanel Margin="22">
    <TextBlock Text="RAM do jogo" FontSize="17" FontWeight="SemiBold" Margin="0,0,0,8"/>
    <Grid>
      <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="12"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
      <StackPanel><TextBlock Text="Mínima (MiB)"/><TextBox x:Name="Minimum"/></StackPanel>
      <StackPanel Grid.Column="2"><TextBlock Text="Máxima (MiB)"/><TextBox x:Name="Maximum"/></StackPanel>
    </Grid>
    <TextBlock Text="Resolução do jogo" FontSize="17" FontWeight="SemiBold" Margin="0,12,0,8"/>
    <Grid>
      <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="12"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
      <StackPanel><TextBlock Text="Largura (px)"/><TextBox x:Name="GameWidth"/></StackPanel>
      <StackPanel Grid.Column="2"><TextBlock Text="Altura (px)"/><TextBox x:Name="GameHeight"/></StackPanel>
    </Grid>
    <TextBlock x:Name="Feedback" Foreground="#FAC2AE" TextWrapping="Wrap" Margin="0,2,0,12"/>
    <StackPanel Orientation="Horizontal" HorizontalAlignment="Right">
      <Button Content="Cancelar" IsCancel="True"/><Button x:Name="Save" Content="Salvar" IsDefault="True"/>
    </StackPanel>
  </StackPanel>
</Window>
'@)
    $dialog.Owner = $window
    $minimum = $dialog.FindName('Minimum')
    $maximum = $dialog.FindName('Maximum')
    $gameWidth = $dialog.FindName('GameWidth')
    $gameHeight = $dialog.FindName('GameHeight')
    $feedback = $dialog.FindName('Feedback')
    $values = @{ minMemory=512; maxMemory=4096; width=1280; height=720 }
    if (Test-Path -LiteralPath $preferencesPath -PathType Leaf) {
        try {
            $saved = [IO.File]::ReadAllText($preferencesPath) | ConvertFrom-Json
            foreach ($key in 'minMemory','maxMemory','width','height') {
                if ($null -ne $saved.$key) { $values[$key] = $saved.$key }
            }
        } catch { $feedback.Text = 'Revise os valores antes de salvar.' }
    }
    $minimum.Text = $values.minMemory
    $maximum.Text = $values.maxMemory
    $gameWidth.Text = $values.width
    $gameHeight.Text = $values.height
    $writePreferences = ${function:Write-LauncherFile}
    $settingsFile = $preferencesPath
    $dialog.FindName('Save').Add_Click({
        $ramMin = $ramMax = $resWidth = $resHeight = 0
        if (![int]::TryParse($minimum.Text,[ref]$ramMin) -or ![int]::TryParse($maximum.Text,[ref]$ramMax) -or
            $ramMin -lt 512 -or $ramMax -lt 2048 -or $ramMax -gt 65536 -or $ramMin -gt $ramMax) {
            $feedback.Text = 'Use pelo menos 512 MiB na RAM mínima e de 2048 a 65536 MiB na máxima. A mínima deve ser igual ou menor que a máxima.'
            return
        }
        if (![int]::TryParse($gameWidth.Text,[ref]$resWidth) -or ![int]::TryParse($gameHeight.Text,[ref]$resHeight) -or
            $resWidth -lt 320 -or $resWidth -gt 7680 -or $resHeight -lt 240 -or $resHeight -gt 4320) {
            $feedback.Text = 'Use largura de 320 a 7680 px e altura de 240 a 4320 px.'
            return
        }
        try {
            $updated = @{minMemory=$ramMin; maxMemory=$ramMax; width=$resWidth; height=$resHeight} | ConvertTo-Json
            & $writePreferences $settingsFile ([Text.Encoding]::UTF8.GetBytes($updated))
            $dialog.DialogResult = $true
        } catch { $feedback.Text = 'Não foi possível salvar as configurações.' }
    }.GetNewClosure())
    $null = $dialog.ShowDialog()
}

$profileReader = @{ Process = $null; Output = $null }
$profileTimer = [Windows.Threading.DispatcherTimer]::new()
$profileTimer.Interval = [TimeSpan]::FromMilliseconds(250)
$profileTimer.Add_Tick({
    if (!$profileReader.Process.HasExited) { return }
    $profileTimer.Stop()
    try {
        if ($Microsoft.IsChecked -and $profileReader.Process.ExitCode -eq 0) {
            $profile = $profileReader.Output.GetAwaiter().GetResult() | ConvertFrom-Json
            $MicrosoftName.Text = [string]$profile.name
            $MicrosoftHint.Text = if ($profile.name) { 'Conta Microsoft' } else { 'Entre com sua conta pelo HMCL.' }
            Set-Avatar $profile.skinPath
        }
    } catch { } finally {
        $profileReader.Process.Dispose()
        $profileReader.Process = $null
    }
})

function Update-MicrosoftAvatar {
    if (!$nodePath -or !$Microsoft.IsChecked -or $profileReader.Process) { return }
    try {
        $info = [Diagnostics.ProcessStartInfo]::new($nodePath,('"{0}" profile' -f $enginePath))
        $info.UseShellExecute = $false
        $info.CreateNoWindow = $true
        $info.RedirectStandardOutput = $true
        $info.RedirectStandardError = $true
        $info.StandardOutputEncoding = [Text.Encoding]::UTF8
        $profileReader.Process = [Diagnostics.Process]::Start($info)
        $profileReader.Output = $profileReader.Process.StandardOutput.ReadToEndAsync()
        $null = $profileReader.Process.StandardError.ReadToEndAsync()
        $profileTimer.Start()
    } catch { }
}

$timer = [Windows.Threading.DispatcherTimer]::new()
$timer.Interval = [TimeSpan]::FromMilliseconds(300)
$timer.Add_Tick({
    if (!$state.Process.HasExited) { return }
    $timer.Stop()
    $message = $state.Output.GetAwaiter().GetResult()
    $errText = $state.ErrorOutput.GetAwaiter().GetResult()
    if ($state.Process.ExitCode -eq 0) {
        $Status.Text = ($message.Trim() -split '\r?\n')[-1]
        $Status.Foreground = $normalBrush
    } else {
        $Status.Text = if ($errText.Trim()) { ($errText.Trim() -split '\r?\n')[-1] } else { 'A instalação foi interrompida. Tente verificar os arquivos.' }
        $Status.Foreground = $errorBrush
    }
    $state.Process.Dispose()
    $state.Process = $null
    $Play.IsEnabled = $Install.IsEnabled = $true
    $Progress.Visibility = 'Hidden'
})

function Start-Engine([string]$Action, [string]$PlayerName = '') {
    if ($state.Process) { return }
    if (!$nodePath) {
        $Status.Text = 'Node.js não encontrado neste Windows.'
        $Status.Foreground = $errorBrush
        return
    }
    try {
        if ($Action -eq 'offline') {
            $null = [IO.Directory]::CreateDirectory($dataPath)
            [IO.File]::WriteAllText($profilePath, $PlayerName)
        }
        $info = [Diagnostics.ProcessStartInfo]::new()
        $info.FileName = $nodePath
        $info.Arguments = ('"{0}" {1} {2}' -f $enginePath, $Action, $PlayerName)
        $info.WorkingDirectory = $PSScriptRoot
        $info.UseShellExecute = $false
        $info.CreateNoWindow = $true
        $info.RedirectStandardOutput = $true
        $info.RedirectStandardError = $true
        $info.StandardOutputEncoding = [Text.Encoding]::UTF8
        $info.StandardErrorEncoding = [Text.Encoding]::UTF8
        $state.Process = [Diagnostics.Process]::Start($info)
        $state.Output = $state.Process.StandardOutput.ReadToEndAsync()
        $state.ErrorOutput = $state.Process.StandardError.ReadToEndAsync()
        $Play.IsEnabled = $Install.IsEnabled = $false
        $Progress.Visibility = 'Visible'
        $Status.Foreground = $normalBrush
        $Status.Text = 'Verificando e instalando os arquivos do modpack…'
        $timer.Start()
    } catch {
        $Status.Text = $_.Exception.Message
        $Status.Foreground = $errorBrush
    }
}

$Offline.Add_Checked({
    $OfflineOptions.Visibility = 'Visible'
    $MicrosoftOptions.Visibility = 'Collapsed'
    $AvatarButton.ToolTip = 'Escolher skin do perfil offline'
    Set-OfflineAvatar
})
$Microsoft.Add_Checked({
    $OfflineOptions.Visibility = 'Collapsed'
    $MicrosoftOptions.Visibility = 'Visible'
    $AvatarButton.ToolTip = 'Skin da conta Microsoft'
    Set-Avatar
    Update-MicrosoftAvatar
})
$UserName.Add_TextChanged({ Set-OfflineAvatar })
$window.Add_Loaded({ Set-OfflineAvatar })
$window.Add_Activated({ Update-MicrosoftAvatar })
$Settings.Add_Click({ Show-GameSettings })
$AvatarButton.Add_Click({
    if (!$Offline.IsChecked) { return }
    $name = $UserName.Text.Trim()
    if ($name -cnotmatch '^[A-Za-z0-9_]{3,16}$') {
        $Status.Text = 'Preencha o nome do jogador para escolher uma skin.'
        $null = $UserName.Focus()
        return
    }
    $picker = [Microsoft.Win32.OpenFileDialog]::new()
    $picker.Title = 'Escolher skin do Minecraft'
    $picker.Filter = 'Skin do Minecraft (*.png)|*.png'
    if (!$picker.ShowDialog($window)) { return }
    try {
        if (!(Get-SkinFace $picker.FileName)) { throw 'Selecione uma skin PNG válida.' }
        $path = Join-Path $offlineSkins "$name.png"
        Write-LauncherFile $path ([IO.File]::ReadAllBytes($picker.FileName))
        Set-Avatar $path
        $Status.Foreground = $normalBrush
        $Status.Text = 'Skin salva para o avatar e para a próxima abertura do jogo offline.'
    } catch {
        $Status.Foreground = $errorBrush
        $Status.Text = 'Não foi possível carregar a skin. Use um PNG de 64 × 64 ou 64 × 32 pixels.'
    }
})
$Install.Add_Click({ Start-Engine 'install' })
$Play.Add_Click({
    if ($Microsoft.IsChecked) { Start-Engine 'microsoft'; return }
    $player = $UserName.Text.Trim()
    if ($player -cnotmatch '^[A-Za-z0-9_]{3,16}$') {
        $Status.Text = 'Use de 3 a 16 letras, números ou sublinhados no seu nome.'
        $Status.Foreground = $errorBrush
        $null = $UserName.Focus()
        return
    }
    Start-Engine 'offline' $player
})
if ($isBeta -and !(Test-Path -LiteralPath (Join-Path $dataPath 'modpack-ready'))) {
    $window.Add_ContentRendered({ Start-Engine 'install' })
}
$null = $window.ShowDialog()
