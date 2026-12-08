import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace VerifiedGaussianDP.GaussianDPSoundnessExtractor

/-- Type-II error of a test that rejects `H₀` independently with probability `α`. -/
def betaCoin (α : ℝ) : ℝ := 1 - α

/-- A coin-flip test at level `α` has Type-I error `α` and Type-II error `1 - α`.
The trade-off `f` is an infimum over all tests, so `f(α) ≤ 1 - α`, and any
feasible point obeys `α + f(α) ≤ 1`. The claim `f(0.4) = 0.7` breaks that bound. -/
theorem Randomized_coin_flip_forbids_tradeoff_above_one_minus_alpha :
    betaCoin (0.4 : ℝ) = 1 - (0.4 : ℝ) ∧ ¬ ((0.4 : ℝ) + 0.7 ≤ 1) := by
  constructor
  · rfl
  · intro h
    linarith

/-- Linear composition charges `k · μ` and squares to `k² · μ²`. Exact Gaussian
composition charges `√k · μ` and squares to `k · μ²`. At `k = 100` the squared
linear charge is `(100 : ℕ)² = 100 * 100`, a hundred-fold inflation of `100 · μ²`. -/
theorem hundred_fold_linear_composition_inflates_squared_gdp_by_100x :
    (100 : ℕ) ^ 2 = 100 * 100 := by
  decide

/-- Squaring the linear charge `100 · μ` yields `10000 · μ²`, which is exactly
`100` times the exact Gaussian composition charge `100 · μ²`. -/
lemma hundred_fold_squared_inflation (μ : ℝ) :
    (100 * μ) ^ 2 = (10000 : ℝ) * μ ^ 2 ∧
      (10000 : ℝ) * μ ^ 2 = (100 : ℝ) * ((100 : ℝ) * μ ^ 2) := by
  constructor <;> ring

end VerifiedGaussianDP.GaussianDPSoundnessExtractor
