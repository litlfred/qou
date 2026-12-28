import QOU.Transcendental.MathlibExt.DiagonalOperator.CompactResolvent
import QOU.Transcendental.MathlibExt.DiagonalOperator.QFourierConstant
import QOU.Transcendental.MathlibExt.DiagonalOperator.Sobolev

/-!
# The `q`-Fourier model

`qn q k` is the `q`-integer `[k]_q = Σ_{j < |k|} q^(|k| - 1 - 2j)` for `k ∈ ℤ`, and the `q`-Laplacian of the model is
the diagonal operator on `ℓ²(ℤ)` with entries `[k]_q²`.

`q_fourier_model_every_item` proves, for `q > 1`: the operator is self-adjoint and non-negative; its spectrum is
`{[k]_q² : k ≥ 0}`; every resolvent is compact; the eigenspace of `0` is spanned by the mode `0` and that of
`[k]_q²` by the modes `k` and `-k`, which are different; the eigenvalues listed with multiplicity in increasing
order are `[⌈n/2⌉]_q²`; and the Sobolev bound with its constant.

Archimedean step: T2 q_fourier_model_every_item
-/

set_option autoImplicit false

namespace MathlibExt.DiagonalOperator.QFourier

open AddCircle MeasureTheory

/-- **The `q`-Fourier model: every item.** For `q > 1` and a period `L > 0`. -/
theorem q_fourier_model_every_item {q : ℝ} (hq : 1 < q) {L : ℝ} [Fact (0 < L)] :
    -- (a) self-adjoint and non-negative
    IsSelfAdjoint (diagOp fun k : ℤ => qn q k ^ 2) ∧
    (∀ v : (diagOp fun k : ℤ => qn q k ^ 2).domain,
      ∃ r : ℝ, 0 ≤ r ∧ inner ℂ v.1 (diagOp (fun k : ℤ => qn q k ^ 2) v) = r) ∧
    -- the spectrum
    spec (diagOp fun k : ℤ => qn q k ^ 2) = Set.range (fun n : ℕ => ((qn q n ^ 2 : ℝ) : ℂ)) ∧
    -- compact resolvent, which exists at every point off the spectrum
    (∀ c ∉ spec (diagOp fun k : ℤ => qn q k ^ 2), ∃ R, IsResolventAt (diagOp fun k : ℤ => qn q k ^ 2) c R) ∧
    (∀ c R, IsResolventAt (diagOp fun k : ℤ => qn q k ^ 2) c R → IsCompactOperator R) ∧
    -- the eigenvalues `[n]²` for `n ≥ 0` increase, the eigenspace of `0` is spanned by the mode `0`
    (StrictMono fun n : ℕ => qn q n ^ 2) ∧
    (∀ v : L2 ℤ, (∃ h : v ∈ (diagOp fun k : ℤ => qn q k ^ 2).domain,
        diagOp (fun k : ℤ => qn q k ^ 2) ⟨v, h⟩ = ((0 : ℝ) : ℂ) • v) ↔ ∃ a : ℂ, v = a • lp.single 2 0 1) ∧
    -- and that of `[k]²` by the independent modes `k` and `-k`
    (∀ k : ℤ, k ≠ 0 → (∀ v : L2 ℤ, (∃ h : v ∈ (diagOp fun k : ℤ => qn q k ^ 2).domain,
        diagOp (fun k : ℤ => qn q k ^ 2) ⟨v, h⟩ = ((qn q k ^ 2 : ℝ) : ℂ) • v) ↔
          ∃ a b : ℂ, v = a • lp.single 2 k 1 + b • lp.single 2 (-k) 1) ∧
      ∀ a b : ℂ, a • (lp.single 2 k 1 : L2 ℤ) + b • lp.single 2 (-k) 1 = 0 → a = 0 ∧ b = 0) ∧
    -- with multiplicity, the `n`-th eigenvalue in increasing order is `[⌈n/2⌉]²`
    ((Monotone fun n : ℕ => qn q ((n + 1) / 2 : ℕ) ^ 2) ∧
      ∃ σ : ℕ ≃ ℤ, ∀ n, qn q (σ n) ^ 2 = qn q ((n + 1) / 2 : ℕ) ^ 2) ∧
    -- (b) the Sobolev constant and the Sobolev bound
    HasSum (fun k : ℤ => (1 + qn q k ^ 2)⁻¹) (1 + 2 * ∑' n : ℕ, (1 + qn q (n + 1 : ℕ) ^ 2)⁻¹) ∧
    ∀ v : L2 ℤ, (Summable fun k => (1 + qn q k ^ 2) * ‖v k‖ ^ 2) →
      ∃ g : C(AddCircle L, ℂ), ContinuousMap.toLp 2 haarAddCircle ℂ g = (fourierBasis (T := L)).repr.symm v ∧
        (∀ x, HasSum (fun k => v k * fourier k x) (g x)) ∧
        ∀ x, ‖g x‖ ≤ √(∑' k, (1 + qn q k ^ 2)⁻¹) * √(∑' k, (1 + qn q k ^ 2) * ‖v k‖ ^ 2) := by
  have mono : StrictMono fun n : ℕ => qn q n ^ 2 := fun m n h =>
    pow_lt_pow_left₀ (qn_strictMono hq h) (qn_nonneg hq m) two_ne_zero
  refine ⟨isSelfAdjoint_diagOp _, fun v => ?_, ?_, fun c hc => not_not.mp hc,
    fun c R h => compact_resolvent_diagOp (finite_le hq) h, mono, fun v => ?_, fun k hk => ⟨fun v => ?_, fun a b h => ?_⟩,
    ⟨fun m n h => mono.monotone (by omega), Equiv.intEquivNat.symm, fun n => ?_⟩, hasSum_const hq,
    fun v hv => sobolev_fourier (fun k => by positivity) (hasSum_const hq).summable v hv⟩
  · refine ⟨∑' k, qn q k ^ 2 * ‖v.1 k‖ ^ 2, tsum_nonneg fun k => by positivity, ?_⟩
    rw [lp.inner_eq_tsum, Complex.ofReal_tsum]
    refine tsum_congr fun k => ?_
    rw [diagOp_apply, RCLike.inner_apply, mul_assoc, Complex.mul_conj, Complex.normSq_eq_norm_sq]
    push_cast; rfl
  · rw [spectrum_diagOp, isClosed_entries (finite_le hq)]
    ext c
    constructor
    · rintro ⟨k, rfl⟩; exact ⟨k.natAbs, by show ((qn q (k.natAbs : ℤ) ^ 2 : ℝ) : ℂ) = _; rw [qn_natAbs]⟩
    · rintro ⟨n, rfl⟩; exact ⟨n, rfl⟩
  · rw [eigen_iff]
    have z : ∀ l, qn q l ^ 2 = 0 ↔ l = 0 := fun l => by
      have := sq_eq_iff hq l 0
      rw [qn_zero, zero_pow two_ne_zero, neg_zero, or_self] at this
      exact this
    constructor
    · intro h
      refine ⟨v 0, ?_⟩
      ext l
      rw [lp.coeFn_smul, Pi.smul_apply]
      by_cases hl : l = 0
      · subst hl; rw [lp.single_apply_self, smul_eq_mul, mul_one]
      · rw [lp.single_apply_ne _ _ _ hl, smul_zero]; exact h l fun e => hl ((z l).mp e)
    · rintro ⟨a, rfl⟩ l hl
      rw [lp.coeFn_smul, Pi.smul_apply, lp.single_apply_ne _ _ _ fun e => hl ((z l).mpr e), smul_zero]
  · rw [eigen_iff]
    constructor
    · exact fun h => ⟨v k, v (-k), two_modes v hk fun l hl => h l fun e => hl ((sq_eq_iff hq l k).mp e)⟩
    · rintro ⟨a, b, rfl⟩ l hl
      have hl2 := mt (sq_eq_iff hq l k).mpr hl
      rw [not_or] at hl2
      rw [lp.coeFn_add, Pi.add_apply, lp.coeFn_smul, lp.coeFn_smul, Pi.smul_apply, Pi.smul_apply,
        lp.single_apply_ne _ _ _ hl2.1, lp.single_apply_ne _ _ _ hl2.2, smul_zero, smul_zero, add_zero]
  · have hne : k ≠ -k := by omega
    have e : ∀ l, (a • (lp.single 2 k 1 : L2 ℤ) + b • lp.single 2 (-k) 1 : L2 ℤ) l = 0 := fun l => by rw [h]; rfl
    have e1 := e k
    have e2 := e (-k)
    rw [lp.coeFn_add, Pi.add_apply, lp.coeFn_smul, lp.coeFn_smul, Pi.smul_apply, Pi.smul_apply] at e1 e2
    rw [lp.single_apply_self, lp.single_apply_ne _ _ _ hne, smul_zero, add_zero, smul_eq_mul, mul_one] at e1
    rw [lp.single_apply_self, lp.single_apply_ne _ _ _ hne.symm, smul_zero, zero_add, smul_eq_mul, mul_one] at e2
    exact ⟨e1, e2⟩
  · obtain ⟨k, rfl⟩ := Equiv.intEquivNat.surjective n
    rw [Equiv.symm_apply_apply, ← qn_natAbs q k]
    refine congrArg (fun m : ℕ => qn q (m : ℤ) ^ 2) ?_
    rcases k with m | m
    · show m = (2 * m + 1) / 2; omega
    · show m + 1 = (2 * m + 1 + 1) / 2; omega

end MathlibExt.DiagonalOperator.QFourier
