import QOU.Core.BalancedReciprocalBound
import QOU.Transcendental.MassTheory.SymQIntReciprocalBound

/-!
# A series with `1/n` replaced by `1/[n]_q`, two-sided

For real `q > 0` put `x = (q - 1)²/q = q - 2 + q⁻¹`. Then `[n]_q` is the sequence
`BalancedReciprocalBound.seq x n`, so `0 ≤ 1/n - 1/[n]_q ≤ (x/6)(n - 1/n)` (algebraic, proved there).
Summed against non-negative weights `w`:

    0 ≤ ∑ wₙ/n - ∑ wₙ/[n]_q ≤ (x/6) ∑ wₙ (n - 1/n).

`LiTwoTwoSided` and `QLogTwoSided` are the weights `zⁿ/n` and `yⁿ`.

Archimedean step: T2 weighted_sub_bounds
-/

namespace QOU.Transcendental.MassTheory.QSeriesTwoSided

open Finset SymQIntReciprocalBound QOU.Core.BalancedReciprocalBound

/-- **Weighted comparison.** -/
theorem weighted_sub_bounds {q : ℝ} (hq : 0 < q) {w : ℕ → ℝ} (hw : ∀ n, 0 ≤ w n) {F M : ℝ}
    (hF : HasSum (fun n : ℕ => w n * ((n : ℝ) + 1)⁻¹) F)
    (hM : HasSum (fun n : ℕ => w n * (((n : ℝ) + 1) - ((n : ℝ) + 1)⁻¹)) M) :
    0 ≤ F - ∑' n, w n * (symQInt q (n + 1))⁻¹ ∧
      F - ∑' n, w n * (symQInt q (n + 1))⁻¹ ≤ (q - 1) ^ 2 / q / 6 * M := by
  have hq0 := hq.ne'
  set x := (q - 1) ^ 2 / q with hxd
  have hx : 0 ≤ x := by positivity
  have hs : ∀ n, symQInt q (n + 1) = seq x (n + 1) := fun n => by
    rw [symQInt, Nat.add_sub_cancel, ← pow_mul_seq_succ (x := x) (by rw [hxd]; field_simp) n]
    field_simp
  have key : ∀ n : ℕ, 0 ≤ ((n : ℝ) + 1)⁻¹ - (symQInt q (n + 1))⁻¹ ∧
      ((n : ℝ) + 1)⁻¹ - (symQInt q (n + 1))⁻¹ ≤ x / 6 * (((n : ℝ) + 1) - ((n : ℝ) + 1)⁻¹) := by
    intro n
    have h1 := natCast_le_seq hx (n + 1)
    have h2 := seq_upper hx (n + 1)
    rw [hs]
    push_cast at h1 h2
    set s := seq x (n + 1)
    have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    have hs : 0 < s := hn.trans_le h1
    refine ⟨sub_nonneg.2 (inv_anti₀ hn h1), ?_⟩
    have e1 : ((n : ℝ) + 1)⁻¹ - s⁻¹ = (6 * (s - (n + 1))) / (6 * (n + 1) * s) := by field_simp
    have e2 : x / 6 * (((n : ℝ) + 1) - ((n : ℝ) + 1)⁻¹) =
        ((((n : ℝ) + 1) ^ 2 - 1) * x * s) / (6 * (n + 1) * s) := by field_simp
    rw [e1, e2]
    exact div_le_div_of_nonneg_right h2 (by positivity)
  have h0 : ∀ n, 0 ≤ w n * ((n : ℝ) + 1)⁻¹ - w n * (symQInt q (n + 1))⁻¹ := fun n => by
    rw [← mul_sub]; exact mul_nonneg (hw n) (key n).1
  have h1 : ∀ n, w n * ((n : ℝ) + 1)⁻¹ - w n * (symQInt q (n + 1))⁻¹ ≤
      x / 6 * (w n * (((n : ℝ) + 1) - ((n : ℝ) + 1)⁻¹)) := fun n => by
    rw [← mul_sub]; exact (mul_le_mul_of_nonneg_left (key n).2 (hw n)).trans_eq (by ring)
  have hM' := hM.mul_left (x / 6)
  have hd := Summable.of_nonneg_of_le h0 h1 hM'.summable
  have hg : Summable fun n => w n * (symQInt q (n + 1))⁻¹ := by simpa using hF.summable.sub hd
  have e : F - ∑' n, w n * (symQInt q (n + 1))⁻¹ =
      ∑' n, (w n * ((n : ℝ) + 1)⁻¹ - w n * (symQInt q (n + 1))⁻¹) := by
    rw [hF.summable.tsum_sub hg, hF.tsum_eq]
  rw [e]
  exact ⟨tsum_nonneg h0, (hd.tsum_le_tsum h1 hM'.summable).trans_eq hM'.tsum_eq⟩

end QOU.Transcendental.MassTheory.QSeriesTwoSided
