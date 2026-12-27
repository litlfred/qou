/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BringsSurface.BringSymmetryQuotientGenus
import QOU.EightfoldWay.TorusGenusIndexReading
import QOU.MassTheory.PerLoopMeasureBettiRoute

/-!
# The meson sector as a Bring quotient: genus 1 and the `1/p` scale (readings, no instances)

`TorusGenusIndexReading` reads the two indices of `P_N = [N]_q[N+1]_q` as `N = 2g + 1`: `g = 4`
gives the α_EM tree `P_9` and `g = 1` gives the kaon/pion core `P_3`. The file leaves open
*why the meson sector has genus 1*. Separately, the meson EM addend
`(α/π)·(1 + log(1 + ℏ_q))` carries the scale `α/π` only as the premise
`meson_ratio_sq_closure` of `MesonKaonPionGMOREmBridgeClass`; nothing derives the `1/π`.

This file records one reading that answers both from the same surface, and proves what the
reading needs. It is a **reading, not a derivation**: the identification of the meson with a
quotient is a named hypothesis class with no instance, and nothing is wired into compute.

## Reading

The meson is a quark–antiquark pair. Read charge conjugation `q ↔ q̄` as an order-2 symmetry
`H ≤ S₅ = Aut(Bring)` and the meson sector as the quotient `Bring/H`.

1. **Genus.** By `RiemannSurfaceField.bring_quotient_genus` (table: `BringSymmetryQuotientGenus.quotient_genus_table`),
   `|H| · g(Bring/H) = Σ k_i χ_{[2,1,1,1]}(i)`. For the transposition `⟨(01)⟩` this is `2·1`, so
   `g = 1` (`transposition_quotient_genus_one`); for the double transposition `⟨(01)(23)⟩` it is
   `2·2`, so `g = 2` (`doubleTransposition_quotient_genus_two`); for the trivial group it is
   `4` (`trivial_quotient_genus_four`). With `N = 2g + 1` the three give `N = 3, 5, 9`
   (`quotient_index_values`). So the meson index `3` follows **iff** the swap is a
   transposition (`mesonIndex_three_iff_transposition`). Which class the swap lies in is the
   open choice, carried by `MesonSwapIsTransposition`.
2. **Scale.** The Betti route sets the per-loop measure `μ₁ = 1/(p · b₁)` with `b₁ = 2g`
   (`PerLoopMeasureBettiRoute`). The Habiro norm `(q + q⁻¹)/(p · b₁)` is `[2]_q/(8p)`, the
   formula of `habiroNormP`, at `g = 4` (`quotientHabiroNorm_four`). On the genus-1 quotient
   (`b₁ = 2`) it is `(q + q⁻¹)/(2p)` (`quotientHabiroNorm_one`), which at `q = 1` is exactly `1/p`
   (`quotientHabiroNorm_one_at_one`); equivalently `1/p = 2 · μ₁(T²)`
   (`inv_p_eq_two_torus_measure`). In the `ℝ` realisation `p = π`, so the meson EM scale `α/π`
   is `α` times the torus Habiro norm at `q = 1`. At general `q` the torus norm is
   `([2]_q / 2) · (1/p)` (`quotientHabiroNorm_one_factor`): the `q`-reading and the shipped
   `1/π` differ by the factor `[2]_q / 2`. Which of the two is meant is open and is carried by
   `MesonEmScaleReading` (flag `atUnit`); this file does not compare either with data.

The two choices are independent hypotheses. Production is unchanged.

Everything is over a commutative ring with the period symbol `p` and `2` units and `q` a unit
(base-ring rule §7c; no `ℝ`, no `π`, no measured value).

-- Ref: [chevalley-weil1934] C. Chevalley and A. Weil (1934).
-- Ref: [braden-disney-hogg-2022] H. W. Braden and L. Disney-Hogg, *Bring's Curve: Old and New*.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.MesonQuotientGenusReading

open QOU.Brings.SymmetryQuotientGenus (fixedSum)
open QOU.EightfoldWay.TorusGenusIndexReading (genusIndex)
open QOU.Archimedean (firstBettiP)

/-! ## 1. Genus of the three candidate quotients -/

