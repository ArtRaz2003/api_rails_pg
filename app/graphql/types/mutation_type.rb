module Types
  class MutationType < Types::BaseObject
    field :create_company, mutation: Mutations::CompanyCreate
    field :create_job, mutation: Mutations::JobCreate
    field :create_geek, mutation: Mutations::GeekCreate
  end
end