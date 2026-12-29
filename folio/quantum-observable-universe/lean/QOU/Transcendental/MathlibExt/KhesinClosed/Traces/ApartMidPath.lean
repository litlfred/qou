import QOU.Transcendental.MathlibExt.KhesinClosed.Traces.MissesAvoid

/-!
# Almost all pairs of closed orbits do not meet: `apart_midPath`

One step towards `ae_apart_crv`; see `Traces.lean`.

Archimedean step: T2 apart_midPath
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {μ : ThreeForm I M}

/-- The curves of the closed orbit of `x`. -/
def crv (g : ℝ → M → M) (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M) (A B z : R3) (T : ℝ)
    (N : ℕ) : Fin (N + 1) ⊕ Fin 3 → M → ℝ → M :=
  Sum.elim (fun j x => cone k ρ z (g (j : ℕ) x))
    ![fun x => orb g T x, fun x => cone k ρ z (g T x), fun x => midPath k ρ A B (g T x) x]

omit [ChartedSpace H M] [MeasurableSpace M] [TopologicalSpace H] in
lemma apart_midPath {A B : R3} {x' x : M} {e : ℝ → M} (h1 : Apart (ρ x') e)
    (h2 : Apart (brk k ρ A B x' x) e) (h3 : Apart (ρ x) e) : Apart (midPath k ρ A B x' x) e :=
  jn_apart h1 (jn_apart h2 fun s hs t ht => h3 _ ⟨by linarith [hs.2], by linarith [hs.1]⟩ t ht)

end

end MathlibExt.KhesinClosed
