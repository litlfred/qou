import QOU.Core.CoordinationSurfaceDeficit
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
via explicit threshold dominance over any ordered commutative ring `K` (`/` as `Ring.inverse`). -/
noncomputable def HasBulk {K : Type*} [CommRing K] [LinearOrder K] (Asurf : K → K) : Prop :=
  UnboundedAtTop Asurf ∧ VanishesAtTop (fun A => Asurf A * Ring.inverse A)

/-- **A constant surface count has no bulk** over any ordered commutative ring `K` — the chain's
case, `A_surf = 2`. There is an interior but the surface does not grow, so the deficit is a fixed
number of missing bonds. -/
theorem boundedSurface_not_hasBulk {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (c : K) : ¬ HasBulk (fun _ : K => c) := by
  rintro ⟨h, -⟩
  obtain ⟨A₀, hA₀⟩ := h (c + 1)
  have hle := hA₀ A₀ le_rfl
  linarith

/-- **A surface count proportional to `A` has no bulk** over any ordered commutative ring `K`
(where positive elements are units) — the convex deltahedron's case, where every nucleon is a hull
vertex. The surface grows, but there is no interior, so the deficit renormalises the volume term
and contributes no `A`-dependence. -/
theorem linearSurface_not_hasBulk {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (hposU : ∀ x : K, 0 < x → IsUnit x) (γ : K) (hγ : γ ≠ 0) : ¬ HasBulk (fun A : K => γ * A) := by
  rintro ⟨-, h⟩
  obtain ⟨A₀, hA₀_pos, hA₀⟩ := h |γ| (abs_pos.mpr hγ)
  have hlt := hA₀ A₀ le_rfl
  dsimp only at hlt
  rw [mul_assoc, Ring.mul_inverse_cancel A₀ (hposU A₀ hA₀_pos), mul_one] at hlt
  exact lt_irrefl _ hlt

private lemma ringInverse_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  have e := Ring.mul_inverse_cancel x hu
  by_contra h
  push Not at h
  have : x * Ring.inverse x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hx.le h
  linarith

/-- **Ordered-ring rational-power surface count has a bulk (`rationalPowerSurface_hasBulk`):**
Over **every** ordered commutative ring `K` where positive elements are units, any surface
count obeying `(Asurf A) ^ q = c * A ^ p` (`0 < p < q`, `0 < c`, `0 ≤ Asurf A` for `0 < A`) —
in particular the compact-packing law `(Asurf A)^3 = c^3 * A^2` (`p = 2, q = 3`) — satisfies
`HasBulk Asurf`. -/
theorem rationalPowerSurface_hasBulk
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (hposU : ∀ x : K, 0 < x → IsUnit x)
    {p q : ℕ} (hp : 0 < p) (hpq : p < q) (c : K) (hc : 0 < c)
    (Asurf : K → K) (hsurf : ∀ A : K, 0 < A → 0 ≤ Asurf A ∧ (Asurf A) ^ q = c * A ^ p) :
    HasBulk Asurf := by
  have hq_pos : 0 < q := by omega
  have hcu : IsUnit c := hposU c hc
  have hci_pos : 0 < Ring.inverse c := ringInverse_pos hc hcu
  constructor
  · intro M
    let B : K := max M 1
    have hB1 : (1 : K) ≤ B := le_max_right _ _
    have hB_nn : 0 ≤ B := le_trans zero_le_one hB1
    refine ⟨max 1 (B ^ q * Ring.inverse c), fun A hA => ?_⟩
    have hA1 : (1 : K) ≤ A := le_trans (le_max_left _ _) hA
    have hApos : 0 < A := lt_of_lt_of_le zero_lt_one hA1
    have hAB : B ^ q * Ring.inverse c ≤ A := le_trans (le_max_right _ _) hA
    have hAp_ge : A ≤ A ^ p := le_self_pow₀ hA1 (by omega)
    obtain ⟨hS_nn, hS_pow⟩ := hsurf A hApos
    have hBq_le : B ^ q ≤ (Asurf A) ^ q := by
      rw [hS_pow]
      have h1 : B ^ q ≤ c * A := by
        have hm := mul_le_mul_of_nonneg_left hAB hc.le
        have hl : c * (B ^ q * Ring.inverse c) = B ^ q := by
          rw [mul_left_comm, Ring.mul_inverse_cancel c hcu, mul_one]
        rwa [hl] at hm
      calc B ^ q ≤ c * A := h1
        _ ≤ c * A ^ p := mul_le_mul_of_nonneg_left hAp_ge hc.le
    have hB_le_S : B ≤ Asurf A := by
      by_contra hlt
      push Not at hlt
      have hpow_lt : (Asurf A) ^ q < B ^ q := pow_lt_pow_left₀ hlt hS_nn (by omega)
      linarith
    exact le_trans (le_max_left _ _) hB_le_S
  · intro ε hε
    have h2pos : (0 : K) < 2 := zero_lt_two
    have h2u : IsUnit (2 : K) := hposU 2 h2pos
    have h2i_pos : 0 < Ring.inverse (2 : K) := ringInverse_pos h2pos h2u
    let δ : K := ε * Ring.inverse 2
    have hδ_pos : 0 < δ := mul_pos hε h2i_pos
    have hδq_pos : 0 < δ ^ q := pow_pos hδ_pos q
    have hδqu : IsUnit (δ ^ q) := hposU (δ ^ q) hδq_pos
    have hδqi_pos : 0 < Ring.inverse (δ ^ q) := ringInverse_pos hδq_pos hδqu
    refine ⟨max 1 (c * Ring.inverse (δ ^ q) + 1), by positivity, fun A hA => ?_⟩
    have hA1 : (1 : K) ≤ A := le_trans (le_max_left _ _) hA
    have hApos : 0 < A := lt_of_lt_of_le zero_lt_one hA1
    have hAu : IsUnit A := hposU A hApos
    have hAi_pos : 0 < Ring.inverse A := ringInverse_pos hApos hAu
    have hAc : c * Ring.inverse (δ ^ q) < A := by
      have : c * Ring.inverse (δ ^ q) + 1 ≤ A := le_trans (le_max_right _ _) hA
      linarith
    obtain ⟨hS_nn, hS_pow⟩ := hsurf A hApos
    have hfrac_nn : 0 ≤ Asurf A * Ring.inverse A := mul_nonneg hS_nn hAi_pos.le
    have hAp_le : A ≤ A ^ (q - p) := le_self_pow₀ hA1 (by omega)
    have hAq_eq : A ^ q = A ^ p * A ^ (q - p) := by
      rw [← pow_add, Nat.add_sub_of_le (le_of_lt hpq)]
    have hfrac_pow : (Asurf A * Ring.inverse A) ^ q < δ ^ q := by
      have hA_mul : (Asurf A * Ring.inverse A) ^ q * A ^ (q - p) = c := by
        calc (Asurf A * Ring.inverse A) ^ q * A ^ (q - p)
            = c * ((A ^ p * A ^ (q - p)) * Ring.inverse A ^ q) := by rw [mul_pow, hS_pow]; ring
          _ = c * (A ^ q * Ring.inverse A ^ q) := by rw [← hAq_eq]
          _ = c := by rw [← mul_pow, Ring.mul_inverse_cancel A hAu, one_pow, mul_one]
      have hAqp_pos : 0 < A ^ (q - p) := pow_pos hApos (q - p)
      have hc_lt : c < δ ^ q * A ^ (q - p) := by
        have hm := mul_lt_mul_of_pos_left hAc hδq_pos
        have hl : δ ^ q * (c * Ring.inverse (δ ^ q)) = c := by
          rw [mul_left_comm, Ring.mul_inverse_cancel _ hδqu, mul_one]
        rw [hl] at hm
        calc c < δ ^ q * A := hm
          _ ≤ δ ^ q * A ^ (q - p) := mul_le_mul_of_nonneg_left hAp_le hδq_pos.le
      rw [← hA_mul] at hc_lt
      exact lt_of_mul_lt_mul_right hc_lt hAqp_pos.le
    have hfrac_lt : Asurf A * Ring.inverse A < δ := by
      by_contra hge
      push Not at hge
      have hpow_le : δ ^ q ≤ (Asurf A * Ring.inverse A) ^ q := pow_le_pow_left₀ hδ_pos.le hge q
      linarith
    rw [abs_of_nonneg hfrac_nn]
    have h2δ : 2 * δ = ε := by
      dsimp only [δ]
      rw [mul_left_comm, Ring.mul_inverse_cancel _ h2u, mul_one]
    linarith

/-- The chain's surface count fails the criterion. -/
theorem chainSurface_not_hasBulk : ¬ HasBulk (fun _ => (2 : ℝ)) :=
  boundedSurface_not_hasBulk 2

/-- The convex deltahedron's surface count fails the criterion, for the opposite reason. -/
theorem deltahedronSurface_not_hasBulk : ¬ HasBulk (fun A => (1 : ℝ) * A) :=
  linearSurface_not_hasBulk (fun _ hx => isUnit_iff_ne_zero.mpr hx.ne') 1 one_ne_zero

end QOU.Mass.CoordinationBulkCriterion
