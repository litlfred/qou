# Two follow-ups: the law-H surface width from the bond range, and the radial part of α preformation

**Date:** 2026-12-11 · **Beans:** `qou-usft`, `qou-fcct`, `qou-q0gw` · **Builds on:** PR #11341, `2026-12-05-one-radius-law-two-moments.md`
**Owner (relayed 2026-12-04 23:26Z):** *"Have siblings pursue all leads and keep trying to derive."*
Both probes preregistered in their own commits before code. Nothing is wired. AME2020 / NUBASE2020 are comparison only.

## 1. σ for law H from structure — scope (a) negative

Law H anchors the surface width to c(3) = q₀²: σ = 0.5879 λ̄_π = 0.831 fm. Four structural candidates
([`surface_sigma_from_bond_range/`](../../computations/probes/surface_sigma_from_bond_range/PREREGISTRATION.md)):

| candidate | σ/λ̄_π | vs anchor | c(3) | ³H/³He ΔE_C | mirror median |
|---|---|---|---|---|---|
| B1 ruled bond range, density e^{−2r/λ̄_π} | 1.000 | +70 % | 1.758 | −29.4 % | 13.6 % |
| B2 amplitude read as density | 2.000 | +240 % | 3.210 | −61.3 % | 45.8 % |
| B3 Yukawa amplitude squared | 0.408 | −31 % | 1.043 | +19.0 % | 17.8 % |
| B4 FCC Voronoi cell | 0.375 | −36 % | 1.013 | +22.6 % | 19.5 % |
| law H (anchored) | 0.588 | — | 1.232 | +0.8 % | 4.85 % |

S1–S4 all held: no candidate is within 15 %, and B3 is the closest at −31 %. σ is not derived from the bond-range class,
and c(3) = q₀² stays an anchor, not a prediction.

**Post-hoc observation, not adopted.** √(σ_B1·σ_B3) = 0.639 is near the exact-energy anchor 0.630. That was seen after
the run, it has no construction behind it, and it is recorded only so that a later agent does not present it as a finding.

## 2. Radial ratio of α formation — the −0.21 dex

Mang's zero-range amplitude gives S ∝ W_p·W_n·R_p(r_s)⁴·R_n(r_s)⁴. Protons are the same in ²¹⁰,²¹²,²¹⁴Po, so the κ-free
ratio gains ρ = [R_{2g9/2}(r_s)/R_{3p1/2}(r_s)]⁴ (oscillator orbits, ħω from the equal-⟨r²⟩ ball at r₀ = c_fcc·λ̄_π:
ħω = 7.30 MeV at A = 208, b = 2.385 fm). [`alpha_radial_overlap/`](../../computations/probes/alpha_radial_overlap/PREREGISTRATION.md)

