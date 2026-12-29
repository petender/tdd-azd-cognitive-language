# Azure AI Vision Project

This repository contains code designed to faciliate your experimentation and exploration with the Azure AI Vision service. 

Azure AI services help developers and organizations to rapidly create intelligent, cutting-edge, market-ready, and responsible applications with out-of-the-box and pre-built and customizable APIs and models. Example applications include natural language processing (NLP) for conversations, search, monitoring, translation, speech, vision, and decision-making.

Most Azure AI services are available through REST APIs and client library SDKs in popular development languages. For more information, see each service's documentation.

## Seeing the Wonderful World of AI with Azure AI Vision service
### Azure AI Vision - Image Analaysis
<br>


https://github.com/user-attachments/assets/ad7d4fdd-71a3-4707-aab8-f69c4dda66c4



### Azure AI Vision - Face API
<img width="601" alt="image" src="https://github.com/user-attachments/assets/80c62579-fe5f-445d-b1ec-46c7a5f34ff3" />

## Getting Started

Follow the steps below to set up your environment and start utilizing the features of this repository (📌there's also the base code imageanalysis.py for understanding the SDK methods for Image Analysis):

### Prerequisites

- Python 3.12 or later
- Azure CLI signed in as the same user that provisioned the resources
- Visual Studio Code
  
### Installation

1. Provision the resources using the [repository README](../README.md), then navigate to this directory.

```bash
cd src
```

2. Create a virtual environment.

```bash
python -m venv <name_of_your_env>
```

3. Activate the virtual environment.

- On Windows:

```bash
<name_of_your_env>\Scripts\activate
```

- On macOS/Linux:
```bash
source <name_of_your_env>/bin/activate
```

4. Install project dependencies from the requirements.txt file.

```bash
pip install -r requirements.txt
```

5. Sign in using Azure CLI:

```bash
az login
```

Set `VISION_ENDPOINT` and `FACE_ENDPOINT` in your environment or a local `src/.env` file to the corresponding values shown by `azd env get-values`. These are resource endpoints, not keys. The clients authenticate with `DefaultAzureCredential`.

6. Run the web app.
   
```bash
python app.py
```

7. Browse to the web app.

```bash
http://127.0.0.1:5000/
```

### Web App Routes
```bash
- Image Analysis: http://127.0.0.1:5000/
- Face Analysis: http://127.0.0.1:5000/face
- Verify Faces: http://127.0.0.1:5000/verify_faces
```

