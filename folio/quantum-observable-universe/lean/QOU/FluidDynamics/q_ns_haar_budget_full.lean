import QOU.FluidDynamics.q_ns_haar_field_invariance_full
import QOU.FluidDynamics.q_ns_block_viscous_dissipation
import Mathlib.Algebra.Field.IsField

/-!
# QOU.FluidDynamics.q_ns_haar_budget_full — the Haar budget identity on all of `O_q(SU(2))`

Bean `qou-q3dc` (q-NS Part A, `conj:regularity-breakdown`), point 1: identify the budget
integrands with terms of an energy budget, now on the whole algebra.

`OqSU2BudgetLittleQJacobi` proved the off-diagonal budget `h(X₊a · X₋b) = −q⁻² h(a · L b)`
on the Cartan block `K[ζ]` only, and `q_ns_block_viscous_dissipation` turned it into the
energy rate of `u̇ = −νLu` there. `q_ns_haar_field_invariance_full` (#9731) now gives
`h ∘ X₊ = h ∘ X₋ = h ∘ X₀ = 0` on the whole algebra through the PBW basis. This file draws the
consequences, for `q` not a root of unity.

Write `T = θ_{q⁻¹, q}` for the twist of the twisted Leibniz rule
`X(fg) = Xf · T g + f · Xg`, `σ = θ_{q⁻², 1}` for the Haar modular automorphism, and
`L = X₊ ∘ X₋`.

## Results (sorry-free)

* `haarState_ibp_plus`, `haarState_ibp_minus`, `haarState_ibp_zero`: integration by parts,
  `h(X f · T g) = −h(f · X g)` for every `f, g` and `X ∈ {X₊, X₋, X₀}`.
* `lap_torus`: `L` commutes with every torus automorphism (the two scalars cancel).
* `haarState_budget_full`: **the budget identity on all of `O_q(SU(2))`**,
  `h(a · L b) = −q² · h(X₊a · X₋(T b))`. On `K[ζ]`, `T b = b` and this is the old identity.
* `haarState_lap_mul`: `h(L u · u) = h(u · L(σ u))` (Haar modularity, `L σ = σ L`).
* `energy_rate_full`: for `u̇ = −νLu`, the rate of `h(u · u)` is
  `ν q² · (h(X₊u · X₋(T u)) + h(X₊u · X₋(T σ u)))` on the whole algebra.
* `energy_rate_full_of_fixed`: if `T u = u` and `σ u = u`, the rate is `2νq² h(X₊u · X₋u)`.
* `energy_rate_full_dissipates`: with `haarState_plusMinus_nonpos` (`OqSU2BudgetSign`) the
  rate is `≤ 0` for `u* = u` in that block, `ν ≥ 0`, `0 < q ≠ 1`.

## Reading in the PBW basis

`θ_{u,v}` scales the PBW monomial of index `(a, b, c)` by `u^a v^(b−c)` (`torus_mono`). So on
a weight-homogeneous `u` of weight `(a, b − c)`, `T u = q^{(b−c)−a} u` and `σ u = q^{−2a} u`,
and the budget pairs block `w` with block `−w`. The fixed case is the weight-zero block
`span{β^b γ^b} = K[ζ]`. This is not stated as a separate theorem here.

## Not established

* Any identification of `L` with the corpus's `Δ_q`, or of `ν` with `ν_q = (1 − q⁻¹)/2`:
  `d_q`, `δ_q`, `∇_q` are not defined on `O_q(SU(2))` in the corpus.
* The Cartan scale. The Cartan field `c⁻¹(ε − χ_{s²})` of `OqSU2BudgetSign` has its sign
  for every `s` and `c`, and the twist `s² = q⁻¹` here is the one the off-diagonal fields
  carry. Nothing in this budget fixes `c`, so nothing here selects `ħ_q`.
* Part A, and any triad transfer rate.

Everything is algebraic, so the file stays out of `QOU/Transcendental/`. No empirical
value enters any proof.

-- Ref: [woronowicz1987-twisted-su2]
-- Ref: [leitner2026] (`conj:regularity-breakdown`)
-/

namespace QOU.FluidDynamics.HaarBudgetFull

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.HaarFieldInvarianceFull

section Ring

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- `L` commutes with every torus automorphism. -/
theorem lap_torus (u v : Rˣ) (x : OqSU2 R q) :
    torusScaleAlgHom q u v (lap q x) = lap q (torusScaleAlgHom q u v x) := by
  rw [lap_apply, lap_apply, torus_fieldPlus, torus_fieldMinus, map_smul, smul_smul]
  have h : (u : R) * ((v⁻¹ : Rˣ) : R) * ((v : R) * ((u⁻¹ : Rˣ) : R)) = 1 := by
    calc (u : R) * ((v⁻¹ : Rˣ) : R) * ((v : R) * ((u⁻¹ : Rˣ) : R))
        = ((u : R) * ((u⁻¹ : Rˣ) : R)) * (((v⁻¹ : Rˣ) : R) * (v : R)) := by ring
      _ = 1 := by rw [Units.mul_inv, Units.inv_mul, one_mul]
  rw [h, one_smul]

private theorem neg_leibniz {A : Type*} [Ring A] (a b c d : A) :
    -a * c + d * -b = -(d * b + a * c) := by
  rw [neg_mul, mul_neg, neg_add, add_comm]

/-- **The star exchanges the raising and the lowering field.** `X₊(x*) = -T((X₋ x)*)` for every `x`,
over every commutative ring. Both sides obey `D(xy) = D(y) · T(x*) + y* · D(x)`. -/
theorem fieldPlus_compactStar (x : OqSU2 R q) :
    fieldPlus q (compactStar q x) =
      -torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ (compactStar q (fieldMinus q x)) := by
  obtain ⟨pa, pb, pg, pd⟩ := fieldPlus_generators (R := R) q
  obtain ⟨ma, mb, mg, md⟩ := fieldMinus_generators (R := R) q
  obtain ⟨ta, tb, tg, td⟩ := field_twist_generators (R := R) q
  induction x using induction_gen with
  | halg r =>
    rw [compactStar_algebraMap, Algebra.algebraMap_eq_smul_one, map_smul, map_smul, fieldPlus_one,
      fieldMinus_one, smul_zero, map_zero, map_zero, neg_zero]
  | hα =>
    rw [compactStar_alpha, pd, ma, compactStar_beta, map_smul, tg, smul_smul, neg_mul,
      Units.mul_inv]
    exact ((neg_eq_iff_eq_neg.2 (neg_smul (R := R) (M := OqSU2 R q) _ _)).trans (one_smul R _)).symm
  | hβ => rw [compactStar_beta, map_smul, pg, mb, smul_zero, map_zero, map_zero, neg_zero]
  | hγ =>
    rw [compactStar_gamma, map_smul, pb, mg, compactStar_delta, ta]
    exact neg_smul (R := R) (M := OqSU2 R q) _ _
  | hδ => rw [compactStar_delta, pa, md, map_zero, map_zero, neg_zero]
  | hadd x y hx hy =>
    rw [map_add, map_add, map_add, map_add, map_add, hx, hy]
    exact (neg_add _ _).symm
  | hmul x y hx hy =>
    have h' : torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ (compactStar q (torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ y)) =
        compactStar q y := by
      rw [compactStar_torusScale]
      have h2 : (torusScaleAlgHom q q⁻¹ q⁻¹⁻¹).comp (torusScaleAlgHom q q⁻¹⁻¹ q⁻¹⁻¹⁻¹) =
          AlgHom.id R (OqSU2 R q) := by
        rw [torusScaleAlgHom_comp, inv_mul_cancel, inv_mul_cancel, torusScale_one]
      exact AlgHom.congr_fun h2 (compactStar q y)
    rw [compactStar_mul, field_leibniz, hx, hy, field_leibniz, map_add, compactStar_mul,
      compactStar_mul, map_add, map_mul, map_mul, h']
    generalize torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ (compactStar q (fieldMinus q y)) = a
    generalize torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ (compactStar q (fieldMinus q x)) = b
    generalize torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ (compactStar q x) = c
    generalize compactStar q y = d
    exact neg_leibniz a b c d

end Ring

section Haar

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "T" => torusScaleAlgHom q q⁻¹ q⁻¹⁻¹

section Budget

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))
include hq

