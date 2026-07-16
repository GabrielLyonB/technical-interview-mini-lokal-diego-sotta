require "rails_helper"

RSpec.describe Shop do
  it "requires a unique name" do
    described_class.create!(name: "Almacén Central")

    duplicate = described_class.new(name: "Almacén Central")

    expect(duplicate).not_to be_valid
    expect(duplicate.errors[:name]).to be_present
  end
end
