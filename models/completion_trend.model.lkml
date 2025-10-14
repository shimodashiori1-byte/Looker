connection: "test_ml_123_shimodas"

include: "/views/*.view.lkml"                # include all views in the views/ folder in this project

datagroup: shimods_default_datagroup {
  # sql_trigger: SELECT MAX(id) FROM etl_log;;
  max_cache_age: "1 hour"
}

persist_with: shimods_default_datagroup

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
