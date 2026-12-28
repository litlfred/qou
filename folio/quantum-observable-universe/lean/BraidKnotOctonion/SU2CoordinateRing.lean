import BraidKnotOctonion.SU2FrobeniusPairing
import MathlibExt.DiagonalComultiplication

/-!
# The coordinate ring of `SU(2)` as a ring of its own

`CoordRing q` is the algebra `coord q` of functions on `G`, `fn` its inclusion in the functions, `Mean.int` an invariant
mean as a functional,
and `two` sends an element of `A ⊗ A` to the function of two variables that it defines. `Mean.int` of a function on the diagonal is the dual
comultiplication (`Δ_two`).
-/

set_option autoImplicit false

open scoped TensorProduct

namespace QOU.BraidKnot.SU2PeterWeyl

open MathlibExt.DiagonalComultiplication

variable {G : Type*} [Group G] (q : G →* SL2 ℂ)

/-- **The coordinate ring.** -/
def CoordRing : Type _ := coord q

noncomputable instance : CommRing (CoordRing q) := inferInstanceAs (CommRing (coord q))
noncomputable instance : Algebra ℂ (CoordRing q) := inferInstanceAs (Algebra ℂ (coord q))

variable {q}

/-- An element of the coordinate ring as a function. -/
def fn : CoordRing q →ₐ[ℂ] (G → ℂ) := (coord q).val

theorem fn_injective : Function.Injective (fn (q := q)) := Subtype.val_injective

theorem fn_range : (fn (q := q)).range = coord q := (coord q).range_val

/-- An invariant mean as a functional on the coordinate ring. -/
def Mean.int {H : (G → ℂ) → ℂ} (h : Mean q H) : CoordRing q →ₗ[ℂ] ℂ where
  toFun f := H (fn f)
  map_add' f g := (congrArg H (map_add fn f g)).trans (h.add _ f.2 _ g.2)
  map_smul' c f := (congrArg H (map_smul fn c f)).trans (h.smul c _ f.2)

theorem Mean.int_apply {H : (G → ℂ) → ℂ} (h : Mean q H) (f : CoordRing q) : h.int f = H (fn f) := rfl

/-- An element of `A ⊗ A` as a function of two variables. -/
noncomputable def two : CoordRing q ⊗[ℂ] CoordRing q →ₗ[ℂ] (G → G → ℂ) := TensorProduct.lift
  (LinearMap.mk₂ ℂ (fun g k x y => fn g x * fn k y)
    (fun a b c => funext fun x => funext fun y => add_mul (fn a x) (fn b x) (fn c y))
    (fun a b c => funext fun x => funext fun y => mul_assoc a (fn b x) (fn c y))
    (fun a b c => funext fun x => funext fun y => mul_add (fn a x) (fn b y) (fn c y))
    (fun a b c => funext fun x => funext fun y => mul_left_comm (fn b x) a (fn c y)))

theorem two_tmul (g k : CoordRing q) (x y : G) : two (g ⊗ₜ[ℂ] k) x y = fn g x * fn k y := rfl

