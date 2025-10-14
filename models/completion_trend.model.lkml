connection: "test_ml_123_shimodas"

include: "/views/*.view.lkml"                # include all views in the views/ folder in this project
# include: "/**/*.view.lkml"                 # include all views in this project
# include: "my_dashboard.dashboard.lookml"   # include a LookML dashboard called my_dashboard

# # Select the views that should be a part of this model,
# # and define the joins that connect them together.
#
#explore: order_report_for_completion_trend {}



#   join: orders {
#     relationship: many_to_one
#     sql_on: ${orders.id} = ${order_items.order_id} ;;
#   }
#
#   join: users {
#     relationship: many_to_one
#     sql_on: ${users.id} = ${orders.user_id} ;;
#   }
# }
explore: test_2 {
  hidden: yes
  join: test_2__years {
    view_label: "Test 2: Years"
    sql: LEFT JOIN UNNEST(${test_2.years}) as test_2__years ;;
    relationship: one_to_many
  }
  join: test_2__tokens {
    view_label: "Test 2: Tokens"
    sql: LEFT JOIN UNNEST(${test_2.tokens}) as test_2__tokens ;;
    relationship: one_to_many
  }
}
