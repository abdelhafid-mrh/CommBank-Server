$uri = Read-Host "Connection string"
foreach ($c in "Accounts","Goals","Tags","Transactions","Users") {
  mongoimport --uri $uri --db CommBank --collection $c --file "$PSScriptRoot\$c.json" --jsonArray
}