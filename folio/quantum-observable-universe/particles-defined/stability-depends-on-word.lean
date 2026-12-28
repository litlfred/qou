import QOU.Confinement.WordStability

/-!
# QOU.BraidKnot.stability_depends_on_word — one closed braid, two answers

The proton word and its conjugate by `σ₀³` at `q = 13/10`, `z = q³/(q² + 1) = 2197/2690`.

LaTeX label: `prop:stability-depends-on-word`
-/

namespace QOU.BraidKnot

open QOU.SchurWeyl.OcneanuTraceAnyRing

/-- The conjugating words are inverse to each other, the two traces agree, the proton word is
stable and its conjugate is not. -/
theorem stability_depends_on_word :
    (2197 / 2690 : ℚ) * ((13 / 10) ^ 2 + 1) = (13 / 10) ^ 3 ∧
    wordElt (13 / 10 : ℚ) (10 / 13) ([neg 0, neg 0, neg 0] : List (Letter ℚ 2))
      * wordElt (13 / 10 : ℚ) (10 / 13) [pos 0, pos 0, pos 0] = 1 ∧
    tr (13 / 10 : ℚ) (10 / 13) (2197 / 2690) 2
        (wordElt _ _ ([pos 0, pos 0, pos 0] ++ protonWord ++ [neg 0, neg 0, neg 0]))
      = tr (13 / 10 : ℚ) (10 / 13) (2197 / 2690) 2 (wordElt _ _ protonWord) ∧
    StableWord (13 / 10 : ℚ) (10 / 13) (2197 / 2690) protonWord ∧
    ¬ StableWord (13 / 10 : ℚ) (10 / 13) (2197 / 2690)
        ([pos 0, pos 0, pos 0] ++ protonWord ++ [neg 0, neg 0, neg 0]) :=
  ⟨by norm_num, conjugators_inverse (by norm_num), tr_protonConj (by norm_num) _,
    stableWord_proton, not_stableWord_protonConj⟩

end QOU.BraidKnot
