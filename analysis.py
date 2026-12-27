from pathlib import Path
import pandas as pd
p = Path(__file__).resolve().parent
df = pd.read_csv(p / 'data.csv')
assert len(df) == 240
assert df['order_id'].is_unique
assert not df.isna().any().any()
df['date'] = pd.to_datetime(df['date'], errors='raise')
assert (df[['revenue','cost']] >= 0).all().all()
df['profit'] = df['revenue'] - df['cost']
print(df.groupby('category')[['revenue','profit']].sum())
print(df[['revenue','cost']].sum())
