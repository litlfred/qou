import MathlibExt.CompactQuantum.Coamenable

/-!
# Polynomial growth implies coamenability

Let the coefficients of a unitary corepresentation `u` with self-adjoint character generate the
algebra of a compact quantum group. The ball of radius `k` is the set of all irreducible
corepresentations `r` contained in `u^{⊗m}` for some `m ≤ k`, and its volume is
`b_k = ∑ (dim r)²` (`volume`). If `b_k` is bounded by a polynomial in `k`, the quantum group is
coamenable (`coamenable_of_polynomialGrowth`).

*Why.* Write `u^{⊗k} = ∑ m_k(r) r`. The counit gives `n^k = ∑ m_k(r) dim r`, and orthogonality gives
`h(χ^{2k}) = ∑ m_k(r)²`. By the inequality of Cauchy and Schwarz `n^{2k} ≤ h(χ^{2k}) b_k`. A
polynomial does not change the rate of growth, so `n` is the bound of `χ` on `L²`
(`coamenable_iff_form`).

The scalars are an archimedean ordered commutative ring `K` and a domain `R` over it with a real
part. No completion and no limit is used.

-- Ref: [banicavergnioux2009] Proposition 2.1.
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

namespace Corep

variable {R : Type*} [CommRing R] {A : Type u} [Ring A] [Bialgebra R A]

/-- The index set of the `k`-th tensor power. -/
def TensorIndex (ι : Type w) : ℕ → Type w
  | 0 => PUnit
  | k + 1 => TensorIndex ι k × ι

instance TensorIndex.fintype (ι : Type w) [Fintype ι] : ∀ k, Fintype (TensorIndex ι k)
  | 0 => inferInstanceAs (Fintype PUnit)
  | k + 1 =>
    haveI := TensorIndex.fintype ι k
    inferInstanceAs (Fintype (TensorIndex ι k × ι))

instance TensorIndex.decidableEq (ι : Type w) [DecidableEq ι] : ∀ k, DecidableEq (TensorIndex ι k)
  | 0 => inferInstanceAs (DecidableEq PUnit)
  | k + 1 =>
    haveI := TensorIndex.decidableEq ι k
    inferInstanceAs (DecidableEq (TensorIndex ι k × ι))

variable {ι : Type w} [Fintype ι]

/-- The tensor power `u^{⊗k}`. -/
def tensorPower (u : Corep R A ι) : ∀ k, Corep R A (TensorIndex ι k)
  | 0 =>
    { mat := fun _ _ => 1
      comul_mat := fun _ _ => by
        rw [Bialgebra.comul_one, Algebra.TensorProduct.one_def]
        exact (Fintype.sum_unique (ι := PUnit) fun _ => (1 : A) ⊗ₜ[R] (1 : A)).symm }
  | k + 1 => (tensorPower u k).tensor u

theorem character_tensorPower [StarRing R] [StarRing A] [StarModule R A] (u : Corep R A ι) (k : ℕ) :
    (u.tensorPower k).character = u.character ^ k := by
  induction k with
  | zero => exact (Fintype.sum_unique (ι := PUnit) fun _ => (1 : A)).trans (pow_zero _).symm
  | succ k ih => rw [pow_succ, ← ih]; exact character_tensor (u.tensorPower k) u

end Corep

namespace HaarAlgebra

variable {R : Type*} [CommRing R] [StarRing R] {A : Type u} [Ring A] [StarRing A] [Bialgebra R A]
variable [StarModule R A] (G : HaarAlgebra.{u, v, w} R A) {ι : Type w} [Fintype ι] [DecidableEq ι]

/-- The ball of radius `k`: the irreducible corepresentations contained in `u^{⊗m}` for some
`m ≤ k`, that is, those of length at most `k`. -/
def ball (u : Corep R A ι) (k : ℕ) : Set G.Irr := {r | ∃ m ≤ k, G.mult (u.tensorPower m) r ≠ 0}

theorem finite_ball (u : Corep R A ι) (k : ℕ) : (G.ball u k).Finite := by
  refine ((Set.finite_Iic k).biUnion fun m _ => G.finite_mult (u.tensorPower m)).subset ?_
  rintro r ⟨m, hm, hr⟩
  exact Set.mem_biUnion hm hr

/-- The volume of the ball: `b_k = ∑ (dim r)²` over all `r` of length at most `k`. -/
noncomputable def volume (u : Corep R A ι) (k : ℕ) : ℕ :=
  ∑ r ∈ (G.finite_ball u k).toFinset, Fintype.card (G.J r) ^ 2

