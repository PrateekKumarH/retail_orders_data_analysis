# Retail Orders Data Analysis

## Overview  
This project analyzes retail orders data to derive insights into sales trends, customer behavior, and order patterns. It mainly uses a cleaned dataset (`orders_cleaned_dataset.csv`) and SQL + Python (Jupyter Notebook) for analysis. The final dashboard is visualized via Tableau.

## Contents  
Here are some key files and their purposes:

- `retail_orders.csv`: The original/raw orders dataset.  
- `orders_cleaned_dataset.csv`: Cleaned and pre-processed version of the data.  
- `cleaned_retail_order_dataset_insights.sql`: SQL queries to explore and derive insights from the cleaned data.  
- `retail_orders_da.ipynb`: Jupyter Notebook containing the data analysis (exploratory analysis, visualizations, insights).  
- `Tableau_dashboard.png`: Screenshot/image of the final dashboard created in Tableau.

## Key Questions
- What are the sales trends over time?  
- Which products or categories are most frequently ordered?  
- What are the order distribution patterns (by region, customer)?  


## How to Run

### Requirements  
- Python
- Jupyter Notebook  
- SQL environment (e.g., SQLite, MySQL, or any other RDBMS)  
- Tableau (if you want to open/modify the dashboard)  
- Required Python packages: pandas, numpy (I mostly used these)

### Steps to Run the Analysis  
1. **Set up your environment**  
   - Create a virtual environment (optional but recommended)  
   - Install necessary Python libraries, for example:  
     ```bash
     pip install pandas numpy matplotlib seaborn
     ```  
2. **Data Loading & Cleaning**  
   - Load `retail_orders.csv` into your notebook  
   - Use your cleaning logic to transform it into `orders_cleaned_dataset.csv`  
   - (Or directly use the cleaned dataset)  
3. **SQL Analysis**  
   - Run the SQL queries saved in `cleaned_retail_order_dataset_insights.sql` on the cleaned dataset  
   - This gives aggregate metrics, segmentation, and deeper insights  
4. **Exploratory Analysis**  
   - Open `retail_orders_da.ipynb` in Jupyter Notebook  
   - Run the cells: this will generate charts, statistics, and insights  
5. **Dashboard**  
   - Open the Tableau dashboard using the data  
   - Use the `.png` as a static preview, or recreate / extend in Tableau desktop

## Key Findings
- Furniture, Office Supplies and Technology are the 3 category sales.
- Top category sales is the Technlogy and most orders comes from it. 
- In Sub-Category profit, chairs generated the most of all.  
- United States is the highest sale region of USA.

## Future Work  
- Build predictive models (e.g., forecasting next month’s sales)  
- Perform customer segmentation based on purchase behavior  
- Incorporate more data (e.g., customer demographics, marketing channel)  
- Deploy dashboard to a web tool (Tableau Online / Streamlit)  
- Automate data cleaning & ETL pipeline

## Contributing  
If someone else wants to contribute:  
1. Fork the repository  
2. Create a feature / analysis branch
3. Submit a pull request with clear description of what you added  

## License  
This project is for academic/demo purposes. Feel free to fork and adapt!

## Contact  
Author: Prateek Kumar  
LinkedIn: https://www.linkedin.com/in/prateekkumar23/
📧Email: h.prateekumar@gmail.com
📅 Created: 24th November 2025
