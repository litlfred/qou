import BraidKnotOctonion.LevelTraceFactors
import BraidKnotOctonion.OcneanuWeightColourPoint

/-!
# The colour point of the Ocneanu trace, every item

The weights at `z N = Q ^ N / (q [N])`, with `Q = q ^ 2`, and the identification of the Markov trace
at `z N` with the weighted trace of the Jimbo action on `(R^N)^{⊗(n+1)}`, over a commutative ring.

* `level_trace`: the trace at level `N`.
* `colour_point_every_item`: every item of the page.
-/

namespace QOU.SchurWeyl

open YoungDiagram Finset QOU.QBeta.WenzlWeight HeckeTemperleyLieb
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.Braiding.JimboCoproduct

/-- The quantum dimension is the bracket `[N]` at `q²`. -/
theorem qDimPoly_eq {R : Type*} [CommRing R] (q : R) (N : ℕ) :
    qDimPoly q N = levelBracket N (q ^ 2) := by
  rw [qDimPoly, levelBracket, ← Fin.sum_univ_eq_sum_range]
  exact Finset.sum_congr rfl fun i _ => pow_mul q 2 i

/-- Let `q` be a unit with inverse `qi`, `N ≥ 1` and `[N] = 1 + q² + ⋯ + q^{2(N−1)}` a unit. Every
Markov trace with parameter `z N` is the trace of the Jimbo action on `(R^N)^{⊗(n+1)}`, weighted by
`q^{2 b}` on the colour `b` and divided by `[N]^{n+1}`; so an element that acts as zero is in the
radical of the trace. -/
theorem level_trace {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) {N : ℕ} (hN : 1 ≤ N)
    (hS : IsUnit (levelBracket N (q ^ 2)))
    (T : HeckeCoset.MarkovTraceFamily R q qi (wenzlZR q N)) (n : ℕ) (x : Hecke R q qi n) :
    T.tr n x = Ring.inverse (levelBracket N (q ^ 2)) ^ (n + 1) *
        (weightDiagMatrix q n N * jimboHeckeHom R hqi N n x).trace ∧
      (jimboEnd (d := N) hqi x = 0 → ∀ y, T.tr n (x * y) = 0) := by
  have hu : qDimPoly q N * Ring.inverse (levelBracket N (q ^ 2)) = 1 := by
    rw [qDimPoly_eq, Ring.mul_inverse_cancel _ hS]
  have hz : wenzlZR q N = q ^ (2 * N - 1) * Ring.inverse (levelBracket N (q ^ 2)) := by
    obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
    rw [wenzlZR_succ q ⟨⟨q, qi, hqi, by rw [mul_comm, hqi]⟩, rfl⟩]
    congr 2
  revert T
  rw [hz]
  intro T
  exact ⟨QOU.Braiding.LevelTrace.tr_eq_level hqi hN hu T n x,
    fun hx y => QOU.Braiding.LevelTrace.tr_mul_eq_zero_of_jimboEnd_eq_zero hqi hN hu T hx y⟩

