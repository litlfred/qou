import QOU.MathlibExt.RiemannHurwitz.FixedPoints

/-!
# Weierstrass points of a double cover of the line

`not_isWeierstrass_of_double`: let `E / F` be a Galois extension of degree 2 of function fields over
an algebraically closed field of characteristic zero, with `F` of genus 0. A place `P` of `E` that
is not alone over its place of `F` is not a Weierstrass point. So the Weierstrass points of `E` are
among the fixed points of the involution.

Proof. Let `x ∈ F` have a simple pole at the place under `P` and no other pole, and let `f` have its
only pole at `P`, of order `n`. Then `f ∉ F`, and for large `m` the functions `xⁱ`, `i ≤ m`, and
`f xⁱ`, `i ≤ m - n`, are linearly independent in `L(m P + m P')`, a space of dimension
`2 m + 1 - g`. So `n ≥ g + 1`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain

namespace RiemannRoch

section large

variable {k : Type*} [Field k] [IsAlgClosed k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- `ℓ(D) = deg D + 1 - g` for `deg D ≥ 2 g - 1`. -/
theorem finrank_L_large (D : Divisor (chart₁ k F) (chart₂ k F))
    (hD : 2 * (genus k F : ℤ) - 1 ≤ deg k D) :
    (Module.finrank k (L k F D) : ℤ) = deg k D + 1 - genus k F := by
  obtain ⟨W, hRR, hW, -⟩ := riemannRoch k F mem_range_of_isAlgClosed
  have h1 := hRR D
  have h0 : L k F (W - D) = ⊥ := by
    refine L_eq_bot_of_deg_neg _ (riemann k F) ?_
    rw [sub_eq_add_neg, deg_add, deg_neg, hW]
    omega
  rw [h0, finrank_bot] at h1
  push_cast at h1
  linarith

/-- On a curve of genus 0 every place is the only pole, a simple one, of some function. -/
theorem isPoleOrder_one (hg : genus k F = 0) (p : Place (chart₁ k F) (chart₂ k F)) :
    IsPoleOrder p 1 := by
  by_contra h
  have h1 := (gap_iff p le_rfl).2 h
  have h2 := not_gap_of_large (k := k) (F := F) mem_range_of_isAlgClosed
    (placeDeg_eq_one (k := k) p) 0 (by omega)
  rw [show ((0 : ℕ) : ℤ) + 1 = ((1 : ℕ) : ℤ) from rfl] at h2
  rw [show 1 - 1 = 0 from rfl] at h1
  omega

end large

section double

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
variable {E : Type*} [Field E] [Algebra k E] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]
variable [Algebra F E] [IsScalarTower k F E] [IsScalarTower k[X] F E]
  [IsScalarTower (RatFunc k) F E] [FiniteDimensional F E] [Algebra.IsSeparable F E] [IsGalois F E]
variable [IsAlgClosed k] [CharZero k]