/-- Integration by parts for `X₊` on the whole algebra. -/
theorem haarState_ibp_plus (f g : OqSU2 K q) :
    haarState q (fieldPlus q f * T g) = -haarState q (f * fieldPlus q g) := by
  have h := haarState_fieldPlus_eq_zero q hq (f * g)
  rw [field_leibniz, map_add] at h
  linear_combination h

/-- Integration by parts for `X₋` on the whole algebra. -/
theorem haarState_ibp_minus (f g : OqSU2 K q) :
    haarState q (fieldMinus q f * T g) = -haarState q (f * fieldMinus q g) := by
  have h := haarState_fieldMinus_eq_zero q hq (f * g)
  rw [field_leibniz, map_add] at h
  linear_combination h

/-- Integration by parts for the Cartan field `X₀` on the whole algebra. -/
theorem haarState_ibp_zero (f g : OqSU2 K q) :
    haarState q (fieldZero q f * T g) = -haarState q (f * fieldZero q g) := by
  have h := haarState_fieldZero_eq_zero q hq (f * g)
  rw [field_leibniz, map_add] at h
  linear_combination h

/-- **The budget identity on all of `O_q(SU(2))`.** `h(a · L b) = −q² h(X₊a · X₋(T b))`. -/
theorem haarState_budget_full (a b : OqSU2 K q) :
    haarState q (a * lap q b) = -((q : K) * q) * haarState q (fieldPlus q a * fieldMinus q (T b)) := by
  have h := haarState_ibp_plus q hq a (fieldMinus q b)
  rw [torus_fieldMinus, mul_smul_comm, map_smul, smul_eq_mul] at h
  rw [lap_apply]
  simp only [inv_inv] at h
  linear_combination h

