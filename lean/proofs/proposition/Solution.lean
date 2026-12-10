-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Graph.Domination.BishopMaximalPlacementGrowth

open D5.S3.Combinatorics.Graph.Domination.BishopMaximalPlacementGrowth in
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  have count_eq (n : ℕ) : a146304Count n = count n := by
    unfold a146304Count count
    exact Fintype.card_congr
      (show A146304Placement n ≃ Placement n from Equiv.refl _)
  simpa only [wishpool_target_prop, claim, count_eq] using result
