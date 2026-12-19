# Preregistration: which corpus law can tell the three readings of the proton 12 apart? (2026-12-18)

Owner card tap 14:29:00Z, "Both: test first, then Lean". Bean qou-694w. Written and committed before the run.

## Readings under test (all give 12 on β_Bor = V³)

- R1, arithmetic index: c = [PSL(2, ℤ[ω]) : Γ(K)] for the knot K whose volume is the law's volume factor (12 for 4₁). Word-independent.
- R2, mapping-torus tetrahedra: c_w = Vol(M_w)/v₃ = 2·Vol(T_{φ(w)})/v₃, M_w = S³ ∖ (closure(w) ∪ axis).
- R3, classical multiplier: c_w = 2·F_w(1).

## Target set (fixed now)

Every corpus law of the shape m_X/m_e = a·Vol(K)·F_w(q)/ħ_q² − c_X with a word w and a volume factor Vol(K), found by:
(1) `grep` of `computations/*.py` for `F_Bor`/`Vol` laws with an additive m_e constant; (2) `folio/` blocks naming a mass law with
an additive integer times m_e; (3) the audit index for "own identity". Calibration pins (CAL-1/2/3, the muon relation) are excluded:
their constant is fixed by definition, so they cannot test a reading.

## Rule

A law in the target set with w ≠ V³ discriminates if the three predictions differ on it. A reading is refuted on such a law if its
prediction is not the law's constant (scoring against measured masses is not used: the constant is read from the law as written).
If the target set holds only the proton, the verdict is "no discriminating law in the corpus" and all three readings stay readings.

## Prediction

The target set holds only the proton law (the neutron is m_p + Q_β + m_e, PR 1272 commit 4a1d1da7b found no integer own-identity
for it). Expected verdict: no discriminating law; the 12 stays a fitted input.
