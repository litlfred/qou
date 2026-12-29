import HeckeTemperleyLieb.HomflyDegree
import HeckeTemperleyLieb.FullTwistMurphy
import HeckeTemperleyLieb.HeckeSymmetricAlgebra

/-!
# The top coefficient of the HOMFLY polynomial of a positive braid with a full twist

Let `w` be a braid word on `n + 1` strands with exponent sum `e`.  The coefficient of `v^(e + n)` in
its HOMFLY polynomial, the last one allowed by the Morton–Franks–Williams window, is
`(-z⁻¹)^n · τ(w)`, where `τ` is the symmetrising trace of the Hecke algebra. The full twist is
`Δ² = (s₀ ⋯ s_{n-1})^(n+1)` (`BraidMonoidTwist.ascPow_eq_halfTwist_sq`).

* `symTrace_pos`: `τ(β Δ Δ) > 0` for every positive braid `β`, over an ordered ring with
  `q - q⁻¹ > 0`.
* `homfly_top`: the coefficient of `v^(e + n)`.

-- Ref: [franks1987] J. Franks, R. F. Williams, Braids and the Jones polynomial, Trans. Amer. Math.
--   Soc. 303 (1987) 97–108.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl

/-! ## The longest permutation -/

namespace HomflyDegree

open QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.BraidMonoidTwist Equiv
open QOU.SchurWeyl.OcneanuExpectationHecke QOU.SchurWeyl.OcneanuTraceAnyRing
open QOU.SchurWeyl.HomflyMFW LaurentPolynomial

/-- The index of the longest coset word. -/
def topIndex : (m : ℕ) → cosetIndex m
  | 0 => ()
  | m + 1 => (topIndex m, Fin.last (m + 1))

theorem cosetLen_le_top : ∀ (m : ℕ) (p : cosetIndex m), cosetLen m p ≤ cosetLen m (topIndex m)
  | 0, _ => le_rfl
  | m + 1, p => by
      have h1 := cosetLen_le_top m p.1
      have h2 : p.2.val ≤ m + 1 := by have := p.2.isLt; omega
      rw [cosetLen_succ, cosetLen_succ]
      change _ ≤ cosetLen m (topIndex m) + (m + 1)
      omega

theorem eq_top_of_cosetLen : ∀ (m : ℕ) (p : cosetIndex m),
    cosetLen m p = cosetLen m (topIndex m) → p = topIndex m
  | 0, _, _ => rfl
  | m + 1, (b, j), h => by
      have h1 := cosetLen_le_top m b
      have h2 : j.val ≤ m + 1 := by have := j.isLt; omega
      change cosetLen m b + j.val = cosetLen m (topIndex m) + (m + 1) at h
      have hb := eq_top_of_cosetLen m b (by omega)
      have hj : j = Fin.last (m + 1) := Fin.ext (by simp; omega)
      rw [hb, hj]; rfl

/-- The longest permutation. -/
def top (m : ℕ) : Perm (Fin (m + 1)) := permOf m (topIndex m)

theorem ninv_le_top (m : ℕ) (w : Perm (Fin (m + 1))) : ninv w ≤ ninv (top m) := by
  obtain ⟨p, rfl⟩ := (permOf_bijective m).2 w
  rw [top, ninv_permOf, ninv_permOf]
  exact cosetLen_le_top m p

theorem top_inv (m : ℕ) : (top m)⁻¹ = top m := by
  obtain ⟨p, hp⟩ := (permOf_bijective m).2 (top m)⁻¹
  have h : ninv (permOf m p) = ninv (top m) := by rw [hp, ninv_inv]
  rw [top, ninv_permOf, ninv_permOf] at h
  rw [← hp, eq_top_of_cosetLen m p h, top]

/-- Every generator is a descent of the longest permutation. -/
theorem top_descent (m : ℕ) (i : Fin m) : (top m)⁻¹ i.succ < (top m)⁻¹ i.castSucc := by
  by_contra h
  have hne : (top m)⁻¹ i.castSucc ≠ (top m)⁻¹ i.succ :=
    (top m)⁻¹.injective.ne (Fin.castSucc_lt_succ (i := i)).ne
  have := ninv_adjT_mul_of_lt (top m) i (lt_of_le_of_ne (not_lt.mp h) hne)
  have := ninv_le_top m (adjT i * top m)
  omega

