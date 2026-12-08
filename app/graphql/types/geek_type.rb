module Types
  class GeekType < Types::BaseObject
    description "A Geek Type"

    field :id, ID, null: false
    field :name, String, null: false
    field :stack, String, null: false
    field :resume, String, null: true
  end
end