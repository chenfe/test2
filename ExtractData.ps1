$scriptDir = $PSScriptRoot
$xmlPath   = Join-Path $scriptDir 'ExampleData.xml'
$csvPath   = Join-Path $scriptDir 'FlattenedData.csv'

[xml]$xml = Get-Content -Path $xmlPath -Encoding UTF8

$rows = foreach ($region in $xml.Regions.Region) {
    foreach ($device in $region.Device) {
        foreach ($incident in $device.Incidents.Incident) {
            [PSCustomObject]@{
                Incident_ID     = $incident.id
                Severity        = $incident.Severity
                Device_ID       = $device.id
                Manufacturer    = $device.Manufacturer
                Device_Type     = $device.Type
                Region_Name     = $region.name
            }
        }
    }
}

$rows | Export-Csv -Path $csvPath -NoTypeInformation -Encoding UTF8
