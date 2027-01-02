import MathlibExt.Sl2Classification
import MathlibExt.WeightProjections
import Mathlib.Algebra.Group.ForwardDiff
import Mathlib.LinearAlgebra.Charpoly.ToMatrix
import Mathlib.LinearAlgebra.Eigenspace.Basic
import Mathlib.Data.Int.Interval

/-!
# The weight decomposition of an `𝔰𝔩₂`-module over a commutative ring

Let `K` be a commutative ring that contains `ℚ`, and let `e, f, h` be elements of a `K`-algebra with `[e, f] = h`,
`[h, e] = 2e`, `[h, f] = −2f`.

* `aeval_nod_eq_zero`: if `e^N = 0 = f^N`, then `∏_{|w| ≤ N} (h − w) = 0`. So `h` is diagonalisable with integer
  eigenvalues. No module, and no finiteness, is involved.
* `isNilpotent_of_monic`: if `h` is a root of a monic polynomial, then `e` is nilpotent.
* `Rep.iSup_weight_eq_top`: on every finitely generated `K`-module with an `𝔰𝔩₂`-action, `h` is diagonalisable with
  integer eigenvalues. For a field this is the classical theorem.

*Proof.* Put `C = 4ef + (h − 1)² = 4fe + (h + 1)²`. It commutes with `e, f, h`, and by induction
`4^N e^N f^N = ∏_{j<N} (C − (h − 1 − 2j)²)` and `4^N f^N e^N = ∏_{i<N} (C − (h + 1 + 2i)²)`. So both products are `0`. This is
now a statement on two elements `C, h` of a commutative ring `S` in which the positive integers are units. Let `P = ∏ (h − w)`. If `P ≠ 0`, take a maximal
ideal `𝔪` that contains the annihilator of `P`. It contains a factor `A_j = C − (h − 1 − 2j)²` and a factor
`B_i = C − (h + 1 + 2i)²`. Since `A_j − B_i = 4 (i + j + 1)(h − (j − i))`, we have `h ≡ j − i`. A second factor `A_{j'}` in
`𝔪` would give `h ≡ 1 + j + j'`, so `1 + j' + i ∈ 𝔪`, which is impossible, as this is a unit. The same holds for the
`B`'s. So there are `s, t ∉ 𝔪` with `s A_j = 0 = t B_i`. Then `s t (h − (j − i)) = 0`, so `s t` annihilates `P` and is in
`𝔪`: a contradiction.

For the nilpotency, let `g = h/2` be a root of the monic polynomial `p` of degree `n`. From `g e = e (g + 1)` we get
`e^j p(g + j) = p(g) e^j = 0`, so `e^n p(g + j) = 0` for `j ≤ n`. The `n`-th difference of `p` is `n!`, so `n! e^n = 0`. ∎

`ℚ ⊆ K` is needed: over `𝔽_p` the operator `h` has the `p` eigenvalues of `ℤ/p` only, and it need not be diagonalisable.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Thm V.4.4, V.4.6.
-/

set_option autoImplicit false

open Polynomial

namespace Sl2Mod

