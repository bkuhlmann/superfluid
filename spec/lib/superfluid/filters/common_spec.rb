# frozen_string_literal: true

require "spec_helper"

RSpec.describe Superfluid::Filters::Common do
  subject(:filter) { described_class }

  describe "#append" do
    it "appends to array" do
      expect(filter.append(%w[one two], "three")).to eq(%w[one two three])
    end

    it "appends to complex" do
      expect(filter.append(1.5i, " suffix")).to eq("0+1.5i suffix")
    end

    it "appends to float" do
      expect(filter.append(1.0, " suffix")).to eq("1.0 suffix")
    end

    it "appends to integer" do
      expect(filter.append(1, " suffix")).to eq("1 suffix")
    end

    it "appends to rational" do
      expect(filter.append(1/3r, " suffix")).to eq("1/3 suffix")
    end

    it "appends to string" do
      expect(filter.append("test", " suffix")).to eq("test suffix")
    end

    it "fails with unknown type" do
      expectation = proc { filter.append Hash.new, "suffix" }
      expect(&expectation).to raise_error(Liquid::ArgumentError, /Unsupported type: Hash\./)
    end
  end

  describe "#prepend" do
    it "prepends to array" do
      expect(filter.prepend(%w[two three], "one")).to eq(%w[one two three])
    end

    it "prepends to complex" do
      expect(filter.prepend(1.5i, "prefix ")).to eq("prefix 0+1.5i")
    end

    it "prepends to float" do
      expect(filter.prepend(1.0, "prefix ")).to eq("prefix 1.0")
    end

    it "prepends to integer" do
      expect(filter.prepend(1, "prefix ")).to eq("prefix 1")
    end

    it "prepends to rational" do
      expect(filter.prepend(1/3r, "prefix ")).to eq("prefix 1/3")
    end

    it "prepends to string" do
      expect(filter.prepend("test", "prefix ")).to eq("prefix test")
    end

    it "fails with unknown type" do
      expectation = proc { filter.prepend Hash.new, "prefix" }
      expect(&expectation).to raise_error(Liquid::ArgumentError, /Unsupported type: Hash\./)
    end
  end
end
