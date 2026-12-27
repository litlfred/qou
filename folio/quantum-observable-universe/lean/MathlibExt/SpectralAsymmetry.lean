import MathlibExt.EigenvalueRankShift
import MathlibExt.InvolutionPairTrace
import Mathlib.Analysis.InnerProductSpace.Trace
import Mathlib.Data.Real.Sign

set_option autoImplicit false

/-!
# The spectral asymmetry of a symmetric operator

For a symmetric operator `T` on a space of dimension `n` with eigenvalues `λ i`, and a function
`ψ : ℝ → ℝ`, put `asym ψ T = - (1 / 2) ∑ ψ (λ i)`. With `ψ = sign` this is half the number of
negative eigenvalues minus half the number of positive ones.

* `asym_sign_int`: it is an integer when `n` is even and `T` has no kernel.
* `asym_sign_eq_trace`: it is `- (1 / 2) tr ε`, with `ε` the sign of `T`, an involution. For any
  involution `γ` of trace `0` and every `k`, `tr ((γ + ε) ^ (2 k + 1)) = - 2 * 4 ^ k * asym sign T`.
* `abs_asym_sub_le`: if `ψ` is monotone with values in `[-1, 1]` and the quadratic forms of `T` and
  `T'` agree on the kernel of a map of rank at most `r`, the two values differ by at most `r`.
* `ramp m` is a monotone piecewise linear function between `-1` and `1` that is `sign x` once
  `m |x| ≥ 1`.
-/

namespace SpectralAsymmetry

open Module Finset EigenvalueRankShift