/-- `h(L u · u) = h(u · L(σ u))`. -/
theorem haarState_lap_mul (u : OqSU2 K q) :
    haarState q (lap q u * u) = haarState q (u * lap q (modularAut q u)) := by
  rw [haarState_modular q (qSqNum_isUnit_of_not_root q hq), modularAut, lap_torus]

/-- **Energy rate on the whole algebra.** For `u̇ = −νLu`,
`h(u̇ u) + h(u u̇) = ν q² (h(X₊u · X₋(T u)) + h(X₊u · X₋(T σ u)))`. -/
theorem energy_rate_full (ν : K) (u : OqSU2 K q) :
    haarState q ((-ν) • lap q u * u) + haarState q (u * ((-ν) • lap q u)) =
      ν * ((q : K) * q) * (haarState q (fieldPlus q u * fieldMinus q (T u)) +
        haarState q (fieldPlus q u * fieldMinus q (T (modularAut q u)))) := by
  rw [smul_mul_assoc, mul_smul_comm, map_smul, map_smul, smul_eq_mul, smul_eq_mul,
    haarState_lap_mul q hq, haarState_budget_full q hq, haarState_budget_full q hq]
  ring

/-- On `u` fixed by `T` and `σ` (the weight-zero block), the rate is `2νq² h(X₊u · X₋u)`. -/
theorem energy_rate_full_of_fixed (ν : K) (u : OqSU2 K q) (hT : T u = u)
    (hσ : modularAut q u = u) :
    haarState q ((-ν) • lap q u * u) + haarState q (u * ((-ν) • lap q u)) =
      2 * ν * ((q : K) * q) * haarState q (fieldPlus q u * fieldMinus q u) := by
  rw [energy_rate_full q hq, hσ, hT]
  ring

