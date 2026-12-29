/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Cutting.ArcsUnionCons

/-!
# Cutting a Jordan domain along finitely many arcs

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S2c.

Start from the inside of a Jordan curve `J` and cut it along arcs one at a time. Each new arc
runs, apart from its two ends, through the part not yet cut away, and its ends lie on `J` or on
earlier arcs. Then at every stage the uncut part is the disjoint union of the insides of finitely
many Jordan curves, each made of pieces of `J` and of the arcs.

`cut_step` is one cut: the open part of the new arc is connected, so it lies in the inside of
one curve `C₀` of the family; its ends lie on `C₀`; and `crosscut_theorem_general` splits that
inside in two.

No axiom, no `sorry`.

The earlier results, one per module, are in `Cutting/`.

Archimedean step: T3 `cut_arcs`
-/

namespace MathlibExt.Rado

open Set Schoenflies

/-- A list of cuts of the inside of `J`, the head being the last cut: each arc runs, apart from its
ends, through the part not cut by the arcs after it in the list, and its ends lie on `J` or on
those arcs. -/
def ValidCuts (J : Set Plane) : List (Set Plane × Plane × Plane) → Prop
  | [] => True
  | a :: L => ValidCuts J L ∧ IsArcBetween a.1 a.2.1 a.2.2 ∧
      a.1 \ {a.2.1, a.2.2} ⊆ inside J \ arcsUnion L ∧
      a.2.1 ∈ J ∪ arcsUnion L ∧ a.2.2 ∈ J ∪ arcsUnion L

/-- **Cutting along finitely many arcs.** After valid cuts, the uncut part of the inside of a
Jordan curve `J` is the disjoint union of the insides of finitely many Jordan curves, each made of
pieces of `J` and of the arcs. -/
theorem cut_arcs {J : Set Plane} (hJ : IsJordanCurve J) :
    ∀ L : List (Set Plane × Plane × Plane), ValidCuts J L →
      ∃ 𝒞 : Set (Set Plane), 𝒞.Finite ∧ (∀ C ∈ 𝒞, IsJordanCurve C ∧ C ⊆ J ∪ arcsUnion L) ∧
        𝒞.PairwiseDisjoint inside ∧ ⋃ C ∈ 𝒞, inside C = inside J \ arcsUnion L
  | [], _ => ⟨{J}, finite_singleton J, by simp [hJ], pairwiseDisjoint_singleton _ _, by simp⟩
  | a :: L, ⟨hL, hP, hPin, hp, hq⟩ => by
    obtain ⟨𝒞, h𝒞, hjc, hdisj, hcov⟩ := cut_arcs hJ L hL
    rw [arcsUnion_cons]
    exact cut_step h𝒞 hjc hdisj hcov hP hPin hp hq

end MathlibExt.Rado
