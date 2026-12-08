module Types
  class JobType < Types::BaseObject
    description "A Job Type"

    field :id, ID, null: false
    field :name, String, null: false
    field :place, String, null: false
    field :company_id, ID, null: false
  end
end