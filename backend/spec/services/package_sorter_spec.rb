require "rails_helper"

RSpec.describe PackageSorter do
  describe ".sort" do
    context "STANDARD packages" do
      it "returns STANDARD for a normal package" do
        expect(described_class.sort(50, 50, 50, 10)).to eq("STANDARD")
      end

      it "returns STANDARD for a package just under all thresholds" do
        expect(described_class.sort(99, 99, 99, 19.9)).to eq("STANDARD")
      end

      it "returns STANDARD for a volume just under threshold" do
        expect(described_class.sort(100, 100, 99, 5)).to eq("STANDARD")
      end

      it "returns STANDARD for a dimension just under threshold" do
        expect(described_class.sort(149, 10, 10, 5)).to eq("STANDARD")
      end
    end

    context "SPECIAL packages (bulky only)" do
      it "returns SPECIAL when volume equals 1,000,000" do
        expect(described_class.sort(100, 100, 100, 5)).to eq("SPECIAL")
      end

      it "returns SPECIAL when volume exceeds 1,000,000" do
        expect(described_class.sort(200, 100, 100, 5)).to eq("SPECIAL")
      end

      it "returns SPECIAL when one dimension equals 150" do
        expect(described_class.sort(150, 10, 10, 5)).to eq("SPECIAL")
      end

      it "returns SPECIAL when one dimension exceeds 150" do
        expect(described_class.sort(200, 10, 10, 5)).to eq("SPECIAL")
      end
    end

    context "SPECIAL packages (heavy only)" do
      it "returns SPECIAL when mass equals 20" do
        expect(described_class.sort(50, 50, 50, 20)).to eq("SPECIAL")
      end

      it "returns SPECIAL when mass exceeds 20" do
        expect(described_class.sort(50, 50, 50, 30)).to eq("SPECIAL")
      end
    end

    context "REJECTED packages (both bulky and heavy)" do
      it "returns REJECTED when bulky by volume and heavy" do
        expect(described_class.sort(100, 100, 100, 20)).to eq("REJECTED")
      end

      it "returns REJECTED when bulky by dimension and heavy" do
        expect(described_class.sort(150, 10, 10, 25)).to eq("REJECTED")
      end

      it "returns REJECTED when bulky by both criteria and heavy" do
        expect(described_class.sort(200, 200, 200, 50)).to eq("REJECTED")
      end
    end

    context "edge cases" do
      it "handles very small dimensions" do
        expect(described_class.sort(1, 1, 1, 1)).to eq("STANDARD")
      end

      it "handles zero mass boundary" do
        expect(described_class.sort(10, 10, 10, 0.1)).to eq("STANDARD")
      end

      it "handles exactly at volume threshold with mass just under" do
        expect(described_class.sort(100, 100, 100, 19.9)).to eq("SPECIAL")
      end

      it "handles exactly at mass threshold with small dimensions" do
        expect(described_class.sort(10, 10, 10, 20)).to eq("SPECIAL")
      end
    end
  end
end
