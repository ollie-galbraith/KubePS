## Get-KubePodImage

### Description

Retrieves container images from Kubernetes pods. This function queries Kubernetes pods and returns the container images used within them.

---

```
Get-KubePodImage

	[-AllNamespaces <System.Management.Automation.SwitchParameter[ ]>]
	[-ExcludeSystem <System.Management.Automation.SwitchParameter[ ]>]
	[-Pod                                          <System.String[ ]>]
	[<CommonParameters>]


Get-KubePodImage

	[-ExcludeSystem <System.Management.Automation.SwitchParameter[ ]>]
	[-Pod                                          <System.String[ ]>]
	[-Namespace                                    <System.String[ ]>]
	[<CommonParameters>]

```

---

### Source Code
[Get-KubePodImage.ps1](../Public/Get-KubePodImage.ps1)

### Examples

#### Example 1
```powershell
# Retrieves container images from all namespaces.
Get-KubePodImage -AllNamespaces
```
#### Example 2
```powershell
# Retrieves container images from the specified namespace.
Get-KubePodImage -Namespace default
```
#### Example 3
```powershell
# Retrieves container images from all namespaces excluding system namespaces.
Get-KubePodImage -AllNamespaces -ExcludeSystem
```

---

### Parameters

#### -AllNamespaces

Returns images from pods in all namespaces

|                   |                                              |
| ----------------- | -------------------------------------------- |
| Type              | System.Management.Automation.SwitchParameter |
| Mandatory         | False                                        |
| ParameterSetNames | AllNamespaces                                |


#### -ExcludeSystem

Excludes system based namespaces from output

|           |                                              |
| --------- | -------------------------------------------- |
| Type      | System.Management.Automation.SwitchParameter |
| Mandatory | False                                        |


#### -Namespace

The namespace to set as the context for retrieving container images.

|                   |                                                                                            |
| ----------------- | ------------------------------------------------------------------------------------------ |
| Type              | System.String                                                                              |
| Mandatory         | False                                                                                      |
| DefaultValue      | $Script:SelectedNamespace                                                                  |
| ValidateScript    | <pre><code class="language-powershell">\{ $\_ -in (Get-CachedKubeNamespace) }</code></pre> |
| ParameterSetNames | SpecificNamespaces                                                                         |


#### -Pod

The pod name or regular expression to match.

|           |               |
| --------- | ------------- |
| Type      | System.String |
| Mandatory | False         |