end Budget

end Haar

section Ordered

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] (q : Kˣ)

local notation "T" => torusScaleAlgHom q q⁻¹ q⁻¹⁻¹

/-- On a self-adjoint `u` fixed by `T`, `X₊u = -q⁻² (X₋u)*`. -/
theorem fieldPlus_eq_star_fieldMinus {R : Type*} [CommRing R] (q : Rˣ) (u : OqSU2 R q)
    (hu : compactStar q u = u) (hT : torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ u = u) :
    fieldPlus q u =
      (-(((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R))) • compactStar q (fieldMinus q u) := by
  have h1 := fieldPlus_compactStar q u
  have h2 := compactStar_torusScale q q⁻¹ q⁻¹⁻¹ u
  have h3 := compactStar_torusScale q q⁻¹⁻¹ q⁻¹⁻¹⁻¹ (fieldMinus q u)
  rw [hT, hu] at h2
  rw [torus_fieldMinus, ← h2, map_smul] at h3
  simp only [inv_inv] at h1 h3
  rw [hu, ← h3] at h1
  exact h1.trans (neg_smul (R := R) (M := OqSU2 R q) _ _).symm

/-- **The pair term has a sign for every `q > 0`, `q ≠ 1`.** For self-adjoint `u` fixed by `T`,
`h(X₊u · X₋u) = -q⁻² h((X₋u)* X₋u) ≤ 0`. No square root of `q` is used. -/
theorem haarState_pair_nonpos (hq0 : 0 < (q : K)) (hq1 : (q : K) ≠ 1) (u : OqSU2 K q)
    (hu : compactStar q u = u) (hT : T u = u) :
    haarState q (fieldPlus q u * fieldMinus q u) ≤ 0 := by
  rw [fieldPlus_eq_star_fieldMinus q u hu hT, smul_mul_assoc, map_smul, smul_eq_mul]
  exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.2 (mul_self_nonneg _))
    (haarState_star_mul_self_nonneg q hq0 hq1 _)

