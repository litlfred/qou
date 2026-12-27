/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.PLPolygonParam
import BraidKnotOctonion.Topology.PL.PieceInjectiveOfSimple

set_option autoImplicit false

/-!
# The sampled vertices of a simple polygon are distinct

For a simple polygon `Q` the parametrization `paramG Q` is injective on `[0, 1)`
(`paramG_injOn`), so sampling it at strictly increasing times in `[0, 1)` gives distinct vertices
(`IsSampleN.injective`). The scalars are an ordered commutative `ℚ`-algebra with a floor, and the module
has no torsion. No norm is used: a time in `[0, 1)` is `(i + u)/N` for one edge `i` and one `u ∈ [0, 1)`,
and the half-open edges of a simple polygon are jointly injective (`Polygon.pieceInjective_of_isSimple`).

`IsSampleN.mem_edge_time` restates `PLParamGeneric.mem_edge_time` for a sample.

Moved here from `QOU.Transcendental.BraidKnotOctonion.PLSampleGeom`, where the first statement was proved
from the bi-Lipschitz bound. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set QOU.Core.PLParamGeneric

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] [FloorRing 𝕜] [Algebra ℚ 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] {Q : Polygon 𝕜 E}

/-- **The parametrization of a simple polygon is injective on `[0, 1)`.** -/
theorem Polygon.IsSimple.paramG_injOn [NoZeroSMulDivisors 𝕜 E] (hQ : Q.IsSimple) : InjOn (paramG Q) (Ico (0 : 𝕜) 1) := by
  intro s hs t ht h
  obtain ⟨i, u, hu0, hu1, rfl⟩ := exists_piece Q.n hs.1 hs.2
  obtain ⟨j, w, hw0, hw1, rfl⟩ := exists_piece Q.n ht.1 ht.2
  have hseg : ∀ (i : Fin (Q.n + 1)) (u : 𝕜), Q.v i + u • (Q.v (Q.next i) - Q.v i) = Q.seg i u := fun i u => by
    rw [Polygon.seg]; module
  rw [paramG_local Q i hu0 hu1.le, paramG_local Q j hw0 hw1.le, hseg, hseg] at h
  obtain ⟨rfl, rfl⟩ := Q.pieceInjective_of_isSimple hQ i j u w ⟨hu0, hu1⟩ ⟨hw0, hw1⟩ h
  rfl

namespace IsSampleN

variable {m : ℕ} {σ : Fin (m + 1) → 𝕜} {γ Γ : 𝕜}

/-- **The sampled vertices are distinct.** -/
theorem injective [NoZeroSMulDivisors 𝕜 E] (hS : IsSampleN Q.n σ γ Γ) (hQ : Q.IsSimple) (hm : 2 ≤ m) :
    Function.Injective (sampledG Q hm σ).v :=
  fun k l h => hS.mono.injective (hQ.paramG_injOn (hS.mem k) (hS.mem l) h)

/-- **A point of a sampled edge lies on the parametrization between the two sample times.** -/
theorem mem_edge_time (hS : IsSampleN Q.n σ γ Γ) (hm : 2 ≤ m) {k : Fin (m + 1)} {a : E} (ha : a ∈ (sampledG Q hm σ).edge k) :
    ∃ x, σ k ≤ x ∧ x ≤ snext σ k ∧ a = paramG Q x :=
  QOU.Core.PLParamGeneric.mem_edge_time Q hS hm ha

end IsSampleN

end QOU.MathlibExt.PL