| matching radius r_s | ρ | ²¹²Po/²¹⁰Po | ²¹⁴Po/²¹⁰Po |
|---|---|---|---|
| (none, PR #11341) | 1 | −0.21 dex | −0.22 dex |
| **R₀ = 6.94 fm (preregistered)** | 0.930 | −0.24 dex | −0.25 dex |
| touching 8.81 fm (variant) | 1.895 | **+0.07 dex** | **+0.06 dex** |

* **K1 failed, K2 failed** at the preregistered half-density radius: ρ < 1, and the gap widens slightly.
* **K3 held:** at the touching radius the g9/2 particle pair outweighs the p1/2 hole pair, and both ratios land within 0.07 dex.
* **Reading, not adopted.** The radial factor closes the −0.21 dex only if the formation amplitude is taken at the touching
  radius. That is the usual channel radius in Mang-type calculations, but it was the variant here, not the preregistered
  primary, so this is a lead and not a derivation. The next test is to fix the matching radius from structure, where the
  α and daughter densities overlap at law H's half-density radii, and to preregister that before rerunning.
* **κ absolute is not attempted.** Lovas et al. (Phys. Rep. 294, 1998) report that single-shell amplitudes underestimate
  absolute widths by one to two orders of magnitude. A single-shell κ would repeat that known shortfall. Recorded as the
  literature-first reason, scope (a).

Oscillator orbits and ħω from the ball are the standard textbook construction (Bohr–Mottelson I), not a corpus object.
The q-Bessel shells have no radial-node rule yet (PR #11336 D10), so a q-native version waits on that.

## 3. Out-of-sample test on Rn and Ra: the touching-radius lead does not generalise

Preregistered in [`PREREGISTRATION-rn-ra.md`](../../computations/probes/alpha_radial_overlap/PREREGISTRATION-rn-ra.md), which was
committed before any Rn/Ra half-life was looked up. It uses the same neutron step N = 126 → 128, and the proton W cancels
within each pair. Half-lives come from NNDC ENSDF/NuDat (comparison only, sources in the probe header). Probe `rn_ra_probe.py`,
witness `rn-ra.witness.json`.

| pair | empirical S ratio | quasi-spin alone (5) | 5ρ at touching radius |
|---|---|---|---|
| ²¹⁴Rn/²¹²Rn | 6.53 | −0.12 dex | +0.16 dex |
| ²¹⁶Ra/²¹⁴Ra | 5.37 | −0.03 dex | +0.25 dex |
| (²¹²Po/²¹⁰Po, in-sample) | 8.09 | −0.21 dex | +0.07 dex |

* **N1 held,** but only barely: +0.16 and +0.25 dex against a ±0.25 limit.
* **N2 failed:** on both new pairs the bare quasi-spin count is closer to the data than the count with the radial factor.
* **Reading.** The radial factor ρ ≈ 1.9 fixes Po and overshoots Rn and Ra. The −0.21 dex gap is specific to Po, so it is not a
  general particle-versus-hole radial effect. One Po-only effect that would do this is proton–neutron coherence that grows
  with the proton count. Not adopted, scope (a). The quasi-spin rule W = N(Ω − N + 1) on its own now fits the four
  N = 126 → 128 steps (Po, Rn, Ra) to within 0.21 dex.

## 4. Out-of-sample thorium test of the quasi-spin ratio

Preregistered in `computations/probes/alpha_radial_overlap/PREREGISTRATION-th.md`
(commit e8b929369) before the probe `th_probe.py` existed. Data: NNDC adopted
levels, ²¹⁶Th 26.3 ms and ²¹⁸Th 122 ns, both 100 % α; Q from AME2020.

| Element | empirical S(N=128)/S(N=126) | quasi-spin 5, dex | touching 5ρ, dex |
|---|---|---|---|
| Po | 8.09 | −0.209 | (in-sample) |
| Rn | 6.53 | −0.116 | +0.163 |
| Ra | 5.37 | −0.031 | +0.249 |
| Th | 4.71 | **+0.026** | +0.307 |

- **T1 held:** the parameter-free quasi-spin ratio 5 is within 0.21 dex on a fourth
  element it never saw.
- **T2 held:** the residual keeps rising monotonically with Z (steps +0.093, +0.085,
  +0.057 dex) and crosses zero between Ra and Th.
- The touching-radius variant keeps drifting away (+0.31 dex), confirming the N2
  negative.

Reading: the quasi-spin pair count is the derived content; what remains is a smooth
proton-number trend in the residual, largest for Po (one proton pair in h9/2) and
gone by Th (four pairs). That trend is a target for a proton–neutron correlation
derivation; it is not fitted here, and no slope is adopted.

## 5. Diffuse (law H) Coulomb barrier: negative

Preregistered in `PREREGISTRATION-diffuse-barrier.md` (commit 446550a94). Double-folding
two law-H densities (σ = 0.5879 λ̄_π) into the Coulomb barrier shortens every half-life
by 0.0012–0.0014 dex, nearly uniformly. The four quasi-spin residuals move by at most
1e-4 dex (Po −0.2087, Rn −0.1159, Ra −0.0306, Th +0.0261). G0 held (the point-charge
path reproduces the closed form); **G1 failed** (spread 0.235 dex, unchanged); G2 held.
So the diffuse edge does not cause the Z trend: scope-(a) negative.

The probe uses mpmath quadrature (Fourier fold), which would add a new non-exact
compute crossing, so it is kept out of the tree. Code, witness and output are in the
project files under `handover-2026-12-11/diffuse-barrier/`.

## 6. Radius sensitivity of the Z trend (diagnostic)

Preregistered in `PREREGISTRATION-radius-sensitivity.md`; probe
`radius_sensitivity_probe.py`, witness `radius-sensitivity.witness.json`.

| touching c | Po | Rn | Ra | Th | spread |
|---|---|---|---|---|---|
| c_fcc = 0.829 | −0.209 | −0.116 | −0.031 | +0.026 | 0.235 |
| 1 | −0.499 | −0.348 | −0.216 | −0.121 | 0.379 |
| q₀² = 1.232 | −0.958 | −0.717 | −0.513 | −0.356 | 0.602 |

**H1 failed**: the Coulomb-cell radius makes the trend worse, not better. The spread
grows steadily with c, so the trend is radius-like in shape, and c_fcc (the α
half-density radius from law H) is the smallest and best of the corpus radii. Per the
owner rule, no radius is chosen or extrapolated from this; it only says that a
remaining trend of this shape is what a slightly-too-large barrier radius would
leave behind, and that structure (pn correlation) and radius are not yet separable.

## 7. Proton-side quasi-spin: the trend lives in the closed N = 126 row

Preregistered in `PREREGISTRATION-proton-side.md`; probe `proton_side_probe.py`,
witness `proton-side.witness.json`. Prediction within each isotone row:
S(Z)/S(Po) = W_p/5 with W_p = n_p(6 − n_p) for h9/2. Residual log10(pred/emp):

| row | Rn | Ra | Th |
|---|---|---|---|
| N = 128 (open neutron shell) | +0.097 | +0.064 | −0.036 |
| N = 126 (closed neutron shell) | +0.005 | −0.114 | −0.271 |

- **P1 held:** the parameter-free proton pair count works on the N = 128 row to 0.1 dex.
- **P2 failed:** on the N = 126 row, formation grows faster with Z than the pair count,
  by up to 0.27 dex at Th.

Reading: the Z trend is not a defect of the quasi-spin proton factor in general. It is
the closed-shell N = 126 parents gaining α formation as proton pairs are added, as if
the protons soften the neutron shell closure (proton–neutron mixing across the N = 126
gap). This agrees with the qualitative account of Qi et al. (arXiv 1004.4523): closed
shells lack pairing collectivity. A derivation needs a mixing amplitude across the
gap, which the model does not yet supply; it is not fitted here.

## 8. Structural note: the trend is a non-separability witness

Any preformation law of product form S(Z, N) = f_p(Z) · f_n(N) (quasi-spin W_p·W_n,
like-particle BCS 4P_p·4P_n, Mayer–Jensen) gives an N = 128 / N = 126 ratio
f_n(128)/f_n(126) that does not depend on Z. The measured ratio falls by 0.235 dex
from Po to Th, and the barrier radius cannot be the whole story (the trend survives
every corpus radius, §6). So, at the barrier model used here, no product-form law can
fit all four elements: the Z trend measures a proton–neutron term that does not
factorise.

The corpus BCS probe (`computations/nuclear/bcs_alpha_preformation_probe.py`) gives
every N = 126 emitter the same S = 1/20, with no proton factor. §7 shows the N = 126 row
needs at least the proton pair count W_p plus a growing extra term, so that branch is
where a pn mixing amplitude would enter. It is recorded as a gap for that probe's
owner, not changed here.

## 9. Absolute κ from the exact oscillator four-body overlap: negative, −7.0 dex

Preregistered in `computations/probes/alpha_formation_amplitude/PREREGISTRATION.md`
(commits 88b67605966, amended 358013f6a82 before any run); probe
`alpha_formation_amplitude_probe.py`, witness `alpha-formation-amplitude.witness.json`.
All overlaps are exact (sympy Gaussian integrals and 9j symbols):

| factor | exact value | squared |
|---|---|---|
| jj→LS, π(1h9/2)²₀ | √55/11 | 5/11 |
| jj→LS, ν(2g9/2)²₀ | √5/3 | 5/9 |
| pp pair onto relative 0s (cm 5s) | √7/42 | 1/252 |
| nn pair onto relative 0s (cm 6s) | √3003/308 | 3003/94864 |
| pair cms onto relative 0s (α cm 11s) | √104006/2048 | 0.0248 |
| spectroscopic amplitude c | 5√4056234/11354112 | 2414425/3069425221632 ≈ 7.87e-7 |

The code was checked three ways. F0: (0s)⁴ gives 1. F1: each projection leaves
exactly one cm state. A spot check of (0p)²₀ and (0s)(1s) against the orthogonal
2-quantum bracket matrix also passed.

With ħω = 7.30 MeV, b = 2.385 fm and b_rel = 1.204 fm, and at the touching radius
8.805 fm, the Wigner-unit reduced width is S_th = 4.5e-8. The ²¹²Po requirement is
S_req = 0.447. That gives **d = −6.99 dex**, or −5.75 dex for |c|² alone.

**F2 failed** (the literature band is −2 to −1) and **F3 failed** (κ is not derived).

The single configuration with an α of oscillator size falls about seven orders short.
Three known causes are visible in the numbers:
1. The four 1/252-type pair projections. The α is far smaller than b, so a few
   valence orbits cannot build it.
2. The oscillator tail at 8.8 fm. b_rel = 1.2 fm, so the 11s state peaks near 5.8 fm.
3. Configuration mixing is missing.

The literature closes the gap with large bases plus an explicit cluster component.
In this model that is the same missing ingredient as the proton–neutron term in §7–8.
