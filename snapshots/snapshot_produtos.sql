{% snapshot snapshot_produtos %}

{{
    config(
        strategy='check'
        ,unique_key='ID'
        ,check_cols=['ID', 'PRODUCTNAME', 'UNITPRICE', 'UNITSINSTOCK']
    )    
}}

select 
    ID
    ,PRODUCTNAME
    ,SUPPLIERID
    ,CATEGORYID
    ,QUANTITYPERUNIT
    ,UNITPRICE
    ,UNITSINSTOCK
    ,UNITSONORDER
    ,REORDERLEVEL
    ,DISCONTINUED
from {{ source('schema_pessoal', 'RAW_PRODUTOS') }}

{% endsnapshot %}