/-! ## Positivity -/

section Positive

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q qi : K}

/-- Nonnegative coordinates, and a positive one at the longest permutation. -/
def TopPos (m : ℕ) (x : Hecke K q qi m) : Prop :=
  (∀ w, 0 ≤ (stdBasisAny q qi m).repr x w) ∧ 0 < (stdBasisAny q qi m).repr x (top m)

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem repr_stdElt (m : ℕ) (w v : Perm (Fin (m + 1))) :
    (stdBasisAny q qi m).repr (stdElt m w) v = if w = v then 1 else 0 := by
  rw [← stdBasisAny_apply, Module.Basis.repr_self, Finsupp.single_apply]

theorem repr_σ_mul_nonneg (hqi : q * qi = 1) (hz : 0 < q - qi) (m : ℕ) (i : Fin m)
    (w v : Perm (Fin (m + 1))) :
    0 ≤ (stdBasisAny q qi m).repr (σ K q qi m i * stdElt m w) v := by
  rw [σ_mul_stdElt]
  split_ifs with h
  · rw [repr_stdElt]; split_ifs <;> norm_num
  · rw [map_add, map_smul, map_smul, Finsupp.add_apply, Finsupp.smul_apply, Finsupp.smul_apply,
      repr_stdElt, repr_stdElt, hqi, one_smul, smul_eq_mul]
    have := hz.le
    split_ifs <;> simp only [mul_one, mul_zero, add_zero, zero_add] <;> linarith

theorem TopPos.σ_mul (hqi : q * qi = 1) (hz : 0 < q - qi) {m : ℕ} (i : Fin m)
    {x : Hecke K q qi m} (hx : TopPos m x) : TopPos m (σ K q qi m i * x) := by
  have key : ∀ v, (stdBasisAny q qi m).repr (σ K q qi m i * x) v
      = ∑ w, (stdBasisAny q qi m).repr x w
          * (stdBasisAny q qi m).repr (σ K q qi m i * stdElt m w) v := fun v => by
    conv_lhs => rw [← (stdBasisAny q qi m).sum_repr x]
    simp only [Finset.mul_sum, mul_smul_comm, map_sum, map_smul, Finsupp.finset_sum_apply,
      Finsupp.smul_apply, smul_eq_mul, stdBasisAny_apply]
  have hn : ∀ v w, 0 ≤ (stdBasisAny q qi m).repr x w
      * (stdBasisAny q qi m).repr (σ K q qi m i * stdElt m w) v := fun v w =>
    mul_nonneg (hx.1 w) (repr_σ_mul_nonneg hqi hz m i w v)
  refine ⟨fun v => ?_, ?_⟩
  · rw [key]; exact Finset.sum_nonneg fun w _ => hn v w
  · rw [key]
    refine Finset.sum_pos' (fun w _ => hn _ w) ⟨top m, Finset.mem_univ _, mul_pos hx.2 ?_⟩
    have hne : adjT i * top m ≠ top m := fun h => by
      have h1 : adjT i = 1 := mul_right_cancel (h.trans (one_mul _).symm)
      have h2 := congrArg (fun p : Perm (Fin (m + 1)) => p i.castSucc) h1
      simp only [adjT, swap_apply_left, Perm.coe_one, id_eq] at h2
      exact (Fin.castSucc_lt_succ (i := i)).ne h2.symm
    rw [σ_mul_stdElt_of_gt m _ i (top_descent m i), map_add, map_smul, map_smul,
      Finsupp.add_apply, Finsupp.smul_apply, Finsupp.smul_apply, repr_stdElt, repr_stdElt,
      if_pos rfl, if_neg hne, smul_zero, add_zero, smul_eq_mul, mul_one]
    exact hz

