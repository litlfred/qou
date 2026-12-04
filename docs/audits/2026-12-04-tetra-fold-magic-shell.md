# Tetrahedral folding at magic shells: step-by-step activation, binding, rebound

Date: 2026-12-04. Preregistration: `2026-12-04-tetra-fold-magic-shell-PREREGISTRATION.md`
(committed before any number here). Probe:
`computations/probes/tetra_fold_magic/tetra_fold_magic_probe.py`, witness
`tetra-fold-magic.witness.json`. Diagnostic only: nothing is wired, no scorecard row,
no proof uses an AME value. AME2020 is a comparison column.

Definitions (from the preregistration): along N = Z, n alphas, A = 4n,
activation a(n) = B(n) − B(n−1) − B(⁴He) (the n-th fold threshold of the staircase in
`prop:high-energy-impact-folding-rebound`), rebound jump r(n) = a(n) − a(n+1)
= 2B(n) − B(n−1) − B(n+1) (B(⁴He) cancels). Large positive r(n) = closure.
"Model" is production `B_pred` re-evaluated (strong part minus corpus Coulomb, max
deviation from the committed witness 5e-7 MeV), so the model's ⁴He is its own.

## 1. Step table (MeV)

| n | nucleus | fold move (cells added by the model) | AME B | AME act. | AME rebound | model B | model act. | model rebound |
|---|---|---|---|---|---|---|---|---|
| 3 | ¹²C | 14 edges, 13 faces, 2 tets | 92.16 | 7.37 | 0.20 | 75.34 | −0.77 | −1.81 |
| 4 | **¹⁶O** | 16 e, 17 f, 3 t | 127.62 | 7.16 | **2.43** | 102.74 | 1.04 | −2.89 |
| 5 | ²⁰Ne | 15 e, 16 f, 5 t | 160.64 | 4.73 | −4.59 | 133.02 | 3.93 | 1.91 |
| 6 | ²⁴Mg | 16 e, 17 f, 5 t | 198.26 | 9.32 | −0.67 | 161.39 | 2.01 | −2.08 |
| 7 | ²⁸Si | 17 e, 19 f, 6 t | 236.54 | 9.98 | **3.04** | 191.84 | 4.09 | **7.51** |
| 8 | ³²S | 18 e, 20 f, 2 t | 271.78 | 6.95 | 0.31 | 214.78 | −3.42 | −0.36 |
| 9 | ³⁶Ar | 18 e, 20 f, 2 t | 306.72 | 6.64 | −0.40 | 238.08 | −3.05 | 2.61 |
| 10 | **⁴⁰Ca** | 18 e, 20 f, 2 t | 342.05 | 7.04 | **1.91** | 258.78 | −5.66 | **9.07** |
| 11 | ⁴⁴Ti | 12 e, 12 f, 4 t | 375.47 | 5.13 | −2.57 | 270.40 | −14.73 | 2.51 |
| 12 | ⁴⁸Cr | 19 e, 22 f, 5 t | 411.47 | 7.70 | −0.24 | 279.51 | −17.25 | −20.60 |
| 13 | ⁵²Fe | 20 e, 24 f, 7 t | 447.70 | 7.94 | −0.06 | 309.22 | 3.35 | −15.13 |
| 14 | **⁵⁶Ni** | 21 e, 26 f, 6 t | 484.00 | 8.00 | **5.31** | 354.05 | 18.48 | **25.15** |
| 15 | ⁶⁰Zn | 19 e, 22 f, 6 t | 514.98 | 2.69 | 0.13 | 373.73 | −6.68 | −6.83 |
| 16 | ⁶⁴Ge | 20 e, 24 f, 5 t | 545.84 | 2.57 | 0.27 | 400.24 | 0.15 | −3.18 |
| 17 | ⁶⁸Se | 21 e, 26 f, 7 t | 576.44 | 2.30 | 0.12 | 429.93 | 3.33 | 16.68 |

What the AME column says: activation is flat near 7 to 10 MeV through ⁵⁶Ni, then
drops to about 2.5 MeV. The rebound jumps stand out at ¹⁶O, ²⁸Si (d5/2 subshell),
⁴⁰Ca and, largest, ⁵⁶Ni. After ⁵⁶Ni the next alpha is held three times more weakly.

What the model column says: its rebound noise is 4.5 times AME's (rms 9.86 vs 2.18
MeV for n ≥ 3), with model activation negative at 9 of 15 steps (the model's A = 4n
nucleus is often less bound than A − 4 plus its own ⁴He). Its large positive jumps are
at n = 7, 10, 14, 17, 22, 23. Three of those (²⁸Si, ⁴⁰Ca, ⁵⁶Ni) match AME's top
four, but this overlap was noticed after the run and was not preregistered; with
non-magic jumps of 15 to 17 MeV at n = 17 and 23 it is not evidence of shell structure.
The jumps come from the strong part, not Coulomb (Coulomb contributes about +0.7 MeV
to every step).

## 2. Verdicts

