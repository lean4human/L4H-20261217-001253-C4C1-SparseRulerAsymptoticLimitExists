import Mathlib

def restrictedDifferenceBasis (N : ℕ) (A : Finset ℕ) : Prop :=
  A ⊆ Finset.range (N + 1) ∧
    ∀ d : ℕ, d ≤ N → ∃ a ∈ A, ∃ b ∈ A, a = b + d

noncomputable def sparseRulerMarkCount (N : ℕ) : ℕ :=
  sInf {k : ℕ | ∃ A : Finset ℕ, restrictedDifferenceBasis N A ∧ A.card = k}

def wishpool_target_prop : Prop :=
  ∃ L : ℝ,
    Filter.Tendsto (fun N : ℕ => (sparseRulerMarkCount N : ℝ) / Real.sqrt (N : ℝ))
      Filter.atTop (nhds L)