/-- **The commutative algebra of the weights.** -/
theorem prod_sub_eq_zero {S : Type*} [CommRing S] (hu : ∀ n : ℕ, IsUnit ((n + 1 : ℕ) : S)) {C h : S} {N : ℕ}
    (hA : ∏ j ∈ Finset.range N, (C - (h - 1 - 2 * (j : S)) ^ 2) = 0) (hB : ∏ i ∈ Finset.range N, (C - (h + 1 + 2 * (i : S)) ^ 2) = 0) :
    ∏ w ∈ Finset.Icc (-(N : ℤ)) N, (h - (w : S)) = 0 := by
  by_contra hP
  set P := ∏ w ∈ Finset.Icc (-(N : ℤ)) N, (h - (w : S)) with hPd
  have hne : Ideal.span {P} ≠ ⊥ := fun h => hP (Ideal.span_singleton_eq_bot.1 h)
  have h1 : (Submodule.annihilator (Ideal.span {P})) ≠ ⊤ := fun h => hne (Submodule.annihilator_eq_top_iff.1 h)
  obtain ⟨m, hm, hle⟩ := Ideal.exists_le_maximal _ h1
  have hpr := hm.isPrime
  have unit : ∀ n : ℕ, ((n + 1 : ℕ) : S) ∉ m := fun n hn => hpr.ne_top (Ideal.eq_top_of_isUnit_mem _ hn (hu n))
  have cancel : ∀ (n : ℕ) (x : S), ((n + 1 : ℕ) : S) * x ∈ m → x ∈ m := fun n x hx => (hpr.mem_or_mem hx).resolve_left (unit n)
  obtain ⟨j, hj, hAj⟩ := (hpr.prod_mem_iff).1 (hA ▸ m.zero_mem)
  obtain ⟨i, hi, hBi⟩ := (hpr.prod_mem_iff).1 (hB ▸ m.zero_mem)
  have hij : h - ((j : S) - i) ∈ m := cancel 3 _ (cancel (i + j) _ (by
    have := m.sub_mem hAj hBi
    convert this using 1; push_cast; ring))
  have hs : ∏ a ∈ (Finset.range N).erase j, (C - (h - 1 - 2 * (a : S)) ^ 2) ∉ m := fun hc => by
    obtain ⟨a, ha, haA⟩ := (hpr.prod_mem_iff).1 hc
    have hd := m.sub_mem haA hAj
    have h3 : ((j : S) - a) * (h - 1 - j - a) ∈ m := cancel 3 _ (by convert m.neg_mem hd using 1; push_cast; ring)
    rcases hpr.mem_or_mem h3 with h4 | h4
    · rcases lt_or_gt_of_ne (Finset.ne_of_mem_erase ha) with h5 | h5
      · obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_lt h5
        exact unit c (by convert h4 using 1; push_cast; ring)
      · obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_lt h5
        exact unit c (by convert m.neg_mem h4 using 1; push_cast; ring)
    · exact unit (a + i) (by convert m.sub_mem hij h4 using 1; push_cast; ring)
  have ht : ∏ a ∈ (Finset.range N).erase i, (C - (h + 1 + 2 * (a : S)) ^ 2) ∉ m := fun hc => by
    obtain ⟨a, ha, haA⟩ := (hpr.prod_mem_iff).1 hc
    have hd := m.sub_mem haA hBi
    have h3 : ((i : S) - a) * (h + 1 + i + a) ∈ m := cancel 3 _ (by convert hd using 1; push_cast; ring)
    rcases hpr.mem_or_mem h3 with h4 | h4
    · rcases lt_or_gt_of_ne (Finset.ne_of_mem_erase ha) with h5 | h5
      · obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_lt h5
        exact unit c (by convert h4 using 1; push_cast; ring)
      · obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_lt h5
        exact unit c (by convert m.neg_mem h4 using 1; push_cast; ring)
    · exact unit (a + j) (by convert m.sub_mem h4 hij using 1; push_cast; ring)
  set s := ∏ a ∈ (Finset.range N).erase j, (C - (h - 1 - 2 * (a : S)) ^ 2)
  set t := ∏ a ∈ (Finset.range N).erase i, (C - (h + 1 + 2 * (a : S)) ^ 2)
  have hsA : (C - (h - 1 - 2 * (j : S)) ^ 2) * s = 0 := (Finset.mul_prod_erase _ _ hj).trans hA
  have htB : (C - (h + 1 + 2 * (i : S)) ^ 2) * t = 0 := (Finset.mul_prod_erase _ _ hi).trans hB
  have hst : ((3 + 1 : ℕ) : S) * ((i + j + 1 : ℕ) : S) * (s * t) * (h - ((j : S) - i)) = 0 := by
    push_cast; linear_combination t * hsA - s * htB
  have hdvd : h - ((j : S) - i) ∣ P := by
    have := Finset.dvd_prod_of_mem (fun w : ℤ => h - (w : S)) (a := (j : ℤ) - i) (s := Finset.Icc (-(N : ℤ)) N) (by
      rw [Finset.mem_range] at hi hj; rw [Finset.mem_Icc]; omega)
    simpa using this
  have h5 : ((3 + 1 : ℕ) : S) * ((i + j + 1 : ℕ) : S) * (s * t) ∈ m := hle (by
    refine (Submodule.mem_annihilator_span_singleton P _).2 ?_
    obtain ⟨c, hc⟩ := hdvd
    rw [smul_eq_mul, hc, ← mul_assoc, hst, zero_mul])
  rw [mul_assoc] at h5
  exact (hpr.mem_or_mem (cancel _ _ (cancel _ _ h5))).elim hs ht

section Algebra

variable {K 𝓔 : Type*} [CommRing K] [Ring 𝓔] [Algebra K 𝓔] {e f h : 𝓔}

