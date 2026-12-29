import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Normalised integrals and cosemisimple Hopf algebras

`A` is a bialgebra over a commutative ring `R`. An integral is a functional `h` with `a₁ h(a₂) = h(a) 1 = h(a₁) a₂`.

* `integralEquiv`: a normalised integral is the same as a subcoalgebra that is a complement of `R · 1`, namely the
  kernel of `h`. There is at
  most one (`integral_unique`).
* `exists_projection`: if `A` is a Hopf algebra with a normalised integral, then a right coideal that is a direct
  summand as a module is a direct
  summand as a comodule. This is the averaging argument of Maschke's theorem.
* `cosemisimple_iff`: over a field, a Hopf algebra has a normalised integral exactly when it is the direct sum of simple
  subcoalgebras. The
  integral vanishes on every simple subcoalgebra other than the line of `1`.

A subcoalgebra is a subspace that is stable under all operators `a ↦ a₁ f(a₂)` and all operators `a ↦ g(a₁) a₂`. The second kind are the
endomorphisms of `A` that commute with the first kind. So the subcoalgebras are the fully invariant submodules, and the
simple ones are the
isotypic components.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace MathlibExt.CosemisimpleIntegral

section Ring

variable {R A : Type*} [CommRing R] [Ring A]

section Bialg

variable [Bialgebra R A]

/-- `a ↦ a₁ f(a₂)`. -/
noncomputable def lo (f : A →ₗ[R] R) : A →ₗ[R] A := (TensorProduct.rid R A).toLinearMap ∘ₗ f.lTensor A ∘ₗ comul

/-- `a ↦ g(a₁) a₂`. -/
noncomputable def ro (g : A →ₗ[R] R) : A →ₗ[R] A := (TensorProduct.lid R A).toLinearMap ∘ₗ g.rTensor A ∘ₗ comul

/-- A two-sided integral. -/
def IsIntegral₂ (h : A →ₗ[R] R) : Prop := (∀ a, lo h a = h a • 1) ∧ ∀ a, ro h a = h a • 1

/-- A subcoalgebra: `Δ(D) ⊆ D ⊗ D`. -/
def IsSubcoalgebra (D : Submodule R A) : Prop := ∀ d ∈ D, comul (R := R) d ∈ LinearMap.range (TensorProduct.map D.subtype D.subtype)

theorem lo_ro (f g : A →ₗ[R] R) (a : A) : lo f (ro g a) = ro g (lo f a) := by
  have h1 : ∀ t : A ⊗[R] A, lo f (TensorProduct.lid R A (g.rTensor A t)) =
      TensorProduct.rid R A (TensorProduct.map (TensorProduct.lid R A ∘ₗ g.rTensor A) f
        ((TensorProduct.assoc R A A A).symm (comul.lTensor A t))) := fun t => by
    induction t with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul x y =>
      simp only [LinearMap.rTensor_tmul, TensorProduct.lid_tmul, map_smul, LinearMap.lTensor_tmul, lo, LinearMap.comp_apply,
          LinearEquiv.coe_coe]
      generalize comul (R := R) y = s
      induction s with
      | zero => simp
      | add u v hu hv => simp only [map_add, tmul_add, smul_add, hu, hv]
      | tmul u v => simp [smul_smul, mul_comm]
  have h2 : ∀ t : A ⊗[R] A, ro g (TensorProduct.rid R A (f.lTensor A t)) =
      TensorProduct.rid R A (TensorProduct.map (TensorProduct.lid R A ∘ₗ g.rTensor A) f (comul.rTensor A t)) := fun t => by
    induction t with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul x y => simp [ro]
  have e1 := h1 (comul a)
  have e2 := h2 (comul a)
  rw [Coalgebra.coassoc_symm_apply] at e1
  exact e1.trans e2.symm

