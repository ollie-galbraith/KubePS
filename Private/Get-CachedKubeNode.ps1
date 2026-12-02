Function Get-CachedKubeNode
    {
        $Ttl = [TimeSpan]::FromSeconds(30)
        If($null -eq $Script:NodeCache -or ((Get-Date) - $Script:NodeCache.Time) -gt $Ttl)
            {
                $Script:NodeCache = @{
                    Time = Get-Date
                    Names = @((Get-KubeNode).Name)
                }
            }
        Return $Script:NodeCache.Names
    }