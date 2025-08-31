with brand_awareness as (
    select
        {{ dbt_utils.generate_surrogate_key(['category_id', 'selected_brand_id', 'survey_date']) }} as brand_awareness_id,
        category_id,
        selected_brand_id,
        survey_date,
        brand_response_pct as brand_awareness_pct,
        rolling_3_month_avg
    from {{ ref('int__response_metrics') }}
    where question_type = 'Prompted Awareness'
)

select * from brand_awareness