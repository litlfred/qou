import MathlibExt.SL2UnitaryIrreducible
import MathlibExt.VacuumAlgebra
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.Algebra.MvPolynomial.Funext

/-!
# The fundamental object of `SU(2)`

Over a commutative ring `R` let `V = R²` with basis `e₊ = e 0`, `e₋ = e 1`, let `ε` be the
determinant pairing and `η(1) = e₋ ⊗ e₊ − e₊ ⊗ e₋` its adjoint coform. A `2 × 2` array of scalars
`(a, b; c, d)` acts on `V` by `act`. `fundamental_object_every_item`:

* the four values of `ε`, and `ε(gu ⊗ gv) = (ad − bc) ε(u ⊗ v)` for every array `g`. So `ε` is
  invariant under `g` exactly when `ad − bc = 1`;
* both snake identities, on every vector;
* the vacuum algebra `T(V)/(η(1))` is `R[x, y]`, with `e₊ ↦ x`, `e₋ ↦ y`; its relation is `yx = xy`;
* the image of the tensors of degree `k` is the space of forms of degree `k`, free with the
  `k + 1` monomials `x^{k−i} y^i` as a basis;
* `g` acts on it by the substitution that extends its action on `V`; over `ℂ` a subspace of the forms
  of degree `k` that is stable under `SU(2)` is zero or everything;
* the algebra is Noetherian when `R` is.

Everything but the irreducibility, which is about `ℂ`, holds over every commutative ring.
No measured value enters.

-- Ref: [hilbert1890] D. Hilbert, "Ueber die Theorie der algebraischen Formen", Math. Ann. 36 (1890)
-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-/

set_option autoImplicit false

namespace QOU.BraidKnot.FundamentalObjectSU2

open scoped TensorProduct
open MathlibExt.VacuumAlgebra

variable {R : Type*} [CommRing R]

