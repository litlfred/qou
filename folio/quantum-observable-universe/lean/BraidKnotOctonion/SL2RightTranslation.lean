import BraidKnotOctonion.SL2JetEveryItem
import MathlibExt.SL2SymPowerGroup
import Mathlib.RingTheory.TensorProduct.MvPolynomial

/-!
# Right translation on the forms of `SL₂`

`A = O R`, `T(A) = A[om 0, om 1, om 2]`. Right translation by `g` acts on `A` (`rtr`) and on `T(A)` (`rtrT`), as the map induced on
the differentials.

* `rtrT_om`: it acts on the forms by `Ad(g⁻¹)`.
* `spin`: the substitution `X₀, X₁, X₂ ↦ om 2, −2 om 0, −om 1`. It carries the representation `V(2)` on linear forms (`sub`) to right
  translation (`rtrT_spin`), so the span of the forms is a copy of `V(2)`.
* `split`: if `2` is invertible then `T(A) = A ⊗ R[X₀, X₁, X₂]`, and right translation is the product of `rtr` and `sub`.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace QOU.BraidKnot.SL2Coordinate

open MathlibExt.TangentDerivations TangentAlgebra MathlibExt.SL2SymPowerSpinOne

variable {R : Type*} [CommRing R]

local notation "T" => TangentAlgebra R (O R)

/-- `a ⊗ b ↦ b(g) a`. -/
noncomputable def evR (g : SL2 R) : O R ⊗[R] O R →ₐ[R] O R :=
  Algebra.TensorProduct.lift (AlgHom.id R (O R)) ((Algebra.ofId R (O R)).comp (ev g)) fun _ _ => .all _ _

theorem evR_tmul (g : SL2 R) (a b : O R) : evR g (a ⊗ₜ b) = ev g b • a := by
  rw [evR, Algebra.TensorProduct.lift_tmul, mul_comm, Algebra.smul_def]; rfl

/-- `a ⊗ b ↦ b(g, 0) a`. -/
noncomputable def evT (g : SL2 R) : T ⊗[R] T →ₐ[R] T :=
  Algebra.TensorProduct.lift (AlgHom.id R T) ((Algebra.ofId R T).comp (pt g 0)) fun _ _ => .all _ _

theorem evT_tmul (g : SL2 R) (a b : T) : evT g (a ⊗ₜ b) = pt g 0 b • a := by
  rw [evT, Algebra.TensorProduct.lift_tmul, mul_comm, Algebra.smul_def]; rfl

/-- Right translation on `A`: `f ↦ f(x g)`. -/
noncomputable def rtr (g : SL2 R) : O R →ₐ[R] O R := (evR g).comp (Bialgebra.comulAlgHom R (O R))

theorem ev_x_arr (g : SL2 R) (i : Fin 4) : ev g (x i) = arr g i := lift_x _ _ _

theorem ev_rtr (g h : SL2 R) (f : O R) : ev h (rtr g f) = ev (h * g) f := by
  have e : (ev h).comp (rtr g) = ev (h * g) := SL2Coordinate.hom_ext fun i => by
    change ev h (evR g (comul (R := R) (x i))) = _
    rw [comul_x, ev_x_arr]
    fin_cases i <;> simp [comulV, evR_tmul, ev_x_arr, arr] <;> ring
  exact DFunLike.congr_fun e f

/-- Right translation on `T(A)`. -/
noncomputable def rtrT (g : SL2 R) : T →ₐ[R] T := (evT g).comp (Bialgebra.comulAlgHom R T)

theorem evT_lf (g : SL2 R) (z : T) : evT g (lf z) = z := by
  change evT g (z ⊗ₜ 1) = z
  rw [evT_tmul, map_one, one_smul]

theorem evT_rf (g : SL2 R) (z : T) : evT g (rf z) = algebraMap R T (pt g 0 z) := by
  change evT g (1 ⊗ₜ z) = _
  rw [evT_tmul, Algebra.algebraMap_eq_smul_one]

theorem rtrT_om (g : SL2 R) (i : Fin 3) : rtrT g (om i : T) = AdC (fun j => algebraMap R T (arr g⁻¹ j)) om i := by
  change evT g (comul (R := R) (om i)) = _
  rw [comul_om, map_add, AdC_map, evT_rf, pt_om]
  simp only [evT_lf, Pi.zero_apply, map_zero, add_zero]
  refine congrArg (fun p => AdC p om i) (funext fun j => ?_)
  fin_cases j <;> simp [invC, evT_rf, pt_y, arr]

