import streamlit as st
import pandas as pd
from sqlalchemy import create_engine
from pathlib import Path

# Page config
st.set_page_config(page_title="SecureCheck Dashboard", layout="wide")

st.title("🚔 SecureCheck – Police Check Post Dashboard")
st.write("Real-time monitoring and analytics of traffic stops")

# Database connection
db_path = Path("data") / "securecheck.db"
engine = create_engine(f"sqlite:///{db_path}")

# Load data
query = "SELECT * FROM traffic_stops"
df = pd.read_sql(query, engine)

st.sidebar.header("🔍 Filters")

# Country filter
countries = st.sidebar.multiselect(
    "Select Country",
    options=df["country_name"].unique(),
    default=df["country_name"].unique()
)

# Violation filter
violations = st.sidebar.multiselect(
    "Select Violation",
    options=df["violation"].unique(),
    default=df["violation"].unique()
)

# Apply filters
filtered_df = df[
    (df["country_name"].isin(countries)) &
    (df["violation"].isin(violations))
]

st.subheader("📋 Traffic Stop Logs")
st.dataframe(filtered_df, use_container_width=True)

col1, col2, col3 = st.columns(3)

col1.metric("Total Stops", len(filtered_df))
col2.metric("Total Arrests", filtered_df["is_arrested"].sum())
col3.metric(
    "Arrest Rate (%)",
    round((filtered_df["is_arrested"].mean()) * 100, 2)
)

st.subheader("📊 Arrest Rate by Violation")

arrest_chart = (
    filtered_df
    .groupby("violation")["is_arrested"]
    .mean()
    .sort_values(ascending=False)
)

st.bar_chart(arrest_chart)

st.subheader("🌍 Drug-Related Stops by Country")

drug_chart = (
    filtered_df[filtered_df["drugs_related_stop"] == 1]
    .groupby("country_name")
    .size()
)

st.bar_chart(drug_chart)