| | prediction | result |
|---|---|---|
| P1 | AME r > 2 MeV at ¹⁶O, ⁴⁰Ca, ⁵⁶Ni | 2 of 3: ¹⁶O 2.43, ⁵⁶Ni 5.31 pass; ⁴⁰Ca 1.91 fails narrowly |
| P2 | model r ≤ 2 at ⁴⁰Ca, ⁵⁶Ni (no shell structure) | **failed**: 9.07 and 25.15, but inside a noise floor of 9.9 rms (above) |
| P3 | 10-alpha pyramid is not most-contact | passed: 24 contacts vs 25 |
| P4 | edge row of next layer gains fewer contacts than best 4 | passed: 9 (per site 1, 2, 2, 1) vs 14 |
| P5 | AME (B − nB_α)/C within ±15 % for n = 2..10 | **failed as stated**: ⁸Be is unbound (−0.09). For n = 3..10 it holds to ±4 % (2.36 to 2.56 MeV per contact), the Hafstad–Teller value |
| P6 | readout (σ0σ1⁻¹)^m changes type exactly at 3 \| m | passed (1,1,3,1,1,3,...); no dictionary maps m to alpha count, so no magic-number claim |

## 3. Findings

1. **Tetrahedral-layer folding is the oscillator.** Filling alphas layer by layer
   into a tetrahedral pyramid closes at A = 4, 16, 40, 80, 140 (per species 2, 8, 20,
   40, 70), the harmonic-oscillator closures (literature: Everling; Cook). This is the
   tetrahedral number identity, not new.
2. **The production model does not fold by layers.** `build_fcc_shell_ordering`
   orders sites by distance from the tetrahedral hole (½,½,½), whose closed shells
   are A = 4, 16, 28, 44, 68, 80, 104, 140. These agree with the pyramid at 4, 16,
   80, 140 and differ between: the model has geometric closures at ²⁸Si and ⁴⁴Ti/⁶⁸Se
   and none at ⁴⁰Ca or ⁵⁶Ni. This is a placement choice, already listed as unflagged in
   the binding-error anatomy (FCC placement).
3. **Spin-orbit magic = pyramid plus one edge row.** 28, 50, 82, 126 per species are
   2·Te(N) + 2(N+1); for N = Z this is a full alpha pyramid plus one edge row of the
   next layer (⁵⁶Ni = 10 + 4 alphas, ¹⁰⁰Sn = 20 + 5). This is the corpus split
   (N+1)(N+2) = 2(N+1) + N(N+1) in geometric form.
4. **Contact counting gets the intruder the wrong way round.** The edge-row sites
   touch 1 or 2 old sites (corners 1, edges 2) and gain 9 contacts in total, against
   14 for the best four sites. Bond counting therefore fills a layer interior-first and
   leaves the edge row last, whereas ⁵⁶Ni needs the edge row first. So the step that
   makes 28, 50, 82, 126 cannot come from bond, face or tetrahedron counting. It needs a
   term that favours surface (edge) sites, which is what a spin-orbit term does. This
   points at the Dirac/edge-word thread rather than at any new fold rule.
5. **"A different knot" at magic numbers: not found.** The only word change available
   from the fold-ribbon readout is knot vs 3-component link at every third tetrahedron
   in a chain; the alpha pyramid is not a chain and nothing in the corpus maps one to the
   other. Recorded as not established, not as refuted.

## 4. Not established

- Why the model's strong part jumps at ⁴⁰Ca and ⁵⁶Ni. The cells it adds at those steps
  are not distinctive; the jump comes from the proton/neutron assignment on the
  placement, and that was not isolated here.
- Whether a pyramid (layer) placement in the production evaluator would improve the
  scorecard. Changing production is an owner decision.

## 5. Addendum: production switched to layer folding (owner, 2026-12-04 14:15Z)

Owner instruction, verbatim: *"Change production to fold by layers."*

Change: `build_fcc_shell_ordering` in `computations/tetrahedral_3d_simplicial_binding.py`
now groups sites by tetrahedral layer, the taxicab shells |2x−1|+|2y−1|+|2z−1| = 3, 5,
7, ... about the hole (½,½,½). Cumulative layer sizes are 4, 16, 40, 80, 140, 224: the
oscillator closures (Cook's FCC model). Inside a layer the existing most-contacts greedy
rule is kept, with Euclidean distance as the next tie-break. `layers=False` restores
the old radial order. No parameter was added or tuned.

Effect, measured on the 2548 AME2020 nuclides with A ≤ 420
(`layer_vs_radial_compare.py`, witness `layer-vs-radial.witness.json`), plus the
regenerated production mass table:

| | radial (old) | layers (new) |
|---|---|---|
| mean abs binding error, production mass table | 29.73 % | **31.57 %** |
| mean abs error, A 2–16 | 32.15 % | 32.15 % (identical: layers agree up to 16) |
| A 17–56 / 57–150 / 151–420 | 22.4 / 28.9 / 33.6 % | 23.8 / 31.0 / 35.4 % |
| S2n drop at N = 20 (AME 4.42 MeV) | 7.87 | 16.81 |
| S2n drop at N = 28 (AME 5.17) | 7.53 | 13.29 |
| S2n drop at N = 50 / 82 / 126 (AME 4.6 / 4.5 / 3.6) | 2.31 / 0.31 / −0.04 | 0.48 / 0.12 / −0.34 |
| N = Z rebound rms (AME 2.18) | 9.86 | 29.78 |

So layer folding gives the model shell gaps at N = 20 and 28, about three times too
large, and still none at 50, 82, 126. It costs 1.8 points of mean binding error, because
a layer is less compact than a sphere of the same size (fewer contacts) and the model is
already underbound by about 30 %. The step-by-step N = Z rebound becomes much jumpier,
because the in-layer greedy rule builds lopsided partial layers. This matches finding 4:
the fold count alone cannot produce 50/82/126, and partial layers need a surface term.
