import BraidKnotOctonion.SL2HaarIntegral
import BraidKnotOctonion.SL2BraneTower
import BraidKnotOctonion.SL2RightTranslation
import MathlibExt.VacuumFunctional
import MathlibExt.TangentDerivations

/-!
# The vacuum functional on the brane tower of `SL₂`

`A₀ = O R` and `Aₙ₊₁ = T(Aₙ)` over a commutative ring `R`; `φₙ(α) = ε(α(1))` for every endomorphism `α` of the module `Aₙ`.

* `pts`: the points of `SL₂(R)` as points of the Hopf algebra; conjugation and translation of functions.
* `level_zero_items`: the values at level `0`, and the function `χ = a + d`.
* `haar_items`: the functionals `hₙ(α) = h(rₙ(α(1)))` of the Haar integral `h`.
* `bi_invariant_items`: an operator that commutes with both comultiplications multiplies `1` by `φ(α)` and each coordinate function by
  `ψ(α) = ε(α(a))`. On these operators `φ` and `ψ` are two different normalised functionals when there is a Haar integral.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace QOU.BraidKnot.SL2Vacuum

open SL2Coordinate hiding tower
open SL2BraneTower TangentAlgebra MathlibExt.VacuumFunctional MathlibExt.AffineGroupPoints MathlibExt.CosemisimpleIntegral
  MathlibExt.TangentDerivations

universe u

section General

variable {R A : Type*} [CommRing R] [CommRing A] [HopfAlgebra R A] {h : A →ₗ[R] R}

