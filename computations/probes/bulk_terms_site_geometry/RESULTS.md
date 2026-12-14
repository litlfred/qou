# Results: the bulk terms on the site-sum geometry (gap 3, route 4)

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), pushed in 4f20bd2f4 before any code; addendum 1
(4ad40d375) and addendum 2 (d0a0ea4b4) each pushed before the runs they name. Script: [`bulk_arms.py`](bulk_arms.py),
one JSON per arm (`arm-*.json`). Every arm runs the production producer's own source with read-only hooks; the
producer's witness is never written. Nothing is wired, nothing is fitted, no measured value enters a model number or
a proof. AME2020 is the comparison boundary; g, κ and the shape fits are diagnostics of the residual only.

## 1. Arms (all on X½ = site-sum Coulomb, spread Y½, spacing (3/2)λ̄_π, unless C0)

| arm | what changes | a_vol / a_surf | binding | A ≤ 16 | Q_α | Q_β 1009 | κ_C | κ_S | ΔB A 57–150 / 151–208 / > 208 |
|---|---|---|---|---|---|---|---|---|---|
| C0 | production (ball, c = 1) | 14.76 / 15.93 | 0.556 % | 1.98 % | 18.4 % | 9.63 % | +0.135 | 0.112 | +1.9 / +16.2 / +30.1 |
| B0 | site sum (reproduces X½ exactly) | 14.76 / 15.93 | 4.41 % | 1.98 % | 87.6 % | 34.2 % | −0.020 | 0.103 | −33.0 / −75.0 / −98.6 |
| B1 | + a_kin at the site density (×0.889) | same | 3.56 % | 1.98 % | 92.8 % | 70.7 % | −0.020 | 0.240 | −26.0 / −63.6 / −78.5 |
| **B2** | **+ Coulomb exchange (Slater)** | same | **2.33 %** | 2.08 % | 87.7 % | **25.3 %** | **+0.001** | 0.087 | −13.5 / −43.3 / −60.4 |
| B12 | B1 + B2 | same | 1.71 % | 2.08 % | 92.8 % | 58.3 % | +0.001 | 0.223 | −6.8 / −32.2 / −40.6 |
| M0 | B0 + min cell cap | 14.53 / 20.19 | 17.5 % | 15.4 % | 149 % | 34.9 % | −0.025 | 0.097 | −154 / −250 / −308 |
| M2 | B2 + min cell cap | 14.53 / 20.19 | 15.3 % | 15.4 % | 149 % | 25.4 % | −0.004 | 0.082 | −135 / −218 / −270 |

E_x(²⁰⁸Pb) = −33.8 MeV; site-sum E_C(²⁰⁸Pb) = 781.0 MeV.

## 2. The shape of what is left (G3, G4; 2,150 measured bulk nuclides, A ≥ 57)

| arm | (A, A^(2/3)) rms | (A, Z²/A^(1/3)) rms | (A, A^(2/3), (N−Z)²/A): volume, surface, asymmetry; rms |
|---|---|---|---|
| C0 | 3.23 | 3.69 | +0.57, −2.56, −0.55; 2.98 |
| B0 | 5.85 | 2.15 | −1.07, +3.29, +2.41; 1.95 |
| B2 | 4.09 | 3.00 | −0.88, +3.36, +1.56; 1.98 |
| M2 | — | — | −1.12, −0.83, +1.56; 1.94 |

(dB = B_model − B_AME, MeV per unit shape. Negative volume = the model needs more volume binding; positive surface = it
needs more surface cost; positive asymmetry = it needs a stiffer symmetry term.)

* On the site sum the residual is not a volume-plus-surface pair. With the asymmetry shape added, the fit is good
  (rms about 2 MeV) and stable across B0, B1, B2: about **0.9–1.1 MeV per nucleon more volume binding, about
  3.3 MeV × A^(2/3) more surface cost, and a symmetry term about 1.5–2.4 MeV stiffer**.
* On B2 the bulk target is a_v ≈ 15.6, a_s ≈ 19.3 MeV, so a_s/a_v ≈ 1.23. That is the surface-to-volume ratio of a
  raw contact count (1.23–1.27, strong-volume deficit map), not the TFCG's 1.08.

## 3. Checks against the predictions

| | prediction | result |
|---|---|---|
| P1 | B0 reproduces X½ | **holds** (identical to every printed digit) |
| P2 | B1: κ_S 0.15–0.25, binding 3.5–4.4 %, \|Δg_v\| < 0.15 | **mostly holds**: κ_S 0.240, binding 3.56 %; Δg_v = 0.205 fails |
| P3 | B2: ΔB(Pb) +25–40, κ_C 0.00–0.06, binding 2.5–4.0 %, g_v toward 0 by 0.1–0.3 | **holds** except binding (2.33 %, better than the window) |
| P4 | B12 does not close | **holds** (\|g_v\| 0.54, binding 1.71 %, Q_β 58 %) |
| P5 | class shapes (G1) | **not run**: G4 made the single-class question moot (the gap needs three shapes, not one class) |
| P6 | Coulomb-shaped pair within 10 % of the liquid-drop pair | **fails**: far better (2.15 vs 5.85 MeV on B0); the three-term fit explains it |
| PM1 | M: \|Δa_vol\| < 0.3, Δa_surf 0.5–3 | Δa_vol −0.23 holds; Δa_surf **+4.26** overshoots |
| PM2 | M worsens binding; fixes shape not size | **holds**, and overshoots: the surface coefficient flips to −0.83 |
| PM3 | light nuclei lose binding | **holds**, badly (A ≤ 16 median 2.0 → 15.4 %) |

## 4. Reading

1. **Coulomb exchange is the one clean gain.** It is standard (Slater 1951; FRDM's c₄ term), has no free number, and
   on the site sum it takes the Coulomb isobar slope to κ_C = +0.001 ± 0.003, binding from 4.41 to 2.33 % and Q_β from
   34 to 25 %. It double-counts the self-pair already removed by Z(Z−1) (about 10 MeV at Pb, stated in advance).
2. **The one-density symmetry term goes the wrong way.** a_kin at the site density softens the symmetry term by 11 %;
   κ_S doubles to 0.24 and Q_β doubles. The symmetry term was already about 10 % too soft. So production's
   a_kin at ρ = ½ λ̄_π⁻³ is one of the compensating pieces, and the symmetry term needs a stiffer derivation, not a
   density change.
3. **The surface is where the TFCG shape is wrong, and the admissible cap overshoots it.** Production's geometric-mean
   cell cap is not a joint occupancy at the surface (T3, `geomean_not_joint`). Its admissible projection (min) moves
   a_surf by +4.3 MeV against a target of about +3.4, and breaks light nuclei. So the right cell weight at the surface
   lies between the two; neither is derived as the answer.
4. **What stays open is a volume term of about 0.9–1.1 MeV per nucleon** (about 6 % of a_vol), with a surface cost of
   its own. This is the corpus's strong-volume deficit (Hafstad–Teller inter-quartet contacts), which the weak c = 1
   Coulomb had been hiding since the octahedral term was adopted. No corpus weight for it is in hand.
5. **Q_α does not move** (88 % on every site-sum arm) until the A-trend of the residual is closed, because Q_α reads the
   difference of the residual over four nucleons.
