import QOU.StandardModel.AStarAreaLaw
import QOU.Transcendental.Confinement.SU3WilsonAreaLaw
import Mathlib.Analysis.Complex.ExponentialBounds

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The area law for `SU(3)` lattice gauge theory on the lattice `A₄*`

On any finite set `Λ` of plaquettes of `A₄*`, with link variables in `SU(3)`, Haar measure on the
links and Wilson weight `exp ((β / 3) Re tr U_q)`, the loop of the `Rt × Rx` parallelogram satisfies

  `|⟨Re tr U_C⟩| ≤ 3 · 2 ^ (2 (Rt + Rx)) · ((100/9) (exp (3β/2) - 1)) ^ (Rt Rx)`

for `0 ≤ β ≤ 1/18`. The base of the area power is less than `1` there. The constants do not depend on
`Λ`. Nothing is claimed for larger `β`.

Archimedean step: T3 `su3_astar_area_law_exp`
-/

namespace QOU.Transcendental.Confinement.SU3AStarAreaLaw

open Finset
open PeelingAreaBound hiding star
open QOU.StandardModel.AStarAreaLaw
open QOU.Transcendental.Confinement.CompactGaugeHaarModel
open QOU.Transcendental.Confinement.SU3WilsonAreaLaw

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V] {G : Type*} [AddCommGroup G] [DecidableEq G] {s : Fin 5 → G}

/-- **Area law for `SU(3)` on `A₄*`**, for `0 ≤ β` with `exp (3β/2) ≤ 109/100`. -/
theorem su3_astar_area_law_exp (h3 : Module.finrank ℂ V = 3) (S : Shadow s) (hs : ∀ i, s i ≠ 0)
    {Λ : Finset (Cell G)} (hΛ : Ordered Λ) (Rt Rx : ℕ) {β : ℝ} (h0 : 0 ≤ β)
    (h1 : Real.exp (3 * β / 2) ≤ 109 / 100) :
    |linkIntegral (Link G) (SU V) ((∏ q : Λ, ofHol (wilson V β) (pword s q.1)) *
        ofHol (reTr V) (loopWord s Rt Rx))| ≤
      3 * (2 ^ (2 * (Rt + Rx)) * (100 / 9 * (Real.exp (3 * β / 2) - 1)) ^ (Rt * Rx)) *
        linkIntegral (Link G) (SU V) (∏ q : Λ, ofHol (wilson V β) (pword s q.1)) := by
  have hge : 1 ≤ Real.exp (3 * β / 2) := Real.one_le_exp (by positivity)
  have hb (g : SU V) : -(3 / 2) ≤ reTr V g ∧ |reTr V g| ≤ 3 :=
    SU3TraceBound.re_trace_bounds h3 (op g) g.1.2 g.2
  have hm := haarModel (E := Link G) (centre h3).1 (fun q : Λ => pword s q.1)
    (loopWord s Rt Rx) (wilson V β) (reTr V) (a := Real.exp (-(β / 2)))
    (x := 100 / 9 * (Real.exp (3 * β / 2) - 1) * (9 / 100)) (D := 3) (Real.exp_pos _).le
    (fun g => Real.exp_le_exp.2 (by nlinarith [(hb g).1]))
    (fun g => by
      have h2 : (1 + 100 / 9 * (Real.exp (3 * β / 2) - 1) * (9 / 100)) * Real.exp (-(β / 2)) =
          Real.exp β := by
        have : 1 + 100 / 9 * (Real.exp (3 * β / 2) - 1) * (9 / 100) = Real.exp (3 * β / 2) := by
          ring
        rw [this, ← Real.exp_add]; congr 1; ring
      rw [h2]
      exact Real.exp_le_exp.2 (by nlinarith [(abs_le.1 (hb g).2).2]))
    (fun g => (hb g).2) (centre h3).2
  simp only [wch_pword] at hm
  have h := centre_area_law (K := ℝ) S hs hΛ (x₀ := 9 / 100)
    (ρ := 100 / 9 * (Real.exp (3 * β / 2) - 1)) (by norm_num) (by linarith) (by linarith) hm
  simpa only [add_sub_cancel] using h

/-- **Area law for `SU(3)` on `A₄*`**, for `0 ≤ β ≤ 1/18`, with a factor per plaquette that is less
than `1`. -/
theorem su3_astar_area_law (h3 : Module.finrank ℂ V = 3) {Λ : Finset (Cell (Fin 4 → ℤ))}
    (hΛ : Ordered Λ) (Rt Rx : ℕ) {β : ℝ} (h0 : 0 ≤ β) (h1 : β ≤ 1 / 18) :
    100 / 9 * (Real.exp (3 * β / 2) - 1) < 1 ∧
    |linkIntegral (Link (Fin 4 → ℤ)) (SU V) ((∏ q : Λ, ofHol (wilson V β) (pword astarStep q.1)) *
        ofHol (reTr V) (loopWord astarStep Rt Rx))| ≤
      3 * (2 ^ (2 * (Rt + Rx)) * (100 / 9 * (Real.exp (3 * β / 2) - 1)) ^ (Rt * Rx)) *
        linkIntegral (Link (Fin 4 → ℤ)) (SU V)
          (∏ q : Λ, ofHol (wilson V β) (pword astarStep q.1)) := by
  have h12 : Real.exp (1 / 12) ^ 12 < (109 / 100 : ℝ) ^ 12 := by
    rw [← Real.exp_nat_mul]
    have : ((12 : ℕ) : ℝ) * (1 / 12) = 1 := by norm_num
    rw [this]
    exact Real.exp_one_lt_d9.trans (by norm_num)
  have hlt : Real.exp (3 * β / 2) < 109 / 100 :=
    (Real.exp_le_exp.2 (by linarith)).trans_lt (lt_of_pow_lt_pow_left₀ 12 (by norm_num) h12)
  exact ⟨by linarith, su3_astar_area_law_exp h3 astarShadow astarStep_ne_zero hΛ Rt Rx h0 hlt.le⟩

end QOU.Transcendental.Confinement.SU3AStarAreaLaw
