with source as (
    select * from {{ source('main', 'meteorite_landings') }}
),

renamed as (
    select
        id::integer                         as meteorite_id,
        name                                as meteorite_name,
        nametype                            as name_type,
        recclass                            as classification,
        "mass (g)"::float                   as mass_grams,
        fall                                as fall_type,
        year::integer                       as year_landed,
        reclat::float                       as latitude,
        reclong::float                      as longitude

    from source
    where id is not null
)

select * from renamed