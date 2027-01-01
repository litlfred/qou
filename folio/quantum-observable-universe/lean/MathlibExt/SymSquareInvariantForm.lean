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
* `SymSq.det_map`: `det (Sym² g) = (det g)³` in rank `2`.
* `SymSq.no_invariant_form_twist`: if some `g` acts unipotently and `χ(g)² - 1` is a non-zero-divisor, the twist
  `χ ⊗ Sym² V` has no nonzero invariant bilinear form at all.
* `SymSq.twist_rank_two`: the same for an action through `SL(V)` in rank `2`, where the determinant is `χ³`.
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
    lift f hf (mk x y) = f x y := rfl

/-- The product as a bilinear map. -/
def mkₗ : V →ₗ[R] V →ₗ[R] SymSq R V := (TensorProduct.mk R V V).compr₂ (symRel R V).mkQ

@[simp] lemma mkₗ_apply (x y : V) : mkₗ (R := R) x y = mk x y := rfl

/-- The map `x y ↦ g(x) g(y)`. -/
def map (g : V →ₗ[R] W) : SymSq R V →ₗ[R] SymSq R W := lift (mkₗ.compl₁₂ g g) fun _ _ => mk_comm _ _

@[simp] lemma map_mk (g : V →ₗ[R] W) (x y : V) : map g (mk x y) = mk (g x) (g y) := rfl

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
      rw [LinearMap.comp_apply, Module.Basis.constr_basis, Sym2.lift_mk]
      refine (lift_mk _ _ _ _).trans ?_
      simp)
    (by
      have h : ∀ i j, ((Pi.basisFun R (Sym2 ι)).constr R
          (Sym2.lift ⟨fun i j => (mk (b i) (b j) : SymSq R V), fun i j => mk_comm _ _⟩))
            (Pi.single s(i, j) 1) = mk (b i) (b j) := fun i j => by
        rw [← Pi.basisFun_apply, Module.Basis.constr_basis, Sym2.lift_mk]
      refine Submodule.linearMap_qext _ (TensorProduct.ext (b.ext fun i => b.ext fun j => ?_))
      change _ = mk (b i) (b j)
      refine (congrArg ((Pi.basisFun R (Sym2 ι)).constr R _) ?_).trans (h i j)
      refine (lift_mk _ _ _ _).trans ?_
      simp)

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

/-! ### Twists by a character -/