/-- **`τ(β Δ Δ) > 0`** for every positive braid `β`. -/
theorem symTrace_pos (hqi : q * qi = 1) (hz : 0 < q - qi) (m : ℕ) (u : List (Fin m)) :
    0 < symTrace q qi m (posWord q qi m u * stdElt m (top m) * stdElt m (top m)) := by
  have h : TopPos m (posWord q qi m u * stdElt m (top m)) := by
    induction u with
    | nil =>
      rw [posWord, List.map_nil, List.prod_nil, one_mul]
      refine ⟨fun v => ?_, ?_⟩ <;> rw [repr_stdElt]
      · split_ifs <;> norm_num
      · rw [if_pos rfl]; exact one_pos
    | cons i u ih =>
      have e : posWord q qi m (i :: u) = σ K q qi m i * posWord q qi m u := by simp [posWord]
      rw [e, mul_assoc]
      exact ih.σ_mul hqi hz i
  have e := symTrace_mul_stdElt_inv q qi m (posWord q qi m u * stdElt m (top m)) (top m)
  rw [top_inv, hqi, one_pow, mul_one] at e
  rw [e]; exact h.2

end Positive

/-! ## The half twist is the longest standard element -/

section HalfTwist

variable {K : Type*} [CommRing K] (q qi : K)

theorem heckeIncl_heckeGen (n i : ℕ) (hi : i < n) :
    heckeIncl K q qi n (heckeGen K q qi n i) = heckeGen K q qi (n + 1) i := by
  rw [heckeGen, dif_pos hi, heckeGen, dif_pos (by omega), heckeIncl_σ]; rfl

theorem heckeIncl_desc (n : ℕ) : ∀ k, k ≤ n →
    heckeIncl K q qi n (desc (heckeGen K q qi n) k) = desc (heckeGen K q qi (n + 1)) k
  | 0, _ => map_one _
  | k + 1, hk => by
      rw [desc, map_mul, heckeIncl_heckeGen q qi n k (by omega), heckeIncl_desc n k (by omega)]; rfl

theorem heckeIncl_halfTwist (n : ℕ) : ∀ k, k ≤ n + 1 →
    heckeIncl K q qi n (halfTwist (heckeGen K q qi n) k) = halfTwist (heckeGen K q qi (n + 1)) k
  | 0, _ => map_one _
  | k + 1, hk => by
      rw [halfTwist, map_mul, heckeIncl_halfTwist n k (by omega),
        heckeIncl_desc q qi n k (by omega)]; rfl

theorem descProd_mul_desc (m : ℕ) : ∀ j, j ≤ m + 1 →
    descProd m j * desc (heckeGen K q qi (m + 1)) (m + 1 - j) = desc (heckeGen K q qi (m + 1)) (m + 1)
  | 0, _ => by rw [descProd_zero, one_mul]; rfl
  | j + 1, hj => by
      rw [← descProd_mul_desc m j (by omega), descProd_succ, mul_assoc]
      congr 1
      rw [show m + 1 - j = (m - j) + 1 by omega, show m + 1 - (j + 1) = m - j by omega, desc,
        heckeGen, dif_pos (by omega)]

theorem halfTwist_eq_cosetFam : ∀ n : ℕ,
    halfTwist (heckeGen K q qi n) (n + 1) = cosetFam n (topIndex n)
  | 0 => by simp [halfTwist, desc, cosetFam]
  | n + 1 => by
      have h := descProd_mul_desc q qi n (n + 1) le_rfl
      rw [Nat.sub_self, desc, mul_one] at h
      rw [halfTwist, ← heckeIncl_halfTwist q qi n (n + 1) le_rfl, halfTwist_eq_cosetFam n, ← h,
        cosetFam_succ]
      rfl

theorem halfTwist_eq_stdElt (n : ℕ) :
    halfTwist (heckeGen K q qi n) (n + 1) = stdElt n (top n) := by
  rw [halfTwist_eq_cosetFam, stdElt]
  congr 1
  exact ((permOfEquiv n).symm_apply_apply (topIndex n)).symm

end HalfTwist

/-! ## The top coefficient -/

section Top

variable {K : Type*} [CommRing K] (zinv q qi : K)

/-- The coefficients at the ends of two windows multiply. -/
theorem coeff_mul_top {p r : K[T;T⁻¹]} {a b c d : ℤ} (hp : Win a b p) (hr : Win c d r) :
    (p * r).coeff (b + d) = p.coeff b * r.coeff d := by
  refine AddMonoidAlgebra.coeff_mul_add_of_uniqueAdd ?_
  intro x y hx hy hxy
  have h1 := (hp x hx).2
  have h2 := (hr y hy).2
  exact ⟨by linarith, by linarith⟩

