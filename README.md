# Residential Property AI Automation & Data Infrastructure Engine

An enterprise-grade data engineering project that modernizes legacy multi-family real estate operations. This repository features a centralized Microsoft SQL Server relational database, an event-driven Python + LLM automation triage pipeline, and an interactive business intelligence dashboard built in Power BI.

👉 **[Read the Full Technical Case Study Document](./CASE_STUDY.md)**

---

## 📈 System Architecture Diagram

```mermaid
graph TD
    A[Tenant Maintenance Requests] -->|Form / SMS Webhook| B(Python Logic Engine)
    B -->|Text String Ingestion| C[Google AI / OpenAI API]
    C -->|Structured JSON Extraction| B
    B -->|T-SQL Parametric Insert| D[(Microsoft SQL Server)]
    D -->|Semantic DAX Aggregations| E[Power BI Executive Dashboard]
```

## 🛠️ Core Technology Stack
*   **Database Management Engine:** Microsoft SQL Server (Transact-SQL)
*   **Pipeline Automation:** Python 3.11+, PyODBC, REST APIs, Webhooks
*   **Artificial Intelligence:** OpenAI API / Google Gemini API (Structured Output Mode)
*   **Data Visualization & Analytics:** Microsoft Power BI Desktop (DAX)

## 🚀 Key Performance Indicators (KPIs) Solved
*   **Financial Visibility:** Dynamic tracking of Gross Potential Revenue capped at **$12,600/month** across active leases.
*   **Asset Management:** Automated portfolio vacancy tracking reflecting an exact **12.5% vacancy barrier** (1 out of 8 units).
*   **Operational Latency Reduction:** Shifted emergency tenant ticket dispatch timelines from hours down to **under 10 seconds**.

## 💻 Installation & Quickstart
1. Clone this repository onto your machine.
2. Execute the scripts inside `/database/schema.sql` on a local instance of SQL Server Management Studio (SSMS).
3. Populate the test records using `mock_seeding.sql`.
4. Install your Python dependencies via `pip install -r pipelines/requirements.txt`.
5. Insert your API credentials into `triage_pipeline.py` and run the script to process automated test requests.
 
