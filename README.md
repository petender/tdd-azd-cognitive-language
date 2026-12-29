# Azure AI Vision Project

This repository contains code designed to faciliate your experimentation and exploration with the Azure AI Vision service. 

Azure AI services help developers and organizations to rapidly create intelligent, cutting-edge, market-ready, and responsible applications with out-of-the-box and pre-built and customizable APIs and models. Example applications include natural language processing (NLP) for conversations, search, monitoring, translation, speech, vision, and decision-making.

Most Azure AI services are available through REST APIs and client library SDKs in popular development languages. For more information, see each service's documentation.

## Seeing the Wonderful World of AI with Azure AI Vision service
### Azure AI Vision - Image Analaysis
<br>

### Prerequisites
- Python 3.12 or later
- Visual Studio Code
- [Azure Developer CLI - AZD](https://learn.microsoft.com/en-us/azure/developer/azure-developer-cli/install-azd)
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) for local application authentication
    - When installing AZD, the above the following tools will be installed on your machine as well, if not already installed:
        - [GitHub CLI](https://cli.github.com)
        - [Bicep CLI](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/install)
    - You need Owner or Contributor access permissions to an Azure Subscription to  deploy the scenario.

## 🚀 Cloning the scenario in 4 steps:

1. Create a new folder on your machine.
```
mkdir tdd-azd-cognitive-language
```
2. Next, navigate to the new folder.
```
cd tdd-azd-cognitive-language
```
3. Next, run `azd init` to initialize the deployment.
```
azd init
```
4. Sign in, set the public IPv4 address of the computer running the app, and provision:
```
azd auth login
azd env set IP_ADDRESS <your-public-ipv4-address>
azd up
```

Provisioning creates AI resources, not an App Service. Run the application locally as described in [src/README.md](src/README.md). Sign in to Azure CLI as the same user used by azd; role assignments can take time to propagate. If your public IP changes, update `IP_ADDRESS` and provision again.

Face identification, verification, and other features require approved [limited access](https://learn.microsoft.com/azure/ai-services/face/overview-identity). Image Analysis features and GPT-5.4-mini GlobalStandard availability vary by region and subscription. GlobalStandard processing can occur outside the resource region.

Azure Vision Image Analysis is scheduled to [retire on September 25, 2028](https://learn.microsoft.com/azure/ai-services/computer-vision/migration-options); plan a migration before then.

This is a local demo without web authentication or upload isolation. It accepts image URLs and saves face images locally; do not expose it to untrusted users or use sensitive images. Existing deployments may retain older resource-group-scoped role assignments and should have those assignments reviewed separately.

### Demo Guide

Take a look at the [Demo Guide](./demoguide/demoguide.md) for demo details.

