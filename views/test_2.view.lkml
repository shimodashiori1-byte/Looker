# Un-hide and use this explore, or copy the joins into another explore, to get all the fully nested relationships from this view

view: test_2 {
  sql_table_name: `test-proj-shimodas.test.test_2` ;;

  dimension: document_frequency {
    type: number
    sql: ${TABLE}.document_frequency ;;
  }
  dimension: has_tag {
    type: yesno
    sql: ${TABLE}.has_tag ;;
  }
  dimension: term {
    type: string
    sql: ${TABLE}.term ;;
  }
  dimension: term_frequency {
    type: number
    sql: ${TABLE}.term_frequency ;;
  }
  dimension: tokens {
    hidden: yes
    sql: ${TABLE}.tokens ;;
  }
  dimension: years {
    hidden: yes
    sql: ${TABLE}.years ;;
  }
  measure: count {
    type: count
  }
}

view: test_2__years {

  dimension: document_frequency {
    type: number
    sql: ${TABLE}.document_frequency ;;
  }
  dimension: term_frequency {
    type: number
    sql: ${TABLE}.term_frequency ;;
  }
  dimension: test_2__years {
    type: string
    hidden: yes
    sql: test_2__years ;;
  }
  dimension: year {
    type: number
    sql: year ;;
  }
}

view: test_2__tokens {

  dimension: test_2__tokens {
    type: string
    sql: test_2__tokens ;;
  }
}
