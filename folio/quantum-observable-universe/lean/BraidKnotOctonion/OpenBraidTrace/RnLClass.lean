import BraidKnotOctonion.OpenBraidTrace.TraceClass
import BraidKnotOctonion.OpenBraidTrace.Gluing
import BraidKnotOctonion.OpenBraidTrace.BlochInstance
import BraidKnotOctonion.OpenBraidTrace.SaddleFromSum

/-!
# The open trace of `σ₀ⁿ σ₁⁻¹` has the class of `RⁿL`

`open_trace_class`: in the pre-Bloch group of an infinite field, six times the class of the solution `bundleSolution` of
the gluing and cusp equations of `RⁿL` is six times twice the four-term class at the saddle of the open trace of
`σ₀ⁿ σ₁⁻¹`. The factor six removes the torsion of the inversion and reflection relations.

`open_trace_class_of_steps` starts from the sum itself: the three step ratios of `SaddleFromSum` are `1`. That the trace is
that sum of `q`-factorials is cited there.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

open QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.PreArchimedeanBloch
  QOU.Archimedean.SubstantiveFillers QOU.Archimedean.TriangulationBlochClass

section Sum

variable {F G : Type*} [Field F] [AddCommGroup G]

/-- The last position and the one before it carry the same shape, `(g² - 1)/(g² + g - 1)`. -/
theorem fanShape_end {T g : F} (hT : T ≠ 0) (hg : g ≠ 0) (hq : g ^ 2 + g - 1 ≠ 0) (h1 : g ^ 2 + 1 ≠ 0)
    (eT : T * (g * (g + 1)) = g - 1) :
    fanShape T (-g ^ 2) = (g ^ 2 - 1) / (g ^ 2 + g - 1) ∧ fanShape T (-(1 / g ^ 2)) = (g ^ 2 - 1) / (g ^ 2 + g - 1) := by
  have h2 : fanShape T (-g ^ 2) = (g ^ 2 - 1) / (g ^ 2 + g - 1) := by
    have hp : g + 1 ≠ 0 := by
      intro h
      have h3 : g - 1 = 0 := by rw [← eT, h, mul_zero, mul_zero]
      have h4 : (2 : F) = 0 := by linear_combination h - h3
      exact h1 (by linear_combination (g - 1) * h + h4)
    have e1 : T + g ^ 2 = (g ^ 2 + 1) * (g ^ 2 + g - 1) / (g * (g + 1)) := by
      rw [eq_div_iff (mul_ne_zero hg hp)]; linear_combination eT
    have e2 : 1 + T * g ^ 2 = (g ^ 2 + 1) / (g + 1) := by
      rw [eq_div_iff hp]; linear_combination g * eT
    have e3 : (1 - -g ^ 2 / T) * (1 - T * -g ^ 2) = (T + g ^ 2) * (1 + T * g ^ 2) / T := by field_simp; ring
    have e4 : T = (g - 1) / (g * (g + 1)) := by rw [← eT]; field_simp
    rw [fanShape, e3, e1, e2, show (1 : F) - -g ^ 2 = g ^ 2 + 1 by ring]
    rw [div_div_eq_mul_div, div_eq_div_iff (by simp [*]) hq]
    rw [e4]; field_simp; ring
  exact ⟨h2, by rw [← h2]; exact fanShape_inv hT (by field_simp)⟩

end Sum

section Main

variable {F : Type*} [Field F] [DecidableEq F] [Infinite F]

