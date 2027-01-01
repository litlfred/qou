import BraidKnotOctonion.OpenBraidTrace.TraceClass
import BraidKnotOctonion.OpenBraidTrace.Gluing
import BraidKnotOctonion.OpenBraidTrace.BlochInstance
import BraidKnotOctonion.OpenBraidTrace.SaddleFromSum

/-!
# The open trace of `σ₀ⁿ σ₁⁻¹` has the class of `RⁿL`

`open_trace_class`: in the pre-Bloch group of a commutative ring with enough units, six times the class of the solution
`bundleSolution` of the gluing and cusp equations of `RⁿL` is six times twice the four-term class at the saddle of the
open trace of `σ₀ⁿ σ₁⁻¹`. The factor six removes the torsion of the inversion and reflection relations.

`open_trace_class_of_steps` starts from the sum itself: the three step ratios of `SaddleFromSum` are `1`. That the trace is
that sum of `q`-factorials is cited there.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

open QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.PreArchimedeanBloch
  QOU.Archimedean.SubstantiveFillers QOU.Archimedean.TriangulationBlochClass

variable {R : Type*} [CommRing R] [Nontrivial R] [DecidableEq R]

/-- The class of the solution is the sum over the fan. -/
theorem FanData.nzClass_bundleSolution {n : ℕ} (D : FanData R n) (hn : 3 ≤ n) :
    nzClass (D.bundleSolution hn) = ∑ i ∈ Finset.range (n + 1), cls (D.shape i : R) := by
  have h : ∀ j : Fin (n + 1), (((D.bundleSolution hn).w j : Rˣ) : R) = D.shape (pos n j) := fun j => rfl
  rw [nzClass, nzSum]
  simp only [h]
  rw [Fin.sum_univ_eq_sum_range (fun j : ℕ => gen (D.shape (pos n j) : R)), Finset.sum_range_succ, Finset.sum_range_succ',
    show pos n n = 0 from ite_eq_left rfl,
    Finset.sum_congr rfl fun i hi => by rw [show pos n i = i + 1 from ite_eq_right (Finset.mem_range.1 hi).ne]]
  exact map_add (QuotientAddGroup.mk' _) _ _ |>.trans (by rw [map_sum]; rfl)

variable [EnoughUnits R]

/-- **The open trace of `σ₀ⁿ σ₁⁻¹` has the class of `RⁿL`**, for every `n ≥ 3`. -/
theorem open_trace_class {n : ℕ} (hn : 3 ≤ n) (D : Saddle R n) :
    (6 : ℕ) • nzClass ((D.fan (by omega)).bundleSolution hn) = (12 : ℕ) • (cls (D.Z : R) - cls ((D.Z / D.E : Rˣ) : R) -
      cls ((D.Z / D.A : Rˣ) : R) + cls ((D.Z / (D.E * D.A) : Rˣ) : R)) := by
  have key := D.trace_eq_bundle isDilog_six_cls (by omega : 1 ≤ n)
  rw [FanData.nzClass_bundleSolution, Finset.smul_sum]
  linear_combination (norm := module) key

/-- **The same, from the steps of the sum.** At a point where raising `z`, `e` or `f` multiplies the summand of the open
trace of `σ₀ⁿ σ₁⁻¹` by `1` (at `v = 1`, `v^k = -1`), the trace has the class of `RⁿL`. The other hypotheses exclude
degenerate shapes and the second branch of the curve. -/
theorem open_trace_class_of_steps {n : ℕ} (hn : 3 ≤ n) {x y z z0 z1 z2 z3 g : Rˣ}
    (h0 : 1 - ((z ^ 2 : Rˣ) : R) = z0) (h1 : 1 - ((z ^ 2 / x ^ 2 : Rˣ) : R) = z1)
    (h2 : 1 - ((z ^ 2 / y ^ 2 : Rˣ) : R) = z2) (h3 : 1 - ((z ^ 2 / (x ^ 2 * y ^ 2) : Rˣ) : R) = z3)
    (hx : IsUnit (1 - (x : R) ^ 2)) (hx' : IsUnit (1 + (x : R) ^ 2)) (hy : IsUnit (1 - (y : R) ^ 2))
    (hy' : IsUnit (1 + (y : R) ^ 2)) (e1 : (upZ 1 (-1) x y z : R) = downZ 1 x y z)
    (e2 : (upE n 1 x z z : R) = downE 1 (-1) x y z z)
    (e3 : (upE 0 1 y z z : R) = (-((1 * y) ^ 2 : Rˣ) : R) ^ 1 * downE 1 (-1) y x z z)
    (hg : g = z2 ^ 2 / (x ^ 2 * z1 * z3)) (hS : IsUnit ((z2 : R) ^ 2 - (x : R) ^ 2 * z3 ^ 2))
    (hg1 : IsUnit ((g : R) ^ 2 - 1)) (hfan : ∀ i ≤ n, IsUnit ((g : R) ^ 2 + (-(x : R) ^ 2) ^ i)) :
    ∃ s : NZSolution R (Fin (n + 1)) (raA n) (raB n),
      (6 : ℕ) • nzClass s = (12 : ℕ) • (cls ((z ^ 2 : Rˣ) : R) - cls ((z ^ 2 / x ^ 2 : Rˣ) : R) -
        cls ((z ^ 2 / y ^ 2 : Rˣ) : R) + cls ((z ^ 2 / (x ^ 2 * y ^ 2) : Rˣ) : R)) := by
  obtain ⟨ez, ee, ea⟩ := saddle_of_steps h0 h1 h2 h3 hx hx' hy hy' e1 e2 e3
  rw [pow_one] at ea
  exact ⟨_, open_trace_class hn
    { E := x ^ 2, A := y ^ 2, Z := z ^ 2, z0 := z0, z1 := z1, z2 := z2, z3 := z3, g := g, h0 := h0, h1 := h1, h2 := h2,
      h3 := h3, ez := ez, ee := ee, ea := ea, hg := hg, hE := by push_cast; exact hx, hS := by push_cast; exact hS,
      hg1 := hg1, hfan := by push_cast; exact hfan }⟩

end BraidKnotOctonion.OpenBraidTrace