/-- Class distribution of the trivial group (order `1`). -/
def kTrivial : Fin 7 → ℤ := ![1, 0, 0, 0, 0, 0, 0]
/-- Class distribution of `⟨(01)⟩` (order `2`). -/
def kTransposition : Fin 7 → ℤ := ![1, 1, 0, 0, 0, 0, 0]
/-- Class distribution of `⟨(01)(23)⟩` (order `2`). -/
def kDoubleTransposition : Fin 7 → ℤ := ![1, 0, 1, 0, 0, 0, 0]

/-- `g(Bring/1) = 4`. -/
theorem trivial_quotient_genus_four : fixedSum kTrivial = 1 * 4 := by decide

/-- `g(Bring/⟨(01)⟩) = 1`: the transposition quotient is a torus. -/
theorem transposition_quotient_genus_one : fixedSum kTransposition = 2 * 1 := by decide

/-- `g(Bring/⟨(01)(23)⟩) = 2`. -/
theorem doubleTransposition_quotient_genus_two :
    fixedSum kDoubleTransposition = 2 * 2 := by decide

/-- The three entries are rows of the 19-class table (`subgroupClasses`). -/
theorem candidates_in_table :
    (1, kTrivial) ∈ QOU.Brings.SymmetryQuotientGenus.subgroupClasses ∧
    (2, kTransposition) ∈ QOU.Brings.SymmetryQuotientGenus.subgroupClasses ∧
    (2, kDoubleTransposition) ∈ QOU.Brings.SymmetryQuotientGenus.subgroupClasses := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [QOU.Brings.SymmetryQuotientGenus.subgroupClasses,
    kTrivial, kTransposition, kDoubleTransposition]

/-- `N = 2g + 1` on the three quotients: `9` (trivial), `3` (transposition),
`5` (double transposition). -/
theorem quotient_index_values :
    genusIndex 4 = 9 ∧ genusIndex 1 = 3 ∧ genusIndex 2 = 5 := ⟨rfl, rfl, rfl⟩

/-- For the order-2 quotients, the index is `3` iff the genus is `1`. -/
theorem mesonIndex_three_iff_genus_one (g : ℕ) : genusIndex g = 3 ↔ g = 1 := by
  unfold genusIndex; omega

/-- Among the two order-2 classes of `S₅`, the meson index `3` picks the transposition:
the class with `|H|·g = 2` (a torus), not `|H|·g = 4`. -/
theorem mesonIndex_three_iff_transposition (k : Fin 7 → ℤ)
    (hk : k = kTransposition ∨ k = kDoubleTransposition) (g : ℕ)
    (hg : fixedSum k = 2 * (g : ℤ)) :
    genusIndex g = 3 ↔ k = kTransposition := by
  rw [mesonIndex_three_iff_genus_one]
  rcases hk with rfl | rfl
  · rw [transposition_quotient_genus_one] at hg
    constructor
    · intro _; rfl
    · intro _; omega
  · rw [doubleTransposition_quotient_genus_two] at hg
    constructor
    · intro h; subst h; norm_num at hg
    · intro h; exact absurd h (by decide)

/-- **Named hypothesis (no instance).** Charge conjugation `q ↔ q̄` acts on Bring's surface as
an element of the transposition class, so the meson sector is `Bring/⟨(01)⟩`. -/
class MesonSwapIsTransposition (k : Fin 7 → ℤ) : Prop where
  swap_class : k = kTransposition

/-- Under `MesonSwapIsTransposition`, the meson sector is a torus and its index is `3`. -/
theorem meson_genus_one_index_three (k : Fin 7 → ℤ) [h : MesonSwapIsTransposition k] :
    fixedSum k = 2 * 1 ∧ genusIndex 1 = 3 := by
  rw [h.swap_class]; exact ⟨transposition_quotient_genus_one, rfl⟩

/-! ## 2. The Habiro norm on a genus-`g` quotient

Over any commutative ring (base-ring rule §7c): `q` is a unit, `1/x` is `Ring.inverse x`, and
the comparisons carry the unit hypotheses they divide by (`p`, `2`). -/

variable {R : Type*} [CommRing R]

/-- `[2]_q = q + q⁻¹` for a unit `q`. -/
def twoQ (q : Rˣ) : R := (q : R) + ((q⁻¹ : Rˣ) : R)

/-- The Habiro norm on a surface of genus `g`: `[2]_q / (p · b₁)`, `b₁ = 2g`. -/
noncomputable def quotientHabiroNorm (p : R) (q : Rˣ) (g : R) : R :=
  twoQ q * Ring.inverse (p * firstBettiP g)

