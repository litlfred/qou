# N42 (a neutral line of V): second search, scope-(a) negative (2026-12-05)

Owner, 14:23Z: *"Can you work to try to resolve the y question"*, read as: derive N42, the last open input of Y = 1/3 (see [hypercharge inputs](2026-12-05-hypercharge-inputs.md)). No Lean was run: this container has no Lean toolchain, so nothing here adds a Lean statement; every Lean pointer below is an existing declaration.

## Literature first

In the Standard Model the electromagnetic U(1) is *defined* as the subgroup that leaves the Higgs vacuum vector fixed. The vacuum lies in the Higgs doublet, so a neutral component of a doublet exists by construction, and Y_H = 1 follows (Glashow–Weinberg–Salam; any textbook). Charge quantisation with one neutral lepton: Geng–Marshak 1989, Babu–Mohapatra 1989, Foot–Joshi–Lew–Volkas 1990, as already cited in the Lean files. Not re-read.

## Reduction (Reading, no new claim)

The charge is diagonal on the two lines of V with values ±h + yV. So a nonzero vector of V fixed by the charge exists iff some line is neutral, i.e. iff N42. Hence N42 is the statement "the electroweak vacuum direction is a vector of V, and electric charge is the generator that fixes it". This is the standard definition of U(1)_em, and it is the same input as the Dirac-partner form (`dirac_nu_iff_neutral_vLine`).

## What the corpus supplies

| Candidate | Finding | Label |
|---|---|---|
| Higgs neutral by sector | In [the electroweak chain](../../folio/quantum-observable-universe/knots-particles-confinement/electroweak-higgs-torus-link-triplet.md) H is the bar-even, self-dual carrier T(2,8), a **singlet link**, neutral by C_sector. It is not a vector of V, so its neutrality says nothing about a line of V | Negative (scope-a) |
| Vacuum state Λ⁰ | Always neutral for every yV (`vacuum_neutral`); a weak singlet, not in V | Negative (scope-a) |
| Integrality of colour singlets | Does not force it (`integral_singlets_without_neutral_line`) | Negative |
| Anomaly freedom | Gives yL = −3·yQ from the determinant; leaves 6·yQ = ±1 free until N42 | Derived, does not reach N42 |

## Verdict

N42 is the corpus-level form of "an unbroken U(1)_em exists with a V-valued vacuum". Nothing in the corpus supplies a V-valued vacuum; the electroweak chain has the Higgs as a singlet link. A derivation would need either a doublet Higgs object in V (new content, an owner decision) or a lepton mass-term postulate. Both are the same strength as N42. So Y = 1/3 stays Conditional on N37 and N42; nothing moves.

**Scope.** This excludes the candidates in the table, not every route. Open question for the owner only if wanted: whether the electroweak chain should gain a V-valued Higgs doublet statement (Open, would also bear on v_weak).
