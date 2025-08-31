with relational_transform as (
	select 
		(data ->> 'CATEGORY_ID') as category_id,
		(data ->> 'SELECTED_BRAND_ID') as selected_brand_id,
		(data ->> 'RESPONDENT_ID') as respondent_id,
		(data ->> 'CATEGORY_NAME') as category_name,
		(data ->> 'QUESTION_TYPE') as question_type,
		(data ->> 'SURVEY_MONTH')::date as survey_date,
		(data ->> 'RESPONDENT_WEIGHT')::float as respondent_weight
	from {{ ref('raw_survey_data') }}
),

primary_key as (
	select
		{{ dbt_utils.generate_surrogate_key(['category_id', 'selected_brand_id', 'respondent_id', 'question_type', 'survey_date']) }} as survey_response_id,
		*
	from relational_transform
)

select * from primary_key