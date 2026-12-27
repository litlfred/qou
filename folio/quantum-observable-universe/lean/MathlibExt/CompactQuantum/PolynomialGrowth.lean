import MathlibExt.CompactQuantum.Coamenable
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition

/-!
# A commutative compact quantum group is coamenable: polynomial growth

Let `A` be commutative, and let the coefficients of a unitary corepresentation `u` of dimension `n`
with self-adjoint character `χ` generate it. The coefficients of the `m`-th tensor power of `u` are
products of `m` of the `n²` coefficients of `u`. Because `A` is commutative, there are at most
`(m + 1)^(n²)` such products. Each irreducible `a` in the `m`-th power has `(dim a)²` linearly
independent coefficients, a nonzero multiple of each in the span of these products. So

  `∑ (dim a)² ≤ (m + 1)^(n²)`   (`sum_sq_power_le`).

With `χ^m = ∑ x_a χ_a`, the counit gives `n^m = ∑ x_a dim a`, and the inequality of Cauchy and
Schwarz gives `n^(2m) ≤ h(χ^(2m)) (m + 1)^(n²)`. A polynomial does not change the rate of growth, so
`n` is the bound of `χ` on `L²`, and `G` is coamenable by `coamenable_iff_form`.

The source takes the amenability of `C(G)` as known. This proof uses no point of the group, no
completion and no analysis: the scalars are an archimedean ordered commutative ring `K` and a domain
`R` over it with a real part.

-- Ref: [banica1998-quantum-subfactors] Corollary 6.2.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset TensorProduct Coalgebra

namespace MathlibExt

universe u v w

/-- If `a^m ≤ b^m (m + 1)^k` for all `m`, then `a ≤ b`. -/
theorem le_of_pow_le_mul_poly {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [Archimedean K] {a b : K} (hb : 0 < b) (k : ℕ)
    (h : ∀ m : ℕ, a ^ m ≤ b ^ m * ((m : K) + 1) ^ k) : a ≤ b := by
  by_contra hlt
  rw [not_le] at hlt
  have hd : 0 < a - b := sub_pos.2 hlt
  have ha := hb.trans hlt
  have key : ∀ m : ℕ, b ^ m * (b + m * (a - b)) ≤ a ^ m * b := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      have h1 := mul_le_mul_of_nonneg_left ih ha.le
      have h2 : 0 ≤ b ^ m * (m * (a - b) ^ 2) := by positivity
      have h3 : b ^ (m + 1) * (b + ((m + 1 : ℕ) : K) * (a - b)) + b ^ m * (m * (a - b) ^ 2) =
          a * (b ^ m * (b + m * (a - b))) := by push_cast; ring
      have h4 : a ^ (m + 1) * b = a * (a ^ m * b) := by ring
      linarith
  obtain ⟨n, hn⟩ := Archimedean.arch b hd
  rw [nsmul_eq_mul] at hn
  have hn0 : 0 < n := by
    rcases n.eq_zero_or_pos with rfl | h0
    · simp at hn; linarith
    · exact h0
  set c : ℕ := (k + 1) * n with hc
  have hc1 : 1 ≤ c := Nat.mul_pos k.succ_pos hn0
  have main : ∀ p : ℕ, p + 1 ≤ c ^ k := by
    intro p
    have h1 : b ^ (n * p) * (b * (p + 1)) ≤ a ^ (n * p) * b := by
      refine le_trans (mul_le_mul_of_nonneg_left ?_ (by positivity)) (key (n * p))
      push_cast
      nlinarith [mul_le_mul_of_nonneg_left hn (Nat.cast_nonneg (α := K) p)]
    have h2 : b ^ (n * p) * ((p : K) + 1) ≤ a ^ (n * p) :=
      le_of_mul_le_mul_right (by linarith) hb
    have h3 := pow_le_pow_left₀ (by positivity) h2 (k + 1)
    rw [mul_pow, ← pow_mul, ← pow_mul] at h3
    have h4 := le_of_mul_le_mul_left (h3.trans (h _)) (by positivity)
    have h5 : (p + 1) ^ (k + 1) ≤ (n * p * (k + 1) + 1) ^ k := by exact_mod_cast h4
    have h6 : (n * p * (k + 1) + 1) ^ k ≤ (c * (p + 1)) ^ k :=
      Nat.pow_le_pow_left (by rw [hc] at hc1 ⊢; nlinarith) k
    have h7 := h5.trans h6
    rw [mul_pow, pow_succ, mul_comm] at h7
    exact Nat.le_of_mul_le_mul_right h7 (by positivity)
  have := main (c ^ k)
  omega

namespace HaarAlgebra

variable {R : Type*} [CommRing R] [StarRing R] {A : Type u} [Ring A] [StarRing A] [Bialgebra R A]
  [StarModule R A]
variable (G : HaarAlgebra.{u, v, w} R A)

theorem coord_right (a : G.Irr) (r l : G.J a) (x : A) :
    TensorProduct.rid R A ((G.coord a r l).lTensor A (comul x)) =
      ∑ p, G.coord a p l x • (G.irr a).mat p r := by
  have : (TensorProduct.rid R A).toLinearMap ∘ₗ (G.coord a r l).lTensor A ∘ₗ comul =
      ∑ p, (G.coord a p l).smulRight ((G.irr a).mat p r) := by
    refine G.basis.ext ?_
    rintro ⟨b, p, q⟩
    rw [G.basis_apply]
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, (G.irr b).comul_mat, map_sum,
      LinearMap.lTensor_tmul, TensorProduct.rid_tmul, LinearMap.sum_apply,
      LinearMap.smulRight_apply]
    by_cases h : b = a
    · subst h
      simp only [G.coord_self, ite_smul, one_smul, zero_smul]
      by_cases h1 : q = l <;> simp [h1]
    · simp only [G.coord_ne h, zero_smul, sum_const_zero]
  have h2 := LinearMap.congr_fun this x
  simpa [LinearMap.sum_apply] using h2

