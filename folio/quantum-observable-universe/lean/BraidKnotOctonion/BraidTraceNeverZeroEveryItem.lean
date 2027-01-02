import BraidKnotOctonion.BraidTraceNeverZero
import Mathlib.Data.ZMod.Defs
import Mathlib.RingTheory.Localization.Away.Basic

/-!
# The mass of a braid class is never zero: every item of the page

One theorem for the page `mass-endomorphism/braid-trace-never-zero`. The ring
`ℤ[q, q⁻¹, (1 + q²)⁻¹]` is the localisation of `ℤ[X]` at the powers of `X (1 + X²)`. It maps to every
commutative ring that contains a root of `x² - x + 1`, for example to `ℤ/7`, where `3` is such a root.
-/

set_option autoImplicit false

open Polynomial

namespace QOU.Torsion.BraidTraceNeverZero

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.JimboActionKernel QOU.IwahoriHecke.BraidTraceWtrace
open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.Balanced
open QOU.IwahoriHecke.JonesNormalisation QOU.IwahoriHecke.BraidGroup
open QOU.Torsion.MassTraceMarkov QOU.Torsion.MassTraceMarkovClass QOU.Torsion.MassClassRingHom

/-- The ring `ℤ[q, q⁻¹, (1 + q²)⁻¹]`. -/
abbrev LoopRing : Type := Localization.Away (X * (1 + X ^ 2) : ℤ[X])

/-- The element `q` of `LoopRing`. -/
noncomputable def loopQ : LoopRing := algebraMap ℤ[X] LoopRing X

/-- `q` and `1 + q²` are units of `LoopRing`. -/
theorem loopQ_units : IsUnit loopQ ∧ IsUnit (1 + loopQ ^ 2) := by
  have h := IsLocalization.Away.algebraMap_isUnit (S := LoopRing) (X * (1 + X ^ 2) : ℤ[X])
  rw [map_mul, map_add, map_one, map_pow] at h
  exact ⟨isUnit_of_mul_isUnit_left h, isUnit_of_mul_isUnit_right h⟩

/-- `LoopRing` maps to every commutative ring with a root `u` of `x² - x + 1`, by `q ↦ u`. -/
theorem exists_loopRing_hom {S : Type*} [CommRing S] (u : S) (hu : u ^ 2 - u + 1 = 0) :
    ∃ φ : LoopRing →+* S, φ loopQ = u := by
  have h1 : u * (1 - u) = 1 := by linear_combination -hu
  have h2 : 1 + u ^ 2 = u := by linear_combination hu
  have hun : IsUnit (eval₂RingHom (Int.castRingHom S) u (X * (1 + X ^ 2))) := by
    have : eval₂RingHom (Int.castRingHom S) u (X * (1 + X ^ 2)) = u * u := by
      simp [h2]
    rw [this]
    exact (isUnit_iff_exists_inv.2 ⟨_, h1⟩).mul (isUnit_iff_exists_inv.2 ⟨_, h1⟩)
  refine ⟨IsLocalization.Away.lift (X * (1 + X ^ 2) : ℤ[X]) hun, ?_⟩
  rw [loopQ, IsLocalization.Away.lift_eq]
  simp

/-- **The mass of a braid class is never zero.**

1. If `q` is a unit with `q² - q + 1 = 0`, every braid class has mass `1`.
2. Let `q` and `1 + q²` be units of `R`, and let `φ` be a ring homomorphism to a nontrivial ring with
   `φ(q)² - φ(q) + 1 = 0`. Then the mass of every braid class and the normalised Markov trace of every
   braid are not zero.
3. The ring `ℤ[q, q⁻¹, (1 + q²)⁻¹]` satisfies the hypothesis: it maps to every commutative ring with a
   root of `x² - x + 1`, and `3` is such a root in `ℤ/7`. So over this ring no mass and no trace is
   zero. -/
theorem braid_trace_never_zero_every_item :
    (∀ {S : Type} [CommRing S] (q qi wi : S) (hqi : q * qi = 1), q ^ 2 - q + 1 = 0 →
      ∀ (w : Fin 2 → S) (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (c : BraidClass),
        massClass q qi wi hqi w hw h0 h1 c = 1) ∧
    (∀ {R S : Type} [CommRing R] [CommRing S] [Nontrivial S] (q qi wi : R) (φ : R →+* S),
      φ q ^ 2 - φ q + 1 = 0 → ∀ (hqi : q * qi = 1) (w : Fin 2 → R) (hw : (1 + q ^ 2) * wi = 1)
        (h0 : w 0 = 1) (h1 : w 1 = q ^ 2),
        (∀ c : BraidClass, massClass q qi wi hqi w hw h0 h1 c ≠ 0) ∧
          ∀ {m : ℕ} (β : BraidGroupN m), braidTrace q qi hqi w wi β ≠ 0) ∧
    (IsUnit loopQ ∧ IsUnit (1 + loopQ ^ 2)) ∧
    (∀ {S : Type} [CommRing S] (u : S), u ^ 2 - u + 1 = 0 →
      1 + u ^ 2 = u ∧ ∃ φ : LoopRing →+* S, φ loopQ = u) ∧
    ((3 : ZMod 7) ^ 2 - 3 + 1 = 0 ∧ (1 : ZMod 7) ≠ 0) ∧
    ∀ (qi wi : LoopRing) (hqi : loopQ * qi = 1) (w : Fin 2 → LoopRing)
      (hw : (1 + loopQ ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = loopQ ^ 2),
      (∀ c : BraidClass, massClass loopQ qi wi hqi w hw h0 h1 c ≠ 0) ∧
        ∀ {m : ℕ} (β : BraidGroupN m), braidTrace loopQ qi hqi w wi β ≠ 0 := by
  have h7 : (3 : ZMod 7) ^ 2 - 3 + 1 = 0 := by decide
  have h71 : (1 : ZMod 7) ≠ 0 := by decide
  refine ⟨fun q qi wi hqi h6 w hw h0 h1 c => massClass_eq_one hqi h6 w hw h0 h1 c,
    fun q qi wi φ hφ hqi w hw h0 h1 => ⟨fun c => massClass_ne_zero q qi wi φ hφ hqi w hw h0 h1 c,
      fun β => braidTrace_ne_zero q qi wi φ hφ hqi w hw h0 h1 β⟩, loopQ_units,
    fun u hu => ⟨by linear_combination hu, exists_loopRing_hom u hu⟩, ⟨h7, h71⟩, ?_⟩
  intro qi wi hqi w hw h0 h1
  haveI : Nontrivial (ZMod 7) := ⟨1, 0, h71⟩
  obtain ⟨φ, hφ⟩ := exists_loopRing_hom (3 : ZMod 7) h7
  have h : φ loopQ ^ 2 - φ loopQ + 1 = 0 := by rw [hφ]; exact h7
  exact ⟨fun c => massClass_ne_zero _ qi wi φ h hqi w hw h0 h1 c,
    fun β => braidTrace_ne_zero _ qi wi φ h hqi w hw h0 h1 β⟩

end QOU.Torsion.BraidTraceNeverZero
