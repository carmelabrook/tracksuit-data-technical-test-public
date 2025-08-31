with response_weight_percentages as (
    select
        selected_brand_id,
        category_id,
        question_type,
        survey_date,
        respondent_weight,
        respondent_weight / ( sum(respondent_weight) over (partition by category_id, question_type, survey_date) ) as respondent_weight_pct
    from {{ ref('stg__survey_data') }}
),

response_percentages_grouped as (
    select
        category_id,
		selected_brand_id,
        question_type,
		survey_date,
        sum(respondent_weight_pct) * 100 as brand_response_pct
    from response_weight_percentages
    group by category_id, selected_brand_id, question_type, survey_date
),

response_percentages_w_avg as (
    select
        {{ dbt_utils.generate_surrogate_key(['category_id', 'selected_brand_id', 'question_type', 'survey_date']) }} as brand_result_id, 
        category_id,
        question_type,
        selected_brand_id,
        survey_date,
        round(brand_response_pct::numeric, 2) as brand_response_pct,
        round(avg(brand_response_pct) over (
            partition by category_id, question_type, selected_brand_id
            order by survey_date
            range between interval '2 months' preceding and current row
        )::numeric, 2) as rolling_3_month_avg
    from response_percentages_grouped
)

select * from response_percentages_w_avg