{% test minimum_row_count(model, min_count) %}
{{config(severity='warn')}}
SELECT count(*) as cnt from {{model}} having count(*) < {{min_count}}
{% endtest%}