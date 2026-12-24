New-AzRoleAssignment -ObjectId "<account object id>" -RoleDefinitionName "Contributor" -Scope "/"

Get-AzRoleAssignment -ObjectId "<account object id>" -Scope "/" -AtScope | Select-Object DisplayName, RoleDefinitionName, Scope

New-AzTenantDeployment -Name 'ManagementGroups-Create' -Location '<location>' -TemplateFile './create-management-groups.bicep' -rootManagementGroupId '<tenant-ID>' -WhatIf
