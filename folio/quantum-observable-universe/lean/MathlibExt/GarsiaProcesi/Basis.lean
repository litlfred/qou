import MathlibExt.GarsiaProcesi.Orbit
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.LinearAlgebra.Dimension.DivisionRing
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.Order.Interval.Finset.Fin
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.Dimension.OrzechProperty

/-!
# The Garsia–Procesi monomials are a basis

Over every commutative ring the polynomial ring in `n` variables is the direct sum of the Tanisaki
ideal and the free module on the monomials of Garsia and Procesi: `nf` is the normal form,
`ker_nf` says that its kernel is the ideal, `nf_mons` that it is the identity on the monomials.

The proof of independence is that of De Concini and Procesi. On the finite set of words with the
content of the partition a generator of the ideal agrees with a polynomial of lower degree
(`exists_lower`). So the monomials span all functions on the words, and there are as many monomials
as words (`card_words`); a relation in degree `d` modulo the ideal would be a relation between
functions. This is done over `ℚ`. The structure constants are integers, so the result descends to
`ℤ` and passes to every commutative ring.

* C. De Concini, C. Procesi, *Symmetric functions, conjugacy classes and the flag variety*,
  Invent. Math. 64 (1981).
-/

open scoped BigOperators
open Finset hiding map
open MvPolynomial

namespace GarsiaProcesi

/-! ### The rows of a partition given by its columns -/

/-- The length of row `i`. -/
def rowsOf (n : ℕ) (c : ℕ → ℕ) (i : Fin n) : ℕ := #{j ∈ range n | (i : ℕ) < c j}

lemma IsCols.le {n : ℕ} {c : ℕ → ℕ} (hc : IsCols n c) (j : ℕ) : c j ≤ n := by
  rcases lt_or_ge j n with h | h
  · exact (single_le_sum (fun _ _ => Nat.zero_le _) (mem_range.2 h)).trans_eq hc.sum
  · rw [hc.zero j h]; exact Nat.zero_le _

lemma lt_rowsOf {n : ℕ} {c : ℕ → ℕ} (hc : IsCols n c) (i : Fin n) (j : ℕ) :
    j < rowsOf n c i ↔ (i : ℕ) < c j := by
  constructor
  · intro h
    by_contra h1
    have h2 : ({j ∈ range n | (i : ℕ) < c j} : Finset ℕ) ⊆ range j := fun k hk => by
      rw [mem_filter] at hk
      rw [mem_range]
      by_contra h3
      have := hc.anti (not_lt.1 h3)
      omega
    have h3 := card_le_card h2
    rw [card_range] at h3
    exact absurd h (not_lt.2 h3)
  · intro h
    have hj : j < n := by
      by_contra h1
      rw [hc.zero j (not_lt.1 h1)] at h
      omega
    have h2 : range (j + 1) ⊆ ({j ∈ range n | (i : ℕ) < c j} : Finset ℕ) := fun k hk => by
      rw [mem_range] at hk
      rw [mem_filter, mem_range]
      exact ⟨by omega, h.trans_le (hc.anti (by omega))⟩
    have h3 := card_le_card h2
    rw [card_range] at h3
    exact h3

lemma colsOf_rowsOf {n : ℕ} {c : ℕ → ℕ} (hc : IsCols n c) : colsOf (rowsOf n c) = c := by
  funext j
  unfold colsOf
  simp only [lt_rowsOf hc]
  rw [← card_map Fin.valEmbedding]
  refine (congrArg card ?_).trans (card_range (c j))
  ext k
  simp only [mem_map, mem_filter, mem_univ, true_and, Fin.valEmbedding_apply, mem_range]
  exact ⟨by rintro ⟨i, hi, rfl⟩; exact hi, fun hk => ⟨⟨k, hk.trans_le (hc.le j)⟩, hk, rfl⟩⟩

lemma sum_rowsOf {n : ℕ} {c : ℕ → ℕ} (hc : IsCols n c) : ∑ i, rowsOf n c i = n := by
  rw [← sum_sub_eq (rowsOf n c) n, colsOf_rowsOf hc, hc.sum, sum_eq_zero, zero_add]
  intro i _
  have : rowsOf n c i ≤ n := (card_filter_le _ _).trans_eq (card_range n)
  omega

section Generic

variable {R : Type*} [CommRing R] {n : ℕ}

