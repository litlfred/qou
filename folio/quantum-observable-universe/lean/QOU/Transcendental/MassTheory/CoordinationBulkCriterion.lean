import QOU.Transcendental.MassTheory.SurfaceExponentIsDimension
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# QOU.Mass.CoordinationBulkCriterion — an edge set can supply a surface term only if it has a bulk

`QOU.Mass.SurfaceExponentIsDimension` rejected the production braid word's chain against the AME
chart: its coordination graph is a path, so its bond count is `A − 1` and its per-nucleon law is
the `p = 1` member of `B/A = a − b·A^(−p)`, which the data exclude. It left the sharpened
question — **what edge set could supply a surface term at all?**

This file answers the general form of that question, and the answer is not about amplitudes.

## Part 1 — every affine bond count is `p = 1`, so none of them is ever a surface term

An edge set whose bond count is affine in `A`,

    M(A) = α·A + β,

has per-nucleon binding `ε·M(A)/A = εα + εβ/A` **exactly** (`affine_perNucleon`) — the `p = 1`
member of the family, whatever `α` and `β` are (`affine_eq_perNucleonExp`). By
`perNucleonExp_exponent_inj` it therefore differs from **every** `p ≠ 1` law at some `A`
(`affine_ne_surfaceLaw`), provided `β ≠ 0` — i.e. provided the count is not exactly proportional
to `A`, in which case there is no correction at all.

Both coordination objects derived anywhere on `main` are affine, and this one theorem covers both:

* the production word's chain, `A − 1` bonds (`chain_is_affine`, at `α = 1, β = −1`);
* the deltahedron contact graph, `E = 3A − 6` by Euler (`deltahedron_is_affine`, at `α = 3,
  β = −6`).

So the obstruction is not that the chain is *one-dimensional* in particular. **Affineness alone
is enough**, and it is a property both derived candidates share.

## Part 2 — the criterion an edge set must satisfy, and why both candidates fail it

`CoordinationSurfaceDeficit.perNucleon_split` puts the whole `A`-dependence of the correction in
the surface **fraction** `A_surf/A`. Two things must hold at once for that fraction to carry a
genuine surface term:

    HasBulk A_surf  ↔  A_surf → ∞      (there IS a surface, and it grows)
                    ∧  A_surf/A → 0    (there IS an interior — a bulk)

Each clause alone is cheap; the conjunction is what has content. The two derived candidates fail
one clause each, for opposite reasons:

* **The chain has `A_surf = 2`**, a constant. It has an interior, but its surface does not grow,
  so the deficit is a fixed number of missing bonds spread over `A` nucleons — `1/A`, exponent 1
  (`boundedSurface_not_hasBulk`).
* **A convex deltahedron has `A_surf = A`**: every nucleon is a vertex of the hull, so it is
  three-dimensional and yet has **no interior at all**. Its surface fraction is constant, so the
  deficit renormalises the volume term and contributes no `A`-dependence whatever
  (`linearSurface_not_hasBulk`).

The satisfying case is exactly the one `CoordinationSurfaceDeficit` assumed:
`A_surf = c·A^θ` with `0 < θ < 1` (`rationalPowerSurface_hasBulk` and `powerSurface_hasBulk`),
which is where the compact-packing hypothesis `θ = 2/3` lives.

-- Ref: [leitner2026] folio/quantum-observable-universe/lean/QOU/MassTheory/SurfaceExponentIsDimension.lean
-- Ref: [leitner2026] folio/quantum-observable-universe/lean/QOU/MassTheory/CoordinationSurfaceDeficit.lean
-- Ref: [leitner2026] folio/quantum-observable-universe/lean/QOU/MassTheory/AffineCountIsNotASurfaceTerm.lean
-- Ref: [leitner2026] computations/probes/geometric_saturation_and_labelling_probe.py
-/

namespace QOU.Mass.CoordinationBulkCriterion

open QOU.Mass.SurfaceExponentIsDimension

/-! ## Part 1 — affine bond counts are all `p = 1` -/

/-- A bond count affine in the mass number: `M(A) = α·A + β`. -/
noncomputable def affineBondCount (α β A : ℝ) : ℝ := α * A + β

/-- **An affine bond count's per-nucleon binding is `εα + εβ/A`, exactly.** -/
theorem affine_perNucleon (ε α β A : ℝ) (hA : A ≠ 0) :
    ε * affineBondCount α β A / A = ε * α + ε * β / A := by
  unfold affineBondCount
  field_simp

