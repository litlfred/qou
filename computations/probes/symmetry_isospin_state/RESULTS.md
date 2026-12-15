# Results: the potential symmetry half from a whole-nucleus spin–isospin state (route B)

Preregistration: `PREREGISTRATION.md` (69022c73e, pushed before any number). Scripts: `structure.py` (→
`structure.json`, exact rational arithmetic) and `score_b.py ARM` (→ `score-ARM.json`; adapted from PR #14965's
`bulk_coefficients_derived/score.py` and reads that directory's `derive.json`, `wulff.json`). AME2020 appears only in
the scores. Base arm WX reproduces PR #14965 §10 (r = −0.80 / −1.22 / −2.11 MeV).

## 1. What is derived

* **The whole-nucleus state is one supermultiplet.** The Fermi-sea Slater determinant with label occupations
  n_χ = (⌈N/2⌉, ⌊N/2⌋, ⌈Z/2⌉, ⌊Z/2⌋) lies in the single spatial irrep λᵀ, λ = sort(n_χ), so Σ P^r acts by the content
  c(λᵀ). Check S1: same-orbital pairs − same-label pairs = c(λᵀ) for every filling A ≤ 300, **0 failures**.
* **Shape: the contact force on this state gives exactly D², with no term linear in D.** For plane waves every direct
  and exchange contact integral is 1/Ω, so E_pot = −g[C(A,2) − Σ_χ C(n_χ,2)] with no equal-integral assumption.
  S2: Σ_χ C(n_χ,2) = A²/8 − A/2 + D²/8 + {0, 1/4, 1/2} (parity residue only) for every (N, Z) with A ≤ 300.
* **Coefficient: c_B = V0/3, identical to arm L1.** At D = 0 the bracket is exactly 3A²/8 (S3, 0 failures), so
  g = 8V0/(3A) and the D²/A coefficient is V0/3 for every A, with V0 = a_vol + (3/5)ε_F. This is L1's formula, so
  c_B = 12.99911 MeV (13.01180 with PR #14965's a_vol∞). The exact whole-nucleus state adds **no stiffness** to the
  Hartree–Fock value: L1 was already exact for this state.
* **Wigner's T(T+4) needs the equal-integral Majorana reading.** With −g Σ(1+P^r)/2 and equal integrals the D-part is
  exactly (D² + 8D)/16 on even–even nuclei (0 residue). The contact force differs from it by the same-orbital pairs,
  whose contact integral is counted twice by the equal-integral reading. So T(T+4) is not what the model's contact force
  gives.

## 2. Scores (base WX; only the potential half changes)

| Arm | Potential half | Binding | Q_α | Q_β 1009 | median r: 57–150 / 151–208 / > 208 | symmetry step part | median ΔZ₀ |
|---|---|---|---|---|---|---|---|
| WX | a_kin·D(D+4)/A (reading) | 0.51 % | 59.0 % | 25.3 % | −0.80 / −1.22 / −2.11 | 11.50 / 13.03 / 16.77 | 0 / −1 / −2 |
| **B0** | c_B·D²/A (derived) | **0.43 %** | 62.3 % | 40.8 % | −1.52 / −1.73 / −2.56 | 10.72 / 12.52 / 16.34 | −1 / −2 / −2 |
| B2 | c_B·D(D+8)/A (Wigner reading) | 0.99 % | 56.7 % | **21.1 %** | −0.17 / −0.85 / −1.86 | 12.13 / 13.38 / 17.01 | 0 / −1 / −2 |

| Prediction | Outcome |
|---|---|
| S1, S2, S3 | **held** (exact) |
| S4: Hecke content sum at q0 not quadratic, D = 40 / D = 20 ratio more than 2× from 4 | **failed**: 4.59 (classical 3.43). The q0 sum is steeper than classical but stays near quadratic |
| P-B0: r more negative by 0.2–0.9 in every band, Q_β worse | **held**: by 0.72 / 0.51 / 0.45; Q_β 25.3 → 40.8 % |
| P-B2: r toward zero by 0.2–0.9; step part +3–8 %; > 208 r ≤ −1.5 | **split**: r moves 0.63 / 0.36 / 0.25 and > 208 stays −1.86, but the step part rises 5.5 / 2.7 / 1.4 %, below 3 % in the two heavy bands |
| Pass: \|r\| ≤ 0.5 in every band | **both fail, as predicted** |

## 3. What this says

* Route B, done exactly, **lands on L1**. Leaving cluster decomposition for the whole-nucleus Fermi-sea state fixes the
  shape of the potential half (D², derived) and leaves its size at V0/3. The +11 % on the step does not come from the
  isospin state with a spin–isospin independent force.
* Production's D(D+4) is **stiffer on the isobar step** than the derived D². Its linear 4D/A is what keeps the light
  and middle bands near zero. Replacing it by the derived shape worsens Q_β to 40.8 % (binding improves to 0.43 %).
  So the derivation makes the step gap larger, not smaller: the missing stiffness is now about +1.5 / +1.7 / +2.6 MeV
  on the step.
* A term linear in D at the size the steps ask for comes from SU(4)-breaking correlations, not from the mean-field
  state: the literature traces the Wigner term to T = 0 pairing (Satuła et al., nucl-th/9702054) and an isovector
  T(T+1) term to isovector pairing (Neergård, arXiv:0905.4095). That is candidate B3, not run. The one-pion tensor
  term (route A) is the other SU(4)-breaking source.
* The braided lift is an identity at generic q and gives the classical content at q → 1. At q0 the Hecke sum's
  D-dependence is about 34 % steeper between D = 20 and 40 at A = 208. There is no normalisation that makes it a pair
  energy, so nothing is scored from it.

## 4. Labels

* **Derived:** the single-supermultiplet structure of the Fermi-sea state; the D² shape of the contact-force potential
  half; c_B = V0/3 (= L1).
* **Reading (unchanged):** the contact force itself and V0 = a_vol + (3/5)ε_F; production's D(D+4) (now known to
  exceed the derived shape by 4D/A).
* **Comparison reading, not derived:** Wigner's T(T+4) (B2).

## 5. Addendum 1: B3, isovector pairing (owner card 18:43Z, "PR the probe, then try pairing")

Preregistered in f77e4dce3 before any number. Witnesses `score-WXB3.json`, `score-WXB3K.json`.

| Arm | Kinetic half | Potential half | Binding | Q_α | Q_β 1009 | median r: 57–150 / 151–208 / > 208 | median ΔZ₀ |
|---|---|---|---|---|---|---|---|
| WX | a_kin·D² | a_kin·D(D+4) (reading) | 0.51 % | 59.0 % | 25.3 % | −0.80 / −1.22 / −2.11 | 0 / −1 / −2 |
| B0 | a_kin·D² | c_B·D² | 0.43 % | 62.3 % | 40.8 % | −1.52 / −1.73 / −2.56 | −1 / −2 / −2 |
| **B3** | a_kin·D(D+2) | c_B·D² | **0.42 %** | 60.7 % | 31.4 % | −1.18 / −1.50 / −2.38 | −0.5 / −1 / −2 |
| B3κ | a_kin·D(D+2) | c_B·D(D+2) | 0.49 % | 59.2 % | 26.3 % | −0.85 / −1.28 / −2.20 | 0 / −1 / −2 |

| Prediction | Outcome |
|---|---|
| P-B3: r in [−1.25, −0.9] / [−1.6, −1.3] / [−2.45, −2.15]; Q_β between 25.3 and 40.8 % | **held**: −1.18 / −1.50 / −2.38; 31.4 % |
| P-B3κ: r within 0.1 MeV of WX; Q_β within 2 points of 25.3 % | **held**: 0.05 / 0.06 / 0.09; 26.3 % |
| Pass: \|r\| ≤ 0.5 every band | **both fail, as predicted** |

**What this says.**
* Isovector pairing turns the kinetic half's T² into T(T+1) (the neutron–proton Nambu–Goldstone mode). That is half of
  the linear term production carries. B3 (kinetic T(T+1) under the pairing reading, potential D² derived) gives the
  best binding of any arm, 0.42 %, but Q_β of 31.4 %.
* B3κ, with both halves as isospin Casimirs, is production's 2a_kin·D(D+2)/A to 1.1 %, and scores like WX. So
  production's whole symmetry form is "kinetic + potential, both T(T+1)". The kinetic linear piece now has a
  derivation route (pairing). The potential linear piece needs a κ t·t isospin Casimir, which the model's contact force
  is not (S2).
* **Route B is closed on stiffness.** No isospin-invariant whole-nucleus state tested here, with or without isovector
  pairing, is stiffer on the isobar step than production. The +11 % (about +2.1 MeV on the > 208 step) lies outside
  the isospin-invariant sector: the one-pion tensor term (route A) or an effective mass m* < m.
