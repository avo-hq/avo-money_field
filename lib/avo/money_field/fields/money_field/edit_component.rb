# frozen_string_literal: true

class Avo::MoneyField::Fields::MoneyField::EditComponent < Avo::Fields::EditComponent
  # Avo before 4.5.21 has no `attributes` key and returns nil, which `**` rejects before Ruby 3.4.
  def input_attributes
    @input_attributes ||= @field.get_html(:attributes, view: view, element: :input) || {}
  end
end
