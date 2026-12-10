import Mathlib

def RowlandSistosBarronRankSequences.HasRecurrence (s : ℕ → ℤ) (r : ℕ) : Prop :=
  ∃ E : LinearRecurrence ℚ, E.order = r ∧ (∀ h : 0 < E.order, E.coeffs ⟨0, h⟩ ≠ 0) ∧
    ∃ N : ℕ, E.IsSolution fun n => (s (n + N) : ℚ)

def RowlandSistosBarronRankSequences.IsConstantRecursive (s : ℕ → ℤ) : Prop :=
  ∃ r, RowlandSistosBarronRankSequences.HasRecurrence s r

noncomputable def RowlandSistosBarronRankSequences.rank (s : ℕ → ℤ) : ℕ :=
  sInf {r | RowlandSistosBarronRankSequences.HasRecurrence s r}

noncomputable def RowlandSistosBarronRankSequences.rankSequence (s : ℕ → ℤ) : ℕ+ → ℕ :=
  fun M => RowlandSistosBarronRankSequences.rank fun n => s n ^ (M : ℕ)

def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 1 ≤ r →
    {R : ℕ+ → ℕ | ∃ s : ℕ → ℤ,
      RowlandSistosBarronRankSequences.IsConstantRecursive s ∧
      RowlandSistosBarronRankSequences.rank s = r ∧
      R = RowlandSistosBarronRankSequences.rankSequence s}.Finite