theorem D_one : (D zinv).coeff 1 = -zinv := by
  have e : D zinv = C zinv * T (-1) - C zinv * T 1 := by rw [D, mul_sub]
  rw [e, ← single_eq_C_mul_T, ← single_eq_C_mul_T]
  change (Finsupp.single (-1 : ℤ) zinv - Finsupp.single (1 : ℤ) zinv : ℤ →₀ K) 1 = _
  rw [Finsupp.sub_apply, Finsupp.single_eq_same, Finsupp.single_eq_of_ne (by decide), zero_sub]

theorem D_pow_top : ∀ m : ℕ, (D zinv ^ m).coeff (m : ℤ) = (-zinv) ^ m
  | 0 => by
      change (Finsupp.single (0 : ℤ) (1 : K) : ℤ →₀ K) 0 = _
      rw [Finsupp.single_eq_same, pow_zero]
  | m + 1 => by
      have h := coeff_mul_top ((Win_D zinv).pow m) (Win_D zinv)
      rw [mul_one, D_pow_top m, D_one] at h
      rw [pow_succ, pow_succ, ← h]; push_cast; rfl

theorem ptr_coeff_zero (n : ℕ) (x : Hecke K q qi n) :
    (ptr q qi n x).coeff 0 = symTrace q qi n x := by
  rw [Polynomial.coeff_zero_eq_eval_zero, eval_ptr]
  exact LinearMap.congr_fun (MarkovTraceFamily.tr_eq_symTrace q qi (ocneanuTraceFamily q qi 0) n) x

/-- **The last coefficient of the window** is `(-z⁻¹)^n τ(w)`. -/
theorem homfly_top (n : ℕ) (w : List (Letter n)) :
    (homfly zinv q qi n w).coeff (expSum w + n)
      = (-zinv) ^ n * symTrace q qi n (wordImage q qi n w) := by
  have h1 : (T (expSum w) : K[T;T⁻¹]).coeff (expSum w) = 1 := Finsupp.single_eq_same
  rw [homfly, coeff_mul_top (Win.T _) (Win_Hom zinv n _), h1, one_mul, Hom,
    Finset.sum_range_succ']
  have h0 : ∀ k ∈ Finset.range n, (C ((ptr q qi n (wordImage q qi n w)).coeff (k + 1))
      * D zinv ^ (n - (k + 1)) * T (-((k + 1 : ℕ) : ℤ)) : K[T;T⁻¹]).coeff (n : ℤ) = 0 := fun k hk => by
    rw [Finset.mem_range] at hk
    by_contra hne
    have hw := ((Win.C (K := K) ((ptr q qi n (wordImage q qi n w)).coeff (k + 1))).mul
      ((Win_D zinv).pow (n - (k + 1)))).mul (Win.T (K := K) (-((k + 1 : ℕ) : ℤ)))
    have := (hw _ (Finsupp.mem_support_iff.mpr hne)).2
    push_cast [Nat.cast_sub (show k + 1 ≤ n by omega)] at this
    linarith
  have hc := coeff_mul_top (Win.C (K := K) ((ptr q qi n (wordImage q qi n w)).coeff 0))
    ((Win_D zinv).pow n)
  rw [mul_one, zero_add, D_pow_top] at hc
  have hC : (C ((ptr q qi n (wordImage q qi n w)).coeff 0) : K[T;T⁻¹]).coeff 0
      = (ptr q qi n (wordImage q qi n w)).coeff 0 := Finsupp.single_eq_same
  change ((∑ k ∈ Finset.range n, _) + _ : K[T;T⁻¹]).coeff (n : ℤ) = _
  rw [AddMonoidAlgebra.coeff_add, Finsupp.add_apply, AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply, Finset.sum_eq_zero h0, zero_add, Nat.sub_zero,
    Nat.cast_zero, neg_zero, T_zero, mul_one, hc, hC, ptr_coeff_zero, mul_comm]

end Top

end HomflyDegree

end QOU.SchurWeyl
