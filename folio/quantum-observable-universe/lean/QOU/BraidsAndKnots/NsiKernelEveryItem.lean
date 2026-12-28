import QOU.BraidsAndKnots.nsi_q_deformed_kernel

/-!
# The q-deformed kernel: hard singularity and simple pole

The kernel is `[2]_q / (r² - ħ_q²)` with `ħ_q = 1 - q⁻¹`. Its denominator is `(r - h)(r + h)` with
`h = |ħ_q|`, and `h ≠ 0`, `[2]_q ≠ 0`, so the pole at `r = h` is simple: `(r - h) K(r) = [2]_q / (r + h)`,
and the right side is not zero at `r = h`.

Base ring: a linearly ordered commutative ring that has arbitrarily small positive elements,
`∀ N > 0, ∃ δ > 0, δ N < 1`. The real numbers and every ordered field have this property, and it is
needed: a blow-up at `h` says that the values near `h` pass every bound `N`. The kernel is read at
separations `r` where `r² - ħ_q²` is a unit; over a field these are all `r ≥ 0` with `r ≠ h`.
-/

namespace QOU.BraidsAndKnots.NsiKernel

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q : K}

omit [IsStrictOrderedRing K] in
/-- `r² - ħ² = (r - |ħ|)(r + |ħ|)`. -/
theorem factor (r : K) : r ^ 2 - hbarQ q ^ 2 = (r - |hbarQ q|) * (r + |hbarQ q|) := by
  rw [← sq_abs (hbarQ q)]; ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem kernel_mul (r : K) (hu : IsUnit (r ^ 2 - hbarQ q ^ 2)) :
    qDeformedKernel q r * (r ^ 2 - hbarQ q ^ 2) = qInt2 q := by
  rw [qDeformedKernel, mul_assoc, Ring.inverse_mul_cancel _ hu, mul_one]

/-- **The simple pole.** Numerator and second factor do not vanish at `r = |ħ|`, and `(r - |ħ|) K(r)` is
`[2]_q / (r + |ħ|)`. -/
theorem simple_pole (hq0 : q ≠ 0) (hq1 : q ≠ 1) :
    qInt2 q ≠ 0 ∧ |hbarQ q| + |hbarQ q| ≠ 0 ∧ ∀ r : K, IsUnit (r ^ 2 - hbarQ q ^ 2) →
      IsUnit (r + |hbarQ q|) ∧
        (r - |hbarQ q|) * qDeformedKernel q r = qInt2 q * Ring.inverse (r + |hbarQ q|) := by
  have hb : 0 < |hbarQ q| := abs_pos.2 (hbarQ_ne_zero hq1)
  refine ⟨qInt2_ne_zero hq0, (add_pos hb hb).ne', fun r hu => ?_⟩
  have h1 : IsUnit (r + |hbarQ q|) := by rw [factor] at hu; exact isUnit_of_mul_isUnit_right hu
  refine ⟨h1, h1.mul_right_cancel ?_⟩
  rw [mul_assoc (qInt2 q), Ring.inverse_mul_cancel _ h1, mul_one, ← kernel_mul r hu, factor]
  ring

