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
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, hardinA233258Legal,
    HardinA233258Strip.Legal, hardinA233258Normal, HardinA233176Ladder.normal]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, hardinA233258Count_eq] using HardinA233258Strip.result
