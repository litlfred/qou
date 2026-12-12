# What the measured asymmetry curvature demands of the two-coupling scale g (2026-12-12)

Scope (a), comparison only; nothing wired, no Conditional row, no Lean class (nothing new to axiomatise: the compiled class `SU4PlusSpinIsospinSplit` of PR 12085 already holds the scale-free content).
Preregistration (committed first, outcome appended): `computations/probes/two_coupling_scale_g/PREREGISTRATION.md`. Probe, `out.txt`, `result.json` beside it; Decimal 40 digits, no float64.
Context: PR 13722 (the SU(4)/isospin Casimir replacing the cusp lowers the median binding error 4.33 % to 3.00 % but k is the model's own chain projection, not derived); PRs 12085/12087 (g open, the U-1 premise).

## Literature first
Wigner 1937 and Franzini-Radicati 1963 leave the SU(4) coupling as a data-fixed parameter; mean-field saturation (Bohr-Mottelson vol. 1) gives an all-pairs scale g = G/A. No literature value of g exists to import. Corpus: the four audits named in the preregistration; `2026-12-06-mixed-cell-counting-heavy-asymmetry` shows a contact-lattice count gives no volume asymmetry, so any Casimir with this size must be an all-pairs (non-contact) coupling.

## What was computed
With the proved pair-sum identity, the S=0 quadratic coefficient is c2 = 4 kappa (1 + rho), rho = 0.78608 (scale free), and kappa(g = E0) = 0.00150948 MeV (W = w0 + w1 = 0.0114260). Inverting for the g that reproduces a target curvature (the target is measurement-derived comparison data, never an input to a derivation):

| band (A) | T1 missing c2*A | g needed / E0 | G = g*A (MeV) | G / E0 |
|---|---|---|---|---|
| 16-40 (28) | 25.8 | 85.4 | 10114 | 2392 |
| 41-90 (65) | 56.2 | 80.2 | 22031 | 5211 |
| 91-150 (120) | 71.2 | 55.0 | 27911 | 6602 |
| 151-250 (200) | 69.6 | 32.3 | 27284 | 6454 |

T1 is the curvature AME shows beyond the model strong part (2026-12-05 audit). T2, the leftover after the production Pauli ladder (2026-12-06 audit), is +20.9, -9.54, -24.5, -22.9 MeV, so it changes sign.

## Results against the predictions
* P1 held: neither "g constant" (spread 2.65) nor "g = G/A with one G" (spread 2.76) fits T1. The all-pairs mean-field normalisation does not remove the A dependence. This is the new structural result: even granting the 1/A, the needed scale is not one number.
* P2 held: T2 is not single-signed, so no one-sign derived Casimir can close both ends of the leftover.
* P3 failed marginally: G/E0 is 6602 at A = 120 and 6454 at A = 200 (stated lower edge 6500).
* P4: zero of 40 unit-times-factor candidates within 10 % of the mean G (null 0.63, 2 sigma bound 2.2). Chance level, nothing singled out.

## Reading
1. Whatever scale replaces E0 must be 30 to 85 times E0 per pair at fixed A (about 136 to 360 MeV), the same size as the deuteron R1 value (66 E0, 2 m_pi) and the bond scale. So the two-coupling g is not a separate premise: it is the U-1 premise (e0-scale-u1) again, now with an A-law that no single corpus unit supplies.
2. The A-dependence is the new constraint on any derivation: the needed g falls with A from 85 to 32 E0 while G = gA rises 2.7x. A derivation of g has to give both an overall scale and that A law; a single bond unit times a rational factor gives neither.
3. T1 includes the part of the Pauli ladder's complement that Coulomb radius and Weyl-surface brackets could take (2026-12-06 audit, 22 to 45 %). Taking T2 instead makes the demand smaller (G about 3.7e3 to 9.6e3 MeV) and sign-changing; the conclusion is unchanged.

## Not claimed
That g is underivable. Only that no corpus object supplies it, that it is not one number under either normalisation, and that the demand is set by comparison data, not by a derivation. Option B of PR 13722 stays closed until g has a corpus object; recommendation (judgement): do not write a `k T(T+1)` Conditional row.

## Addendum: A-law shape test (preregistered, Addendum 1 of the preregistration)
Spread (max/min over the four bands) of g_needed / f(A): 1: 2.65; A^-1/3: 1.71; A^-2/3: 1.70; A^-1: 2.76; A^-1/2: 1.43; 1/Omega (HO major-shell size): 1.80. No law reaches 1.3, so no volume, surface or shell-capacity A-law makes g a single scale; the best is A^-1/2, a shape near-match with no corpus origin. The pairing route G*A = dim_q(27)*eps (qou-r6r0) is the A^-1 row here (spread 2.76), so the two scales are not the same object on this data; both still need eps (U-1). Scope (a).

Addendum 2: normalisations from 3n(n+4): spreads 1/(A+4) 2.50, 1/(A(A+4)) 17.2, 1/sqrt(A(A+4)) 2.62, 1/(A-1) 2.84. The all-pairs normalisation family cannot supply the A-law. The q-deformed Racah/Wigner route was not run: it deforms the T-dependence at fixed A, not the A-law, so it cannot move these spreads (reasoning, not measured).

Addendum 3: q-deformed Casimir [T][T+1] (q = q0, projected on T(T+1) over AME chains, median per band) multiplies the effective coupling by 1.11, 1.39, 2.30, 4.67 over the four bands; g_needed/m = 77.2, 57.6, 23.9, 6.92 (spread 11.2, from 2.65). The deformation has the right direction (it lowers g at heavy A) but overshoots; preregistered prediction (a few tens of percent) failed. So q0 alone does not fix the A-law, and a half-way deformation (a fractional power of q) would be selection. The HO shell-filling law with the production closures 2, 8, 20, 40, 70, 112, 168, 240 is the 1/Omega row above (degeneracies 20, 30, 56, 72; spread 1.80); no separate run.

## Addendum: pairing-thread shapes against the four g values (relayed, not preregistered)
Computed by the pairing thread after seeing g/E0 = 85.4, 80.2, 55.0, 32.3, so comparison only, scope (a): Omega_F/A spread 1.70; measured c(A)/A spread 1.83 (circular, uses measured data); c(A) alone 3.9; Omega_F alone 9.3; Omega_F/A^(2/3) 2.5. None reaches 1.3. The pairing and asymmetry scales share no A-shape on this data.

## Addendum: the two named candidates (preregistered, Addendum 4)
1. **Finite-range all-pairs coupling** (Yukawa range lambda_pi-bar, FCC density with d = 3/2 lambda, no free parameter). Mean pair weight f1 = 0.116, 0.0683, 0.0442, 0.0299 at A = 28, 65, 120, 200 (R/lambda = 2.5 to 4.8). g_needed / f1 = 736, 1175, 1245, 1078 times E0: spread 1.69 against 2.65 without a law. It is the best preregistered A-law so far (A^-1/2 was 1.43 but has no corpus origin; this one has a corpus origin and no parameter), and it still fails the 1.3 bar. Post-hoc and not preregistered: the three heavier bands alone have spread 1.15 (corrected from 1.06, which was bands 2 and 3 only; committed script `addenda_probe.py`); the light band is the one the 2026-12-06 audit calls over-captured. Dropping it after the fact is a selection hazard, so this is a lead for a preregistered follow-up, not a result. The implied per-pair scale is about 1100 E0, roughly 4.6 GeV before the pair-weight average: far above any corpus unit (bond scale about 93 to 280 MeV), so the scale stays open.
2. **q-dimension of the ground-state SU(4) irrep** (Dynkin (0,T,0), T the band median of mean |Tz|): dim_q = 40, 211, 3515, 2.1e5, spread of g * dim_q 1962. Overshoots by orders of magnitude, as predicted; negative.

## Addendum: heavy-band follow-up of the finite-range law, held-out check (preregistered, Addendum 5)
The flatness (spread 1.15, quoted earlier as 1.06) on target T1 (bands A >= 41) was found after the fact, so it is the discovery sample. Held-out target T2 (leftover after the Pauli ladder) on the same bands gives g_needed/f1 = 199, 428, 355 times E0, spread 2.15. The flatness does not carry over; it is a coincidence of the T1 sample. The finite-range law (spread 1.69 on four T1 bands) stays the best corpus-origin A-law without being a match, and the per-pair scale (about 1100 E0 on T1, 200 to 430 E0 on T2) is not even stable between the two targets. Scope (a); g stays the U-1 premise.

## Addendum: attack on U-1 itself (reduction, no new run)
Literature first: the 2026-12-04 E0 audit (Buckingham 1914: one dimensionful input fixes one unit; Chamseddine-Connes-Marcolli 2007 take their scale from data; Coleman-Weinberg: a renormalisation point is an input) shows a unit cannot be derived from a dimensionless algebra; CAL-1 (m_e) is that one input. E0 = m_e / (q(q-1)) is m_e times a pure number, so U-1 is not a unit question at all once everything is written in m_e: it is the pure number e_E = q(q-1).
Consequence for g: the demand above is a pure number g/m_e, about 700, 660, 450, 260 at A = 28, 65, 120, 200 (E0 taken as 8.2 m_e; about 1 percent accuracy, from the stored E0 and a rounded q). So deriving g is deriving a pure number with an A-law from the algebra, not choosing a unit. Whether g and the bond unit epsilon (pairing thread) are one unit is therefore a question about two pure numbers; the data above show g/epsilon is not constant (3.9, 3.6, 2.5, 1.5 at epsilon = hbar c/d = 22 E0), so on this data they are not the same unit. No route run beyond what the earlier addenda cover; a pure-number dictionary search would be selection against the target (40 candidates at 10 percent already gave 0 hits at chance 0.63). Scope (a).


## Reproducibility (added 2026-12-12 on review)
`computations/probes/two_coupling_scale_g/addenda_probe.py` (mpmath, 40 digits, reads `result.json`; output `addenda.result.json`, `addenda.out.txt`) reproduces Addenda 1, 2, 4(1) and 5 from the definitions: every spread above matches. One recorded number was wrong and is corrected: the heavy-band spread on T1 is 1.15, not 1.06 (1.06 is bands 2-3 only); this does not change any verdict, since both exceed the preregistered 1.0x flatness only as a post-hoc lead and the held-out T2 spread is 2.15. Addenda 3 and 4(2) are reproduced by `addenda34_probe.py` (reads AME2020 as the data boundary only): m_band 1.1063, 1.3908, 2.3041, 4.6651, spread 11.17; T_band 2.6, 4.643, 9.5, 18.5, dim_q 40.2, 211, 3515, 2.09e5, spread 1962. Definitions recovered to match the recorded outcomes (chain = fixed A with >= 4 AME entries; per-chain through-origin slope of [T][T+1] on T(T+1), median per band); the original inline code was not saved, so these definitions are inferred from the recorded numbers.
