# Preregistration: does the bidoublet vacuum plus Λ^even matter fix the number of Higgs objects?

Written before the probe runs (PR 14078; question from the coordinator, citing def:higgs-bidoublet-vacuum in PR 14105).

**Question.** Does `def:higgs-bidoublet-vacuum` (X_H = A ⊗ A*, vacuum = coevaluation), together with matter Λ^even(colour ⊕ weak*) and the cut D = 4, force exactly one scalar doublet?

**Tests.**
- T1 (structural, Lean). Does the bidoublet construction distinguish n = 1 from n > 1 copies of A? Prediction: no; each copy (and the direct sum) carries a nonzero coevaluation, so the definition is per object and gives no bound on n.
- T2 (Lean/structure). Does it distinguish the weak strand from the colour strand as A? Prediction: no; any simple non-unit object with a dual satisfies both Schur facts.
- T3 (probe). Which one-strand scalars on Λ¹(colour ⊕ weak*) and which odd-degree scalars have a gauge-invariant Yukawa ψψS with one generation at D = 4? Prediction: the weak strand (1,2,1/2) couples to Q u^c (and, as its conjugate, to Q d^c, L e^c, and ν^c); the colour strand (3,1,−1/3) also has Yukawa couplings (Q Q, Q L, u^c d^c, u^c e^c), so Yukawa existence alone does not single out the doublet.

**Pass / fail.** "Forced" needs T1 to bound n by 1 and T2 or T3 to select the weak strand. Otherwise the Higgs count stays a premise, and we report which minimal extra condition (for example, one scalar giving all charged-fermion Yukawas, with no baryon-number-violating Yukawa) would fix it.