theorem two_diag (t : CoordRing q ⊗[ℂ] CoordRing q) (x : G) : two t x x = fn (LinearMap.mul' ℂ (CoordRing q) t) x := by
  induction t with
  | zero => rw [map_zero, map_zero, map_zero]; rfl
  | add a b ha hb => rw [map_add, map_add, map_add, Pi.add_apply, Pi.add_apply, ha, hb]; rfl
  | tmul g k => rw [two_tmul, LinearMap.mul'_apply, map_mul]; rfl

/-- The dual comultiplication is the mean over the diagonal. -/
theorem Δ_two {H : (G → ℂ) → ℂ} (h : Mean q H) (f : CoordRing q) (t : CoordRing q ⊗[ℂ] CoordRing q) :
    Δ h.int f t = H (fun x => fn f x * two t x x) := by
  rw [Δ_apply, Mean.int_apply, map_mul]
  exact congrArg H (funext fun x => by rw [two_diag]; rfl)

/-- The coordinate ring is not finite over `ℂ`. -/
theorem not_finite_coordRing (P : ∀ n : ℕ, (Fin (n + 1) → ℂ) ≃ₗ[ℂ] (Fin (n + 1) → ℂ)) (hq : ∀ g, q g ∈ SL2.unitary ℂ)
    (hs : ∀ u ∈ SL2.unitary ℂ, ∃ g, q g = u) (hP : ∀ n, IsUnitaryForm q n (P n)) {H : (G → ℂ) → ℂ} (h : Mean q H) :
    ¬Module.Finite ℂ (CoordRing q) := fun hf => by
  obtain ⟨b, -⟩ := exists_basis P hq hs hP h
  haveI hi : Infinite Idx := Infinite.of_injective (fun n : ℕ => (⟨n, 0, 0⟩ : Idx)) fun m n e => congrArg Sigma.fst e
  haveI : Module.Finite ℂ (coord q) := hf
  exact not_finite_iff_infinite.2 hi (Module.Finite.finite_basis b)

/-- The mean of `α` is zero. -/
theorem mean_al (P : (Fin 1 → ℂ) ≃ₗ[ℂ] (Fin 1 → ℂ)) (hq : ∀ g, q g ∈ SL2.unitary ℂ)
    (hs : ∀ u ∈ SL2.unitary ℂ, ∃ g, q g = u) (hP : IsUnitaryForm q 0 P) {H : (G → ℂ) → ℂ} (h : Mean q H) : H (al q) = 0 := by
  have h0 := orth_ne (n := 0) (m := 1) (Q := LinearEquiv.refl ℂ (Fin 2 → ℂ)) hq h hs hP one_ne_zero 0 0 0 0
  have hc : mc (n := 0) q P 0 0 = 1 := funext fun p => by
    have h1 : SL2.repV 0 (q p) (P.symm (Pi.single 0 1)) = P.symm (Pi.single 0 1) := by
      refine SL2.form_injective 0 ?_
      rw [SL2.form_repV]
      funext z
      rw [SL2.subst_apply, SL2.form_apply, SL2.form_apply]
      simp
    rw [mc, h1, LinearEquiv.apply_symm_apply, Pi.single_eq_same]; rfl
  rw [hc, (spin_half hq hs h).2.1, star_one, one_mul] at h0
  exact h0

/-- The dual comultiplication is not dual to the group comultiplication `f ↦ f(xy)`: at `1`, `α`, `conj α` the values are `1/2` and `0`. -/
theorem Δ_ne_group (P : (Fin 1 → ℂ) ≃ₗ[ℂ] (Fin 1 → ℂ)) (hq : ∀ g, q g ∈ SL2.unitary ℂ)
    (hs : ∀ u ∈ SL2.unitary ℂ, ∃ g, q g = u) (hP : IsUnitaryForm q 0 P) {H : (G → ℂ) → ℂ} (h : Mean q H) :
    ∃ f g k : CoordRing q, Δ h.int f (g ⊗ₜ[ℂ] k) ≠ H (fun x => H (fun y => fn f (x * y) * fn g x * fn k y)) := by
  refine ⟨1, ⟨al q, al_mem q⟩, ⟨star (al q), sal_mem q⟩, fun e => ?_⟩
  have l : Δ h.int 1 ((⟨al q, al_mem q⟩ : CoordRing q) ⊗ₜ[ℂ] (⟨star (al q), sal_mem q⟩ : CoordRing q)) = 1 / 2 := by
    rw [Δ_tmul, one_mul, mul_comm]; exact (spin_half hq hs h).2.2.2.2.2.1
  have r : (fun x => H (fun y => fn (1 : CoordRing q) (x * y) * fn (⟨al q, al_mem q⟩ : CoordRing q) x *
      fn (⟨star (al q), sal_mem q⟩ : CoordRing q) y)) = H (star (al q)) • al q := funext fun x => by
    rw [map_one]
    have e2 : (fun y => (1 : G → ℂ) (x * y) * fn (⟨al q, al_mem q⟩ : CoordRing q) x *
      fn (⟨star (al q), sal_mem q⟩ : CoordRing q) y) = al q x • star (al q) := funext fun y => by
        rw [Pi.one_apply, one_mul]; rfl
    rw [e2, h.smul _ _ (sal_mem q), mul_comm]; rfl
  rw [l, r, h.smul _ _ (al_mem q), mean_al P hq hs hP h, mul_zero] at e
  norm_num at e

end QOU.BraidKnot.SU2PeterWeyl
