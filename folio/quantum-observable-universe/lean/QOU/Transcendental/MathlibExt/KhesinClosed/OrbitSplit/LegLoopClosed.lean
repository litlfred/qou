import QOU.Transcendental.MathlibExt.KhesinClosed.Wind
import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldFlow

/-!
# A closed orbit as a sum of loops: `legLoop_closed`

One step towards `split_link`; see `OrbitSplit.lean`.

Archimedean step: T1 legLoop_closed
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section defs

variable {M : Type*}

/-- The orbit of `x` for the time `p`, in unit time. -/
def orb (g : ℝ → M → M) (p : ℝ) (x : M) (t : ℝ) : M := g (p * t) x

/-- The orbit of `x` for the time `p`, closed through the point `m`. -/
def legLoop (g : ℝ → M → M) (C : M → ℝ → M) (p : ℝ) (x : M) : ℝ → M :=
  jn (orb g p x) (jn (C (g p x)) (rev 1 (C x)))

/-- The path `c` from `x'` to `x`, closed through the point `m`. -/
def errLoop (c : M → M → ℝ → M) (C : M → ℝ → M) (x' x : M) : ℝ → M :=
  jn (c x' x) (jn (C x) (rev 1 (C x')))

/-- The closed orbit in unit time. -/
def unitOrbit (g : ℝ → M → M) (c : M → M → ℝ → M) (T : ℝ) (x : M) (s : ℝ) : M :=
  closedOrbit g c T x ((T + 1) * s)

end defs

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

omit [MetricSpace M] [ChartedSpace H M] in
lemma legLoop_closed {g : ℝ → M → M} (h0 : ∀ x, g 0 x = x) {C : M → ℝ → M} (hC0 : ∀ x, C x 0 = x)
    (p : ℝ) (x : M) : legLoop g C p x 1 = legLoop g C p x 0 := by
  simp only [legLoop, jn, rev, orb]
  norm_num [hC0, h0]

end

end MathlibExt.KhesinClosed
