/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Algebra.Ring.Defs

/-!
# Lifts of the braid mirror to `SL(2)`, and a no-equivariant-surjection lemma

Audit: `docs/audits/2026-12-13-one-bit-torsors-e3.md` (issue #14203). The Kummer-class
independence of the root bit (`d² − 4`), the colour bit (`−1`) and the ruling bit (`5`) is
`MathlibExt.QuadraticClassIndependence.quadraticClasses_independent`. This file adds:

* `no_equivariant_surjective_of_fixes`: if one group element fixes every point of `α` and moves
  some point of `β`, there is no equivariant surjection `α → β`. Applied to the group generated
  by the mirror `M` (braiding `c ↦ c⁻¹`) and duality `D` (`W ↦ W*`): `D` fixes the root bit and
  moves the colour bit, `M` does the opposite (computed on `U_q(sl₃)` in the E3 probe; the mirror
  half is `BringChiralityBits.hecke_mirror`). So neither bit is an equivariant image of the
  other.
* `mirror_lifts_iff`: in any ring `A` (for instance `Module.End R V`), let `J` be an involution
  implementing the mirror on `S, T` (`J S J = S⁻¹`, `J T J = T⁻¹`; for the image of `B₃` in
  `SL(2, ℤ)` this is `BringChiralityBits.mirror_is_J`). Then the elements `g` with
  `g S = S⁻¹ g` and `g T = T⁻¹ g` are exactly `J z` with `z` in the centraliser of `S, T`.
  For `V = R²` the centraliser of the two unipotents is the scalars (standard), and
  `det (J z) = −z²`, so the lifts of the mirror to `SL(2, R)` are `z J` with `z² = −1`: the
  square roots of `−1`, i.e. the colour bit's torsor (class `−1`), not the root bit's. This
  sharpens the mod-5 remark in `BringChiralityBits` (the mirror turns inner exactly when `√−1`
  is chosen). The mirror therefore carries two different torsors: its action on the Hecke root
  (class `d² − 4`) and its lifts (class `−1`).

Tier A (no `QOU.*` imports). Generic `CommRing`, sorry-free, no empirical input.
-/

namespace MathlibExt.MirrorLiftSqrtNegOne

/-- No equivariant surjection from a set on which `γ` acts trivially onto one where it does
not. -/
theorem no_equivariant_surjective_of_fixes {Γ α β : Type*} [Monoid Γ] [MulAction Γ α]
    [MulAction Γ β] (γ : Γ) (hα : ∀ a : α, γ • a = a) (b : β) (hb : γ • b ≠ b)
    (e : α → β) (he : ∀ (g : Γ) (a : α), e (g • a) = g • e a) : ¬ Function.Surjective e := by
  intro hs
  obtain ⟨a, rfl⟩ := hs b
  exact hb (by rw [← he, hα])

variable {A : Type*} [Ring A]

/-- **Lifts of the mirror are `J` times the centraliser.** Ring-level, no matrices: `J` is any
involution conjugating `S ↦ S⁻¹`, `T ↦ T⁻¹`. -/
theorem mirror_lifts_iff {S T Sinv Tinv J : A} (hJ : J * J = 1)
    (hJS : J * S * J = Sinv) (hJT : J * T * J = Tinv) (g : A) :
    (g * S = Sinv * g ∧ g * T = Tinv * g) ↔
      ∃ z : A, z * S = S * z ∧ z * T = T * z ∧ g = J * z := by
  have key : ∀ {X Xinv : A}, J * X * J = Xinv → ∀ z : A,
      (J * z) * X = Xinv * (J * z) ↔ z * X = X * z := by
    intro X Xinv hX z
    rw [← hX]
    constructor
    · intro h
      have h' := congrArg (J * ·) h
      simp only [← mul_assoc, hJ, one_mul] at h'
      simpa [mul_assoc, hJ] using h'
    · intro h
      rw [mul_assoc J z X, h]
      have : J * (J * z) = z := by rw [← mul_assoc, hJ, one_mul]
      simp only [mul_assoc, this]
  constructor
  · rintro ⟨hS, hT⟩
    have hg : g = J * (J * g) := by rw [← mul_assoc, hJ, one_mul]
    refine ⟨J * g, ?_, ?_, hg⟩
    · exact (key hJS (J * g)).mp (hg ▸ hS)
    · exact (key hJT (J * g)).mp (hg ▸ hT)
  · rintro ⟨z, hzS, hzT, rfl⟩
    exact ⟨(key hJS z).mpr hzS, (key hJT z).mpr hzT⟩

end MathlibExt.MirrorLiftSqrtNegOne
