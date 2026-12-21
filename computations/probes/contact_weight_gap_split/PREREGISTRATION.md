# Preregistration: where do the contact-weight arm's two gaps sit? (bean qou-h1e0)

Written 2026-12-19 before any code in this directory ran. Owner 15:20Z: "Do all followup". Follows
`computations/probes/unbonded_contact_jones/` (arm J: production bonded cap + unbonded contacts at 1/[2]²),
which left a_v 3.3 % short and the light band (A 2–16) at +28.8 %.

## Literature (first)
Corpus only: `docs/audits/2026-12-19-unbonded-contact-jones-weight.md`, `…-contact-weight-as-trace-weight.md`
(j = 0 forced; N44 split not fixed by trace weights), the Mayer-wall negatives on qou-h1e0 (b₃ ≤ 0), the
port-rule bond bound (bonds ≤ 4.43 MeV/A). Temperley–Lieb: for a contact next to one bonded side,
E₁E₂E₁ = E₁ against E₁³ = [2]²E₁, so the 1/[2]² ratio also holds with only ONE adjacent bond; the weight
has no saturation dependence that could act on light nuclei. No literature term is imported.

## What is computed (same rows, pipeline and arms as the J probe; AME is the comparison boundary only)
Per nuclide the J-arm strong energy splits into bonded edges `ep`, unbonded edges `J·(e1 − ep)` and
cells. Per band and for the T1 volume fit:
* S1 light band: signed error of production P and of J, and the share of J's light overbinding already
  present in P (P_err / J_err).
* S2 per term: the band-mean per-nucleon size of each of the three terms.
* S3 level: T1 a_v of each term separately (the three add to the arm's a_v), and the deficit
  a_v(AME+C) − a_v(J) expressed in MeV.

## Predictions fixed now
* P1: at least two thirds of J's light-band overbinding is already in production (P_err/J_err ≥ 2/3), i.e.
  the light problem is inherited from the cells and cap, not made by the contact weight.
* P2: the unbonded term is the smallest of the three in the light band.
* P3: no term is identified as "the" missing level term. The deficit is reported in MeV; it is NOT matched
  against any closed form or trace ratio (that would be selection against the target).

## Verdict
Diagnostic, scope (a). Nothing wired. If P1 holds, the light-band follow-up moves to the cell/cap beans
(qou-h1e0 cell route), not the contact weight.
