# Where the production binding error comes from (2026-12-04)

Diagnostic only. Nothing here is wired, fitted into production, or used in a
proof. Probe: `computations/probes/binding_error_anatomy/binding_error_anatomy_probe.py`,
witness `binding-error-anatomy.witness.json` (2542 AME2020 nuclides, A ≥ 2,
measured binding; proton q₀ pin).

## Literature

Bethe–Weizsäcker semi-empirical mass formula (Weizsäcker 1935; Bethe–Bacher
1936): volume a_V ≈ 15.8, surface a_S ≈ 18.3, Coulomb a_C ≈ 0.71,
asymmetry a_A ≈ 23.2, pairing a_P ≈ 11–12 MeV, plus shell corrections near
magic numbers (Mayer, Jensen 1949). Nuclear saturation density
ρ₀ ≈ 0.16 fm⁻³, FCC nearest-neighbour spacing ≈ 2.07 fm. These are
**comparison only**: they import other people's fits and must not enter
production (`calibration-and-fitting`).

## Production formula (mass_table_comprehensive → TetrahedralSimplicialEvaluator)

B = E + F + T + H − C, with E edges, F mixed faces, T 2p2n tetrahedra,
H hinges, C Coulomb. Check D1: the probe reproduces the witness B_pred to
5.0e-7 MeV on every nuclide.

## Term status

| piece | status |
|---|---|
| b_pair = m_e·(1+q₀)/ħ³·b1_K2 | Conditional (linear spectral measure) |
| port cap min(1, 3/deg) | Conditional |
| ρ = √([2][3]/[4]), η_TV = [2]²/([3]²[4]) | derived q-integers |
| face / tet / hinge selection rules, geometric-mean caps | choice, not flagged |
| FCC shell order, proton sublattice by parity class | choice, not flagged |
| Coulomb radius `cas` vs `beta` | selection between two routes |
| α in Coulomb | from Form B (Conditional) |
| pairing term | **missing** |
| shell term | **missing** |
| about half the asymmetry | **missing** |

## Findings

1. **Overall strong scale is right.** Best single rescale s = 0.998;
   error 5.510 % → 5.509 % (D4).
2. **The Coulomb is about 10× too weak.** The production Coulomb unit implies a
   nucleon spacing of 21.5 fm (`cas`) or 9.3 fm (`beta`), against 2.07 fm at
   saturation density (D5). ²⁰⁸Pb: C = 83 MeV vs 868 MeV at saturation
   spacing (textbook ≈ 800).
3. **The 5.5 % is a cancellation.** The strong part is also short of a
   textbook strong part (²⁰⁸Pb: strong 1769 MeV, but B_AME 1636 + Coulomb at saturation spacing 868 needs ≈ 2504).
   Rescaling only the Coulomb raises the mean error to 37 %.
4. **Residual shapes (D3).** Residual RMS 71.8 MeV; volume, surface, asymmetry,
   Coulomb, pairing and shell shapes together absorb 98.3 % (RMS 9.3 MeV).
   Diagnostic coefficients: asymmetry −10.2 (≈ half of a_A), Coulomb −0.62
   (≈ the full a_C), pairing +10.2/√A, shell −0.58 per unit distance.
5. **By A band (D2).** Light (A ≤ 16) overbound +11.5 %, mid (17–150)
   underbound −7 % to −3 %, heavy (A > 150) overbound +5.2 %. Heavy overbinding
   matches the weak Coulomb.

No audit in `docs/audits/` documented the Coulomb scale before this one
(corpus grep 2026-12-04).

## What this does not show

The shapes in D3 are textbook fits; their coefficients say what is missing,
not how to derive it. Making production Coulomb correct without also fixing the
strong deficit makes the scorecard worse, which is the honest outcome under the
no-fitting rule. Changing production is an owner decision.

## Applied (owner card 2026-12-04, "B C")

D6 replaces the lattice Coulomb with the corpus Coulomb `coulomb_energy.coulomb_energy_mev(Z, A)`
(CAL-3 length λ̄_π·A^{1/3}, α derived from q₀, derived shapes for A ≤ 16, uniform ball above; no
measured value). Mean binding error 29.73 %, median 31.25 % (2542 nuclides); ²⁰⁸Pb Coulomb 685 MeV.
By band the mean signed error is +1.0 % (A ≤ 16), −21 %, −29 %, −34 % (A > 150): the strong part
is short and the shortfall grows with A.

Option C: production `mass_table_comprehensive.B_pred_MeV` now uses this Coulomb; the lattice value
stays as `B_3d_cas_MeV`. Option B: derivation beans `qou-h1e0` (strong deficit), `qou-o16c`
(asymmetry), `qou-r6r0` (pairing; see `qou-nvoq`), `qou-jn4w` (shell).

## Isolating the strong deficit (bean `qou-h1e0`)

