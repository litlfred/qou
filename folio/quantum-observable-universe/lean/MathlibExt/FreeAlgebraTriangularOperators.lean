import Mathlib.Algebra.FreeAlgebra
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic

/-!
# Noncommutative polynomials at triangular operators

A noncommutative polynomial `F ∈ ℚ⟨A, B⟩` is evaluated at operators `(u, v) ↦ (p u + m v, e v)` on `S²`,
written `aff p m e` (upper triangular two-by-two matrices). For `e = 0` the value is again triangular and its
upper right entry is linear in the two entries `m` (`exists_eval_aff`). At `A ↦ aff t 0 0`, `B ↦ aff 0 1 0`
that entry is the generating series of the *depth-one coefficients* of `F`, the coefficients of the words
`A^j B` (`entry_eq_depthSeries`).
-/

set_option autoImplicit false

namespace FreeAlgebra.Triangular

section Affine

variable {S : Type} [CommRing S] [Algebra ℚ S]

/-- Operators on `S²`. -/
abbrev TriOp (S : Type) [CommRing S] : Type := Module.End S (S × S)

/-- The operator `(u, v) ↦ (p u + m v, e v)` on `S²`. -/
def aff (p m e : S) : TriOp S where
  toFun v := (p * v.1 + m * v.2, e * v.2)
  map_add' v w := by ext <;> simp <;> ring
  map_smul' r v := by ext <;> simp <;> ring

omit [Algebra ℚ S] in
@[simp] theorem aff_apply (p m e : S) (v : S × S) : aff p m e v = (p * v.1 + m * v.2, e * v.2) := rfl

