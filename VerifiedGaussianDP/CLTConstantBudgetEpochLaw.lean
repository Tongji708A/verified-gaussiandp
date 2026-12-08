import Mathlib.Data.Real.Sqrt -- deprecated_module: ignore
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

namespace VerifiedGaussianDP.CLTConstantBudgetEpochLaw

/-- For a positive horizon, squaring the square root recovers the horizon. -/
lemma sq_sqrt_eq_of_pos {T : ℝ} (hT : 0 < T) : (Real.sqrt T) ^ 2 = T :=
  Real.sq_sqrt (le_of_lt hT)

/-- The constant `c` is recovered by multiplying the subsampling rate by `√T`. -/
lemma subsampling_rate_times_sqrt_T_eq_c (c : ℝ) {T : ℝ} (hT : 0 < T) :
    (c / Real.sqrt T) * Real.sqrt T = c := by
  have hsqrt : (Real.sqrt T) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hT)
  field_simp [hsqrt]

/-- Dong–Roth–Su: with subsampling rate `p = c / √T`, the `T`-step budget `p² T` stays `c²`. -/
theorem subsampling_rate_c_over_sqrt_T_keeps_T_step_budget_constant
    (c : ℝ) {T : ℝ} (hT : 0 < T) (p : ℝ) (hp : p = c / Real.sqrt T) :
    (p ^ 2) * T = c ^ 2 := by
  have hsq : (Real.sqrt T) ^ 2 = T := sq_sqrt_eq_of_pos hT
  rw [hp]
  calc
    (c / Real.sqrt T) ^ 2 * T = c ^ 2 / (Real.sqrt T) ^ 2 * T := by field_simp
    _ = c ^ 2 / T * T := by rw [hsq]
    _ = c ^ 2 := by field_simp [ne_of_gt hT]

end VerifiedGaussianDP.CLTConstantBudgetEpochLaw