/-- **A twist removes every invariant form.** If `u - 1` is nilpotent and `c² - 1` is a non-zero-divisor, a
bilinear form that is preserved by `c u` is zero. -/
theorem eq_zero_of_unipotent_twist {u : W →ₗ[R] W} (hu : IsNilpotent (u - 1)) {c : R}
    (hc : c * c - 1 ∈ nonZeroDivisors R) {B : W →ₗ[R] W →ₗ[R] R}
    (hB : ∀ x y, B (c • u x) (c • u y) = B x y) : B = 0 := by
  obtain ⟨N, hN⟩ := hu
  set n : Module.End R W := u - 1 with hn
  have hux : ∀ x, u x = x + n x := fun x => by rw [hn]; simp
  have key : ∀ t k, 2 * N ≤ k + t → ∀ i j, i + j = k → ∀ x y, B ((n ^ i) x) ((n ^ j) y) = 0 := by
    intro t
    induction t with
    | zero =>
      intro k hk i j hij x y
      have h0 : ∀ i, N ≤ i → n ^ i = 0 := fun i hi => pow_eq_zero_of_le hi hN
      rcases le_or_gt N i with hi | hi
      · rw [h0 i hi]; simp
      · rw [h0 j (by omega)]; simp
    | succ t ih =>
      intro k hk i j hij x y
      have h1 := hB ((n ^ i) x) ((n ^ j) y)
      have h2 := ih (k + 1) (by omega) (i + 1) j (by omega) x y
      have h3 := ih (k + 1) (by omega) i (j + 1) (by omega) x y
      have h4 := ih (k + 2) (by omega) (i + 1) (j + 1) (by omega) x y
      rw [pow_succ', Module.End.mul_apply] at h2 h3 h4
      rw [pow_succ', Module.End.mul_apply] at h4
      simp only [hux, map_smul, map_add, LinearMap.smul_apply, LinearMap.add_apply, smul_eq_mul] at h1
      rw [h2, h3, h4] at h1
      refine (mul_right_mem_nonZeroDivisors_eq_zero_iff hc).mp ?_
      linear_combination h1
  exact LinearMap.ext₂ fun x y => by simpa using key (2 * N) 0 (by omega) 0 0 rfl x y

/-- The square of a unipotent endomorphism is unipotent. -/
theorem isNilpotent_map_sub_one {g : V →ₗ[R] V} (hg : IsNilpotent (g - 1)) :
    IsNilpotent (map g - 1 : Module.End R (SymSq R V)) := by
  have h1 : IsNilpotent (TensorProduct.map g g - 1 : Module.End R (V ⊗[R] V)) := by
    have e : (TensorProduct.map g g - 1 : Module.End R (V ⊗[R] V)) =
        TensorProduct.map (g - 1) g + TensorProduct.map 1 (g - 1) :=
      TensorProduct.ext' fun x y => by simp [sub_tmul, tmul_sub]
    obtain ⟨k, hk⟩ := hg
    have h2 := TensorProduct.map_pow (R := R) (g - 1) g k
    have h3 := TensorProduct.map_pow (R := R) (1 : Module.End R V) (g - 1) k
    rw [hk, TensorProduct.map_zero_left] at h2
    rw [hk, TensorProduct.map_zero_right] at h3
    rw [e]
    refine Commute.isNilpotent_add ?_ ⟨k, h2⟩ ⟨k, h3⟩
    rw [commute_iff_eq, ← TensorProduct.map_mul, ← TensorProduct.map_mul, one_mul, mul_one]
    congr 1
    noncomm_ring
  obtain ⟨k, hk⟩ := h1
  refine ⟨k, Submodule.linearMap_qext _ ?_⟩
  have h2 : ∀ k : ℕ, ((map g - 1 : Module.End R (SymSq R V)) ^ k) ∘ₗ (symRel R V).mkQ =
      (symRel R V).mkQ ∘ₗ ((TensorProduct.map g g - 1 : Module.End R (V ⊗[R] V)) ^ k) := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
      have h3 : (map g - 1 : Module.End R (SymSq R V)) ∘ₗ (symRel R V).mkQ =
          (symRel R V).mkQ ∘ₗ (TensorProduct.map g g - 1 : Module.End R (V ⊗[R] V)) :=
        TensorProduct.ext' fun x y => by
          change map g (mk x y) - mk x y = (symRel R V).mkQ (g x ⊗ₜ g y - x ⊗ₜ y)
          rw [map_mk, map_sub]; rfl
      rw [pow_succ, pow_succ, Module.End.mul_eq_comp, Module.End.mul_eq_comp, LinearMap.comp_assoc, h3,
        ← LinearMap.comp_assoc, ih, LinearMap.comp_assoc]
  rw [h2, hk, LinearMap.comp_zero, LinearMap.zero_comp]

/-- **A twist of the symmetric square has no invariant form.** Let `g` act on `V` by a unipotent endomorphism, and
let `χ` be a character for which `χ(g)² - 1` is a non-zero-divisor. Then `χ ⊗ Sym² V` has no nonzero invariant
bilinear form, symmetric or not. -/
theorem no_invariant_form_twist {G : Type*} [Monoid G] (ρ : Representation R G V) (χ : G →* R) {g : G}
    (hg : IsNilpotent (ρ g - 1)) (hχ : χ g * χ g - 1 ∈ nonZeroDivisors R)
    {B : SymSq R V →ₗ[R] SymSq R V →ₗ[R] R}
    (hB : ∀ g s t, B (χ g • rep ρ g s) (χ g • rep ρ g t) = B s t) : B = 0 :=
  eq_zero_of_unipotent_twist (isNilpotent_map_sub_one hg) hχ (hB g)

lemma fin_three_cases (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by
  obtain ⟨i, hi⟩ := i
  have : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases this with rfl | rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)

/-- The determinant form of a basis with three elements. -/
noncomputable def detThree {ι : Type*} (b : Module.Basis ι R W) (i j k : ι) (x y z : W) : R :=
  b.coord i x * (b.coord j y * b.coord k z - b.coord k y * b.coord j z) -
    b.coord i y * (b.coord j x * b.coord k z - b.coord k x * b.coord j z) +
    b.coord i z * (b.coord j x * b.coord k y - b.coord k x * b.coord j y)

/-- `det(x₀, x₁, x₂)` in coordinates. -/
lemma detThree_eq_det (b : Module.Basis (Fin 3) R W) (x : Fin 3 → W) :
    detThree b 0 1 2 (x 0) (x 1) (x 2) = b.det x := by
  have h01 : (0 : Fin 3) ≠ 1 := fun h => absurd (congrArg Fin.val h) (by norm_num)
  have h02 : (0 : Fin 3) ≠ 2 := fun h => absurd (congrArg Fin.val h) (by norm_num)
  have h12 : (1 : Fin 3) ≠ 2 := fun h => absurd (congrArg Fin.val h) (by norm_num)
  let f : W [⋀^Fin 3]→ₗ[R] R :=
    { toFun := fun x => detThree b 0 1 2 (x 0) (x 1) (x 2)
      map_update_add' := fun x i y z => by
        rcases fin_three_cases i with rfl | rfl | rfl <;>
          (simp only [detThree, Function.update_self, Function.update_of_ne h01, Function.update_of_ne h02,
            Function.update_of_ne h12, Function.update_of_ne h01.symm, Function.update_of_ne h02.symm,
            Function.update_of_ne h12.symm, map_add]; ring)
      map_update_smul' := fun x i c y => by
        rcases fin_three_cases i with rfl | rfl | rfl <;>
          (simp only [detThree, Function.update_self, Function.update_of_ne h01, Function.update_of_ne h02,
            Function.update_of_ne h12, Function.update_of_ne h01.symm, Function.update_of_ne h02.symm,
            Function.update_of_ne h12.symm, map_smul, smul_eq_mul]; ring)
      map_eq_zero_of_eq' := fun x i j h hij => by
        have h3 : ∀ y z, detThree b 0 1 2 y y z = 0 ∧ detThree b 0 1 2 y z y = 0 ∧
            detThree b 0 1 2 z y y = 0 := fun y z => by
          refine ⟨?_, ?_, ?_⟩ <;> (rw [detThree]; ring)
        match i, j, h, hij with
        | 0, 0, _, hij => exact absurd rfl hij
        | 1, 1, _, hij => exact absurd rfl hij
        | 2, 2, _, hij => exact absurd rfl hij
        | 0, 1, h, _ => rw [h]; exact (h3 _ _).1
        | 1, 0, h, _ => rw [h]; exact (h3 _ _).1
        | 0, 2, h, _ => rw [h]; exact (h3 _ _).2.1
        | 2, 0, h, _ => rw [h]; exact (h3 _ _).2.1
        | 1, 2, h, _ => rw [h]; exact (h3 _ _).2.2
        | 2, 1, h, _ => rw [h]; exact (h3 _ _).2.2 }
  have h := AlternatingMap.congr_fun (f.eq_smul_basis_det b) x
  have h1 : f b = 1 := by
    change detThree b 0 1 2 (b 0) (b 1) (b 2) = 1
    simp only [detThree, Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_eq_same,
      Finsupp.single_eq_of_ne h01, Finsupp.single_eq_of_ne h02, Finsupp.single_eq_of_ne h12,
      Finsupp.single_eq_of_ne h01.symm, Finsupp.single_eq_of_ne h02.symm, Finsupp.single_eq_of_ne h12.symm]
    ring
  rw [h1, one_smul] at h
  exact h

section Rank

variable (b : Module.Basis (Fin 2) R V)

/-- The product `x y` of two linear forms, as a form on the symmetric square. -/
def prodForm (f g : V →ₗ[R] R) : V →ₗ[R] V →ₗ[R] R := (LinearMap.mul R R).compl₁₂ f g

/-- The coordinates for the basis `e₀², e₀ e₁, e₁²`. -/
noncomputable def coords : SymSq R V →ₗ[R] (Fin 3 → R) :=
  LinearMap.pi fun i => if i = 0 then lift (prodForm (b.coord 0) (b.coord 0)) (fun _ _ => mul_comm _ _)
    else if i = 1 then lift (prodForm (b.coord 0) (b.coord 1) + prodForm (b.coord 1) (b.coord 0))
      (fun x y => by simp only [prodForm, LinearMap.add_apply, LinearMap.compl₁₂_apply, LinearMap.mul_apply']; ring)
    else lift (prodForm (b.coord 1) (b.coord 1)) (fun _ _ => mul_comm _ _)

lemma coords_zero (x y : V) : coords b (mk x y) 0 = b.coord 0 x * b.coord 0 y := by
  rw [coords, LinearMap.pi_apply, if_pos rfl]; rfl

lemma coords_one (x y : V) :
    coords b (mk x y) 1 = b.coord 0 x * b.coord 1 y + b.coord 1 x * b.coord 0 y := by
  rw [coords, LinearMap.pi_apply, if_neg fun h => absurd (congrArg Fin.val h) (by norm_num), if_pos rfl]
  rfl

lemma coords_two (x y : V) : coords b (mk x y) 2 = b.coord 1 x * b.coord 1 y := by
  rw [coords, LinearMap.pi_apply, if_neg fun h => absurd (congrArg Fin.val h) (by norm_num),
    if_neg fun h => absurd (congrArg Fin.val h) (by norm_num)]
  rfl

/-- The vector with given coordinates. -/
noncomputable def ofCoords : (Fin 3 → R) →ₗ[R] SymSq R V :=
  (LinearMap.proj 0).smulRight (mk (b 0) (b 0)) + (LinearMap.proj 1).smulRight (mk (b 0) (b 1)) +
    (LinearMap.proj 2).smulRight (mk (b 1) (b 1))

lemma ofCoords_apply (t : Fin 3 → R) :
    ofCoords b t = t 0 • mk (b 0) (b 0) + t 1 • mk (b 0) (b 1) + t 2 • mk (b 1) (b 1) := rfl

lemma coord_self (i : Fin 2) : b.coord i (b i) = 1 := by simp

lemma coord_01 : b.coord 0 (b 1) = 0 := by simp

lemma coord_10 : b.coord 1 (b 0) = 0 := by simp

/-- The basis `e₀², e₀ e₁, e₁²` of the symmetric square. -/
noncomputable def basisThree : Module.Basis (Fin 3) R (SymSq R V) :=
  .ofEquivFun <| LinearEquiv.ofLinear (coords b) (ofCoords b)
    (LinearMap.ext fun t => funext fun i => by
      rw [LinearMap.comp_apply, ofCoords_apply, map_add, map_add, map_smul, map_smul, map_smul]
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, LinearMap.id_apply]
      rcases fin_three_cases i with rfl | rfl | rfl
      · simp only [coords_zero, coord_self, coord_01]; ring
      · simp only [coords_one, coord_self, coord_01, coord_10]; ring
      · simp only [coords_two, coord_self, coord_10]; ring)
    (by
      refine Submodule.linearMap_qext _ (TensorProduct.ext (b.ext fun i => b.ext fun j => ?_))
      change ofCoords b (coords b (mk (b i) (b j))) = mk (b i) (b j)
      rw [ofCoords_apply, coords_zero, coords_one, coords_two]
      have h : ∀ i : Fin 2, i = 0 ∨ i = 1 := fun i => by omega
      rcases h i with rfl | rfl <;> rcases h j with rfl | rfl <;>
        simp only [coord_self, coord_01, coord_10, mul_one, mul_zero, one_smul, zero_smul, add_zero,
          zero_add]
      exact mk_comm _ _)

lemma basisThree_coord (i : Fin 3) (t : SymSq R V) : (basisThree b).coord i t = coords b t i := rfl

lemma basisThree_apply (i : Fin 3) : basisThree b i = ofCoords b (Pi.single i 1) := by
  rw [basisThree, Module.Basis.coe_ofEquivFun]; rfl

/-- **The determinant of the symmetric square** in rank `2`: `det (Sym² g) = (det g)³`. -/
theorem det_map (b : Module.Basis (Fin 2) R V) (g : V →ₗ[R] V) :
    LinearMap.det (map g) = LinearMap.det g ^ 3 := by
  have h01 : (0 : Fin 3) ≠ 1 := fun h => absurd (congrArg Fin.val h) (by norm_num)
  have h02 : (0 : Fin 3) ≠ 2 := fun h => absurd (congrArg Fin.val h) (by norm_num)
  have h12 : (1 : Fin 3) ≠ 2 := fun h => absurd (congrArg Fin.val h) (by norm_num)
  have e0 : basisThree b 0 = mk (b 0) (b 0) := by
    rw [basisThree_apply, ofCoords_apply, Pi.single_eq_same, Pi.single_eq_of_ne h01.symm,
      Pi.single_eq_of_ne h02.symm, one_smul, zero_smul, zero_smul, add_zero, add_zero]
  have e1 : basisThree b 1 = mk (b 0) (b 1) := by
    rw [basisThree_apply, ofCoords_apply, Pi.single_eq_same, Pi.single_eq_of_ne h01,
      Pi.single_eq_of_ne h12.symm, one_smul, zero_smul, zero_smul, add_zero, zero_add]
  have e2 : basisThree b 2 = mk (b 1) (b 1) := by
    rw [basisThree_apply, ofCoords_apply, Pi.single_eq_same, Pi.single_eq_of_ne h02,
      Pi.single_eq_of_ne h12, one_smul, zero_smul, zero_smul, zero_add, zero_add]
  have d3 := (basisThree b).det_comp (map g) (basisThree b)
  rw [Module.Basis.det_self, mul_one, ← detThree_eq_det] at d3
  have d2 := b.det_comp g b
  rw [Module.Basis.det_self, mul_one, ← detForm_eq_det, detForm_apply] at d2
  rw [← d3, ← d2]
  simp only [Function.comp_apply, e0, e1, e2, map_mk, detThree, basisThree_coord, coords_zero, coords_one,
    coords_two]
  ring

/-- **Twists of the symmetric square of an action through `SL(V)`**, `V` of rank `2`. Suppose that some `g` acts on
`V` by a unipotent endomorphism and that `χ(g)² - 1` is a non-zero-divisor. Then `χ ⊗ Sym² V` has no nonzero
invariant bilinear form, and its determinant is `χ³`. -/
theorem twist_rank_two (b : Module.Basis (Fin 2) R V) {G : Type*} [Monoid G] (ρ : Representation R G V)
    (hdet : ∀ g, LinearMap.det (ρ g) = 1) (χ : G →* R) {g : G} (hg : IsNilpotent (ρ g - 1))
    (hχ : χ g * χ g - 1 ∈ nonZeroDivisors R) :
    (∀ B : SymSq R V →ₗ[R] SymSq R V →ₗ[R] R,
      (∀ g s t, B (χ g • rep ρ g s) (χ g • rep ρ g t) = B s t) → B = 0) ∧
      ∀ g, LinearMap.det (χ g • rep ρ g) = χ g ^ 3 := by
  refine ⟨fun B hB => no_invariant_form_twist ρ χ hg hχ hB, fun g => ?_⟩
  have h : LinearMap.det (map (ρ g)) = 1 := by rw [det_map b, hdet, one_pow]
  nontriviality R
  haveI := Module.Free.of_basis (basisThree b)
  rw [LinearMap.det_smul, show rep ρ g = map (ρ g) from rfl, h, mul_one,
    Module.finrank_eq_card_basis (basisThree b), Fintype.card_fin]

end Rank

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
noncomputable def conjTraceless (g : V ≃ₗ[R] V) :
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
