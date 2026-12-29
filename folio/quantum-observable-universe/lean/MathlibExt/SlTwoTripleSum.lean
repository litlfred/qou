import MathlibExt.SlTwoTripleExists
import MathlibExt.ThreeSymmetricComplexify

/-!
# Two commuting `𝔰𝔩(2)`-triples in dimension 6

An `𝔰𝔩(2)`-triple in a complex Lie algebra `L` gives an injective map from `𝔰𝔬(3, ℂ)` to `L`
(`tripleMap`). If `L` has dimension 6 and has two triples that commute with each other, then `L` is
`𝔰𝔬(3, ℂ) ⊕ 𝔰𝔬(3, ℂ)` (`exists_equiv_of_triples`).

The last lemmas compute the trace of a map that is diagonal in a basis, and show that a sum of
coordinates vanishes on a Lie algebra spanned by its brackets.

## References

* J. E. Humphreys, *Introduction to Lie Algebras and Representation Theory*, §§4, 7, 8, 15.
-/

namespace MathlibExt.ThreeSymmetric

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open LieAlgebra LieModule Module So3 Complex

variable {L : Type*} [LieRing L] [LieAlgebra ℂ L]

/-- The vectors of an `𝔰𝔩(2)`-triple are linearly independent. -/
theorem triple_indep {h e f : L} (t : IsSl2Triple h e f) {α β γ : ℂ}
    (H : α • e + β • f + γ • h = 0) : α = 0 ∧ β = 0 ∧ γ = 0 := by
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have h1 := congrArg (fun x => ⁅h, x⁆) H
  have h2 := congrArg (fun x => ⁅h, ⁅h, x⁆⁆) H
  simp only [lie_add, lie_smul, he, hf, lie_self, lie_zero, lie_neg] at h1 h2
  have a : α • e = 0 := by linear_combination (norm := module) (1 / 4 : ℂ) • h1 + (1 / 8 : ℂ) • h2
  have b : β • f = 0 := by linear_combination (norm := module) (-1 / 4 : ℂ) • h1 + (1 / 8 : ℂ) • h2
  refine ⟨(smul_eq_zero.1 a).resolve_right t.e_ne_zero,
    (smul_eq_zero.1 b).resolve_right t.f_ne_zero, ?_⟩
  rw [a, b, zero_add, zero_add] at H
  exact (smul_eq_zero.1 H).resolve_right t.h_ne_zero

/-- The homomorphism from `𝔰𝔬(3, ℂ)` that belongs to a triple. -/
noncomputable def tripleMap (h e f : L) : So3 ℂ →ₗ[ℂ] L where
  toFun x := (x 0 / 2) • (e - f) - (x 1 * I / 2) • (e + f) - (x 2 * I / 2) • h
  map_add' x y := by
    change ((x 0 + y 0) / 2) • (e - f) - ((x 1 + y 1) * I / 2) • (e + f) -
      ((x 2 + y 2) * I / 2) • h = _
    module
  map_smul' c x := by
    change ((c * x 0) / 2) • (e - f) - ((c * x 1) * I / 2) • (e + f) -
      ((c * x 2) * I / 2) • h = _
    simp only [RingHom.id_apply]
    module

/-- The formula of `tripleMap`. -/
theorem tripleMap_apply (h e f : L) (x : So3 ℂ) : tripleMap h e f x =
    (x 0 / 2) • (e - f) - (x 1 * I / 2) • (e + f) - (x 2 * I / 2) • h := rfl

/-- `tripleMap` is a map of Lie algebras. -/
theorem tripleMap_lie {h e f : L} (t : IsSl2Triple h e f) (x y : So3 ℂ) :
    tripleMap h e f ⁅x, y⁆ = ⁅tripleMap h e f x, tripleMap h e f y⁆ := by
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have eh : ⁅e, h⁆ = -((2 : ℂ) • e) := by rw [← lie_skew, he]
  have fh : ⁅f, h⁆ = (2 : ℂ) • f := by rw [← lie_skew, hf, neg_neg]
  have fe : ⁅f, e⁆ = -h := by rw [← lie_skew, ef]
  have I2 : I * I = -1 := I_mul_I
  simp only [tripleMap_apply, sub_lie, lie_sub, add_lie, lie_add, smul_lie, lie_smul, lie_self,
    he, hf, ef, eh, fh, fe]
  change ((x 1 * y 2 - x 2 * y 1) / 2) • (e - f) - ((x 2 * y 0 - x 0 * y 2) * I / 2) • (e + f) -
    ((x 0 * y 1 - x 1 * y 0) * I / 2) • h = _
  match_scalars
  · linear_combination ((x 1 * y 2 - x 2 * y 1) / 2) * I2
  · linear_combination (-(x 1 * y 2 - x 2 * y 1) / 2) * I2
  · ring