/-- **Pole orders on a double cover of the line.** -/
theorem genus_lt_of_double (h2 : Module.finrank F E = 2) (hF : genus k F = 0)
    {P P' : Place (chart₁ k E) (chart₂ k E)} (hne : P' ≠ P) (hP : under k F P' = under k F P)
    {n : ℕ} (hn : 1 ≤ n) (h : IsPoleOrder P n) : genus k E < n := by
  obtain ⟨f, hf, hf1, hf2⟩ := h
  obtain ⟨x, hx, hx1, hx2⟩ := isPoleOrder_one hF (under k F P)
  set y := algebraMap F E x with hy
  have hy0 : y ≠ 0 := (_root_.map_ne_zero _).2 hx
  -- the fibre
  have hfib : {Q : Place (chart₁ k E) (chart₂ k E) | under k F Q = under k F P}.ncard ≤ 2 ∧
      placeIdx k F E (under k F P) = 1 ∧
      {Q : Place (chart₁ k E) (chart₂ k E) | under k F Q = under k F P} = {P, P'} := by
    have h1 := placeIdx_mul_fibreCard k F E (under k F P)
    rw [← ncard_fibre, h2] at h1
    have hsub : ({P, P'} : Set (Place (chart₁ k E) (chart₂ k E))) ⊆
        {Q | under k F Q = under k F P} := by
      rintro Q (rfl | rfl)
      · rfl
      · exact hP
    have hfin : {Q : Place (chart₁ k E) (chart₂ k E) | under k F Q = under k F P}.Finite :=
      Set.finite_of_ncard_ne_zero fun h => by rw [h, mul_zero] at h1; omega
    have h3 := Set.ncard_le_ncard hsub hfin
    rw [Set.ncard_pair hne.symm] at h3
    have h4 := one_le_placeIdx k F E (under k F P)
    have h5 : {Q : Place (chart₁ k E) (chart₂ k E) | under k F Q = under k F P}.ncard = 2 := by
      nlinarith
    refine ⟨h5.le, by rw [h5] at h1; omega, (Set.eq_of_subset_of_ncard_le hsub ?_ hfin).symm⟩
    rw [h5, Set.ncard_pair hne.symm]
  obtain ⟨-, he, hfib⟩ := hfib
  have hyP : pord P y = -1 := by rw [hy, pord_algebraMap P hx, he, hx1]; norm_num
  have hyP' : pord P' y = -1 := by rw [hy, pord_algebraMap P' hx, hP, he, hx1]; norm_num
  have hyQ : ∀ Q, Q ≠ P → Q ≠ P' → 0 ≤ pord Q y := fun Q h3 h4 => by
    rw [hy, pord_algebraMap Q hx]
    refine mul_nonneg (Int.natCast_nonneg _) (hx2 _ fun h5 => ?_)
    have : Q ∈ ({P, P'} : Set _) := hfib ▸ h5
    rcases this with h6 | h6
    · exact h3 h6
    · exact h4 h6
  have hfF : ∀ z : F, algebraMap F E z ≠ f := by
    rintro z rfl
    have hz : z ≠ 0 := fun h => hf (by rw [h, map_zero])
    rw [pord_algebraMap P hz] at hf1
    have := hf2 P' hne
    rw [pord_algebraMap P' hz, hP] at this
    omega
  have hxt : Transcendental k x := fun ha => by
    have := pord_const (under k F P) hx ha
    omega
  -- the space
  set m : ℕ := n + 2 * genus k E with hm
  set D : Divisor (chart₁ k E) (chart₂ k E) := pointDiv k E P m + pointDiv k E P' m with hD
  have hdeg : deg k D = 2 * m := by
    rw [hD, deg_add, deg_pointDiv, deg_pointDiv, placeDeg_eq_one, placeDeg_eq_one]
    push_cast; ring
  have hdim := finrank_L_large D (by rw [hdeg]; omega)
  have hDc : ∀ Q, dcoeff D Q = Finsupp.single P (m : ℤ) Q + Finsupp.single P' (m : ℤ) Q := by
    intro Q
    have : dcoeff D Q = dcoeff (pointDiv k E P m) Q + dcoeff (pointDiv k E P' m) Q := by
      rcases Q with v | v <;> rfl
    rw [this, pointDiv, pointDiv, dcoeff_divEquiv, dcoeff_divEquiv]
  have hself : ∀ A : Place (chart₁ k E) (chart₂ k E), Finsupp.single A (m : ℤ) A = m := fun A =>
    Finsupp.single_eq_same
  have hoff : ∀ A B : Place (chart₁ k E) (chart₂ k E), A ≠ B → Finsupp.single A (m : ℤ) B = 0 :=
    fun A B hAB => by first
      | exact Finsupp.single_eq_of_ne hAB
      | exact Finsupp.single_eq_of_ne hAB.symm
  have hpow : ∀ i : ℕ, i ≤ m → y ^ i ∈ L k E D := fun i hi => by
    rw [mem_L_iff_pord (pow_ne_zero _ hy0)]
    intro Q
    rw [hDc, (isNormVal_pord Q).pow hy0]
    by_cases h3 : Q = P
    · subst h3
      rw [hself, hoff _ _ hne, hyP]; omega
    by_cases h4 : Q = P'
    · subst h4
      rw [hself, hoff _ _ (Ne.symm hne), hyP']; omega
    · rw [hoff _ _ (Ne.symm h3), hoff _ _ (Ne.symm h4)]
      have := mul_nonneg (Int.natCast_nonneg i) (hyQ Q h3 h4)
      omega
  have hfpow : ∀ i : ℕ, i + n ≤ m → f * y ^ i ∈ L k E D := fun i hi => by
    rw [mem_L_iff_pord (mul_ne_zero hf (pow_ne_zero _ hy0))]
    intro Q
    rw [hDc, (isNormVal_pord Q).mul _ _ hf (pow_ne_zero _ hy0), (isNormVal_pord Q).pow hy0]
    by_cases h3 : Q = P
    · subst h3
      rw [hself, hoff _ _ hne, hyP, hf1]; omega
    by_cases h4 : Q = P'
    · subst h4
      have := hf2 Q hne
      rw [hself, hoff _ _ (Ne.symm hne), hyP']; omega
    · rw [hoff _ _ (Ne.symm h3), hoff _ _ (Ne.symm h4)]
      have := mul_nonneg (Int.natCast_nonneg i) (hyQ Q h3 h4)
      have := hf2 Q h3
      omega
  -- the map
  let φ : (degreeLT k (m + 1) × degreeLT k (m - n + 1)) →ₗ[k] E :=
    ((aeval y).toLinearMap ∘ₗ (degreeLT k (m + 1)).subtype).coprod
      ((LinearMap.mulLeft k f) ∘ₗ (aeval y).toLinearMap ∘ₗ (degreeLT k (m - n + 1)).subtype)
  have hφ : ∀ A B, φ (A, B) = aeval y A.1 + f * aeval y B.1 := fun A B => rfl
  have hrange : LinearMap.range φ ≤ L k E D := by
    rintro _ ⟨⟨A, B⟩, rfl⟩
    rw [hφ, aeval_eq_sum_range' (n := m + 1), aeval_eq_sum_range' (n := m - n + 1),
      Finset.mul_sum]
    · refine add_mem (Submodule.sum_mem _ fun i hi => ?_) (Submodule.sum_mem _ fun i hi => ?_)
      · exact Submodule.smul_mem _ _ (hpow i (by have := Finset.mem_range.1 hi; omega))
      · rw [mul_smul_comm]
        exact Submodule.smul_mem _ _ (hfpow i (by have := Finset.mem_range.1 hi; omega))
    · by_cases hB : B.1 = 0
      · rw [hB, natDegree_zero]; omega
      · exact (natDegree_lt_iff_degree_lt hB).2 (mem_degreeLT.1 B.2)
    · by_cases hA : A.1 = 0
      · rw [hA, natDegree_zero]; omega
      · exact (natDegree_lt_iff_degree_lt hA).2 (mem_degreeLT.1 A.2)
  have hae : ∀ p : k[X], aeval y p = algebraMap F E (aeval x p) := fun p => by
    rw [hy, aeval_algebraMap_apply]
  have hinj : Function.Injective φ := by
    rw [injective_iff_map_eq_zero]
    rintro ⟨A, B⟩ h0
    rw [hφ, hae, hae] at h0
    have hB : aeval x B.1 = 0 := by
      by_contra hB
      apply hfF (-(aeval x A.1) / aeval x B.1)
      rw [map_div₀, map_neg, div_eq_iff ((_root_.map_ne_zero _).2 hB)]
      linear_combination -h0
    rw [hB, map_zero, mul_zero, add_zero, map_eq_zero] at h0
    have hA' := (injective_iff_map_eq_zero _).1 (transcendental_iff_injective.1 hxt) _ h0
    have hB' := (injective_iff_map_eq_zero _).1 (transcendental_iff_injective.1 hxt) _ hB
    exact Prod.ext (Subtype.ext hA') (Subtype.ext hB')
  haveI : FiniteDimensional k (L k E D) := (riemann k E _).1
  have h7 := Submodule.finrank_mono hrange
  have hd : ∀ r, Module.finrank k (degreeLT k r) = r := fun r => by
    rw [(degreeLTEquiv k r).finrank_eq, Module.finrank_fin_fun]
  haveI : ∀ r, Module.Finite k (degreeLT k r) := fun r =>
    Module.Finite.equiv (degreeLTEquiv k r).symm
  rw [LinearMap.finrank_range_of_inj hinj, Module.finrank_prod, hd, hd] at h7
  rw [hdeg] at hdim
  omega

/-- **The Weierstrass points of a double cover of the line are ramified.** -/
theorem not_isWeierstrass_of_double (h2 : Module.finrank F E = 2) (hF : genus k F = 0)
    {P P' : Place (chart₁ k E) (chart₂ k E)} (hne : P' ≠ P) (hP : under k F P' = under k F P) :
    ¬ IsWeierstrass k E P := by
  rw [isWeierstrass_iff mem_range_of_isAlgClosed
    (fun P Q h => place_unique fun x _ => congrFun h x)]
  rintro ⟨f, hf, h1, h3⟩
  have hf0 : f ≠ 0 := fun h => hf ⟨0, by rw [h, map_zero]⟩
  have h4 : ∀ Q, Q ≠ P → 0 ≤ pord Q f := fun Q hQ => h3 _ (pord_mem_curvePoints Q) fun h =>
    hQ (place_unique fun x _ => congrFun h x)
  by_cases h5 : 0 ≤ pord P f
  · apply hf
    apply mem_range_of_isAlgClosed
    rw [← mem_L_zero_iff k E f, mem_L_iff_pord hf0]
    intro Q
    have : dcoeff (0 : Divisor (chart₁ k E) (chart₂ k E)) Q = 0 := by rcases Q with v | v <;> rfl
    rw [this, neg_zero]
    by_cases hQ : Q = P
    · rw [hQ]; exact h5
    · exact h4 Q hQ
  · have := genus_lt_of_double h2 hF hne hP (n := (-pord P f).toNat) (by omega)
      ⟨f, hf0, by omega, h4⟩
    omega

end double

end RiemannRoch
