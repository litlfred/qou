# Magnetic moments in QOU: what exists, a definition, and which accuracy rows it touches

2026-12-03. Pre-registration: `PREREGISTRATION.md` (commit `6809deacd`, pushed before
the probe ran). Producer: `magnetic_moment_definition_probe.py`; output `result.txt`.
Lean: `QOU/StandardModel/NucleonMagneticMoment.lean`.

## 1. What the corpus has (searched: folio/, ACCURACY.md, computations/, docs/, Lean)

- **No definition.** No content block, Lean declaration or ACCURACY row defines a
  magnetic moment, a g-factor or g-2, for leptons or nucleons.
- **One unkept promise.** `observations/precision-tests-intro.md` item 3 says the
  section evaluates "the electron-muon anomalous magnetic moment ... at q_0". No block
  delivers it. `lepton-discrepancies.md` is a qualitative remark only.
- **Classical inputs only.** `|mu_p/mu_n| = 3/2` appears as a classical SU(6) number in
  two probes. PR #10937 (Test 3) computes `mu_p/mu_n` on the q-CG proton state.

## 2. A mathematical definition (what is derived, what is conjecture)

**Definition (constituent magnetic moment).** On a spin-flavour state `v` of the
nucleon (H_3(q) acting by the mirror diagonal braid action, PR #10937), spin
projection `m_s = +1/2` (the standard `mu = <j,j|mu_z|j,j>`), let
`M = sum_i e_i sigma_z^(i)` with `e_i = 1/6 + tau_3^(i)/2`. Then `mu(v) = <v,Mv>/<v,v>`
in units of a constituent magneton.

With `S = <sum sigma_z> = 1` (exact, `Delta(H)` eigenvalue) and
`G = <sum sigma_z tau_3>`:

    mu_p = 1/6 + G/2,   mu_n = 1/6 - G/2,   mu_p/mu_n = (1 + 3G)/(1 - 3G).

The axial coupling reads the same `G`: `g_A = G * [3]_q/[2]_q^2`.

Status of each part:

| part | status |
|---|---|
| algebra above (ratio, inverse, joint-closure criterion) | **proved**, sorry-free, generic field (`ratio_eq`, `G_of_ratio`, `both_close_iff`) |
| the state `v` | derived from the mirror-invariance postulate (PR #10937 Test 1) |
| `M` is a rank-1 q-tensor operator | **conjecture**: the undeformed operator is not (PR #10937 Test 2a) |
| one `G` read by both magnetic and axial channels | **conjecture**, class `SharedSpinIsospinElement`, no instance |
| absolute scale (constituent magneton `m_p/m_q`) | **open**; absolute mass is excised, and no QOU ratio `m_p/m_q` exists |
| lepton `g` and `g - 2` | **no definition**. It would need the linear response of the lepton trace to the magnetic component of the photon `1 + phi_0 sigma_0 + phi_1 sigma_1 + phi_01 sigma_0 sigma_1^{-1}`; not attempted |

## 3. Results (all pre-registered predictions held)

| `G` | source | `mu_p/mu_n` | vs CODATA `-1.459898` | `g_A` | vs PDG `1.2754` |
|---|---|---|---|---|---|
| 5/3 | classical | -1.5 | 2.75 % too large | 1.25450 | -1.64 % |
| 3 - 4/[3]_q | q-CG spin-up (#10904) | -1.49292 | 2.26 % too large | 1.26891 | -0.51 % |
| 1.694429 | closes `g_A` | -1.48980 | 2.05 % too large | 1.2754 | 0 |
| 1.782930 | closes the ratio | -1.459898 | 0 | 1.34202 | +5.22 % |

**The two rows need different `G`, 5.22 % apart.** By `both_close_iff` one `G` closes
both only if `g_A = d (r - 1)/(3(r + 1))`; at the measured `r` that gives 1.342, not
1.2754. So under the shared-element conjecture, the magnetic ratio and `g_A` cannot
both be matched. This is a scope-(a) negative: it is about this one-body operator with
one shared `G`, not about magnetic moments in QOU in general. The missing ingredient
must act differently in the two channels (in the standard picture: quark anomalous
moments, unequal constituent masses, meson cloud).

Absolute `mu_p` with the classical `m_q = m_p/3` is `3 mu_N` (+7.4 %); QOU has no
derived `m_p/m_q`, so nothing is scored.

Lepton `a_e`: at leading order `delta a_e/a_e = delta alpha/alpha`. Form B alpha moves
`a_e` by +0.365 ppb (about 3.3 times the 0.11 ppb experimental error), Form C by
+0.024 ppb. Both are dependent on the alpha rows, and CODATA alpha is itself mostly
extracted from `a_e`, so this is not an independent test.

## 4. Which ACCURACY rows this could close or test

| row | effect | depends on |
|---|---|---|
| new row `mu_p/mu_n` | can be **added** (dimensionless). Best value on record misses by 2.05 to 2.75 % | `G`, so the q-CG state (#10904/#10937) and the shared-element conjecture |
| `g_A^(0)` (Table 3.4a, -1.64 %) | **cannot be closed** by a magnetic definition; it gives an **independent test** of `G`, which fails at 5.2 % | `g_A`; #10904's spin-up -0.51 % is a negative result for the doublet average (-2.48 %) |
| `tau_n` (+5.85 %) | indirect, through `g_A` only | same |
| `m_n`, `Delta m_np` | none directly. A magnetic term enters the EM self-energy at higher order only | n/p doublet break (open) |
| `mu_n` alone, `mu_d`, isospin-breaking in `mu_p/mu_n` | **blocked**: needs the absolute magneton scale and the n/p break | n/p doublet; absolute scale |
| `alpha^{-1}` Form B/C | `a_e` would be a **dependent** row (same error as alpha) | alpha rows |
| lepton `a_mu` | **blocked**: hadronic vacuum polarisation has no QOU derivation | — |

## 5. Recommendation (my judgement)

Do not wire anything into ACCURACY.md yet. The useful object is the joint-closure
criterion: any future axial operator (the rank-(1,1) projection proposed in #10937)
should be scored against `g_A` **and** `mu_p/mu_n` together, because a fix that closes
only one of them is a selection between channels.
