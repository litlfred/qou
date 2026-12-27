import Mathlib.Analysis.InnerProductSpace.Spectrum

set_option autoImplicit false

/-!
# Eigenvalues of two symmetric operators that agree on a large subspace

`T` and `T'` are symmetric operators on a complex inner product space of dimension `n`, with eigenvalues
`λ 0 ≥ λ 1 ≥ …` and `λ' 0 ≥ λ' 1 ≥ …`. Suppose `⟪T' x, x⟫ ≤ ⟪T x, x⟫ + c ‖x‖²` for every `x` in
the kernel of a linear map to a space of dimension `r`. Then

* `eigenvalues_shift`: `λ' (i + r) ≤ λ i + c`;
* `sum_eigenvalues_le`: if `c = 0` and `φ` is monotone with values in `[0, 1]`, then
  `∑ φ (λ' i) ≤ ∑ φ (λ i) + r`.

This is Weyl's inequality for a perturbation of small rank. It is proved by finding a nonzero vector
in the span of the first `i + r + 1` eigenvectors of `T'`, in the span of the eigenvectors of `T`
from the `i`-th on, and in the kernel.
-/

namespace EigenvalueRankShift

open Module Finset

variable {E M : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  [FiniteDimensional ℂ E] [AddCommGroup M] [Module ℂ M] [FiniteDimensional ℂ M]
  {T T' : E →ₗ[ℂ] E} {n : ℕ}

theorem re_inner_eq_sum (hT : T.IsSymmetric) (hn : finrank ℂ E = n) (x : E) :
    RCLike.re (inner ℂ (T x) x) =
      ∑ i, hT.eigenvalues hn i * ‖(hT.eigenvectorBasis hn).repr x i‖ ^ 2 := by
  rw [← (hT.eigenvectorBasis hn).repr.inner_map_map, PiLp.inner_apply, map_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [hT.eigenvectorBasis_apply_self_apply, RCLike.inner_apply, map_mul (starRingEnd ℂ),
    RCLike.conj_ofReal, mul_left_comm, RCLike.mul_conj, ← RCLike.ofReal_pow, ← RCLike.ofReal_mul,
    RCLike.ofReal_re]

theorem norm_sq_eq_sum (hT : T.IsSymmetric) (hn : finrank ℂ E = n) (x : E) :
    ‖x‖ ^ 2 = ∑ i, ‖(hT.eigenvectorBasis hn).repr x i‖ ^ 2 := by
  rw [← (hT.eigenvectorBasis hn).repr.norm_map, EuclideanSpace.norm_sq_eq]

/-- **Weyl's inequality for a comparison on the kernel of a map of rank at most `r`.** -/
theorem eigenvalues_shift (hT : T.IsSymmetric) (hT' : T'.IsSymmetric) (hn : finrank ℂ E = n)
    (B : E →ₗ[ℂ] M) {r : ℕ} (hr : finrank ℂ M ≤ r) {c : ℝ}
    (h : ∀ x, B x = 0 →
      RCLike.re (inner ℂ (T' x) x) ≤ RCLike.re (inner ℂ (T x) x) + c * ‖x‖ ^ 2)
    (i j : Fin n) (hij : (i : ℕ) + r ≤ j) :
    hT'.eigenvalues hn j ≤ hT.eigenvalues hn i + c := by
  let b := hT.eigenvectorBasis hn
  let b' := hT'.eigenvectorBasis hn
  let L : E →ₗ[ℂ] ({k : Fin n // k < i} → ℂ) × ({k : Fin n // j < k} → ℂ) × M :=
    (LinearMap.pi fun k => (LinearMap.proj k.1).comp
      ((WithLp.linearEquiv 2 ℂ (Fin n → ℂ)).toLinearMap.comp b.repr.toLinearEquiv.toLinearMap)).prod
    ((LinearMap.pi fun k => (LinearMap.proj k.1).comp
      ((WithLp.linearEquiv 2 ℂ (Fin n → ℂ)).toLinearMap.comp
        b'.repr.toLinearEquiv.toLinearMap)).prod B)
  have hd : finrank ℂ (({k : Fin n // k < i} → ℂ) × ({k : Fin n // j < k} → ℂ) × M) <
      finrank ℂ E := by
    rw [finrank_prod, finrank_prod, finrank_fintype_fun_eq_card, finrank_fintype_fun_eq_card, hn,
      Fintype.card_subtype, Fintype.card_subtype]
    have h1 : (univ.filter fun k : Fin n => k < i).card = i := by
      rw [show (univ.filter fun k : Fin n => k < i) = Iio i by ext; simp, Fin.card_Iio]
    have h2 : (univ.filter fun k : Fin n => j < k).card = n - 1 - j := by
      rw [show (univ.filter fun k : Fin n => j < k) = Ioi j by ext; simp, Fin.card_Ioi]
    rw [h1, h2]
    have := j.2
    omega
  obtain ⟨x, hx, hx0⟩ := (Submodule.ne_bot_iff _).1 (LinearMap.ker_ne_bot_of_finrank_lt (f := L) hd)
  have hL : L x = 0 := hx
  have h1 : ∀ k, k < i → b.repr x k = 0 := fun k hk =>
    congrFun (congrArg Prod.fst hL) ⟨k, hk⟩
  have h2 : ∀ k, j < k → b'.repr x k = 0 := fun k hk =>
    congrFun (congrArg (fun p => p.2.1) hL) ⟨k, hk⟩
  have h3 : B x = 0 := congrArg (fun p => p.2.2) hL
  have up : RCLike.re (inner ℂ (T x) x) ≤ hT.eigenvalues hn i * ‖x‖ ^ 2 := by
    rw [re_inner_eq_sum hT hn, norm_sq_eq_sum hT hn, mul_sum]
    refine sum_le_sum fun k _ => ?_
    rcases lt_or_ge k i with hk | hk
    · rw [h1 k hk]; simp
    · exact mul_le_mul_of_nonneg_right (hT.eigenvalues_antitone hn hk) (sq_nonneg _)
  have lo : hT'.eigenvalues hn j * ‖x‖ ^ 2 ≤ RCLike.re (inner ℂ (T' x) x) := by
    rw [re_inner_eq_sum hT' hn, norm_sq_eq_sum hT' hn, mul_sum]
    refine sum_le_sum fun k _ => ?_
    rcases lt_or_ge j k with hk | hk
    · rw [h2 k hk]; simp
    · exact mul_le_mul_of_nonneg_right (hT'.eigenvalues_antitone hn hk) (sq_nonneg _)
  have hx1 : 0 < ‖x‖ ^ 2 := by positivity
  have h4 := h x h3
  exact le_of_mul_le_mul_right (by linarith) hx1

/-- Eigenvalues move by at most `c` when the quadratic form does. -/
theorem abs_eigenvalues_sub_le (hT : T.IsSymmetric) (hT' : T'.IsSymmetric) (hn : finrank ℂ E = n)
    {c : ℝ} (h : ∀ x, |RCLike.re (inner ℂ (T' x) x) - RCLike.re (inner ℂ (T x) x)| ≤ c * ‖x‖ ^ 2)
    (i : Fin n) : |hT'.eigenvalues hn i - hT.eigenvalues hn i| ≤ c := by
  have h0 : finrank ℂ (Fin 0 → ℂ) ≤ 0 := by simp
  refine abs_le.2 ⟨?_, ?_⟩
  · have := eigenvalues_shift hT' hT hn (0 : E →ₗ[ℂ] (Fin 0 → ℂ)) h0 (c := c)
      (fun x _ => by linarith [(abs_le.1 (h x)).1]) i i le_rfl
    linarith
  · have := eigenvalues_shift hT hT' hn (0 : E →ₗ[ℂ] (Fin 0 → ℂ)) h0 (c := c)
      (fun x _ => by linarith [(abs_le.1 (h x)).2]) i i le_rfl
    linarith

/-- **A monotone count of eigenvalues changes by at most the rank.** -/
theorem sum_eigenvalues_le (hT : T.IsSymmetric) (hT' : T'.IsSymmetric) (hn : finrank ℂ E = n)
    (B : E →ₗ[ℂ] M) {r : ℕ} (hr : finrank ℂ M ≤ r)
    (h : ∀ x, B x = 0 → RCLike.re (inner ℂ (T' x) x) = RCLike.re (inner ℂ (T x) x))
    {φ : ℝ → ℝ} (hφ : Monotone φ) (h0 : ∀ x, 0 ≤ φ x) (h1 : ∀ x, φ x ≤ 1) :
    ∑ i, φ (hT'.eigenvalues hn i) ≤ ∑ i, φ (hT.eigenvalues hn i) + r := by
  let a : ℕ → ℝ := fun k => if hk : k < n then φ (hT'.eigenvalues hn ⟨k, hk⟩) else 0
  let b : ℕ → ℝ := fun k => if hk : k < n then φ (hT.eigenvalues hn ⟨k, hk⟩) else 0
  have ha : ∑ i, φ (hT'.eigenvalues hn i) = ∑ k ∈ range n, a k := by
    rw [← Fin.sum_univ_eq_sum_range]; exact sum_congr rfl fun i _ => by simp [a]
  have hb : ∑ i, φ (hT.eigenvalues hn i) = ∑ k ∈ range n, b k := by
    rw [← Fin.sum_univ_eq_sum_range]; exact sum_congr rfl fun i _ => by simp [b]
  have a0 : ∀ k, 0 ≤ a k := fun k => by simp only [a]; split_ifs <;> [exact h0 _; exact le_rfl]
  have a1 : ∀ k, a k ≤ 1 := fun k => by simp only [a]; split_ifs <;> [exact h1 _; exact zero_le_one]
  have hab : ∀ k ∈ range n, a (r + k) ≤ b k := fun k hk => by
    have hk' := mem_range.1 hk
    simp only [a, b, dif_pos hk']
    split_ifs with hs
    · refine hφ ?_
      have := eigenvalues_shift hT hT' hn B hr (c := 0) (fun x hx => by rw [h x hx]; simp)
        ⟨k, hk'⟩ ⟨r + k, hs⟩ (by simp [add_comm])
      simpa using this
    · exact h0 _
  rw [ha, hb]
  calc ∑ k ∈ range n, a k ≤ ∑ k ∈ range (r + n), a k :=
        sum_le_sum_of_subset_of_nonneg (range_subset_range.2 (Nat.le_add_left n r)) fun k _ _ => a0 k
    _ = ∑ k ∈ range r, a k + ∑ k ∈ range n, a (r + k) := sum_range_add _ _ _
    _ ≤ r + ∑ k ∈ range n, b k := by
        refine add_le_add ?_ (sum_le_sum hab)
        calc ∑ k ∈ range r, a k ≤ ∑ _k ∈ range r, (1 : ℝ) := sum_le_sum fun k _ => a1 k
          _ = r := by simp
    _ = _ := add_comm _ _

end EigenvalueRankShift
