with dedup_query as
(
    select 
         *,
        row_number() over(partition by id order by updateDATE desc) as deduplication_id
    from
        {{ source('source','itmes') }}
)
select
    id,name,category,updateDATE
from
    dedup_query
where
    deduplication_id = 1