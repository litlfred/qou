import HeckeTemperleyLieb.StandardMonomial.Integral
import Mathlib.RingTheory.MvPolynomial.WeightedHomogeneous

/-!
# Demazure's character formula

Let `R` be a commutative ring, `ks` a list of column lengths and `w` a permutation of `{0, …, n}`. The
product `Λ^{k₁} ⊗ ⋯ ⊗ Λ^{k_r}` of exterior powers of `R ^ (n + 1)` has the basis `e_T` over the
sequences `T` of sets with sizes `ks`, and `e_T` has the weight `x^T`. The coordinates of
`b · (e_{w 0} ∧ ⋯ ∧ e_{w (k₁ - 1)}) ⊗ ⋯` for an upper triangular `b` are the products of minors
`seqMinor T (point b w)`. The *Demazure module* `demazureModule R ks w` is the span of the coefficients of
this vector at the generic upper triangular `b`; over an infinite domain a linear form is zero on it if
and only if it is zero on `b · e_w` for all upper triangular `b` without zeros on the diagonal
(`linear_form_iff`).

`demazure_character_formula`: for every commutative ring `R` the restriction of the coordinates to the
sequences `B_w` that are standard below `w` is a bijection `demazureModule R ks w → R ^ B_w`, and it maps the part of
weight `ν` onto the functions on the elements of `B_w` of weight `ν`. So the part of weight `ν` is free, and
its rank is the coefficient of `x^ν` in the Demazure operator polynomial `D_w(λ)`.

-- Ref: [demazure1974]; [kashiwara1990-duke]
-/

set_option autoImplicit false

namespace StandardMonomial

open Equiv Function Demazure MvPolynomial

variable {n : ℕ}

