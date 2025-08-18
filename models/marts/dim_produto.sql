with
    int_produtos as (
        select * 
        from {{ ref('int_produtos') }}
    )

select * from int_produtos
