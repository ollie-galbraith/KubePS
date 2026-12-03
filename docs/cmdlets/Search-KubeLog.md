## Search-KubeLog

### Description

This function searches for a specified pattern in the logs of pods across one or all namespaces.

---

```
Search-KubeLog

	[-AllNamespaces <System.Management.Automation.SwitchParameter[ ]>]
	[-Pattern                                      <System.String[ ]>]
	[-Pod                                          <System.String[ ]>]
	[<CommonParameters>]


Search-KubeLog

	[-Pattern                                      <System.String[ ]>]
	[-Pod                                          <System.String[ ]>]
	[-Namespace                                    <System.String[ ]>]
	[<CommonParameters>]

```

---

### Source Code
[Search-KubeLog.ps1](../Public/Search-KubeLog.ps1)

### Examples

#### Example 1
```powershell
# Searches the log of a single pod for the pattern "error"
Search-KubeLog -Pod my-pod -Pattern "error" -Namespace my-namespace
```
#### Example 2
```powershell
# Searches all pods that start with "test-pod" in all namespaces for the pattern "error"
Search-KubeLog -Pod ^test-pod -Pattern "error" -AllNamespaces
```

---

### Parameters

#### -AllNamespaces

Search pod logs from every namespace.

|                   |                                              |
| ----------------- | -------------------------------------------- |
| Type              | System.Management.Automation.SwitchParameter |
| Mandatory         | False                                        |
| ParameterSetNames | AllNamespaces                                |


#### -Namespace

The namespace to search logs for.

|                   |                                                                                            |
| ----------------- | ------------------------------------------------------------------------------------------ |
| Type              | System.String                                                                              |
| Mandatory         | False                                                                                      |
| DefaultValue      | $Script:SelectedNamespace                                                                  |
| ValidateScript    | <pre><code class="language-powershell">\{ $\_ -in (Get-CachedKubeNamespace) }</code></pre> |
| ParameterSetNames | SpecificNamespace                                                                          |


#### -Pattern
|           |               |
| --------- | ------------- |
| Type      | System.String |
| Mandatory | True          |


#### -Pod

The pod to search logs for.

|           |               |
| --------- | ------------- |
| Type      | System.String |
| Mandatory | True          |
