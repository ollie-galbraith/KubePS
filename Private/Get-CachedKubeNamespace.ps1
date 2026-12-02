Function Get-CachedKubeNamespace
    {
        $Ttl = [TimeSpan]::FromSeconds(30)
        If($null -eq $Script:NamespaceCache -or ((Get-Date) - $Script:NamespaceCache.Time) -gt $Ttl)
            {
                $Script:NamespaceCache = @{
                    Time = Get-Date
                    Names = @((Get-KubeNamespace).Name)
                }
            }
        Return $Script:NamespaceCache.Names
    }