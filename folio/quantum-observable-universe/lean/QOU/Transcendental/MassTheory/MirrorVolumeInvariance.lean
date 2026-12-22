import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDInv
import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDConj

/-!
# The mirror has the same hyperbolic volume

Bean qou-b2bb, follow-up "Vol(mirror) lemma for `crossing_count_mirror`". The narrative of
`thm:antiparticle-crossing-reversal` says the mirror preserves the knot type's hyperbolic
volume; `crossing_count_mirror` proves only that it preserves the crossing count. This file
supplies the volume statement at the level of an ideal triangulation.

For an ideal triangulation with shapes `z_k` (upper half plane), the volume is `Σ D(z_k)`, with
`D` the Bloch–Wigner function. Reflecting every tetrahedron replaces each shape by its complex
conjugate and reverses the orientation. Written with positively oriented shapes, the mirror's
shapes are `(z̄_k)⁻¹`; written with an orientation sign, its volume is `−Σ D(z̄_k)`. Both equal
`Σ D(z_k)`, because `D(z̄) = −D(z)` and `D(1/z) = −D(z)`
(Zagier, *The dilogarithm function*, 2007, §I.3; Neumann–Zagier, Topology 24 (1985)).

The orientation-signed form `−Σ D(z̄_k) = Σ D(z_k)` is `blochD_conj` summed, and is not
restated here (one archimedean statement per module).

Archimedean step: T3 `mirror_volume_eq` (the volume of an ideal triangulation as `Σ D(z_k)`,
cited from Neumann–Zagier; the proof itself is two rewrites by `blochD_inv`, `blochD_conj`).
-/

open Complex
namespace QOU.Archimedean.FiveTermProof

/-- **Mirror volume, positively oriented shapes.** `Σ D((z̄_k)⁻¹) = Σ D(z_k)`. -/
theorem mirror_volume_eq {ι : Type*} (s : Finset ι) (z : ι → ℂ) :
    ∑ k ∈ s, blochD ((starRingEnd ℂ) (z k))⁻¹ = ∑ k ∈ s, blochD (z k) := by
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [blochD_inv, blochD_conj, neg_neg]

end QOU.Archimedean.FiveTermProof
