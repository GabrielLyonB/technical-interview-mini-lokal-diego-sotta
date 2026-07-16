module ApplicationHelper
  def money(cents)
    number_to_currency(cents / 100.0, unit: "$", precision: 0, delimiter: ".", separator: ",")
  end

  def order_reference(order)
    "##{1_000 + order.id}"
  end

  def count_with_noun(count, singular, plural)
    "#{count} #{count == 1 ? singular : plural}"
  end
end
