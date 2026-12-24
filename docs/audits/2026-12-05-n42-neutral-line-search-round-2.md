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

## Central character form adopted (owner card, 14:37Z)

Verbatim option: *"Central character form"* (question "How should N42 be sourced?"). N42 is read as the level-one character of the central ℤ/2 × ℤ/3 = ℤ/6 of SU(2) × SU(3); equivalent to the neutral line by `HyperchargeWittClass.glue_iff` and `neutral_lepton_iff_six_yQ`.

**Why not a grading (Reading, elementary algebra on the line charges).** If the charge is a grading functor, Λ²V ≅ 𝟙 forces 2yV = 0 and Λ³W ≅ 𝟙 forces 3yW = 0, so yV = yW = 0 and Y = 0. Y = 1/3 needs a charge that preserves only Λ⁵, i.e. a character of the centre, which is a quasi-Hopf-algebra morphism rather than a grading. The coevaluation 𝟙 → V ⊗ V* is neutral but lies in V ⊗ V*, not V, so it does not give a neutral line.

**Not done.** No Lean class: this container has no Lean toolchain, and the central-character statement is a Reading over existing proved equivalences, so nothing new is claimed as proved. The quasi-Hopf morphism itself is not yet in the corpus.

## Podleś vacuum test (2026-12-05, coordinator request)

**Result: negative (scope a). The vector v = (α, γ)ᵀ of O_q(SU(2)) does not supply N42; it restates it.** The vacuum is real (Lean `hopfRow_dot_hopfCol_eq_one`, `podlesProj_*`; Higgs audit 2026-11-28). Its U(1) is the Hopf-fibre coaction, which gives α and γ the same charge, so on V it acts as a scalar and cannot be a charge with opposite signs on the two lines. Electric charge on V is T₃ + yV, with T₃ = ±½. A line is neutral exactly when yV = ±½, which is N42. Making the vacuum the fixed vector of U(1)_em needs yV as an input. N42 stays Conditional. No Lean added (no toolchain in this container).
