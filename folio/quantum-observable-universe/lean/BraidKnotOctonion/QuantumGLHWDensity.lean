/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.QuantumGLHWDim

/-!
# The Hecke action on the highest-weight spaces is dense (G3.4c)

Bean `qou-gl343`. Over a linearly ordered field at `q` not a root of unity:

* `resHW_bijective`: restriction from the commutant `B'` of `uqGens` to the highest-weight spaces,
  `B' → ∏_μ End(HW_μ)`, is a linear bijection. It is injective by `resHW_injective` (F3), and the
  dimensions agree by `sum_sq_finrank_hwSpace_eq`.
* `exists_jimbo_restrict_eq`: for every occurring weight `μ` and every linear map
  `f : HW_μ → HW_μ`, some `x ∈ H_{m+1}(q)` acts on `HW_μ` as `f` and acts by zero on every other
  `HW_ν`. In particular each nonzero `HW_μ` is a simple `H_{m+1}(q)`-module (density), and distinct
  `HW_μ` are pairwise non-isomorphic.

This file does not prove which Specht module `HW_μ` is, i.e. `HW_μ ≅ S_{λ(μ)}`.

## Base ring (§7c)

A linearly ordered field, inherited from `range_rhoGL_eq_commutant`.
-/

namespace QOU.SchurWeyl.QuantumGL

open QOU.SchurWeyl.JimboGL
open QOU.SchurWeyl.QuantumGLRing (Tensor rhoGL endOf hwSpaceOf range_rhoGL_eq_map
  range_rhoGL_eq_commutant)

variable {L : Type*} [Field L] [LinearOrder L] [IsStrictOrderedRing L] {d : ℕ} [NeZero d]

/-- **Wedderburn form of G3.4**: `B' ≅ ∏_μ End(HW_μ)` by restriction. -/
theorem resHW_bijective (q : L) (hq : q ≠ 0) (hgen : GenericParameter.NotRootOfUnity q)
    (m : ℕ) : Function.Bijective (QuantumGLRing.resHW (d := d) q q⁻¹ m) := by
  have hinj := QuantumGLRing.resHW_injective (d := d) q m
  refine ⟨hinj, ?_⟩
  haveI : FiniteDimensional L (QuantumGLRing.commutant (QuantumGLRing.uqGens (d := d) q q⁻¹ m)) :=
    FiniteDimensional.finiteDimensional_submodule _
  have hr := LinearMap.finrank_range_of_inj hinj
  have htop : LinearMap.range (QuantumGLRing.resHW (d := d) q q⁻¹ m) = ⊤ := by
    haveI : ∀ μ : occWeights d m,
        Module.Finite L (hwSpaceOf q q⁻¹ m μ.1 →ₗ[L] hwSpaceOf q q⁻¹ m μ.1) := fun μ => by
      haveI : FiniteDimensional L (hwSpaceOf (d := d) q q⁻¹ m μ.1) :=
        FiniteDimensional.finiteDimensional_submodule _
      exact Module.Finite.linearMap L L _ _
    refine Submodule.eq_top_of_finrank_eq (K := L)
      (V := (μ : occWeights d m) → (hwSpaceOf q q⁻¹ m μ.1 →ₗ[L] hwSpaceOf q q⁻¹ m μ.1)) ?_
    rw [hr, Module.finrank_pi_fintype, ← range_rhoGL_eq_commutant q hq hgen m,
      range_rhoGL_eq_map q hq m, LinearEquiv.finrank_map_eq,
      finrank_range_jimbo q hq hgen m, ← sum_sq_finrank_hwSpace_eq q hq hgen m,
      ← Finset.sum_coe_sort (occWeights d m)]
    refine Finset.sum_congr rfl fun μ _ => ?_
    rw [Module.finrank_linearMap, sq]
  exact LinearMap.range_eq_top.mp htop

