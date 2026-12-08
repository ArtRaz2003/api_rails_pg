module Types
  class QueryType < Types::BaseObject
    description "The query root of this schema"

    field :test_field, String, null: false, description: "An example field added by the generator"
    def test_field
      "Hello World!"
    end

    field :all_companies, [Types::CompanyType], null: false, description: "All Companies" do
      argument :size, Integer, required: false, default_value: 15
    end
    def all_companies(size:)
      Company.limit(size).order(id: :asc)
    end

    field :company, Types::CompanyType, null: false, description: "One Company by ID" do
      argument :id, ID, required: true
    end
    def company(id:)
      Company.find(id)
    end

    field :all_jobs, [Types::JobType], null: false, description: "All Jobs" do
      argument :size, Integer, required: false, default_value: 15
    end
    def all_jobs(size:)
      Job.limit(size).order(id: :asc)
    end

    field :job, Types::JobType, null: false, description: "One Job by ID" do
      argument :id, ID, required: true
    end
    def job(id:)
      Job.find(id)
    end

    field :all_geeks, [Types::GeekType], null: false, description: "All Geeks" do
      argument :size, Integer, required: false, default_value: 15
    end
    def all_geeks(size:)
      Geek.limit(size).order(id: :asc)
    end

    field :geek, Types::GeekType, null: false, description: "One Geek by ID" do
      argument :id, ID, required: true
    end
    def geek(id:)
      Geek.find(id)
    end
  end
end