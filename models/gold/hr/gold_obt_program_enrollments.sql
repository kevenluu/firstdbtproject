with f_program_enrollment as 
    (
    select
        *
    from {{ ref('gold_fct_program_enrollment') }}
    ),

d_employees as 
    (
    select
        *
    from {{ ref('gold_dim_employees') }}
    ),

d_programs as 
    (
    select
        *
    from {{ ref('gold_dim_programs') }}
    ),

d_dates as 
    (
    select
        *
    from {{ ref('gold_dim_date') }}
    ),

o_program_enrollment as 
    (
    select
        email,
        program_name,
        year
    from f_program_enrollment
    left join d_employees on f_program_enrollment.member_key = d_employees.member_id
    left join d_programs on f_program_enrollment.program_key = d_programs.program_id
    left join d_dates on f_program_enrollment.enrollment_date_key = d_dates.date_id
    )

select
    *
from o_program_enrollment