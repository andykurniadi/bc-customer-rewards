# Customer Rewards

Customer Rewards is a sample Microsoft Dynamics 365 Business Central AL extension. It tracks customer reward points, assigns reward levels based on point thresholds, and includes an assisted setup wizard.
## Learning resource

[Microsoft Learn: Introduction to the development process](https://learn.microsoft.com/en-gb/training/modules/introduction-development-process/5-exercise)

## Features

- Adds a **Reward Points** field to customer records.
- Awards one point when a sales document is released.
- Displays a customer's reward level and points on the Customer Card.
- Provides a Reward Levels list and an assisted setup wizard.
- Creates default reward levels when a company is initialized:

  | Level | Minimum points |
  | --- | ---: |
  | Bronze | 10 |
  | Silver | 20 |
  | Gold | 30 |
  | Platinum | 40 |

- Initializes points for existing customers based on their released sales documents during company setup.

## Activation

The assisted setup wizard asks the user to accept the terms and enter a 14-character activation code. A successful activation is recorded with an expiration date one year after activation.

> **Sample implementation:** Activation currently uses a local dummy response. Any non-empty code is treated as successful; codes are not validated by an external service.

## Requirements

- Visual Studio Code with the AL Language extension
- Access to a Business Central development environment
- A target environment using the Business Central application version specified in [`app.json`](app.json) (`29.0.0.0`)

## Getting started

1. Open this repository in Visual Studio Code.
2. Connect the AL project to your Business Central development environment.
3. Download the environment symbols.
4. Build and publish the extension using the AL tools.
5. In Business Central, run **Customer Rewards assisted setup guide** to activate the extension.

## Repository layout

- [`src/`](src) — AL tables, pages, page extensions, and codeunits
- [`src/Installation/`](src/Installation) — installation and company initialization logic
- [`app.json`](app.json) — extension metadata, target application, runtime, and object ID range
- [`artifacts/`](artifacts) — packaged extension artifact

## Implementation overview

The extension adds reward points to the Customer table and uses the released sales document event to award points. The Customer Card calculates the displayed reward level from the configured minimum-point thresholds. Users can access the Reward Levels list from the Customer List.

On fresh installation and company initialization, the extension sets its management codeunit, adds the default reward levels if none exist, and initializes points for customers with released sales documents.

## License

This project is licensed under the [MIT License](LICENSE).
