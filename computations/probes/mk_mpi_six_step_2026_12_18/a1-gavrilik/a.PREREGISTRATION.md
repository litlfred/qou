# A1 — Gavrilik PS-octet q-GMO × [3][4]: PREREGISTRATION

Written 2026-12-18. At the time of writing, no number for m_eta has been computed from any formula below.
Disclosure: while reading the sources I estimated two diagnostics in my head: [2]_{q0} = q0 + 1/q0 ≈ 2.009, and the
f_K/f_pi implied by Gavrilik's eq. (21) at q0 (≈ 1.01). I also know from the literature that the ordinary GMO (q = 1)
overshoots the physical eta by ≈ 3–4 % in mass. I did not estimate m_eta at q0.

## Sources (formula extracted verbatim)
- hep-ph/0103325v4, §6, eq. (20) (ingested, library/arxiv-hep-ph-0103325v4). The same formula is hep-ph/0011057 eq. (25) and hep-ph/0401086 eq. (6):

      m_pi^2 + [3]/(2[2]-[3]) m_eta8^2 = 2[2]/(2[2]-[3]) m_K^2 ,     [n] = (q^n - q^-n)/(q - q^-1),  [3] = [2]^2 - 1.

  Gavrilik says it holds "for the physical eta put for eta_8 (no mixing), at properly fixed q = q_PS".
- How Gavrilik fixes q. For the PS case there is no root of unity. q_PS is tied to f_K/f_pi by eq. (21),
  f_K^2/f_pi^2 <-> (1/2)[2]/(2[2]-[3]), and from there to theta_C (Oakes). For vector mesons, q = e^{i pi/5} is a root of
  Delta(5_1) = [3]-[2] (eq. (3)). The q-Serre relations (hep-ph/9504233 eq. (3)) carry the coefficient [2]_q but hold
  identically in q, so they do not fix q by themselves. q gets fixed only through a "defining polynomial"
  ([n]-[n-1], A_q, ...) chosen to collapse the sum rule.

## Reading used here (this is NOT Gavrilik's reading)
QOU uses a REAL q0 = 1.1099785827513808076 (fixed from the proton, taken as given) and m_K^2/m_pi^2 = R := [3]_{q0}[4]_{q0}.
Plugging a real q into eq. (20) is a different reading from Gavrilik's, whose q_PS is fixed by f_K/f_pi and whose other
sectors use |q| = 1. Eq. (20) depends on q only through [2], so for real q > 0 the coefficients are real and finite
(2[2]-[3] = 0 only at [2] = 1 ± sqrt2, which never happens for real q > 0).

## Prediction (primary, decides pass/fail)
F1:  m_eta8^2 / m_pi^2 = ( 2[2] R - (2[2]-[3]) ) / [3],  with R = [3][4], all at q = q0.
eta mixing: none. eta_8 is identified with the physical eta(547), as Gavrilik does.
Absolute scale: m_pi = m_pi± = 139.57039 MeV (the QOU convention, R = m_K±^2/m_pi±^2). Comparison: PDG m_eta = 547.862(17) MeV.

## Reported alongside (NOT used to choose, NOT pass/fail)
- F1' : the same as F1 with m_pi0 = 134.9768 MeV for the absolute scale.
- F2  : the linear-mass form of Gavrilik eq. (2) (masses, not squares) with the same q0. It gives m_eta/m_pi = ( 2[2] sqrt(R) - (2[2]-[3]) )/[3].
- F3  : eq. (20) at Gavrilik's vector value q = e^{i pi/5} ([3] = [2] = golden ratio), with R = [3][4](q0). This is a mixed reading.
- F0  : the q = 1 GMO with R = [3][4](q0) (baseline), and F1 with measured R (to separate the [3][4] part from the q-GMO part).
- D1  : f_K/f_pi implied by eq. (21) at q0, against FLAG f_K±/f_pi± = 1.1932(21). Also the q_PS that measured f_K/f_pi gives through eq. (22), both branches.

## Tolerance band (fixed a priori)
The relation has no singlet (eta–eta') mixing. Unmodelled octet–singlet mixing with theta_P ≈ -10° to -20° shifts
m_eta^2 away from m_eta8^2 by sin^2(theta_P)(m_eta'^2 - m_eta8^2), which is ≈ 2–8 % of m_eta^2. The ordinary GMO shows a
deviation of this size, ≈ 3.5 % in mass. Band:
- PASS: |m_eta(F1) - m_eta(PDG)| / m_eta(PDG) <= 3.5 %, which is about 7 % in m^2.
- Inside PASS, it is only INFORMATIVE if F1 is closer than the q = 1 GMO baseline F0 (same R). If not, the q-deformation adds nothing.
- KILL (A1 fails): the deviation is > 3.5 %, OR q-GMO and [3][4] are inconsistent for every real q (checked symbolically first).
The q-Serre sub-question passes only if some q-Serre / defining-polynomial condition has a real root q > 0, q != 1.
