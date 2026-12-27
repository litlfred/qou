/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMaps

/-!
# The edge track of a PL map is PL (issue #8902, PL isotopy to Δ-moves, step 1)

The converse of `DeltaEquiv.plAmbientIsotopic` (PL ambient isotopy gives Δ-equivalence) is the
hypothesis `hPL` of `AmbientIsotopic.deltaEquiv_of_moiseBing`. The plan in
`docs/audits/2026-12-27-pl-isotopy-to-delta-plan.md` proves it by following each edge `[a, b]` of
the link through the isotopy. For a track `f : 𝕜 × E → E` the motion of the edge is the map of the
plane

  `(t, s) ↦ f (t, a + s • (b - a))`.

When `f` is PL this map is PL: it is affine on each of finitely many polyhedra of `𝕜 × 𝕜` that
cover the plane. The later steps of the plan use only that.

## What is a THEOREM here

* `IsPL.edgeTrack` — the edge track of a PL map is PL on `𝕜 × 𝕜`;
* `IsPL.edgeSlice` — at a fixed time, the image of the line through `a` and `b` is a PL curve.

Both hold over any ordered field; nothing archimedean is used.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

namespace IsPL

/-- **The edge track is PL.** If `f : 𝕜 × E → E` is PL, then so is the map of the plane
`(t, s) ↦ f (t, a + s • (b - a))`. -/
theorem edgeTrack {f : 𝕜 × E → E} (hf : IsPL 𝕜 f) (a b : E) :
    IsPL 𝕜 (fun p : 𝕜 × 𝕜 => f (p.1, a + p.2 • (b - a))) := by
  have hA : IsPL 𝕜 (fun p : 𝕜 × 𝕜 => (p.1, a + p.2 • (b - a))) :=
    prodMk (fst 𝕜) (add (const 𝕜 a) (smul_const (snd 𝕜) (b - a)))
  exact hf.comp hA

/-- **The time slice is PL.** At a fixed time `t`, `s ↦ f (t, a + s • (b - a))` is PL on `𝕜`. -/
theorem edgeSlice {f : 𝕜 × E → E} (hf : IsPL 𝕜 f) (t : 𝕜) (a b : E) :
    IsPL 𝕜 (fun s : 𝕜 => f (t, a + s • (b - a))) := by
  have hA : IsPL 𝕜 (fun s : 𝕜 => ((t, s) : 𝕜 × 𝕜)) := prodMk (const 𝕜 t) (id 𝕜)
  exact (edgeTrack hf a b).comp hA

end IsPL

end QOU.MathlibExt.PL
