class Language < ApplicationRecord
  belongs_to :profile

  enum :proficiency, { basic: "basic", conventional: "conventional", fluent: "fluent", native_or_bilingual: "native_or_bilingual" }, prefix: true
end
