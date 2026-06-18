with mart as (
    select * from {{ ref('fct_meteorite_landings') }}
),

final as (
    select
        era,
        size_category,
        fall_type,
        count(*)                            as total_meteorites,
        round(avg(mass_grams), 2)           as avg_mass_grams,
        round(median(mass_grams), 2)        as median_mass_grams,
        max(mass_grams)                     as max_mass_grams,
        min(year_landed)                    as earliest_year,
        max(year_landed)                    as latest_year

    from mart
    where era is not null
    group by era, size_category, fall_type
)

select * from final
order by earliest_year, size_category