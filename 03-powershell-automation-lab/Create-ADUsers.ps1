Import-Module ActiveDirectory

$csvPath  = "C:\Lab\newusers.csv"
$domainDN = "DC=lab,DC=local"
$groups   = @{ IT = "IT-Support"; HR = "HR-Team"; Sales = "Sales-Team" }
$password = Read-Host "Enter temporary password" -AsSecureString

Import-Csv $csvPath | ForEach-Object {
    $user = $_
    $ou   = "OU=$($user.Department),$domainDN"

    if (Get-ADUser -Filter "SamAccountName -eq '$($user.Username)'") {
        Write-Host "Skipped $($user.Username): already exists"
        return
    }

    New-ADUser -Name "$($user.FirstName) $($user.LastName)" `
        -GivenName $user.FirstName -Surname $user.LastName `
        -SamAccountName $user.Username `
        -UserPrincipalName "$($user.Username)@lab.local" `
        -Path $ou -AccountPassword $password `
        -Enabled $true -ChangePasswordAtLogon $true

    Add-ADGroupMember -Identity $groups[$user.Department] -Members $user.Username
    Write-Host "Created $($user.Username) in $($user.Department)"
}