-- Período da base: Qual é a primeira e a última data de compra (order_purchase_timestamp) em raw.orders?

SELECT

MIN(order_purchase_timestamp) AS data_mais_antiga,
MAX(order_purchase_timestamp) AS data_mais_nova

FROM raw.orders;



-- Status dos pedidos: Quantos pedidos existem por order_status (ordenado do maior pro menor)?

SELECT  order_status,

COUNT(order_status) AS contagem_pedidos

FROM raw.orders
GROUP BY order_status
ORDER BY contagem_pedidos DESC;


-- Qualidade básica (nulos): Quantos pedidos estão com order_delivered_customer_date nulo — e desses, quantos têm order_status = 'delivered'? (spoiler: em empresa real sempre tem sujeira assim!)

SELECT

COUNT (*) AS contagem_pedidos_nulos

FROM raw.orders
WHERE order_delivered_customer_date IS NULL AND order_status = 'delivered';


-- Cobertura geográfica: Quantos clientes únicos (customer_unique_id) existem em raw.customers, comparados ao total de linhas (customer_id)? E quais são os 5 estados (customer_state) com mais registros?

SELECT
customer_state,

COUNT(DISTINCT customer_unique_id) AS contagem_clientes_unicos,
COUNT (*) AS total_registro

FROM raw.customers
GROUP BY customer_state
ORDER BY total_registro DESC
LIMIT 5;