/-- **Every item of the page on the colour point.** Let `z N = Q ^ N / (q [N])` with `Q = q ^ 2` and
`q, [N]` units. (1) A diagram with four or more rows has weight zero at `z 3`. (2) If `q² − 1`,
`q⁴ − 1` and `q⁶ − 1` are units, the weight of `(1,1,1)` at `z 3` is a unit, and nonzero in a
nonzero ring. The family: `z (N + 1) = q ^ (2 N + 1) / [N + 1]`, with `z 2 = q ^ 3 / (q² + 1)` and
`z 3 = q ^ 5 / (1 + q² + q⁴)`; at every level the weight at `z N` is the product in hook-content form;
and a diagram with more than `N` rows has weight zero at `z N`. The trace: for `N ≥ 1`, every Markov
trace with parameter `z N` is the trace of the Jimbo action on `(R^N)^{⊗(n+1)}`, weighted by `q^{2 b}`
on the colour `b` and divided by `[N]^{n+1}`, and an element that acts as zero is in its radical. -/
theorem colour_point_every_item {R : Type*} [CommRing R] (q : R) (hq : IsUnit q) :
    (IsUnit (1 + q ^ 2 + (q ^ 2) ^ 2) →
      wenzlZR q 3 = q ^ 5 * Ring.inverse (1 + q ^ 2 + q ^ 4) ∧
      (∀ mu : YoungDiagram, 4 ≤ mu.colLen 0 → ocneanuWeight q (wenzlZR q 3) mu = 0) ∧
      (IsUnit (q ^ 2 - 1) → IsUnit (q ^ 4 - 1) → IsUnit (q ^ 6 - 1) →
        IsUnit (ocneanuWeight q (wenzlZR q 3) (YoungDiagram.ofRowLens [1, 1, 1] (by decide))) ∧
        ((1 : R) ≠ 0 →
          ocneanuWeight q (wenzlZR q 3) (YoungDiagram.ofRowLens [1, 1, 1] (by decide)) ≠ 0))) ∧
    wenzlZR q 2 = q ^ 3 * Ring.inverse (q ^ 2 + 1) ∧
    (∀ N, wenzlZR q (N + 1) = q ^ (2 * N + 1) * Ring.inverse (levelBracket (N + 1) (q ^ 2))) ∧
    (∀ N, IsUnit (levelBracket N (q ^ 2)) → ∀ mu : YoungDiagram,
      ocneanuWeight q (wenzlZR q N) mu
        = (q ^ 2) ^ (∑ x ∈ mu.cells, x.1) *
          (∏ x ∈ mu.cells, (1 - QOU.QInteger.ringZpow (q ^ 2) ((N : ℤ) + ((x.2 : ℤ) - x.1))) *
            Ring.inverse (1 - (q ^ 2) ^ hook mu x)) *
          Ring.inverse (levelBracket N (q ^ 2) ^ mu.cells.card) ∧
      (N < mu.colLen 0 → ocneanuWeight q (wenzlZR q N) mu = 0)) ∧
    ∀ {qi : R} (hqi : q * qi = 1) {N : ℕ}, 1 ≤ N → IsUnit (levelBracket N (q ^ 2)) →
      ∀ (T : HeckeCoset.MarkovTraceFamily R q qi (wenzlZR q N)) (n : ℕ) (x : Hecke R q qi n),
        T.tr n x = Ring.inverse (levelBracket N (q ^ 2)) ^ (n + 1) *
            (weightDiagMatrix q n N * jimboHeckeHom R hqi N n x).trace ∧
          (jimboEnd (d := N) hqi x = 0 → ∀ y, T.tr n (x * y) = 0) := by
  have key : ∀ N, IsUnit (levelBracket N (q ^ 2)) → ∀ mu : YoungDiagram, N < mu.colLen 0 →
      ocneanuWeight q (wenzlZR q N) mu = 0 := by
    intro N hN mu h
    have hmem : (N, 0) ∈ mu.cells := by
      rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen]; exact h
    have e := ocneanuNumFactor_wenzlZR q hq hN N 0
    rw [add_zero, sub_self, zero_mul] at e
    rw [ocneanuWeight, Finset.prod_eq_zero hmem e, zero_mul]
  refine ⟨fun hS => ?_, ?_, wenzlZR_succ q hq, fun N hN mu => ⟨?_, key N hN mu⟩,
    fun hqi _ hN hS T n x => level_trace hqi hN hS T n x⟩
  · have hS' : IsUnit (levelBracket 3 (q ^ 2)) := by rw [levelBracket_three]; exact hS
    refine ⟨?_, fun mu h => key 3 hS' mu h, fun h2 h4 h6 => ⟨?_, fun h1 => ?_⟩⟩
    · rw [wenzlZR_succ q hq 2, levelBracket_three, ← pow_mul]
    · exact ocneanuWeight_colourPoint_oneCubed_isUnit q hq hS' h2 h4 h6
    · haveI : Nontrivial R := ⟨1, 0, h1⟩
      exact ocneanuWeight_colourPoint_oneCubed_ne_zero q hq hS' h2 h4 h6
  · rw [wenzlZR_succ q hq 1, levelBracket_two, add_comm (1 : R)]
  · rw [ocneanuWeight_wenzlZR q hq hN]; rfl

end QOU.SchurWeyl
