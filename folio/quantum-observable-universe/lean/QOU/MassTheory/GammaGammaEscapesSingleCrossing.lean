import QOU.MassTheory.GammaGammaSelectionTen

/-!
# The γγ-selected bond escapes the single-crossing obstruction: the combinatorial half

Bean `qou-ales`, step 8. The single-crossing obstruction
(`QOU.Transcendental.Nuclear.SingleCrossingAlwaysBinds`) is a statement about words of length
one, graded by the writhe. Two structural facts put the γγ-selected bond outside it, and both
are combinatorics on words (§7c: `ℤ`/`ℕ`, and any group for the grading):

1. No non-empty γγ word is a single crossing: γγ words have even length (`length_even`).
2. The writhe grading is trivial on a γγ word: `writhe_eq_zero` gives grading exponent `0`,
   so every integer power `c ^ writhe w` of a grading base is `1` (`zpow_writhe_eq_one`).

The real-exponent form `c ^ (writhe w / 2)` and the sign law `B = −α·log μ` are in
`QOU.Transcendental.MassTheory.GammaGammaEscapesSingleCrossing`.
-/

namespace QOU.Mass.GammaGammaEscapesSingleCrossing

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaH6Interface

/-! ## 1. A γγ word is never a single crossing -/

/-- **No non-empty γγ word is a single crossing**: γγ words have even length
(`length_even`), and a single crossing has length one. -/
theorem gammaGamma_ne_singleCrossing {w : Word} (h : GammaGammaWord w) (c : Crossing) :
    w ≠ [c] := by
  intro hw
  have := length_even h
  rw [hw] at this
  simp only [List.length_cons, List.length_nil, Nat.zero_add] at this
  exact (Nat.not_even_iff_odd.mpr ⟨0, rfl⟩) this

/-- In particular no interface bond `G^m` is a single crossing: it has `2m` crossings
(`interfaceBond_length`), which is never one. -/
theorem interfaceBond_ne_singleCrossing (m : ℕ) (c : Crossing) :
    interfaceBond m ≠ [c] :=
  gammaGamma_ne_singleCrossing (interfaceBond_gammaGamma m) c

/-- The selected bond has six crossings, so a fortiori it is not one. -/
theorem interfaceBond_three_length_ne_one : (interfaceBond 3).length ≠ 1 := by
  rw [interfaceBond_length]; norm_num

/-! ## 2. The writhe grading is trivial on γγ words -/

/-- **The writhe grading is trivial on a γγ word**, in any group: `c ^ writhe w = 1`. -/
theorem zpow_writhe_eq_one {G : Type*} [DivInvMonoid G] {w : Word} (h : GammaGammaWord w)
    (c : G) : c ^ writhe w = 1 := by
  rw [writhe_eq_zero h, zpow_zero]

end QOU.Mass.GammaGammaEscapesSingleCrossing