/-- `tripleMap` is injective. -/
theorem tripleMap_injective {h e f : L} (t : IsSl2Triple h e f) {x : So3 ℂ}
    (hx : tripleMap h e f x = 0) : x = 0 := by
  rw [tripleMap_apply] at hx
  obtain ⟨a, b, c⟩ := triple_indep t (α := x 0 / 2 - x 1 * I / 2) (β := -(x 0 / 2) - x 1 * I / 2)
    (γ := -(x 2 * I / 2)) (by rw [← hx]; module)
  have x0 : x 0 = 0 := by linear_combination a - b
  have x1 : x 1 = 0 := (mul_eq_zero.1 (by linear_combination -a - b : x 1 * I = 0)).resolve_right
    I_ne_zero
  have x2 : x 2 = 0 := (mul_eq_zero.1 (by linear_combination -2 * c : x 2 * I = 0)).resolve_right
    I_ne_zero
  funext i
  fin_cases i <;> assumption

/-- **Two commuting triples in a Lie algebra of dimension 6** give an isomorphism with
`𝔰𝔬(3, ℂ) ⊕ 𝔰𝔬(3, ℂ)`. -/
theorem exists_equiv_of_triples [Module.Finite ℂ L] (h6 : finrank ℂ L = 6) {h e f h' e' f' : L}
    (t : IsSl2Triple h e f) (t' : IsSl2Triple h' e' f') (c1 : ⁅e, e'⁆ = 0) (c2 : ⁅e, f'⁆ = 0)
    (c3 : ⁅f, e'⁆ = 0) (c4 : ⁅f, f'⁆ = 0) :
    ∃ φ : L ≃ₗ[ℂ] So3 ℂ × So3 ℂ, ∀ x y, φ ⁅x, y⁆ = prodLie ℂ (φ x) (φ y) := by
  have c5 : ⁅h, e'⁆ = 0 := by rw [← t.lie_e_f, lie_lie, c3, c1, lie_zero, lie_zero, sub_zero]
  have c6 : ⁅h, f'⁆ = 0 := by rw [← t.lie_e_f, lie_lie, c4, c2, lie_zero, lie_zero, sub_zero]
  have c7 : ∀ x : L, ⁅x, e'⁆ = 0 → ⁅x, f'⁆ = 0 → ⁅x, h'⁆ = 0 := fun x a b => by
    rw [← t'.lie_e_f, leibniz_lie, a, b, zero_lie, lie_zero, add_zero]
  have com : ∀ x y, ⁅tripleMap h e f x, tripleMap h' e' f' y⁆ = 0 := fun x y => by
    simp only [tripleMap_apply, sub_lie, lie_sub, add_lie, lie_add, smul_lie, lie_smul, c1, c2, c3,
      c4, c5, c6, c7 e c1 c2, c7 f c3 c4, c7 h c5 c6, smul_zero, add_zero, sub_zero]
  let Ψ : So3 ℂ × So3 ℂ →ₗ[ℂ] L := (tripleMap h e f).coprod (tripleMap h' e' f')
  have hΨ : ∀ X, Ψ X = tripleMap h e f X.1 + tripleMap h' e' f' X.2 :=
    fun X => LinearMap.coprod_apply _ _ _
  have mul : ∀ X Y, Ψ (prodLie ℂ X Y) = ⁅Ψ X, Ψ Y⁆ := fun X Y => by
    rw [hΨ, hΨ, hΨ, prodLie_apply, tripleMap_lie t, tripleMap_lie t', add_lie, lie_add, lie_add,
      com, ← lie_skew (tripleMap h' e' f' X.2) (tripleMap h e f Y.1), com]
    simp
  have inj : Function.Injective Ψ := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro X hX
    rw [hΨ] at hX
    have k1 : tripleMap h e f X.1 = -tripleMap h' e' f' X.2 := eq_neg_of_add_eq_zero_left hX
    have k2 : X.1 = 0 := by
      have k3 : ∀ y, ⁅y, X.1⁆ = 0 := fun y => tripleMap_injective t (by
        rw [tripleMap_lie t, k1, lie_neg, com, neg_zero])
      funext i
      have a := k3 (So3.e ℂ 0)
      have b := k3 (So3.e ℂ 1)
      have a1 := congrFun a 1
      have a2 := congrFun a 2
      have b2 := congrFun b 2
      simp only [So3.lie_apply, So3.e] at a1 a2 b2
      have x2 : X.1 2 = 0 := neg_eq_zero.1 (Eq.trans (by simp) a1)
      have x1 : X.1 1 = 0 := by have h := a2; simp at h; exact h
      have x0 : X.1 0 = 0 := neg_eq_zero.1 (Eq.trans (by simp) b2)
      fin_cases i <;> assumption
    rw [k2, map_zero, zero_add] at hX
    exact Prod.ext k2 (tripleMap_injective t' hX)
  have hf : Module.Finite ℂ (So3 ℂ) := inferInstanceAs (Module.Finite ℂ (Fin 3 → ℂ))
  have d : finrank ℂ (So3 ℂ × So3 ℂ) = finrank ℂ L := by
    have : finrank ℂ (So3 ℂ) = 3 := by
      change finrank ℂ (Fin 3 → ℂ) = 3
      rw [finrank_fin_fun]
    have hfr : Module.Free ℂ (So3 ℂ) := inferInstanceAs (Module.Free ℂ (Fin 3 → ℂ))
    rw [h6, finrank_prod, this]
  let φ := LinearEquiv.ofBijective Ψ
    ⟨inj, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank d).1 inj⟩
  refine ⟨φ.symm, fun x y => ?_⟩
  rw [LinearEquiv.symm_apply_eq]
  change _ = Ψ _
  rw [mul]
  change _ = ⁅φ (φ.symm x), φ (φ.symm y)⁆
  rw [φ.apply_symm_apply, φ.apply_symm_apply]

/-- The trace of a diagonal map. -/
theorem trace_diag {ι V : Type*} [Fintype ι] [AddCommGroup V] [Module ℂ V] (b : Basis ι ℂ V)
    {w : ι → ℂ} {D : Module.End ℂ V} (hb : ∀ i, D (b i) = w i • b i) :
    LinearMap.trace ℂ V D = ∑ i, w i := by
  rw [trace_eq_sum_coord b]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [hb, map_smul, Finsupp.smul_apply, b.repr_self, Finsupp.single_eq_same, smul_eq_mul, mul_one]

/-- If the derivations of a Lie algebra have trace zero, then a map that is a derivation on a basis
has trace zero. -/
theorem sum_repr_eq_zero {ι : Type*} [Fintype ι] (b : Basis ι ℂ L) (d : ι → L)
    (hD : ∀ D : Module.End ℂ L, (∀ x y, D ⁅x, y⁆ = ⁅D x, y⁆ + ⁅x, D y⁆) → LinearMap.trace ℂ L D = 0)
    (H : ∀ D : Module.End ℂ L, (∀ i, D (b i) = d i) →
      ∀ i j, D ⁅b i, b j⁆ = ⁅d i, b j⁆ + ⁅b i, d j⁆) : ∑ i, b.repr (d i) i = 0 := by
  let D : Module.End ℂ L := b.constr ℂ d
  have hb : ∀ i, D (b i) = d i := fun i => b.constr_basis ℂ _ i
  rw [← hD D fun x y => ?_]
  · rw [trace_eq_sum_coord b]
    exact Finset.sum_congr rfl fun i _ => by rw [hb]
  · have e : (LieModule.toEnd ℂ L L).toLinearMap.compr₂ D =
        (LieModule.toEnd ℂ L L).toLinearMap ∘ₗ D + (LieModule.toEnd ℂ L L).toLinearMap.compl₂ D :=
      b.ext fun i => b.ext fun j => by
        change D ⁅b i, b j⁆ = ⁅D (b i), b j⁆ + ⁅b i, D (b j)⁆
        rw [H D hb, hb, hb]
    exact LinearMap.congr_fun₂ e x y

/-- An eigenvector has coefficient zero at the basis vectors with another eigenvalue. -/
theorem repr_eq_zero_of_eigen {ι V : Type*} [Fintype ι] [AddCommGroup V] [Module ℂ V]
    (b : Basis ι ℂ V) {w : ι → ℂ} {D : Module.End ℂ V} (hb : ∀ i, D (b i) = w i • b i) {x : V}
    {c : ℂ} (hx : D x = c • x) {i : ι} (hi : w i ≠ c) : b.repr x i = 0 := by
  have e : ∑ k, b.repr x k • (w k - c) • b k = 0 := by
    have : D (∑ k, b.repr x k • b k) = c • ∑ k, b.repr x k • b k := by rw [b.sum_repr, hx]
    rw [map_sum, Finset.smul_sum, ← sub_eq_zero, ← Finset.sum_sub_distrib] at this
    rw [← this]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [map_smul, hb]; module
  have := Fintype.linearIndependent_iff.1 b.linearIndependent (fun k => b.repr x k * (w k - c))
    (by rw [← e]; exact Finset.sum_congr rfl fun k _ => (smul_smul _ _ _).symm) i
  exact (mul_eq_zero.1 this).resolve_right (sub_ne_zero.2 hi)

end MathlibExt.ThreeSymmetric
