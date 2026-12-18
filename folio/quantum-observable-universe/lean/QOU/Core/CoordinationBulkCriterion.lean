import QOU.Core.CoordinationSurfaceDeficit
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The bulk criterion for an edge set: the algebraic part

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.CoordinationBulkCriterion`**
(per-theorem strangler, issue #11909). Every declaration keeps its old name, namespace and
statement. Here: affine bond counts (`affineBondCount`, `affine_perNucleon`, `chain_is_affine`,
`deltahedron_is_affine`) and the ordered-field bulk criterion (`UnboundedAtTop`,
`VanishesAtTop`, `HasBulk`, `boundedSurface_not_hasBulk`, `linearSurface_not_hasBulk`,
`rationalPowerSurface_hasBulk`, `chainSurface_not_hasBulk`, `deltahedronSurface_not_hasBulk`),
all over an ordered field with no `Filter`/`Tendsto`. What stays in the Transcendental module is
what uses `rpow`: `affine_eq_perNucleonExp`, `affine_ne_surfaceLaw`, `powerSurface_hasBulk`.
-/

namespace QOU.Mass.CoordinationBulkCriterion

/-- A bond count affine in the mass number: `M(A) = α·A + β`. -/
noncomputable def affineBondCount (α β A : ℝ) : ℝ := α * A + β

/-- **An affine bond count's per-nucleon binding is `εα + εβ/A`, exactly.** -/
theorem affine_perNucleon (ε α β A : ℝ) (hA : A ≠ 0) :
    ε * affineBondCount α β A / A = ε * α + ε * β / A := by
  unfold affineBondCount
  have e := mul_inv_cancel₀ hA
  linear_combination ε * α * e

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
def VanishesAtTop {K : Type*} [CommRing K] [LinearOrder K] (f : K → K) : Prop :=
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

/-- The chain's surface count fails the criterion. -/
theorem chainSurface_not_hasBulk : ¬ HasBulk (fun _ => (2 : ℝ)) :=
  boundedSurface_not_hasBulk 2

/-- The convex deltahedron's surface count fails the criterion, for the opposite reason. -/
theorem deltahedronSurface_not_hasBulk : ¬ HasBulk (fun A => (1 : ℝ) * A) :=
  linearSurface_not_hasBulk 1 one_ne_zero

end QOU.Mass.CoordinationBulkCriterion