/-- Polynomial growth: the volumes of the balls are bounded by a polynomial in the radius. -/
def PolynomialGrowth (u : Corep R A ι) : Prop :=
  ∃ C d : ℕ, ∀ k, G.volume u k ≤ C * (k + 1) ^ d

end HaarAlgebra

namespace PositiveHaarAlgebra

open WeightedGraph RealPart

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable {R : Type*} [CommRing R] [StarRing R] [Algebra K R] [RealPart K R]
variable {A : Type u} [Ring A] [StarRing A] [Bialgebra R A] [StarModule R A]
variable (G : PositiveHaarAlgebra.{u, v, w} K R A)
variable {ι : Type w} [Fintype ι] [DecidableEq ι] {u : UnitaryCorep R A ι}

/-- If the constituents of every power `χ^p` of the character have `∑ (dim r)² ≤ (p + 1)^d`, the
quantum group is coamenable. -/
theorem coamenable_of_sum_sq_le [IsDomain R] [Archimedean K] (hu : Generates u)
    (hχ : star u.character = u.character) (d : ℕ)
    (h : ∀ p : ℕ, ∃ x : G.Irr →₀ K, G.combK x = u.character ^ p ∧
      ∑ a ∈ x.support, (Fintype.card (G.J a) : K) ^ 2 ≤ ((p : K) + 1) ^ d) : G.Coamenable := by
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
      G.nsq (u.character ^ p) * ((p : K) + 1) ^ d := by
    intro p
    haveI := G.faithful
    obtain ⟨x, hc, e4⟩ := h p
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
    rw [← pow_mul, mul_comm 2, pow_mul, ← e1, e2]
    exact (sum_mul_sq_le_sq_mul_sq _ _ _).trans
      (mul_le_mul_of_nonneg_left e4 (sum_nonneg fun _ _ => sq_nonneg _))
  have h2 : (m * n) ^ 2 ≤ r ^ 2 :=
    le_of_pow_le_mul_poly (by positivity) (d) fun p => by
      calc ((m * n) ^ 2) ^ p = (m ^ 2) ^ p * (n ^ 2) ^ p := by ring
        _ ≤ (m ^ 2) ^ p * (G.nsq (u.character ^ p) * ((p : K) + 1) ^ d) :=
          mul_le_mul_of_nonneg_left (hlow p) (by positivity)
        _ = (m ^ 2) ^ p * G.nsq (u.character ^ p) * ((p : K) + 1) ^ d := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_right (hmom p) (by positivity)
  have := le_of_sq_le_sq h2 h1.le
  linarith

/-- **Polynomial growth implies coamenability.** -/
theorem coamenable_of_polynomialGrowth [IsDomain R] [Archimedean K] (hu : Generates u)
    (hχ : star u.character = u.character) (h : G.PolynomialGrowth u.toCorep) : G.Coamenable := by
  obtain ⟨C, d, hC⟩ := h
  refine G.coamenable_of_sum_sq_le hu hχ (C + d) fun p => ?_
  rcases Nat.eq_zero_or_pos p with rfl | hp
  · refine ⟨Finsupp.single G.triv 1, ?_, ?_⟩
    · rw [combK_single, map_one, one_smul, pow_zero]; exact G.chi_triv
    · have hc : (Fintype.card (G.J G.triv) : K) = 1 := by
        apply injective_algebraMap K R
        rw [map_natCast, map_one, ← counit_chi, G.chi_triv, Bialgebra.counit_one]
      refine (sum_le_sum_of_subset_of_nonneg Finsupp.support_single_subset
        fun _ _ _ => sq_nonneg _).trans ?_
      rw [sum_singleton, hc]; simp
  · refine ⟨G.multFK (u.toCorep.tensorPower p), ?_, ?_⟩
    · rw [← character_eq_combK, Corep.character_tensorPower]
    · have h1 : ∑ a ∈ (G.multFK (u.toCorep.tensorPower p)).support, Fintype.card (G.J a) ^ 2 ≤
          G.volume u.toCorep p := by
        refine sum_le_sum_of_subset fun a ha => ?_
        rw [Set.Finite.mem_toFinset]
        refine ⟨p, le_rfl, fun h0 => Finsupp.mem_support_iff.1 ha ?_⟩
        apply injective_algebraMap K R
        rw [map_zero]; exact (G.algebraMap_multK _ a).trans h0
      have h2 : C ≤ (p + 1) ^ C :=
        (Nat.lt_two_pow_self).le.trans (Nat.pow_le_pow_left (by omega) C)
      have h3 := (h1.trans (hC p)).trans (Nat.mul_le_mul_right _ h2)
      rw [← pow_add] at h3
      exact_mod_cast h3

end PositiveHaarAlgebra

end MathlibExt