Probe `computations/probes/strong_deficit_port_cap/` (readings preregistered in its
`PREREGISTRATION.md` before the run). Corpus Coulomb throughout; 2548 AME2020 rows (the
probe's row filter keeps 6 more than the production table's 2542).

**Where the deficit sits.** The edge term stays at about 3.1 MeV per nucleon from A = 4 up.
The port cap `cap_v = min(1, 3/deg)` keeps about 1.47 edge-weights per nucleon while the FCC
cluster has up to 4.7 edges per nucleon. Per nucleon, the discarded edges explain R² 0.65 of
the deficit (about 0.85 MeV per discarded edge), and adding the asymmetry shape brings it to 0.92.

**Port count P as a labelled family (none adopted):**

| P | source | mean | median | A≤16 | 17–56 | 57–150 | >150 | Pb208 B (AME 1636) |
|---|---|---|---|---|---|---|---|---|
| 3 | production (nTait) | 30.1 % | 31.3 % | +17 % | −21 % | −29 % | −34 % | 1084 |
| 4 | up-tetrahedra per site, **not blind** | 6.0 % | 3.8 % | +49 % | +9.6 % | +4.4 % | +3.2 % | 1672 |
| 6 | "6 strand ports", blind | 71.9 % | 71.6 % | +84 % | +65 % | +69 % | +76 % | 2830 |

The preregistered predictions held: P = 6 overshoots, P = 4 lands near the needed bulk ratio
(need/strong at A ≥ 40: 1.30 at P = 3, 0.97 at P = 4). Because 4 was named after the ratio was
seen, the P = 4 result is a measurement of what the cap would have to be, not evidence for it.

**What remains at P = 4 (A ≥ 16):** mean residual −0.37 MeV per nucleon, rms 0.49; the
asymmetry coefficient is −7.2 (still about a third of a_A missing), and the light band
overbinds by 49 %, so the cap is not the whole story below A = 16.

Next derivation question: whether a port count of 4 follows from the FCC tetrahedral
structure (each site sits in 4 up-tetrahedra and 4 down-tetrahedra) rather than the 3-edge
colouring. That is the open part of `qou-h1e0`; the choice of P is an owner call.

## Can the lattice fix P? (owner card 2026-12-04, "Try to derive P from the lattice")

**Literature and corpus.** The port cap has no derivation in the corpus. The 2026-12-02 review
(Gap 5, P2) records that "why each nucleon has 6 usable ports, and why only up-tetrahedra count,
are still assumptions". `QOU/Nuclear/FccUpTetrahedraCounting.lean` (sorry-free) proves the lattice
facts: every site lies in exactly four up-tetrahedra (`mem_verts_iff_base`), and two distinct
up-tetrahedra share no edge (`eq_of_two_common_vertices`). So a site's 12 edges split into 4
groups of 3, one group per up-tetrahedron. The textbook FCC tiling (tetrahedra and octahedra)
gives the same counts: 12 edges, 8 tetrahedra (4 up and 4 down) and 6 octahedra per site.

**Result: scope-(a) negative.** The lattice supplies several per-site integers, and each one can
be read as a port count:

| reading of a "port" | P | fixes P from the lattice alone? |
|---|---|---|
| one edge group (the 3 edges of one up-tetrahedron) | 3 | no: needs "a nucleon binds through one cell" |
| one edge per up-tetrahedron | 4 | no: needs "one bond per cell" and "up, not down" |
| 6 strand ports (2026-12-02 review) | 6 | no |
| one edge per tetrahedron, up and down | 8 | no |
| every edge | 12 (no cap) | no |

Inversion swaps up- and down-tetrahedra, so "only up" is itself a choice. The production 3 can be
read as one up-tetrahedron's edges, which is as lattice-natural as 4. Choosing among these rows
by the binding residual would be selection against the target, so I do not choose one. The
lattice narrows P to this list; it does not fix P. A derivation needs a rule, from the strand
picture, that says what a port attaches to (an edge, a cell, or a strand). Measured values
(P = 3, 4, 6 above) are monotone in P, so P = 8 and P = 12 overshoot further.

What would decide it: a derived port-to-cell rule from the nucleon's strand content, for example
the Lean `port_cluster` per-port expectation in `computations/probes/mtower/f9d_port_cluster.lean`,
evaluated on one FCC up-tetrahedron. That is the next step on `qou-h1e0`.

## Corpus electrical-network and k-tower review (user request 2026-12-04)

**The corpus already derives P = 3, from the sl_3 web, not from the lattice.**
`prop:ckm-web-port-cap-and-mode-sum` item 1: a baryon density operator in
`End_{sl_3}(V^{⊗3})` is a (3,3)-web with 6 fundamental ports (3 conjugate quark–antiquark
strand pairs). If each inter-nucleon bond consumes one strand pair, a nucleon carries at most
3 bonds, which is the cap `min(1, 3/deg)`. The same proposition excludes `K_5` because it would
need 8 ports. Under that premise a port count of 4 would need 8 ports per nucleon, so **P = 4 is
excluded by the corpus web reading**, the same way `K_5` is. Production saturates this budget in
the bulk (1.5 bonds per nucleon = 3 per node / 2 ends).

