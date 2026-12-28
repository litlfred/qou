import MathlibExt.DiagonalOperator.SelfAdjoint

/-!
# The entries and the modes of the `q`-Fourier model

`qn q k` is the `q`-integer `[k]_q = Σ_{j < |k|} q^(|k| - 1 - 2j)` for `k ∈ ℤ`. For `q > 1` it increases in `|k|`, it is at
least `q^(|k| - 1)`, and `[k]_q² = [l]_q²` exactly when `k = ± l`.

`eigen_iff` describes the eigenvectors of a diagonal operator, and `two_modes` the sequences supported on `k` and `-k`.
-/

set_option autoImplicit false

namespace MathlibExt.DiagonalOperator.QFourier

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

end MathlibExt.DiagonalOperator.QFourier
