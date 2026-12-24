import ToricConicOpt.ConfinementLayerTower

/-!
# QOU.Molecular.AdiabaticConfinement — the three parts of
`thm:adiabatic-confinement-gap-stability` in one declaration

The parts are proved separately in `QOU.MathlibInfra.ConfinementLayerTower`
(`ToricConicOpt/ConfinementLayerTower.lean`): `reduced_cost_fiber_invariance`,
`lp_optimality_of_complementary_slackness`, `reduced_cost_eq_cost_on_kernel`,
`hierarchical_confinement_of_gap_gt_perturbation` and
`cross_layer_flip_of_perturbation_gt_gap`. `adiabatic_confinement_gap_stability`
conjoins them for one confinement layer `(A, c)` and adds the lower margin
`Δ − |δ_V| ≤ c(g) + δ_V` of part 2 over an ordered ring (the library states the
margin only over a field). `adiabatic_ratio_lt_one_iff` is the field-level
equivalence of the two forms of the part-2 hypothesis.

## Scope

The perturbation `δ_V(g)` is a given element of `K`, exactly as in the statement.
Nothing here bounds `δ_V(g)` in terms of an operator perturbation (no Weyl- or
Kato-type spectral estimate is claimed or used): the theorem is the order-theoretic
comparison of a fixed gap with a given perturbation, together with the LP identity
that makes the cost of a charge-neutral move independent of the shadow prices.

Base ring (§7c): `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`; a field only
for the ratio form. No measured values.

-- Ref: [dantzig-wolfe1960] https://doi.org/10.1287/opre.8.1.101
-- Ref: [bertsimas1997] https://www.isbns.net/isbn/9781886529199 (LP weak duality)
-/

namespace QOU.Molecular.AdiabaticConfinement

open QOU.MathlibInfra.ConfinementLayerTower

/-- **Theorem `thm:adiabatic-confinement-gap-stability`.** For a confinement layer with
integer charge matrix `A` and cost vector `c` over a strictly ordered commutative ring:

1. (fiber invariance) configurations in one conservation fiber have the same
   reduced-cost and bare-cost difference for every shadow-price vector `y`; and
   (LP optimality) a feasible `u*` with nonnegative reduced costs and complementary
   slackness has `c(u*) = bᵀy* ≤ c(u)` for every feasible `u`;
2. (gap stability) for a charge-neutral move `g` the cost `c(g)` equals its reduced
   cost under every `y`; and if `0 < Δ ≤ c(g)` and `|δ_V| < Δ`, then
   `0 < Δ − |δ_V| ≤ c(g) + δ_V`, so `c(g) + δ_V > 0`;
3. (deconfinement flip) if `c(g) ≤ Δ` and `Δ < −δ_V`, then `c(g) + δ_V < 0`. -/
theorem adiabatic_confinement_gap_stability {d m : ℕ} {K : Type*}
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (A : Matrix (Fin d) (Fin m) ℤ) (c : Fin m → K) :
    -- Part 1, fiber invariance
    (∀ (y : Fin d → K) (u v : Fin m → ℤ), Matrix.mulVec A u = Matrix.mulVec A v →
      configCost (reducedCost A c y) (u - v) = configCost c (u - v)) ∧
    -- Part 1, LP optimality of a complementary-slackness pair
    (∀ (b : Fin d → ℤ) (u_star : Fin m → ℕ) (y_star : Fin d → K),
      Matrix.mulVec A (natConfigToInt u_star) = b →
      (∀ j, 0 ≤ reducedCost A c y_star j) →
      (∀ j, (u_star j : K) * reducedCost A c y_star j = 0) →
      configCost c (natConfigToInt u_star) = dualObj b y_star ∧
        ∀ u : Fin m → ℕ, Matrix.mulVec A (natConfigToInt u) = b →
          configCost c (natConfigToInt u_star) ≤ configCost c (natConfigToInt u)) ∧
    -- Part 2, gap stability of a charge-neutral move
    (∀ g : Fin m → ℤ, Matrix.mulVec A g = 0 →
      (∀ y : Fin d → K, configCost (reducedCost A c y) g = configCost c g) ∧
      ∀ Δ δ_V : K, 0 < Δ → Δ ≤ configCost c g → |δ_V| < Δ →
        0 < Δ - |δ_V| ∧ Δ - |δ_V| ≤ configCost c g + δ_V ∧ 0 < configCost c g + δ_V) ∧
    -- Part 3, deconfinement flip
    (∀ (g : Fin m → ℤ) (Δ δ_V : K), configCost c g ≤ Δ → Δ < -δ_V →
      configCost c g + δ_V < 0) := by
  refine ⟨fun y u v huv => reduced_cost_fiber_invariance A c y huv,
    fun b u_star y_star hf hd hcs =>
      lp_optimality_of_complementary_slackness A c b u_star y_star hf hd hcs,
    fun g hg => ⟨fun y => reduced_cost_eq_cost_on_kernel A c y hg, ?_⟩,
    fun g Δ δ_V hle hdr => cross_layer_flip_of_perturbation_gt_gap c g Δ δ_V hle hdr⟩
  intro Δ δ_V hΔ hgap hpert
  have hlow : -|δ_V| ≤ δ_V := neg_abs_le δ_V
  refine ⟨by linarith, by linarith,
    hierarchical_confinement_of_gap_gt_perturbation c g Δ δ_V hΔ hgap hpert⟩

/-- Over a linearly ordered field the two forms of the part-2 hypothesis agree:
for `Δ > 0`, `η := |δ_V| / Δ < 1` if and only if `|δ_V| < Δ`. -/
theorem adiabatic_ratio_lt_one_iff {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] {Δ δ_V : K} (hΔ : 0 < Δ) :
    |δ_V| / Δ < 1 ↔ |δ_V| < Δ := by
  exact div_lt_one₀ hΔ

end QOU.Molecular.AdiabaticConfinement