/-- **The open trace of `σ₀ⁿ σ₁⁻¹` has the class of `RⁿL`**, for every `n ≥ 3`. The hypotheses `ez`, `ee`, `ea` are the
saddle equations of the summation colour `z` and of the colours `e`, `f`, in `Z = v^(2z)`, `E = v^(2e)`, `A = v^(2f)`. -/
theorem open_trace_class {n : ℕ} (hn : 3 ≤ n) {E A Z : F} (hE : E ≠ 0) (hA : A ≠ 0) (hZ : Z ≠ 0)
    (hz0 : 1 - Z ≠ 0) (hz1 : 1 - Z / E ≠ 0) (hz2 : 1 - Z / A ≠ 0) (hz3 : 1 - Z / (E * A) ≠ 0)
    (hE1 : E ≠ 1)
    (ez : (1 - Z) * (1 - Z / (E * A)) = -((1 - Z / E) * (1 - Z / A)))
    (ee : (-E) ^ n * (1 - Z / E) ^ 4 = A ^ 2 * (1 - Z / (E * A)) ^ 4)
    (ea : (1 - Z / A) ^ 4 = -A * E ^ 2 * (1 - Z / (E * A)) ^ 4)
    (hS : (1 - Z / A) ^ 2 ≠ E * (1 - Z / (E * A)) ^ 2) {g : F}
    (hg : g * (E * (1 - Z / E) * (1 - Z / (E * A))) = (1 - Z / A) ^ 2)
    (hT1 : -E ≠ 1) (hg1 : g ^ 2 ≠ 1) (hfan : ∀ i ≤ n, (-E) ^ i ≠ -g ^ 2) :
    ∃ s : NZSolution F (Fin (n + 1)) (raA n) (raB n),
      (6 : ℕ) • nzClass s = (12 : ℕ) • (cls Z - cls (Z / E) - cls (Z / A) + cls (Z / (E * A))) := by
  obtain ⟨c, t, u, S, hc, huc, htc, ht, hu, hS0, hS1, h3, hP, hSd, hAS, hgS, h2, hgS', hK, hEg, hkZ⟩ :=
    saddle_coords hE hA hZ hz1 hz2 hz3 ez ea hS hg
  have hg0 : g ≠ 0 := by rintro rfl; rw [zero_mul] at hgS; exact hS0 hgS.symm
  have hT : -E ≠ 0 := neg_ne_zero.2 hE
  have eT : -E * (g * (g + 1)) = g - 1 := by linear_combination -hEg
  have en := saddle_pow (hc ▸ hz3) hu hc huc hAS hgS ee
  have hG : g ^ 2 + 1 ≠ 0 := fun h => hfan 0 (by omega) (by rw [pow_zero]; linear_combination h)
  have hq : g ^ 2 + g - 1 ≠ 0 := by
    intro h
    have h1 : (-E - -g ^ 2) * (g * (g + 1)) = 0 := by linear_combination (g ^ 2 + 1) * h - hEg
    rcases mul_eq_zero.1 h1 with h1 | h1
    · exact hfan 1 (by omega) (by rw [pow_one]; exact sub_eq_zero.1 h1)
    · rcases mul_eq_zero.1 h1 with h1 | h1
      · exact hg0 h1
      · exact hg1 (by linear_combination (g - 1) * h1)
  refine ⟨bundleSolution hn hT hT1 hg0 eT en hfan, ?_⟩
  have key := trace_eq_bundle isDilog_six_cls (by omega : 1 ≤ n) hE hA hZ hz0 hz1 hz2 hz3 hE1 ez ee ea hS hg hT1 hg1 hfan
  obtain ⟨q1, q2⟩ := fanShape_end hT hg0 hq hG eT
  rw [nzClass_bundleSolution]
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [Finset.sum_range_succ]
  have q3 : -((-E) ^ (m + 1) / g ^ 2) = -g ^ 2 := by rw [en]; field_simp
  have q4 : ∀ i, -((-E) ^ (i + 1) / g ^ 2) = (-E) ^ i * (E / g ^ 2) := fun i => by rw [pow_succ]; ring
  rw [q3, q1, q2]
  simp only [q4]
  rw [Nat.add_sub_cancel, ← Finset.smul_sum] at key
  linear_combination (norm := module) key

/-- **The same, from the steps of the sum.** At a point where raising `z`, `e` or `f` multiplies the summand of the open
trace of `σ₀ⁿ σ₁⁻¹` by `1` (at `v = 1`, `v^k = -1`), the trace has the class of `RⁿL`. The other hypotheses exclude
degenerate shapes and the second branch of the curve. -/
theorem open_trace_class_of_steps {n : ℕ} (hn : 3 ≤ n) {x y z : Fˣ} (hx : (x : F) ^ 2 ≠ 1) (hx' : (x : F) ^ 2 ≠ -1)
    (hy : (y : F) ^ 2 ≠ 1) (hy' : (y : F) ^ 2 ≠ -1)
    (e1 : upZ 1 (-1) x y z = downZ 1 x y z) (e2 : upE n 1 x z z = downE 1 (-1) x y z z)
    (e3 : upE 0 1 y z z = (-((1 * y) ^ 2 : Fˣ) : F) ^ 1 * downE 1 (-1) y x z z)
    (hz0 : 1 - (z : F) ^ 2 ≠ 0) (hz1 : 1 - (z : F) ^ 2 / (x : F) ^ 2 ≠ 0) (hz2 : 1 - (z : F) ^ 2 / (y : F) ^ 2 ≠ 0)
    (hz3 : 1 - (z : F) ^ 2 / ((x : F) ^ 2 * (y : F) ^ 2) ≠ 0)
    (hS : (1 - (z : F) ^ 2 / (y : F) ^ 2) ^ 2 ≠ (x : F) ^ 2 * (1 - (z : F) ^ 2 / ((x : F) ^ 2 * (y : F) ^ 2)) ^ 2) {g : F}
    (hg : g * ((x : F) ^ 2 * (1 - (z : F) ^ 2 / (x : F) ^ 2) * (1 - (z : F) ^ 2 / ((x : F) ^ 2 * (y : F) ^ 2))) =
      (1 - (z : F) ^ 2 / (y : F) ^ 2) ^ 2)
    (hg1 : g ^ 2 ≠ 1) (hfan : ∀ i ≤ n, (-(x : F) ^ 2) ^ i ≠ -g ^ 2) :
    ∃ s : NZSolution F (Fin (n + 1)) (raA n) (raB n),
      (6 : ℕ) • nzClass s = (12 : ℕ) • (cls ((z : F) ^ 2) - cls ((z : F) ^ 2 / (x : F) ^ 2) -
        cls ((z : F) ^ 2 / (y : F) ^ 2) + cls ((z : F) ^ 2 / ((x : F) ^ 2 * (y : F) ^ 2))) := by
  obtain ⟨ez, ee, ea⟩ := saddle_of_steps hx hx' hy hy' e1 e2 e3
  rw [pow_one] at ea
  exact open_trace_class hn (pow_ne_zero 2 x.ne_zero) (pow_ne_zero 2 y.ne_zero) (pow_ne_zero 2 z.ne_zero) hz0 hz1 hz2 hz3
    hx ez ee ea hS hg (fun h => hx' (by linear_combination -h)) hg1 hfan

end Main

end BraidKnotOctonion.OpenBraidTrace