omit [Algebra ℚ S] in
theorem aff_mul (p m e p' m' e' : S) :
    aff p m e * aff p' m' e' = aff (p * p') (p * m' + m * e') (e * e') := by
  refine LinearMap.ext fun v => ?_
  ext <;> simp <;> ring

omit [Algebra ℚ S] in
theorem aff_add (p m e p' m' e' : S) :
    aff p m e + aff p' m' e' = aff (p + p') (m + m') (e + e') := by
  refine LinearMap.ext fun v => ?_
  ext <;> simp <;> ring

theorem aff_smul (r : ℚ) (p m e : S) : r • aff p m e = aff (r • p) (r • m) (r • e) := by
  refine LinearMap.ext fun v => ?_
  ext <;> simp [smul_add]

omit [Algebra ℚ S] in
theorem aff_one : (1 : TriOp S) = aff 1 0 1 := by
  refine LinearMap.ext fun v => ?_
  ext <;> simp

omit [Algebra ℚ S] in
theorem aff_zero : (0 : TriOp S) = aff 0 0 0 := by
  refine LinearMap.ext fun v => ?_
  ext <;> simp

omit [Algebra ℚ S] in
theorem aff_inj {p m e p' m' e' : S} (h : aff p m e = aff p' m' e') : p = p' ∧ m = m' ∧ e = e' := by
  have h1 := congrArg Prod.fst (LinearMap.congr_fun h (1, 0))
  have h2 := LinearMap.congr_fun h (0, 1)
  simp at h1 h2
  exact ⟨h1, h2.1, h2.2⟩

theorem aff_algebraMap (r : ℚ) : algebraMap ℚ (TriOp S) r =
    aff (algebraMap ℚ S r) 0 (algebraMap ℚ S r) := by
  rw [Algebra.algebraMap_eq_smul_one, aff_one, aff_smul, smul_zero, Algebra.algebraMap_eq_smul_one]

omit [Algebra ℚ S] in
theorem commute_aff {p m p' m' : S} (h : p * m' = p' * m) : Commute (aff p m 0) (aff p' m' 0) := by
  unfold Commute SemiconjBy
  rw [aff_mul, aff_mul]
  simp [h, mul_comm p p']

/-- A noncommutative polynomial at two operators `aff a α 0`, `aff b β 0` is again of this shape, and its
upper right entry is linear in `(α, β)`. -/
theorem exists_eval_aff (a b : S) (F : FreeAlgebra ℚ (Fin 2)) :
    ∃ φ P Q ε : S, ∀ α β : S, lift ℚ ![aff a α 0, aff b β 0] F = aff φ (α * P + β * Q) ε := by
  induction F using FreeAlgebra.induction with
  | grade0 r =>
    refine ⟨algebraMap ℚ S r, 0, 0, algebraMap ℚ S r, fun α β => ?_⟩
    rw [AlgHom.commutes, aff_algebraMap]; simp
  | grade1 i =>
    fin_cases i
    · exact ⟨a, 1, 0, 0, fun α β => by simp⟩
    · exact ⟨b, 0, 1, 0, fun α β => by simp⟩
  | mul F G hF hG =>
    obtain ⟨φ, P, Q, ε, h⟩ := hF
    obtain ⟨φ', P', Q', ε', h'⟩ := hG
    refine ⟨φ * φ', φ * P' + P * ε', φ * Q' + Q * ε', ε * ε', fun α β => ?_⟩
    rw [map_mul, h, h', aff_mul]; congr 1; ring
  | add F G hF hG =>
    obtain ⟨φ, P, Q, ε, h⟩ := hF
    obtain ⟨φ', P', Q', ε', h'⟩ := hG
    refine ⟨φ + φ', P + P', Q + Q', ε + ε', fun α β => ?_⟩
    rw [map_add, h, h', aff_add]; congr 1; ring

/-- The operators whose diagonal is a multiple of `x` and whose lower right entry is zero. -/
def small (x : S) : Set (TriOp S) := {T | ∃ s m : S, T = aff (x * s) m 0}

end Affine

section Series

open PowerSeries (coeff C X)
open scoped PowerSeries

/-- The word `A^j B`. -/
def wordAB (j : ℕ) : FreeMonoid (Fin 2) := FreeMonoid.ofList (List.replicate j 0 ++ [1])

/-- **The depth-one coefficient** of a noncommutative polynomial: the coefficient of `A^j B`. -/
noncomputable def depthOne (F : FreeAlgebra ℚ (Fin 2)) (j : ℕ) : ℚ :=
  (FreeAlgebra.equivMonoidAlgebraFreeMonoid F).coeff (wordAB j)

/-- The generating series `Σ_j τ^j c_j X^j` of the depth-one coefficients. -/
noncomputable def depthSeries (τ : ℚ) : FreeAlgebra ℚ (Fin 2) →ₗ[ℚ] ℚ⟦X⟧ where
  toFun F := PowerSeries.mk fun j => τ ^ j * depthOne F j
  map_add' F G := by ext j; simp [depthOne, mul_add]
  map_smul' r F := by ext j; simp [depthOne]; ring

@[simp] theorem coeff_depthSeries (τ : ℚ) (F : FreeAlgebra ℚ (Fin 2)) (j : ℕ) :
    coeff j (depthSeries τ F) = τ ^ j * depthOne F j := by
  simp [depthSeries]

/-- The monomial of a word. -/
noncomputable def monom (l : List (Fin 2)) : FreeAlgebra ℚ (Fin 2) := (l.map (FreeAlgebra.ι ℚ)).prod

theorem equiv_monom (l : List (Fin 2)) : FreeAlgebra.equivMonoidAlgebraFreeMonoid (monom l) =
    MonoidAlgebra.single (FreeMonoid.ofList l) (1 : ℚ) := by
  induction l with
  | nil => simp [monom, MonoidAlgebra.one_def]
  | cons i l ih =>
    have : monom (i :: l) = FreeAlgebra.ι ℚ i * monom l := by simp [monom]
    rw [this, map_mul, ih]
    have h : FreeAlgebra.equivMonoidAlgebraFreeMonoid (FreeAlgebra.ι ℚ i) =
        MonoidAlgebra.single (FreeMonoid.of i) (1 : ℚ) := by
      simp [FreeAlgebra.equivMonoidAlgebraFreeMonoid]
    rw [h, MonoidAlgebra.single_mul_single, one_mul]
    rfl

theorem depthOne_monom (l : List (Fin 2)) (j : ℕ) :
    depthOne (monom l) j = if l = List.replicate j 0 ++ [1] then 1 else 0 := by
  rw [depthOne, equiv_monom, wordAB]
  by_cases h : l = List.replicate j 0 ++ [1]
  · rw [if_pos h, h]; exact Finsupp.single_eq_same
  · rw [if_neg h]; exact Finsupp.single_eq_of_ne fun e => h e.symm

/-- Two linear maps that agree on words are equal. -/
theorem linearMap_ext_monom {M : Type*} [AddCommGroup M] [Module ℚ M]
    {f g : FreeAlgebra ℚ (Fin 2) →ₗ[ℚ] M} (h : ∀ l, f (monom l) = g (monom l)) : f = g := by
  refine LinearMap.ext fun F => ?_
  obtain ⟨F, rfl⟩ := FreeAlgebra.equivMonoidAlgebraFreeMonoid.symm.surjective F
  induction F using MonoidAlgebra.induction_linear with
  | zero => simp
  | add F G hF hG => erw [map_add, map_add, map_add, hF, hG]
  | single w r =>
    have e : FreeAlgebra.equivMonoidAlgebraFreeMonoid.symm (MonoidAlgebra.single w r) =
        r • monom w.toList := by
      rw [AlgEquiv.symm_apply_eq, map_smul, equiv_monom]
      exact (by simp : MonoidAlgebra.single w r = r • MonoidAlgebra.single w (1 : ℚ))
    rw [e, map_smul, map_smul, h]

variable {S : Type} [CommRing S] [Algebra ℚ S] (π : ℚ⟦X⟧ →ₐ[ℚ] S)

/-- The upper right entry of `F(aff t 0 0, aff 0 1 0)` is the depth-one series at `t`. -/
theorem entry_eq_depthSeries (τ : ℚ) (F : FreeAlgebra ℚ (Fin 2)) :
    (lift ℚ ![aff (π (C τ * X)) 0 0, aff 0 1 0] F (0, 1)).1 = π (depthSeries τ F) := by
  let ev : FreeAlgebra ℚ (Fin 2) →ₗ[ℚ] S :=
    { toFun := fun F => (lift ℚ ![aff (π (C τ * X)) 0 0, aff 0 1 0] F (0, 1)).1
      map_add' := fun F G => by simp
      map_smul' := fun r F => by simp }
  refine LinearMap.congr_fun (f := ev) (g := π.toLinearMap ∘ₗ depthSeries τ)
    (linearMap_ext_monom fun l => ?_) F
  change (lift ℚ ![aff (π (C τ * X)) 0 0, aff 0 1 0] (monom l) (0, 1)).1 = π (depthSeries τ (monom l))
  induction l with
  | nil =>
    have : depthSeries τ (monom []) = 0 := by
      ext j; simp [depthSeries, depthOne_monom]
    rw [this]; simp [monom]
  | cons i l ih =>
    have hm : monom (i :: l) = FreeAlgebra.ι ℚ i * monom l := by simp [monom]
    fin_cases i
    · have hs : depthSeries τ (monom (0 :: l)) = C τ * X * depthSeries τ (monom l) := by
        ext j
        rcases j with _ | j
        · simp [depthSeries, depthOne_monom, mul_assoc]
        · rw [mul_assoc, PowerSeries.coeff_C_mul, PowerSeries.coeff_succ_X_mul]
          simp [depthSeries, depthOne_monom, List.replicate_succ]
          ring_nf
      simp only [Fin.zero_eta, Fin.isValue] at hm ⊢
      rw [hs, map_mul π (C τ * X), ← ih, hm, map_mul, lift_ι_apply]
      simp
    · have hs : depthSeries τ (monom (1 :: l)) = if l = [] then 1 else 0 := by
        ext j
        rcases j with _ | j
        · by_cases hl : l = [] <;> simp [depthSeries, depthOne_monom, hl]
        · by_cases hl : l = [] <;>
            simp [depthSeries, depthOne_monom, hl, List.replicate_succ, PowerSeries.coeff_one]
      simp only [Fin.mk_one, Fin.isValue] at hm ⊢
      rw [hs, hm, map_mul, lift_ι_apply]
      rcases l with _ | ⟨i', l⟩
      · simp [monom]
      · have hm' : monom (i' :: l) = FreeAlgebra.ι ℚ i' * monom l := by simp [monom]
        rw [hm', map_mul]
        fin_cases i' <;> simp

end Series

end FreeAlgebra.Triangular
