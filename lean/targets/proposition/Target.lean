import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let wt (n : ℕ) : ℕ := (Nat.digits 2 n).sum
  ∀ a : ℕ → ℕ,
    a 0 = 1 →
    a 1 = 2 →
    (∀ n : ℕ, 1 < n → a n = (1 + wt n) * a (n / 2)) →
    ∀ n : ℕ, 1 < n →
      a n = 2 * a (n - 2 ^ Nat.log 2 n) +
        ∑ k ∈ Finset.range (Nat.log 2 n),
          a (n - 2 ^ Nat.log 2 n + 2 ^ k * (1 - n / 2 ^ k % 2))
