import Mathlib

/-- The boundary values and interior recurrence of the integer triangle. -/
def ChenChenStepMEulerian.Source (m : ℤ) (T : ℕ → ℕ → ℤ) : Prop :=
  (∀ n, 1 ≤ n → T n 1 = 1 ∧ T n n = 1) ∧
  ∀ n k, 1 < k → k < n →
    T n k = (m * ((n : ℤ) - (k : ℤ)) + 1) * T (n - 1) (k - 1) +
      (m * ((k : ℤ) - 1) + 1) * T (n - 1) k

/-- Existence and nonnegativity on every positive even row of every solution. -/
def ChenChenStepMEulerian.ParityPositivity (m : ℤ) : Prop :=
  (∃ T, ChenChenStepMEulerian.Source m T) ∧
    ∀ T, ChenChenStepMEulerian.Source m T → ∀ n, 1 ≤ n → Even n →
      ∀ k, 1 ≤ k → k ≤ n → 0 ≤ T n k

/-- The three conjectures in OEIS A392664, A392665 and A392666. -/
def wishpool_target_prop : Prop :=
  ChenChenStepMEulerian.ParityPositivity (-3) ∧
    ChenChenStepMEulerian.ParityPositivity (-4) ∧
    ChenChenStepMEulerian.ParityPositivity (-5)
