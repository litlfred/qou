import BraidKnotOctonion.WeightModuleBraiding
import Mathlib.LinearAlgebra.Trace

/-!
# The quantum trace of the Borromean braid on three weight modules

`borTr ρ σ τ` is the quantum trace of the braid `(σ₁σ₂⁻¹)³` with the weight modules `ρ`, `σ`, `τ` of `U_q(sl₂)` on its three
strands. Each step of the braid is natural in the three modules (`borBr_natural`), and so:

* `borTr` depends on the modules only up to isomorphism (`borTr_iso`);
* `borTr` is unchanged when the strands are moved cyclically (`borTr_cyc`);
* `borTr` is additive in each module (`borTr_split`): if `ρ` is the direct sum of `ρ₁` and `ρ₂`, then
  `borTr ρ σ τ = borTr ρ₁ σ τ + borTr ρ₂ σ τ`.

The base ring is commutative and the modules are finite and free.

-- Ref: [turaev1994] Turaev, "Quantum invariants of knots and 3-manifolds", Ch. I
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open Quasitriangular
open scoped TensorProduct

universe u

variable {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1}
  {M N P M' N' P' : Type u} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] [AddCommGroup P] [Module R P]
  [AddCommGroup M'] [Module R M'] [AddCommGroup N'] [Module R N'] [AddCommGroup P'] [Module R P']

/-- A map of weight modules commutes with `K`. -/
theorem IsWtHom.Kp {ρ : WtRep hsi (Module.End R M)} {ρ' : WtRep hsi (Module.End R M')} {f : M →ₗ[R] M'}
    (hf : IsWtHom ρ ρ' f) (x : M) : f (ρ.Kp x) = ρ'.Kp (f x) := by
  have h : ∀ (a : ℤ) (y : M), f (ρ.Kp (ρ.P a y)) = ρ'.Kp (f (ρ.P a y)) := fun a y => by
    have e1 : ρ.Kp (ρ.P a y) = zpowOf s si hsi (2 * a) • ρ.P a y := LinearMap.congr_fun (ρ.Kp_P a) y
    have e2 : ρ'.Kp (ρ'.P a (f y)) = zpowOf s si hsi (2 * a) • ρ'.P a (f y) := LinearMap.congr_fun (ρ'.Kp_P a) (f y)
    have e3 : f (ρ.P a y) = ρ'.P a (f y) := LinearMap.congr_fun (hf.P a) y
    rw [e1, map_smul, e3, e2]
  have hx : x = ∑ a ∈ ρ.S, ρ.P a x := by
    rw [← LinearMap.sum_apply, ρ.P_sum]; rfl
  rw [hx]; simp only [map_sum, h]

theorem IsWtHom.id (ρ : WtRep hsi (Module.End R M)) : IsWtHom ρ ρ LinearMap.id := ⟨rfl, rfl, fun _ => rfl⟩

theorem IsWtHom.comp {ρ : WtRep hsi (Module.End R M)} {σ : WtRep hsi (Module.End R N)} {τ : WtRep hsi (Module.End R P)}
    {g : N →ₗ[R] P} {f : M →ₗ[R] N} (hg : IsWtHom σ τ g) (hf : IsWtHom ρ σ f) : IsWtHom ρ τ (g ∘ₗ f) :=
  ⟨by rw [LinearMap.comp_assoc, hf.E, ← LinearMap.comp_assoc, hg.E, LinearMap.comp_assoc],
   by rw [LinearMap.comp_assoc, hf.F, ← LinearMap.comp_assoc, hg.F, LinearMap.comp_assoc],
   fun a => by rw [LinearMap.comp_assoc, hf.P, ← LinearMap.comp_assoc, hg.P, LinearMap.comp_assoc]⟩