**Edge-cap mean.** That proposition bounds the edge weight by the arithmetic mean of the two
vertex caps; production uses the geometric mean (smaller on the surface). Preregistered test
(`arith_mean_probe.py`): mean 30.1 % → 29.5 %, median 31.3 % → 30.7 %, light band slightly more
overbound. As predicted, a surface effect only.

**k-tower.** The colour tower enters through the bond weight, not the port count. The spectral
multiplier in `b_pair`, `q·M₁(q⁻¹) = Σ_k k² q^{2−k} = (1+q)/ħ_q³`, is already a sum over the
whole colour tower (2026-12-02 review P3, the Peter–Weyl shell reading), and `rem:colour-tower-ladder`
and `mtower-network-reading` read one colour step as one Kron ladder rung (unknot fixed point
`q`, Dirichlet-to-Neumann conductance `1 − 1/q`). Cabling a strand at colour k does not change
the number of strands, so it does not change the port count. Recorded mtower negatives
(F14c, F15c, F15d, F17 in `2026-11-30-mtower-open-questions.md`): placing derived conductances
on a nucleus graph does not supply binding, and log-det glue is sub-pairwise.

**Isolation, updated.** With the corpus premise "one strand pair per bond", the bond count is
capped and already saturated, so the missing ~30 % of the bulk strong part cannot come from
more edges. It has to come from the weight per bond (`b_pair`, including how much of the colour
tower each bond carries), from the cell terms (faces, tetrahedra, hinges), or from the premise
itself (a bond that shares a strand pair between two neighbours). These are the three places
left to derive; none is adopted.

## Above A = 16 the deficit is one constant factor (diagnostic)

`uniform_scale_diagnostic.py` asks what single factor on the strong part AME would want (a
measurement of the target, not a fit that enters anything). Per band: A ≤ 16 wants 0.955,
17–56 wants 1.25, 57–150 wants 1.29, and A > 150 wants 1.305. Above A = 16 the shortfall is
therefore close to one constant factor of about 1.29 on the whole strong part, which is what a
missing factor in the bond weight `b_pair` would look like. The light band is a separate
problem (it is overbound and wants less). Matching 1.29 to a nearby constant would be
numerology and is not done here; the bond weight's open piece is the Peter–Weyl shell weight
`q^{2−k}` in `q·M₁(q⁻¹)` (2026-12-02 review P3), which has no derivation on record.

## Target 1: the shell factor in the bond weight (coordinator 2026-12-04)

**Literature and corpus.** `prop:spectral-loop-current-scale-bridge` derives the shell sum
`S₂(x) = Σ_{k≥1} k² x^{k−1} = (1+x)/(1−x)³` exactly (vacuum mode drops out, linear ladder,
geometric weights `x^{k−1}`), and lists three geometric candidates: `M₁(q⁻¹)`, `q·M₁(q⁻¹)` and
`M₁(q⁻²)`. The Peter–Weyl reading (`k² = dim` of the spin-`j` block of `L²(SU(2))`) is the
2026-12-02 review's P3. The weight `x = q⁻¹` and the prefactor `q` have no derivation on record.

**How the production factor was chosen.** `QOU/Nuclear/TetrahedronPlaquetteAndSpectralBindingBridge.lean`
§3 encloses the deuteron prediction over AME for two of the candidates: `q·M₁(q⁻¹)·b₁(²H)` gives
1.007–1.009 and `M₁(q⁻¹)·b₁(²H)` gives 0.907–0.909. Production uses `q·M₁`, the one that lands
on ²H. Between candidates that differ by the factor `q`, that is a selection against a measured
value (the deuteron), not a derivation. I flag it; I do not change it.

**Consequence for the 1.29.** The bond weight is effectively normalised on the two-body system.
Above A = 16 the strong part is short by a near-constant 1.25–1.31. So the bulk is missing
binding beyond a ²H-normalised pairwise bond, which is the corpus's open extensive (super-pairwise)
term (`qou-brng`; AGENTS.md "extensive-term frontier"). It is not a shell-weight effect: the
recorded candidates move the bond by `q` (1.11) or by a factor of about 8 (`M₁(q⁻²)`), and any
alternative chosen because it gives 1.29 would be a fit.

**Status.** Scope-(a) negative for "the shell factor closes the bulk deficit". The derivable
question that remains is the weight `x = q⁻¹` and the prefactor from first principles; until then
the bond scale should be labelled as deuteron-selected wherever it is quoted.
