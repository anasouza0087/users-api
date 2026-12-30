require "rails_helper"

RSpec.describe User, type: :model do
  describe "validations" do
    it "is invalid without a name" do
      user = User.new(email: "ana@example.com")

      expect(user).not_to be_valid
      expect(user.errors[:name]).to include("can't be blank")
    end

    it "is invalid without an email" do
      user = User.new(name: "Ana test")

      expect(user).not_to be_valid
      expect(user.errors[:email]).to include("can't be blank")
    end
  end
end
