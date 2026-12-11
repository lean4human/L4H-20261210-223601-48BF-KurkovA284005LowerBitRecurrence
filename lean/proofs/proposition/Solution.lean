-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Digit.KurkovLowerBitRecurrence

open D5.S1.Digit.KurkovWeightProductBinomial (a)
open D5.S1.Digit.DyadicRowPolynomialRecurrence (wt)

theorem wishpool_solution : wishpool_target_prop := by
  simp only [wishpool_target_prop]
  intro b hb0 hb1 hbStep n hn
  have upstream := D5.S1.Digit.KurkovLowerBitRecurrence.result
  have sameSequence : b = a := by
    funext j
    induction j using Nat.strong_induction_on with
    | h j ih =>
      by_cases hj0 : j = 0
      · subst j
        exact hb0.trans upstream.1.symm
      by_cases hj1 : j = 1
      · subst j
        exact hb1.trans upstream.2.1.symm
      have hj : 1 < j := by omega
      have half_lt : j / 2 < j := Nat.div_lt_self (by omega) (by decide)
      calc
        b j = (1 + wt j) * b (j / 2) := hbStep j hj
        _ = (1 + wt j) * a (j / 2) := by rw [ih _ half_lt]
        _ = a j := (upstream.2.2.1 j hj).symm
  rw [sameSequence]
  exact upstream.2.2.2 n hn
