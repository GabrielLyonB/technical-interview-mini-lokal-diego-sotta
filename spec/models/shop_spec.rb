require "rails_helper"

RSpec.describe Shop do
  it "requires a unique name" do
    described_class.create!(name: "Almacén Central")

    duplicate = described_class.new(name: "Almacén Central")

    expect(duplicate).not_to be_valid
    expect(duplicate.errors[:name]).to be_present
  end

  it "generates an API key when it is blank" do
    shop = described_class.create!(name: "Almacén La Esquina")

    expect(shop.api_key).to match(/\A[0-9a-f]{64}\z/)
  end

  it "keeps an explicitly provided API key" do
    shop = described_class.create!(name: "Almacén La Esquina", api_key: "custom-api-key")

    expect(shop.api_key).to eq("custom-api-key")
  end
end
