/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.QuantumGLNotRootOfUnity

set_option backward.isDefEq.respectTransparency false

/-!
# The Hecke action on the highest-weight spaces is dense (G3.4c)

Bean `qou-gl343`. Over any field at `q ≠ 0` not a root of unity:

* `resHW_bijective`: restriction from the commutant `B'` of `uqGens` to the highest-weight spaces,
  `B' → ∏_μ End(HW_μ)`, is a linear bijection. It is injective because the highest-weight vectors
  generate (`resHW_injective_notRoot`), and onto already on the image of `H` (`hwRes_surjective`).
* `exists_jimbo_restrict_eq`: for every occurring weight `μ` and every linear map
  `f : HW_μ → HW_μ`, some `x ∈ H_{m+1}(q)` acts on `HW_μ` as `f` and acts by zero on every other
  `HW_ν`. In particular each nonzero `HW_μ` is a simple `H_{m+1}(q)`-module (density), and distinct
  `HW_μ` are pairwise non-isomorphic.

Which Specht module `HW_μ` is, i.e. `HW_μ ≅ S_{λ(μ)}`, is in `QuantumGLHWSpechtId`.

## Base ring (§7c)

Any field; no characteristic or ordering hypothesis.
-/

namespace QOU.SchurWeyl.QuantumGL

open QOU.SchurWeyl.JimboGL
open QOU.SchurWeyl.QuantumGLRing (Tensor rhoGL endOf hwSpaceOf)

variable {L : Type*} [Field L] {d : ℕ} [NeZero d]

/-- **Wedderburn form of G3.4**: `B' ≅ ∏_μ End(HW_μ)` by restriction. -/
theorem resHW_bijective (q : L) (hq : q ≠ 0) (hgen : GenericParameter.NotRootOfUnity q)
    (m : ℕ) : Function.Bijective (QuantumGLRing.resHW (d := d) q q⁻¹ m) := by
  refine ⟨resHW_injective_notRoot q hq hgen m, fun f => ?_⟩
  obtain ⟨x, hx⟩ := hwRes_surjective (d := d) q hq hgen m f
  exact ⟨⟨_, rho_mem_commutant q hq m x⟩, hx⟩

/-- **Density on operators**: every endomorphism of one highest-weight space is realised by the
Hecke action, which can moreover be chosen to vanish on every other highest-weight space. -/
theorem exists_rhoGL_restrict_eq (q : L) (hq : q ≠ 0) (hgen : GenericParameter.NotRootOfUnity q)
    (m : ℕ) (μ : occWeights d m) (f : hwSpaceOf q q⁻¹ m μ.1 →ₗ[L] hwSpaceOf q q⁻¹ m μ.1) :
    ∃ x : Hecke L q q⁻¹ m,
      (∀ v (hv : v ∈ hwSpaceOf q q⁻¹ m μ.1),
          rhoGL q q⁻¹ (mul_inv_cancel₀ hq) m x v = (f ⟨v, hv⟩ : Tensor L d (m + 1))) ∧
      ∀ ν : occWeights d m, ν ≠ μ → ∀ w ∈ hwSpaceOf q q⁻¹ m ν.1,
        rhoGL q q⁻¹ (mul_inv_cancel₀ hq) m x w = 0 := by
  obtain ⟨x, hx⟩ := hwRes_surjective (d := d) q hq hgen m (Pi.single μ f)
  refine ⟨x, fun v hv => ?_, fun ν hν w hw => ?_⟩
  · have := congrArg (fun g => ((g μ) ⟨v, hv⟩ : Tensor L d (m + 1))) hx
    exact this.trans (by rw [Pi.single_eq_same])
  · have := congrArg (fun g => ((g ν) ⟨w, hw⟩ : Tensor L d (m + 1))) hx
    exact this.trans (by rw [Pi.single_eq_of_ne hν]; rfl)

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
