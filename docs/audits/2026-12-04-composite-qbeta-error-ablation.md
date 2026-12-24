# Composite β⁻ Q-value error: exact ablation, the constant offset, and α (2026-12-04)

Diagnostic only. Nothing here is wired into production, fitted into a model, or
used in a proof. Measured values (AME2020, CODATA) appear only as the
comparison boundary. All arithmetic is mpmath, parsed from strings.

Probes (this branch):
`computations/probes/composite_qbeta_error_ablation/composite_qbeta_error_ablation_probe.py`
(witness `composite-qbeta-error-ablation.witness.json`) and
`constant_offset_reading.py` (output `constant-offset-reading.out.txt`).
Independent sibling probes reach the same split:
`computations/probes/composite_beta_error_split/` (campaign lead, branch
`claude/project-thread-0y7yza`) and
`computations/probes/error_attribution/error_attribution_probe.py`
(issue #11256, branch `claude/project-thread-2zgwe8`). Three independent runs
agree, so the split below is settled.

## Literature first

- **Weizsäcker 1935; Bethe–Bacher 1936** (`weizsacker1935`, `bethe1936`): the
  liquid-drop terms. Along an isobar, Q_β⁻ is the first difference of B in Z
  at fixed A, so the volume and surface terms cancel and only the asymmetry,
  Coulomb, pairing and shell terms survive.
- **Garvey & Kelson 1966**, Phys. Rev. Lett. 16, 197,
  doi:10.1103/PhysRevLett.16.197: parameter-free local mass relations from the
  independent-particle picture; smooth terms cancel exactly. A derived analogue
  here would be a relation among model bindings that holds by construction.
- **Nolen & Schiffer 1969**, Annu. Rev. Nucl. Sci. 19, 471,
  doi:10.1146/annurev.ns.19.120169.002351: Coulomb displacement energies, and
  the ~7 % anomaly a pure Coulomb calculation leaves.
- **Duflo & Zuker 1995**, Phys. Rev. C 52, R23, doi:10.1103/PhysRevC.52.R23:
  microscopic mass formula; the symmetry energy carries a surface term
  (A^{-1/3}-damped), which matters for the reading below.
- **Möller, Sierk, Ichikawa, Sagawa, FRDM(2012)**, At. Data Nucl. Data Tables
  109–110, 1 (2016), arXiv:1508.06294: the reference global model.

These are comparison only; no coefficient from them enters anything.

## 1. Exact split (1009 measured β⁻ transitions)

Q_pred − Q_AME = dQ_n + [dB(Z+1, N−1) − dB(Z, N)], dB = B_pred − B_AME.
Frame check: AME closes the atomic Q to 0.036 keV (electron binding).

| binding column | median rel. err. | if Q_n exact | if binding exact | Q_n share of sq. err. |
|---|---:|---:|---:|---:|
| `B_3d_beta` (old lattice Coulomb; scorecard row) | 59.9 % | 59.4 % | 10.8 % | 0.8 % |
| `B_3d_cas` | 69.5 % | 72.4 % | 10.8 % | 0.6 % |
| `B_pred` (production, corpus Coulomb, PR 11205) | **175.9 %** | 165.2 % | 10.8 % | 0.2 % |

The free-neutron term carries under 1 % of the error. The composite error is
the isobaric binding slope.

**The scorecard row and the production binding are inconsistent.** Table 3.4b
(60.5 %) is computed on `B_3d_beta`, whose Coulomb is about ten times too weak
(`2026-12-04-binding-error-anatomy.md`). On the production binding the same
median is 176 %. The 60 % is a cancellation: the weak Coulomb hides the missing
asymmetry gradient.

## 2. Attribution reading (diagnostic)

Least squares of the binding-difference error on the isobaric steps of the
textbook term shapes (shape only; no coefficient imported):

| column | asymmetry (N−Z)²/A | Coulomb Z(Z−1)/A^{1/3} | pairing δ/√A | const | R² |
|---|---:|---:|---:|---:|---:|
| `B_3d_beta` | +14.1 | +0.47 | −9.2 | +3.0 | 0.68 |
| `B_pred` | +14.0 | +0.01 | −9.2 | +2.8 | 0.52 |

Read: the production Coulomb gradient is right (coefficient 0.01 MeV); the
model lacks about 14 MeV of asymmetry coefficient (roughly 60 % of the textbook
value) and the whole pairing term (about 9 MeV/√A). Removing the asymmetry
reading alone takes the production median from 176 % to 54 %; asymmetry plus
pairing plus constant to 43 %. This is a ceiling for derived terms, not a
prediction.

## 3. The ~3 MeV constant is not a term of its own

(`constant_offset_reading.py`.) Without the constant, the residual trends with
N−Z (+1.0 MeV at N−Z < 10, −2.0 MeV at N−Z ≥ 50). Replacing the constant by a
surface-symmetry shape (N−Z)²/A^{4/3} fits better than the constant does
(rms 2.886 vs 2.929 MeV) and shrinks the constant to 1.8 MeV when both are
kept. Read: the constant is the A-dependence of the missing symmetry energy
(volume plus surface parts, as in Duflo–Zuker), not a separate isospin-blind
offset. **Verdict: scope (a), no independent derivation target; it belongs to
the asymmetry gap (`qou-o16c`).**

## 4. α systematics (1051 emitters)

Same exact split with ⁴He taken exact (its error is one shared constant).
Median rel. err.: 178 % (`B_3d_beta`), 266 % (`B_3d_cas`), 271 % (`B_pred`).
The shape reading explains almost nothing (R² 0.05–0.14). The α error is not
asymmetry, Coulomb or pairing shaped; it is the model's separation-energy slope
∂B/∂A on the scale of four nucleons, consistent with the 86.8 % ℓ1 slope share
already recorded in ACCURACY Table 3.5b and with the strong-part deficit
(`qou-h1e0`). The ²¹²Po belt-closure result is local and does not touch this.

## 5. Preregistered forward test (fixed before any derived term lands)

For any **derived** asymmetry and/or pairing term added to the production
binding (`B_pred`), run `composite_qbeta_error_ablation_probe.py` on the new
mass table. Pass criteria, all on the production column:

1. Median |ΔQ|/Q over the 1009 transitions below 59.9 % (beats the current
   cancellation honestly).
2. Asymmetry reading coefficient within ±3 MeV of 0 and pairing reading within
   ±2 MeV of 0 (the term supplies the missing gradient, not a different shape).
3. Binding median (2542 nuclides) does not get worse.

Fail any one: record as a scope-(a) negative. No coefficient may be tuned to
pass; a term whose size was chosen against these numbers is a fit.

## What is open

- Derive the missing ~60 % of the symmetry energy (`qou-o16c`) and the pairing
  term (`qou-r6r0`); these two set the composite Q_β floor near 45 %.
- The remaining ~2.9 MeV rms after the shapes is shell / local structure.
- α: the four-nucleon slope (`qou-h1e0`).
- Scorecard row 3.4b: owner decision whether to rescore on the production
  binding (176 %) or label the row with its Coulomb column.
