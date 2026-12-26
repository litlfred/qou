import QOU.Transcendental.MathlibExt.QBorelLevel.Decay

/-!
# The q-Borel transform of a convergent Laurent series is entire

For a convergent Laurent series `U` with coefficients in a normed space and an invertible bounded
operator `L`, the series `∑ t₋ₙ Lⁿ Uₙ` converges absolutely.

Archimedean step: T1 summable_norm_borel
-/

namespace MathlibExt.QBorelLevel

variable {K E : Type*} [NontriviallyNormedField K] [NormedAddCommGroup E] [NormedSpace K E]

/-- The term of index `n` of the q-Borel transform of `U` at the operator `j L`, for `j = ζ ^ i`. -/
def borelTerm (ζ : Kˣ) (t : ℤ → K) (L : (E →L[K] E)ˣ) (U : ℤ → E) (i : ℕ) (n : ℤ) : E :=
  ((ζ ^ ((i : ℤ) * n) : Kˣ) : K) • ((L ^ n : (E →L[K] E)ˣ) : E →L[K] E) (t (-n) • U n)

theorem summable_norm_borel {q : Kˣ} (hq : 1 < ‖(q : K)‖) {δ : ℕ} (hδ : 0 < δ) {t : ℤ → K}
    (ht : IsLevelKernel q δ t) (L : (E →L[K] E)ˣ) {U : ℤ → E} (hU : IsConvLaurent U) :
    Summable fun n : ℤ => ‖((L ^ n : (E →L[K] E)ˣ) : E →L[K] E) (t (-n) • U n)‖ := by
  obtain ⟨⟨N, hN⟩, C, R, hR, hC⟩ := hU
  have hpow : ∀ (n : ℕ) (v : E), ‖((L : E →L[K] E) ^ n) v‖ ≤ ‖(L : E →L[K] E)‖ ^ n * ‖v‖ := by
    intro n
    induction n with
    | zero => intro v; simp
    | succ n ih =>
      intro v
      rw [pow_succ, ContinuousLinearMap.mul_apply]
      calc _ ≤ ‖(L : E →L[K] E)‖ ^ n * ‖(L : E →L[K] E) v‖ := ih _
        _ ≤ ‖(L : E →L[K] E)‖ ^ n * (‖(L : E →L[K] E)‖ * ‖v‖) := by
            gcongr; exact ContinuousLinearMap.le_opNorm _ _
        _ = _ := by ring
  refine Summable.of_nat_of_neg ?_ ?_
  · obtain ⟨B, hB0, hB⟩ := exists_kernel_bound hq hδ ht (2 * (‖(L : E →L[K] E)‖ * R))
      (by positivity)
    refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun n => ?_)
      ((summable_geometric_two).mul_left (B * |C|))
    have h1 := hB n
    have h2 := hC n
    rw [zpow_natCast, Units.val_pow_eq_pow_val]
    calc _ ≤ ‖(L : E →L[K] E)‖ ^ n * ‖t (-n) • U n‖ := hpow n _
      _ ≤ ‖(L : E →L[K] E)‖ ^ n * (‖t (-n)‖ * (|C| * R ^ n)) := by
          rw [norm_smul]
          gcongr
          exact h2.trans (by gcongr; exact le_abs_self C)
      _ = (‖t (-n)‖ * (2 * (‖(L : E →L[K] E)‖ * R)) ^ n) * |C| * (1 / 2) ^ n := by
          have h3 : (2 * (‖(L : E →L[K] E)‖ * R)) ^ n * (1 / 2 : ℝ) ^ n
              = ‖(L : E →L[K] E)‖ ^ n * R ^ n := by
            rw [← mul_pow, ← mul_pow]; congr 1; ring
          linear_combination (-‖t (-n)‖ * |C|) * h3
      _ ≤ B * |C| * (1 / 2) ^ n := by gcongr
  · refine summable_of_ne_finset_zero (s := Finset.range ((-N).toNat + 1)) fun n hn => ?_
    rw [Finset.mem_range] at hn
    rw [hN (-n) (by omega)]
    simp

end MathlibExt.QBorelLevel
