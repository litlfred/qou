/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.HeckePlaneReading
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

set_option autoImplicit false

/-!
# Three channels of a photon, separated by turns

Three strands over a commutative ring with an invertible `q` (`q * qi = 1`): crossings `a`, `b` with
the braid relation and `x² = (q - qi) x + 1`, and `bi` the inverse of `b`. The photon has weights
`w` on `1`, `φ₀` on `a`, `φ₁` on `b` and `f` on `a bi`. The full turn is `T = (a b)³`.

* `T_mul_sym`: `T` multiplies the symmetriser by `q⁶` and the antisymmetriser by `q⁻⁶`.
* `listen_sym`: the combinations `(T - 1)(T - q⁻⁶)` and `(T - 1)(T - q⁶)` of the turns `0, 1, 2` are
  the same multiple of the symmetriser and of the antisymmetriser. Nothing is divided.
* `three_numbers`: every trace, with every central filter, reads the photon through `w`, `φ₀ + φ₁`
  and `f`.
* `recovered_statement`: the three channel numbers fix these three exactly when `[2] [3]` is not a
  zero divisor.
-/

namespace MathlibExt.HeckeReception

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The photon with a weight on each of its four words. -/
def photon (a b bi : A) (w φ₀ φ₁ f : R) : A := w • 1 + φ₀ • a + φ₁ • b + f • (a * bi)

/-- `∑ₓ c^{ℓ(x)} x` over the six reduced words: the symmetriser at `c = q` and the antisymmetriser
at `c = -q⁻¹`. -/
def sym (c : R) (a b : A) : A :=
  1 + c • a + c • b + c ^ 2 • (a * b) + c ^ 2 • (b * a) + c ^ 3 • (a * (b * a))

/-- The full turn of three strands. -/
def T (a b : A) : A := (a * b) ^ 3

variable {q qi : R} {a b bi : A}

section
variable (hq : q * qi = 1) (ha : a * a = (q - qi) • a + 1) (hb : b * b = (q - qi) • b + 1)
  (hab : b * (a * b) = a * (b * a))
include ha hb hab