/-- **Density on operators**: every endomorphism of one highest-weight space is realised by the
Hecke action, which can moreover be chosen to vanish on every other highest-weight space. -/
theorem exists_rhoGL_restrict_eq (q : L) (hq : q ≠ 0) (hgen : GenericParameter.NotRootOfUnity q)
    (m : ℕ) (μ : occWeights d m) (f : hwSpaceOf q q⁻¹ m μ.1 →ₗ[L] hwSpaceOf q q⁻¹ m μ.1) :
    ∃ x : Hecke L q q⁻¹ m,
      (∀ v (hv : v ∈ hwSpaceOf q q⁻¹ m μ.1),
          rhoGL q q⁻¹ (mul_inv_cancel₀ hq) m x v = (f ⟨v, hv⟩ : Tensor L d (m + 1))) ∧
      ∀ ν : occWeights d m, ν ≠ μ → ∀ w ∈ hwSpaceOf q q⁻¹ m ν.1,
        rhoGL q q⁻¹ (mul_inv_cancel₀ hq) m x w = 0 := by
  obtain ⟨Y, hY⟩ := (resHW_bijective (d := d) q hq hgen m).2 (Pi.single μ f)
  have hYr : Y.1 ∈ LinearMap.range (rhoGL (d := d) q q⁻¹ (mul_inv_cancel₀ hq) m).toLinearMap := by
    rw [range_rhoGL_eq_commutant q hq hgen m]; exact Y.2
  obtain ⟨x, hx⟩ := hYr
  have hx' : rhoGL (d := d) q q⁻¹ (mul_inv_cancel₀ hq) m x = Y.1 := hx
  refine ⟨x, fun v hv => ?_, fun ν hν w hw => ?_⟩
  · rw [hx']
    have := congrArg (fun g => ((g μ) ⟨v, hv⟩ : Tensor L d (m + 1))) hY
    simpa only [Pi.single_eq_same] using this
  · rw [hx']
    have := congrArg (fun g => ((g ν) ⟨w, hw⟩ : Tensor L d (m + 1))) hY
    simpa only [Pi.single_eq_of_ne hν, LinearMap.zero_apply, ZeroMemClass.coe_zero] using this

/-- **Density**, in coordinates on the Matrix highest-weight spaces. -/
theorem exists_jimbo_restrict_eq (q : L) (hq : q ≠ 0) (hgen : GenericParameter.NotRootOfUnity q)
    (m : ℕ) (μ : occWeights d m) (f : hwSpace q m μ.1 →ₗ[L] hwSpace q m μ.1) :
    ∃ x : Hecke L q q⁻¹ m,
      (∀ v ∈ hwSpace q m μ.1, ∀ hv : v ∈ hwSpace q m μ.1,
          (jimbo d q hq m x).mulVec v = (f ⟨v, hv⟩ : (Fin (m + 1) → Fin d) → L)) ∧
      ∀ ν : occWeights d m, ν ≠ μ → ∀ w ∈ hwSpace q m ν.1, (jimbo d q hq m x).mulVec w = 0 := by
  have hj : ∀ (x : Hecke L q q⁻¹ m) (v : Tensor L d (m + 1)),
      (jimbo d q hq m x).mulVec v = rhoGL q q⁻¹ (mul_inv_cancel₀ hq) m x v := fun x v => by
    rw [rhoGL_inv_eq q hq m x]; rfl
  suffices h : ∀ (S : Submodule L (Tensor L d (m + 1))) (hS : hwSpaceOf q q⁻¹ m μ.1 = S)
      (f : S →ₗ[L] S), ∃ x : Hecke L q q⁻¹ m,
        (∀ v ∈ S, ∀ hv : v ∈ S, (jimbo d q hq m x).mulVec v = (f ⟨v, hv⟩ : Tensor L d (m + 1))) ∧
        ∀ ν : occWeights d m, ν ≠ μ → ∀ w ∈ hwSpace q m ν.1, (jimbo d q hq m x).mulVec w = 0 from
    h _ (hwSpaceOf_inv_eq q m μ.1) f
  rintro S rfl f
  obtain ⟨x, h1, h2⟩ := exists_rhoGL_restrict_eq q hq hgen m μ f
  refine ⟨x, fun v _ hv => by rw [hj]; exact h1 v hv, fun ν hν w hw => ?_⟩
  rw [hj]
  exact h2 ν hν w (by rw [hwSpaceOf_inv_eq]; exact hw)

end QOU.SchurWeyl.QuantumGL
