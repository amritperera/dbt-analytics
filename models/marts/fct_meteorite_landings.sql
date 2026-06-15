with staging as (
    select * from {{ ref('stg_meteorite_landings') }}
),

final as (
    select
        meteorite_id,
        meteorite_name,
        classification,
        name_type,
        fall_type,
        mass_grams,
        round(mass_grams / 1000, 3)         as mass_kg,
        year_landed,
        latitude,
        longitude,

        -- derived fields
        case
            when mass_grams < 10            then 'Micro (< 10g)'
            when mass_grams < 1000          then 'Small (10g - 1kg)'
            when mass_grams < 10000         then 'Medium (1kg - 10kg)'
            when mass_grams >= 10000        then 'Large (10kg+)'
            else 'Unknown'
        end                                 as size_category,

        case
            when year_landed < 1800         then 'Pre-1800'
            when year_landed < 1900         then '1800s'
            when year_landed < 1950         then 'Early 1900s'
            when year_landed < 2000         then 'Late 1900s'
            else 'Modern (2000+)'
        end                                 as era

    from staging
    where year_landed is not null
      and year_landed <= 2026
)

select * from final