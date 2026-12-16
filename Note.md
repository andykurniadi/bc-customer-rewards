
# Business Central AL Development Notes

## Learning resource

[Microsoft Learn: Introduction to the development process](https://learn.microsoft.com/en-gb/training/modules/introduction-development-process/5-exercise)

## Launch configuration

Important properties in `launch.json`:

```json
{
  "environmentType": "Sandbox",
  "environmentName": "DEV",
  "tenant": "df4d4a9d-2911-4a9d-86be-786bcf9e0fc9"
}
```

Include the `tenant` property when the account can access multiple directories or tenants.

## App version

Get the Business Central platform and application versions from the web client’s **Help & Support** page. Example values:

```json
{
  "platform": "29.0.59471.0",
  "application": "29.2.59433.59544"
}
```

## Install codeunit

An install codeunit contains triggers that run when the extension is installed or reinstalled.

- `OnInstallAppPerCompany` runs for each company during installation. The app’s data version can be used to distinguish a fresh install from a reinstall.
- `OnCompanyInitialize` runs when a new company is initialized.
- If an app was previously installed without an install codeunit, changing the application ID may be necessary for Business Central to treat it as a new installation.
