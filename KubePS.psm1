$PrivateMembers = Get-ChildItem -Path $PSScriptRoot -Include *.ps1 -Recurse
$PublicMembers = Get-ChildItem -Path "$PSScriptRoot\Public\" | ForEach-Object {$_.Name -replace ".ps1"}

ForEach($File in $PrivateMembers)
    {
        . $File.FullName
    }

Export-ModuleMember -Function $PublicMembers

# Warm the client cache. Commands call Get-KubeClient themselves, so a failure here is recoverable.
Try
    {
        Get-KubeClient | Out-Null
    }
Catch
    {
        Write-Warning "KubePS: could not initialise the Kubernetes client: $_"
    }