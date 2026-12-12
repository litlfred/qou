import QOU.Core.CutLimit
import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ
import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.TwistVolLt
/-!
# The twist-filling root `x_k` as a located cut, by Picard iteration

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
`TwistFillingNZ.fillRoot k` is defined by choice from the Banach fixed point of the
filling map `fillT k` on the ball `‖x‖ ≤ 1/4`. The filling map is a `1/2`-contraction
there (`QOU.Core.FillingContraction.fillGen_lipschitz`) and maps the ball into itself
(`fillGen_maps`), so the Picard iterates `x_n = (fillT k)^[n] 0` stay in the ball and
satisfy `‖x_n − x_k‖ ≤ (1/4)·(1/2)^n`. The real and imaginary parts are therefore
located cuts with the explicit geometric rate (`convergesTo_of_geometric`), and the
chosen root is the one every Picard sequence reaches.

Archimedean step: T2 fillRoot_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.FillRootLocatedCut

open Complex QOU.Core.CutLimit QOU.Transcendental.TwistFillingNZ

/-- **The filling root is a located cut, by the geometric rate `(1/4)(1/2)^n`.** For
`k² + 1 ≥ 800`, the real and imaginary parts of the Picard iterates `(fillT k)^[n] 0`
converge to those of `fillRoot k` as located cuts. -/
theorem fillRoot_convergesTo {k : ℤ} (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) :
    ConvergesTo (fun n => ((fillT k)^[n] 0).re) (fillRoot k).re ∧
    ConvergesTo (fun n => ((fillT k)^[n] 0).im) (fillRoot k).im := by
  obtain ⟨hR, hfix⟩ := fillRoot_spec hk
  have hc : ∀ x : ℂ, ‖x‖ ≤ 1 / 4 → ‖2 * Real.pi * I - phi x‖ ≤ 7 :=
    fun _ hx => norm_two_pi_I_sub_le hx
  have hφ : ∀ x y : ℂ, ‖x‖ ≤ 1 / 4 → ‖y‖ ≤ 1 / 4 → ‖phi y - phi x‖ ≤ 1 / 4 * ‖y - x‖ :=
    fun _ _ hx hy => phi_lipschitz hx hy
  have hball : ∀ n : ℕ, ‖(fillT k)^[n] 0‖ ≤ 1 / 4 := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact QOU.Core.FillingContraction.fillGen_maps hc hk ih
  have hrate : ∀ n : ℕ, ‖(fillT k)^[n] 0 - fillRoot k‖ ≤ 1 / 4 * (1 / 2) ^ n := by
    intro n
    induction n with
    | zero => simpa using hR
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      conv_lhs => rw [← hfix]
      have h := QOU.Core.FillingContraction.fillGen_lipschitz (c := 2 * Real.pi * I) hφ hk
        hR (hball n)
      calc ‖fillT k ((fillT k)^[n] 0) - fillT k (fillRoot k)‖
          ≤ 1 / 2 * ‖(fillT k)^[n] 0 - fillRoot k‖ := h
        _ ≤ 1 / 2 * (1 / 4 * (1 / 2) ^ n) := by gcongr
        _ = 1 / 4 * (1 / 2) ^ (n + 1) := by ring
  refine ⟨convergesTo_of_geometric (K₀ := 0) (C := 1 / 4) (r := 1 / 2) (by norm_num)
      (by norm_num) fun n _ => ?_,
    convergesTo_of_geometric (K₀ := 0) (C := 1 / 4) (r := 1 / 2) (by norm_num)
      (by norm_num) fun n _ => ?_⟩
  · rw [Nat.sub_zero, ← Complex.sub_re]
    exact (Complex.abs_re_le_norm _).trans (hrate n)
  · rw [Nat.sub_zero, ← Complex.sub_im]
    exact (Complex.abs_im_le_norm _).trans (hrate n)

end QOU.Transcendental.FillRootLocatedCut
