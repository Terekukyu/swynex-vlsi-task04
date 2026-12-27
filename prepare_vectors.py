import csv

source = "input/practice-data.csv"
destination = "output/test_vectors.mem"

with open(source, newline="") as f:
    rows = list(csv.DictReader(f))

assert len(rows) == 16, f"Expected 16 records, got {len(rows)}"

vectors = []

for row in rows:
    case_id = row["case_id"]

    values = [
        int(row["reset"]),
        int(row["enable"]),
        int(row["input_a"]),
        int(row["input_b"]),
        int(row["expected_output"])
    ]

    if any(value not in (0, 1) for value in values):
        raise ValueError(f"{case_id}: Non-binary value detected")

    reset, enable, a, b, expected = values

    calculated = int((not reset) and enable and a and b)

    if calculated != expected:
        raise ValueError(
            f"{case_id}: Expected {expected}, calculated {calculated}"
        )

    vectors.append("".join(str(value) for value in values))

with open(destination, "w") as f:
    f.write("\n".join(vectors) + "\n")

print("PASS: All 16 CSV records verified.")
print("PASS: Boolean expression verified.")
print("PASS: Timing test vectors generated.")
print("OUTPUT:", destination)
