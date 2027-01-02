import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowLineEqNear
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowLineAnalytic
import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResFunParam
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowLineSub
import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResSerJet

/-!
# The state integral is the sum of its residues, on an arc

One step of `PowerStateIntegral.lean`.

The identity theorem in `ζ` on a strip.

Archimedean step: T3 powLine_eq_arc
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerSlash (e)
open QOU.QCalculus.GaroufalidisWheelerFigureEight (NearI)

/-- The integral is the sum of its residues for `|b| = 1` and `b` near `e^{πi/4}`. -/
theorem powLine_eq_arc {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {b ζ : ℂ} (hb : NearI b) {h : ℝ}
    (h0 : 0 < h) (h1 : h < b.re) (hζ : InStrip A D h b ζ) :
    powLine A D h b ζ = 2 * Real.pi * coef2 (resFun A D b ζ) := by
  have hb' := hb
  obtain ⟨r, i, n, -⟩ := hb
  have hbi : b⁻¹.re = b.re := by rw [inv_re, normSq_apply]; rw [show b.re * b.re + b.im * b.im = 1 by linarith, div_one]
  have hQ : (b + b⁻¹).re = 2 * b.re := by rw [add_re, hbi]; ring
  have A1 : (1 : ℝ) ≤ A := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hA
  have D1 : (1 : ℝ) ≤ D := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hD
  have sub := fun h h0 h1 hζ => powLine_sub (A := A) (D := D) (ζ := ζ) hAD r (h₀ := -(3 / 4 * b.re)) (h₁ := h) (by linarith) h0
    (by linarith) (by linarith) h1 (by rw [hbi]; exact h1) hζ
  let S : Set ℂ := re ⁻¹' Ioo (-(7 / 4 * A * b.re)) (7 / 4 * D * b.re)
  have hS : IsPreconnected S := ((convex_Ioo _ _).linear_preimage reLm).isPreconnected
  have inS : ∀ z ∈ S, InStrip A D (-(3 / 4 * b.re)) b z := fun z hz => by
    obtain ⟨u, v⟩ := hz
    constructor <;> rw [hQ] <;> nlinarith
  have an : AnalyticOnNhd ℂ (fun z => powLine A D (-(3 / 4 * b.re)) b z + 2 * Real.pi * coef2 (powNumer A D b z)) S :=
    fun z hz => (AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => powLine A D (-(3 / 4 * b.re)) p.2 p.1) (f := fun z => (z, b))
      (powLine_analyticAt r (goodLine_left r (by linarith) (by linarith) (by linarith)) (inS z hz))
      (analyticAt_id.prod analyticAt_const)).fun_add (analyticAt_const.fun_mul
        (coef2_param (F := fun z s => powNumer A D b z s) (by
          have R : AnalyticAt ℂ (fun p : ℂ × ℂ => regExtension b p.2) (z, 0) :=
            AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => regExtension p.1 p.2) (f := fun p : ℂ × ℂ => (b, p.2))
              (regExtension_analyticAt r (by simpa using r) (by simpa [hbi] using r)) (analyticAt_const.prod analyticAt_snd)
          unfold powNumer
          exact ((R.fun_pow _).fun_mul (AnalyticAt.cexp' (analyticAt_const.fun_mul (analyticAt_const.fun_mul
            ((analyticAt_snd.fun_pow 2).fun_sub (analyticAt_const.fun_mul analyticAt_snd)))).fun_neg)).fun_mul
              (AnalyticAt.cexp' ((analyticAt_const.fun_mul analyticAt_fst).fun_mul analyticAt_snd)))).2.2)
  have an' : AnalyticOnNhd ℂ (fun z => 2 * Real.pi * coef2 (resFun A D b z)) S := fun z _ =>
    analyticAt_const.fun_mul (coef2_resFun_analyticAt hA hD analyticAt_const analyticAt_id r i)
  have hz : ζ ∈ S := by
    obtain ⟨u, v⟩ := hζ
    rw [hQ] at u v
    constructor <;> nlinarith
  have m : (((-(7 / 4 * A) + 1 / 8) * b.re : ℝ) : ℂ) ∈ S := by
    constructor <;> rw [ofReal_re] <;> nlinarith
  have key := an.eqOn_of_preconnected_of_eventuallyEq an' hS m (by
    have c : ContinuousAt re (((-(7 / 4 * A) + 1 / 8) * b.re : ℝ) : ℂ) := continuous_re.continuousAt
    filter_upwards [c.eventually (lt_mem_nhds (by rw [ofReal_re]; nlinarith : -(7 / 4 * A) * b.re < _)),
      c.eventually (gt_mem_nhds (by rw [ofReal_re]; nlinarith : _ < (-(7 / 4 * A) + 1 / 4) * b.re))] with z u v
    exact powLine_eq_near hAD hA hD hb' u v) hz
  beta_reduce at key
  rw [← key, ← sub h h0 h1 hζ]; ring

end Complex.Faddeev