/-- The index set of the basis of the product of the exterior powers. -/
abbrev Shape (n : ℕ) (ks : List ℕ) : Type := {T : List (Finset (Fin (n + 1))) // HasShape ks T}

instance (ks : List ℕ) : Finite (Shape n ks) :=
  ((seqs n ks.length).finite_toSet.subset fun T (hT : HasShape ks T) => mem_seqs.2 (by
    rw [← (hT : _ = _), List.length_map])).to_subtype

/-- The weight of `e_T`: the number of sets that contain `x`. -/
def wt (T : List (Finset (Fin (n + 1)))) (x : Fin (n + 1)) : ℕ :=
  (T.map fun C => if x ∈ C then 1 else 0).sum

/-- The span of the coefficients of `b · e_w` at the generic upper triangular `b`. -/
def demazureModule (R : Type*) [CommRing R] (ks : List ℕ) (w : Perm (Fin (n + 1))) :
    Submodule R (Shape n ks → R) :=
  Submodule.span R (Set.range fun (m : Fin (n + 1) × Fin (n + 1) →₀ ℕ) (T : Shape n ks) =>
    (minorPoly R w T.1).coeff m)

/-- The part of weight `ν`. -/
def weightPart (R : Type*) [CommRing R] (ks : List ℕ) (ν : Fin (n + 1) → ℕ) :
    Submodule R (Shape n ks → R) where
  carrier := {v | ∀ T : Shape n ks, wt T.1 ≠ ν → v T = 0}
  zero_mem' _ _ := rfl
  add_mem' hv hv' T hT := by rw [Pi.add_apply, hv T hT, hv' T hT, add_zero]
  smul_mem' c v hv T hT := by rw [Pi.smul_apply, hv T hT, smul_zero]

/-! ## Weights of the coefficients -/

/-- The degree in the variables of row `x`. -/
def rowDeg (x : Fin (n + 1)) (p : Fin (n + 1) × Fin (n + 1)) : ℕ := if p.2 = x then 1 else 0

theorem homogeneous_minorPoly (R : Type*) [CommRing R] (w : Perm (Fin (n + 1))) (x : Fin (n + 1)) :
    ∀ T : List (Finset (Fin (n + 1))),
      IsWeightedHomogeneous (rowDeg x) (minorPoly R w T) (wt T x)
  | [] => isWeightedHomogeneous_one R _
  | C :: T => by
    have hg : ∀ (j : ℕ) (y : Fin (n + 1)), IsWeightedHomogeneous (rowDeg x) (point (generic R) w j y)
        (if y = x then 1 else 0) := fun j y => by
      unfold point
      split_ifs with h1 h2 h2
      · rw [generic]; split_ifs
        · simpa [rowDeg, h2] using isWeightedHomogeneous_X R (rowDeg x) (w ⟨j, h1⟩, y)
        · exact isWeightedHomogeneous_zero _ _ _
      · rw [generic]; split_ifs
        · simpa [rowDeg, h2] using isWeightedHomogeneous_X R (rowDeg x) (w ⟨j, h1⟩, y)
        · exact isWeightedHomogeneous_zero _ _ _
      · exact isWeightedHomogeneous_zero _ _ _
      · exact isWeightedHomogeneous_zero _ _ _
    have hC : IsWeightedHomogeneous (rowDeg x) (setMinor C (point (generic R) w))
        (if x ∈ C then 1 else 0) := by
      have hcount : ∑ a : Fin C.card, (if C.orderEmbOfFin rfl a = x then 1 else 0) =
          if x ∈ C then 1 else 0 := by
        rw [← Finset.sum_image (s := Finset.univ) (g := C.orderEmbOfFin rfl)
          (f := fun y => if y = x then 1 else 0) fun a _ b _ h => (C.orderEmbOfFin rfl).injective h,
          image_orderEmb, Finset.sum_ite_eq']
      rw [setMinor, flagMinor_eq_sum, ← mem_weightedHomogeneousSubmodule]
      refine Submodule.sum_mem _ fun σ _ => ?_
      rw [← Int.cast_smul_eq_zsmul R]
      refine Submodule.smul_mem _ _ ?_
      rw [mem_weightedHomogeneousSubmodule, ← hcount]
      exact IsWeightedHomogeneous.prod _ _ _ fun a _ => hg _ _
    exact hC.mul (homogeneous_minorPoly R w x T)

theorem wt_eq_of_coeff_ne_zero {R : Type*} [CommRing R] {w : Perm (Fin (n + 1))}
    {T : List (Finset (Fin (n + 1)))} {m : Fin (n + 1) × Fin (n + 1) →₀ ℕ}
    (h : (minorPoly R w T).coeff m ≠ 0) : wt T = fun x => Finsupp.weight (rowDeg x) m :=
  funext fun x => (homogeneous_minorPoly R w x T h).symm

/-- The projection to the part of weight `ν`. -/
def proj (R : Type*) [CommRing R] (ks : List ℕ) (ν : Fin (n + 1) → ℕ) :
    (Shape n ks → R) →ₗ[R] (Shape n ks → R) where
  toFun v T := if wt T.1 = ν then v T else 0
  map_add' v v' := by funext T; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c v := by funext T; simp only [Pi.smul_apply]; split_ifs <;> simp

theorem proj_mem {R : Type*} [CommRing R] {ks : List ℕ} {w : Perm (Fin (n + 1))}
    (ν : Fin (n + 1) → ℕ) {v : Shape n ks → R} (hv : v ∈ demazureModule R ks w) :
    proj R ks ν v ∈ demazureModule R ks w := by
  refine Submodule.span_induction (fun v hv => ?_) ?_ (fun u v _ _ hu hv => ?_) (fun c v _ hv => ?_) hv
  · obtain ⟨m, rfl⟩ := hv
    by_cases h : (fun x => Finsupp.weight (rowDeg x) m) = ν
    · have e : proj R ks ν (fun T : Shape n ks => (minorPoly R w T.1).coeff m) =
          fun T => (minorPoly R w T.1).coeff m := by
        funext T
        by_cases h0 : (minorPoly R w T.1).coeff m = 0
        · show (if _ then (minorPoly R w T.1).coeff m else 0) = (minorPoly R w T.1).coeff m
          rw [h0, ite_self]
        · exact if_pos ((wt_eq_of_coeff_ne_zero h0).trans h)
      show proj R ks ν (fun T : Shape n ks => (minorPoly R w T.1).coeff m) ∈ _
      rw [e]
      exact Submodule.subset_span ⟨m, rfl⟩
    · have e : proj R ks ν (fun T : Shape n ks => (minorPoly R w T.1).coeff m) = 0 := by
        funext T
        by_cases h0 : (minorPoly R w T.1).coeff m = 0
        · show (if _ then (minorPoly R w T.1).coeff m else 0) = 0
          rw [h0, ite_self]
        · exact if_neg fun e => h ((wt_eq_of_coeff_ne_zero h0).symm.trans e)
      show proj R ks ν (fun T : Shape n ks => (minorPoly R w T.1).coeff m) ∈ _
      rw [e]
      exact Submodule.zero_mem _
  · rw [map_zero]; exact Submodule.zero_mem _
  · rw [map_add]; exact Submodule.add_mem _ hu hv
  · rw [map_smul]; exact Submodule.smul_mem _ c hv

/-! ## The character -/

theorem colMon_prod (T : List (Finset (Fin (n + 1)))) :
    (T.map colMon).prod = monomial (Finsupp.equivFunOnFinite.symm (wt T)) 1 := by
  induction T with
  | nil =>
    have h : Finsupp.equivFunOnFinite.symm (wt ([] : List (Finset (Fin (n + 1))))) = 0 := by
      ext x; rfl
    rw [List.map_nil, List.prod_nil, h, monomial_zero', C_1]
  | cons C T ih =>
    have h : colMon C = monomial (∑ y ∈ C, Finsupp.single y 1) 1 := (monomial_sum_one _ _).symm
    have h' : ∑ y ∈ C, Finsupp.single y 1 + Finsupp.equivFunOnFinite.symm (wt T) =
        Finsupp.equivFunOnFinite.symm (wt (C :: T)) := by
      ext x
      simp [wt, Finsupp.single_apply]
    rw [List.map_cons, List.prod_cons, ih, h, monomial_mul, one_mul, h']

/-- The coefficients of the Demazure operator polynomial count standard sequences of given weight. -/
theorem coeff_demPerm (ks : List ℕ) (w : Perm (Fin (n + 1))) (ν : Fin (n + 1) →₀ ℕ) :
    (demPerm w (ks.map fun k => colMon (col 1 k)).prod).coeff ν =
      ((std w ks).filter fun T => wt T = ν).card := by
  rw [demPerm_prod_colMon, coeff_sum, Finset.card_filter, Nat.cast_sum]
  refine Finset.sum_congr rfl fun T _ => ?_
  rw [colMon_prod, coeff_monomial]
  have h : Finsupp.equivFunOnFinite.symm (wt T) = ν ↔ wt T = ⇑ν := Equiv.symm_apply_eq _
  simp only [h]
  split_ifs <;> rfl

/-- The restriction of the coordinates to the sequences that are standard below `w`. -/
def restr (R : Type*) [CommRing R] {ks : List ℕ} (hk : ∀ k ∈ ks, k ≤ n + 1) (w : Perm (Fin (n + 1))) :
    (Shape n ks → R) →ₗ[R] (std w ks → R) :=
  LinearMap.funLeft R R fun S => ⟨S.1, IsStd.hasShape hk (mem_std.1 S.2)⟩

theorem restr_bijective (R : Type*) [CommRing R] {ks : List ℕ} (hk : ∀ k ∈ ks, 0 < k ∧ k ≤ n + 1)
    (w : Perm (Fin (n + 1))) :
    Bijective ((restr R (fun k h => (hk k h).2) w).domRestrict (demazureModule R ks w)) := by
  obtain ⟨N, hN, hexp⟩ := integral_expansion hk w
  let a : List (Finset (Fin (n + 1))) → std w ks → ℤ := fun T S =>
    (N S).sum fun m z => z * (minorPoly ℤ w T).coeff m
  -- the coordinates of a vector of the module are determined by those in `B_w`
  have hdet : ∀ v ∈ demazureModule R ks w, ∀ T : Shape n ks,
      v T = ∑ S, (a T.1 S : R) * restr R (fun k h => (hk k h).2) w v S := by
    intro v hv T
    refine Submodule.span_induction (fun v hv => ?_) ?_ (fun u v _ _ hu hv => ?_)
      (fun c v _ hv => ?_) hv
    · obtain ⟨m, rfl⟩ := hv
      have h := congrArg (fun p : MvPolynomial _ ℤ => p.coeff m) (hexp T.1 T.2)
      simp only [coeff_sum, coeff_C_mul] at h
      show (minorPoly R w T.1).coeff m = ∑ S, (a T.1 S : R) * (minorPoly R w S.1).coeff m
      rw [coeff_minorPoly, h, Int.cast_sum]
      refine Finset.sum_congr rfl fun S _ => ?_
      rw [Int.cast_mul, coeff_minorPoly R w S.1]
    · simp
    · simp only [Pi.add_apply, map_add, hu, hv, mul_add, Finset.sum_add_distrib]
    · simp only [Pi.smul_apply, map_smul, hv, smul_eq_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun S _ => by ring
  constructor
  · rintro ⟨u, hu⟩ ⟨v, hv⟩ h
    apply Subtype.ext
    funext T
    show u T = v T
    rw [hdet u hu, hdet v hv]
    rw [show restr R (fun k h => (hk k h).2) w u = restr R (fun k h => (hk k h).2) w v from h]
  · intro u
    let e : std w ks → Shape n ks → R := fun S =>
      (N S).sum fun m z => (z : R) • fun T : Shape n ks => (minorPoly R w T.1).coeff m
    have he : ∀ S, e S ∈ demazureModule R ks w := fun S =>
      Submodule.sum_mem _ fun m _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨m, rfl⟩)
    refine ⟨⟨∑ S, u S • e S, Submodule.sum_mem _ fun S _ => Submodule.smul_mem _ _ (he S)⟩, ?_⟩
    funext S'
    have h1 : ∀ S, e S ⟨S'.1, IsStd.hasShape (fun k h => (hk k h).2) (mem_std.1 S'.2)⟩ =
        if S = S' then 1 else 0 := fun S => by
      have h2 := congrArg (Int.cast : ℤ → R) (hN S S')
      simp only [e, Finsupp.sum, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
      simp only [Finsupp.sum, Int.cast_sum, Int.cast_mul, ← coeff_minorPoly] at h2
      rw [h2]
      split_ifs <;> simp
    show (∑ S, u S • e S) ⟨S'.1, _⟩ = u S'
    rw [Finset.sum_apply]
    simp only [Pi.smul_apply, h1, smul_eq_mul, mul_ite, mul_one, mul_zero]
    simp

/-- **The part of weight `ν` of the Demazure module is free on the elements of `B_w` of weight `ν`.** -/
noncomputable def weightEquiv (R : Type*) [CommRing R] {ks : List ℕ} (hk : ∀ k ∈ ks, 0 < k ∧ k ≤ n + 1)
    (w : Perm (Fin (n + 1))) (ν : Fin (n + 1) → ℕ) :
    ↥(demazureModule R ks w ⊓ weightPart R ks ν) ≃ₗ[R] ({S : std w ks // wt S.1 = ν} → R) :=
  LinearEquiv.ofBijective
    ((LinearMap.funLeft R R Subtype.val ∘ₗ restr R (fun k h => (hk k h).2) w).domRestrict _) (by
      obtain ⟨hinj, hsurj⟩ := restr_bijective R hk w
      constructor
      · rintro ⟨u, hu, hu'⟩ ⟨v, hv, hv'⟩ h
        apply Subtype.ext
        have key : (⟨u, hu⟩ : demazureModule R ks w) = ⟨v, hv⟩ := hinj (funext fun S => ?_)
        · exact Subtype.mk.inj key
        by_cases hS : wt S.1 = ν
        · exact congrFun h ⟨S, hS⟩
        · exact (hu' ⟨S.1, _⟩ hS).trans (hv' ⟨S.1, _⟩ hS).symm
      · intro u
        obtain ⟨⟨v, hv⟩, h⟩ := hsurj fun S => if h : wt S.1 = ν then u ⟨S, h⟩ else 0
        refine ⟨⟨proj R ks ν v, proj_mem ν hv, fun T hT => if_neg hT⟩, funext fun S => ?_⟩
        have h1 := congrFun h S.1
        simp only [dif_pos S.2] at h1
        exact (if_pos S.2).trans h1)

/-- **Demazure's character formula.** For all column lengths `ks` between `1` and `n + 1`, every permutation
`w` and every commutative ring `R ≠ 0`:

* the coordinates in `B_w = std w ks` give an isomorphism of the Demazure module with `R ^ B_w`;
* the module is the direct sum of its weight parts: it contains the weight components of its elements;
* the part of weight `ν` is free, of rank the coefficient of `x^ν` in `π_w (∏_j x₀ ⋯ x_{k_j - 1})`. -/
theorem demazure_character_formula (R : Type*) [CommRing R] [Nontrivial R] {ks : List ℕ}
    (hk : ∀ k ∈ ks, 0 < k ∧ k ≤ n + 1) (w : Perm (Fin (n + 1))) :
    Bijective ((restr R (fun k h => (hk k h).2) w).domRestrict (demazureModule R ks w)) ∧
      (∀ v ∈ demazureModule R ks w, ∀ ν, proj R ks ν v ∈ demazureModule R ks w ⊓ weightPart R ks ν) ∧
      ∀ ν : Fin (n + 1) →₀ ℕ, Module.Free R ↥(demazureModule R ks w ⊓ weightPart R ks ν) ∧
        (Module.finrank R ↥(demazureModule R ks w ⊓ weightPart R ks ν) : ℤ) =
          (demPerm w (ks.map fun k => colMon (col 1 k)).prod).coeff ν := by
  refine ⟨restr_bijective R hk w, fun v hv ν => ⟨proj_mem ν hv, fun T hT => if_neg hT⟩, fun ν => ?_⟩
  have e := weightEquiv R hk w ν
  refine ⟨Module.Free.of_equiv e.symm, ?_⟩
  rw [e.finrank_eq, Module.finrank_fintype_fun_eq_card, coeff_demPerm, Fintype.card_subtype]
  congr 1
  rw [← Finset.card_map ⟨Subtype.val, Subtype.val_injective⟩]
  congr 1
  ext T
  simp only [Finset.mem_map, Finset.mem_filter, Finset.mem_univ, true_and, Embedding.coeFn_mk]
  exact ⟨fun ⟨S, h1, h2⟩ => h2 ▸ ⟨S.2, h1⟩, fun ⟨h1, h2⟩ => ⟨⟨T, h1⟩, h2, rfl⟩⟩

theorem cols_bounds {μ : YoungDiagram} (hμ : μ.colLen 0 ≤ n + 1) :
    ∀ k ∈ cols μ, 0 < k ∧ k ≤ n + 1 := fun k hk => by
  obtain ⟨j, hj, rfl⟩ := List.mem_map.1 hk
  exact ⟨YoungDiagram.mem_iff_lt_colLen.1 (YoungDiagram.mem_iff_lt_rowLen.2 (List.mem_range.1 hj)),
    (μ.colLen_anti 0 j j.zero_le).trans hμ⟩

/-- **Demazure's character formula for a partition** `λ` with at most `n + 1` rows: the weight `ν` part of the
Demazure module of `w` is free of rank the coefficient of `x^ν` in `D_w(λ)`. -/
theorem demazure_character_formula_partition (R : Type*) [CommRing R] [Nontrivial R]
    (μ : YoungDiagram) (hμ : μ.colLen 0 ≤ n + 1) (w : Perm (Fin (n + 1))) (ν : Fin (n + 1) →₀ ℕ) :
    Module.Free R ↥(demazureModule R (cols μ) w ⊓ weightPart R (cols μ) ν) ∧
      (Module.finrank R ↥(demazureModule R (cols μ) w ⊓ weightPart R (cols μ) ν) : ℤ) =
        (demChar w μ).coeff ν := by
  rw [demChar, xpow_eq]
  exact (demazure_character_formula R (cols_bounds hμ) w).2.2 ν

/-- Over an infinite domain, a linear form is zero on the Demazure module if and only if it is zero on the
vectors `b · e_w` for all upper triangular `b` without zeros on the diagonal. -/
theorem linear_form_iff {K : Type*} [CommRing K] [IsDomain K] [Infinite K] (ks : List ℕ)
    (w : Perm (Fin (n + 1))) (f : (Shape n ks → K) →ₗ[K] K) :
    (∀ v ∈ demazureModule K ks w, f v = 0) ↔
      ∀ b, Upper b → f (fun T => seqMinor T.1 (point b w)) = 0 := by
  haveI := Fintype.ofFinite (Shape n ks)
  have hf : ∀ v, f v = ∑ T, f (Pi.single T 1) * v T := fun v => by
    conv_lhs => rw [← Finset.univ_sum_single v, map_sum]
    refine Finset.sum_congr rfl fun T _ => ?_
    rw [mul_comm, ← smul_eq_mul, ← map_smul, ← Pi.single_smul, smul_eq_mul, mul_one]
  have h1 : (∀ b, Upper b → f (fun T => seqMinor T.1 (point b w)) = 0) ↔
      ∑ T : Shape n ks, C (f (Pi.single T 1)) * minorPoly K w T.1 = 0 := by
    rw [← vanish_iff]
    exact forall₂_congr fun b _ => by rw [hf]
  rw [h1, MvPolynomial.ext_iff]
  simp only [coeff_sum, coeff_C_mul, MvPolynomial.coeff_zero]
  constructor
  · intro h m
    exact (hf _).symm.trans (h _ (Submodule.subset_span ⟨m, rfl⟩))
  · intro h v hv
    refine Submodule.span_induction (fun v hv => ?_) (map_zero f) (fun u v _ _ hu hv => ?_)
      (fun c v _ hv => ?_) hv
    · obtain ⟨m, rfl⟩ := hv
      exact (hf _).trans (h m)
    · rw [map_add, hu, hv, add_zero]
    · rw [map_smul, hv, smul_zero]

end StandardMonomial
