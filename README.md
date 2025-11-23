📦 Shadowfax Delivery Cost Optimization & SLA Delay Prediction

End-to-end Data Analytics + Machine Learning Project

This project simulates a real Shadowfax SPnA (Strategy, Planning & Analytics) workflow.
You analyze delivery data, optimize operational costs, predict SLA breaches, and derive actionable business insights — just like a real Data Analyst / Sr. Data Analyst at Shadowfax.

🚀 Project Objectives

Analyze first-mile & last-mile delivery cost patterns

Identify key drivers of high delivery cost

Predict SLA breaches using ML (Random Forest)

Generate actionable insights to improve operations

Perform SQL + Python-based data cleaning, feature engineering, and modeling

Build a portfolio-ready project aligned with Shadowfax job expectations

📁 Project Structure
shadowfax_delivery_analytics/
│── data/
│   ├── orders.csv
│   ├── riders.csv
│   ├── zones.csv
│   ├── weather.csv
│   └── clean_orders.csv
│
│── notebooks/
│   ├── 01_data_cleaning.ipynb
│   ├── 02_cost_analysis.ipynb
│   └── 03_sla_prediction.ipynb
│
│── models/
│   └── best_model.pkl
│
│── artifacts/
│   ├── confusion_matrix.csv
│   └── test_predictions.csv
│
│── dashboard/
│   ├── zone_cost_summary.csv
│
│── sql/
│   ├── 01_exploration.sql
│   ├── 02_cost_analysis.sql
│   ├── 03_sla_analysis.sql
│   ├── 04_rider_analysis.sql
│   └── 05_weather_traffic.sql
│
└── README.md

🔧 Tech Stack
Languages

Python

SQL

Libraries

pandas

numpy

matplotlib / seaborn

scikit-learn

joblib

Tools

Jupyter Notebook

VS Code

GitHub

🧹 1. Data Cleaning & Feature Engineering

Performed in 01_data_cleaning.ipynb:

✔ Converted timestamps (order, pickup, delivery)
✔ Created normalized date column
✔ Merged weather → solves external delay factors
✔ Merged rider utilization → productivity insight
✔ Engineered:

actual_sla

sla_breach (target variable)

order_hour, order_weekday

traffic_weather_score

util_bucket, distance_bucket

Result saved as:

data/clean_orders.csv

📊 2. Cost Optimization Analysis

Performed in 02_cost_analysis.ipynb
(uses base_cost + incentive_cost from original orders dataset)

Key Findings

Avg cost per order: ₹63.32

Top high-cost zones: 3, 5, 10

Evening peak shows increased cost due to traffic + surge

Bad weather increases cost by ~1–5%

Very high rider utilization (>80%) correlates to higher delays & cost

Top 1% orders (₹97–₹100 cost) typically occur during peaks or complex zones

Visualizations

Cost distribution

Cost by zone

Cost by hour of day

Distance vs cost

Traffic × weather heatmap

Utilization vs cost

Dashboard data exported to:

dashboard/zone_cost_summary.csv

🤖 3. SLA Delay Prediction Model

Performed in 03_sla_prediction.ipynb

Model Pipeline

Preprocessing: StandardScaler + OneHotEncoder

Models trained:

Logistic Regression (baseline)

Random Forest Classifier (best model)

Metrics Evaluated

Accuracy

Precision

Recall

F1-score

ROC-AUC

Confusion Matrix

Output

Best model saved to:

models/best_model.pkl


Artifacts:

artifacts/confusion_matrix.csv
artifacts/test_predictions.csv

🔍 4. Feature Importance (Operational Insight)

Top predictors of SLA breaches:

Distance (km)

Traffic Index

Weather Severity

Promised SLA

Order Hour / Peak Timing

Rider Utilization

Zone-level traffic patterns

🧠 Business Recommendations
⭐ Improve SLA Performance

Dynamic routing during high traffic

Micro-fulfillment hubs in high-distance zones

Allocate more riders during peak hours (7–10 PM)

Avoid over-utilization (>80%) to reduce delays

⭐ Reduce Delivery Cost

Optimize cross-utilization of riders

Reduce incentives by improving rider availability

Focus on top loss-making zones (3, 5, 10)

Predict bad-weather spikes to adjust workforce

📝 How to Run the Project
1. Clone the repo
git clone https://github.com/<your-username>/shadowfax_delivery_analytics.git
cd shadowfax_delivery_analytics

2. Create virtual environment
python -m venv venv
venv\Scripts\activate       # Windows

3. Install requirements
pip install -r requirements.txt

4. Run Jupyter
jupyter notebook


Open the notebooks in order:

01_data_cleaning.ipynb

02_cost_analysis.ipynb

03_sla_prediction.ipynb

📌 Screenshots (Add Yours Here)
![Cost Distribution](screenshots/cost_dist.jpg)
![Zone Cost](screenshots/zone_cost.jpg)
![Feature Importance](screenshots/feature_importance.jpg)