theorem isUnit_pow_sub_one (hq0 : 0 < (q : K)) (hq1 : (q : K) ≠ 1) (n : ℕ) (hn : 0 < n) :
    IsUnit ((q : K) ^ n - 1) :=
  (sub_ne_zero.2 fun h => hq1 ((pow_eq_one_iff_of_nonneg hq0.le hn.ne').1 h)).isUnit

/-- **Dissipation**, for self-adjoint `u` fixed by `T` and `σ`, for every `q > 0`, `q ≠ 1`. -/
theorem energy_rate_full_dissipates (hq0 : 0 < (q : K)) (hq1 : (q : K) ≠ 1) (ν : K) (hν : 0 ≤ ν)
    (u : OqSU2 K q) (hu : compactStar q u = u) (hT : T u = u) (hσ : modularAut q u = u) :
    haarState q ((-ν) • lap q u * u) + haarState q (u * ((-ν) • lap q u)) ≤ 0 :=
  (energy_rate_full_of_fixed q (isUnit_pow_sub_one q hq0 hq1) ν u hT hσ).trans_le
    (mul_nonpos_of_nonneg_of_nonpos (mul_nonneg (by positivity) (mul_self_nonneg _))
      (haarState_pair_nonpos q hq0 hq1 u hu hT))

/-- `K[βγ]` is fixed by every torus automorphism. -/
theorem torus_ev_fixed {R : Type*} [CommRing R] (q u v : Rˣ) (P : Polynomial R) :
    torusScaleAlgHom q u v (ev q P) = ev q P := by
  have h : (torusScaleAlgHom q u v).comp (ev q) = ev q :=
    Polynomial.algHom_ext (by
      simp [ev, zetaB, torusScaleAlgHom, smul_smul])
  exact AlgHom.congr_fun h P

/-- `h(u · L u) ≥ 0` for `u = P(βγ)`, for every `q > 0`, `q ≠ 1`. -/
theorem haarState_ev_lap_nonneg (hq0 : 0 < (q : K)) (hq1 : (q : K) ≠ 1) (P : Polynomial K) :
    0 ≤ haarState q (ev q P * lap q (ev q P)) := by
  rw [haarState_budget_full q (isUnit_pow_sub_one q hq0 hq1), torus_ev_fixed]
  exact mul_nonneg_of_nonpos_of_nonpos (neg_nonpos.2 (mul_self_nonneg _))
    (haarState_pair_nonpos q hq0 hq1 _ (BlockViscous.compactStar_ev q P) (torus_ev_fixed q _ _ P))

/-- **The Haar energy budget of `L = X₊ ∘ X₋` on `O_q(SU(2))`**, every item of
`prop:haar-energy-budget-q-laplacian`. Items (a), (b), (c) hold over a commutative ring in which every
`qⁿ - 1`, `n ≥ 1`, is a unit; item (d) over an ordered field for every `q > 0`, `q ≠ 1`. -/
theorem haar_energy_budget {R : Type*} [CommRing R] (q : Rˣ)
    (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : R) ^ n - 1)) :
    (∀ f g : OqSU2 R q,
      haarState q (fieldPlus q f * torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ g) =
          -haarState q (f * fieldPlus q g) ∧
      haarState q (fieldMinus q f * torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ g) =
          -haarState q (f * fieldMinus q g) ∧
      haarState q (fieldZero q f * torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ g) =
          -haarState q (f * fieldZero q g)) ∧
    (∀ a b : OqSU2 R q, haarState q (a * lap q b) = -((q : R) * q) *
      haarState q (fieldPlus q a * fieldMinus q (torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ b))) ∧
    (∀ (ν : R) (u : OqSU2 R q),
      haarState q ((-ν) • lap q u * u) + haarState q (u * ((-ν) • lap q u)) =
        ν * ((q : R) * q) *
          (haarState q (fieldPlus q u * fieldMinus q (torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ u)) +
            haarState q (fieldPlus q u *
              fieldMinus q (torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ (modularAut q u))))) ∧
    (∀ [LinearOrder R] [IsStrictOrderedRing R], IsField R → 0 < (q : R) → (q : R) ≠ 1 →
      (∀ (ν : R) (u : OqSU2 R q), 0 ≤ ν → compactStar q u = u →
        torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ u = u → modularAut q u = u →
        haarState q ((-ν) • lap q u * u) + haarState q (u * ((-ν) • lap q u)) =
            2 * ν * ((q : R) * q) * haarState q (fieldPlus q u * fieldMinus q u) ∧
          2 * ν * ((q : R) * q) * haarState q (fieldPlus q u * fieldMinus q u) ≤ 0) ∧
      ∀ P : Polynomial R, 0 ≤ haarState q (ev q P * lap q (ev q P))) := by
  refine ⟨fun f g => ⟨haarState_ibp_plus q hq f g, haarState_ibp_minus q hq f g,
    haarState_ibp_zero q hq f g⟩, haarState_budget_full q hq, energy_rate_full q hq, ?_⟩
  intro _ _ hF hq0 hq1
  letI := hF.toField
  refine ⟨fun ν u hν hu hT hσ => ⟨energy_rate_full_of_fixed q hq ν u hT hσ, ?_⟩,
    haarState_ev_lap_nonneg q hq0 hq1⟩
  exact mul_nonpos_of_nonneg_of_nonpos (mul_nonneg (by positivity) (mul_self_nonneg _))
    (haarState_pair_nonpos q hq0 hq1 u hu hT)

end Ordered

end QOU.FluidDynamics.HaarBudgetFull
