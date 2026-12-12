-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233258Strip

open D5.S3.Combinatorics.TraceAvoidingArrays

private theorem hardinA233258Count_eq (n : ℕ) :
    hardinA233258Count n = HardinA233258Strip.a n := by
  unfold hardinA233258Count HardinA233258Strip.a
  apply congrArg Finset.card
  apply Finset.ext
  intro A
  have legal_iff : hardinA233258Legal A ↔ HardinA233258Strip.Legal A := by
    unfold hardinA233258Legal HardinA233258Strip.Legal
      hardinA233258Normal HardinA233176Ladder.normal
    rfl
  constructor
  · intro h
    have legal := (Finset.mem_filter.mp h).2
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ A, legal_iff.mp legal⟩
  · intro h
    have legal := (Finset.mem_filter.mp h).2
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ A, legal_iff.mpr legal⟩

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, hardinA233258Count_eq] using HardinA233258Strip.result