/-- The determinant pairing `ε(u ⊗ v) = u₀ v₁ − u₁ v₀`. -/
noncomputable def vol : (Fin 2 → R) ⊗[R] (Fin 2 → R) →ₗ[R] R :=
  TensorProduct.lift (LinearMap.mk₂ R (fun u v => u 0 * v 1 - u 1 * v 0)
    (fun u u' v => by simp only [Pi.add_apply]; ring)
    (fun c u v => by simp only [Pi.smul_apply, smul_eq_mul]; ring)
    (fun u v v' => by simp only [Pi.add_apply]; ring)
    (fun c u v => by simp only [Pi.smul_apply, smul_eq_mul]; ring))

@[simp] theorem vol_tmul (u v : Fin 2 → R) : vol (u ⊗ₜ[R] v) = u 0 * v 1 - u 1 * v 0 := rfl

/-- The action of the array with rows `(a, b)` and `(c, d)` on `R²`. -/
def act (a b c d : R) : (Fin 2 → R) →ₗ[R] (Fin 2 → R) where
  toFun v := ![a * v 0 + b * v 1, c * v 0 + d * v 1]
  map_add' u v := by ext i; fin_cases i <;> simp <;> ring
  map_smul' r v := by ext i; fin_cases i <;> simp <;> ring

/-- The substitution `x ↦ a x + c y`, `y ↦ b x + d y` on polynomials. -/
noncomputable def sub (a b c d : R) : MvPolynomial (Fin 2) R →ₐ[R] MvPolynomial (Fin 2) R :=
  MvPolynomial.aeval ![MvPolynomial.C a * MvPolynomial.X 0 + MvPolynomial.C c * MvPolynomial.X 1,
    MvPolynomial.C b * MvPolynomial.X 0 + MvPolynomial.C d * MvPolynomial.X 1]

/-- A vector as a linear form. -/
noncomputable def lin : (Fin 2 → R) →ₗ[R] MvPolynomial (Fin 2) R :=
  (LinearMap.proj 0).smulRight (MvPolynomial.X 0) + (LinearMap.proj 1).smulRight (MvPolynomial.X 1)

theorem lin_apply (v : Fin 2 → R) :
    lin v = v 0 • MvPolynomial.X 0 + v 1 • MvPolynomial.X 1 := rfl

theorem sub_lin (a b c d : R) (v : Fin 2 → R) : sub a b c d (lin v) = lin (act a b c d v) := by
  simp only [lin_apply, sub, act, map_add, map_smul, MvPolynomial.aeval_X,
    LinearMap.coe_mk, AddHom.coe_mk, Matrix.cons_val_zero, Matrix.cons_val_one]
  simp only [MvPolynomial.smul_eq_C_mul, map_add, map_mul]
  ring

/-- The vacuum algebra maps to the polynomials. -/
noncomputable def toPoly : Vac R (detCoform R) →ₐ[R] MvPolynomial (Fin 2) R :=
  RingQuot.liftAlgHom R ⟨TensorAlgebra.lift R lin, by
    rintro _ _ ⟨⟩
    have h : relator R (detCoform R) = TensorAlgebra.ι R (e R 1) * TensorAlgebra.ι R (e R 0) -
        TensorAlgebra.ι R (e R 0) * TensorAlgebra.ι R (e R 1) := by
      rw [detCoform, relator, map_sub]; rfl
    simp only [h, map_sub, map_mul, TensorAlgebra.lift_ι_apply, map_zero]
    ring⟩

theorem toPoly_mk (t : TensorAlgebra R (Fin 2 → R)) :
    toPoly (mk R (detCoform R) t) = TensorAlgebra.lift R lin t := by
  simp [toPoly, mk]

theorem toPoly_ι (v : Fin 2 → R) :
    toPoly (mk R (detCoform R) (TensorAlgebra.ι R v)) = lin v := by
  rw [toPoly_mk, TensorAlgebra.lift_ι_apply]

set_option backward.isDefEq.respectTransparency false in
/-- The polynomials map to the vacuum algebra. -/
noncomputable def ofPoly : MvPolynomial (Fin 2) R →ₐ[R] Vac R (detCoform R) :=
  letI := vacDetCommRing R
  MvPolynomial.aeval fun i : Fin 2 => mk R (detCoform R) (TensorAlgebra.ι R (e R i))

set_option backward.isDefEq.respectTransparency false in
theorem ofPoly_X (i : Fin 2) :
    ofPoly (MvPolynomial.X i) = mk R (detCoform R) (TensorAlgebra.ι R (e R i)) := by
  letI := vacDetCommRing R
  exact MvPolynomial.aeval_X _ i

/-- **The vacuum algebra is `R[x, y]`.** -/
noncomputable def vacEquiv : Vac R (detCoform R) ≃ₐ[R] MvPolynomial (Fin 2) R :=
  AlgEquiv.ofAlgHom toPoly ofPoly
    (MvPolynomial.algHom_ext fun i => by
      rw [AlgHom.comp_apply, ofPoly_X, toPoly_ι, lin_apply]
      fin_cases i <;> simp [e])
    (by
      apply RingQuot.ringQuot_ext'
      apply TensorAlgebra.hom_ext
      ext i
      simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, AlgHom.comp_apply, LinearMap.single_apply]
      erw [toPoly_ι]
      rw [lin_apply, map_add, map_smul, map_smul, ofPoly_X, ofPoly_X]
      fin_cases i <;> simp [e])

/-- The forms of degree `k` in terms of coefficients. -/
noncomputable def coeffs (k : ℕ) : (Fin (k + 1) → R) →ₗ[R] MvPolynomial (Fin 2) R :=
  Fintype.linearCombination R fun i : Fin (k + 1) =>
    MvPolynomial.X 0 ^ (k - i.val) * MvPolynomial.X 1 ^ i.val

/-- The exponent `(k − i, i)`. -/
noncomputable def expo (k i : ℕ) : Fin 2 →₀ ℕ := Finsupp.single 0 (k - i) + Finsupp.single 1 i

theorem mono_eq (k i : ℕ) : (MvPolynomial.X 0 ^ (k - i) * MvPolynomial.X 1 ^ i : MvPolynomial (Fin 2) R)
    = MvPolynomial.monomial (expo k i) 1 := by
  rw [MvPolynomial.X_pow_eq_monomial, MvPolynomial.X_pow_eq_monomial, MvPolynomial.monomial_mul, one_mul]; rfl

theorem expo_one (k i : ℕ) : expo k i 1 = i := by simp [expo]
theorem expo_zero (k i : ℕ) : expo k i 0 = k - i := by simp [expo]

theorem coeffs_apply (k : ℕ) (c : Fin (k + 1) → R) :
    coeffs k c = ∑ i : Fin (k + 1), c i • (MvPolynomial.X 0 ^ (k - i.val) * MvPolynomial.X 1 ^ i.val) := by
  simp [coeffs, Fintype.linearCombination_apply]

theorem coeffs_injective (k : ℕ) : Function.Injective (coeffs (R := R) k) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro c hc
  funext j
  have h := congrArg (fun p : MvPolynomial (Fin 2) R => p.coeff (expo k j)) hc
  rw [coeffs_apply, MvPolynomial.coeff_sum, Finset.sum_eq_single j] at h
  · simpa [mono_eq, MvPolynomial.coeff_smul] using h
  · intro i _ hij
    rw [mono_eq, MvPolynomial.coeff_smul, MvPolynomial.coeff_monomial, if_neg, smul_zero]
    intro h'
    exact hij (Fin.ext (by simpa [expo_one] using DFunLike.congr_fun h' 1))
  · simp

theorem coeffs_range (k : ℕ) :
    LinearMap.range (coeffs (R := R) k) = MvPolynomial.homogeneousSubmodule (Fin 2) R k := by
  apply le_antisymm
  · rintro _ ⟨c, rfl⟩
    rw [coeffs_apply]
    refine Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ ?_
    rw [mono_eq, MvPolynomial.mem_homogeneousSubmodule]
    apply MvPolynomial.isHomogeneous_monomial
    have := i.2
    rw [Finsupp.degree_eq_sum, Fin.sum_univ_two, expo_zero, expo_one]; omega
  · intro P hP
    rw [MvPolynomial.mem_homogeneousSubmodule] at hP
    rw [P.as_sum]
    refine Submodule.sum_mem _ fun m hm => ?_
    have hd := hP (MvPolynomial.mem_support_iff.1 hm)
    rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (by simp), Fin.sum_univ_two] at hd
    simp only [Pi.one_apply, smul_eq_mul, mul_one] at hd
    refine ⟨Pi.single ⟨m 1, by omega⟩ (P.coeff m), ?_⟩
    have hm' : expo k (m 1) = m := by
      ext i; fin_cases i
      · change expo k (m 1) 0 = m 0; rw [expo_zero]; omega
      · exact expo_one _ _
    rw [coeffs_apply, Finset.sum_eq_single ⟨m 1, by omega⟩ (fun j _ hj => by rw [Pi.single_eq_of_ne hj, zero_smul])
      (by simp), Pi.single_eq_same, mono_eq, hm', MvPolynomial.smul_monomial, smul_eq_mul, mul_one]

theorem lin_range : LinearMap.range (lin (R := R)) = MvPolynomial.homogeneousSubmodule (Fin 2) R 1 := by
  rw [← coeffs_range]
  apply le_antisymm
  · rintro _ ⟨v, rfl⟩
    exact ⟨v, by rw [coeffs_apply, lin_apply, Fin.sum_univ_two]; simp⟩
  · rintro _ ⟨v, rfl⟩
    exact ⟨v, by rw [coeffs_apply, lin_apply, Fin.sum_univ_two]; simp⟩

/-- The forms of degree `k` are the image of the tensors of degree `k`. -/
theorem degree_piece (k : ℕ) :
    ((LinearMap.range (TensorAlgebra.ι R (M := Fin 2 → R)) ^ k).map (mk R (detCoform R)).toLinearMap).map
      (vacEquiv (R := R)).toLinearMap = MvPolynomial.homogeneousSubmodule (Fin 2) R k := by
  have h : (vacEquiv (R := R)).toLinearMap ∘ₗ (mk R (detCoform R)).toLinearMap =
      (TensorAlgebra.lift R lin).toLinearMap := LinearMap.ext fun t => toPoly_mk t
  rw [← Submodule.map_comp, h, Submodule.map_pow, ← LinearMap.range_comp]
  have h2 : (TensorAlgebra.lift R (lin (R := R))).toLinearMap ∘ₗ TensorAlgebra.ι R = lin :=
    LinearMap.ext fun v => TensorAlgebra.lift_ι_apply _ v
  rw [h2]
  apply le_antisymm
  · rw [lin_range]
    induction k with
    | zero =>
      rw [pow_zero, Submodule.one_eq_range]
      rintro _ ⟨r, rfl⟩
      exact MvPolynomial.isHomogeneous_C _ r
    | succ k ih =>
      rw [pow_succ]
      exact (mul_le_mul' ih le_rfl).trans (MvPolynomial.homogeneousSubmodule_mul k 1)
  · rw [← coeffs_range]
    rintro _ ⟨c, rfl⟩
    rw [coeffs_apply]
    refine Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ ?_
    have h0 : (MvPolynomial.X 0 : MvPolynomial (Fin 2) R) ∈ LinearMap.range lin := ⟨![1, 0], by simp [lin_apply]⟩
    have h1 : (MvPolynomial.X 1 : MvPolynomial (Fin 2) R) ∈ LinearMap.range lin := ⟨![0, 1], by simp [lin_apply]⟩
    have := Submodule.mul_mem_mul (Submodule.pow_mem_pow _ h0 (k - i.val)) (Submodule.pow_mem_pow _ h1 i.val)
    rwa [← pow_add, Nat.sub_add_cancel (Nat.lt_succ_iff.1 i.2)] at this

/-- The coefficients of `coeffs k` rescaled by the binomial numbers, as in `SL2.form`. -/
noncomputable def binom (k : ℕ) : (Fin (k + 1) → ℂ) →ₗ[ℂ] (Fin (k + 1) → ℂ) :=
  LinearMap.pi fun i => (k.choose i : ℂ) • LinearMap.proj i

theorem eval_binom (k : ℕ) (c : Fin (k + 1) → ℂ) (z : Fin 2 → ℂ) :
    MvPolynomial.eval z (coeffs k (binom k c)) = SL2.form k c (z 0, z 1) := by
  rw [coeffs_apply, map_sum, SL2.form_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [MvPolynomial.smul_eval, map_mul, map_pow, MvPolynomial.eval_X, binom, LinearMap.pi_apply,
    LinearMap.smul_apply, LinearMap.proj_apply, smul_eq_mul]
  ring

theorem eval_sub (a b c d : R) (P : MvPolynomial (Fin 2) R) (z : Fin 2 → R) :
    MvPolynomial.eval z (sub a b c d P) =
      MvPolynomial.eval ![a * z 0 + c * z 1, b * z 0 + d * z 1] P := by
  have h : ((MvPolynomial.aeval z : MvPolynomial (Fin 2) R →ₐ[R] R).comp (sub a b c d)) =
      MvPolynomial.aeval ![a * z 0 + c * z 1, b * z 0 + d * z 1] :=
    MvPolynomial.algHom_ext fun i => by
      rw [AlgHom.comp_apply, sub, MvPolynomial.aeval_X, MvPolynomial.aeval_X]
      fin_cases i <;> simp
  have h' := DFunLike.congr_fun h P
  simpa [MvPolynomial.coe_aeval_eq_eval] using h'

/-- **The forms of degree `k` are irreducible under `SU(2)`.** -/
theorem irreducible (k : ℕ) (p : Submodule ℂ (MvPolynomial (Fin 2) ℂ))
    (hk : p ≤ MvPolynomial.homogeneousSubmodule (Fin 2) ℂ k)
    (hp : ∀ a b : ℂ, a * star a + b * star b = 1 → ∀ P ∈ p, sub a b (-star b) (star a) P ∈ p) :
    p = ⊥ ∨ p = MvPolynomial.homogeneousSubmodule (Fin 2) ℂ k := by
  have hch : ∀ i : Fin (k + 1), (k.choose i : ℂ) ≠ 0 := fun i =>
    Nat.cast_ne_zero.2 (Nat.choose_pos (Nat.lt_succ_iff.1 i.2)).ne'
  have hsurj : ∀ P ∈ MvPolynomial.homogeneousSubmodule (Fin 2) ℂ k, ∃ c, coeffs k (binom k c) = P := by
    intro P hP
    rw [← coeffs_range] at hP
    obtain ⟨c, rfl⟩ := hP
    refine ⟨fun i => (k.choose i : ℂ)⁻¹ * c i, congrArg _ (funext fun i => ?_)⟩
    change (k.choose i : ℂ) * ((k.choose i : ℂ)⁻¹ * c i) = c i
    rw [← mul_assoc, mul_inv_cancel₀ (hch i), one_mul]
  have main := SL2.eq_bot_or_top_of_unitary_surj (SL2.unitary ℂ).subtype (fun g hg => ⟨⟨g, hg⟩, rfl⟩)
    (p.comap (coeffs k ∘ₗ binom k)) (by
      rintro ⟨g, hd, hc⟩ v hv
      have hdet : g.a * star g.a + g.b * star g.b = 1 := by
        have := g.det; rw [hd, hc] at this; linear_combination this
      have := hp g.a g.b hdet _ hv
      rw [Submodule.mem_comap]
      convert this using 1
      refine MvPolynomial.funext fun z => ?_
      rw [eval_sub]
      simp only [LinearMap.comp_apply]
      rw [eval_binom, eval_binom]
      refine (congrFun (SL2.form_repV k g v) (z 0, z 1)).trans ?_
      rw [SL2.subst_apply, hc, hd]
      rfl)
  rcases main with h | h
  · refine Or.inl (p.eq_bot_iff.2 fun P hP => ?_)
    obtain ⟨c, rfl⟩ := hsurj P (hk hP)
    have : c ∈ p.comap (coeffs k ∘ₗ binom k) := hP
    rw [h, Submodule.mem_bot] at this
    rw [this, map_zero, map_zero]
  · refine Or.inr (le_antisymm hk fun P hP => ?_)
    obtain ⟨c, rfl⟩ := hsurj P hP
    have : c ∈ p.comap (coeffs k ∘ₗ binom k) := by rw [h]; trivial
    exact this

theorem snake_left (v : Fin 2 → R) :
    TensorProduct.lid R _ (vol.rTensor _ ((TensorProduct.assoc R _ _ _).symm (v ⊗ₜ[R] detCoform R))) = v := by
  let S : (Fin 2 → R) ⊗[R] ((Fin 2 → R) ⊗[R] (Fin 2 → R)) →ₗ[R] (Fin 2 → R) :=
    (TensorProduct.lid R _).toLinearMap ∘ₗ vol.rTensor _ ∘ₗ (TensorProduct.assoc R _ _ _).symm.toLinearMap
  have h : S (v ⊗ₜ[R] detCoform R) = vol (v ⊗ₜ[R] e R 1) • e R 0 - vol (v ⊗ₜ[R] e R 0) • e R 1 :=
    (congrArg S (TensorProduct.tmul_sub v _ _)).trans (LinearMap.map_sub S _ _)
  refine h.trans ?_
  ext i; fin_cases i <;> simp [e]

theorem snake_right (v : Fin 2 → R) :
    TensorProduct.rid R _ (vol.lTensor _ (TensorProduct.assoc R _ _ _ (detCoform R ⊗ₜ[R] v))) = v := by
  let S : ((Fin 2 → R) ⊗[R] (Fin 2 → R)) ⊗[R] (Fin 2 → R) →ₗ[R] (Fin 2 → R) :=
    (TensorProduct.rid R _).toLinearMap ∘ₗ vol.lTensor _ ∘ₗ (TensorProduct.assoc R _ _ _).toLinearMap
  let T : (Fin 2 → R) ⊗[R] (Fin 2 → R) →ₗ[R] (Fin 2 → R) := S ∘ₗ (TensorProduct.mk R _ _).flip v
  have h2 : ∀ a b : Fin 2 → R, T (a ⊗ₜ[R] b) = vol (b ⊗ₜ[R] v) • a := fun a b =>
    TensorProduct.rid_tmul (R := R) a (vol (b ⊗ₜ[R] v))
  have h : T (detCoform R) = vol (e R 0 ⊗ₜ[R] v) • e R 1 - vol (e R 1 ⊗ₜ[R] v) • e R 0 := by
    rw [detCoform, map_sub T, h2, h2]
  refine h.trans ?_
  ext i; fin_cases i <;> simp [e]

/-- **The fundamental object of `SU(2)`, every item.** -/
theorem fundamental_object_every_item.{u} :
    (∀ (R : Type u) [CommRing R],
      -- the values of `ε`
      (vol (e R 0 ⊗ₜ[R] e R 1) = 1 ∧ vol (e R 1 ⊗ₜ[R] e R 0) = -1 ∧
        vol (e R 0 ⊗ₜ[R] e R 0) = 0 ∧ vol (e R 1 ⊗ₜ[R] e R 1) = 0) ∧
      -- the determinant factor, and invariance exactly at determinant one
      (∀ (a b c d : R), (∀ u v, vol (act a b c d u ⊗ₜ[R] act a b c d v) = (a * d - b * c) * vol (u ⊗ₜ[R] v)) ∧
        ((∀ u v, vol (act a b c d u ⊗ₜ[R] act a b c d v) = vol (u ⊗ₜ[R] v)) ↔ a * d - b * c = 1)) ∧
      -- the coform and the two snake identities
      detCoform R = e R 1 ⊗ₜ[R] e R 0 - e R 0 ⊗ₜ[R] e R 1 ∧
      (∀ v : Fin 2 → R, TensorProduct.lid R _ (vol.rTensor _ ((TensorProduct.assoc R _ _ _).symm
          (v ⊗ₜ[R] detCoform R))) = v) ∧
      (∀ v : Fin 2 → R, TensorProduct.rid R _ (vol.lTensor _ (TensorProduct.assoc R _ _ _
          (detCoform R ⊗ₜ[R] v))) = v) ∧
      -- the vacuum algebra is the polynomial ring
      (∃ Φ : Vac R (detCoform R) ≃ₐ[R] MvPolynomial (Fin 2) R,
        (∀ v, Φ (mk R _ (TensorAlgebra.ι R v)) = v 0 • MvPolynomial.X 0 + v 1 • MvPolynomial.X 1) ∧
        (∀ k, ((LinearMap.range (TensorAlgebra.ι R (M := Fin 2 → R)) ^ k).map
            (mk R (detCoform R)).toLinearMap).map Φ.toLinearMap =
              MvPolynomial.homogeneousSubmodule (Fin 2) R k) ∧
        (∀ a b c d v, sub a b c d (Φ (mk R _ (TensorAlgebra.ι R v))) =
          Φ (mk R _ (TensorAlgebra.ι R (act a b c d v))))) ∧
      mk R (detCoform R) (TensorAlgebra.ι R (e R 1)) * mk R (detCoform R) (TensorAlgebra.ι R (e R 0)) =
        mk R (detCoform R) (TensorAlgebra.ι R (e R 0)) * mk R (detCoform R) (TensorAlgebra.ι R (e R 1)) ∧
      -- the `k + 1` monomials are a basis of the forms of degree `k`
      (∀ k, Function.Injective (coeffs (R := R) k) ∧
        LinearMap.range (coeffs (R := R) k) = MvPolynomial.homogeneousSubmodule (Fin 2) R k ∧
        ∀ c, coeffs (R := R) k c =
          ∑ i : Fin (k + 1), c i • (MvPolynomial.X 0 ^ (k - i.val) * MvPolynomial.X 1 ^ i.val)) ∧
      -- Hilbert's basis theorem
      (IsNoetherianRing R → IsNoetherianRing (Vac R (detCoform R)))) ∧
    -- the forms of degree `k` are irreducible under `SU(2)`
    (∀ (k : ℕ) (p : Submodule ℂ (MvPolynomial (Fin 2) ℂ)),
      p ≤ MvPolynomial.homogeneousSubmodule (Fin 2) ℂ k →
      (∀ a b : ℂ, a * star a + b * star b = 1 → ∀ P ∈ p, sub a b (-star b) (star a) P ∈ p) →
      p = ⊥ ∨ p = MvPolynomial.homogeneousSubmodule (Fin 2) ℂ k) := by
  refine ⟨fun R _ => ⟨by simp [e], fun a b c d => ?_, rfl, fun v => ?_, fun v => ?_,
    ⟨vacEquiv, fun v => toPoly_ι v, degree_piece, fun a b c d v => ?_⟩, ?_,
    fun k => ⟨coeffs_injective k, coeffs_range k, coeffs_apply k⟩, fun h => ?_⟩, irreducible⟩
  · have key : ∀ u v : Fin 2 → R, vol (act a b c d u ⊗ₜ[R] act a b c d v) =
        (a * d - b * c) * vol (u ⊗ₜ[R] v) := fun u v => by
      simp only [vol_tmul, act, LinearMap.coe_mk, AddHom.coe_mk, Matrix.cons_val_zero, Matrix.cons_val_one]
      ring
    refine ⟨key, fun h => ?_, fun h u v => by rw [key, h, one_mul]⟩
    have := h (e R 0) (e R 1)
    rw [key] at this
    simpa [e] using this
  · exact snake_left v
  · exact snake_right v
  · exact (congrArg _ (toPoly_ι v)).trans ((sub_lin a b c d v).trans (toPoly_ι _).symm)
  · exact vac_det_mul_comm R _ _
  · exact isNoetherianRing_of_surjective _ _ (vacEquiv (R := R)).symm.toRingEquiv.toRingHom
      (vacEquiv (R := R)).symm.surjective

end QOU.BraidKnot.FundamentalObjectSU2