/-- **There is at most one normalised integral.** -/
theorem integral_unique {h h' : A →ₗ[R] R} (i : IsIntegral₂ h) (i' : IsIntegral₂ h') (h1 : h 1 = 1) (h1' : h' 1 = 1) : h = h' := by
  have k : ∀ t : A ⊗[R] A, h (TensorProduct.rid R A (h'.lTensor A t)) = h' (TensorProduct.lid R A (h.rTensor A t)) := fun t => by
    induction t with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul x y => simp [mul_comm]
  ext a
  have := k (comul a)
  rw [show TensorProduct.rid R A (h'.lTensor A (comul a)) = h' a • 1 from i'.1 a,
    show TensorProduct.lid R A (h.rTensor A (comul a)) = h a • 1 from i.2 a, map_smul, map_smul, h1, h1'] at this
  simpa using this.symm

/-- The kernel of a normalised integral is a subcoalgebra. -/
theorem ker_isSubcoalgebra {h : A →ₗ[R] R} (i : IsIntegral₂ h) (h1 : h 1 = 1) : IsSubcoalgebra (LinearMap.ker h) := by
  intro d hd
  let p : A →ₗ[R] LinearMap.ker h := (LinearMap.id - h.smulRight 1).codRestrict _ fun a => by simp [h1]
  have k : ∀ t : A ⊗[R] A, TensorProduct.map (LinearMap.ker h).subtype (LinearMap.ker h).subtype (TensorProduct.map p p t) =
      t - 1 ⊗ₜ TensorProduct.lid R A (h.rTensor A t) - TensorProduct.rid R A (h.lTensor A t) ⊗ₜ 1 +
        h (TensorProduct.rid R A (h.lTensor A t)) • 1 ⊗ₜ 1 := fun t => by
    induction t with
    | zero => simp
    | add x y hx hy =>
      simp only [map_add, hx, hy, tmul_add, add_tmul, add_smul]; abel
    | tmul x y =>
      have e : ∀ a, (LinearMap.ker h).subtype (p a) = a - h a • 1 := fun a => rfl
      simp only [TensorProduct.map_tmul, e, LinearMap.rTensor_tmul, LinearMap.lTensor_tmul, TensorProduct.lid_tmul,
          TensorProduct.rid_tmul,
        map_smul, smul_eq_mul, sub_tmul, tmul_sub, smul_tmul, tmul_smul, smul_sub, smul_smul]
      abel
  refine ⟨TensorProduct.map p p (comul d), ?_⟩
  rw [k, show TensorProduct.rid R A (h.lTensor A (comul d)) = h d • 1 from i.1 d,
    show TensorProduct.lid R A (h.rTensor A (comul d)) = h d • 1 from i.2 d, LinearMap.mem_ker.1 hd]
  simp

/-- The functional `ε ∘ π` for the projection `π` to `R · 1` along a subcoalgebra complement is a normalised integral. -/
theorem integral_of_isCompl {D : Submodule R A} (hD : IsSubcoalgebra D) (hc : IsCompl (Submodule.span R {(1 : A)}) D) :
    ∃ h : A →ₗ[R] R, IsIntegral₂ h ∧ h 1 = 1 ∧ LinearMap.ker h = D := by
  let h : A →ₗ[R] R := counit ∘ₗ (Submodule.span R {(1 : A)}).subtype ∘ₗ Submodule.linearProjOfIsCompl _ D hc
  have m1 : (1 : A) ∈ Submodule.span R {(1 : A)} := Submodule.mem_span_singleton_self 1
  have h1 : h 1 = 1 := by
    have := Submodule.linearProjOfIsCompl_apply_left hc ⟨1, m1⟩
    change counit (R := R) ((Submodule.linearProjOfIsCompl _ D hc 1 : _) : A) = 1
    rw [this]; exact Bialgebra.counit_one
  have h0 : ∀ d ∈ D, h d = 0 := fun d hd => by
    change counit (R := R) ((Submodule.linearProjOfIsCompl _ D hc d : _) : A) = 0
    rw [(Submodule.linearProjOfIsCompl_apply_eq_zero_iff hc).2 hd]; simp
  have hx : ∀ a : A, ∃ r : R, ∃ d ∈ D, a = r • 1 + d := fun a => by
    have : a ∈ Submodule.span R {(1 : A)} ⊔ D := by rw [hc.sup_eq_top]; trivial
    obtain ⟨u, hu, d, hd, e⟩ := Submodule.mem_sup.1 this
    obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.1 hu
    exact ⟨r, d, hd, e.symm⟩
  have hr : ∀ s : D ⊗[R] D, TensorProduct.rid R A (h.lTensor A (TensorProduct.map D.subtype D.subtype s)) = 0 ∧
      TensorProduct.lid R A (h.rTensor A (TensorProduct.map D.subtype D.subtype s)) = 0 := fun s => by
    induction s with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx.1, hx.2, hy.1, hy.2, add_zero, and_self]
    | tmul x y => simp [h0 _ x.2, h0 _ y.2]
  refine ⟨h, ⟨fun a => ?_, fun a => ?_⟩, h1, ?_⟩
  · obtain ⟨r, d, hd, rfl⟩ := hx a
    obtain ⟨s, hs⟩ := hD d hd
    have e : lo h d = 0 := by change TensorProduct.rid R A (h.lTensor A (comul d)) = 0; rw [← hs]; exact (hr s).1
    have e1 : lo h (1 : A) = 1 := by
      change TensorProduct.rid R A (h.lTensor A (comul (1 : A))) = 1
      rw [Bialgebra.comul_one, Algebra.TensorProduct.one_def]; simp [h1]
    rw [map_add, map_smul, e, e1, map_add, map_smul, h1, h0 d hd]; simp
  · obtain ⟨r, d, hd, rfl⟩ := hx a
    obtain ⟨s, hs⟩ := hD d hd
    have e : ro h d = 0 := by change TensorProduct.lid R A (h.rTensor A (comul d)) = 0; rw [← hs]; exact (hr s).2
    have e1 : ro h (1 : A) = 1 := by
      change TensorProduct.lid R A (h.rTensor A (comul (1 : A))) = 1
      rw [Bialgebra.comul_one, Algebra.TensorProduct.one_def]; simp [h1]
    rw [map_add, map_smul, e, e1, map_add, map_smul, h1, h0 d hd]; simp
  · ext a
    refine ⟨fun ha => ?_, h0 a⟩
    obtain ⟨r, d, hd, rfl⟩ := hx a
    rw [LinearMap.mem_ker, map_add, map_smul, h1, h0 d hd, smul_eq_mul, mul_one, add_zero] at ha
    rwa [ha, zero_smul, zero_add]

theorem isCompl_ker {h : A →ₗ[R] R} (h1 : h 1 = 1) : IsCompl (Submodule.span R {(1 : A)}) (LinearMap.ker h) := by
  refine ⟨disjoint_iff_inf_le.2 ?_, codisjoint_iff_le_sup.2 fun a _ => ?_⟩
  · rintro a ⟨ha, ha'⟩
    obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.1 ha
    have : r = 0 := by simpa [h1] using ha'
    simp [this]
  · exact Submodule.mem_sup.2 ⟨h a • 1, Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self 1), a - h a • 1, by simp [h1], by abel⟩

/-- **A normalised integral is a subcoalgebra complement of `R · 1`.** -/
noncomputable def integralEquiv : {h : A →ₗ[R] R // IsIntegral₂ h ∧ h 1 = 1} ≃
    {D : Submodule R A // IsSubcoalgebra D ∧ IsCompl (Submodule.span R {(1 : A)}) D} :=
  Equiv.ofBijective (fun h => ⟨LinearMap.ker h.1, ker_isSubcoalgebra h.2.1 h.2.2, isCompl_ker h.2.2⟩)
    ⟨fun h h' _ => Subtype.ext (integral_unique h.2.1 h'.2.1 h.2.2 h'.2.2), fun D => by
      obtain ⟨h, i, h1, e⟩ := integral_of_isCompl D.2.1 D.2.2
      exact ⟨⟨h, i, h1⟩, Subtype.ext e⟩⟩

end Bialg

/-! ### Averaging -/

section Hopf

variable [HopfAlgebra R A]

/-- A right coideal, that is a subcomodule of `A`: `Δ(N) ⊆ N ⊗ A`. -/
def IsRightCoideal (N : Submodule R A) : Prop := ∀ n ∈ N, comul (R := R) n ∈ LinearMap.range (N.subtype.rTensor A)

/-- `x ⊗ y ↦ x₁ h(x₂ S(y))`. -/
noncomputable def K₁ (h : A →ₗ[R] R) : A ⊗[R] A →ₗ[R] A := TensorProduct.lift
  (LinearMap.mk₂ R (fun x y => TensorProduct.rid R A (h.lTensor A (comul x * 1 ⊗ₜ HopfAlgebra.antipode R y)))
    (fun _ _ _ => by simp only [map_add, add_mul]) (fun _ _ _ => by simp only [map_smul, smul_mul_assoc])
    (fun _ _ _ => by simp only [map_add, tmul_add, mul_add]) (fun _ _ _ => by simp only [map_smul, tmul_smul, mul_smul_comm]))

/-- `x ⊗ y ↦ h(x S(y))`. -/
noncomputable def k₂ (h : A →ₗ[R] R) : A ⊗[R] A →ₗ[R] R := h ∘ₗ LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A

/-- `x ⊗ y ↦ (x S(y₁))₁ h((x S(y₁))₂) y₂`. -/
noncomputable def K₂ (h : A →ₗ[R] R) : A ⊗[R] A →ₗ[R] A :=
  LinearMap.mul' R A ∘ₗ (lo h ∘ₗ LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A).rTensor A ∘ₗ
    (TensorProduct.assoc R A A A).symm.toLinearMap ∘ₗ comul.lTensor A

/-- `x ⊗ y ↦ x y₁ ⊗ y₂`. -/
noncomputable def U : A ⊗[R] A →ₗ[R] A ⊗[R] A :=
  (LinearMap.mul' R A).rTensor A ∘ₗ (TensorProduct.assoc R A A A).symm.toLinearMap ∘ₗ comul.lTensor A

/-- `x ⊗ y ↦ x S(y₁) ⊗ y₂`. -/
noncomputable def V : A ⊗[R] A →ₗ[R] A ⊗[R] A :=
  (LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A).rTensor A ∘ₗ
    (TensorProduct.assoc R A A A).symm.toLinearMap ∘ₗ comul.lTensor A

theorem U_tmul (x y : A) : U (x ⊗ₜ[R] y) = x ⊗ₜ 1 * comul y := by
  change (LinearMap.mul' R A).rTensor A ((TensorProduct.assoc R A A A).symm (x ⊗ₜ comul y)) = _
  generalize comul (R := R) y = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [tmul_add, map_add, mul_add, ha, hb]
  | tmul a b => simp

theorem U_V (t : A ⊗[R] A) : U (V t) = t := by
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x y =>
    have h1 : ∀ s : A ⊗[R] A, U ((LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A).rTensor A
        ((TensorProduct.assoc R A A A).symm (x ⊗ₜ s))) =
        x ⊗ₜ 1 * (LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).rTensor A).rTensor A
          ((TensorProduct.assoc R A A A).symm (comul.lTensor A s)) :=
      fun s => by
      induction s with
      | zero => simp
      | add a b ha hb => simp only [tmul_add, map_add, mul_add, ha, hb]
      | tmul a b =>
        rw [TensorProduct.assoc_symm_tmul, LinearMap.rTensor_tmul, U_tmul, LinearMap.lTensor_tmul]
        generalize comul (R := R) b = r
        induction r with
        | zero => simp
        | add u v hu hv => simp only [tmul_add, map_add, mul_add, hu, hv]
        | tmul u v => simp [mul_assoc]
    change U ((LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A).rTensor A
      ((TensorProduct.assoc R A A A).symm (x ⊗ₜ comul y))) = _
    rw [h1, Coalgebra.coassoc_symm_apply, ← LinearMap.comp_apply, ← LinearMap.rTensor_comp, LinearMap.comp_assoc,
      HopfAlgebra.mul_antipode_rTensor_comul, LinearMap.rTensor_comp, LinearMap.comp_apply, Coalgebra.rTensor_counit_comul]
    simp

/-- **`x₁ h(x₂ S(y)) = (x S(y₁))₁ h((x S(y₁))₂) y₂`** for every functional `h`. For an integral the right side is `h(x S(y₁)) y₂`. -/
theorem K₁_eq_K₂ (h : A →ₗ[R] R) : K₁ h = K₂ h := by
  have e1 : ∀ x y : A, K₁ h (U (x ⊗ₜ y)) = lo h x * y := fun x y => by
    rw [U_tmul]
    have a1 : ∀ s : A ⊗[R] A, K₁ h (x ⊗ₜ 1 * s) = TensorProduct.rid R A (h.lTensor A (comul x *
        (LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A).lTensor A (TensorProduct.assoc R A A A (comul.rTensor A s)))) :=
            fun s => by
      induction s with
      | zero => simp
      | add a b ha hb => simp only [map_add, mul_add, ha, hb]
      | tmul a b =>
        rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul, LinearMap.rTensor_tmul]
        change TensorProduct.rid R A (h.lTensor A (comul (x * a) * 1 ⊗ₜ HopfAlgebra.antipode R b)) = _
        rw [Bialgebra.comul_mul, mul_assoc]
        congr 4
        generalize comul (R := R) a = r
        induction r with
        | zero => simp
        | add u v hu hv => simp only [add_tmul, map_add, add_mul, hu, hv]
        | tmul u v => simp
    rw [a1, Coalgebra.coassoc_apply, ← LinearMap.comp_apply, ← LinearMap.lTensor_comp, LinearMap.comp_assoc,
      HopfAlgebra.mul_antipode_lTensor_comul, LinearMap.lTensor_comp, LinearMap.comp_apply, Coalgebra.lTensor_counit_comul]
    have a2 : ∀ s : A ⊗[R] A, TensorProduct.rid R A (h.lTensor A (s * (Algebra.linearMap R A).lTensor A (y ⊗ₜ 1))) =
        TensorProduct.rid R A (h.lTensor A s) * y := fun s => by
      induction s with
      | zero => simp
      | add a b ha hb => simp only [map_add, add_mul, ha, hb]
      | tmul a b => simp
    rw [a2]
    rfl
  have e2 : ∀ x y : A, K₂ h (U (x ⊗ₜ y)) = lo h x * y := fun x y => by
    rw [U_tmul]
    have a1 : ∀ s : A ⊗[R] A, K₂ h (x ⊗ₜ 1 * s) = LinearMap.mul' R A ((lo h ∘ₗ LinearMap.mulLeft R x ∘ₗ LinearMap.mul' R A ∘ₗ
        (HopfAlgebra.antipode R).lTensor A).rTensor A ((TensorProduct.assoc R A A A).symm (comul.lTensor A s))) := fun s => by
      induction s with
      | zero => simp
      | add a b ha hb => simp only [map_add, mul_add, ha, hb]
      | tmul a b =>
        rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul, LinearMap.lTensor_tmul]
        change LinearMap.mul' R A ((lo h ∘ₗ LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A).rTensor A
          ((TensorProduct.assoc R A A A).symm ((x * a) ⊗ₜ comul b))) = _
        generalize comul (R := R) b = r
        induction r with
        | zero => simp
        | add u v hu hv => simp only [tmul_add, map_add, hu, hv]
        | tmul u v => simp [mul_assoc]
    rw [a1, Coalgebra.coassoc_symm_apply, ← LinearMap.rTensor_comp_apply]
    have a3 : (lo h ∘ₗ LinearMap.mulLeft R x ∘ₗ LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A) ∘ₗ comul =
        (counit (R := R)).smulRight (lo h x) := by
      ext z
      have := LinearMap.congr_fun (HopfAlgebra.mul_antipode_lTensor_comul (R := R) (A := A)) z
      simp only [LinearMap.comp_apply] at this ⊢
      rw [this]
      simp [Algebra.linearMap_apply, Algebra.algebraMap_eq_smul_one]
    have a4 : ∀ s : A ⊗[R] A, LinearMap.mul' R A (((counit (R := R)).smulRight (lo h x)).rTensor A s) =
        lo h x * TensorProduct.lid R A (counit.rTensor A s) := fun s => by
      induction s with
      | zero => simp
      | add a b ha hb => simp only [map_add, mul_add, ha, hb]
      | tmul a b => simp
    rw [a3, a4, Coalgebra.rTensor_counit_comul]
    simp
  refine LinearMap.ext fun t => ?_
  rw [← U_V t]
  generalize V t = s
  induction s with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x y => rw [e1, e2]

/-- **Averaging a projection**: a right coideal `N` that is a direct summand as a module is the image of a projection `a ↦ g(a₁) a₂`. -/
theorem exists_projection {h : A →ₗ[R] R} (i : ∀ a, lo h a = h a • 1) (h1 : h 1 = 1) {N : Submodule R A} (hN : IsRightCoideal N)
    (p : A →ₗ[R] N) (hp : ∀ n : N, p n = n) : ∃ g : A →ₗ[R] R, (∀ a, ro g a ∈ N) ∧ ∀ n ∈ N, ro g n = n := by
  let p' : A →ₗ[R] A := N.subtype ∘ₗ p
  have q1 : ∀ s : N ⊗[R] A, p'.rTensor A (N.subtype.rTensor A s) = N.subtype.rTensor A s := fun s => by
    rw [← LinearMap.comp_apply, ← LinearMap.rTensor_comp]
    congr 2
    ext n; simp [p', hp]
  let g : A →ₗ[R] R := k₂ h ∘ₗ p'.rTensor A ∘ₗ comul
  have gK : ∀ a, ro g a = K₂ h (p'.rTensor A (comul a)) := fun a => by
    have a1 : ∀ s : A ⊗[R] A, K₂ h (p'.rTensor A s) =
        TensorProduct.lid R A ((k₂ h ∘ₗ p'.rTensor A).rTensor A ((TensorProduct.assoc R A A A).symm (comul.lTensor A s))) := fun s => by
      induction s with
      | zero => simp
      | add a b ha hb => simp only [map_add, ha, hb]
      | tmul a b =>
        rw [LinearMap.rTensor_tmul, LinearMap.lTensor_tmul]
        change LinearMap.mul' R A ((lo h ∘ₗ LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R).lTensor A).rTensor A
          ((TensorProduct.assoc R A A A).symm (p' a ⊗ₜ comul b))) = _
        generalize comul (R := R) b = r
        induction r with
        | zero => simp
        | add u v hu hv => simp only [tmul_add, map_add, hu, hv]
        | tmul u v => simp [k₂, i]
    rw [a1, Coalgebra.coassoc_symm_apply, ← LinearMap.comp_apply, ← LinearMap.rTensor_comp]; rfl
  have g1 : ∀ n ∈ N, g n = counit (R := R) n := fun n hn => by
    obtain ⟨s, hs⟩ := hN n hn
    change k₂ h (p'.rTensor A (comul n)) = _
    rw [← hs, q1, hs]
    have := LinearMap.congr_fun (HopfAlgebra.mul_antipode_lTensor_comul (R := R) (A := A)) n
    simp only [LinearMap.comp_apply] at this
    rw [k₂, LinearMap.comp_apply, LinearMap.comp_apply, this]
    simp [Algebra.linearMap_apply, Algebra.algebraMap_eq_smul_one, h1]
  refine ⟨g, fun a => ?_, fun n hn => ?_⟩
  · rw [gK, ← K₁_eq_K₂]
    generalize comul (R := R) a = t
    induction t with
    | zero => simp
    | add x y hx hy => simp only [map_add]; exact add_mem hx hy
    | tmul x y =>
      rw [LinearMap.rTensor_tmul]
      obtain ⟨s, hs⟩ := hN (p' x) (p x).2
      change TensorProduct.rid R A (h.lTensor A (comul (p' x) * 1 ⊗ₜ HopfAlgebra.antipode R y)) ∈ N
      rw [← hs]
      clear hs
      induction s with
      | zero => simp
      | add u v hu hv => simp only [map_add, add_mul]; exact add_mem hu hv
      | tmul u v =>
        simp only [LinearMap.rTensor_tmul, Submodule.subtype_apply, Algebra.TensorProduct.tmul_mul_tmul, mul_one, LinearMap.lTensor_tmul,
          TensorProduct.rid_tmul]
        exact N.smul_mem _ u.2
  · obtain ⟨s, hs⟩ := hN n hn
    have a2 : ∀ s : N ⊗[R] A, TensorProduct.lid R A (g.rTensor A (N.subtype.rTensor A s)) =
        TensorProduct.lid R A (counit.rTensor A (N.subtype.rTensor A s)) := fun s => by
      induction s with
      | zero => simp
      | add u v hu hv => simp only [map_add, hu, hv]
      | tmul u v => simp [g1 _ u.2]
    change TensorProduct.lid R A (g.rTensor A (comul n)) = n
    rw [← hs, a2, hs, Coalgebra.rTensor_counit_comul]; simp

end Hopf

end Ring

end MathlibExt.CosemisimpleIntegral