/-- **Every affine bond count is the `p = 1` member of the family**, whatever `α` and `β` are. -/
theorem affine_eq_perNucleonExp (ε α β A : ℝ) (hA : 0 < A) :
    ε * affineBondCount α β A / A = perNucleonExp (ε * α) (-(ε * β)) 1 A := by
  unfold perNucleonExp
  rw [affine_perNucleon ε α β A (ne_of_gt hA), Real.rpow_neg_one]
  field_simp
  ring

/-- **No affine bond count is a surface law.** For `ε ≠ 0` and `β ≠ 0`, the affine law differs
from the `p` law with the same amplitude at some `A > 0`, for every `p ≠ 1`. The exponent is the
obstruction; no choice of `α`, `β` or `ε` removes it. -/
theorem affine_ne_surfaceLaw (ε α β : ℝ) (hε : ε ≠ 0) (hβ : β ≠ 0) (p : ℝ) (hp : p ≠ 1) :
    ∃ A : ℝ, 0 < A ∧
      perNucleonExp (ε * α) (-(ε * β)) 1 A ≠ perNucleonExp (ε * α) (-(ε * β)) p A := by
  by_contra hcon
  push_neg at hcon
  have hb : -(ε * β) ≠ 0 := neg_ne_zero.mpr (mul_ne_zero hε hβ)
  exact hp (perNucleonExp_exponent_inj (ε * α) (-(ε * β)) 1 p hb (fun A hA => hcon A hA)).symm

/-- The production word's chain is affine at `α = 1, β = −1`. -/
theorem chain_is_affine (A : ℝ) :
    QOU.Mass.CoordinationSurfaceDeficit.bondCount 2 1 (A - 2) 2 = affineBondCount 1 (-1) A := by
  unfold QOU.Mass.CoordinationSurfaceDeficit.bondCount affineBondCount
  ring

/-- The deltahedron contact graph `E = 3A − 6` (Euler, `2E = 3F`) is affine at `α = 3, β = −6`. -/
theorem deltahedron_is_affine (A : ℝ) : 3 * A - 6 = affineBondCount 3 (-6) A := by
  unfold affineBondCount
  ring

/-! ## Part 2 — the bulk criterion (ordered-field algebraic dominance, zero `Filter`/`Tendsto`) -/

/-- `Asurf` grows without bound at infinity in an ordered field `K`:
for every threshold `M : K`, there exists `A₀ : K` with `M ≤ Asurf A` for all `A ≥ A₀`. -/
def UnboundedAtTop {K : Type*} [LinearOrder K] (Asurf : K → K) : Prop :=
  ∀ M : K, ∃ A₀ : K, ∀ A : K, A₀ ≤ A → M ≤ Asurf A

/-- `f` vanishes at infinity in an ordered field `K`:
for every tolerance `ε > 0`, there exists `A₀ > 0` with `|f A| < ε` for all `A ≥ A₀`. -/
def VanishesAtTop {K : Type*} [Field K] [LinearOrder K] (f : K → K) : Prop :=
  ∀ ε : K, 0 < ε → ∃ A₀ : K, 0 < A₀ ∧ ∀ A : K, A₀ ≤ A → |f A| < ε

/-- **An edge set has a bulk** when its surface count grows without bound — there *is* a
surface — while the surface *fraction* vanishes — there *is* an interior. Stated constructively
via explicit threshold dominance over any ordered field `K` (`qou-dk7p`). -/
def HasBulk {K : Type*} [Field K] [LinearOrder K] (Asurf : K → K) : Prop :=
  UnboundedAtTop Asurf ∧ VanishesAtTop (fun A => Asurf A / A)

