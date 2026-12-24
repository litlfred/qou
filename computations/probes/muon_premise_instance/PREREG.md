# PREREG: muon without the readout posit (2026-12-15, written before any run)

Owner, verbatim: "1 and 2"; "archimedian limit?   Vol(4_1) pre-archimedan"; "motivic approach?".

## Structural fact used by both directions (exact algebra, no run)
q0 is fixed by the proton assembly law r_pe = 2 X(q) F_Bor(q) − 12, where X is whatever carrier
stands for m_mu/m_e. So at that q0 the model's m_mu/m_e is (r_pe + 12)/(2 F_Bor(q0)) for every
carrier X: X only moves q0. (Already noted in conj:muon-lepton-relation.)

## Direction 1: ring-mass carrier (probe, run once)
Carrier X_n(q) = R(q)/hbar_q^(2n), R = (q^8+q^4−q^2+1)/(q^6(q^4+1)) (MuonLevelRatio.lean,
mode k = 1), for n in {0, 1, 2} — the corpus's level weights; all three are reported, none chosen.
For each n: solve r_pe = 2 X_n(q) F_Bor(q) − 12 for q > 1 (mpmath, 60 dps; report every root in
(1, 3]), predict m_mu/m_e = X_n(q0_n), and also report alpha-independent checks: q0_n and
F_Bor(q0_n). Comparison against CODATA 2022 m_mu/m_e only at the end.
Pass: |rel. error| < 1e-6 for some n with a unique root. Any pass is reported with all three n,
and is Selected unless n is fixed by an argument written before the run (none is: so a pass is
at best Selected, a fail rules the carrier out).
The 211 ppb residual is not a target.

## Direction 2: pre-archimedean (motivic) Vol(4_1) (exact, no fit)
Claim to formalise ring-first: the Bloch invariant of the 4_1 complement is beta = 2[zeta6] in the
pre-Bloch group P(Q(zeta6)); delta(beta) = 2 zeta6 ∧ (1 − zeta6) is torsion because
1 − zeta6 = zeta6^(-1), so beta lies in B(Q(zeta6)) ⊗ Q. Vol(4_1) = D(beta) (Bloch–Wigner) is
the one archimedean step (regulator), under Transcendental. The q-version Q_J(q) is a q-deformed
regulator with Q_J → Vol as q → 1 (already audited 2026-12-07: worse residual). Deliverable:
the muon relation restated as hbar_q^2 · m_mu = m_e · beta in B(F) ⊗ ring, with the regulator
applied last. This makes the premise ring-level; it does not by itself prove it.
Literature: Neumann–Zagier 1985; Neumann 2004 (Bloch invariant); Zagier, "The dilogarithm
function" (2007); Goncharov (motivic dilogarithm); Bonahon–Wong–Yang II (arXiv 2203.05730).

## Amendment after the run (method only, same numbers)
The first run used mpmath root finding at 60 dps (also reported the Vol/hbar^2 check, +2.11206e-7).
To meet the exact-compute gate the probe was rewritten exactly: each level's pin is a polynomial
in Q[q], its roots in (1, 3] are isolated exactly, and values are evaluated only at the end. The
three level results are identical to the first run to every printed digit. No candidate changed.
