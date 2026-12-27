import MathlibExt.AdjointUnits
import Mathlib.LinearAlgebra.Contraction
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.RepresentationTheory.Basic
import Mathlib.Data.Sym.Card

/-!
# Symmetric invariant forms on `Sym² V` and on trace-zero endomorphisms

`R` is a commutative ring and `V` an `R`-module.

* `SymSq R V` is the symmetric square `V ⊗ V / (x ⊗ y − y ⊗ x)`; `SymSq.basis` is its basis of products
  `e_i e_j`, so it has rank `r (r + 1) / 2` when `V` is free of rank `r` (`SymSq.finrank_eq`).
* `SymSq.form ω`: a bilinear form `ω` on `V` with `ω (y, x) = ε ω (x, y)`, `ε² = 1`, gives the symmetric form
  `(x y, z w) ↦ ω (x, z) ω (y, w) + ω (x, w) ω (y, z)` on `SymSq R V`. Every endomorphism of `V` that preserves
  `ω` preserves it (`SymSq.form_map`).
* `SymSq.exists_symm_invariant_form`: if a monoid acts on a free module `V` of finite rank `≥ 2` and preserves a
  form `ω` as above that identifies `V` with its dual, then `SymSq R V` has a nonzero symmetric invariant form.
  `R` is any nonzero commutative ring.
* `SymSq.exists_symm_invariant_form_of_rank_two`: this applies to every action on a free module of rank `2` by
  endomorphisms of determinant `1`.
* `traceForm_symm_invariant_ne_zero`: the trace form on the endomorphisms of trace `0` of a free module of
  finite rank `r ≥ 2` is symmetric, invariant under conjugation by every automorphism, and nonzero. These
  endomorphisms are a module of rank `r² − 1`.
-/

open TensorProduct

namespace MathlibExt

variable {R : Type*} [CommRing R] {V W : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]

variable (R V) in
/-- The submodule spanned by the tensors `x ⊗ y − y ⊗ x`. -/
def symRel : Submodule R (V ⊗[R] V) := Submodule.span R {t | ∃ x y : V, t = x ⊗ₜ y - y ⊗ₜ x}

variable (R V) in
/-- The symmetric square of a module. -/
abbrev SymSq : Type _ := (V ⊗[R] V) ⧸ symRel R V

namespace SymSq

/-- The product `x y` in the symmetric square. -/
def mk (x y : V) : SymSq R V := Submodule.Quotient.mk (x ⊗ₜ y)

lemma mk_comm (x y : V) : (mk x y : SymSq R V) = mk y x :=
  (Submodule.Quotient.eq _).mpr (Submodule.subset_span ⟨x, y, rfl⟩)

