require "rails_helper"

RSpec.describe "Users API", type: :request do
describe "GET /users" do
  it "returns a list of users" do
    User.create!(name: "Ana", email: "ana@example.com")
    User.create!(name: "Joana", email: "joana@example.com")

    get "/users"

    expect(response).to have_http_status(:ok)

    users = JSON.parse(response.body)

    expect(users.length).to eq(2)
    expect(users.first["name"]).to eq("Ana")
    expect(users.last["name"]).to eq("Joana")
  end
end

describe "POST /users" do
  context "with valid parameters" do
    it "creates a user" do
      user_params = {
        user: {
          name: "Carlos",
          email: "carlos@example.com"
        }
      }

      expect {
        post "/users", params: user_params
      }.to change(User, :count).by(1)

      expect(response).to have_http_status(:created)

      user = JSON.parse(response.body)

      expect(user["name"]).to eq("Carlos")
      expect(user["email"]).to eq("carlos@example.com")
    end
  end

  context "with invalid parameters" do
    it "does not create a user" do
      user_params = {
        user: {
          name: "",
          email: "invalid-email"
        }
      }

      expect {
        post "/users", params: user_params
      }.not_to change(User, :count)

      expect(response).to have_http_status(:unprocessable_content)
    end
  end
end

describe "PATCH /users/:id" do
  context "with valid parameters" do
    it "updates a user" do
      user = User.create!(
        name: "Carlos",
        email: "carlos@example.com"
      )

      user_params = {
        user: {
          name: "Carlos Silva"
        }
      }

      patch "/users/#{user.id}", params: user_params

      expect(response).to have_http_status(:ok)

      user.reload

      expect(user.name).to eq("Carlos Silva")
    end
  end

  context "with invalid parameters" do
    it "does not update a user" do
      user = User.create!(
        name: "Carlos",
        email: "carlos@example.com"
      )

      user_params = {
        user: {
          name: ""
        }
      }

      patch "/users/#{user.id}", params: user_params

      expect(response).to have_http_status(:unprocessable_content)

      expect(user.reload.name).to eq("Carlos")
    end
  end
end

describe "DELETE /users/:id" do
  it "deletes a user" do
    user = User.create!(
      name: "Carlos",
      email: "carlos@example.com"
    )

    expect {
      delete "/users/#{user.id}"
    }.to change(User, :count).by(-1)

    expect(response).to have_http_status(:no_content)
  end
end
end
