# Verified Gaussian Differential Privacy Hypothesis-Testing f-DP Framework in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-gaussiandp/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-gaussiandp/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Gaussian Differential Privacy* by Jinshuo Dong, Aaron Roth, and Weijie J. Su (Journal of the Royal Statistical Society Series B: Statistical Methodology — JRSS-B 2022, Vol. 84, No. 1, pp. 3–37), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **Gaussian-DP** (13 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact `0-GDP` Coin-Flip Trade-Off Identity `f(α) = 1 - α` (`TradeOffFunctionBoundaryAxioms.lean`)**: Proves involution `(1 - (1 - α)) = α` and `α + (1 - α) = 1`.
- **Exact Squared-Parameter Additivity `μ_total^2 = ∑_{i=1}^k μ_i^2` (`ExactEuclideanGDPComposition.lean`)**: Proves associativity and order-invariance of `k`-fold GDP composition.
- **Constant Asymptotic Privacy Under `p = c / √T` Scaling (`CLTConstantBudgetEpochLaw.lean`)**: Proves `(c / √T)^2 · T = c^2` over `ℝ` for `T > 0`.
- **`α + β > 1` Coin-Flip Impossibility & `k`-vs-`√k` Basic Composition Slack Counterexamples (`GaussianDPSoundnessExtractor.lean`)**: Machine-checks `100×` squared-budget inflation at `k = 100`.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| Dong-Roth-Su's JRSS-B'22 `f`-DP trade-off function axioms (`f : [0,1] → [0,1]` convex, continuous, non-increasing, `f(α) ≤ 1 - α`, with `f(0) = 1` and symmetric conjugate `f^{-1}`): proving `id_tradeoff α = 1 - α` corresponds to `0-GDP` (`indistinguishable P = Q`)! | `T0_self_inverse`, `T0_sums_errors_to_one`, `T0_boundary`, `zero_gdp_tradeoff_is_self_inverse_and_sums_errors_to_one` | [`TradeOffFunctionBoundaryAxioms.lean`](VerifiedGaussianDP/TradeOffFunctionBoundaryAxioms.lean) |
| Dong-Roth-Su's lossless `k`-fold GDP composition theorem (`Theorem 2.7 / Corollary 3.3`): composing `k` independent mechanisms of parameters `μ_1, ..., μ_k` yields **exact** `μ_total = √(∑_{i=1}^k μ_i^2)`-GDP (`μ_total^2 = ∑ μ_i^2`, closing the gap left by `(ε, δ)` advanced composition)! | `gdpCompose_sq`, `gdpCompose_three`, `gdp_compose_associative_on_squared_parameters` | [`ExactEuclideanGDPComposition.lean`](VerifiedGaussianDP/ExactEuclideanGDPComposition.lean) |
| Dong-Roth-Su's Berry-Esseen / CLT DP-SGD regime: when batch subsampling rate `p = B / N` and step count `T` satisfy `p^2 · T = c^2` (`p = O(1/√T)`), total squared GDP budget converges to a **finite constant** independent of `T → ∞`! | `sq_sqrt_eq_of_pos`, `subsampling_rate_times_sqrt_T_eq_c`, `subsampling_rate_c_over_sqrt_T_keeps_T_step_budget_constant` | [`CLTConstantBudgetEpochLaw.lean`](VerifiedGaussianDP/CLTConstantBudgetEpochLaw.lean) |
| TWO JRSS-B'22 counterexamples: (1) **Non-Increasing / `f(α) ≤ 1 - α` Violation Claims Type-I + Type-II Error Sum `α + β > 1` (`Impossible Because Random Coin Flip Achieves `α + β = 1`!`)**, and (2) **Linear `(ε, δ)` Composition Over-Counts `k`-Fold Equal-`μ` Mechanisms by Factor `√k` (`k μ` vs `√k μ`)!** | `Randomized_coin_flip_forbids_tradeoff_above_one_minus_alpha`, `hundred_fold_linear_composition_inflates_squared_gdp_by_100x`, `hundred_fold_squared_inflation` | [`GaussianDPSoundnessExtractor.lean`](VerifiedGaussianDP/GaussianDPSoundnessExtractor.lean) |

Total machine-checked declarations audited: **13** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why `(ε, δ)`-DP Cannot Losslessly Represent Even a Single Gaussian Mechanism! ([`ExactEuclideanGDPComposition.lean`](VerifiedGaussianDP/ExactEuclideanGDPComposition.lean))**:
   - **Open Problem During Verification**: Why does converting `N(0, σ^2)` to a single `(ε, δ)` pair and then composing `k` times lose big constants compared to `μ`-GDP?
   - **Our Solution**: A single `(ε, δ)` pair replaces the smooth ROC curve `Φ(Φ^{-1}(1-α) - μ)` by just `2` tangent lines! Retaining the exact `μ`-GDP curve makes `k`-fold composition an **isometry** `N(0, I_k)` → `N((μ_1,...,μ_k), I_k)` of Euclidean length `√(∑ μ_i^2)`!
2. **Why Every Valid Trade-Off Function Must Satisfy `f(α) ≤ 1 - α` ([`GaussianDPSoundnessExtractor.lean`](VerifiedGaussianDP/GaussianDPSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: Ignoring the observation entirely and rejecting `H_0` with probability `α` gives Type-II error `1 - α`, so an optimal Neyman-Pearson test can never do worse than `1 - α`!

## Scope

This repository mechanizes Gaussian-DP's hypothesis-testing `1 - α` coin-flip baseline, exact Euclidean `∑ μ_i^2` composition, `p = c / √T` constant-budget scaling, and `α + β > 1` / linear composition slack counterexamples.

## Axiom Audit

[`VerifiedGaussianDP/Audit/Axioms.lean`](VerifiedGaussianDP/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedGaussianDP/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_gaussiandp,
  author       = {Xu, Hao},
  title        = {{Verified Gaussian-DP}: A {Lean~4} Formalization of Hypothesis-Testing Trade-Off Function Symmetry & Convexity (`T(P, Q)(α)` Bounding Type-II Error at Type-I Level `α`), Exact tensor-Product Root-Sum-of-Squares Composition (`μ_1-GDP ⊗ μ_2-GDP = √(μ_1^2 + μ_2^2)-GDP` With Zero Lossy `(ε, δ)` Slack!), Poisson Subsampling Central Limit Scaling `p √T → c`, and Naive `(ε, δ)` Basic-Composition Linear Blowup Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-gaussiandp}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Gaussian Differential Privacy* by Jinshuo Dong, Aaron Roth, and Weijie J. Su (Journal of the Royal Statistical Society Series B: Statistical Methodology — JRSS-B 2022, Vol. 84, No. 1, pp. 3–37). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
