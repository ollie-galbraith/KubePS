Function Search-KubeLog
    {
        <#
        .SYNOPSIS
            This function searches for a specified pattern in the logs of pods across one or all namespaces.
        .EXAMPLE
            # Searches the log of a single pod for the pattern "error"
            Search-KubeLog -Pod my-pod -Pattern "error" -Namespace my-namespace
        .EXAMPLE
            # Searches all pods that start with "test-pod" in all namespaces for the pattern "error"
            Search-KubeLog -Pod ^test-pod -Pattern "error" -AllNamespaces
        #>

        [CmdletBinding(DefaultParameterSetName = 'SpecificNamespace')]
        param(
            [Parameter(Mandatory = $True, Position = 1, HelpMessage = 'The pod to search logs for.')]
            [string]$Pod,
            [Parameter(Mandatory = $False, ParameterSetName = 'SpecificNamespace', Position = 2, HelpMessage = 'The namespace to search logs for.')]
            [ValidateScript(
                { $_ -in (Get-CachedKubeNamespace) },
                ErrorMessage = "Namespace '{0}' does not exist in the current context."
            )]
            [string]$Namespace = $Script:SelectedNamespace,
            [Parameter(Mandatory = $False, ParameterSetName = 'AllNamespaces', HelpMessage = 'Search pod logs from every namespace.')]
            [switch]$AllNamespaces,
            [Parameter(Mandatory=$true)]
            [string]$Pattern
        )

        $GetPodParams = @{
            FullOutput = $True
            Pod        = $Pod
        }
        Switch($PSCmdlet.ParameterSetName)
            {
                'SpecificNamespace'
                    {
                        $GetPodParams['Namespace'] = $Namespace
                    }
                'AllNamespaces'
                    {
                        $GetPodParams['AllNamespaces'] = $true
                    }
            }

        $Pods = Get-KubePod @GetPodParams
        If($Pods.Count -lt 1)
            {
                Write-Warning "Did not find any pods matching the specified criteria."
                Return
            }

        $Pods | ForEach-Object {
            $Log = Get-KubeLog -Pod $_.Metadata.Name -Namespace $_.Metadata.NamespaceProperty
            $StringMatch = $Log | Select-String -Pattern $Pattern
            If($StringMatch)
                {
                    [PSCustomObject]@{
                        Pod         = $_.Metadata.Name
                        Namespace   = $_.Metadata.NamespaceProperty
                        StringMatch = $StringMatch
                        Log         = $Log
                    }
                }
        }
    }