/-- If the irreducible corepresentation `a` occurs in `v`, then a nonzero multiple of each of its
coefficients is a combination of the coefficients of `v`. -/
theorem smul_mat_mem_span {κ : Type w} [Fintype κ] [DecidableEq κ] (v : Corep R A κ) (a : G.Irr)
    (ha : G.mult v a ≠ 0) : ∃ c : R, c ≠ 0 ∧ ∀ t r, c • (G.irr a).mat t r ∈
      Submodule.span R (Set.range fun p : κ × κ => v.mat p.1 p.2) := by
  obtain ⟨o⟩ := G.nonemptyJ a
  have h1 : ∃ i, G.coord a o o (v.mat i i) ≠ 0 := by
    by_contra hn
    push_neg at hn
    apply ha
    rw [← if_pos (c := o = o) (t := G.mult v a) (e := 0) rfl, ← G.coord_character,
      Corep.character, map_sum]
    exact sum_eq_zero fun i _ => hn i
  obtain ⟨i₀, hi⟩ := h1
  refine ⟨_, hi, fun t r => ?_⟩
  have h2 : ∀ i, ∑ k, G.coord a r o (v.mat k i₀) • v.mat i k =
      ∑ p, G.coord a p o (v.mat i i₀) • (G.irr a).mat p r := fun i => by
    rw [← G.coord_right, v.comul_mat]; simp
  have h3 : ∀ p, ∑ i, G.coord a o t (v.mat i₀ i) * G.coord a p o (v.mat i i₀) =
      if t = p then G.coord a o o (v.mat i₀ i₀) else 0 := fun p => by
    have := G.coord_comul a o t p o (v.mat i₀ i₀)
    rw [v.comul_mat] at this
    simpa only [map_sum, TensorProduct.map_tmul, TensorProduct.lid_tmul, smul_eq_mul] using this
  have h4 : ∑ i, G.coord a o t (v.mat i₀ i) • ∑ k, G.coord a r o (v.mat k i₀) • v.mat i k =
      G.coord a o o (v.mat i₀ i₀) • (G.irr a).mat t r := by
    simp only [h2, smul_sum, smul_smul]
    rw [sum_comm]
    simp only [← sum_smul, h3, ite_smul, zero_smul]
    simp
  rw [← h4]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ <| Submodule.sum_mem _ fun k _ =>
    Submodule.smul_mem _ _ <| Submodule.subset_span ⟨(i, k), rfl⟩

