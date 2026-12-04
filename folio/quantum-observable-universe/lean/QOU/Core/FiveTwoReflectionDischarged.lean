/-
# The 5₂ reflection reduction with `Li := cLiTwoExt` — `hrefl` discharged

`QOU.QBeta.FiveTwo.sum_reflection_of_branch` takes the reflection identity
`Li z + Li (1 − z) = π²/6 − log z · log(1 − z)` as a hypothesis for **every**
`z : ℂ`. That global form cannot be supplied for the genuine dilogarithm: the
principal-branch identity holds only off both real cuts, i.e. on
`QOU.Archimedean.reflDomain = ℂ ∖ ((−∞,0] ∪ [1,∞))`
(`QOU.Archimedean.cLiTwoExt_reflection`). The reduction itself only ever uses
the identity **at the three roots**, so this file

1. restates the reduction with the reflection hypothesis required only at the
   `yⱼ` (`sum_reflection_of_branch_at`, proof identical in shape to the
   original);
2. instantiates it at `Li := cLiTwoExt` for any roots lying in `reflDomain`
   (`sum_reflection_cLiTwoExt`), so the hypothesis becomes a domain condition;
3. checks that domain condition for the 5₂ saddle roots `(a, ā, t)` of
   `X³ − 2X² + 3X − 1` (`SaddleRoots.mem_reflDomain_*`), and supplies the branch
   data `ε = (+1, −1, 0)` from `SaddleRoots.branch_upper/lower/real`;
4. states the resulting unconditional identity for the actual roots
   (`fiveTwo_sum_reflection`).

Nothing is assumed: no `sorry`, no axiom, no hypothesis left on `Li`.

-- Ref: [leitner2026] beans qou-ph1k, qou-gkco, qou-0yqu
-/
import QOU.Transcendental.MassTheory.ComplexDilogReflectionExt
import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon

/-!
# FiveTwoReflectionDischarged

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.FiveTwoReflectionDischarged`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
namespace QOU.QBeta.FiveTwo

open Complex QOU.MathlibExt QOU.Archimedean

end QOU.QBeta.FiveTwo

/-! ### The 5₂ saddle roots lie in `reflDomain` -/

namespace QOU.QBeta.FiveTwoComplexPentagon

open Complex QOU.MathlibExt QOU.Archimedean QOU.QBeta.FiveTwo

namespace SaddleRoots

variable (S : SaddleRoots)

/-- The upper root `a` (`Im a > 0`) is off both real cuts. -/
theorem mem_reflDomain_a : S.a ∈ reflDomain := Or.inl (ne_of_gt S.him)

/-- The lower root `ā` (`Im ā < 0`) is off both real cuts. -/
theorem mem_reflDomain_conj_a : (starRingEnd ℂ) S.a ∈ reflDomain :=
  Or.inl (by simpa using ne_of_gt S.him)

/-- The real root `t ∈ (0,1)` is off both real cuts. -/
theorem mem_reflDomain_t : ((S.t : ℝ) : ℂ) ∈ reflDomain :=
  Or.inr ⟨by simpa using S.ht0, by simpa using S.ht1⟩

/-- The three roots as a vector `(y₁, y₂, y₃) = (a, ā, t)`. -/
noncomputable def roots : Fin 3 → ℂ := ![S.a, (starRingEnd ℂ) S.a, (S.t : ℂ)]

/-- The branch integers `ε = (+1, −1, 0)`, proved in `FiveTwoComplexPentagon`. -/
def eps : Fin 3 → ℂ := ![1, -1, 0]

theorem roots_mem_reflDomain : ∀ j, S.roots j ∈ reflDomain := by
  intro j
  fin_cases j
  · exact S.mem_reflDomain_a
  · exact S.mem_reflDomain_conj_a
  · exact S.mem_reflDomain_t

end SaddleRoots

end QOU.QBeta.FiveTwoComplexPentagon
