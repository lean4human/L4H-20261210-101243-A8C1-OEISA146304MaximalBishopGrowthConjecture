import Mathlib

abbrev A146304Cell (n : ℕ) := Fin n × Fin n

def a146304Difference {n : ℕ} (p : A146304Cell n) : ℤ :=
  (p.1.val : ℤ) - p.2.val

def a146304DiagonalSum {n : ℕ} (p : A146304Cell n) : ℤ :=
  (p.1.val : ℤ) + p.2.val

def a146304BishopGraph (n : ℕ) : SimpleGraph (A146304Cell n) where
  Adj p q := p ≠ q ∧
    (a146304Difference p = a146304Difference q ∨
      a146304DiagonalSum p = a146304DiagonalSum q)
  symm := ⟨by
    intro p q h
    exact ⟨h.1.symm, h.2.elim (fun h => Or.inl h.symm) (fun h => Or.inr h.symm)⟩⟩
  loopless := ⟨by intro p h; exact h.1 rfl⟩

/-- Independent sets maximal under inclusion on the fixed board. -/
def A146304Placement (n : ℕ) :=
  {s : Finset (A146304Cell n) // (a146304BishopGraph n).IsIndepSet (s : Set (A146304Cell n)) ∧
    ∀ t : Finset (A146304Cell n),
      (a146304BishopGraph n).IsIndepSet (t : Set (A146304Cell n)) → s ⊆ t → t ⊆ s}

noncomputable instance (n : ℕ) : Fintype (A146304Placement n) := by
  classical
  unfold A146304Placement
  infer_instance

noncomputable def a146304Count (n : ℕ) : ℕ :=
  Fintype.card (A146304Placement n)

def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∃ N : ℕ, 1 ≤ N ∧
    ∀ n : ℕ, N ≤ n → (a146304Count n : ℝ) ≤ C * (n : ℝ) ^ (n - 1)