/-- The squares of the dimensions of the irreducible constituents of `v` add up to at most the
number of elements that span its coefficients. -/
theorem sum_card_sq_le [IsDomain R] {κ : Type w} [Fintype κ] [DecidableEq κ] (v : Corep R A κ)
    (S : Finset G.Irr) (hS : ∀ a ∈ S, G.mult v a ≠ 0) (M : Finset A)
    (hM : ∀ i j, v.mat i j ∈ Submodule.span R (M : Set A)) :
    ∑ a ∈ S, Fintype.card (G.J a) ^ 2 ≤ #M := by
  have h1 : ∀ a : S, ∃ c : R, c ≠ 0 ∧ ∀ t r, c • (G.irr a.1).mat t r ∈
      Submodule.span R (M : Set A) := fun a => by
    obtain ⟨c, hc, h⟩ := G.smul_mat_mem_span v a.1 (hS _ a.2)
    exact ⟨c, hc, fun t r => Submodule.span_le.2 (by rintro _ ⟨p, rfl⟩; exact hM _ _) (h t r)⟩
  choose c hc h using h1
  haveI := Module.Free.of_basis G.basis
  haveI : NoZeroSMulDivisors R A := Module.Free.noZeroSMulDivisors R A
  set C := ∏ a, c a
  have hC : C ≠ 0 := prod_ne_zero_iff.2 fun a _ => hc a
  let e : (Σ a : S, G.J a.1 × G.J a.1) → Σ a, G.J a × G.J a := fun p => ⟨p.1.1, p.2⟩
  have he : Function.Injective e := by
    rintro ⟨⟨a, ha⟩, p⟩ ⟨⟨b, hb⟩, q⟩ h
    simp only [e, Sigma.mk.injEq] at h
    obtain ⟨rfl, h⟩ := h
    simpa using h
  have hli := (G.basis.linearIndependent.comp e he).map' (LinearMap.lsmul R A C)
    (LinearMap.ker_eq_bot.2 (smul_right_injective A hC))
  have hle := linearIndependent_le_span_aux' _ hli (M : Set A) (by
    rintro _ ⟨⟨a, t, r⟩, rfl⟩
    change C • G.basis ⟨a.1, t, r⟩ ∈ _
    rw [G.basis_apply, show C = (∏ b ∈ univ.erase a, c b) * c a from
      (prod_erase_mul _ _ (mem_univ a)).symm, mul_smul]
    exact Submodule.smul_mem _ _ (h a t r))
  rw [Fintype.card_sigma] at hle
  simp only [Fintype.card_prod, Fintype.card_coe, coe_sort_coe] at hle
  rw [← sum_coe_sort]
  simpa only [sq] using hle

end HaarAlgebra

/-- The tensor power of a corepresentation of a commutative bialgebra. -/
def Corep.power {R : Type*} [CommRing R] {A : Type u} [CommRing A] [Bialgebra R A]
    {ι : Type w} [Fintype ι] [DecidableEq ι] (u : Corep R A ι) (m : ℕ) : Corep R A (Fin m → ι) where
  mat i j := ∏ t, u.mat (i t) (j t)
  comul_mat i j := by
    have h1 : ∀ (s : Finset (Fin m)) (y z : Fin m → A),
        ∏ t ∈ s, y t ⊗ₜ[R] z t = (∏ t ∈ s, y t) ⊗ₜ[R] ∏ t ∈ s, z t := fun s y z => by
      induction s using Finset.cons_induction with
      | empty => rfl
      | cons a s ha ih => rw [prod_cons, prod_cons, prod_cons, ih,
        Algebra.TensorProduct.tmul_mul_tmul]
    have h2 : comul (R := R) (∏ t, u.mat (i t) (j t)) = ∏ t, comul (R := R) (u.mat (i t) (j t)) :=
      map_prod (Bialgebra.comulAlgHom R A) _ _
    rw [h2]
    simp only [u.comul_mat, prod_univ_sum, Fintype.piFinset_univ, h1]