variable {E M : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  [FiniteDimensional ℂ E] [AddCommGroup M] [Module ℂ M] [FiniteDimensional ℂ M]
  {T T' : E →ₗ[ℂ] E}

/-- `- (1 / 2) ∑ ψ (λ i)` over the eigenvalues. -/
noncomputable def asym (ψ : ℝ → ℝ) (hT : T.IsSymmetric) : ℝ :=
  -(1 / 2) * ∑ i, ψ (hT.eigenvalues rfl i)

/-- Half the number of negative eigenvalues minus half the number of positive ones. -/
theorem asym_sign_eq_card (hT : T.IsSymmetric) :
    asym Real.sign hT = (((univ.filter fun i => hT.eigenvalues rfl i < 0).card : ℝ) -
      (univ.filter fun i => 0 < hT.eigenvalues rfl i).card) / 2 := by
  have h : ∀ x : ℝ, Real.sign x = (if 0 < x then 1 else 0) - (if x < 0 then 1 else 0) := fun x => by
    rcases lt_trichotomy x 0 with hx | rfl | hx
    · simp [Real.sign_of_neg hx, hx, not_lt.2 hx.le]
    · simp
    · simp [Real.sign_of_pos hx, hx, not_lt.2 hx.le]
  simp only [asym, h, sum_sub_distrib, sum_boole]
  ring

/-- **The asymmetry is an integer** when the dimension is even and there is no zero eigenvalue. -/
theorem asym_sign_int (hT : T.IsSymmetric) {k : ℕ} (hk : finrank ℂ E = 2 * k)
    (h0 : ∀ i, hT.eigenvalues rfl i ≠ 0) : ∃ z : ℤ, asym Real.sign hT = z := by
  have h1 : (univ.filter fun i => hT.eigenvalues rfl i < 0).card +
      (univ.filter fun i => 0 < hT.eigenvalues rfl i).card = 2 * k := by
    rw [← hk, ← card_union_of_disjoint (disjoint_filter.2 fun i _ h h' => lt_asymm h h'),
      ← filter_or, filter_true_of_mem fun i _ => lt_or_gt_of_ne (h0 i), card_univ, Fintype.card_fin]
  refine ⟨k - (univ.filter fun i => 0 < hT.eigenvalues rfl i).card, ?_⟩
  have h2 : ((univ.filter fun i => hT.eigenvalues rfl i < 0).card : ℝ) +
      (univ.filter fun i => 0 < hT.eigenvalues rfl i).card = 2 * k := by exact_mod_cast h1
  rw [asym_sign_eq_card]
  push_cast
  linarith

/-- The sign of a symmetric operator: `sign (λ i)` on the `i`-th eigenvector. -/
noncomputable def signOp (hT : T.IsSymmetric) : E →ₗ[ℂ] E :=
  (hT.eigenvectorBasis rfl).toBasis.constr ℂ fun i =>
    ((Real.sign (hT.eigenvalues rfl i) : ℝ) : ℂ) • hT.eigenvectorBasis rfl i

theorem signOp_apply (hT : T.IsSymmetric) (i : Fin (finrank ℂ E)) :
    signOp hT (hT.eigenvectorBasis rfl i) =
      ((Real.sign (hT.eigenvalues rfl i) : ℝ) : ℂ) • hT.eigenvectorBasis rfl i := by
  rw [signOp, ← OrthonormalBasis.coe_toBasis, Basis.constr_basis]

theorem signOp_mul_self (hT : T.IsSymmetric) (h0 : ∀ i, hT.eigenvalues rfl i ≠ 0) :
    signOp hT * signOp hT = 1 := by
  refine (hT.eigenvectorBasis rfl).toBasis.ext fun i => ?_
  rw [OrthonormalBasis.coe_toBasis, Module.End.mul_apply, signOp_apply, map_smul, signOp_apply,
    smul_smul, ← Complex.ofReal_mul]
  rcases Real.sign_apply_eq_of_ne_zero _ (h0 i) with h | h <;> simp [h]

/-- **The asymmetry is `- (1 / 2)` times the trace of the sign.** -/
theorem trace_signOp (hT : T.IsSymmetric) :
    LinearMap.trace ℂ E (signOp hT) = ((-2 * asym Real.sign hT : ℝ) : ℂ) := by
  rw [LinearMap.trace_eq_sum_inner _ (hT.eigenvectorBasis rfl)]
  simp only [signOp_apply, inner_smul_right, inner_self_eq_norm_sq_to_K,
    OrthonormalBasis.norm_eq_one, asym]
  push_cast
  simp only [one_pow, mul_one]
  ring

/-- **Any odd power gives the same charge.** -/
theorem asym_sign_eq_trace (hT : T.IsSymmetric) (h0 : ∀ i, hT.eigenvalues rfl i ≠ 0)
    {γ : E →ₗ[ℂ] E} (hγ : γ * γ = 1) (hγ0 : LinearMap.trace ℂ E γ = 0) (k : ℕ) :
    LinearMap.trace ℂ E ((γ + signOp hT) ^ (2 * k + 1)) =
      4 ^ k * ((-2 * asym Real.sign hT : ℝ) : ℂ) := by
  have h := InvolutionPairTrace.trace_odd_pow hγ (signOp_mul_self hT h0)
    (LinearMap.trace ℂ E).toAddMonoidHom (fun a b => LinearMap.trace_mul_comm ℂ a b)
    (fun x hx => by rw [← two_mul] at hx; exact (mul_eq_zero.1 hx).resolve_left two_ne_zero) k
  simp only [LinearMap.toAddMonoidHom_coe, hγ0, zero_add, trace_signOp] at h
  exact h

/-- **A perturbation of rank `r` changes the asymmetry by at most `r`.** -/
theorem abs_asym_sub_le (hT : T.IsSymmetric) (hT' : T'.IsSymmetric) (B : E →ₗ[ℂ] M) {r : ℕ}
    (hr : finrank ℂ M ≤ r)
    (h : ∀ x, B x = 0 → RCLike.re (inner ℂ (T' x) x) = RCLike.re (inner ℂ (T x) x))
    {ψ : ℝ → ℝ} (hψ : Monotone ψ) (h0 : ∀ x, -1 ≤ ψ x) (h1 : ∀ x, ψ x ≤ 1) :
    |asym ψ hT' - asym ψ hT| ≤ r := by
  let φ : ℝ → ℝ := fun x => (1 + ψ x) / 2
  have hφ : Monotone φ := fun x y hxy => by have := hψ hxy; simp only [φ]; linarith
  have e : ∀ {S : E →ₗ[ℂ] E} (hS : S.IsSymmetric),
      asym ψ hS = (finrank ℂ E : ℝ) / 2 - ∑ i, φ (hS.eigenvalues rfl i) := fun hS => by
    simp only [asym, φ, ← sum_div, sum_add_distrib, sum_const, card_univ, Fintype.card_fin,
      nsmul_eq_mul, mul_one]
    ring
  have a1 := sum_eigenvalues_le hT hT' rfl B hr h hφ (fun x => by simp only [φ]; linarith [h0 x])
    (fun x => by simp only [φ]; linarith [h1 x])
  have a2 := sum_eigenvalues_le hT' hT rfl B hr (fun x hx => (h x hx).symm) hφ
    (fun x => by simp only [φ]; linarith [h0 x]) (fun x => by simp only [φ]; linarith [h1 x])
  rw [e hT, e hT']
  exact abs_le.2 ⟨by linarith, by linarith⟩

theorem abs_asym_le (hT : T.IsSymmetric) {ψ : ℝ → ℝ} (h : ∀ x, |ψ x| ≤ 1) :
    |asym ψ hT| ≤ finrank ℂ E := by
  have h1 : |∑ i, ψ (hT.eigenvalues rfl i)| ≤ finrank ℂ E :=
    (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun i _ => h _).trans (by simp))
  rw [asym, abs_mul, show |(-(1 / 2) : ℝ)| = 1 / 2 by norm_num]
  have : (0 : ℝ) ≤ finrank ℂ E := Nat.cast_nonneg _
  linarith

/-- A piecewise linear approximation of the sign. -/
def ramp (m : ℕ) (x : ℝ) : ℝ := max (-1) (min 1 (m * x))

theorem ramp_monotone (m : ℕ) : Monotone (ramp m) := fun _ _ h =>
  max_le_max le_rfl (min_le_min le_rfl (mul_le_mul_of_nonneg_left h (Nat.cast_nonneg m)))

theorem neg_one_le_ramp (m : ℕ) (x : ℝ) : -1 ≤ ramp m x := le_max_left _ _

theorem ramp_le_one (m : ℕ) (x : ℝ) : ramp m x ≤ 1 := max_le (by norm_num) (min_le_left _ _)

theorem sign_monotone : Monotone Real.sign := fun x y h => by
  rcases lt_trichotomy x 0 with hx | rfl | hx
  · rw [Real.sign_of_neg hx]; rcases Real.sign_apply_eq y with h | h | h <;> rw [h] <;> norm_num
  · rcases h.eq_or_lt with rfl | h
    · exact le_rfl
    · rw [Real.sign_zero, Real.sign_of_pos h]; exact zero_le_one
  · rw [Real.sign_of_pos hx, Real.sign_of_pos (hx.trans_le h)]

theorem neg_one_le_sign (x : ℝ) : -1 ≤ Real.sign x := by
  rcases Real.sign_apply_eq x with h | h | h <;> rw [h] <;> norm_num

theorem sign_le_one (x : ℝ) : Real.sign x ≤ 1 := by
  rcases Real.sign_apply_eq x with h | h | h <;> rw [h] <;> norm_num

end SpectralAsymmetry