theorem proj_left (i : ∀ a, lo h a = h a • 1) (f : A) :
    comul (R := R) (h.smulRight (1 : A) f) = (h.smulRight (1 : A)).lTensor A (comul (R := R) f) := by
  have e : ∀ z : A ⊗[R] A, (h.smulRight (1 : A)).lTensor A z = (TensorProduct.rid R A (h.lTensor A z)) ⊗ₜ 1 := fun z => by
    induction z using TensorProduct.induction_on with
    | zero => simp
    | tmul a b => simp [TensorProduct.smul_tmul]
    | add a b ha hb => rw [map_add, ha, hb, map_add, map_add, TensorProduct.add_tmul]
  rw [e, LinearMap.smulRight_apply, map_smul, Bialgebra.comul_one, Algebra.TensorProduct.one_def, TensorProduct.smul_tmul']
  exact congrArg (· ⊗ₜ[R] (1 : A)) (i f).symm

theorem proj_right (i : ∀ a, ro h a = h a • 1) (f : A) :
    comul (R := R) (h.smulRight (1 : A) f) = (h.smulRight (1 : A)).rTensor A (comul (R := R) f) := by
  have e : ∀ z : A ⊗[R] A, (h.smulRight (1 : A)).rTensor A z = 1 ⊗ₜ (TensorProduct.lid R A (h.rTensor A z)) := fun z => by
    induction z using TensorProduct.induction_on with
    | zero => simp
    | tmul a b => simp [TensorProduct.smul_tmul]
    | add a b ha hb => rw [map_add, ha, hb, map_add, map_add, TensorProduct.tmul_add]
  rw [e, LinearMap.smulRight_apply, map_smul, Bialgebra.comul_one, Algebra.TensorProduct.one_def, ← TensorProduct.tmul_smul]
  exact congrArg ((1 : A) ⊗ₜ[R] ·) (i f).symm

theorem proj_counit (h : A →ₗ[R] R) (f : A) : counit (R := R) (h.smulRight (1 : A) f) = h f := by
  rw [LinearMap.smulRight_apply, map_smul, Bialgebra.counit_one, smul_eq_mul, mul_one]

end General

variable {R : Type u} [CommRing R]

/-- A point of `SL₂(R)` as a point of the Hopf algebra `O R`. -/
noncomputable def pts : SL2 R →* Pts R (O R) R := MonoidHom.mk' (fun g => (ev g : O R →ₐ[R] R)) fun g h => by
  change (ev (g * h) : O R →ₐ[R] R) = mulHom (ev g) (ev h)
  refine SL2Coordinate.hom_ext fun i => ?_
  rw [mulHom_apply, comul_x, ev_x_arr]
  fin_cases i <;> simp [comulV, arr, ev_x_arr]

theorem ev_map (h : SL2 R) (P : Pts R (O R) (O R)) (f : O R) : ev h (P.toAlgHom f) = (Pts.map (ev h) P : Pts R (O R) R).toAlgHom f := rfl

theorem map_id (h : SL2 R) : (Pts.map (ev h) idP : Pts R (O R) R) = pts h := AlgHom.ext fun _ => rfl

theorem ev_cj (g h : SL2 R) (f : O R) : ev h (cj (pts g) f) = ev (g⁻¹ * h * g) f := by
  have e : (Pts.map (ev h) (eta (O R) (pts g)⁻¹ * idP * eta (O R) (pts g)) : Pts R (O R) R) = pts (g⁻¹ * h * g) := by
    rw [map_mul, map_mul, map_eta, map_eta, map_id, eta_self, eta_self, ← map_inv, ← map_mul, ← map_mul]
  exact (ev_map h _ f).trans (DFunLike.congr_fun (F := O R →ₐ[R] R) e f)

theorem ev_rt (g h : SL2 R) (f : O R) : ev h (rt (pts g) f) = ev (h * g) f := by
  have e : (Pts.map (ev h) (idP * eta (O R) (pts g)) : Pts R (O R) R) = pts (h * g) := by
    rw [map_mul, map_eta, map_id, eta_self, ← map_mul]
  exact (ev_map h _ f).trans (DFunLike.congr_fun (F := O R →ₐ[R] R) e f)

theorem ev_lt (g h : SL2 R) (f : O R) : ev h (lt (pts g) f) = ev (g * h) f := by
  have e : (Pts.map (ev h) (eta (O R) (pts g) * idP) : Pts R (O R) R) = pts (g * h) := by
    rw [map_mul, map_eta, map_id, eta_self, ← map_mul]
  exact (ev_map h _ f).trans (DFunLike.congr_fun (F := O R →ₐ[R] R) e f)

variable (R) in
/-- The character `a + d` of the two-dimensional representation. -/
noncomputable def chi : O R := x 0 + x 3

theorem lo_x (f : O R →ₗ[R] R) : lo f (x 0 : O R) = f (x 0) • x 0 + f (x 2) • x 1 ∧ lo f (x 1 : O R) = f (x 1) • x 0 + f (x 3) • x 1 ∧
    lo f (x 2 : O R) = f (x 0) • x 2 + f (x 2) • x 3 ∧ lo f (x 3 : O R) = f (x 1) • x 2 + f (x 3) • x 3 := by
  obtain ⟨c0, c1, c2, c3⟩ := SL2Haar.comul_gen (R := R)
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [lo, LinearMap.comp_apply, LinearMap.comp_apply]
  · rw [c0]; simp
  · rw [c1]; simp
  · rw [c2]; simp
  · rw [c3]; simp

theorem ro_x (f : O R →ₗ[R] R) : ro f (x 0 : O R) = f (x 0) • x 0 + f (x 1) • x 2 ∧ ro f (x 1 : O R) = f (x 0) • x 1 + f (x 1) • x 3 ∧
    ro f (x 2 : O R) = f (x 2) • x 0 + f (x 3) • x 2 ∧ ro f (x 3 : O R) = f (x 2) • x 1 + f (x 3) • x 3 := by
  obtain ⟨c0, c1, c2, c3⟩ := SL2Haar.comul_gen (R := R)
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [ro, LinearMap.comp_apply, LinearMap.comp_apply]
  · rw [c0]; simp
  · rw [c1]; simp
  · rw [c2]; simp
  · rw [c3]; simp

/-- The functional `f ↦ (L_v f)(1)`. -/
noncomputable def ep (v : Fin 3 → R) : O R →ₗ[R] R := counit ∘ₗ (L v).toLinearMap

theorem ep_lin (v : Fin 3 → R) (a b : R) (f g : O R) : ep v (a • f + b • g) = a * ep v f + b * ep v g := by
  rw [map_add, map_smul, map_smul]; rfl

theorem ep_x (v : Fin 3 → R) : ep v (x 0 : O R) = v 0 ∧ ep v (x 1 : O R) = v 1 ∧ ep v (x 2 : O R) = v 2 ∧ ep v (x 3 : O R) = -v 0 := by
  refine ⟨(counit_L v).1, (counit_L v).2.1, (counit_L v).2.2, ?_⟩
  change counit (R := R) (L v (x 3)) = _
  rw [L_x]
  obtain ⟨c0, c1, c2, c3⟩ := SL2Haar.counit_gen (R := R)
  simp [act, c2, c3]

theorem cj_chi (p : Pts R (O R) R) : cj p (chi R) = chi R := by
  refine cj_fixed ?_
  rw [rt_eq, lt_eq, chi, map_add, map_add, (lo_x _).1, (lo_x _).2.2.2, (ro_x _).1, (ro_x _).2.2.2]
  abel

/-- The values of the vacuum functional at level `0`. -/
theorem level_zero_items (R : Type u) [CommRing R] :
    (∀ α, phi R (O R) α = ev (1 : SL2 R) (α 1)) ∧ (∀ f : O R, phi R (O R) (LinearMap.mulLeft R f) = ev (1 : SL2 R) f) ∧
    (∀ (g h : SL2 R) (f : O R), ev h (cj (pts g) f) = ev (g⁻¹ * h * g) f ∧ ev h (rt (pts g) f) = ev (h * g) f ∧
      ev h (lt (pts g) f) = ev (g * h) f) ∧
    phi R (O R) (LinearMap.mulLeft R (chi R)) = 2 ∧
    ∀ p : Pts R (O R) R, adE (cjE p) (LinearMap.mulLeft R (chi R)) = LinearMap.mulLeft R (chi R) := by
  have e1 : ∀ f : O R, ev (1 : SL2 R) f = counit (R := R) f := fun f =>
    DFunLike.congr_fun (F := O R →ₐ[R] R) (map_one (pts (R := R))) f
  have e2 : ∀ f : O R, phi R (O R) (LinearMap.mulLeft R f) = ev (1 : SL2 R) f := fun f => by
    rw [phi_apply, LinearMap.mulLeft_apply, mul_one, e1]
  refine ⟨fun α => by rw [phi_apply, e1], e2, fun g h f => ⟨ev_cj g h f, ev_rt g h f, ev_lt g h f⟩, ?_, fun p => ?_⟩
  · rw [e2, chi, map_add, ev_x_arr, ev_x_arr]; simp [arr]; norm_num
  · rw [adE_mulLeft]; exact congrArg _ (cj_chi p)

/-- **The functionals of the Haar integral.** -/
theorem haar_items (R : Type u) [CommRing R] :
    ((∃ h : O R →ₗ[R] R, IsIntegral₂ h ∧ h 1 = 1) ↔ ∀ n : ℕ, IsUnit ((n + 1 : ℕ) : R)) ∧
    (∀ h h' : O R →ₗ[R] R, IsIntegral₂ h → IsIntegral₂ h' → h 1 = 1 → h' 1 = 1 → h = h') ∧
    ∀ h : O R →ₗ[R] R, IsIntegral₂ h → h 1 = 1 → ∃ H : ∀ n, Module.End R (tower (hopfO R) n).carrier →ₗ[R] R,
      (∀ α : Module.End R (O R), H 0 α = h (α 1)) ∧ (∀ n, H n LinearMap.id = 1) ∧
      (∀ n α, H n (desc (hopfO R) n α) = H (n + 1) α) ∧
      (∀ n (p : Pts R (O R) R) α, H n (adE (cjE (comap (toZero (hopfO R) n) p)) α) = H n α) ∧
      H 0 (LinearMap.mulLeft R (chi R)) = 0 := by
  obtain ⟨a, b, c⟩ := SL2Haar.haar_every_item R
  refine ⟨a, b, fun h i h1 => ?_⟩
  obtain ⟨H, k0, k1, k2, k3⟩ := second_functional (hopfO R) i h1
  refine ⟨H, k0, k1, k2, k3, (k0 _).trans ?_⟩
  change h (chi R * 1) = 0
  rw [mul_one, chi, map_add, c h i, c h i, add_zero]

/-- **The operators that commute with both comultiplications.** -/
theorem bi_invariant_items (R : Type u) [CommRing R] :
    (∀ α : Module.End R (O R), LeftInvariant (R := R) α → (comul ∘ₗ α = α.rTensor (O R) ∘ₗ comul (R := R)) →
      α 1 = phi R (O R) α • 1 ∧ ∀ i, α (x i) = counit (R := R) (α (x 0)) • x i) ∧
    (LeftInvariant (R := R) (LinearMap.id : Module.End R (O R)) ∧
      phi R (O R) LinearMap.id = 1 ∧ counit (R := R) ((LinearMap.id : Module.End R (O R)) (x 0)) = 1) ∧
    ∀ h : O R →ₗ[R] R, IsIntegral₂ h → h 1 = 1 → ∃ α : Module.End R (O R), (∀ f, α f = h f • 1) ∧ LeftInvariant (R := R) α ∧
      (comul ∘ₗ α = α.rTensor (O R) ∘ₗ comul (R := R)) ∧ phi R (O R) α = 1 ∧ counit (R := R) (α (x 0)) = 0 := by
  refine ⟨fun α l r => ?_, ⟨?_, by rw [phi_apply, LinearMap.id_apply, Bialgebra.counit_one], (SL2Haar.counit_gen (R := R)).1⟩,
    fun h i h1 => ?_⟩
  · have hl : ∀ f, α f = lo (counit ∘ₗ α) f := fun f => by
      have e := congrArg (fun z => TensorProduct.rid R (O R) (counit.lTensor (O R) z)) (LinearMap.congr_fun l f)
      change TensorProduct.rid R (O R) (counit.lTensor (O R) (comul (α f))) =
        TensorProduct.rid R (O R) (counit.lTensor (O R) (α.lTensor (O R) (comul f))) at e
      rw [lTensor_counit_comul, TensorProduct.rid_tmul, one_smul] at e
      rw [e, lo, LinearMap.lTensor_comp]; rfl
    have hr : ∀ f, α f = ro (counit ∘ₗ α) f := fun f => by
      have e := congrArg (fun z => TensorProduct.lid R (O R) (counit.rTensor (O R) z)) (LinearMap.congr_fun r f)
      change TensorProduct.lid R (O R) (counit.rTensor (O R) (comul (α f))) =
        TensorProduct.lid R (O R) (counit.rTensor (O R) (α.rTensor (O R) (comul f))) at e
      rw [rTensor_counit_comul, TensorProduct.lid_tmul, one_smul] at e
      rw [e, ro, LinearMap.rTensor_comp]; rfl
    refine ⟨?_, ?_⟩
    · rw [hl, lo, LinearMap.comp_apply, LinearMap.comp_apply, Bialgebra.comul_one, Algebra.TensorProduct.one_def, LinearMap.lTensor_tmul]
      exact TensorProduct.rid_tmul _ _
    · obtain ⟨a0, a1, a2, a3⟩ := lo_x (counit ∘ₗ α)
      obtain ⟨b0, b1, b2, b3⟩ := ro_x (counit ∘ₗ α)
      rw [← hl] at a0 a1 a2 a3
      rw [← hr] at b0 b1 b2 b3
      obtain ⟨m0, m1, m2, m3⟩ := ep_x (R := R) ![0, 1, 0]
      obtain ⟨n0, n1, n2, n3⟩ := ep_x (R := R) ![0, 0, 1]
      have k0 := congrArg (ep ![0, 1, 0]) (a0.symm.trans b0)
      have k1 := congrArg (ep ![0, 1, 0]) (a1.symm.trans b1)
      have k2 := congrArg (ep ![0, 0, 1]) (a0.symm.trans b0)
      rw [ep_lin, ep_lin] at k0 k1 k2
      rw [m0, m1, m2] at k0
      rw [m0, m1, m3] at k1
      rw [n0, n1, n2] at k2
      simp only [Matrix.cons_val, mul_one, mul_zero, neg_zero, add_zero, zero_add] at k0 k1 k2
      have c0 : counit (R := R) (α (x 0)) = (counit ∘ₗ α) (x 0) := rfl
      intro j
      rw [c0]
      fin_cases j
      · exact b0.trans (by rw [← k2, zero_smul, add_zero]; rfl)
      · exact b1.trans (by rw [← k2, zero_smul, add_zero]; rfl)
      · exact a2.trans (by rw [k0, zero_smul, add_zero]; rfl)
      · exact a3.trans (by rw [← k2, zero_smul, zero_add, k1]; rfl)
  · change comul ∘ₗ LinearMap.id = LinearMap.lTensor (O R) LinearMap.id ∘ₗ comul
    rw [LinearMap.lTensor_id]; rfl
  · refine ⟨h.smulRight 1, fun f => rfl, LinearMap.ext fun f => ?_, LinearMap.ext fun f => ?_, ?_, ?_⟩
    · exact proj_left i.1 f
    · exact proj_right i.2 f
    · exact (proj_counit h 1).trans h1
    · exact (proj_counit h (x 0)).trans ((SL2Haar.haar_every_item R).2.2 h i 0)

end QOU.BraidKnot.SL2Vacuum