theorem Corep.character_power {R : Type*} [CommRing R] {A : Type u} [CommRing A] [Bialgebra R A]
    {ι : Type w} [Fintype ι] [DecidableEq ι] (u : Corep R A ι) (m : ℕ) :
    (u.power m).character = u.character ^ m := by
  rw [Corep.character, Corep.character, ← Fin.prod_const, prod_univ_sum, Fintype.piFinset_univ]; rfl

namespace PositiveHaarAlgebra

open WeightedGraph RealPart

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable {R : Type*} [CommRing R] [StarRing R] [Algebra K R] [RealPart K R]
variable {A : Type u} [CommRing A] [StarRing A] [Bialgebra R A] [StarModule R A]
variable (G : PositiveHaarAlgebra.{u, v, w} K R A)
variable {ι : Type w} [Fintype ι] [DecidableEq ι] {u : UnitaryCorep R A ι}

/-- The coefficients of the `m`-th power are among `(m + 1)^(n²)` monomials. -/
theorem sum_sq_power_le [IsDomain R] [DecidableEq A] (u : Corep R A ι) (m : ℕ) :
    ∑ a ∈ (G.multFK (u.power m)).support, Fintype.card (G.J a) ^ 2 ≤
      (m + 1) ^ Fintype.card (ι × ι) := by
  let M : Finset A := univ.image fun n : ι × ι → Fin (m + 1) => ∏ p, u.mat p.1 p.2 ^ (n p : ℕ)
  refine (G.sum_card_sq_le (u.power m) _ (fun a ha h0 => ?_) M fun i j => ?_).trans ?_
  · refine Finsupp.mem_support_iff.1 ha (injective_algebraMap K R ?_)
    rw [map_zero]; exact (G.algebraMap_multK _ a).trans h0
  · refine Submodule.subset_span (mem_coe.2 (mem_image.2
      ⟨fun p => ⟨#{t | (i t, j t) = p}, Nat.lt_succ_of_le ((card_le_univ _).trans (by simp))⟩,
        mem_univ _, ?_⟩))
    change _ = ∏ t, u.mat (i t) (j t)
    rw [← prod_fiberwise (s := univ) (g := fun t => (i t, j t))]
    refine prod_congr rfl fun p _ => ?_
    rw [← prod_const]
    refine prod_congr rfl fun t ht => ?_
    rw [← (mem_filter.1 ht).2]
  · refine card_image_le.trans ?_
    simp

