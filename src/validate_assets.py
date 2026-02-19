import csv
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCHEMA = ROOT / "schemas" / "sharepoint-lists.json"
CSV_TEMPLATE = ROOT / "templates" / "applications-import-template.csv"

required_csv_columns = {
    "ApplicationName",
    "Status",
    "Criticality",
    "BillingFrequency",
    "CostPerPeriod",
    "RenewalDate",
    "AutoRenew",
    "NoticePeriodDays",
    "PaymentMethod",
    "Notes",
}


def validate_schema() -> None:
    data = json.loads(SCHEMA.read_text())
    assert "site" in data and "lists" in data["site"], "Invalid schema root"
    assert len(data["site"]["lists"]) >= 6, "Expected core lists to be defined"


def validate_csv() -> None:
    with CSV_TEMPLATE.open(newline="") as f:
        reader = csv.DictReader(f)
        headers = set(reader.fieldnames or [])
    missing = required_csv_columns - headers
    assert not missing, f"CSV template missing required columns: {sorted(missing)}"


if __name__ == "__main__":
    validate_schema()
    validate_csv()
    print("Validation passed.")