/-- **Right translation on `T(A)` is the map induced by right translation on `A`.** -/
theorem rtrT_incl_diff (g : SL2 R) (a : O R) : rtrT g (incl R a) = incl R (rtr g a) ∧ rtrT g (diff R a) = diff R (rtr g a) := by
  have h0 : ∀ a, pt g 0 (incl R a) = ev g a := fun a => by
    refine DFunLike.congr_fun (SL2Coordinate.hom_ext (f := (pt g 0).comp (incl R)) (g := ev g) fun i => ?_) a
    exact (pt_y g 0 i).trans (ev_x_arr g i).symm
  have h1 : ∀ a, pt g 0 (diff R a) = 0 := fun a => by
    rw [diff_eq, map_sum]; exact Finset.sum_eq_zero fun i _ => by rw [map_mul, pt_om]; simp
  have k : ∀ w : O R ⊗[R] O R, evT g (incl₂ R (O R) w) = incl R (evR g w) ∧ evT g (diff₂ R (O R) w) = diff R (evR g w) := fun w => by
    induction w with
    | zero => simp only [map_zero, and_self]
    | add a b ha hb => simp only [map_add, ha.1, ha.2, hb.1, hb.2, and_self]
    | tmul a b =>
      have e1 : incl₂ R (O R) (a ⊗ₜ[R] b) = incl R a ⊗ₜ[R] incl R b := rfl
      have e2 : diff₂ R (O R) (a ⊗ₜ[R] b) = diff R a ⊗ₜ[R] incl R b + incl R a ⊗ₜ[R] diff R b := rfl
      rw [e1, e2, map_add, evT_tmul, evT_tmul, evT_tmul, evR_tmul, h0, h1, zero_smul, add_zero, map_smul, map_smul]
      exact ⟨rfl, rfl⟩
  constructor
  · change evT g (comul (R := R) (incl R a)) = _
    rw [comul_incl]; exact (k _).1
  · change evT g (comul (R := R) (diff R a)) = _
    rw [comul_diff]; exact (k _).2

/-- `X₀, X₁, X₂ ↦ om 2, −2 om 0, −om 1`. -/
noncomputable def spin : MvPolynomial (Fin 3) R →ₐ[R] T := MvPolynomial.aeval ![om 2, -(2 * om 0), -om 1]

/-- **The forms span a copy of `V(2)`.** -/
theorem rtrT_spin (g : SL2 R) (p : MvPolynomial (Fin 3) R) : rtrT g (spin p) = spin (sub g p) := by
  have e : (rtrT g).comp (spin (R := R)) = spin.comp (sub g) := MvPolynomial.algHom_ext fun i => by
    rw [AlgHom.comp_apply, AlgHom.comp_apply]
    have hC : ∀ r : R, spin (MvPolynomial.C r) = algebraMap R T r := fun r => spin.commutes r
    have h0 : spin (R := R) (MvPolynomial.X 0) = om 2 := by simp [spin]
    have h1 : spin (R := R) (MvPolynomial.X 1) = -(2 * om 0) := by simp [spin]
    have h2 : spin (R := R) (MvPolynomial.X 2) = -om 1 := by simp [spin]
    have h3 : algebraMap R T 2 = 2 := map_ofNat _ 2
    fin_cases i
    · change rtrT g (spin (MvPolynomial.X 0)) = spin (sub g (MvPolynomial.X 0))
      rw [(sub_X g).1, h0, rtrT_om]
      simp [AdC, arr, hC, h0, h1, h2]; ring
    · change rtrT g (spin (MvPolynomial.X 1)) = spin (sub g (MvPolynomial.X 1))
      rw [(sub_X g).2.1, h1, map_neg, map_mul, rtrT_om, map_ofNat]
      simp [AdC, arr, hC, h0, h1, h2, h3]; ring
    · change rtrT g (spin (MvPolynomial.X 2)) = spin (sub g (MvPolynomial.X 2))
      rw [(sub_X g).2.2, h2, map_neg, rtrT_om]
      simp [AdC, arr, hC, h0, h1, h2]; ring
  exact DFunLike.congr_fun e p