/-- The blow-up at `r = |ħ|`. -/
theorem blow_up (hsmall : ∀ N : K, 0 < N → ∃ δ : K, 0 < δ ∧ δ * N < 1) (hq0 : q ≠ 0) (hq1 : q ≠ 1)
    (M : K) (hM : 0 < M) : ∃ δ : K, 0 < δ ∧ ∀ r : K, IsUnit (r ^ 2 - hbarQ q ^ 2) →
      abs (r - |hbarQ q|) < δ → M < |qDeformedKernel q r| := by
  set h := |hbarQ q| with hh
  have hb : 0 < h := abs_pos.2 (hbarQ_ne_zero hq1)
  have ha : 0 < |qInt2 q| := abs_pos.2 (qInt2_ne_zero hq0)
  obtain ⟨e, he, heN⟩ := hsmall (3 * h * M) (by positivity)
  refine ⟨min h (e * |qInt2 q|), lt_min hb (mul_pos he ha), fun r hu hr => ?_⟩
  have h1 : |r - h| < h := hr.trans_le (min_le_left _ _)
  have h2 : |r - h| < e * |qInt2 q| := hr.trans_le (min_le_right _ _)
  have h3 : |r + h| ≤ 3 * h := by
    have := abs_lt.1 h1
    rw [abs_le]; constructor <;> linarith [this.1, this.2]
  have hD : |r ^ 2 - hbarQ q ^ 2| = |r - h| * |r + h| := by rw [factor, abs_mul]
  have hD0 : 0 < |r ^ 2 - hbarQ q ^ 2| := abs_pos.2 hu.ne_zero
  have hk : |qDeformedKernel q r| * |r ^ 2 - hbarQ q ^ 2| = |qInt2 q| := by rw [← abs_mul, kernel_mul r hu]
  refine lt_of_mul_lt_mul_right ?_ hD0.le
  rw [hk, hD]
  calc M * (|r - h| * |r + h|) ≤ M * (e * |qInt2 q| * (3 * h)) :=
        mul_le_mul_of_nonneg_left (mul_le_mul h2.le h3 (abs_nonneg _) (mul_pos he ha).le) hM.le
    _ = e * (3 * h * M) * |qInt2 q| := by ring
    _ < 1 * |qInt2 q| := mul_lt_mul_of_pos_right heN ha
    _ = |qInt2 q| := one_mul _

/-- The sign on the two sides of the pole, for a separation `r ≥ 0`. -/
theorem sign_change (hq0 : q ≠ 0) (r : K) (hr : 0 ≤ r) (hu : IsUnit (r ^ 2 - hbarQ q ^ 2)) :
    (|hbarQ q| < r → 0 < qDeformedKernel q r * qInt2 q) ∧ (r < |hbarQ q| → qDeformedKernel q r * qInt2 q < 0) := by
  have hk : qDeformedKernel q r * qInt2 q * (r ^ 2 - hbarQ q ^ 2) = qInt2 q ^ 2 := by
    rw [mul_right_comm, kernel_mul r hu, sq]
  have hs : 0 < qInt2 q ^ 2 := by
    rw [sq]
    exact mul_self_pos.2 (qInt2_ne_zero hq0)
  rw [← hk] at hs
  have hb := abs_nonneg (hbarQ q)
  refine ⟨fun h => ?_, fun h => ?_⟩
  · refine (pos_iff_pos_of_mul_pos hs).2 ?_
    rw [factor]; exact mul_pos (sub_pos.2 h) (by linarith)
  · refine (neg_iff_neg_of_mul_pos hs).2 ?_
    rw [factor]; exact mul_neg_of_neg_of_pos (sub_neg.2 h) (by linarith)

/-- An ordered field has arbitrarily small positive elements, and the kernel is read at every `r ≥ 0`, `r ≠ |ħ|`. -/
theorem of_isField (hK : IsField K) : (∀ N : K, 0 < N → ∃ δ : K, 0 < δ ∧ δ * N < 1) ∧
    ∀ r : K, 0 ≤ r → r ≠ |hbarQ q| → q ≠ 1 → IsUnit (r ^ 2 - hbarQ q ^ 2) := by
  refine ⟨fun N hN => ?_, fun r hr hne hq1 => ?_⟩
  · obtain ⟨d, hd⟩ := hK.mul_inv_cancel (by linarith : N + 1 ≠ 0)
    have h0 : 0 < d := (pos_iff_pos_of_mul_pos (by rw [hd]; exact one_pos)).1 (by linarith : 0 < N + 1)
    exact ⟨d, h0, by linarith [mul_comm (N + 1) d, mul_add d N 1]⟩
  · have hb : 0 < |hbarQ q| := abs_pos.2 (hbarQ_ne_zero hq1)
    have h0 : r ^ 2 - hbarQ q ^ 2 ≠ 0 := by
      rw [factor]; exact mul_ne_zero (sub_ne_zero.2 hne) (by linarith : (0 : K) < r + |hbarQ q|).ne'
    obtain ⟨d, hd⟩ := hK.mul_inv_cancel h0
    exact isUnit_of_mul_eq_one _ d hd

