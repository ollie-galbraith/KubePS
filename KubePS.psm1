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

$NamespaceArgumentCompleter = @{
    CommandName = @('Get-KubeDeployment', 'Get-KubeLog', 'Get-KubePod', 'Get-KubePodImage', 'Get-KubePodMetric', 'Get-KubeReplicaSet', 'Search-KubeLog','Set-KubeSelectedNamespace', 'Start-KubePortForward')
    ParameterName = 'Namespace'
    ScriptBlock = {
        param($CommandName, $ParameterName, $WordToComplete)
        Get-CachedKubeNamespace | Where-Object { $_ -like "$WordToComplete*" }
    }
}

$NodeArgumentCompleter = @{
    CommandName = @('Get-KubeNodeAllocatedResource', 'Get-KubeNodeDescription', 'Get-KubeNodeMetric', 'Get-KubeNodePodResource', 'Get-KubePod')
    ParameterName = 'Node'
    ScriptBlock = {
        param($CommandName, $ParameterName, $WordToComplete)
        Get-CachedKubeNode | Where-Object { $_ -like "$WordToComplete*" }
    }
}

Register-ArgumentCompleter @NamespaceArgumentCompleter
Register-ArgumentCompleter @NodeArgumentCompleter