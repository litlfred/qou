/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.TemperleyLiebCommutantGL2
import BraidKnotOctonion.QuantumSl2NotRootOfUnity
import HeckeTemperleyLieb.TemperleyLiebMarkovNondegenerate

/-!
# Temperley–Lieb is the commutant of `U_q(sl₂)`, for every `q` that is not a root of unity

`V = K²` over any field `K`, `q ≠ 0`, `n = m + 1` tensor factors, `TL_n = TL_n(q + q⁻¹)`.

* `range_tlRepEnd_eq_range_rho`: `TL_n` and the Hecke algebra `H_n(q)` have the same image on
  `V^{⊗n}`, for every `q ≠ 0`, roots of unity included: `e_a` acts as `q − σ_a`.
* `tlRepEnd_injective_notRoot`: `TL_n` acts faithfully if `q` is not a root of unity.
* `finrank_range_tlRepEnd`: the image has dimension the Catalan number `catalan (m + 1)`.
* `range_tlRepEnd_eq_centralizer_sl2`: the image of `TL_n` is everything that commutes with
  `E, F, K, K⁻¹`.
* `tlEquivCommutantSL2`: **`TL_n(q + q⁻¹) ≃ₐ[K] End_{U_q(sl₂)}(V^{⊗n})`**, `e_a` acting as itself.
* `tlEquivCommutantGL2_notRoot`: the same with `U_q(gl₂)`. It extends `tlEquivCommutantGL2`, which
  is over a field of characteristic `0` at `q` transcendental over `ℚ`.

## The argument

The matrix units of the blocks of `H_n(q)` with at most two rows stay independent on `V^{⊗n}`
(`hwRes_unitComb_injective`), so the image has dimension at least `∑ (f^λ)²` over those `λ`, which
is `catalan (m + 1)`. The normal forms of Jones span `TL_n`, so its dimension is at most
`catalan (m + 1)`. As `TL_n` maps onto that image, it maps injectively. The image is the commutant by
quantum Schur–Weyl duality, and `U_q(sl₂)` and `U_q(gl₂)` have the same image on `V^{⊗n}`, because
the eigenvalues of `K` separate the weights.

## Base ring (§7c)

A field, because of dimensions and of Schur–Weyl duality; no characteristic, ordering or closure
hypothesis.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252 (the statement; the proof here
--   is independent of it).
-/

namespace QOU.SchurWeyl

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebDimCatalan
open QOU.SchurWeyl.JimboActionKernel QOU.SchurWeyl.JimboKernelGeneric
open QOU.SchurWeyl.QuantumGL QOU.Mathlib
open QOU.SchurWeyl.QuantumGLRing (sl2GensEnd uqGensCartan)

variable {K : Type*} [Field K] (q : K) (hq : q ≠ 0)

