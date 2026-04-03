param(
  [string]$Message = 'Claude notification',
  [string]$Title = 'Claude Code'
)

$ErrorActionPreference = 'Stop'

try {
  $null = [Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime]
  $null = [Windows.Data.Xml.Dom.XmlDocument, Windows.Data.Xml.Dom.XmlDocument, ContentType = WindowsRuntime]

  $template = [Windows.UI.Notifications.ToastTemplateType]::ToastText02
  $xml = [Windows.UI.Notifications.ToastNotificationManager]::GetTemplateContent($template)
  $texts = $xml.GetElementsByTagName('text')

  $texts.Item(0).AppendChild($xml.CreateTextNode($Title)) | Out-Null
  $texts.Item(1).AppendChild($xml.CreateTextNode($Message)) | Out-Null

  $toast = [Windows.UI.Notifications.ToastNotification]::new($xml)
  [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier($Title).Show($toast)
} catch {
  Write-Error "Toast notification failed: $($_.Exception.Message)"
  exit 1
}