lemma E_homogeneous (S : Finset (Fin n)) (r : ℕ) : (E R S r).IsHomogeneous r := by
  refine IsHomogeneous.sum _ _ _ fun t ht => ?_
  have h := IsHomogeneous.prod t (fun i => (X i : MvPolynomial (Fin n) R)) (fun _ => 1)
    fun i _ => isHomogeneous_X R i
  rwa [sum_const, (mem_powersetCard.1 ht).2, smul_eq_mul, mul_one] at h

lemma mono_mul_E_homogeneous (e : Fin n →₀ ℕ) (a : R) (S : Finset (Fin n)) (r : ℕ) :
    (monomial e a * E R S r).IsHomogeneous (e.degree + r) :=
  (isHomogeneous_monomial a rfl).mul (E_homogeneous S r)

lemma map_E {R' : Type*} [CommRing R'] (φ : R →+* R') (S : Finset (Fin n)) (r : ℕ) :
    map φ (E R S r) = E R' S r := by
  simp only [E, map_sum, map_prod, map_X]

/-- The ideal is spanned by monomials times generators. -/
lemma J_le {c : ℕ → ℕ} {P : Submodule R (MvPolynomial (Fin n) R)}
    (h : ∀ (e : Fin n →₀ ℕ) (S : Finset (Fin n)) (r : ℕ), Cond c univ S r →
      monomial e 1 * E R S r ∈ P) : J R c univ ≤ P := by
  refine Submodule.span_le.2 ?_
  rintro _ ⟨g, _, S, r, hS, rfl⟩
  rw [g.as_sum, sum_mul]
  refine Submodule.sum_mem _ fun e _ => ?_
  rw [show monomial e (g.coeff e) = g.coeff e • monomial e (1 : R) by
    rw [smul_monomial, smul_eq_mul, mul_one], smul_mul_assoc]
  exact Submodule.smul_mem _ _ (h e S r hS)

lemma mono_mul_E_mem {c : ℕ → ℕ} {S : Finset (Fin n)} {r : ℕ} (hS : Cond c univ S r)
    (g : MvPolynomial (Fin n) R) : g * E R S r ∈ J R c univ :=
  mul_E_mem hS (by rw [coe_univ, supported_univ]; exact Algebra.mem_top)

/-- The ideal is homogeneous. -/
lemma hc_mem_J {c : ℕ → ℕ} {p : MvPolynomial (Fin n) R} (hp : p ∈ J R c univ) (d : ℕ) :
    homogeneousComponent d p ∈ J R c univ := by
  refine J_le (P := (J R c univ).comap (homogeneousComponent d)) (fun e S r hS => ?_) hp
  rw [Submodule.mem_comap, homogeneousComponent_of_mem
    ((mem_homogeneousSubmodule _ _).2 (mono_mul_E_homogeneous e 1 S r))]
  split_ifs
  · exact mono_mul_E_mem hS _
  · exact Submodule.zero_mem _

variable (R) in
/-- The span of the monomials of Garsia and Procesi of degree `d`. -/
noncomputable def Bd (c : ℕ → ℕ) (P : ℕ → Prop) : Submodule R (MvPolynomial (Fin n) R) :=
  Submodule.span R ((fun e => monomial e 1) '' {e | e ∈ mons (List.finRange n) c ∧ P e.degree})

lemma Bd_mono {c : ℕ → ℕ} {P Q : ℕ → Prop} (h : ∀ k, P k → Q k) :
    Bd (n := n) R c P ≤ Bd R c Q := by
  refine Submodule.span_mono ?_
  rintro _ ⟨e, ⟨he, hP⟩, rfl⟩
  exact ⟨e, ⟨he, h _ hP⟩, rfl⟩

lemma hc_mem_Bd {c : ℕ → ℕ} {p : MvPolynomial (Fin n) R} (hp : p ∈ B R (List.finRange n) c)
    (d : ℕ) : homogeneousComponent d p ∈ Bd R c (· = d) := by
  refine (Submodule.span_le (p := (Bd R c (· = d)).comap (homogeneousComponent d))).2 ?_ hp
  rintro _ ⟨e, he, rfl⟩
  show homogeneousComponent d (monomial e 1) ∈ Bd R c (· = d)
  rw [homogeneousComponent_of_mem ((mem_homogeneousSubmodule _ _).2 (isHomogeneous_monomial 1 rfl))]
  split_ifs with h
  · exact Submodule.subset_span ⟨e, ⟨he, h.symm⟩, rfl⟩
  · exact Submodule.zero_mem _

lemma mem_B_sup_J {c : ℕ → ℕ} (hc : IsCols n c) (p : MvPolynomial (Fin n) R) :
    ∃ b ∈ B R (List.finRange n) c, ∃ t ∈ J R c univ, b + t = p := by
  have h := le_span_mons (R := R) (List.finRange n) (List.nodup_finRange n) c
    (by rwa [List.length_finRange])
  have hu : (List.finRange n).toFinset = univ := by ext i; simp
  rw [hu, coe_univ, supported_univ] at h
  exact Submodule.mem_sup.1 (h (show p ∈ Subalgebra.toSubmodule ⊤ from Algebra.mem_top (R := R)))

end Generic

/-! ### Independence over `ℚ` -/

section Rat

variable {n M : ℕ}

/-- The point of `ℚ^n` given by a word. -/
def pt {ρ : Fin M → ℕ} (f : Words n ρ) (s : Fin n) : ℚ := (((f.1 s : Fin M) : ℕ) : ℚ)

instance {ρ : Fin M → ℕ} : DecidableEq (Words n ρ) :=
  inferInstanceAs (DecidableEq {f : Fin n → Fin M // content f = ρ})

/-- Restriction of polynomials to the words. -/
noncomputable def ev (ρ : Fin M → ℕ) : MvPolynomial (Fin n) ℚ →ₐ[ℚ] (Words n ρ → ℚ) :=
  Pi.algHom ℚ _ fun f => aeval (pt f)

lemma ev_apply {ρ : Fin M → ℕ} (p : MvPolynomial (Fin n) ℚ) (f : Words n ρ) :
    ev ρ p f = aeval (pt f) p := rfl

lemma pt_injective {ρ : Fin M → ℕ} : Function.Injective (pt (n := n) (ρ := ρ)) := fun _ _ h =>
  Subtype.ext (funext fun s => Fin.ext (Nat.cast_injective (R := ℚ) (congrFun h s)))

/-- Every function on the words is a polynomial. -/
lemma ev_surjective (ρ : Fin M → ℕ) : Function.Surjective (ev (n := n) ρ) := by
  have h1 : ∀ f : Words n ρ, ∃ p, ev ρ p = Pi.single f 1 := by
    intro f
    have h2 : ∀ g : Words n ρ, ∃ p, ev ρ p f = 1 ∧ (g ≠ f → ev ρ p g = 0) := by
      intro g
      by_cases hg : g = f
      · exact ⟨1, by rw [map_one]; rfl, fun h => absurd hg h⟩
      · obtain ⟨s, hs⟩ := Function.ne_iff.1 (pt_injective.ne (Ne.symm hg))
        have hs' : pt f s - pt g s ≠ 0 := sub_ne_zero.2 hs
        refine ⟨C (pt f s - pt g s)⁻¹ * (X s - C (pt g s)), ?_, fun _ => ?_⟩
        · rw [ev_apply]; simp [hs']
        · rw [ev_apply]; simp
    choose p hp1 hp2 using h2
    refine ⟨∏ g, p g, funext fun g => ?_⟩
    rw [map_prod, Finset.prod_apply]
    rcases eq_or_ne g f with rfl | hg
    · rw [Pi.single_eq_same]; exact prod_eq_one fun g' _ => hp1 g'
    · rw [Pi.single_eq_of_ne hg]; exact prod_eq_zero (mem_univ g) (hp2 g hg)
  choose p hp using h1
  intro v
  refine ⟨∑ f, v f • p f, ?_⟩
  rw [map_sum]
  simp only [map_smul, hp]
  funext g
  simp [Finset.sum_apply, Pi.single_apply]

/-- The span of the monomials of degree less than `d`. -/
noncomputable def Lt (n d : ℕ) : Submodule ℚ (MvPolynomial (Fin n) ℚ) :=
  Submodule.span ℚ ((fun e => monomial e 1) '' {e | e.degree < d})

lemma mem_Lt {d k : ℕ} {p : MvPolynomial (Fin n) ℚ} (hp : p.IsHomogeneous k) (h : k < d) :
    p ∈ Lt n d := by
  rw [p.as_sum]
  refine Submodule.sum_mem _ fun e he => ?_
  rw [show monomial e (p.coeff e) = p.coeff e • monomial e (1 : ℚ) by
    rw [smul_monomial, smul_eq_mul, mul_one]]
  refine Submodule.smul_mem _ _ (Submodule.subset_span ⟨e, ?_, rfl⟩)
  have : e.degree = k := (DFunLike.congr_fun (Finsupp.degree_eq_weight_one (R := ℕ)) e).trans
    (hp (mem_support_iff.1 he))
  show e.degree < d
  omega

variable {c : ℕ → ℕ} (hc : IsCols n c)

include hc in
/-- On the words, elements of degree `d` of the ideal agree with polynomials of lower degree. -/
lemma ev_J {p : MvPolynomial (Fin n) ℚ} (hp : p ∈ J ℚ c univ) (d : ℕ) :
    ev (rowsOf n c) (homogeneousComponent d p) ∈ (Lt n d).map (ev (rowsOf n c)).toLinearMap := by
  refine J_le (P := ((Lt n d).map (ev (rowsOf n c)).toLinearMap).comap
    ((ev (rowsOf n c)).toLinearMap ∘ₗ homogeneousComponent d)) (fun e S r hS => ?_) hp
  show ev (rowsOf n c) (homogeneousComponent d (monomial e 1 * E ℚ S r)) ∈
    (Lt n d).map (ev (rowsOf n c)).toLinearMap
  rw [homogeneousComponent_of_mem
    ((mem_homogeneousSubmodule _ _).2 (mono_mul_E_homogeneous e 1 S r))]
  split_ifs with hd
  · obtain ⟨a, ha⟩ := exists_lower (R := ℚ) (sum_rowsOf hc) S (r := r) (by
      rw [colsOf_rowsOf hc]; simpa using hS.2)
    refine ⟨∑ s ∈ range r, a s • (monomial e 1 * E ℚ S s), Submodule.sum_mem _ fun s hs =>
      Submodule.smul_mem _ _ (mem_Lt (mono_mul_E_homogeneous e 1 S s) (by
        have := mem_range.1 hs; omega)), ?_⟩
    have hE : ∀ (s : ℕ) (f : Words n (rowsOf n c)), aeval (pt f) (E ℚ S s) = eval_E (pt f) S s := by
      intro s f
      simp only [E, eval_E, map_sum, map_prod, aeval_X]
    show ev (rowsOf n c) _ = _
    funext f
    rw [ev_apply, ev_apply, map_mul, hE]
    simp only [map_sum, map_smul, map_mul, hE, smul_eq_mul]
    rw [show eval_E (pt f) S r = _ from ha f, mul_sum]
    exact sum_congr rfl fun s _ => by unfold pt; ring
  · rw [map_zero]; exact Submodule.zero_mem _

include hc in
/-- On the words, a polynomial of degree less than `d` agrees with a combination of monomials of
Garsia and Procesi of degree less than `d`. -/
lemma ev_Lt (d : ℕ) : (Lt n d).map (ev (rowsOf n c)).toLinearMap ≤
    (Bd ℚ c (· < d)).map (ev (rowsOf n c)).toLinearMap := by
  induction d using Nat.strong_induction_on with
  | _ d ih =>
    rw [Submodule.map_le_iff_le_comap]
    refine Submodule.span_le.2 ?_
    rintro _ ⟨e, he, rfl⟩
    have he : e.degree < d := he
    obtain ⟨b, hb, t, ht, hbt⟩ := mem_B_sup_J hc (monomial e (1 : ℚ))
    have h1 := congrArg (homogeneousComponent e.degree) hbt
    rw [map_add, homogeneousComponent_of_mem (m := e.degree) (n := e.degree)
      ((mem_homogeneousSubmodule _ _).2 (isHomogeneous_monomial 1 rfl)), if_pos rfl] at h1
    show ev (rowsOf n c) (monomial e 1) ∈ (Bd ℚ c (· < d)).map (ev (rowsOf n c)).toLinearMap
    rw [← h1, map_add]
    have h2 : homogeneousComponent e.degree b ∈ Bd ℚ c (· < d) :=
      Bd_mono (fun k (hk : k = e.degree) => hk ▸ he) (hc_mem_Bd hb e.degree)
    exact Submodule.add_mem _ (Submodule.mem_map_of_mem h2)
      (Submodule.map_mono (Bd_mono fun k hk => lt_trans hk he) (ih _ he (ev_J hc ht e.degree)))

/-- The number of monomials of Garsia and Procesi. -/
noncomputable def num (n : ℕ) (c : ℕ → ℕ) : ℕ := (mons (List.finRange n) c).length

/-- The exponents of the monomials of Garsia and Procesi. -/
noncomputable def ex (n : ℕ) (c : ℕ → ℕ) (k : Fin (num n c)) : Fin n →₀ ℕ :=
  (mons (List.finRange n) c).get k

lemma range_ex (n : ℕ) (c : ℕ → ℕ) (P : ℕ → Prop) :
    {e | e ∈ mons (List.finRange n) c ∧ P e.degree} = ex n c '' {k | P (ex n c k).degree} := by
  ext e
  constructor
  · rintro ⟨h, hP⟩
    obtain ⟨k, rfl⟩ := List.mem_iff_get.1 h
    exact ⟨k, hP, rfl⟩
  · rintro ⟨k, hk, rfl⟩
    exact ⟨List.get_mem _ _, hk⟩

lemma Bd_eq (R : Type*) [CommRing R] (n : ℕ) (c : ℕ → ℕ) (P : ℕ → Prop) :
    Bd R c P = Submodule.span R ((fun k => monomial (ex n c k) (1 : R)) ''
      {k | P (ex n c k).degree}) := by
  rw [Bd, range_ex, Set.image_image]

include hc in
/-- The monomials of Garsia and Procesi are independent functions on the words. -/
lemma ev_independent :
    LinearIndependent ℚ fun k => ev (rowsOf n c) (monomial (ex n c k) 1) := by
  refine linearIndependent_of_top_le_span_of_card_eq_finrank ?_ ?_
  · intro v _
    obtain ⟨p, rfl⟩ := ev_surjective (rowsOf n c) v
    have h1 : p ∈ Lt n (p.totalDegree + 1) := by
      have h := Submodule.sum_mem (Lt n (p.totalDegree + 1)) (t := range (p.totalDegree + 1))
        fun i hi => mem_Lt (homogeneousComponent_isHomogeneous i p) (mem_range.1 hi)
      rwa [sum_homogeneousComponent] at h
    obtain ⟨q, hq, h⟩ := ev_Lt hc _ (Submodule.mem_map_of_mem h1)
    rw [show ev (rowsOf n c) p = (ev (rowsOf n c)).toLinearMap q from h.symm]
    rw [SetLike.mem_coe, Bd_eq] at hq
    have h2 := Submodule.mem_map_of_mem (f := (ev (rowsOf n c)).toLinearMap) hq
    rw [Submodule.map_span, Set.image_image] at h2
    exact Submodule.span_mono (Set.image_subset_range _ _) h2
  · have h := card_words (List.finRange n) (rowsOf n c)
      (by rw [sum_rowsOf hc, List.length_finRange])
    rw [colsOf_rowsOf hc, List.length_finRange] at h
    rw [Module.finrank_fintype_fun_eq_card, h, Fintype.card_fin]
    rfl

include hc in
lemma rat_independent (z : Fin (num n c) → ℚ)
    (hz : ∑ k, z k • monomial (ex n c k) (1 : ℚ) ∈ J ℚ c univ) : z = 0 := by
  funext k
  set d := (ex n c k).degree with hd
  have hli := ev_independent hc
  have h1 : homogeneousComponent d (∑ k, z k • monomial (ex n c k) (1 : ℚ)) =
      ∑ k with (ex n c k).degree = d, z k • monomial (ex n c k) (1 : ℚ) := by
    rw [map_sum, sum_filter]
    refine sum_congr rfl fun k _ => ?_
    rw [map_smul, homogeneousComponent_of_mem
      ((mem_homogeneousSubmodule _ _).2 (isHomogeneous_monomial 1 rfl))]
    by_cases h : (ex n c k).degree = d
    · rw [if_pos h.symm, if_pos h]
    · rw [if_neg (Ne.symm h), if_neg h, smul_zero]
  have h2 := ev_Lt hc d (ev_J hc hz d)
  rw [h1, Bd_eq, Submodule.map_span, Set.image_image] at h2
  have h3 : ev (rowsOf n c) (∑ k with (ex n c k).degree = d, z k • monomial (ex n c k) (1 : ℚ)) =
      ∑ k with (ex n c k).degree = d, z k • ev (rowsOf n c) (monomial (ex n c k) 1) := by
    rw [map_sum]; exact sum_congr rfl fun k _ => map_smul _ _ _
  rw [h3] at h2
  have h4 := hli.disjoint_span_image (s := {k | (ex n c k).degree = d})
    (t := {k | (ex n c k).degree < d}) (Set.disjoint_left.2 fun k hk hk' => by
      simp only [Set.mem_setOf_eq] at hk hk'; omega)
  have h5 := Submodule.disjoint_def.1 h4 _ (Submodule.sum_mem _ fun k hk =>
    Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, (mem_filter.1 hk).2, rfl⟩)) h2
  exact linearIndependent_iff'.1 hli _ z h5 k (mem_filter.2 ⟨mem_univ k, rfl⟩)

end Rat

/-! ### The normal form over a commutative ring -/

section NormalForm

variable {n : ℕ} {c : ℕ → ℕ}

lemma map_J {R R' : Type*} [CommRing R] [CommRing R'] (φ : R →+* R')
    {p : MvPolynomial (Fin n) R} (hp : p ∈ J R c univ) : map φ p ∈ J R' c univ := by
  induction hp using Submodule.span_induction with
  | mem p hp =>
    obtain ⟨g, _, S, r, hS, rfl⟩ := hp
    rw [map_mul, map_E]
    exact mono_mul_E_mem hS _
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add p q _ _ hp hq => rw [map_add]; exact Submodule.add_mem _ hp hq
  | smul r p _ hp =>
    rw [smul_eq_C_mul, map_mul, map_C, ← smul_eq_C_mul]; exact Submodule.smul_mem _ _ hp

lemma int_independent (hc : IsCols n c) (z : Fin (num n c) → ℤ)
    (hz : ∑ k, z k • monomial (ex n c k) (1 : ℤ) ∈ J ℤ c univ) : z = 0 := by
  have h := map_J (Int.castRingHom ℚ) hz
  have h1 := rat_independent hc (fun k => (z k : ℚ)) (by
    convert h using 1
    rw [map_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [smul_monomial, smul_monomial, map_monomial]
    simp)
  funext k
  exact Int.cast_injective (α := ℚ) ((congrFun h1 k).trans Int.cast_zero.symm)

lemma exists_coords (hc : IsCols n c) (R : Type*) [CommRing R] (p : MvPolynomial (Fin n) R) :
    ∃ z : Fin (num n c) → R, p - ∑ k, z k • monomial (ex n c k) (1 : R) ∈ J R c univ := by
  obtain ⟨b, hb, t, ht, rfl⟩ := mem_B_sup_J hc p
  have h1 : b ∈ Submodule.span R (Set.range fun k => monomial (ex n c k) (1 : R)) := by
    refine Submodule.span_mono ?_ hb
    rintro _ ⟨e, he, rfl⟩
    obtain ⟨k, rfl⟩ := List.mem_iff_get.1 he
    exact ⟨k, rfl⟩
  obtain ⟨z, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun R).1 h1
  exact ⟨z, by rwa [add_sub_cancel_left]⟩

/-- The integers that write the monomial `x^e` in the monomials of Garsia and Procesi. -/
noncomputable def coords (hc : IsCols n c) (e : Fin n →₀ ℕ) : Fin (num n c) → ℤ :=
  (exists_coords hc ℤ (monomial e 1)).choose

variable (R : Type*) [CommRing R]

/-- **The normal form** of a polynomial modulo the Tanisaki ideal. -/
noncomputable def nf (hc : IsCols n c) : MvPolynomial (Fin n) R →ₗ[R] (Fin (num n c) → R) :=
  (basisMonomials (Fin n) R).constr R fun e k => (coords hc e k : R)

lemma nf_monomial (hc : IsCols n c) (e : Fin n →₀ ℕ) :
    nf R hc (monomial e 1) = fun k => (coords hc e k : R) := by
  have := (basisMonomials (Fin n) R).constr_basis R (fun e k => (coords hc e k : R)) e
  rwa [coe_basisMonomials] at this

lemma nf_map (hc : IsCols n c) (p : MvPolynomial (Fin n) ℤ) :
    nf R hc (map (Int.castRingHom R) p) = fun k => (nf ℤ hc p k : R) := by
  induction p using MvPolynomial.induction_on' with
  | monomial e a =>
    rw [map_monomial, show monomial e ((Int.castRingHom R) a) = (a : R) • monomial e (1 : R) by
      rw [smul_monomial, smul_eq_mul, mul_one]; rfl,
      show monomial e a = a • monomial e (1 : ℤ) by rw [smul_monomial, smul_eq_mul, mul_one],
      map_smul, map_smul, nf_monomial, nf_monomial]
    funext k
    simp
  | add p q hp hq =>
    rw [map_add, map_add, hp, hq, map_add]
    funext k
    simp

lemma sub_nf_int (hc : IsCols n c) (p : MvPolynomial (Fin n) ℤ) :
    p - ∑ k, nf ℤ hc p k • monomial (ex n c k) (1 : ℤ) ∈ J ℤ c univ := by
  induction p using MvPolynomial.induction_on' with
  | monomial e a =>
    have h := Submodule.smul_mem _ a (exists_coords hc ℤ (monomial e 1)).choose_spec
    rw [show monomial e a = a • monomial e (1 : ℤ) by rw [smul_monomial, smul_eq_mul, mul_one],
      map_smul, nf_monomial]
    rw [smul_sub, smul_sum] at h
    convert h using 3
    rw [Pi.smul_apply, smul_assoc]; rfl
  | add p q hp hq =>
    have h := Submodule.add_mem _ hp hq
    rw [map_add]
    convert h using 1
    simp only [Pi.add_apply, add_smul, sum_add_distrib]
    ring

lemma nf_int_J (hc : IsCols n c) {p : MvPolynomial (Fin n) ℤ} (hp : p ∈ J ℤ c univ) :
    nf ℤ hc p = 0 := by
  refine int_independent hc _ ?_
  have h := Submodule.sub_mem _ hp (sub_nf_int hc p)
  rwa [sub_sub_cancel] at h

/-- **The monomials of Garsia and Procesi are their own normal forms.** -/
theorem nf_mons (hc : IsCols n c) (k : Fin (num n c)) :
    nf R hc (monomial (ex n c k) 1) = Pi.single k 1 := by
  have h1 : nf ℤ hc (monomial (ex n c k) 1) = Pi.single k 1 := by
    have h := sub_nf_int hc (monomial (ex n c k) 1)
    rw [← sub_eq_zero, ← neg_eq_zero, neg_sub]
    refine int_independent hc _ ?_
    convert h using 1
    simp only [Pi.sub_apply, sub_smul, sum_sub_distrib]
    congr 1
    rw [sum_eq_single k (fun k' _ h => by rw [Pi.single_eq_of_ne h, zero_smul])
      (fun h => absurd (mem_univ k) h), Pi.single_eq_same, one_smul]
  have h2 := nf_map R hc (monomial (ex n c k) 1)
  rw [map_monomial, map_one, h1] at h2
  rw [h2]
  funext k'
  rcases eq_or_ne k' k with rfl | h
  · simp
  · simp [h]

/-- **The kernel of the normal form is the Tanisaki ideal**, over every commutative ring. -/
theorem ker_nf (hc : IsCols n c) : LinearMap.ker (nf R hc) = J R c univ := by
  have h1 : J R c univ ≤ LinearMap.ker (nf R hc) := J_le fun e S r hS => by
    rw [LinearMap.mem_ker]
    have h := nf_map R hc (monomial e 1 * E ℤ S r)
    rw [map_mul, map_E, map_monomial, map_one, nf_int_J hc (mono_mul_E_mem hS _)] at h
    rw [h]
    funext k
    simp
  refine le_antisymm (fun p hp => ?_) h1
  obtain ⟨z, hz⟩ := exists_coords hc R p
  have h2 := h1 hz
  rw [LinearMap.mem_ker, map_sub, LinearMap.mem_ker.1 hp, zero_sub, neg_eq_zero, map_sum] at h2
  have h3 : z = 0 := by
    rw [← h2]
    funext k
    simp only [map_smul, nf_mons]
    simp [Finset.sum_apply, Pi.single_apply]
  rw [h3] at hz
  simpa using hz

end NormalForm

end GarsiaProcesi
