# 🤖 Robot Framework + Python Automation Project

This project is an automation testing framework built using Robot Framework with Python, designed to support scalable, readable, and maintainable automated tests for web, API, or backend systems.

## 📌 Tech Stack

- Python 3.9+
- Robot Framework
- SeleniumLibrary / Browser / RequestsLibrary 
- Pip / Virtualenv
- Robot Reports

## 📁 Project Structure

```
robot-python-framework/
│
├── tests/ # Robot test cases
│ ├── web/
│ └── api/
│
├── resources/ # Reusable keywords & variables
│ ├── pages/ # Page Objects (keyword-driven)
│ └── utils/
│
├── libraries/ # Custom Python libraries
│ └── custom_keywords.py
│
├── data/ # Test data (json, yaml, csv)
│
├── requirements.txt # Python dependencies
├── README.md # Project documentation
└── .gitignore
```

## ⚙️ Setup & Installation
1️⃣ Clone the repository
```
git clone https://github.com/estebanguti/template-python-robot-framework.git
cd robot-python-framework
```

2️⃣ Create virtual environment (recommended)
```
python -m venv venv
source venv/bin/activate # macOS/Linux
venv\\Scripts\\activate # Windows
```

3️⃣ Install dependencies
```
pip install -r requirements.txt
```

## ▶️ Running Tests

Run all tests
```
robot -d results tests/
```

Run a specific test suite
```
robot -d results tests/login.robot
```

## 📊 Reports & Logs

After execution, reports will be generated in the results/ folder:

- report.html
- log.html
- output.xml

To open reports:
```
open results/report.html
```