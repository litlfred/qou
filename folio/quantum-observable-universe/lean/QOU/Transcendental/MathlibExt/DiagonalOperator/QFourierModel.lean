import QOU.Transcendental.MathlibExt.DiagonalOperator.CompactResolvent
import QOU.Transcendental.MathlibExt.DiagonalOperator.Sobolev

/-!
# The `q`-Fourier model

`qn q k` is the `q`-integer `[k]_q = Σ_{j < |k|} q^(|k| - 1 - 2j)` for `k ∈ ℤ`, and the `q`-Laplacian of the model is
the diagonal operator on `ℓ²(ℤ)` with entries `[k]_q²`.

`q_fourier_model_every_item` proves, for `q > 1`: the operator is self-adjoint and non-negative; its spectrum is
`{[k]_q² : k ≥ 0}`; every resolvent is compact; the eigenspace of `0` is spanned by the mode `0` and that of
`[k]_q²` by the modes `k` and `-k`, which are different; the eigenvalues listed with multiplicity in increasing
order are `[⌈n/2⌉]_q²`; and the Sobolev bound with its constant.
-/

set_option autoImplicit false

namespace MathlibExt.DiagonalOperator.QFourier

open AddCircle MeasureTheory

/-- The `q`-integer `[k]_q = Σ_{j < |k|} q^(|k| - 1 - 2j)`. -/
noncomputable def qn (q : ℝ) (k : ℤ) : ℝ := ∑ j ∈ Finset.range k.natAbs, q ^ ((k.natAbs : ℤ) - 1 - 2 * j)

theorem qn_nonneg {q : ℝ} (hq : 1 < q) (k : ℤ) : 0 ≤ qn q k :=
  Finset.sum_nonneg fun _ _ => zpow_nonneg (by linarith) _

theorem qn_zero (q : ℝ) : qn q 0 = 0 := rfl

theorem qn_neg (q : ℝ) (k : ℤ) : qn q (-k) = qn q k := by unfold qn; rw [Int.natAbs_neg]

theorem qn_succ {q : ℝ} (hq : 1 < q) (n : ℕ) : qn q (n + 1 : ℕ) = q * qn q n + q ^ (-(n : ℤ)) := by
  have h0 : q ≠ 0 := by linarith
  unfold qn
  rw [Int.natAbs_natCast, Int.natAbs_natCast, Finset.sum_range_succ, Finset.mul_sum]
  refine congrArg₂ _ (Finset.sum_congr rfl fun j _ => ?_) (congrArg _ (by push_cast; ring))
  rw [← zpow_one_add₀ h0]
  exact congrArg _ (by push_cast; ring)

theorem qn_strictMono {q : ℝ} (hq : 1 < q) : StrictMono fun n : ℕ => qn q n :=
  strictMono_nat_of_lt_succ fun n => by
    have h1 := qn_succ hq n
    have h2 : 0 < q ^ (-(n : ℤ)) := zpow_pos (by linarith) _
    have h3 := qn_nonneg hq n
    show qn q n < qn q (n + 1 : ℕ)
    nlinarith

