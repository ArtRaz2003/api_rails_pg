module Types
  class CompanyType < Types::BaseObject
    description "A Company Type"

    field :id, ID, null: false
    field :name, String, null: false
    field :location, String, null: false
    field :deleted, Boolean, null: true

    field :jobs, [Types::JobType], null: false do
      argument :size, Integer, required: false, default_value: 15
    end

    def jobs(size:)
      object.jobs.limit(size).order(id: :asc)
    end
  end
end