/-- **The q-deformed kernel, every item.** Let `q ≠ 0, 1` lie in a linearly ordered commutative ring with
arbitrarily small positive elements, and assume the kernel hypothesis (K): the two-point kernel of the filament
`ϱ` at the separation `r = |ϱ(s) - ϱ(t)|` is `[2]_q / (r² - ħ_q²)`. Then, at all pairs `s, t` where the kernel
is defined and with `h = |ħ_q| > 0`:

* the kernel has a hard singularity at `r = h`: it passes every bound `M` near `h`;
* the pole is simple: `(r - h) K = [2]_q / (r + h)`, where `[2]_q ≠ 0` and `h + h ≠ 0`;
* outside the pole the kernel has the sign of `[2]_q`, inside it the opposite sign.

Over an ordered field, such as the real numbers, the kernel is defined at every separation `r ≠ h`. -/
theorem nsi_kernel_every_item {S E : Type*} [AddCommGroup E] (ϱ : S → E) (sep : E → K) (hsep : ∀ x, 0 ≤ sep x)
    (Kcat : S → S → K) (hq0 : q ≠ 0) (hq1 : q ≠ 1)
    (hK : ∀ s t, Kcat s t = qDeformedKernel q (sep (ϱ s - ϱ t))) :
    0 < |hbarQ q| ∧ qInt2 q ≠ 0 ∧ |hbarQ q| + |hbarQ q| ≠ 0 ∧
    ((∀ N : K, 0 < N → ∃ δ : K, 0 < δ ∧ δ * N < 1) → ∀ M : K, 0 < M → ∃ δ : K, 0 < δ ∧
      ∀ s t, IsUnit (sep (ϱ s - ϱ t) ^ 2 - hbarQ q ^ 2) →
        abs (sep (ϱ s - ϱ t) - |hbarQ q|) < δ → M < |Kcat s t|) ∧
    (∀ s t, IsUnit (sep (ϱ s - ϱ t) ^ 2 - hbarQ q ^ 2) →
      (sep (ϱ s - ϱ t) - |hbarQ q|) * Kcat s t = qInt2 q * Ring.inverse (sep (ϱ s - ϱ t) + |hbarQ q|) ∧
      (|hbarQ q| < sep (ϱ s - ϱ t) → 0 < Kcat s t * qInt2 q) ∧
      (sep (ϱ s - ϱ t) < |hbarQ q| → Kcat s t * qInt2 q < 0)) ∧
    (IsField K → (∀ N : K, 0 < N → ∃ δ : K, 0 < δ ∧ δ * N < 1) ∧
      ∀ s t, sep (ϱ s - ϱ t) ≠ |hbarQ q| → IsUnit (sep (ϱ s - ϱ t) ^ 2 - hbarQ q ^ 2)) := by
  obtain ⟨h2, h3, h4⟩ := simple_pole hq0 hq1
  refine ⟨abs_pos.2 (hbarQ_ne_zero hq1), h2, h3, fun hsm M hM => ?_, fun s t hu => ?_, fun hF => ?_⟩
  · obtain ⟨δ, hδ, h⟩ := blow_up hsm hq0 hq1 M hM
    exact ⟨δ, hδ, fun s t hu hr => by rw [hK]; exact h _ hu hr⟩
  · rw [hK]
    exact ⟨(h4 _ hu).2, sign_change hq0 _ (hsep _) hu⟩
  · obtain ⟨a, b⟩ := of_isField (q := q) hF
    exact ⟨a, fun s t hne => b _ (hsep _) hne hq1⟩

end QOU.BraidsAndKnots.NsiKernel