lemma hom_ext {f g : SymSq R V →ₗ[R] W} (h : ∀ x y, f (mk x y) = g (mk x y)) : f = g :=
  Submodule.linearMap_qext _ (TensorProduct.ext' h)

/-- A symmetric bilinear map gives a linear map on the symmetric square. -/
def lift (f : V →ₗ[R] V →ₗ[R] W) (hf : ∀ x y, f x y = f y x) : SymSq R V →ₗ[R] W :=
  (symRel R V).liftQ (TensorProduct.lift f) <| Submodule.span_le.mpr <| by
    rintro _ ⟨x, y, rfl⟩
    simp [hf x y]

@[simp] lemma lift_mk (f : V →ₗ[R] V →ₗ[R] W) (hf : ∀ x y, f x y = f y x) (x y : V) :
    lift f hf (mk x y) = f x y := by simp [lift, mk]

/-- The product as a bilinear map. -/
def mkₗ : V →ₗ[R] V →ₗ[R] SymSq R V := (TensorProduct.mk R V V).compr₂ (symRel R V).mkQ

@[simp] lemma mkₗ_apply (x y : V) : mkₗ (R := R) x y = mk x y := rfl

/-- The map `x y ↦ g(x) g(y)`. -/
def map (g : V →ₗ[R] W) : SymSq R V →ₗ[R] SymSq R W := lift (mkₗ.compl₁₂ g g) fun _ _ => mk_comm _ _

@[simp] lemma map_mk (g : V →ₗ[R] W) (x y : V) : map g (mk x y) = mk (g x) (g y) := by simp [map]

/-- The products of basis vectors are a basis. -/
noncomputable def equivSym2 {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Module.Basis ι R V) :
    SymSq R V ≃ₗ[R] (Sym2 ι → R) :=
  LinearEquiv.ofLinear
    (lift (b.constr R fun i => b.constr R fun j => Pi.single s(i, j) 1) (by
      intro x y
      have h : (b.constr R fun i => b.constr R fun j => (Pi.single s(i, j) 1 : Sym2 ι → R)) =
          (b.constr R fun i => b.constr R fun j => (Pi.single s(i, j) 1 : Sym2 ι → R)).flip :=
        b.ext fun i => b.ext fun j => by simp [Sym2.eq_swap]
      exact LinearMap.congr_fun₂ h x y))
    ((Pi.basisFun R (Sym2 ι)).constr R
      (Sym2.lift ⟨fun i j => mk (b i) (b j), fun i j => mk_comm _ _⟩))
    ((Pi.basisFun R (Sym2 ι)).ext fun z => by
      induction z with | _ i j => ?_
      rw [LinearMap.comp_apply, Module.Basis.constr_basis, Sym2.lift_mk, lift_mk]
      simp)
    (by
      have h : ∀ i j, ((Pi.basisFun R (Sym2 ι)).constr R
          (Sym2.lift ⟨fun i j => (mk (b i) (b j) : SymSq R V), fun i j => mk_comm _ _⟩))
            (Pi.single s(i, j) 1) = mk (b i) (b j) := fun i j => by
        rw [← Pi.basisFun_apply, Module.Basis.constr_basis, Sym2.lift_mk]
      refine Submodule.linearMap_qext _ (TensorProduct.ext (b.ext fun i => b.ext fun j => ?_))
      change _ = mk (b i) (b j)
      rw [← h i j]
      simp [lift, mk])

/-- The symmetric square of a free module of rank `r` has rank `r (r + 1) / 2`. -/
theorem finrank_eq [Nontrivial R] [Module.Free R V] [Module.Finite R V] :
    Module.Free R (SymSq R V) ∧ Module.finrank R (SymSq R V) = (Module.finrank R V + 1).choose 2 := by
  let e := equivSym2 (Module.finBasis R V)
  exact ⟨.of_equiv e.symm, by rw [e.finrank_eq, Module.finrank_fintype_fun_eq_card, Sym2.card, Fintype.card_fin]⟩

/-! ### The form -/

section Form

variable (ω : V →ₗ[R] V →ₗ[R] R)

/-- `z w ↦ ω(x, z) ω(y, w) + ω(x, w) ω(y, z)`. -/
def formAux (x y : V) : SymSq R V →ₗ[R] R :=
  lift ((LinearMap.mul R R).compl₁₂ (ω x) (ω y) + (LinearMap.mul R R).compl₁₂ (ω y) (ω x)) fun z w => by
    simp only [LinearMap.add_apply, LinearMap.compl₁₂_apply, LinearMap.mul_apply']; ring

lemma formAux_mk (x y z w : V) : formAux ω x y (mk z w) = ω x z * ω y w + ω x w * ω y z := by
  simp only [formAux, lift_mk, LinearMap.add_apply, LinearMap.compl₁₂_apply, LinearMap.mul_apply']; ring

/-- The form `(x y, z w) ↦ ω(x, z) ω(y, w) + ω(x, w) ω(y, z)` on the symmetric square. -/
def form : SymSq R V →ₗ[R] SymSq R V →ₗ[R] R :=
  lift (LinearMap.mk₂ R (formAux ω)
    (fun x x' y => hom_ext fun z w => by
      simp only [LinearMap.add_apply, formAux_mk, map_add]; ring)
    (fun c x y => hom_ext fun z w => by
      simp only [LinearMap.smul_apply, formAux_mk, map_smul, smul_eq_mul]; ring)
    (fun x y y' => hom_ext fun z w => by
      simp only [LinearMap.add_apply, formAux_mk, map_add]; ring)
    (fun c x y => hom_ext fun z w => by
      simp only [LinearMap.smul_apply, formAux_mk, map_smul, smul_eq_mul]; ring))
    fun x y => hom_ext fun z w => by
      simp only [LinearMap.mk₂_apply, formAux_mk]; ring

@[simp] lemma form_mk (x y z w : V) : form ω (mk x y) (mk z w) = ω x z * ω y w + ω x w * ω y z := by
  rw [form, lift_mk, LinearMap.mk₂_apply, formAux_mk]

lemma form_ext {B C : SymSq R V →ₗ[R] SymSq R V →ₗ[R] R}
    (h : ∀ x y z w, B (mk x y) (mk z w) = C (mk x y) (mk z w)) : B = C :=
  hom_ext fun x y => hom_ext fun z w => h x y z w

variable {ω}

/-- The form is symmetric if `ω(y, x) = ε ω(x, y)` with `ε² = 1`. -/
theorem form_symm {ε : R} (hε : ε * ε = 1) (hω : ∀ x y, ω y x = ε * ω x y) (s t : SymSq R V) :
    form ω t s = form ω s t := by
  have h : (form ω).flip = form ω := form_ext fun x y z w => by
    rw [LinearMap.flip_apply, form_mk, form_mk, hω x z, hω y w, hω y z, hω x w]
    linear_combination (ω x z * ω y w + ω x w * ω y z) * hε
  exact LinearMap.congr_fun₂ h s t

/-- An endomorphism that preserves `ω` preserves the form. -/
theorem form_map {g : V →ₗ[R] V} (hg : ∀ x y, ω (g x) (g y) = ω x y) (s t : SymSq R V) :
    form ω (map g s) (map g t) = form ω s t := by
  have h : (form ω).compl₁₂ (map g) (map g) = form ω := form_ext fun x y z w => by
    simp only [LinearMap.compl₁₂_apply, map_mk, form_mk, hg]
  exact LinearMap.congr_fun₂ h s t

end Form

/-- The action on the symmetric square. -/
def rep {G : Type*} [Monoid G] (ρ : Representation R G V) : Representation R G (SymSq R V) where
  toFun g := map (ρ g)
  map_one' := hom_ext fun x y => by simp
  map_mul' g h := hom_ext fun x y => by simp

@[simp] lemma rep_mk {G : Type*} [Monoid G] (ρ : Representation R G V) (g : G) (x y : V) :
    rep ρ g (mk x y) = mk (ρ g x) (ρ g y) := map_mk _ _ _

section Main

variable [Nontrivial R] [Module.Free R V] [Module.Finite R V] {G : Type*} [Monoid G]

/-- **The symmetric square of a self-dual module has a nonzero symmetric invariant form**, if the module is free
of finite rank `≥ 2` and is self-dual by a symmetric or an alternating form. -/
theorem exists_symm_invariant_form (hr : 2 ≤ Module.finrank R V) (ρ : Representation R G V)
    (ω : V →ₗ[R] V →ₗ[R] R) (hω : Function.Surjective ω.flip) {ε : R} (hε : ε * ε = 1)
    (hs : ∀ x y, ω y x = ε * ω x y) (hG : ∀ g x y, ω (ρ g x) (ρ g y) = ω x y) :
    ∃ B : SymSq R V →ₗ[R] SymSq R V →ₗ[R] R, B ≠ 0 ∧ (∀ s t, B t s = B s t) ∧
      ∀ g s t, B (rep ρ g s) (rep ρ g t) = B s t := by
  refine ⟨form ω, fun h => ?_, form_symm hε hs, fun g => form_map (hG g)⟩
  let b := Module.finBasis R V
  let i : Fin (Module.finrank R V) := ⟨0, by omega⟩
  let j : Fin (Module.finrank R V) := ⟨1, by omega⟩
  have hij : i ≠ j := by simp [i, j]
  obtain ⟨f, hf⟩ := hω (b.coord i)
  obtain ⟨f', hf'⟩ := hω (b.coord j)
  have h1 := form_mk ω (b i) (b j) f f'
  have e1 : ∀ x, ω x f = b.coord i x := fun x => LinearMap.congr_fun hf x
  have e2 : ∀ x, ω x f' = b.coord j x := fun x => LinearMap.congr_fun hf' x
  rw [h, e1, e1, e2, e2] at h1
  simp [Module.Basis.coord_apply, hij, hij.symm] at h1

/-- The determinant form of a basis with two elements, `(x, y) ↦ det(x, y)`. -/
noncomputable def detForm (b : Module.Basis (Fin 2) R V) : V →ₗ[R] V →ₗ[R] R :=
  LinearMap.mk₂ R (fun x y => b.coord 0 x * b.coord 1 y - b.coord 1 x * b.coord 0 y)
    (fun x x' y => by simp only [map_add]; ring) (fun c x y => by simp only [map_smul, smul_eq_mul]; ring)
    (fun x y y' => by simp only [map_add]; ring) (fun c x y => by simp only [map_smul, smul_eq_mul]; ring)

omit [Nontrivial R] [Module.Free R V] [Module.Finite R V] in
lemma detForm_apply (b : Module.Basis (Fin 2) R V) (x y : V) :
    detForm b x y = b.coord 0 x * b.coord 1 y - b.coord 1 x * b.coord 0 y := rfl

omit [Nontrivial R] [Module.Free R V] [Module.Finite R V] in
lemma detForm_eq_det (b : Module.Basis (Fin 2) R V) (x : Fin 2 → V) : detForm b (x 0) (x 1) = b.det x := by
  let f : V [⋀^Fin 2]→ₗ[R] R :=
    { toFun := fun x => detForm b (x 0) (x 1)
      map_update_add' := fun x i y z => by
        fin_cases i <;> simp [detForm_apply] <;> ring
      map_update_smul' := fun x i c y => by
        fin_cases i <;> simp [detForm_apply]
      map_eq_zero_of_eq' := fun x i j h hij => by
        fin_cases i <;> fin_cases j <;> simp_all [detForm_apply] <;> ring }
  have h := AlternatingMap.congr_fun (f.eq_smul_basis_det b) x
  have h1 : f b = 1 := by
    change detForm b (b 0) (b 1) = 1
    simp [detForm_apply]
  rw [h1, one_smul] at h
  exact h

/-- **Actions on a free module of rank `2` by endomorphisms of determinant `1`**: the symmetric square, of rank
`3`, has a nonzero symmetric invariant form. `R` is any nonzero commutative ring. -/
theorem exists_symm_invariant_form_of_rank_two (hr : Module.finrank R V = 2) (ρ : Representation R G V)
    (hdet : ∀ g, LinearMap.det (ρ g) = 1) :
    Module.finrank R (SymSq R V) = 3 ∧ ∃ B : SymSq R V →ₗ[R] SymSq R V →ₗ[R] R, B ≠ 0 ∧
      (∀ s t, B t s = B s t) ∧ ∀ g s t, B (rep ρ g s) (rep ρ g t) = B s t := by
  refine ⟨by rw [finrank_eq.2, hr]; rfl, ?_⟩
  let b := Module.finBasisOfFinrankEq R V hr
  refine exists_symm_invariant_form hr.ge ρ (detForm b) (fun f => ⟨f (b 0) • b 1 - f (b 1) • b 0, ?_⟩)
    (ε := -1) (by ring) (fun x y => by simp only [detForm_apply]; ring) fun g x y => ?_
  · refine b.ext fun i => ?_
    fin_cases i <;> simp [detForm_apply]
  · let v : Fin 2 → V := fun i => if i = 0 then x else y
    have h := b.det_comp (ρ g) v
    rw [hdet, one_mul, ← detForm_eq_det, ← detForm_eq_det] at h
    simpa [v] using h

end Main

end SymSq

/-! ### Trace-zero endomorphisms -/

section Traceless

/-- The trace form `(x, y) ↦ tr (x y)` on the endomorphisms of trace `0`. -/
noncomputable def traceForm (R V : Type*) [CommRing R] [AddCommGroup V] [Module R V] :
    LinearMap.ker (LinearMap.trace R V) →ₗ[R] LinearMap.ker (LinearMap.trace R V) →ₗ[R] R :=
  ((LinearMap.mul R (Module.End R V)).compr₂ (LinearMap.trace R V)).compl₁₂ (Submodule.subtype _)
    (Submodule.subtype _)

lemma traceForm_apply (x y : LinearMap.ker (LinearMap.trace R V)) :
    traceForm R V x y = LinearMap.trace R V (x.1 * y.1) := rfl

/-- Conjugation by an automorphism, on the endomorphisms of trace `0`. -/
def conjTraceless (g : V ≃ₗ[R] V) :
    LinearMap.ker (LinearMap.trace R V) →ₗ[R] LinearMap.ker (LinearMap.trace R V) :=
  g.conj.toLinearMap.restrict fun x hx => by
    rw [LinearMap.mem_ker] at hx ⊢
    exact (LinearMap.trace_conj' x g).trans hx

/-- **The trace form on the trace-zero endomorphisms** of a free module of finite rank `≥ 2` is symmetric,
invariant under conjugation by every automorphism, and nonzero. `R` is any nonzero commutative ring. -/
theorem traceForm_symm_invariant_ne_zero [Nontrivial R] [Module.Free R V] [Module.Finite R V]
    (hr : 2 ≤ Module.finrank R V) :
    Module.finrank R (LinearMap.ker (LinearMap.trace R V)) + 1 = Module.finrank R V ^ 2 ∧
      traceForm R V ≠ 0 ∧ (∀ x y, traceForm R V y x = traceForm R V x y) ∧
      ∀ (g : V ≃ₗ[R] V) x y, traceForm R V (conjTraceless g x) (conjTraceless g y) = traceForm R V x y := by
  refine ⟨Adjoint.finrank_ker_trace (by omega), fun h => ?_, fun x y => LinearMap.trace_mul_comm R _ _,
    fun g x y => ?_⟩
  · let b := Module.finBasis R V
    let i : Fin (Module.finrank R V) := ⟨0, by omega⟩
    let j : Fin (Module.finrank R V) := ⟨1, by omega⟩
    have hij : i ≠ j := by simp [i, j]
    have h0 : ∀ i j, i ≠ j → LinearMap.trace R V (dualTensorHom R V V (b.coord i ⊗ₜ b j)) = 0 := by
      intro i j hij
      rw [LinearMap.trace_eq_contract_apply]
      simp [hij.symm]
    have h1 : traceForm R V ⟨_, h0 i j hij⟩ ⟨_, h0 j i hij.symm⟩ = 1 := by
      have h2 : dualTensorHom R V V (b.coord i ⊗ₜ b j) * dualTensorHom R V V (b.coord j ⊗ₜ b i) =
          dualTensorHom R V V (b.coord j ⊗ₜ b j) := by
        ext x; simp [dualTensorHom_apply]
      rw [traceForm_apply, h2, LinearMap.trace_eq_contract_apply]
      simp
    rw [h] at h1
    exact zero_ne_one h1
  · rw [traceForm_apply, traceForm_apply]
    change LinearMap.trace R V (g.conj x.1 * g.conj y.1) = _
    rw [← LinearMap.trace_conj' (x.1 * y.1) g]
    congr 1
    ext z; simp [LinearEquiv.conj_apply]

end Traceless

end MathlibExt