/-- The inverse of an invertible map of weight modules is one. -/
theorem IsWtHom.symm {ρ : WtRep hsi (Module.End R M)} {σ : WtRep hsi (Module.End R N)} {e : M ≃ₗ[R] N}
    (he : IsWtHom ρ σ e.toLinearMap) : IsWtHom σ ρ e.symm.toLinearMap := by
  have key : ∀ {a : Module.End R M} {b : Module.End R N}, e.toLinearMap ∘ₗ a = b ∘ₗ e.toLinearMap →
      e.symm.toLinearMap ∘ₗ b = a ∘ₗ e.symm.toLinearMap := fun {a b} h => by
    refine LinearMap.ext fun x => ?_
    have := LinearMap.congr_fun h (e.symm x)
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply] at this ⊢
    rw [← this, LinearEquiv.symm_apply_apply]
  exact ⟨key he.E, key he.F, fun a => key (he.P a)⟩

section Step

variable (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) (τ : WtRep hsi (Module.End R P))

/-- `σ₁σ₂⁻¹` on the modules `M`, `N`, `P`: `M` crosses `N`, then `M` and `P` cross the other way. -/
noncomputable def borSt : (M ⊗[R] N) ⊗[R] P →ₗ[R] (N ⊗[R] P) ⊗[R] M :=
  (TensorProduct.assoc R N P M).symm.toLinearMap ∘ₗ LinearMap.lTensor N (Rc τ ρ).symm.toLinearMap ∘ₗ
    (TensorProduct.assoc R N M P).toLinearMap ∘ₗ LinearMap.rTensor P (Rc ρ σ).toLinearMap

/-- `K ⊗ K ⊗ K`. -/
noncomputable def k3 : Module.End R ((M ⊗[R] N) ⊗[R] P) := TensorProduct.map (TensorProduct.map ρ.Kp σ.Kp) τ.Kp

/-- The braid `(σ₁σ₂⁻¹)³` on the modules `M`, `N`, `P`. -/
noncomputable def borBr : Module.End R ((M ⊗[R] N) ⊗[R] P) := borSt τ ρ σ ∘ₗ borSt σ τ ρ ∘ₗ borSt ρ σ τ

/-- **The quantum trace of the braid `(σ₁σ₂⁻¹)³`** with `M`, `N`, `P` on its strands. -/
noncomputable def borTr : R := LinearMap.trace R _ (k3 ρ σ τ ∘ₗ borBr ρ σ τ)

