import pandas as pd
import psycopg2
import matplotlib.pyplot as plt

conn = psycopg2.connect (
    host="localhost",
    database="postgres",
    user="postgres",
    password="postgres",
    client_encoding = "UTF-8"
)



query = """

SELECT
    c.nome AS cliente,
    p.nome AS produto,
    v.quantidade,
    p.preco,
    (v.quantidade * p.preco) AS total,
    DATE_TRUNC('month', v.data) AS mes
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN produtos p ON v.produto_id = p.id;

"""

df = pd.read_sql(query, conn)




df_group = df.groupby("mes")["total"].sum().reset_index()
df_group["mes"] = df_group["mes"].dt.strftime("%Y-%m")

plt.figure()
plt.plot(df_group["mes"], df_group["total"], marker='o')

plt.title("Faturamento por mês")
plt.xlabel("Mês")
plt.ylabel("Faturamento")

plt.xticks(rotation=45)
plt.tight_layout()

plt.show()

