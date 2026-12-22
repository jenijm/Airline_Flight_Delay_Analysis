# Airline Flight Delay and Performance Analysis

## Project Domain
Transportation and Aviation Analytics

## Project Overview
This project analyzes U.S. airline flight operations to understand flight delays, cancellations, diversions, airline performance, airport activity, and major causes of delays.

The project uses Python for Exploratory Data Analysis (EDA), MySQL for SQL-based business analysis, and Metabase for interactive dashboard development.

The objective is to identify operational patterns, compare airline performance, and generate meaningful business insights to support data-driven decision-making.

## Dataset Information
- **Source:** U.S. Bureau of Transportation Statistics (BTS)
- **Dataset:** Reporting Carrier On-Time Performance
- **Period:** January 2025
- **Original Dataset Size:** 539,747 rows × 110 columns
- **Processed Dataset:** 539,747 rows × 85 columns after removing completely empty columns
- **Website:** https://www.transtats.bts.gov/

*Note: This project analyzes one month of flight data (January 2025), not a full-year dataset.*

## Tools and Technologies

**Programming and Data Analysis**
- Python
- Pandas
- NumPy

**Data Visualization**
- Matplotlib
- Seaborn
- Plotly

**Database and SQL**
- MySQL
- SQL

**Dashboard**
- Metabase

**Development Environment**
- Jupyter Notebook
- Ubuntu Linux
- Git and GitHub

## Project Workflow

1. Data loading and understanding
2. Data cleaning and preprocessing
3. Exploratory Data Analysis (EDA)
4. Univariate, bivariate, and multivariate analysis
5. Data visualization using Python
6. MySQL database creation and data import
7. SQL-based business analysis using 20 queries
8. Interactive dashboard development using Metabase
9. Business insights and conclusions

## Key Analysis Areas

- Flight volume and daily flight trends
- Airline performance comparison
- Average arrival and departure delays
- Airport and route performance
- Flight cancellation rates
- Cancellation reasons
- Major flight delay causes
- On-time arrival performance

## Key Business Insights

- Sunday recorded the highest average arrival delay at 8.36 minutes.
- Wednesday recorded the lowest average arrival delay at -2.50 minutes.
- Carrier-related delays contributed approximately 2.51 million delay minutes.
- Late aircraft delays contributed approximately 2.41 million delay minutes.
- DFW recorded the highest number of cancellations among the airports analyzed.
- HA recorded the highest on-time arrival percentage at 87.25%.
- F9 recorded the lowest on-time arrival percentage at 74.72%.

## Dashboard

An interactive Airline Flight Delay Analysis Dashboard was developed using Metabase.

**Dashboard components:**
- 5 KPI cards
- 18 analytical charts
- Airline filter
- Flight Date filter

**Dashboard sections:**
1. Overview
2. Airline Performance
3. Airport and Route Analysis
4. Delay and Cancellation Analysis

## Project Deliverables

- Python EDA Jupyter Notebook
- Data cleaning and preprocessing
- Python visualizations
- MySQL database and 20 SQL analysis queries
- Interactive Metabase dashboard
- Project documentation

## Project Structure

```text
Airline_Flight_Delay_Analysis/
│
├── Airline_Flight_Delay_Analysis.ipynb
├── requirements.txt
├── README.md
├── .gitignore
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── sample/
│
└── sql/
    └── airline_analysis_queries.sql
```

## How to Run the Project

### 1. Clone the Repository

```bash
git clone https://github.com/jenijm/Airline_Flight_Delay_Analysis.git
cd Airline_Flight_Delay_Analysis
```

### 2. Create a Virtual Environment

```bash
python3 -m venv venv
source venv/bin/activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Run the Jupyter Notebook

```bash
jupyter notebook
```

Open `Airline_Flight_Delay_Analysis.ipynb`.

**Note:** The original dataset is not included in the repository because of its large size. Download it from the official BTS website using the January 2025 reporting filters before running the complete analysis.

## Dataset Download

The original CSV file is stored separately because of its large file size.

Download the dataset from the official BTS website:
https://www.transtats.bts.gov/

## Author
Jeni
