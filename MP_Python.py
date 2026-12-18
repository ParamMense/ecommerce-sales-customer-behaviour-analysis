import pandas as pd

df=pd.read_csv('Mega_Project.csv')
#print(df.head())

#print(df.describe(include='all'))

#print(df.isnull().sum())

df['Review Rating']=df.groupby('Category')['Review Rating'].transform(lambda x: x.fillna(x.median()))

#print(df.isnull().sum())

df.columns=df.columns.str.lower()
df.columns=df.columns.str.replace(' ','_')

#print(df.columns)

df=df.rename(columns={'purchase_amount_(usd)':'purchase_amount'})

#print(df.columns)

labels=['young adult','Adult','Middle aged','Senior']
df['age_groups']=pd.qcut(df['age'],q=4,labels=labels)
#print(df[['age','age_groups']])

frequency_mapping={
    'Fortnightly':14,
    'Weekly':7,
    'Quaterly':90,
    'Bi-Weekly':14,
    'Annually':365,
    'Every 3 Months':90
}

df['purchase_frequency_days']=df['frequency_of_purchases'].map(frequency_mapping)

df=df.drop('promo_code_used',axis=1)

print(df.columns)


