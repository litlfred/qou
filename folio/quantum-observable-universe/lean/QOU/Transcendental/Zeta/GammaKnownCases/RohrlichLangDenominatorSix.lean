import QOU.Transcendental.Zeta.GammaKnownCases.RohrlichLangDenominatorOfReduction

/-!
# `GammaKnownCases`, step 8 of 14: `rohrlichLangDenominator_six`

Split from `QOU.Transcendental.Zeta.GammaKnownCases` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaKnownCases.lean`.

Archimedean step: T1 rohrlichLangDenominator_six
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-! ### Cited theorems (named, not assumed) -/

/-- **Chudnovsky** (G. V. Chudnovsky, 1976; *Contributions to the Theory of Transcendental
Numbers*, Math. Surveys Monogr. 19, AMS 1984; see Waldschmidt, *Les travaux de G. V. Čudnovskiĭ
sur les nombres transcendants*, Sém. Bourbaki exp. 488, 1975/76): `π` and `Γ(1/3)` are
algebraically independent over `ℚ`. (From the algebraic independence of `π` and a period `ω` of a
CM elliptic curve, via the Chowla–Selberg formula for `ℚ(√−3)`.) -/
class ChudnovskyOneThird : Prop where
  algebraicIndependent : AlgebraicIndependent ℚ ![(π : ℂ), Gamma ((1 / 3 : ℚ) : ℂ)]

/-- **Chudnovsky** (same sources): `π` and `Γ(1/4)` are algebraically independent over `ℚ`
(Chowla–Selberg for `ℚ(i)`). -/
class ChudnovskyOneFourth : Prop where
  algebraicIndependent : AlgebraicIndependent ℚ ![(π : ℂ), Gamma ((1 / 4 : ℚ) : ℂ)]

/-- **Nesterenko** (Yu. V. Nesterenko, *Modular functions and transcendence questions*,
Sb. Math. 187:9 (1996) 1319–1348, doi:10.1070/SM1996v187n09ABEH000158): `π`, `e^π` and `Γ(1/4)`
are algebraically independent over `ℚ`. -/
class NesterenkoQuarter : Prop where
  algebraicIndependent :
    AlgebraicIndependent ℚ ![(π : ℂ), Complex.exp (π : ℂ), Gamma ((1 / 4 : ℚ) : ℂ)]

/-- **Nesterenko** (same paper, the `ℚ(√−3)` case): `π`, `e^{π√3}` and `Γ(1/3)` are
algebraically independent over `ℚ`. -/
class NesterenkoThird : Prop where
  algebraicIndependent : AlgebraicIndependent ℚ
    ![(π : ℂ), Complex.exp ((π : ℂ) * ((√3 : ℝ) : ℂ)), Gamma ((1 / 3 : ℚ) : ℂ)]

/-- Nesterenko's theorem contains Chudnovsky's for `Γ(1/4)`. -/
instance (priority := 100) [h : NesterenkoQuarter] : ChudnovskyOneFourth :=
  ⟨algebraicIndependent_pair_of_triple h.algebraicIndependent⟩

/-- Nesterenko's theorem contains Chudnovsky's for `Γ(1/3)`. -/
instance (priority := 100) [h : NesterenkoThird] : ChudnovskyOneThird :=
  ⟨algebraicIndependent_pair_of_triple h.algebraicIndependent⟩

/-- **Grinspan** (P. Grinspan, *Measures of simultaneous approximation for quasi-periods of
abelian varieties*, J. Number Theory 94 (2002)): two of `π, Γ(1/5), Γ(2/5)` are algebraically
independent over `ℚ` (which two is not determined). -/
class GrinspanFifths : Prop where
  exists_pair : ∃ i j : Fin 3, i ≠ j ∧ AlgebraicIndependent ℚ
    ![![(π : ℂ), Gamma ((1 / 5 : ℚ) : ℂ), Gamma ((2 / 5 : ℚ) : ℂ)] i,
      ![(π : ℂ), Gamma ((1 / 5 : ℚ) : ℂ), Gamma ((2 / 5 : ℚ) : ℂ)] j]

/-- **Wolfart–Wüstholz** (J. Wolfart, G. Wüstholz, *Der Überlagerungsradius gewisser algebraischer
Kurven und die Werte der Betafunktion an rationalen Stellen*, Math. Ann. 273 (1985),
doi:10.1007/BF01455911), transcendence form: for rational `a, b` with `a, b, a + b ∉ ℤ` the Beta
value `B(a, b) = Γ(a)Γ(b)/Γ(a+b)` is transcendental. (Their theorem is stronger: the
`Q̄`-linear relations among such Beta values are exactly those of Koblitz–Ogus type; only the
transcendence corollary is named here.) -/
class WolfartWustholzBeta : Prop where
  transcendental : ∀ a b : ℚ, (∀ z : ℤ, a ≠ z) → (∀ z : ℤ, b ≠ z) → (∀ z : ℤ, a + b ≠ z) →
    Transcendental ℚ (Gamma (a : ℂ) * Gamma (b : ℂ) / Gamma ((a + b : ℚ) : ℂ))

/-! Anderson–Brownawell–Papanikolas (*Determination of the algebraic relations among special
`Γ`-values in positive characteristic*, Ann. of Math. 160 (2004) 237–313): for Goss–Thakur
geometric `Γ`-values over `𝔽_q(T)`, every algebraic relation comes from the standard ones (the
function-field Rohrlich–Lang theorem). It is cited only; its objects live in characteristic `p`
and are not stated here. -/

/-! ### What the cited theorems prove -/

/-- **Rohrlich–Lang for denominators dividing 6**, from Chudnovsky's `π, Γ(1/3)`. -/
theorem rohrlichLangDenominator_six [h : ChudnovskyOneThird] : RohrlichLangDenominator 6 :=
  rohrlichLangDenominator_of_reduction (g := 1 / 3) (by norm_num) (by norm_num)
    h.algebraicIndependent (gammaBasis_sixths_mem (standardMem_goodRel gammaLike))

end
end QOU.Transcendental.Zeta.GammaStandard
