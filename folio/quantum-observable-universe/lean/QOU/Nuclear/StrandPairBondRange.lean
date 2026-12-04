import QOU.Nuclear.CrossingStrandBondRange

/-!
# A bond carried by `k` strands has range `lam / k`

Bean `qou-jn4w`; probe D12 (`computations/probes/shell_coulomb_attribution/two_strand_range_probe.py`,
PR #11336). Conditional on the owner-ruled premise `CrossingStrandBondRangeHypothesis`
(2026-12-04, PR #11342). Production bonds use one conjugate strand pair, `p = 2`
(`QOU.Nuclear.BondFundamentalPortConjecture.portCap_two_eq_cap3Strand`), so a production bond is
carried by two crossing strands.

A bond carried by `k` crossing strands has amplitude `bondAmp k r = (amp r)^k`. Proved here
(`§3b-cond`, generic ordered field, no `ℝ`, no `sorry`):

* `bondAmp_range`: `bondAmp k (lam / k) = amp lam` — a `k`-strand bond reaches, at separation
  `lam / k`, the amplitude a one-strand bond has at `lam`. Its range is `lam / k`.
* `pair_range`: the case `k = 2`, range `lam / 2` (`= λ̄_π / 2 = 0.707 fm` with `lam = λ̄_π`).
* `amp_div_lt_one`: `amp (lam / n) < 1` for every `n ≥ 1` (decay already inside the range).
* `bondAmp_lt_amp`: at those separations a bond of `k ≥ 2` strands is strictly weaker than one
  strand, so more strands mean a shorter range.

Not proved (and not claimed): that a nuclear bond *is* carried by two strands (that is
production's rule, and reading W6 says one port), or any binding energy.
-/

namespace QOU.Nuclear.StrandPairBondRange

open QOU.Nuclear.CrossingStrandBondRange

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
variable {lam : F} [h : CrossingStrandBondRangeHypothesis F lam]

/-- Amplitude of a bond carried by `k` crossing strands at separation `r`. -/
def bondAmp (k : ℕ) (r : F) : F := h.amp r ^ k

theorem bondAmp_eq_amp_nsmul (k : ℕ) (r : F) (hr : 0 ≤ r) :
    bondAmp (lam := lam) k r = h.amp (k • r) :=
  strands_compose r hr k

theorem amp_div_pow (n : ℕ) (hn : 0 < n) : h.amp (lam / n) ^ n = h.amp lam := by
  have hn' : (n : F) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  have hr : 0 ≤ lam / n := div_nonneg h.lam_pos.le (Nat.cast_nonneg n)
  rw [← amp_nsmul _ hr n, nsmul_eq_mul]
  congr 1
  field_simp

/-- A `k`-strand bond has range `lam / k`. -/
theorem bondAmp_range (k : ℕ) (hk : 0 < k) :
    bondAmp (lam := lam) k (lam / k) = h.amp lam :=
  amp_div_pow k hk

/-- A strand-pair bond (production, `p = 2`) has range `lam / 2`. -/
theorem pair_range : bondAmp (lam := lam) 2 (lam / 2) = h.amp lam := by
  have := bondAmp_range (lam := lam) 2 (by norm_num)
  simpa using this

theorem amp_div_lt_one (n : ℕ) (hn : 0 < n) : h.amp (lam / n) < 1 := by
  by_contra hc
  push_neg at hc
  have h1 : 1 ≤ h.amp (lam / n) ^ n := one_le_pow₀ hc
  rw [amp_div_pow n hn] at h1
  exact absurd h.amp_lam_lt_one (not_lt.mpr h1)

/-- At separation `lam / n`, a bond of `k ≥ 2` strands is strictly weaker than one strand. -/
theorem bondAmp_lt_amp (n : ℕ) (hn : 0 < n) (k : ℕ) (hk : 2 ≤ k) :
    bondAmp (lam := lam) k (lam / n) < h.amp (lam / n) := by
  have hpos : 0 < h.amp (lam / n) :=
    h.amp_pos _ (div_nonneg h.lam_pos.le (Nat.cast_nonneg n))
  have hlt : h.amp (lam / n) < 1 := amp_div_lt_one n hn
  unfold bondAmp
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
  rw [pow_succ]
  have hj : h.amp (lam / n) ^ (j + 1) < 1 := pow_lt_one₀ hpos.le hlt (by omega)
  calc h.amp (lam / n) ^ (j + 1) * h.amp (lam / n)
      < 1 * h.amp (lam / n) := mul_lt_mul_of_pos_right hj hpos
    _ = h.amp (lam / n) := one_mul _

end QOU.Nuclear.StrandPairBondRange