/-- **`T(A) = A ⊗ R[X₀, X₁, X₂]`, with right translation.** -/
theorem split (hu : IsUnit (2 : R)) : ∃ E : O R ⊗[R] MvPolynomial (Fin 3) R ≃ₐ[R] T,
    (∀ a p, E (a ⊗ₜ p) = incl R a * spin p) ∧ ∀ g a p, rtrT g (E (a ⊗ₜ p)) = E (rtr g a ⊗ₜ sub g p) := by
  obtain ⟨u, hu⟩ := hu
  let F : O R ⊗[R] MvPolynomial (Fin 3) R →ₐ[R] T := Algebra.TensorProduct.lift (incl R) spin fun _ _ => .all _ _
  let v : Fin 3 → O R ⊗[R] MvPolynomial (Fin 3) R :=
    ![1 ⊗ₜ (-(MvPolynomial.C (↑u⁻¹ : R) * MvPolynomial.X 1)), 1 ⊗ₜ (-MvPolynomial.X 2), 1 ⊗ₜ MvPolynomial.X 0]
  let G : MvPolynomial (Fin 3) (O R) →ₐ[R] O R ⊗[R] MvPolynomial (Fin 3) R := MvPolynomial.aevalTower Algebra.TensorProduct.includeLeft v
  have hF : ∀ a p, F (a ⊗ₜ p) = incl R a * spin p := fun a p => Algebra.TensorProduct.lift_tmul _ _ _ _ _
  have hC : ∀ a, G (MvPolynomial.C a) = a ⊗ₜ 1 := fun a => MvPolynomial.aevalTower_C _ _ _
  have hX : ∀ i, G (MvPolynomial.X i) = v i := fun i => MvPolynomial.aevalTower_X _ _ _
  have h0 : spin (R := R) (MvPolynomial.X 0) = om 2 := by simp [spin]
  have h1 : spin (R := R) (MvPolynomial.X 1) = -(2 * om 0) := by simp [spin]
  have h2 : spin (R := R) (MvPolynomial.X 2) = -om 1 := by simp [spin]
  have u1 : (MvPolynomial.C (↑u⁻¹ : R) : MvPolynomial (Fin 3) R) * 2 = 1 := by
    rw [← map_ofNat (MvPolynomial.C (R := R) (σ := Fin 3)) 2, ← map_mul, ← hu, Units.inv_mul, map_one]
  have u2 : algebraMap R T (↑u⁻¹ : R) * 2 = 1 := by
    rw [← map_ofNat (algebraMap R T) 2, ← map_mul, ← hu, Units.inv_mul, map_one]
  have hs : ∀ r : R, spin (MvPolynomial.C r) = algebraMap R T r := fun r => spin.commutes r
  let E : O R ⊗[R] MvPolynomial (Fin 3) R ≃ₐ[R] T := AlgEquiv.ofAlgHom F (G.comp polyEquiv.toAlgHom)
    (T_ext (fun i => by
      change F (G (polyEquiv (incl R (x i)))) = incl R (x i)
      rw [polyEquiv_incl, hC, hF, map_one, mul_one]) fun i => by
      change F (G (polyEquiv (om i))) = om i
      rw [polyEquiv_om, hX]
      fin_cases i
      · change F (1 ⊗ₜ _) = om 0
        rw [hF, map_one, one_mul, map_neg, map_mul, hs, h1]; linear_combination (om 0 : T) * u2
      · change F (1 ⊗ₜ _) = om 1
        rw [hF, map_one, one_mul, map_neg, h2, neg_neg]
      · change F (1 ⊗ₜ _) = om 2
        rw [hF, map_one, one_mul, h0])
    (Algebra.TensorProduct.ext (SL2Coordinate.hom_ext fun i => by
      change G (polyEquiv (F (x i ⊗ₜ 1))) = x i ⊗ₜ 1
      rw [hF, map_one, mul_one, polyEquiv_incl, hC]) (MvPolynomial.algHom_ext fun i => by
      change G (polyEquiv (F (1 ⊗ₜ MvPolynomial.X i))) = 1 ⊗ₜ MvPolynomial.X i
      rw [hF, map_one, one_mul]
      fin_cases i
      · change G (polyEquiv (spin (MvPolynomial.X 0))) = 1 ⊗ₜ MvPolynomial.X 0
        rw [h0, polyEquiv_om, hX]; rfl
      · change G (polyEquiv (spin (MvPolynomial.X 1))) = 1 ⊗ₜ MvPolynomial.X 1
        rw [h1, map_neg, map_mul, map_ofNat, polyEquiv_om, map_neg, map_mul, map_ofNat, hX]
        change -((2 : O R ⊗[R] MvPolynomial (Fin 3) R) * 1 ⊗ₜ (-(MvPolynomial.C (↑u⁻¹ : R) * MvPolynomial.X 1))) = _
        have e2 : (2 : O R ⊗[R] MvPolynomial (Fin 3) R) = 1 ⊗ₜ 2 :=
          (map_ofNat (Algebra.TensorProduct.includeRight : MvPolynomial (Fin 3) R →ₐ[R] O R ⊗[R] MvPolynomial (Fin 3) R) 2).symm
        rw [e2, Algebra.TensorProduct.tmul_mul_tmul, one_mul, ← TensorProduct.tmul_neg]
        congr 1
        linear_combination (MvPolynomial.X 1 : MvPolynomial (Fin 3) R) * u1
      · change G (polyEquiv (spin (MvPolynomial.X 2))) = 1 ⊗ₜ MvPolynomial.X 2
        rw [h2, map_neg, polyEquiv_om, map_neg, hX]
        change -(1 ⊗ₜ (-MvPolynomial.X 2)) = _
        rw [← TensorProduct.tmul_neg, neg_neg]))
  refine ⟨E, hF, fun g a p => ?_⟩
  change rtrT g (F (a ⊗ₜ p)) = F (rtr g a ⊗ₜ sub g p)
  rw [hF, hF, map_mul, (rtrT_incl_diff g a).1, rtrT_spin]

end QOU.BraidKnot.SL2Coordinate