/-- `4^k x^k y^k = ∏_{j<k} (C − (h − 2j)²)`, if `4xy = C − h²`, if `C` commutes with `y`, and `h y = y (h − 2)`. -/
theorem map_prod_eq {S : Type*} [CommRing S] (v : S →+* 𝓔) {C h : S} {x y : 𝓔} (hx : v (C - h ^ 2) = 4 • (x * y))
    (hC : SemiconjBy y (v C) (v C)) (hh : SemiconjBy y (v (h - 2)) (v h)) (k : ℕ) :
    v (∏ j ∈ Finset.range k, (C - (h - 2 * (j : S)) ^ 2)) = 4 ^ k • (x ^ k * y ^ k) := by
  have h1 : ∀ k : ℕ, SemiconjBy (y ^ k) (v (h - 2 * (k : S))) (v h) := fun k => by
    induction k with
    | zero => simp [SemiconjBy]
    | succ k ih =>
      rw [pow_succ']
      refine SemiconjBy.mul_left hh ?_
      have h2 : SemiconjBy (y ^ k) (v 2) (v 2) := by rw [map_ofNat]; exact Commute.ofNat_right _ 2
      have := ih.sub_right h2
      rw [← map_sub, ← map_sub] at this
      convert this using 2; push_cast; ring
  induction k with
  | zero => simp
  | succ k ih =>
    have h3 : SemiconjBy (y ^ k) (v (C - (h - 2 * (k : S)) ^ 2)) (v (C - h ^ 2)) := by
      rw [map_sub, map_sub, map_pow, map_pow]
      exact SemiconjBy.sub_right (Commute.pow_left (a := y) (b := v C) hC k) ((h1 k).pow_right 2)
    rw [Finset.prod_range_succ, map_mul, ih, smul_mul_assoc, mul_assoc, h3.eq, hx, smul_mul_assoc, mul_smul_comm, smul_smul, ← pow_succ,
      pow_succ x, pow_succ' y, mul_assoc (x ^ k), mul_assoc x]

/-- **`h` is diagonalisable with integer eigenvalues** as soon as `e` and `f` are nilpotent. -/
theorem aeval_nod_eq_zero (hu : ∀ n : ℕ, IsUnit ((n + 1 : ℕ) : K)) (ef : e * f - f * e = h) (he : SemiconjBy e (h + 2) h) (hf : SemiconjBy f (h - 2) h)
    {N : ℕ} (heN : e ^ N = 0) (hfN : f ^ N = 0) : aeval h (WeightProjections.nod K (Finset.Icc (-(N : ℤ)) N)) = 0 := by
  let C := 4 • (e * f) + (h - 1) ^ 2
  have hC : C = 4 • (f * e) + (h + 1) ^ 2 := by
    change 4 • (e * f) + (h - 1) ^ 2 = _
    rw [show e * f = f * e + h by rw [← ef]; abel]; noncomm_ring
  have one : ∀ x : 𝓔, SemiconjBy x 1 1 := fun x => SemiconjBy.one_right x
  have he1 : SemiconjBy e (h + 1) (h - 1) := by
    have := he.sub_right (one e); rwa [add_sub_assoc, show (2 : 𝓔) - 1 = 1 by norm_num] at this
  have hf1 : SemiconjBy f (h - 1) (h + 1) := by
    have := hf.add_right (one f); rwa [sub_add, show (2 : 𝓔) - 1 = 1 by norm_num] at this
  have hCe : SemiconjBy e C C := by
    have h1 : SemiconjBy e (4 • (f * e)) (4 • (e * f)) := by
      change e * _ = _ * e; rw [mul_smul_comm, smul_mul_assoc, mul_assoc]
    have := h1.add_right (he1.pow_right 2)
    rwa [← hC] at this
  have hCf : SemiconjBy f C C := by
    have h1 : SemiconjBy f (4 • (e * f)) (4 • (f * e)) := by
      change f * _ = _ * f; rw [mul_smul_comm, smul_mul_assoc, mul_assoc]
    have := h1.add_right (hf1.pow_right 2)
    rwa [← hC] at this
  have hCh : C * h = h * C := by
    rw [← ef, mul_sub, sub_mul, ← mul_assoc, ← mul_assoc, ← hCe.eq, ← hCf.eq, mul_assoc e, mul_assoc f, ← hCf.eq, ← hCe.eq, ← mul_assoc, ← mul_assoc]
  haveI : IsMulCommutative (Algebra.adjoin K {C, h}) := Algebra.isMulCommutative_adjoin K (by
    rintro a (rfl | rfl) b (rfl | rfl) - <;> first | rfl | exact hCh | exact hCh.symm)
  letI : CommRing (Algebra.adjoin K {C, h}) := by
    open scoped IsMulCommutative in infer_instance
  let v : Algebra.adjoin K {C, h} →+* 𝓔 := (Algebra.adjoin K {C, h}).val.toRingHom
  let c : Algebra.adjoin K {C, h} := ⟨C, Algebra.subset_adjoin (Or.inl rfl)⟩
  let t : Algebra.adjoin K {C, h} := ⟨h, Algebra.subset_adjoin (Or.inr rfl)⟩
  have hv : Function.Injective v := Subtype.val_injective
  have hc : v c = C := rfl
  have ht : v t = h := rfl
  have hA := map_prod_eq v (C := c) (h := t - 1) (x := e) (y := f) (by
    rw [map_sub, map_pow, map_sub, map_one, hc, ht]; exact add_sub_cancel_right _ _) hCf (by
    have := hf.sub_right (one f)
    rw [map_sub, map_sub, map_one, map_ofNat, ht]; convert this using 1; noncomm_ring) N
  have hB := map_prod_eq v (C := c) (h := -(t + 1)) (x := f) (y := e) (by
    rw [map_sub, map_pow, map_neg, map_add, map_one, hc, ht, neg_sq, hC]; exact add_sub_cancel_right _ _) hCe (by
    have := (he.add_right (one e)).neg_right
    rw [map_sub, map_neg, map_add, map_one, map_ofNat, ht]; convert this using 1; noncomm_ring) N
  rw [hfN, mul_zero, smul_zero] at hA
  rw [heN, mul_zero, smul_zero] at hB
  have hP := prod_sub_eq_zero (C := c) (h := t) (N := N) (fun n => by simpa using (hu n).map (algebraMap K (Algebra.adjoin K {C, h})))
    (hv (hA.trans (map_zero v).symm)) (by
      refine Eq.trans (Finset.prod_congr rfl fun i _ => ?_) (hv (hB.trans (map_zero v).symm))
      ring)
  have h2 : aeval t (WeightProjections.nod K (Finset.Icc (-(N : ℤ)) N)) = 0 := by
    refine Eq.trans ?_ hP
    rw [WeightProjections.nod, map_prod]
    refine Finset.prod_congr rfl fun w _ => ?_
    rw [map_sub, aeval_X, aeval_C, map_intCast]
  exact (Polynomial.aeval_algHom_apply (Algebra.adjoin K {C, h}).val t _).trans ((congrArg v h2).trans (map_zero v))

/-- If `g e = e (g + 1)` and `g` is a root of a monic polynomial of degree `n` with `n!` a unit, then `eⁿ = 0`. -/
theorem pow_eq_zero_of_monic {g : 𝓔} (he : SemiconjBy e (g + 1) g) {p : K[X]} (hp : p.Monic) (h0 : aeval g p = 0)
    (hu : IsUnit (p.natDegree.factorial : K)) : e ^ p.natDegree = 0 := by
  have h1 : ∀ j : ℕ, SemiconjBy (e ^ j) (g + j) g := fun j => by
    induction j with
    | zero => simp [SemiconjBy]
    | succ j ih =>
      rw [pow_succ']
      refine SemiconjBy.mul_left he ?_
      have := ih.add_right (SemiconjBy.one_right (e ^ j))
      rwa [add_assoc, ← Nat.cast_succ] at this
  have h2 : ∀ (j : ℕ) (F : K[X]), SemiconjBy (e ^ j) (aeval (g + j) F) (aeval g F) := fun j F => by
    induction F using Polynomial.induction_on' with
    | add F G hF hG => rw [map_add, map_add]; exact hF.add_right hG
    | monomial n a =>
      rw [aeval_monomial, aeval_monomial]
      exact SemiconjBy.mul_right (Algebra.commutes a (e ^ j)).symm ((h1 j).pow_right n)
  have h3 : ∀ j ∈ Finset.range (p.natDegree + 1), e ^ p.natDegree * aeval (g + j) p = 0 := fun j hj => by
    have hj' := Nat.lt_succ_iff.1 (Finset.mem_range.1 hj)
    rw [← Nat.sub_add_cancel hj', pow_add, mul_assoc, (h2 j p).eq, h0, zero_mul, mul_zero]
  have h4 : (p.map C).natDegree = p.natDegree := natDegree_map_eq_of_injective C_injective p
  have h5 := congrFun (Polynomial.fwdDiff_iter_degree_eq_factorial (p.map C)) X
  rw [h4, fwdDiff_iter_eq_sum_shift] at h5
  have h6 := congrArg (fun F => e ^ p.natDegree * aeval g F) h5
  beta_reduce at h6
  rw [map_sum, Finset.mul_sum, Finset.sum_eq_zero fun j hj => ?_, (hp.map C).leadingCoeff, one_smul] at h6
  · have h7 : e ^ p.natDegree * algebraMap K 𝓔 (p.natDegree.factorial : K) = 0 := by
      rw [h6]; simp
    rw [← Algebra.commutes, ← Algebra.smul_def] at h7
    exact (hu.smul_eq_zero).1 h7
  · rw [map_zsmul, mul_smul_comm, eval_map, ← comp, aeval_comp]
    have : aeval g (X + j • (1 : K[X])) = g + j := by simp
    rw [this, h3 j hj, smul_zero]

end Algebra

namespace Rep

variable {K W : Type*} [CommRing K] [AddCommGroup W] [Module K W] (ρ : Rep K W)

theorem semiconj_e : SemiconjBy ρ.e (ρ.h + 2) ρ.h := by
  have := ρ.he
  change _ * _ = _ * _
  rw [mul_add, sub_eq_iff_eq_add.1 this, add_comm, Algebra.smul_def, map_ofNat, mul_two, two_mul]

theorem semiconj_f : SemiconjBy ρ.f (ρ.h - 2) ρ.h := by
  have := ρ.hf
  change _ * _ = _ * _
  rw [mul_sub, sub_eq_iff_eq_add.1 this, Algebra.smul_def, map_ofNat, mul_two, two_mul]; abel

theorem isNilpotent_e_of_finite [Module.Finite K W] [Algebra ℚ K] : IsNilpotent ρ.e := by
  have hu : ∀ n : ℕ, n ≠ 0 → IsUnit ((n : ℕ) : K) := fun n hn => by
    simpa using (Nat.cast_ne_zero.2 hn).isUnit.map (algebraMap ℚ K)
  obtain ⟨c, hc⟩ := (hu 2 two_ne_zero).exists_left_inv
  obtain ⟨p, hp, h0⟩ := LinearMap.exists_monic_and_aeval_eq_zero K (c • ρ.h)
  refine ⟨_, pow_eq_zero_of_monic (g := c • ρ.h) ?_ hp h0 (hu _ (Nat.factorial_ne_zero _))⟩
  have h1 : c • (2 : Module.End K W) = 1 := by
    rw [show (2 : Module.End K W) = (2 : K) • 1 by rw [Algebra.smul_def, map_ofNat, mul_one], smul_smul]
    exact (congrArg (· • (1 : Module.End K W)) hc).trans (one_smul K _)
  change _ * _ = _ * _
  rw [← h1, ← smul_add, mul_smul_comm, ρ.semiconj_e.eq, smul_mul_assoc]

theorem isNilpotent_f_of_finite [Module.Finite K W] [Algebra ℚ K] : IsNilpotent ρ.f := ρ.symm.isNilpotent_e_of_finite

/-- On a finitely generated module, a product of factors `h − w` with distinct integers `w` is `0`. -/
theorem exists_aeval_nod [Module.Finite K W] [Algebra ℚ K] : ∃ N : ℕ, aeval ρ.h (WeightProjections.nod K (Finset.Icc (-(N : ℤ)) N)) = 0 := by
  obtain ⟨n, hn⟩ := ρ.isNilpotent_e_of_finite
  obtain ⟨k, hk⟩ := ρ.isNilpotent_f_of_finite
  refine ⟨n + k, aeval_nod_eq_zero (fun n => ?_) ρ.ef ρ.semiconj_e ρ.semiconj_f (by rw [pow_add, hn, zero_mul]) (by rw [pow_add, hk, mul_zero])⟩
  simpa using (Nat.cast_ne_zero.2 n.succ_ne_zero).isUnit.map (algebraMap ℚ K)

theorem e_weight {x : W} {μ : K} (h : ρ.h x = μ • x) : ρ.h (ρ.e x) = (μ + 2) • ρ.e x := by
  rw [ρ.he_apply, h, map_smul]; module

theorem f_weight {x : W} {μ : K} (h : ρ.h x = μ • x) : ρ.h (ρ.f x) = (μ - 2) • ρ.f x := by
  rw [ρ.hf_apply, h, map_smul]; module

end Rep

end Sl2Mod