theorem pow_le_qn {q : ℝ} (hq : 1 < q) (n : ℕ) : q ^ n ≤ qn q (n + 1 : ℕ) := by
  induction n with
  | zero => rw [qn_succ hq]; simp [qn_zero]
  | succ n ih =>
    rw [qn_succ hq, pow_succ']
    have h2 : 0 < q ^ (-((n + 1 : ℕ) : ℤ)) := zpow_pos (by linarith) _
    have := mul_le_mul_of_nonneg_left ih (by linarith : 0 ≤ q)
    linarith

theorem qn_natAbs (q : ℝ) (k : ℤ) : qn q (k.natAbs : ℤ) = qn q k := by unfold qn; rw [Int.natAbs_natCast]

theorem sq_eq_iff {q : ℝ} (hq : 1 < q) (k l : ℤ) : qn q k ^ 2 = qn q l ^ 2 ↔ k = l ∨ k = -l := by
  rw [pow_left_inj₀ (qn_nonneg hq k) (qn_nonneg hq l) two_ne_zero, ← qn_natAbs q k, ← qn_natAbs q l,
    (qn_strictMono hq).injective.eq_iff' rfl, Int.natAbs_eq_natAbs_iff]

theorem finite_le {q : ℝ} (hq : 1 < q) (B : ℝ) : {k : ℤ | |qn q k ^ 2| ≤ B}.Finite := by
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (|B| + 1) hq
  refine (Set.finite_Icc (-(n : ℤ)) n).subset fun k hk => ?_
  by_contra hc
  have hk2 : n + 1 ≤ k.natAbs := by
    rw [Set.mem_Icc, not_and_or] at hc; omega
  have h1 := (qn_strictMono hq).monotone hk2
  have h2 := pow_le_qn hq n
  rw [show ((k.natAbs : ℕ) : ℤ) = (k.natAbs : ℤ) from rfl] at h1
  have h3 : |B| + 1 ≤ qn q k := by rw [← qn_natAbs]; exact (hn.le.trans h2).trans h1
  have h4 : |qn q k ^ 2| ≤ B := hk
  rw [abs_of_nonneg (sq_nonneg _)] at h4
  have := le_abs_self B
  have := abs_nonneg B
  nlinarith

theorem summable_nat {q : ℝ} (hq : 1 < q) : Summable fun n : ℕ => (1 + qn q (n + 1 : ℕ) ^ 2)⁻¹ := by
  have h0 : 0 < q := by linarith
  refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_)
    (summable_geometric_of_lt_one (inv_nonneg.mpr (sq_nonneg q)) (inv_lt_one_of_one_lt₀ (by nlinarith : 1 < q ^ 2)))
  rw [inv_pow, ← pow_mul, mul_comm, pow_mul]
  refine inv_anti₀ (by positivity) ?_
  have := pow_le_pow_left₀ (by positivity) (pow_le_qn hq n) 2
  linarith

/-- The constant of the Sobolev bound: its series converges, and folds to twice a series over `k ≥ 1`. -/
theorem hasSum_const {q : ℝ} (hq : 1 < q) :
    HasSum (fun k : ℤ => (1 + qn q k ^ 2)⁻¹) (1 + 2 * ∑' n : ℕ, (1 + qn q (n + 1 : ℕ) ^ 2)⁻¹) := by
  have h := (summable_nat hq).hasSum
  generalize ∑' n : ℕ, (1 + qn q (n + 1 : ℕ) ^ 2)⁻¹ = S at h ⊢
  have h2 : HasSum (fun n : ℕ => (1 + qn q (-((n : ℤ) + 1)) ^ 2)⁻¹) S := by
    rw [show (fun n : ℕ => (1 + qn q (-((n : ℤ) + 1)) ^ 2)⁻¹) = fun n : ℕ => (1 + qn q (n + 1 : ℕ) ^ 2)⁻¹ from
      funext fun n => by rw [qn_neg, Nat.cast_succ]]
    exact h
  have h1 : HasSum (fun n : ℕ => (1 + qn q ((n : ℤ) + 1) ^ 2)⁻¹) S := by
    rw [show (fun n : ℕ => (1 + qn q ((n : ℤ) + 1) ^ 2)⁻¹) = fun n : ℕ => (1 + qn q (n + 1 : ℕ) ^ 2)⁻¹ from
      funext fun n => by rw [Nat.cast_succ]]
    exact h
  have e : 1 + 2 * S = S + (1 + qn q 0 ^ 2)⁻¹ + S := by
    rw [qn_zero, zero_pow two_ne_zero, add_zero, inv_one]; ring
  rw [e]
  exact HasSum.of_add_one_of_neg_add_one (f := fun k : ℤ => (1 + qn q k ^ 2)⁻¹) h1 h2

/-- The eigenvectors: `v` is in the domain with `Δ v = c v` exactly when `v` is supported on the modes of entry `c`. -/
theorem eigen_iff {ι : Type*} (d : ι → ℝ) (c : ℝ) (v : L2 ι) :
    (∃ h : v ∈ (diagOp d).domain, diagOp d ⟨v, h⟩ = (c : ℂ) • v) ↔ ∀ i, d i ≠ c → v i = 0 := by
  constructor
  · rintro ⟨h, e⟩ i hi
    have := congrArg (fun w : L2 ι => w i) e
    have h1 : (d i : ℂ) * v i = c * v i := this
    have h2 : ((d i : ℂ) - c) * v i = 0 := by rw [sub_mul, h1, sub_self]
    exact (mul_eq_zero.mp h2).resolve_left (sub_ne_zero.mpr fun h => hi (Complex.ofReal_injective h))
  · intro h
    have e : ∀ i, (d i : ℂ) * v i = c * v i := fun i => by
      by_cases hi : d i = c
      · rw [hi]
      · rw [h i hi, mul_zero, mul_zero]
    refine ⟨memℓp_congr ((lp.memℓp v).const_smul (c : ℂ)) e, ?_⟩
    ext i
    exact e i

/-- A sequence supported on `k` and `-k` is a combination of the two modes. -/
theorem two_modes (v : L2 ℤ) {k : ℤ} (hk : k ≠ 0) (h : ∀ l, ¬(l = k ∨ l = -k) → v l = 0) :
    v = v k • lp.single 2 k 1 + v (-k) • lp.single 2 (-k) 1 := by
  have hne : k ≠ -k := by omega
  ext l
  rw [lp.coeFn_add, Pi.add_apply, lp.coeFn_smul, lp.coeFn_smul, Pi.smul_apply, Pi.smul_apply]
  by_cases h1 : l = k
  · subst h1
    rw [lp.single_apply_self, lp.single_apply_ne _ _ _ hne, smul_zero, add_zero, smul_eq_mul, mul_one]
  · by_cases h2 : l = -k
    · subst h2
      rw [lp.single_apply_self, lp.single_apply_ne _ _ _ h1, smul_zero, zero_add, smul_eq_mul, mul_one]
    · rw [lp.single_apply_ne _ _ _ h1, lp.single_apply_ne _ _ _ h2, smul_zero, smul_zero, add_zero]
      exact h l (not_or.mpr ⟨h1, h2⟩)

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
