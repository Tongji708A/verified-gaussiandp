import Mathlib.Data.Real.Sqrt -- deprecated_module: ignore
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

namespace VerifiedGaussianDP.ExactEuclideanGDPComposition

/-- Lossless Euclidean GDP composition `μ₁ ⊗ μ₂ = √(μ₁² + μ₂²)`. -/
noncomputable def gdpCompose (μ1 μ2 : ℝ) : ℝ := Real.sqrt (μ1 ^ 2 + μ2 ^ 2)

/-- Squaring the Euclidean composition recovers the sum of squared parameters. -/
lemma gdpCompose_sq (μ1 μ2 : ℝ) : (gdpCompose μ1 μ2) ^ 2 = μ1 ^ 2 + μ2 ^ 2 := by
  unfold gdpCompose
  exact Real.sq_sqrt (by positivity)

/-- Composition of three GDP parameters is the Euclidean norm of the triple. -/
lemma gdpCompose_three (μ1 μ2 μ3 : ℝ) :
    gdpCompose (gdpCompose μ1 μ2) μ3 = Real.sqrt (μ1 ^ 2 + μ2 ^ 2 + μ3 ^ 2) := by
  unfold gdpCompose
  rw [Real.sq_sqrt (by positivity)]

/-- Squared parameters add, so composition of three parameters is the Euclidean norm. -/
theorem gdp_compose_associative_on_squared_parameters (μ1 μ2 μ3 : ℝ) :
    (gdpCompose μ1 μ2) ^ 2 = μ1 ^ 2 + μ2 ^ 2 ∧
      gdpCompose (gdpCompose μ1 μ2) μ3 = Real.sqrt (μ1 ^ 2 + μ2 ^ 2 + μ3 ^ 2) :=
  ⟨gdpCompose_sq μ1 μ2, gdpCompose_three μ1 μ2 μ3⟩

end VerifiedGaussianDP.ExactEuclideanGDPComposition
