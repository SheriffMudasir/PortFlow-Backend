# PortFlow Backend

PortFlow is an AI-powered digital clearing agent designed to streamline cargo clearance at Lagos ports. This backend system orchestrates the entire workflow, from document validation to final container release, integrating with customs, shipping lines, and the Nigerian Ports Authority (NPA).
assets/PortFlowImage.png

## 🚀 Features

- **End-to-End Workflow Management**: Tracks containers through validation, customs clearance, inspection, and release.
- **AI Agent Integration**: Powered by IBM Watsonx Orchestrate to provide an intelligent conversational interface.
- **Customs & Duty Management**: Automates customs status checks and duty payment processing.
- **Shipping & Vessel Tracking**: Monitors container shipping status and vessel arrival.
- **Inspection Scheduling**: Automates the scheduling of physical inspections with the NPA.
- **Document Processing**: Validates and extracts data from Bills of Lading using OCR and PDF processing.

## 🛠️ Tech Stack

- **Framework**: Django, Django Ninja (FastAPI-like API for Django)
- **AI/LLM**: IBM Watsonx Orchestrate (Llama 3.2 90B Vision Instruct)
- **Database**: PostgreSQL / SQLite
- **Tools & Libraries**:
  - `ibm-watsonx-orchestrate`: Agent orchestration
  - `PyMuPDF`, `Pillow`, `pytesseract`: Document processing & OCR
  - `requests`: External API integration

## 📂 Project Structure

```
PortFlow-Backend/
├── portflow_backend/       # Main Django project settings
├── core/                   # Core application logic (Models, APIs, Views)
│   ├── models.py           # Data models (Container, Statuses)
│   ├── api.py              # API endpoints
│   └── ...
├── portflow-agent/         # Agent configuration and tools
│   ├── portflow_agent.yaml # Watsonx Agent definition
│   ├── tools.py            # Python tools for the agent
│   ├── portflow-openapi.json # OpenAPI specification
│   └── ...
├── manage.py               # Django management script
└── README.md               # Project documentation
```

## ⚡ Getting Started

### Prerequisites

- Python 3.8+
- Virtual environment tool (e.g., `venv`, `conda`)

### Installation

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd PortFlow-Backend
   ```

2. **Create and activate a virtual environment**

   ```bash
   python -m venv venv
   # Windows
   venv\Scripts\activate
   # macOS/Linux
   source venv/bin/activate
   ```

3. **Install dependencies**

   ```bash
   pip install -r portflow-agent/requirements.txt
   ```

4. **Apply database migrations**

   ```bash
   python manage.py migrate
   ```

5. **Run the development server**
   ```bash
   python manage.py runserver
   ```

The API will be available at `http://127.0.0.1:8000/api/`.

## 🤖 Agent Configuration

The PortFlow Agent is defined in `portflow-agent/portflow_agent.yaml`. It is configured to use the `watsonx/meta-llama/llama-3-2-90b-vision-instruct` model.

**Agent Capabilities:**

- `get_container_status`: Retrieve full container details.
- `validate_container`: Check document validity.
- `check_customs_status`: Verify customs clearance and duties.
- `pay_customs_duty`: Process payments (simulated).
- `schedule_inspection`: Book NPA inspections.

## 📝 API Documentation

The project includes an OpenAPI specification file located at `portflow-agent/portflow-openapi.json`. This file describes the endpoints available for the agent and external integrations.

## 🧪 Testing

To run the tests:

```bash
python manage.py test
```

You can also use the provided scripts in `portflow-agent/` for specific testing scenarios:

- `test_all_endpoints.py`: Tests API endpoints.
- `test_watsonx_auth.py`: Tests Watsonx authentication.

## 🚀 Deployment on Render

This project is configured for easy deployment on Render.

### Prerequisites

- A [Render account](https://render.com)
- Your code pushed to GitHub

### Deployment Steps

1. **Connect your GitHub repository** to Render

2. **Render will automatically detect** the `render.yaml` configuration file

3. **Set the following environment variables** in Render Dashboard:

   - `SECRET_KEY`: Generate a secure Django secret key
   - `DEBUG`: Set to `False` for production
   - `WO_API_KEY`: Your Watson Orchestrate API key
   - `WO_INSTANCE`: Your Watson Orchestrate instance URL
   - `WATSONX_ORCHESTRATION_ID`: Your orchestration ID
   - `WATSONX_AGENT_ID`: Your agent ID
   - `WATSONX_SECRET_KEY`: JWT secret for token generation
   - `ALLOWED_HOSTS`: Your Render domain (e.g., `portflow-backend.onrender.com`)
   - `CORS_ALLOWED_ORIGINS`: Your frontend domain(s)

4. **Render will automatically**:

   - Install Python 3.13.4
   - Install dependencies from `requirements.txt`
   - Run migrations
   - Collect static files
   - Start the application with Gunicorn

5. **Database**: Render will provision a PostgreSQL database automatically based on the `render.yaml` configuration

### Build Configuration

The deployment uses:

- `build.sh`: Build script that installs dependencies and runs migrations
- `gunicorn`: WSGI HTTP server for production
- `whitenoise`: Serves static files efficiently
- `dj-database-url`: Parses the PostgreSQL connection string

### Important Notes

- The application will use PostgreSQL in production (via `DATABASE_URL`)
- SQLite is used for local development
- Static files are served via WhiteNoise
- All sensitive configuration should be in environment variables, not hardcoded