/-- Both crossings multiply the symmetriser by `c`, for either root `c` of the relation. -/
theorem mul_sym {c : R} (hc : c * c = (q - qi) * c + 1) :
    a * sym c a b = c • sym c a b ∧ b * sym c a b = c • sym c a b := by
  have ha' : ∀ x, a * (a * x) = (q - qi) • (a * x) + x := fun x => by
    rw [← mul_assoc, ha, add_mul, smul_mul_assoc, one_mul]
  have hb' : ∀ x, b * (b * x) = (q - qi) • (b * x) + x := fun x => by
    rw [← mul_assoc, hb, add_mul, smul_mul_assoc, one_mul]
  have h3 : b * (a * (b * a)) = (q - qi) • (a * (b * a)) + a * b := by rw [← hab, hb']
  constructor
  · simp only [sym, mul_add, mul_one, mul_smul_comm, ha, ha', smul_add]
    match_scalars <;> first | ring1 | linear_combination hc | linear_combination c * hc | linear_combination c ^ 2 * hc | linear_combination -hc | linear_combination -c * hc | linear_combination -c ^ 2 * hc
  · simp only [sym, mul_add, mul_one, mul_smul_comm, hb, hb', hab, h3, smul_add]
    match_scalars <;> first | ring1 | linear_combination hc | linear_combination c * hc | linear_combination c ^ 2 * hc | linear_combination -hc | linear_combination -c * hc | linear_combination -c ^ 2 * hc

theorem T_mul_of {c : R} (hc : c * c = (q - qi) * c + 1) :
    T a b * sym c a b = c ^ 6 • sym c a b := by
  obtain ⟨h1, h2⟩ := mul_sym ha hb hab hc
  have e : T a b = a * (b * (a * (b * (a * b)))) := by simp only [T]; noncomm_ring
  simp only [e, mul_assoc, h1, h2, mul_smul_comm, smul_smul]
  congr 1; ring

/-- The full turn in the six reduced words. -/
theorem T_eq : T a b = 1 + (q - qi) • a + (q - qi) • b + (q - qi) ^ 2 • (a * b)
    + (q - qi) ^ 2 • (b * a) + ((q - qi) * ((q - qi) ^ 2 + 1)) • (a * (b * a)) := by
  have ha' : ∀ x, a * (a * x) = (q - qi) • (a * x) + x := fun x => by
    rw [← mul_assoc, ha, add_mul, smul_mul_assoc, one_mul]
  have hb' : ∀ x, b * (b * x) = (q - qi) • (b * x) + x := fun x => by
    rw [← mul_assoc, hb, add_mul, smul_mul_assoc, one_mul]
  have h3 : b * (a * (b * a)) = (q - qi) • (a * (b * a)) + a * b := by rw [← hab, hb']
  have e : T a b = a * (b * (a * (b * (a * b)))) := by simp only [T]; noncomm_ring
  rw [e, hab]
  simp only [mul_add, mul_smul_comm, ha', hb', ha, h3, mul_one, smul_add]
  match_scalars <;> ring

/-- **Listening to three turns.** The combinations `T² - (1 + q⁻⁶) T + q⁻⁶` and
`T² - (1 + q⁶) T + q⁶` of the turns `0, 1, 2` are one common multiple of the symmetriser and of the
antisymmetriser. -/
theorem listen_sym (hq : q * qi = 1) :
    (T a b - 1) * (T a b - qi ^ 6 • 1) = ((q - qi) ^ 2 * (q ^ 4 + 1 + qi ^ 4)) • sym q a b ∧
    (T a b - 1) * (T a b - q ^ 6 • 1) = ((q - qi) ^ 2 * (q ^ 4 + 1 + qi ^ 4)) • sym (-qi) a b := by
  have ha' : ∀ x, a * (a * x) = (q - qi) • (a * x) + x := fun x => by
    rw [← mul_assoc, ha, add_mul, smul_mul_assoc, one_mul]
  have hb' : ∀ x, b * (b * x) = (q - qi) • (b * x) + x := fun x => by
    rw [← mul_assoc, hb, add_mul, smul_mul_assoc, one_mul]
  have h3 : b * (a * (b * a)) = (q - qi) • (a * (b * a)) + a * b := by rw [← hab, hb']
  rw [T_eq ha hb hab]
  constructor <;>
  · simp only [sym, add_mul, sub_mul, mul_add, mul_sub, one_mul, mul_one, smul_mul_assoc,
      mul_smul_comm, mul_assoc, ha', hb', ha, hb, hab, h3, smul_add, smul_sub]
    match_scalars <;> grind

end

/-- The photon on either outer channel is one number. -/
theorem photon_mul_sym (ha : a * a = (q - qi) • a + 1)
    (hb : b * b = (q - qi) • b + 1) (hab : b * (a * b) = a * (b * a)) (hbi : bi * b = 1)
    {c ci : R} (hci : c * ci = 1) (hc : c * c = (q - qi) * c + 1) (w φ₀ φ₁ f : R) :
    photon a b bi w φ₀ φ₁ f * sym c a b = (w + c * (φ₀ + φ₁) + f) • sym c a b := by
  obtain ⟨h1, h2⟩ := mul_sym ha hb hab hc
  have h3 : bi * sym c a b = ci • sym c a b := by
    have e : bi * (b * sym c a b) = sym c a b := by rw [← mul_assoc, hbi, one_mul]
    rw [h2, mul_smul_comm] at e
    calc bi * sym c a b = (ci * c) • (bi * sym c a b) := by rw [mul_comm ci, hci, one_smul]
      _ = ci • sym c a b := by rw [mul_smul, e]
  have h4 : a * bi * sym c a b = sym c a b := by
    rw [mul_assoc, h3, mul_smul_comm, h1, smul_smul, mul_comm ci, hci, one_smul]
  simp only [photon, add_mul, smul_mul_assoc, one_mul, h1, h2, h4]
  module

/-- A root of the relation has an inverse on both sides. -/
theorem inv_of (ha : a * a = (q - qi) • a + 1) :
    a * (a - (q - qi) • 1) = 1 ∧ (a - (q - qi) • 1) * a = 1 := by
  constructor
  · rw [mul_sub, ha, mul_smul_comm, mul_one, add_sub_cancel_left]
  · rw [sub_mul, ha, smul_mul_assoc, one_mul, add_sub_cancel_left]

/-- **Three numbers.** A trace, with any central filter `k`, reads the photon through `w`,
`φ₀ + φ₁` and `f` only. -/
theorem three_numbers (τ : A →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x)) {k : A}
    (hk : ∀ x, k * x = x * k) (ha : a * a = (q - qi) • a + 1) (hb : b * b = (q - qi) • b + 1)
    (hab : b * (a * b) = a * (b * a)) (w φ₀ φ₁ f : R) :
    τ (k * photon a b bi w φ₀ φ₁ f) = w * τ k + (φ₀ + φ₁) * τ (k * a) + f * τ (k * (a * bi)) := by
  have h : τ (k * b) = τ (k * a) := by
    obtain ⟨a1, a2⟩ := inv_of ha
    obtain ⟨b1, b2⟩ := inv_of hb
    generalize a - (q - qi) • (1 : A) = ai at a1 a2
    generalize b - (q - qi) • (1 : A) = bj at b1 b2
    have e1 : a * b * (k * a) = k * b * (a * b) := by
      rw [← mul_assoc, ← hk, mul_assoc, mul_assoc, ← hab, mul_assoc]
    have e2 : k * b = a * b * (k * a) * (bj * ai) := by
      rw [e1, show k * b * (a * b) * (bj * ai) = k * b * (a * (b * bj) * ai) by noncomm_ring, b1,
        mul_one, a1, mul_one]
    rw [e2, hτ, show bj * ai * (a * b * (k * a)) = bj * (ai * a) * b * (k * a) by noncomm_ring, a2,
      mul_one, b2, one_mul]
  simp only [photon, mul_add, mul_smul_comm, mul_one, map_add, map_smul, smul_eq_mul, h]
  ring

section Plane

open HeckePlaneReading

/-- **The middle channel** is the plane of `HeckePlaneReading`: the full turn is the identity there,
and the trace of the photon is `2 w + (q - q⁻¹)(φ₀ + φ₁) - ((q - q⁻¹)² + 1) f`. -/
theorem plane_channel (hq : q * qi = 1) (w φ₀ φ₁ f : R) :
    T (s₀ q qi) (s₁ q qi) = 1 ∧
    LinearMap.trace R (R × R) (photon (s₀ q qi) (s₁ q qi) (s₁inv q qi) w φ₀ φ₁ f)
      = 2 * w + (q - qi) * (φ₀ + φ₁) - ((q - qi) ^ 2 + 1) * f := by
  constructor
  · simp only [T, pow_succ, pow_zero, one_mul]
    refine ext_plane ?_ ?_ <;> ext <;> simp [s₀, s₁] <;> grind
  · simp only [trace_plane, photon, s₀, s₁, s₁inv]
    simp
    grind

end Plane

/-- **The three channel numbers fix `w`, `s = φ₀ + φ₁` and `f`** exactly when `[2] [3]` is not a
zero divisor. -/
theorem channels_iff (hq : q * qi = 1) :
    (∀ w s f : R, w + q * s + f = 0 → w - qi * s + f = 0 →
      2 * w + (q - qi) * s - ((q - qi) ^ 2 + 1) * f = 0 → w = 0 ∧ s = 0 ∧ f = 0) ↔
    ∀ r : R, r * ((q + qi) * (q ^ 2 + 1 + qi ^ 2)) = 0 → r = 0 := by
  constructor
  · intro H r hr
    obtain ⟨-, h2, h3⟩ := H (r * (q + qi) - q * (r * (q ^ 2 + 1 + qi ^ 2)))
      (r * (q ^ 2 + 1 + qi ^ 2)) (-(r * (q + qi))) (by ring) (by linear_combination -hr)
      (by linear_combination (-2 * (r * (q + qi))) * hq)
    linear_combination (-(q + qi)) * h3 - h2 - 2 * r * hq
  · intro H w s f h1 h2 h3
    have hs : s * (q + qi) = 0 := by linear_combination h1 - h2
    have hs0 : s = 0 := H s (by linear_combination (q ^ 2 + 1 + qi ^ 2) * hs)
    subst hs0
    have hf : f * (q ^ 2 + 1 + qi ^ 2) = 0 := by linear_combination 2 * h1 - h3 + 2 * f * hq
    have hf0 : f = 0 := H f (by linear_combination (q + qi) * hf)
    subst hf0
    exact ⟨by linear_combination h1, rfl, rfl⟩

/-- **Recovering the photon from the three channels** (`prop:photon-recovered-from-channels`). -/
theorem recovered_statement (hq : q * qi = 1) :
    (T (HeckePlaneReading.s₀ q qi) (HeckePlaneReading.s₁ q qi) = 1 ∧
      ∀ w φ₀ φ₁ f : R, LinearMap.trace R (R × R) (photon (HeckePlaneReading.s₀ q qi)
          (HeckePlaneReading.s₁ q qi) (HeckePlaneReading.s₁inv q qi) w φ₀ φ₁ f)
        = 2 * w + (q - qi) * (φ₀ + φ₁) - ((q - qi) ^ 2 + 1) * f) ∧
    ((∀ w s f w' s' f' : R, w + q * s + f = w' + q * s' + f' →
        w - qi * s + f = w' - qi * s' + f' →
        2 * w + (q - qi) * s - ((q - qi) ^ 2 + 1) * f
          = 2 * w' + (q - qi) * s' - ((q - qi) ^ 2 + 1) * f' → w = w' ∧ s = s' ∧ f = f') ↔
      ∀ r : R, r * ((q + qi) * (q ^ 2 + 1 + qi ^ 2)) = 0 → r = 0) := by
  refine ⟨⟨(plane_channel hq 0 0 0 0).1, fun w φ₀ φ₁ f => (plane_channel hq w φ₀ φ₁ f).2⟩, ?_⟩
  rw [← channels_iff hq]
  constructor
  · intro H w s f h1 h2 h3
    exact H w s f 0 0 0 (by simpa using h1) (by simpa using h2) (by simpa using h3)
  · intro H w s f w' s' f' h1 h2 h3
    obtain ⟨a1, a2, a3⟩ := H (w - w') (s - s') (f - f') (by linear_combination h1)
      (by linear_combination h2) (by linear_combination h3)
    exact ⟨sub_eq_zero.mp a1, sub_eq_zero.mp a2, sub_eq_zero.mp a3⟩

/-- **What a tuned receptor reads of a photon** (`prop:photon-channels-by-turns`). -/
theorem channels_statement (hq : q * qi = 1) (ha : a * a = (q - qi) • a + 1)
    (hb : b * b = (q - qi) • b + 1) (hab : b * (a * b) = a * (b * a)) (hbi : bi * b = 1)
    (w φ₀ φ₁ f : R) :
    (T a b * sym q a b = q ^ 6 • sym q a b ∧
      T a b * sym (-qi) a b = qi ^ 6 • sym (-qi) a b) ∧
    ((T a b - 1) * (T a b - qi ^ 6 • 1) = ((q - qi) ^ 2 * (q ^ 4 + 1 + qi ^ 4)) • sym q a b ∧
      (T a b - 1) * (T a b - q ^ 6 • 1)
        = ((q - qi) ^ 2 * (q ^ 4 + 1 + qi ^ 4)) • sym (-qi) a b) ∧
    (photon a b bi w φ₀ φ₁ f * sym q a b = (w + q * (φ₀ + φ₁) + f) • sym q a b ∧
      photon a b bi w φ₀ φ₁ f * sym (-qi) a b
        = (w - qi * (φ₀ + φ₁) + f) • sym (-qi) a b) ∧
    ∀ τ : A →ₗ[R] R, (∀ x y, τ (x * y) = τ (y * x)) → ∀ k : A, (∀ x, k * x = x * k) →
      τ (k * photon a b bi w φ₀ φ₁ f)
        = w * τ k + (φ₀ + φ₁) * τ (k * a) + f * τ (k * (a * bi)) := by
  have c1 : q * q = (q - qi) * q + 1 := by linear_combination hq
  have c2 : -qi * -qi = (q - qi) * -qi + 1 := by linear_combination hq
  refine ⟨⟨T_mul_of ha hb hab c1, ?_⟩, listen_sym ha hb hab hq,
    ⟨photon_mul_sym ha hb hab hbi hq c1 w φ₀ φ₁ f, ?_⟩,
    fun τ hτ k hk => three_numbers τ hτ hk ha hb hab w φ₀ φ₁ f⟩
  · rw [T_mul_of ha hb hab c2]; congr 1; ring
  · rw [photon_mul_sym ha hb hab hbi (ci := -q) (by linear_combination hq) c2]; congr 1; ring

end MathlibExt.HeckeReception
