require "rails_helper"

RSpec.describe Package, type: :model do
  describe "validations" do
    it { should validate_presence_of(:width) }
    it { should validate_presence_of(:height) }
    it { should validate_presence_of(:length) }
    it { should validate_presence_of(:mass) }
    it { should validate_numericality_of(:width).is_greater_than(0) }
    it { should validate_numericality_of(:height).is_greater_than(0) }
    it { should validate_numericality_of(:length).is_greater_than(0) }
    it { should validate_numericality_of(:mass).is_greater_than(0) }
    it { should validate_inclusion_of(:stack).in_array(%w[STANDARD SPECIAL REJECTED]) }
  end

  describe "automatic stack assignment" do
    it "assigns STANDARD for a normal package" do
      package = create(:package)
      expect(package.stack).to eq("STANDARD")
    end

    it "assigns SPECIAL for a bulky package" do
      package = create(:package, :bulky_by_volume)
      expect(package.stack).to eq("SPECIAL")
    end

    it "assigns SPECIAL for a heavy package" do
      package = create(:package, :heavy)
      expect(package.stack).to eq("SPECIAL")
    end

    it "assigns REJECTED for a bulky and heavy package" do
      package = create(:package, :bulky_by_volume, :heavy)
      expect(package.stack).to eq("REJECTED")
    end
  end
end
