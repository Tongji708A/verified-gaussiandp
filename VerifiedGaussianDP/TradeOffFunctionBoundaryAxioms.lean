import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace VerifiedGaussianDP.TradeOffFunctionBoundaryAxioms

/-- Dong–Roth–Su 0-GDP coin-flip trade-off baseline `T(P, P)(α) = 1 - α`. -/
def T0 (α : ℝ) : ℝ := 1 - α

/-- Symmetric conjugate: `T0` is an involution, so `f⁻¹ = f`. -/
lemma T0_self_inverse (α : ℝ) : T0 (T0 α) = α := by
  unfold T0
  ring

/-- Type-I and Type-II errors sum to one. -/
lemma T0_sums_errors_to_one (α : ℝ) : α + T0 α = 1 := by
  unfold T0
  ring

/-- Boundary values of the coin-flip baseline. -/
lemma T0_boundary : T0 0 = 1 ∧ T0 1 = 0 := by
  unfold T0
  constructor <;> ring

/-- The baseline is its own symmetric conjugate, Type-I and Type-II errors sum to one,
and the boundary values are `T0 0 = 1` and `T0 1 = 0`. -/
theorem zero_gdp_tradeoff_is_self_inverse_and_sums_errors_to_one (α : ℝ) :
    T0 (T0 α) = α ∧ α + T0 α = 1 ∧ T0 0 = 1 ∧ T0 1 = 0 :=
  ⟨T0_self_inverse α, T0_sums_errors_to_one α, T0_boundary.1, T0_boundary.2⟩

end VerifiedGaussianDP.TradeOffFunctionBoundaryAxioms