/-- **A commutative quantum group is coamenable** (the case of a self-adjoint character). The
dimensions of the constituents of the powers of `u` grow like a polynomial, because the algebra is
commutative and finitely generated. -/
theorem coamenable_of_comm_selfAdjoint [IsDomain R] [Archimedean K] [DecidableEq A]
    (hu : Generates u) (hχ : star u.character = u.character) : G.Coamenable := by
  refine (G.coamenable_iff_form hu hχ).2 fun ε m hε hm => ?_
  by_contra hn
  simp only [not_exists, not_and, not_le] at hn
  set n : K := (Fintype.card ι : K) with hdn
  rcases lt_or_ge 0 (m * n - ε) with h1 | h1
  swap
  · have h2 := hn (Finsupp.single G.triv 1) (by simp)
    have h3 := mul_nonneg hm.le ((G.fusionGraph hχ).form_single_nonneg G.triv)
    linarith [mul_nonneg (neg_nonneg.2 h1) (ip_self_nonneg (Finsupp.single G.triv (1 : K)))]
  set r := m * n - ε
  have hform : ∀ x, m * ip x ((G.fusionGraph hχ).op x) ≤ r * ip x x := fun x => by
    rcases eq_or_ne x 0 with rfl | hx
    · simp [ip]
    · exact (hn x hx).le
  have hmom : ∀ p : ℕ, (m ^ 2) ^ p * G.nsq (u.character ^ p) ≤ (r ^ 2) ^ p := by
    intro p
    induction p with
    | zero => simp [G.nsq_one]
    | succ p ih =>
      have e1 := G.nsq_character_mul_le hχ hm h1 hform (u.character ^ p)
      rw [← pow_succ'] at e1
      calc _ = (m ^ 2) ^ p * (m ^ 2 * G.nsq (u.character ^ (p + 1))) := by ring
        _ ≤ (m ^ 2) ^ p * (r ^ 2 * G.nsq (u.character ^ p)) :=
          mul_le_mul_of_nonneg_left e1 (by positivity)
        _ = r ^ 2 * ((m ^ 2) ^ p * G.nsq (u.character ^ p)) := by ring
        _ ≤ r ^ 2 * (r ^ 2) ^ p := mul_le_mul_of_nonneg_left ih (by positivity)
        _ = _ := by ring
  have hlow : ∀ p : ℕ, (n ^ 2) ^ p ≤
      G.nsq (u.character ^ p) * ((p : K) + 1) ^ Fintype.card (ι × ι) := by
    intro p
    haveI := G.faithful
    set x := G.multFK (u.toCorep.power p) with hx
    have hc : G.combK x = u.character ^ p := by
      rw [hx, ← character_eq_combK, Corep.character_power]
    have e1 : ∑ a ∈ x.support, x a * (Fintype.card (G.J a) : K) = n ^ p := by
      have h := congrArg (counit (R := R)) hc
      rw [Bialgebra.counit_pow, u.counit_character, combK_apply, Finsupp.sum, map_sum] at h
      simp only [map_smul, counit_chi, smul_eq_mul] at h
      apply injective_algebraMap K R
      rw [map_sum, map_pow, map_natCast, ← h]
      exact sum_congr rfl fun b _ => by rw [map_mul, map_natCast]
    have e2 : G.nsq (u.character ^ p) = ∑ a ∈ x.support, x a ^ 2 := by
      rw [← hc, nsq, re_combK, ip, Finsupp.sum]
      exact sum_congr rfl fun a _ => (sq _).symm
    have e3 := G.sum_sq_power_le u.toCorep p
    have e4 : ∑ a ∈ x.support, (Fintype.card (G.J a) : K) ^ 2 ≤
        ((p : K) + 1) ^ Fintype.card (ι × ι) := by exact_mod_cast e3
    rw [← pow_mul, mul_comm 2, pow_mul, ← e1, e2]
    exact (sum_mul_sq_le_sq_mul_sq _ _ _).trans
      (mul_le_mul_of_nonneg_left e4 (sum_nonneg fun _ _ => sq_nonneg _))
  have h2 : (m * n) ^ 2 ≤ r ^ 2 :=
    le_of_pow_le_mul_poly (by positivity) (Fintype.card (ι × ι)) fun p => by
      calc ((m * n) ^ 2) ^ p = (m ^ 2) ^ p * (n ^ 2) ^ p := by ring
        _ ≤ (m ^ 2) ^ p * (G.nsq (u.character ^ p) * ((p : K) + 1) ^ Fintype.card (ι × ι)) :=
          mul_le_mul_of_nonneg_left (hlow p) (by positivity)
        _ = (m ^ 2) ^ p * G.nsq (u.character ^ p) * ((p : K) + 1) ^ Fintype.card (ι × ι) := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_right (hmom p) (by positivity)
  have := le_of_sq_le_sq h2 h1.le
  linarith

end PositiveHaarAlgebra

end MathlibExt