/-- **A constant surface count has no bulk** over any ordered field `K` — the chain's case,
`A_surf = 2`. There is an interior but the surface does not grow, so the deficit is a fixed
number of missing bonds. -/
theorem boundedSurface_not_hasBulk {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (c : K) : ¬ HasBulk (fun _ : K => c) := by
  rintro ⟨h, -⟩
  obtain ⟨A₀, hA₀⟩ := h (c + 1)
  have hle := hA₀ A₀ le_rfl
  linarith

/-- **A surface count proportional to `A` has no bulk** over any ordered field `K` — the convex
deltahedron's case, where every nucleon is a hull vertex. The surface grows, but there is no
interior, so the deficit renormalises the volume term and contributes no `A`-dependence. -/
theorem linearSurface_not_hasBulk {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (γ : K) (hγ : γ ≠ 0) : ¬ HasBulk (fun A : K => γ * A) := by
  rintro ⟨-, h⟩
  obtain ⟨A₀, hA₀_pos, hA₀⟩ := h |γ| (abs_pos.mpr hγ)
  have hlt := hA₀ A₀ le_rfl
  dsimp only at hlt
  rw [mul_div_cancel_right₀ γ hA₀_pos.ne'] at hlt
  exact lt_irrefl _ hlt

/-- **Ordered-field rational-power surface count has a bulk (`rationalPowerSurface_hasBulk`):**
Over **every** ordered field `K` (`[Field K] [LinearOrder K] [IsStrictOrderedRing K]`), any surface
count obeying `(Asurf A) ^ q = c * A ^ p` (`0 < p < q`, `0 < c`, `0 ≤ Asurf A` for `0 < A`) —
in particular the compact-packing law `(Asurf A)^3 = c^3 * A^2` (`p = 2, q = 3`) — satisfies
`HasBulk Asurf`. -/
theorem rationalPowerSurface_hasBulk
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {p q : ℕ} (hp : 0 < p) (hpq : p < q) (c : K) (hc : 0 < c)
    (Asurf : K → K) (hsurf : ∀ A : K, 0 < A → 0 ≤ Asurf A ∧ (Asurf A) ^ q = c * A ^ p) :
    HasBulk Asurf := by
  have hq_pos : 0 < q := by omega
  constructor
  · intro M
    let B : K := max M 1
    have hB1 : (1 : K) ≤ B := le_max_right _ _
    have hB_nn : 0 ≤ B := le_trans zero_le_one hB1
    refine ⟨max 1 (B ^ q / c), fun A hA => ?_⟩
    have hA1 : (1 : K) ≤ A := le_trans (le_max_left _ _) hA
    have hApos : 0 < A := lt_of_lt_of_le zero_lt_one hA1
    have hAB : B ^ q / c ≤ A := le_trans (le_max_right _ _) hA
    have hAp_ge : A ≤ A ^ p := le_self_pow₀ hA1 (by omega)
    obtain ⟨hS_nn, hS_pow⟩ := hsurf A hApos
    have hBq_le : B ^ q ≤ (Asurf A) ^ q := by
      rw [hS_pow]
      have h1 : B ^ q ≤ c * A := (div_le_iff₀' hc).mp hAB
      calc B ^ q ≤ c * A := h1
        _ ≤ c * A ^ p := mul_le_mul_of_nonneg_left hAp_ge hc.le
    have hB_le_S : B ≤ Asurf A := by
      by_contra hlt
      push_neg at hlt
      have hpow_lt : (Asurf A) ^ q < B ^ q := pow_lt_pow_left₀ hlt hS_nn (by omega)
      linarith
    exact le_trans (le_max_left _ _) hB_le_S
  · intro ε hε
    let δ : K := ε / 2
    have hδ_pos : 0 < δ := half_pos hε
    have hδq_pos : 0 < δ ^ q := pow_pos hδ_pos q
    refine ⟨max 1 (c / δ ^ q + 1), by positivity, fun A hA => ?_⟩
    have hA1 : (1 : K) ≤ A := le_trans (le_max_left _ _) hA
    have hApos : 0 < A := lt_of_lt_of_le zero_lt_one hA1
    have hAc : c / δ ^ q < A := by
      have : c / δ ^ q + 1 ≤ A := le_trans (le_max_right _ _) hA
      linarith
    obtain ⟨hS_nn, hS_pow⟩ := hsurf A hApos
    have hfrac_nn : 0 ≤ Asurf A / A := div_nonneg hS_nn hApos.le
    have hAp_le : A ≤ A ^ (q - p) := le_self_pow₀ hA1 (by omega)
    have hAq_eq : A ^ q = A ^ p * A ^ (q - p) := by
      rw [← pow_add, Nat.add_sub_of_le (le_of_lt hpq)]
    have hfrac_pow : (Asurf A / A) ^ q < δ ^ q := by
      rw [div_pow, hS_pow, hAq_eq, mul_comm c (A ^ p),
        mul_div_mul_left _ _ (pow_ne_zero p hApos.ne')]
      rw [div_lt_iff₀ (pow_pos hApos (q - p))]
      calc c < δ ^ q * A := (div_lt_iff₀' hδq_pos).mp hAc
        _ ≤ δ ^ q * A ^ (q - p) := mul_le_mul_of_nonneg_left hAp_le hδq_pos.le
    have hfrac_lt : Asurf A / A < δ := by
      by_contra hge
      push_neg at hge
      have hpow_le : δ ^ q ≤ (Asurf A / A) ^ q := pow_le_pow_left₀ hδ_pos.le hge q
      linarith
    rw [abs_of_nonneg hfrac_nn]
    linarith [show δ < ε by dsimp only [δ]; linarith]

/-- **A sublinear power surface count has a bulk** — the compact-packing case, where the
`θ = 2/3` of `CoordinationSurfaceDeficit` lives (proved directly via explicit thresholds, zero
`Filter`/`Tendsto`). -/
theorem powerSurface_hasBulk (c θ : ℝ) (hc : 0 < c) (hθ0 : 0 < θ) (hθ1 : θ < 1) :
    HasBulk (fun A => c * A ^ θ) := by
  constructor
  · intro M
    let B : ℝ := max (M / c) 1
    have hB1 : (1 : ℝ) ≤ B := le_max_right _ _
    have hB_pos : 0 < B := lt_of_lt_of_le zero_lt_one hB1
    let A₀ : ℝ := B ^ (1 / θ)
    have hA₀_pos : 0 < A₀ := Real.rpow_pos_of_pos hB_pos _
    refine ⟨A₀, fun A hA => ?_⟩
    have hA_pos : 0 < A := lt_of_lt_of_le hA₀_pos hA
    have hpow_le : A₀ ^ θ ≤ A ^ θ := Real.rpow_le_rpow hA₀_pos.le hA hθ0.le
    have hA₀_θ : A₀ ^ θ = B := by
      dsimp only [A₀]
      rw [← Real.rpow_mul hB_pos.le, one_div_mul_cancel hθ0.ne', Real.rpow_one]
    rw [hA₀_θ] at hpow_le
    have hMc : M / c ≤ A ^ θ := le_trans (le_max_left _ _) hpow_le
    have hM : M ≤ c * A ^ θ := by
      have := mul_le_mul_of_nonneg_left hMc hc.le
      rwa [mul_div_cancel₀ M hc.ne'] at this
    exact hM
  · intro ε hε
    have hy : 0 < 1 - θ := sub_pos.mpr hθ1
    let δ : ℝ := ε / (2 * c)
    have hδ_pos : 0 < δ := div_pos hε (by positivity)
    let A₀ : ℝ := max 1 ((δ⁻¹) ^ (1 / (1 - θ)))
    have hA₀_1 : (1 : ℝ) ≤ A₀ := le_max_left _ _
    have hA₀_pos : 0 < A₀ := lt_of_lt_of_le zero_lt_one hA₀_1
    refine ⟨A₀, hA₀_pos, fun A hA => ?_⟩
    have hA_pos : 0 < A := lt_of_lt_of_le hA₀_pos hA
    have hA_ge : (δ⁻¹) ^ (1 / (1 - θ)) ≤ A := le_trans (le_max_right _ _) hA
    have hbase_pos : 0 < (δ⁻¹) ^ (1 / (1 - θ)) := Real.rpow_pos_of_pos (inv_pos.mpr hδ_pos) _
    have hpow_ge : ((δ⁻¹) ^ (1 / (1 - θ))) ^ (1 - θ) ≤ A ^ (1 - θ) :=
      Real.rpow_le_rpow hbase_pos.le hA_ge hy.le
    rw [← Real.rpow_mul (inv_pos.mpr hδ_pos).le, one_div_mul_cancel hy.ne', Real.rpow_one] at hpow_ge
    have hA_rpow_pos : 0 < A ^ (1 - θ) := Real.rpow_pos_of_pos hA_pos _
    have hinv_le : (A ^ (1 - θ))⁻¹ ≤ δ := by
      have := inv_anti₀ (inv_pos.mpr hδ_pos) hpow_ge
      rwa [inv_inv] at this
    have hrew : c * A ^ θ / A = c * (A ^ (1 - θ))⁻¹ := by
      rw [← Real.rpow_neg hA_pos.le, show -(1 - θ) = θ - 1 by ring, Real.rpow_sub hA_pos,
        Real.rpow_one]
      ring
    have hval_pos : 0 < c * A ^ θ / A := by
      have : 0 < A ^ θ := Real.rpow_pos_of_pos hA_pos _
      positivity
    rw [abs_of_pos hval_pos, hrew]
    calc c * (A ^ (1 - θ))⁻¹
        ≤ c * δ := mul_le_mul_of_nonneg_left hinv_le hc.le
      _ = ε / 2 := by
          dsimp only [δ]
          field_simp
      _ < ε := half_lt_self hε

/-- The chain's surface count fails the criterion. -/
theorem chainSurface_not_hasBulk : ¬ HasBulk (fun _ => (2 : ℝ)) :=
  boundedSurface_not_hasBulk 2

/-- The convex deltahedron's surface count fails the criterion, for the opposite reason. -/
theorem deltahedronSurface_not_hasBulk : ¬ HasBulk (fun A => (1 : ℝ) * A) :=
  linearSurface_not_hasBulk 1 one_ne_zero

end QOU.Mass.CoordinationBulkCriterion
