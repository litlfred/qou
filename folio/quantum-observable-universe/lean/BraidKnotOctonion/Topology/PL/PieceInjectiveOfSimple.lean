-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.PieceInjective

set_option autoImplicit false

/-!
# A simple polygon has injective pieces

The converse of `Polygon.isSimple_of_pieceInjective`: the half-open pieces `seg i u`, `u ∈ [0, 1)`, of a
simple polygon are jointly injective. Two points on one edge are told apart because the ends of the edge
differ; a common point of two edges is their shared vertex, which is the start of only one of the two
half-open pieces.

The scalars are any ordered commutative ring `𝕜`, and the module has no `𝕜`-torsion.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [NoZeroSMulDivisors 𝕜 E]

namespace Polygon

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- A segment with distinct ends is injectively parametrised. -/
lemma param_injective {a b : E} (hab : a ≠ b) {u u' : 𝕜}
    (h : (1 - u) • a + u • b = (1 - u') • a + u' • b) : u = u' := by
  have : (u - u') • (b - a) = 0 := by
    have h' : (1 - u) • a + u • b - ((1 - u') • a + u' • b) = 0 := sub_eq_zero.2 h
    rw [← h']
    module
  rcases eq_zero_or_eq_zero_of_smul_eq_zero this with h1 | h1
  · exact sub_eq_zero.1 h1
  · exact absurd (sub_eq_zero.1 h1).symm hab

/-- **A simple polygon has jointly injective half-open pieces.** -/
theorem pieceInjective_of_isSimple (P : Polygon 𝕜 E) (h : P.IsSimple) : P.PieceInjective := by
  have hne : ∀ i, P.v i ≠ P.v (P.next i) := fun i e => P.next_ne i (h.1 e).symm
  have hone : ∀ i {u : 𝕜}, u ∈ Ico (0 : 𝕜) 1 → P.seg i u ≠ P.v (P.next i) := by
    intro i u hu e
    have : P.seg i u = P.seg i 1 := by rw [e, seg_one]
    have := param_injective (hne i) this
    exact hu.2.ne this
  intro i j u u' hu hu' heq
  by_cases hij : i = j
  · subst hij
    exact ⟨rfl, param_injective (hne i) heq⟩
  · have hmem : P.seg i u ∈ P.edge i ∩ P.edge j :=
      ⟨(P.mem_edge_iff_seg).2 ⟨u, Ico_subset_Icc_self hu, rfl⟩,
        (P.mem_edge_iff_seg).2 ⟨u', Ico_subset_Icc_self hu', heq.symm⟩⟩
    rw [h.2 i j hij] at hmem
    split_ifs at hmem with h1 h2
    · exact absurd (h1 ▸ (mem_singleton_iff.1 hmem)) (hone i hu)
    · rw [heq] at hmem
      exact absurd (h2 ▸ (mem_singleton_iff.1 hmem)) (hone j hu')
    · exact absurd hmem (notMem_empty _)

end Polygon

end QOU.MathlibExt.PL
