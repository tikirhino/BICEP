#Requires -Version 7.0

$ErrorActionPreference = "Stop"

$VaultName = "mkvo-kv1888888888"
$SecretName = "TestPassword"

$Secret = Get-AzKeyVaultSecret `
    -VaultName $VaultName `
    -Name $SecretName `
    -ErrorAction Stop

$Password = $Secret.SecretValue
write-host "Using secret.secretvalue:"$password -foregroundcolor cyan

$Password = Get-AzKeyVaultSecret `
    -VaultName "mkvo-kv1888888888" `
    -Name "TestPassword" `
    -AsPlainText `
    -ErrorAction Stop

write-host "Using -asplaintext:"$password -foregroundcolor cyan

$newSecret = read-host "Enter new secret value" -AsSecureString
Set-AzKeyVaultSecret `
    -VaultName $VaultName `
    -Name $SecretName `
    -SecretValue $NewSecret

$Password = Get-AzKeyVaultSecret `
    -VaultName "mkvo-kv1888888888" `
    -Name "TestPassword" `
    -AsPlainText `
    -ErrorAction Stop

write-host "Using -asplaintext:"$password -foregroundcolor cyan

