import QOU.Transcendental.BraidKnotOctonion.PLPush
import QOU.Transcendental.BraidKnotOctonion.PLPush.PushSmulOfGaugeEqOne
import QOU.Core.CutLimit

set_option autoImplicit false

/-!
# The pull time of the convex push as the located cut of bisection

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate), 2026-12-04
(per-theorem strangler: one archimedean statement per module), and Carl's card on the
classical-choice items ("constructive rewrite, else a named Coev conjecture").

`QOU.MathlibExt.PL.pullTime S w y` is `Classical.choose` of the intermediate value theorem for
the root function `f(t) = t − pushCoef S (y − t • w)` on `[0, 1]`. Its constructive replacement
is bisection: start from `[0, 1]`, where `f(0) ≤ 0 ≤ f(1)` because the push coefficient lies in
`[0, 1]`, and keep the half on which `f` changes sign. When `gauge S w < 1`, `root_fun_mono`
says `f` grows at rate at least `1 − gauge S w > 0`, so `f` is strictly increasing and its root
`pullTime S w y` is trapped in every bisection interval. The left endpoints therefore converge
to the pull time as a located cut with rate `(1/2)^n`.

Archimedean step: T2 pullTime_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.PLPullTimeLocatedCut

open QOU.Core.CutLimit QOU.MathlibExt.PL

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The root function `t ↦ t − pushCoef S (y − t • w)` whose root is the pull time. -/
noncomputable def rootFun (S : Set E) (w y : E) (t : ℝ) : ℝ := t - pushCoef S (y - t • w)

/-- The bisection interval for the root of `rootFun S w y` after `n` steps, from `[0, 1]`. -/
noncomputable def pullBisect (S : Set E) (w y : E) : ℕ → ℝ × ℝ
  | 0 => (0, 1)
  | n + 1 =>
    let p := pullBisect S w y n
    let m := (p.1 + p.2) / 2
    if rootFun S w y m ≤ 0 then (m, p.2) else (p.1, m)

/-- **The pull time is the located cut of bisection**: for a convex neighbourhood `S` of `0`
and `gauge S w < 1`, the left bisection endpoints satisfy `|a_n − pullTime S w y| ≤ (1/2)^n`,
so they converge to the pull time, as a located cut and as a limit in `ℝ`. -/
theorem pullTime_convergesTo {S : Set E} (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E)) {w : E}
    (hw : gauge S w < 1) (y : E) :
    ConvergesTo (fun n => (pullBisect S w y n).1) (pullTime S w y) ∧
      Filter.Tendsto (fun n => (pullBisect S w y n).1) Filter.atTop (nhds (pullTime S w y)) := by
  -- the bisection invariant: a sign change and width `(1/2)^n`
  have hspec : ∀ n, rootFun S w y (pullBisect S w y n).1 ≤ 0 ∧
      0 ≤ rootFun S w y (pullBisect S w y n).2 ∧
      (pullBisect S w y n).2 - (pullBisect S w y n).1 = (1 / 2) ^ n := by
    intro n
    induction n with
    | zero =>
      simp only [pullBisect, rootFun, pow_zero]
      refine ⟨?_, ?_, by norm_num⟩
      · linarith [pushCoef_nonneg (S := S) (y - (0 : ℝ) • w)]
      · linarith [pushCoef_le_one (S := S) (y - (1 : ℝ) • w)]
    | succ n ih =>
      obtain ⟨h1, h2, h3⟩ := ih
      simp only [pullBisect]
      split_ifs with hm
      · refine ⟨hm, h2, ?_⟩
        rw [pow_succ]; linear_combination h3 / 2
      · refine ⟨h1, (not_le.mp hm).le, ?_⟩
        rw [pow_succ]; linear_combination h3 / 2
  obtain ⟨-, hτ⟩ := pullTime_spec hc h0 w y
  obtain ⟨τ, hτdef⟩ : ∃ τ, τ = pullTime S w y := ⟨_, rfl⟩
  rw [← hτdef] at hτ ⊢
  have hroot : rootFun S w y τ = 0 := by simp only [rootFun]; linarith
  have hg : 0 < 1 - gauge S w := by linarith
  have hbound : ∀ n, |(pullBisect S w y n).1 - τ| ≤ 1 * (1 / 2) ^ n := by
    intro n
    obtain ⟨h1, h2, h3⟩ := hspec n
    have ha : (pullBisect S w y n).1 ≤ τ := by
      by_contra h
      have hlt : τ < (pullBisect S w y n).1 := lt_of_not_ge h
      have hm := root_fun_mono hc h0 y w hlt.le
      have hpos := mul_pos hg (sub_pos.mpr hlt)
      simp only [rootFun] at h1 hroot
      linarith
    have hb : τ ≤ (pullBisect S w y n).2 := by
      by_contra h
      have hlt : (pullBisect S w y n).2 < τ := lt_of_not_ge h
      have hm := root_fun_mono hc h0 y w hlt.le
      have hpos := mul_pos hg (sub_pos.mpr hlt)
      simp only [rootFun] at h2 hroot
      linarith
    rw [abs_sub_comm, abs_of_nonneg (by linarith)]
    linarith
  have hconv : ConvergesTo (fun n => (pullBisect S w y n).1) τ :=
    convergesTo_of_geometric (K₀ := 0) (C := 1) (r := 1 / 2) (by norm_num) (by norm_num)
      fun n _ => by rw [Nat.sub_zero]; exact hbound n
  refine ⟨hconv, Metric.tendsto_atTop.mpr fun ε hε => ?_⟩
  obtain ⟨N, hN⟩ := tendstoEps_of_convergesTo hconv ε hε
  exact ⟨N, fun n hn => by rw [Real.dist_eq]; exact hN n hn⟩

end QOU.Transcendental.PLPullTimeLocatedCut
