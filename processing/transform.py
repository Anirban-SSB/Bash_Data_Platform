import os
import logging
import pandas as pd

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s"
)

INPUT_FILE = "data/raw/sales.csv"
OUTPUT_FILE = "data/processed/processed_sales.csv"

try:
    if not os.path.exists(INPUT_FILE):
        raise FileNotFoundError(f"{INPUT_FILE} not found")

    df = pd.read_csv(INPUT_FILE)

    if df.empty:
        raise ValueError("Input CSV is empty")

    df["tax"] = df["amount"] * 0.18
    df["total"] = df["amount"] + df["tax"]

    os.makedirs("data/processed", exist_ok=True)

    df.to_csv(OUTPUT_FILE, index=False)

    logging.info("Transformation completed successfully")

except Exception as e:
    logging.error(f"Transformation failed: {e}")
    raise