require "rails_helper"

RSpec.describe Event, type: :model do
	describe "validations" do
		it "is invalid without billetto_event_id" do
			event = described_class.new(title: "Sample Event")

			expect(event).not_to be_valid
			expect(event.errors[:billetto_event_id]).to include("can't be blank")
		end

		it "is invalid without title" do
			event = described_class.new(billetto_event_id: "evt-1001")

			expect(event).not_to be_valid
			expect(event.errors[:title]).to include("can't be blank")
		end

		it "enforces uniqueness of billetto_event_id" do
			described_class.create!(
				billetto_event_id: "evt-1001",
				title: "First Event"
			)

			duplicate = described_class.new(
				billetto_event_id: "evt-1001",
				title: "Second Event"
			)

			expect(duplicate).not_to be_valid
			expect(duplicate.errors[:billetto_event_id]).to include("has already been taken")
		end
	end

	describe ".published" do
		it "returns only published events" do
			published_event = described_class.create!(
				billetto_event_id: "evt-pub",
				title: "Published Event",
				state: "published"
			)

			described_class.create!(
				billetto_event_id: "evt-draft",
				title: "Draft Event",
				state: "draft"
			)

			expect(described_class.published).to contain_exactly(published_event)
		end
	end
end
