with
    int_pedidos as (
        select * 
        from {{ ref('int_pedidos') }}
    )

select * from int_pedidos
