# A1 — Gavrilik PS q-GMO × [3][4] at real q0: RESULT

Files in this directory: `a.PREREGISTRATION.md` (written before any m_eta number), `symbolic_checks.py` → `symbolic_output.txt`,
`numeric_prediction.py` → `numeric_output.txt`. QOU repo read at main 57934ec33 (read-only).

## 1. Extracted formulas (sources)
- **PS q-GMO.** hep-ph/0103325v4 eq. (20) = hep-ph/0011057 eq. (25) = hep-ph/0401086 eq. (6):
  `m_pi^2 + [3]/(2[2]-[3]) m_eta8^2 = 2[2]/(2[2]-[3]) m_K^2`, with the physical eta put for eta_8 (no mixing) "at properly fixed q = q_PS".
  This is the squared-mass version of the vector-meson eq. (2), `[3] m_w8 + (2[2]-[3]) m_rho = 2[2] m_K*`. It comes from a U_q(u_3) ⊂ U_q(u_4) Gelfand–Tsetlin mass operator.
- **How Gavrilik fixes q.**
  - Vector mesons: q = e^{iπ/5}, a root of [3]-[2] = Δ(5_1). Higher flavours use q_n = e^{iπ/(2n-1)}, roots of Δ(T(2,2n-1)).
  - Baryons: q = e^{iπ/6} ([2]^2 = 3) or [3]^2 = 5 (hep-ph/9504233 eqs. 18', 23). The Hopf/tensor-operator baryon version was fitted: q = ±1.035 or ±0.903i (0103325 eq. 17; 9807559 "q is to be fixed by fitting").
  - PS mesons: there is no root of unity. q_PS is tied to f_K/f_pi by eq. (21), `f_K^2/f_pi^2 ↔ ½[2]/(2[2]-[3])`, and from there to θ_C via Oakes (eq. 22). None of the papers gives a number for q_PS.
- **The q-Serre relations** (hep-ph/9504233 eq. 3) are the U_q(u_n) trilinear relations with coefficient [2]_q. They hold for every q, so they do not fix q. In Gavrilik's scheme q is fixed by the choice of a "defining polynomial" whose root collapses the q-analog to a known sum rule. J. Phys. A 27 L91 itself was not opened (no arXiv copy fetched). Its content is summarised here from the reviews.

## 2. Symbolic findings (`symbolic_checks.py`)
1. **Consistency.** Eq. (20) is linear in m^2. With x = [2] = q+1/q it gives
   `m_eta8^2/m_pi^2 = (2Rx + x^2 - 2x - 1)/(x^2 - 1)`. With R = [3][4] this becomes `(2x^6 - 6x^4 + 5x^2 - 2x - 1)/(x^2 - 1)`.
   This is consistent and positive for every real q > 0, except at the pole 2[2] = [3], i.e. x = 1+√2 (q ≈ 1.88).
   **Erratum to the prereg:** the prereg says the pole "never happens for real q > 0". That is wrong: it happens at q ≈ 1.88, which is far from q0. So the q-GMO is *never inconsistent* with [3][4]. Equally, it does not *constrain* q: any real q gives some m_eta.
2. **Near q = 1** the relation expands as `47/3 + (442/9)ε + …` with ε = x - 2 = (q-1)^2/q. At q0, ε = 0.0109, so the deformation is a ~1 % correction to the ordinary GMO.
3. **No real q from any defining polynomial.** Every [n]-[n-1] for n = 2..8 (the Alexander polynomials of T(2,2n-1)), and also [2]-1, [2]^2-3, [3]^2-5 and [2], has all its roots at |x| < 2, which means |q| = 1. These polynomials are cyclotomic products. The one exception is [3]^2 = 5 with [3] = -√5, which gives imaginary x, i.e. purely imaginary q. **No q-Serre/Alexander-type condition singles out a real q, so none can select q0.**
4. **Gavrilik's own PS identification needs a real q.** By eq. (21), f_K^2/f_pi^2 = -x/(2(x^2-2x-1)), which equals 1 at x = 2 and has slope 5/2 there. So f_K > f_pi requires x > 2, i.e. a *real* q. This is a new observation: the PS sector is the one place in Gavrilik's programme where q is real. Gavrilik fixes that q by fitting f_K/f_pi, so it is a fit, not a derivation.

## 3. Prediction and comparison (preregistered F1)
q0 = 1.1099785827513808076: [2] = 2.0108968667, [3] = 3.0437062085, [4] = 4.1096824112, R = [3][4] = 12.508665870 (measured m_K±^2/m_pi±^2 = 12.511207).

| tag | reading | m_eta^2/m_pi^2 | m_eta (MeV) | dev vs PDG 547.862 |
|---|---|---|---|---|
| **F1 (decisive)** | q-GMO at q0, R=[3][4], m_pi± | 16.20694742 | **561.880** | **+2.559 %** |
| F1' | same, m_pi0 scale | 16.20694742 | 543.388 | -0.817 % |
| F2 | linear-mass eq. (2) at q0 | 18.93938690 | 607.402 | +10.87 % |
| F3 | eq. (20) at q = e^{iπ/5}, R = [3][4](q0) | 24.01733174 | 684.000 | +24.85 % |
| F0 | q = 1 GMO, R = [3][4] | 16.34488783 | 564.266 | +2.994 % |
| F1m / F0m | measured R instead of [3][4] | 16.2103 / 16.3483 | 561.939 / 564.325 | +2.569 / +3.005 % |

Diagnostics:
- Eq. (21) at q0 gives f_K/f_pi = 1.0139, against 1.1932 measured. **q0 is not Gavrilik's q_PS.**
- Not run: the preregistration's D1 also asked for the q_PS that measured f_K/f_pi gives through eq. (22), and the [2] that would hit PDG exactly. Both invert a measured value, which the non-exact compute gate does not admit, and no verdict above uses them.

**Verdict against the preregistered band (≤ 3.5 % in mass): PASS.** It is *informative* only in the weak sense defined in the prereg: F1 is closer than the q = 1 GMO baseline, but by 0.44 percentage points. The q-deformation is O((q0-1)^2), and the remaining +2.6 % is the same size as the unmodelled η–η' mixing the band was built around.

The m_pi0-scale variant F1' sits at -0.8 %. It was not used to choose: the preregistered pion is m_pi±.

## 4. What this does and does not say about [3][4]
- **It does say:** [3][4] at real q0 sits consistently inside a U_q(su_3)-octet mass structure. The q-GMO plus [3][4] yields an eta inside the SU(3)-breaking/mixing band, and it does slightly better than undeformed GMO.
- **It does not derive [3][4].** The q-GMO is linear in the masses and has a free R. It says nothing about why m_K^2/m_pi^2 = [3][4]. The F1m row shows that using the measured R changes nothing (Δ = 0.01 %). The test is therefore insensitive to [3][4] versus data at the 100-ppm level QOU cares about.
- **The q-Serre route is closed.** No q-Serre or Alexander defining-polynomial condition has a real root. Gavrilik's own real q_PS is fitted to f_K/f_pi, and eq. (21) at q0 gives f_K/f_pi = 1.0139 against 1.1932, so q0 is not q_PS. A1 cannot turn "Selected" into "Derived".
- **Prior art to cite:**
  - hep-ph/0103325 (bib `gavrilik2001`)
  - hep-ph/0011057, eq. 25
  - hep-ph/0401086, eq. 6
  - hep-ph/9504233, q-Serre eq. 3 and the knot labels
  - hep-ph/9807559, fitted q
  - J. Phys. A 27 (1994) L91 (not opened)
  - Okubo's f-weighted GMO (`oku70`) and Oakes, both cited via 0103325
  
  QOU should state its two differences from this work: q is real and fixed outside the meson sector, and the q-integers enter as a product [3][4] for R, not as ratios inside the sum rule.
