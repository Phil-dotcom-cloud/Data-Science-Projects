select
    c_custkey    as customer_id,
    c_name       as customer_name,
    c_mktsegment as market_segment
from snowflake_sample_data.tpch_sf1.customer
limit 100