import os
print("CWD:", os.getcwd())


#the process of performing EDA(Exploring data analysis)
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import matplotlib.style as style
style.use("ggplot")
a=pd.read_csv("data.csv/Super_set.csv")
a
a.head()
a.shape
a.describe()
a.isnull().sum()
col=list(a)
col
a.describe()
(a[col[0:6]]==0).sum()

#category wise values
p=a.groupby("Category")[["Sales","Profit"]].sum().sort_values("Sales",ascending=False)
p

#Region wise profit and loss
r=a.groupby("Region")[["Sales","Profit"]].sum().sort_values("Sales",ascending=False)
r

#customers by profit
c=a.groupby("Customer_Name")[["Sales"]].sum().sort_values("Sales",ascending=False)
c.head()

#products by sale
d=a.groupby("Product_Name")[["Sales"]].sum().sort_values("Sales",ascending=False)
d.head()

#orders making more loss
e=a.groupby(["Order_id","Product_Name"])[["Profit"]].sum().sort_values("Profit")
e.head(10)
a

#plot graph b/w total sales for each category

p=a.groupby("Category")[["Sales"]].sum()
p
t=plt.bar(p.index,p["Sales"],color="b",alpha=0.8)
t
plt.title("Total Sales per each Category")
plt.xlabel("Category")
plt.ylabel("Total_Sales")
plt.bar_label(t,fmt="%0.f")
plt.show()

#which region generation highest and which is lowest
r=a.groupby("Region")[["Profit"]].sum().sort_values("Profit",ascending=False)
r
e=plt.bar(r.index,r["Profit"],color="orange")
e
plt.title("Region wise Profits")
plt.xlabel("Region")
plt.ylabel("Profits")
plt.bar_label(e,fmt="%0.f")
plt.show()

#which category wise high sale and low profit also
y=a.groupby("Category")[["Sales","Profit"]].sum()
y
index=np.arange(len(y.index))
width=0.3
bar1=plt.bar(index-width/2,y["Sales"],width,label="Sales",color="b")
bar2=plt.bar(index+width/2,y["Profit"],width,label="Profit",color="r")
plt.xticks(index,y.index)
plt.title("category wise high sale and low profit")
plt.xlabel("Category")
plt.ylabel("Amount")
plt.bar_label(bar1,fmt="%0.f")
plt.bar_label(bar2,fmt="%0.f")
plt.show()