variable {ρ σ τ} {ρ' : WtRep hsi (Module.End R M')} {σ' : WtRep hsi (Module.End R N')} {τ' : WtRep hsi (Module.End R P')}
  {f : M →ₗ[R] M'} {g : N →ₗ[R] N'} {h : P →ₗ[R] P'}

theorem borSt_natural (hf : IsWtHom ρ ρ' f) (hg : IsWtHom σ σ' g) (hh : IsWtHom τ τ' h) :
    borSt ρ' σ' τ' ∘ₗ TensorProduct.map (TensorProduct.map f g) h = TensorProduct.map (TensorProduct.map g h) f ∘ₗ borSt ρ σ τ := by
  have h1 : LinearMap.rTensor P' (Rc ρ' σ').toLinearMap ∘ₗ TensorProduct.map (TensorProduct.map f g) h =
      TensorProduct.map (TensorProduct.map g f) h ∘ₗ LinearMap.rTensor P (Rc ρ σ).toLinearMap := by
    refine TensorProduct.ext' fun x z => ?_
    exact congrArg (· ⊗ₜ[R] h z) (Rc_natural hf hg x).symm
  have h2 : (TensorProduct.assoc R N' M' P').toLinearMap ∘ₗ TensorProduct.map (TensorProduct.map g f) h =
      TensorProduct.map g (TensorProduct.map f h) ∘ₗ (TensorProduct.assoc R N M P).toLinearMap :=
    TensorProduct.ext_threefold fun x y z => rfl
  have h3 : LinearMap.lTensor N' (Rc τ' ρ').symm.toLinearMap ∘ₗ TensorProduct.map g (TensorProduct.map f h) =
      TensorProduct.map g (TensorProduct.map h f) ∘ₗ LinearMap.lTensor N (Rc τ ρ).symm.toLinearMap := by
    refine TensorProduct.ext' fun x z => ?_
    exact congrArg (g x ⊗ₜ[R] ·) (Rc_symm_natural hh hf z).symm
  have h4 : (TensorProduct.assoc R N' P' M').symm.toLinearMap ∘ₗ TensorProduct.map g (TensorProduct.map h f) =
      TensorProduct.map (TensorProduct.map g h) f ∘ₗ (TensorProduct.assoc R N P M).symm.toLinearMap :=
    ext_right fun x y z => rfl
  refine LinearMap.ext fun t => ?_
  have a1 := LinearMap.congr_fun h1 t
  have a2 := LinearMap.congr_fun h2 (LinearMap.rTensor P (Rc ρ σ).toLinearMap t)
  have a3 := LinearMap.congr_fun h3 (TensorProduct.assoc R N M P (LinearMap.rTensor P (Rc ρ σ).toLinearMap t))
  have a4 := LinearMap.congr_fun h4 (LinearMap.lTensor N (Rc τ ρ).symm.toLinearMap
    (TensorProduct.assoc R N M P (LinearMap.rTensor P (Rc ρ σ).toLinearMap t)))
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe] at a1 a2 a3 a4
  simp only [borSt, LinearMap.comp_apply, LinearEquiv.coe_coe]
  rw [a1, a2, a3, a4]

theorem k3_natural (hf : IsWtHom ρ ρ' f) (hg : IsWtHom σ σ' g) (hh : IsWtHom τ τ' h) :
    k3 ρ' σ' τ' ∘ₗ TensorProduct.map (TensorProduct.map f g) h = TensorProduct.map (TensorProduct.map f g) h ∘ₗ k3 ρ σ τ := by
  refine TensorProduct.ext_threefold fun x y z => ?_
  change (ρ'.Kp (f x) ⊗ₜ[R] σ'.Kp (g y)) ⊗ₜ[R] τ'.Kp (h z) = (f (ρ.Kp x) ⊗ₜ[R] g (σ.Kp y)) ⊗ₜ[R] h (τ.Kp z)
  rw [hf.Kp, hg.Kp, hh.Kp]

theorem borBr_natural (hf : IsWtHom ρ ρ' f) (hg : IsWtHom σ σ' g) (hh : IsWtHom τ τ' h) :
    borBr ρ' σ' τ' ∘ₗ TensorProduct.map (TensorProduct.map f g) h = TensorProduct.map (TensorProduct.map f g) h ∘ₗ borBr ρ σ τ := by
  rw [borBr, borBr, LinearMap.comp_assoc, LinearMap.comp_assoc, borSt_natural hf hg hh, ← LinearMap.comp_assoc _ _ (borSt σ' τ' ρ'),
    borSt_natural hg hh hf, LinearMap.comp_assoc, ← LinearMap.comp_assoc _ _ (borSt τ' ρ' σ'), borSt_natural hh hf hg, LinearMap.comp_assoc]

/-- The operator whose trace is `borTr` is natural. -/
theorem kBor_natural (hf : IsWtHom ρ ρ' f) (hg : IsWtHom σ σ' g) (hh : IsWtHom τ τ' h) :
    (k3 ρ' σ' τ' ∘ₗ borBr ρ' σ' τ') ∘ₗ TensorProduct.map (TensorProduct.map f g) h =
      TensorProduct.map (TensorProduct.map f g) h ∘ₗ (k3 ρ σ τ ∘ₗ borBr ρ σ τ) := by
  rw [LinearMap.comp_assoc, borBr_natural hf hg hh, ← LinearMap.comp_assoc, k3_natural hf hg hh, LinearMap.comp_assoc]

/-- `Ř` commutes with `K ⊗ K`. -/
theorem Rc_Kp (hs : UnitGeneric s) (x : M ⊗[R] N) :
    Rc ρ σ (TensorProduct.map ρ.Kp σ.Kp x) = TensorProduct.map σ.Kp ρ.Kp (Rc ρ σ x) := by
  let k := max ρ.nk σ.nk
  have hE := (ρ.nk_nil.mono (le_max_left _ _) : ρ.Nil k).1
  have hF := (σ.nk_nil.mono (le_max_right _ _) : σ.Nil k).2
  have h := (rCheckWt_intertwines ρ σ (hs.sub hsi) hE hF fun j _ => hs.qfactOf hsi _).2.2
  rw [← Rc_eq ρ σ hE] at h
  exact LinearMap.congr_fun h x

theorem Rc_symm_Kp (hs : UnitGeneric s) (x : N ⊗[R] M) :
    (Rc ρ σ).symm (TensorProduct.map σ.Kp ρ.Kp x) = TensorProduct.map ρ.Kp σ.Kp ((Rc ρ σ).symm x) := by
  rw [LinearEquiv.symm_apply_eq, Rc_Kp hs, LinearEquiv.apply_symm_apply]

theorem borSt_k3 (hs : UnitGeneric s) : borSt ρ σ τ ∘ₗ k3 ρ σ τ = k3 σ τ ρ ∘ₗ borSt ρ σ τ := by
  have h1 : LinearMap.rTensor P (Rc ρ σ).toLinearMap ∘ₗ k3 ρ σ τ = k3 σ ρ τ ∘ₗ LinearMap.rTensor P (Rc ρ σ).toLinearMap :=
    TensorProduct.ext' fun x z => congrArg (· ⊗ₜ[R] τ.Kp z) (Rc_Kp hs x)
  have h2 : (TensorProduct.assoc R N M P).toLinearMap ∘ₗ k3 σ ρ τ =
      TensorProduct.map σ.Kp (TensorProduct.map ρ.Kp τ.Kp) ∘ₗ (TensorProduct.assoc R N M P).toLinearMap :=
    TensorProduct.ext_threefold fun x y z => rfl
  have h3 : LinearMap.lTensor N (Rc τ ρ).symm.toLinearMap ∘ₗ TensorProduct.map σ.Kp (TensorProduct.map ρ.Kp τ.Kp) =
      TensorProduct.map σ.Kp (TensorProduct.map τ.Kp ρ.Kp) ∘ₗ LinearMap.lTensor N (Rc τ ρ).symm.toLinearMap :=
    TensorProduct.ext' fun x z => congrArg (σ.Kp x ⊗ₜ[R] ·) (Rc_symm_Kp hs z)
  have h4 : (TensorProduct.assoc R N P M).symm.toLinearMap ∘ₗ TensorProduct.map σ.Kp (TensorProduct.map τ.Kp ρ.Kp) =
      k3 σ τ ρ ∘ₗ (TensorProduct.assoc R N P M).symm.toLinearMap :=
    ext_right fun x y z => rfl
  refine LinearMap.ext fun t => ?_
  have a1 := LinearMap.congr_fun h1 t
  have a2 := LinearMap.congr_fun h2 (LinearMap.rTensor P (Rc ρ σ).toLinearMap t)
  have a3 := LinearMap.congr_fun h3 (TensorProduct.assoc R N M P (LinearMap.rTensor P (Rc ρ σ).toLinearMap t))
  have a4 := LinearMap.congr_fun h4 (LinearMap.lTensor N (Rc τ ρ).symm.toLinearMap
    (TensorProduct.assoc R N M P (LinearMap.rTensor P (Rc ρ σ).toLinearMap t)))
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe] at a1 a2 a3 a4
  simp only [borSt, LinearMap.comp_apply, LinearEquiv.coe_coe]
  rw [a1, a2, a3, a4]

variable [Module.Free R M] [Module.Finite R M] [Module.Free R N] [Module.Finite R N] [Module.Free R P] [Module.Finite R P]
  [Module.Free R M'] [Module.Finite R M']

/-- The trace of a braid step pushed through the first strand. -/
theorem trace_kBor_first {i : M' →ₗ[R] M} {p : M →ₗ[R] M'} (hi : IsWtHom ρ' ρ i) (hpi : p ∘ₗ i = LinearMap.id) :
    LinearMap.trace R _ ((k3 ρ σ τ ∘ₗ borBr ρ σ τ) ∘ₗ TensorProduct.map (TensorProduct.map (i ∘ₗ p) LinearMap.id) LinearMap.id) =
      borTr ρ' σ τ := by
  have e : TensorProduct.map (TensorProduct.map (i ∘ₗ p) (LinearMap.id : N →ₗ[R] N)) (LinearMap.id : P →ₗ[R] P) =
      TensorProduct.map (TensorProduct.map i LinearMap.id) LinearMap.id ∘ₗ
        TensorProduct.map (TensorProduct.map p LinearMap.id) LinearMap.id :=
    TensorProduct.ext_threefold fun x y z => rfl
  have e' : TensorProduct.map (TensorProduct.map p (LinearMap.id : N →ₗ[R] N)) (LinearMap.id : P →ₗ[R] P) ∘ₗ
      TensorProduct.map (TensorProduct.map i LinearMap.id) LinearMap.id = LinearMap.id :=
    TensorProduct.ext_threefold fun x y z => congrArg (fun w => (w ⊗ₜ[R] y) ⊗ₜ[R] z) (LinearMap.congr_fun hpi x)
  rw [e, ← LinearMap.comp_assoc, kBor_natural hi (IsWtHom.id σ) (IsWtHom.id τ), LinearMap.trace_comp_comm', ← LinearMap.comp_assoc, e',
    LinearMap.id_comp, borTr]

/-- **Isomorphic modules on the first strand have the same quantum trace.** -/
theorem borTr_iso {e : M' ≃ₗ[R] M} (he : IsWtHom ρ' ρ e.toLinearMap) : borTr ρ' σ τ = borTr ρ σ τ := by
  rw [← trace_kBor_first (p := e.symm.toLinearMap) he (LinearMap.ext fun x => e.symm_apply_apply x), borTr]
  have : e.toLinearMap ∘ₗ e.symm.toLinearMap = LinearMap.id := LinearMap.ext fun x => e.apply_symm_apply x
  rw [this, TensorProduct.map_id, TensorProduct.map_id, LinearMap.comp_id]

/-- **Additivity on the first strand.** -/
theorem borTr_split {M'' : Type u} [AddCommGroup M''] [Module R M''] [Module.Free R M''] [Module.Finite R M'']
    {ρ'' : WtRep hsi (Module.End R M'')} {i : M' →ₗ[R] M} {p : M →ₗ[R] M'} {j : M'' →ₗ[R] M} {r : M →ₗ[R] M''}
    (hi : IsWtHom ρ' ρ i) (hj : IsWtHom ρ'' ρ j) (hpi : p ∘ₗ i = LinearMap.id) (hrj : r ∘ₗ j = LinearMap.id)
    (h1 : i ∘ₗ p + j ∘ₗ r = LinearMap.id) : borTr ρ σ τ = borTr ρ' σ τ + borTr ρ'' σ τ := by
  rw [← trace_kBor_first hi hpi, ← trace_kBor_first hj hrj, ← map_add, ← LinearMap.comp_add, ← TensorProduct.map_add_left,
    ← TensorProduct.map_add_left, h1, TensorProduct.map_id, TensorProduct.map_id, LinearMap.comp_id, borTr]

omit [Module.Free R M'] [Module.Finite R M'] in
/-- **Cyclic symmetry**: the three strands can be moved cyclically. -/
theorem borTr_cyc (hs : UnitGeneric s) : borTr ρ σ τ = borTr σ τ ρ := by
  rw [borTr, borTr, borBr, borBr, ← LinearMap.comp_assoc, ← LinearMap.comp_assoc, LinearMap.trace_comp_comm',
    ← LinearMap.comp_assoc, ← LinearMap.comp_assoc, borSt_k3 hs, LinearMap.comp_assoc, LinearMap.comp_assoc]

end Step

end QOU.Mass.QuantumSl2.Alg
