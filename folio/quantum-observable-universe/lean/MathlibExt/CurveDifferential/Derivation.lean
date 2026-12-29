/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.Etale.Kaehler
import Mathlib.RingTheory.Kaehler.Polynomial

/-!
# The derivation `d/dz` on a curve, and exactness of its jets

Let `B` be a commutative `R`-algebra and `z : B` such that `dz` generates the Kähler differentials
`Ω[B⁄R]`: the function `z` is a local coordinate at every point of `B`. If `δ : B → B` is an
`R`-derivation with `δ z = 1`, the total derivative `d/dz`, then `d f = δ f · dz` for every `f`
(`map_eq_smul`), in `Ω[B⁄R]` and for every derivation of `B` into a `B`-module. In particular
the jet differential `δⁿ⁺¹ f · dz` is the differential of `δⁿ f` (`iterate_succ_smul`).

When `B` is formally étale over the polynomial ring `R[z]`, there is exactly one such `δ`, and
`Ω[B⁄R]` is free on `dz` (`existsUnique_derivation`, `span_D_eq_top`).
-/

set_option autoImplicit false

open KaehlerDifferential Polynomial TensorProduct

namespace MathlibExt.CurveDifferential

section Exact

variable {R B : Type*} [CommRing R] [CommRing B] [Algebra R B] {z : B}

/-- **`d f = (d f / d z) d z`**, for every derivation `d` of `B` into a `B`-module, when `dz`
generates the Kähler differentials and `δ` is a derivation with `δ z = 1`. -/
theorem map_eq_smul (hz : Submodule.span B {D R B z} = ⊤) (δ : Derivation R B B) (hδ : δ z = 1)
    {M : Type*} [AddCommGroup M] [Module B M] [Module R M] [IsScalarTower R B M]
    (d : Derivation R B M) (f : B) : d f = δ f • d z := by
  obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp
    (hz ▸ Submodule.mem_top : D R B f ∈ Submodule.span B {D R B z})
  have h1 : δ f = c := by
    rw [← δ.liftKaehlerDifferential_comp_D, ← hc, map_smul, δ.liftKaehlerDifferential_comp_D, hδ,
      smul_eq_mul, mul_one]
  rw [← d.liftKaehlerDifferential_comp_D, ← hc, map_smul, d.liftKaehlerDifferential_comp_D, h1]

/-- **The jet differentials are exact.** For `n ≥ 1` the `n`-th jet differential `f⁽ⁿ⁾ dz` is the
differential of the function `f⁽ⁿ⁻¹⁾`. -/
theorem iterate_succ_smul (hz : Submodule.span B {D R B z} = ⊤) (δ : Derivation R B B)
    (hδ : δ z = 1) {M : Type*} [AddCommGroup M] [Module B M] [Module R M] [IsScalarTower R B M]
    (d : Derivation R B M) (f : B) (n : ℕ) : δ^[n + 1] f • d z = d (δ^[n] f) := by
  rw [Function.iterate_succ_apply', ← map_eq_smul hz δ hδ d]

end Exact

section Etale

universe u

variable (R : Type u) (B : Type u) [CommRing R] [CommRing B] [Algebra R B] [Algebra R[X] B]
  [IsScalarTower R R[X] B] [Algebra.FormallyEtale R[X] B]

/-- `dz` generates the Kähler differentials of an algebra that is formally étale over `R[z]`. -/
theorem span_D_eq_top : Submodule.span B {D R B (algebraMap R[X] B X)} = ⊤ := by
  let e := tensorKaehlerEquivOfFormallyEtale R R[X] B
  refine eq_top_iff.mpr fun w _ => ?_
  obtain ⟨t, rfl⟩ := e.surjective w
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add a b ha hb => rw [map_add]; exact add_mem (ha trivial) (hb trivial)
  | tmul b y =>
    obtain ⟨p, rfl⟩ := (polynomialEquiv R).symm.surjective y
    refine Submodule.mem_span_singleton.mpr ⟨b * algebraMap R[X] B p, ?_⟩
    simp only [e, polynomialEquiv_symm, mul_smul, algebraMap_smul]
    simp [smul_comm b p]

/-- **The total derivative `d/dz` exists and is unique** on an algebra that is formally étale over
`R[z]`. -/
theorem existsUnique_derivation :
    ∃! δ : Derivation R B B, δ (algebraMap R[X] B X) = 1 := by
  let e := tensorKaehlerEquivOfFormallyEtale R R[X] B
  let φ : Ω[B⁄R] →ₗ[B] B :=
    (Algebra.TensorProduct.rid R[X] B B).toLinearMap.comp
      ((AlgebraTensorModule.lTensor B B (polynomialEquiv R).toLinearMap).comp e.symm.toLinearMap)
  refine ⟨φ.compDer (D R B), ?_, fun δ hδ => ?_⟩
  · simp [φ, e, tensorKaehlerEquivOfFormallyEtale_symm_D_algebraMap]
  · refine Derivation.ext fun f => ?_
    have h := map_eq_smul (span_D_eq_top R B) δ hδ (φ.compDer (D R B)) f
    rw [h]
    simp [φ, e, tensorKaehlerEquivOfFormallyEtale_symm_D_algebraMap]

end Etale

end MathlibExt.CurveDifferential
