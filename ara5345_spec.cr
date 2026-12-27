require "spec"
require "../src/ara5345"

describe Ara5345 do
  it "identifies itself in three languages" do
    Ara5345.summary("en").should contain("ARA 5345")
    Ara5345.summary("pt").should contain("ARA 5345")
    Ara5345.summary("es").should contain("ARA 5345")
  end

  it "has ideas in EN, PT and ES" do
    Ara5345::IDEAS.size.should eq(4)
    Ara5345::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5345.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5345::Task.new("a", true), Ara5345::Task.new("b")]
    Ara5345.tasks_done(tasks).should eq(1)
    guests = [Ara5345::Guest.new("Ana", 1, true), Ara5345::Guest.new("Bob", 2)]
    Ara5345.confirmed_count(guests).should eq(1)
    Ara5345.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5345.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5345::Moment.new("20:00", "toast"), Ara5345::Moment.new("19:00", "arrival")]
    Ara5345.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5345.search_ideas("", "en").size.should eq(4)
    Ara5345.privacy_note("en").should contain("device")
    Ara5345.privacy_note("pt").should contain("aparelho")
    Ara5345.privacy_note("es").should contain("dispositivo")
  end
end
