import Mathlib

def wishpool_target_prop : Prop := (
∀ (ε : ℝ), 0 < ε →
  ∃ K N : ℕ, ∀ n : ℕ, N ≤ n →
    ((Nat.divisors n).filter (fun d : ℕ =>
      (n : ℝ) ^ (1 / 2 : ℝ) < (d : ℝ) ∧
      (d : ℝ) < (n : ℝ) ^ (1 / 2 : ℝ) + (n : ℝ) ^ (1 / 2 - ε : ℝ))).card ≤ K
)