/-- At `g = 4` it is `[2]_q / (8p)`, the formula of the Bring Habiro norm `habiroNormP`. -/
theorem quotientHabiroNorm_four (p : R) (q : Rˣ) :
    quotientHabiroNorm p q 4 = twoQ q * Ring.inverse (8 * p) := by
  unfold quotientHabiroNorm firstBettiP
  congr 2; ring

/-- On the torus (`g = 1`, `b₁ = 2`): `[2]_q / (2p)`. -/
theorem quotientHabiroNorm_one (p : R) (q : Rˣ) :
    quotientHabiroNorm p q 1 = twoQ q * Ring.inverse (2 * p) := by
  unfold quotientHabiroNorm firstBettiP
  congr 2; ring

/-- `1/(2p) = (1/2)·(1/p)` for units `2`, `p`. -/
theorem inverse_two_mul (p : R) (hp : IsUnit p) (h2 : IsUnit (2 : R)) :
    Ring.inverse (2 * p) = Ring.inverse 2 * Ring.inverse p := by
  obtain ⟨u, hu⟩ := h2
  obtain ⟨v, rfl⟩ := hp
  rw [← hu, ← Units.val_mul, Ring.inverse_unit, Ring.inverse_unit, Ring.inverse_unit,
    mul_inv_rev, Units.val_mul, mul_comm]

/-- At `q = 1` the torus Habiro norm is exactly `1/p`. -/
theorem quotientHabiroNorm_one_at_one (p : R) (hp : IsUnit p) (h2 : IsUnit (2 : R)) :
    quotientHabiroNorm p 1 1 = Ring.inverse p := by
  rw [quotientHabiroNorm_one, inverse_two_mul p hp h2, ← mul_assoc]
  have h : twoQ (1 : Rˣ) = (2 : R) := by unfold twoQ; simp; norm_num
  rw [h, Ring.mul_inverse_cancel _ h2, one_mul]

/-- At general `q` the torus norm is `([2]_q / 2) · (1/p)`. -/
theorem quotientHabiroNorm_one_factor (p : R) (q : Rˣ) (hp : IsUnit p) (h2 : IsUnit (2 : R)) :
    quotientHabiroNorm p q 1 = twoQ q * Ring.inverse 2 * Ring.inverse p := by
  rw [quotientHabiroNorm_one, inverse_two_mul p hp h2, mul_assoc]

/-- The Betti-route measure on the torus is `1/(2p)`, so `1/p = 2 · μ₁(T²)`. -/
theorem inv_p_eq_two_torus_measure (p : R) (hp : IsUnit p) (h2 : IsUnit (2 : R)) :
    Ring.inverse p = 2 * Ring.inverse (p * firstBettiP (1 : R)) := by
  unfold firstBettiP
  rw [mul_one, mul_comm p 2, inverse_two_mul p hp h2, ← mul_assoc,
    Ring.mul_inverse_cancel _ h2, one_mul]

/-- **Named hypothesis (no instance).** The meson EM scale `s` is the torus Habiro norm at
`q = 1` (`atUnit = true`, so `s = 1/p`) or at the substrate `q` (`atUnit = false`). Which is
meant is open. -/
class MesonEmScaleReading (p : R) (q : Rˣ) (s : R) (atUnit : Bool) : Prop where
  scale_eq : s = quotientHabiroNorm p (if atUnit then 1 else q) 1

/-- Under the `q = 1` reading the scale is exactly `1/p` (the shipped `1/π`). -/
theorem mesonEmScale_atUnit (p : R) (q : Rˣ) (s : R) (hp : IsUnit p) (h2 : IsUnit (2 : R))
    [h : MesonEmScaleReading p q s true] : s = Ring.inverse p := by
  rw [h.scale_eq]; exact quotientHabiroNorm_one_at_one p hp h2

/-- Under the `q`-reading the scale is `([2]_q / 2) · (1/p)`. -/
theorem mesonEmScale_q (p : R) (q : Rˣ) (s : R) (hp : IsUnit p) (h2 : IsUnit (2 : R))
    [h : MesonEmScaleReading p q s false] : s = twoQ q * Ring.inverse 2 * Ring.inverse p := by
  rw [h.scale_eq]; exact quotientHabiroNorm_one_factor p q hp h2

end QOU.EightfoldWay.MesonQuotientGenusReading
