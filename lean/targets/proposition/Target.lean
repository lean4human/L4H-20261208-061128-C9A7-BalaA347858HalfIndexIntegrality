import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Data.Nat.Factorial.Basic

/-- Peter Bala's A347858 with fractional factorials interpreted via the real Gamma function. -/
noncomputable def a347858 (n : ℕ) : ℝ :=
  (Nat.factorial (9 * n) : ℝ) /
      ((Nat.factorial (3 * n) : ℝ) * (Nat.factorial (2 * n) : ℝ)) *
    (Real.Gamma (1 + (n : ℝ) / 2) / Real.Gamma (1 + 9 * (n : ℝ) / 2))

/-- Integrality of every term of A347858, starting at index zero. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∃ z : ℤ, (z : ℝ) = a347858 n
