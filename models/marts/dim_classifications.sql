with staging as (
    select * from {{ ref('stg_meteorite_landings') }}
),

final as (
    select
        classification,
        count(*)                            as total_meteorites,
        round(avg(mass_grams), 2)           as avg_mass_grams,
        round(avg(mass_grams / 1000), 4)    as avg_mass_kg,
        min(mass_grams)                     as min_mass_grams,
        max(mass_grams)                     as max_mass_grams,
        count(case when fall_type = 'Fell'
            then 1 end)                     as total_fell,
        count(case when fall_type = 'Found'
            then 1 end)                     as total_found,
        min(year_landed)                    as earliest_landing,
        max(year_landed)                    as latest_landing

    from staging
    where classification is not null
    group by classification
)

select * from final
order by total_meteorites desc