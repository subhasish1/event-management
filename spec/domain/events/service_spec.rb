require "rails_helper"

RSpec.describe Events::Service do
  let(:adapter) { Billetto::TestAdapter.new }
  let(:service) { described_class.new(adapter: adapter) }

  describe "#import_events" do
    before do
      allow(EventReadModel).to receive(:upsert)
    end

    it "persists valid events" do
      expect {
        service.send(:import_events)
      }.to change(Event, :count).by(4)

      event = Event.find_by!(billetto_event_id: "1904358")
      expect(event.title).to eq("En herlig dag med Skidt og Pyt")
      expect(event.start_time.iso8601).to eq("2026-07-21T08:00:00Z")
    end

    it "syncs only published events to read model" do
      service.send(:import_events)

      expect(Event.count).to eq(4)
      expect(EventReadModel).to have_received(:upsert).exactly(3).times
    end

    it "raises error when API fails" do
      failing_adapter = instance_double(Billetto::Adapter)
      allow(failing_adapter).to receive(:fetch_events)
        .and_raise(Billetto::Error.new("API down"))

      expect {
        described_class.new(adapter: failing_adapter).send(:import_events)
      }.to raise_error(Billetto::Error)
    end
  end
end