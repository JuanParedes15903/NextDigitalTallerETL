{{ config(materialized='incremental', incremental_strategy='merge', unique_key='payment_method') }}

with orders as (

    select * from {{ ref('stg_orders') }}

),

payments as (

    select * from {{ ref('stg_payments') }}

),

aggregated as (

    select
        payments.payment_method,
        orders.status,
        sum(payments.amount) as total_amount

    from payments

    left join orders
        on payments.order_id = orders.order_id

    group by payments.payment_method, orders.status

)

select * from aggregated