/-- Commuting with the generators is commuting with the algebra they generate. -/
theorem centralizer_adjoin_eq {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (s : Set A) :
    Subalgebra.centralizer R (Algebra.adjoin R s : Set A) = Subalgebra.centralizer R s := by
  refine le_antisymm (Subalgebra.centralizer_le R _ _ Algebra.subset_adjoin) fun x hx => ?_
  have h : Algebra.adjoin R s ≤ Subalgebra.centralizer R {x} :=
    Algebra.adjoin_le fun y hy => (Subalgebra.mem_centralizer_iff R).mpr (by
      rintro _ rfl
      exact ((Subalgebra.mem_centralizer_iff R).mp hx y hy).symm)
  exact (Subalgebra.mem_centralizer_iff R).mpr fun y hy =>
    ((Subalgebra.mem_centralizer_iff R).mp (h hy) x rfl).symm

/-- `e_a` acts on `V^{⊗(m+1)}` as `q − σ_a`. -/
theorem tlRepEnd_e (m : ℕ) (a : Fin m) :
    tlRepEnd q hq m (e K (q + q⁻¹) adjFin a)
      = rho 2 q hq m (algebraMap K _ q - Hecke.σ K q q⁻¹ m a) := by
  rw [rho, rhoGL_two_eq q hq m, AlgHom.comp_apply, map_sub, AlgHom.commutes,
    JimboActionKernel.jimbo_σ,
    strandBraid_eq (mul_inv_cancel₀ hq), map_add, map_smul, AlgHom.commutes, neg_one_smul,
    ← sub_eq_add_neg, sub_sub_cancel]
  rfl

/-- **`TL_{m+1}(q + q⁻¹)` and `H_{m+1}(q)` have the same image on `V^{⊗(m+1)}`**, for every
`q ≠ 0`. -/
theorem range_tlRepEnd_eq_range_rho (m : ℕ) :
    (tlRepEnd q hq m).range = (rho 2 q hq m).range := by
  apply le_antisymm
  · rintro _ ⟨t, rfl⟩
    have hle : Algebra.adjoin K (Set.range (e K (q + q⁻¹) (adjFin (n := m))))
        ≤ (rho 2 q hq m).range.comap (tlRepEnd q hq m) :=
      Algebra.adjoin_le (by rintro _ ⟨a, rfl⟩; exact ⟨_, (tlRepEnd_e q hq m a).symm⟩)
    exact hle (QOU.MathlibExt.TemperleyLiebMarkov.mem_adjoin_e t)
  · rintro _ ⟨x, rfl⟩
    obtain ⟨t, ht⟩ := jimbo_mem_range_tlRep q hq m x
    refine ⟨t, ?_⟩
    show QuantumGLRing.endOf K 2 (m + 1) (tlRep (R := K) q q⁻¹ m (mul_inv_cancel₀ hq) t)
      = rho 2 q hq m x
    rw [show tlRep (R := K) q q⁻¹ m (mul_inv_cancel₀ hq) t = jimbo q hq m x from ht, rho,
      rhoGL_two_eq q hq m]
    rfl

/-- Having at most two rows, said with columns and with rows. -/
theorem colLen_le_two_iff (μ : YoungDiagram) : μ.colLen 0 ≤ 2 ↔ μ.rowLen 2 = 0 := by
  rw [← not_lt, ← YoungDiagram.mem_iff_lt_colLen, YoungDiagram.mem_iff_lt_rowLen]
  omega

/-- There are `catalan (m + 1)` matrix units in the blocks with at most two rows. -/
theorem card_unitIdx_two (m : ℕ) : Fintype.card (UnitIdx 2 m) = catalan (m + 1) := by
  rw [Fintype.card_sigma]
  have h := TraceQuotGeneric.sum_twoRow_card_sq_eq_catalan m
  have h' := Int.ofNat_inj.mp h
  rw [← h']
  refine Fintype.sum_equiv (Equiv.subtypeEquivRight fun lam => colLen_le_two_iff _) _ _
    fun lam => ?_
  rw [Fintype.card_prod]
  rfl

variable (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ)

include hq2 in
theorem catalan_le_finrank_range_rho :
    catalan (m + 1) ≤ Module.finrank K (LinearMap.range (rho 2 q hq m).toLinearMap) := by
  rw [← card_unitIdx_two m, ← Module.finrank_fintype_fun_eq_card K]
  let f : (UnitIdx 2 m → K) →ₗ[K] LinearMap.range (rho 2 q hq m).toLinearMap :=
    (rho 2 q hq m).toLinearMap.rangeRestrict.comp (unitComb (d := 2) q hq hq2 m)
  refine LinearMap.finrank_le_finrank_of_injective (f := f) ?_
  refine (injective_iff_map_eq_zero f).mpr fun a ha => ?_
  refine (injective_iff_map_eq_zero _).mp (hwRes_unitComb_injective (d := 2) q hq hq2 m) a ?_
  have h0 : rho 2 q hq m (unitComb (d := 2) q hq hq2 m a) = 0 := congrArg Subtype.val ha
  refine funext fun μ => LinearMap.ext fun v => Subtype.ext ?_
  rw [LinearMap.comp_apply, hwRes_apply, h0]
  rfl

include hq2 in
/-- The image of `TL_{m+1}(q + q⁻¹)` has dimension `catalan (m + 1)`, and so has the algebra. -/
theorem finrank_range_tlRepEnd :
    Module.finrank K (tlRepEnd q hq m).range = catalan (m + 1) ∧
      Module.finrank K (TLFin K (q + q⁻¹) m) = catalan (m + 1) := by
  haveI := finite_tlFin (q + q⁻¹) m
  have h1 : catalan (m + 1) ≤ Module.finrank K (tlRepEnd q hq m).range := by
    rw [range_tlRepEnd_eq_range_rho q hq m]
    exact catalan_le_finrank_range_rho q hq hq2 m
  have h2 : Module.finrank K (tlRepEnd q hq m).range ≤ Module.finrank K (TLFin K (q + q⁻¹) m) :=
    LinearMap.finrank_range_le (tlRepEnd q hq m).toLinearMap
  have h3 := QOU.MathlibExt.TemperleyLiebNormalFormSpanning.finrank_le_catalan (q + q⁻¹) m
  omega

include hq2 in
/-- **`TL_{m+1}(q + q⁻¹)` acts faithfully on `V^{⊗(m+1)}`**, over any field, at every `q ≠ 0` that
is not a root of unity. -/
theorem tlRepEnd_injective_notRoot : Function.Injective (tlRepEnd q hq m) := by
  haveI := finite_tlFin (q + q⁻¹) m
  obtain ⟨h1, h2⟩ := finrank_range_tlRepEnd q hq hq2 m
  have h := LinearMap.finrank_range_add_finrank_ker (tlRepEnd q hq m).toLinearMap
  have h1' : Module.finrank K (LinearMap.range (tlRepEnd q hq m).toLinearMap) = catalan (m + 1) := h1
  have h0 : Module.finrank K (LinearMap.ker (tlRepEnd q hq m).toLinearMap) = 0 := by omega
  exact LinearMap.ker_eq_bot.mp (Submodule.finrank_eq_zero.mp h0)

include hq2 in
/-- **The image of `TL_{m+1}(q + q⁻¹)` is the commutant of `E, F, K, K⁻¹`** on `V^{⊗(m+1)}`. -/
theorem range_tlRepEnd_eq_centralizer_sl2 :
    (tlRepEnd q hq m).range = Subalgebra.centralizer K (sl2GensEnd q q⁻¹ m) := by
  rw [range_tlRepEnd_eq_range_rho q hq m,
    (quantum_schur_weyl_duality_sl2 q hq hq2 m).1.2, centralizer_adjoin_eq]

include hq2 in
/-- **The image of `TL_{m+1}(q + q⁻¹)` is the commutant of `U_q(gl₂)`**, over any field, at every
`q ≠ 0` that is not a root of unity. -/
theorem range_tlRepEnd_eq_centralizer_gl2 :
    (tlRepEnd q hq m).range = Subalgebra.centralizer K (uqGensCartan (d := 2) q q⁻¹ m) := by
  rw [range_tlRepEnd_eq_range_rho q hq m,
    (quantum_schur_weyl_duality (d := 2) q hq hq2 m).1.2, uqImage,
    centralizer_adjoin_eq]

/-- **`TL_{m+1}(q + q⁻¹) ≃ₐ[K] End_{U_q(sl₂)}(V^{⊗(m+1)})`**, `V = K²`, over any field `K`, at every
`q ≠ 0` that is not a root of unity. -/
-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252
noncomputable def tlEquivCommutantSL2 :
    TLFin K (q + q⁻¹) m ≃ₐ[K] Subalgebra.centralizer K (sl2GensEnd q q⁻¹ m) :=
  (AlgEquiv.ofInjective (tlRepEnd q hq m) (tlRepEnd_injective_notRoot q hq hq2 m)).trans
    (Subalgebra.equivOfEq _ _ (range_tlRepEnd_eq_centralizer_sl2 q hq hq2 m))

@[simp] theorem tlEquivCommutantSL2_apply (t : TLFin K (q + q⁻¹) m) :
    (tlEquivCommutantSL2 q hq hq2 m t : Module.End K (QuantumGLRing.Tensor K 2 (m + 1)))
      = tlRepEnd q hq m t := rfl

/-- **`TL_{m+1}(q + q⁻¹) ≃ₐ[K] End_{U_q(gl₂)}(V^{⊗(m+1)})`**, over any field `K`, at every `q ≠ 0`
that is not a root of unity. -/
noncomputable def tlEquivCommutantGL2_notRoot :
    TLFin K (q + q⁻¹) m ≃ₐ[K] Subalgebra.centralizer K (uqGensCartan (d := 2) q q⁻¹ m) :=
  (AlgEquiv.ofInjective (tlRepEnd q hq m) (tlRepEnd_injective_notRoot q hq hq2 m)).trans
    (Subalgebra.equivOfEq _ _ (range_tlRepEnd_eq_centralizer_gl2 q hq hq2 m))

end QOU.SchurWeyl
