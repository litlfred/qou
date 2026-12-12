# Reduced mass as a Kron reduction (series conductance)

## Literature first
- Landau–Lifshitz, *Mechanics* §13: classical reduction of the two-body problem to a
  one-body problem of mass μ = m₁m₂/(m₁+m₂) (added as `landau1976mechanics`; §13 "Reduced mass" recalled from memory, not re-checked).
- Force–current / mobility analogy (Firestone 1933, J. Acoust. Soc. Am. 4, 249–267; citation checked against Wikipedia's *Mobility analogy*, not the paper): a mass is a grounded capacitance. This is a different identification from the one here (masses as edge weights between non-ground nodes), so it is context, not support.
- No quantum-group / Hecke relative-coordinate reduction was searched for beyond the corpus.

## Result (Lean, `QOU/Observations/ReducedMassFromNetwork.lean`, lean-direct exit 0, no sorry)
- `series_conductance`: eliminating the middle node of the path network `A–M–B` with edge
  weights m₁, m₂ (repo's `elim_star_center`, i.e. Kron/star–mesh) gives conductance m₁m₂/(m₁+m₂).
- `dirichlet_split`: m₁a²+m₂b² = μ(a+b)² + (m₁+m₂)(…)², the centre-of-mass/relative split.
- `inv_mu`: 1/μ = 1/m₁ + 1/m₂.
- `parallel_sum`: the series law holds in any division ring, so it needs no commutativity.
  Consequence at q ≠ 1: if the weights are q-dependent (even non-commuting), the law is
  unchanged; q changes only what m₁, m₂ are, not how they combine.
- `InertiaIsEdgeWeight` (Conditional class, no instance): the premise that a strand-pair's
  kinetic form is the Dirichlet energy with inertias as edge weights.

## What is still not derived
- That inertia IS an edge weight (the class above), and the values m_e, m_p, m_d.
- Nothing here derives the hydrogen kinetic form from a braid; it moves the premise from
  "two-body quadratic form" to "inertia is a conductance of the strand network".
- Negative / not done: no q-deformed (non-series) correction was found; not searched
  beyond the division-ring argument.

Classical-formula remark owed (owner rule 2026-12-03): reduced mass recovered as series
conductance should be highlighted in the relevant chapter intro; not yet added.

## Does the corpus already identify mass with a conductance? (justifying `InertiaIsEdgeWeight`)
Searched `folio/quantum-observable-universe/**/*.md` for mass/inertia near conductance/edge weight.
- `braids-and-knots/colour-ladder-massive-kenyon-chain.md` items 5-6: the ladder mass m² = 2t² is the
  conductance from the middle row to the grounded rows, and "the mass is always supplied by the ground".
  So the corpus does identify a (mass-gap) mass with a conductance, but to ground, for the colour ladder,
  not the inertia of a strand pair. Same pattern, different quantity: scope-(a) support at most.
- `fluid-dynamics/aether-shunt-forced.md` repeats that identification and says it fixes no spatial network.
- Not found: any block tying E0, dispersion per braid operation or HookSumElasticity to inertia as an edge
  weight (path 1-3 grep only; the KG corpus_search tool and beans were not searched). So the premise remains unjustified.

## QA run
- lean-direct exit 0 on the new Lean file; KG JSON-LD check PASS (1 new node committed).
- `run-validate` could not complete: `folio/schema/references.ts` fails to parse on main itself (5 reference
  files not listed in ORDER: biedenharn1953, born1978, difrancesco-golinelli-guitter1997, elliott1953,
  kauffman-lins1994). Not caused by this PR; not fixed here. Render-QA and qa-sweep were not run.

## Where inertia comes from: effective mass on the strand chain (owner question 2026-12-12)
Classical origins: Newton's second law as definition; Mach's relational inertia; the Lagrangian kinetic term;
effective mass as inverse band curvature, 1/m* = d²E/dp²; inductance as inertia (LC analogue); field origin
(electromagnetic self-energy, Higgs). QOU counterpart tested here: band curvature on the strand chain.

Result (`QOU/Observations/EffectiveMassFromChain.lean`, lean-direct exit 0, no sorry; probe in `probes/reduced_mass/`):
- chain ω² = g + (2 − 2cosθ) with g = [2]_q − 2 = (q^½ − q^−½)² the conductance to ground;
  m* = (ω'')⁻¹ = ω₀ = √g, so inertia is a property of the chain: the square root of its ground conductance.
- Conditional input: the small-angle step s = 2 − 2cosθ ≈ θ² is not formalised in Lean.
- Negative for the earlier premise: this makes the mass √g, NOT an edge weight. The series law proved earlier then
  applies to the masses (1/μ = 1/ω₁ + 1/ω₂, `reduced_of_chain`), not to the ground conductances
  (`mu_sq_ne_series_g`). So `InertiaIsEdgeWeight` is not derived: the dispersion route replaces it by
  "mass = √(ground conductance)" and the reduced-mass law then needs the masses as edge weights between the
  two strands, which nothing here supplies.
- The gap g equals the magnon gap W = (q−1)²/q of the electron-mass-origin note (same expression); that note already
  records that inertial mass has no independent definition (bean qou-2k68) and that L·W = 1/(2q²) is a requirement, not a derivation.
- Probe: preregistered threshold 1e-40 relative was missed by finite-difference error (see PREREGISTRATION.md Outcome); exact result is the Lean one.

## Spinning-body picture and q-momentum (owner 2026-12-12)
Corpus-grep found (after I had built the chain test, so the corpus-first rule was not followed): `climax-volume-mass/q-momentum.md`
(p_q = sum [eps_j]_q, which equals the exponent sum, an integer), `q-energy.md` (rotational J_q² ħ_q + translational
p_q² ħ_q /(2[n]_q) + rest action), `q-angular-momentum*.md` (U_q(sl2) Casimir), and
`kinematic-inertia-dispersion-equivalence.md` (inertia := ∂²E/∂v² at rest, already stated; equivalence with holonomy mass
only conditional). So "inertia as inverse curvature" and a q-momentum already exist; the corpus inertia for translation
is m_n = [n]_q/ħ_q (read off the q-energy term).
Preregistered test (`probes/reduced_mass/PREREGISTRATION_q_momentum.md`, all held to 1e-48):
- m_1 · m*_chain = √q: the q-energy inertia diverges as q→1 (m_1 = q/(q−1)) while the chain mass √g→0.
  Opposite q→1 limits, so the two inertias are different objects, not one.
- Not additive: m_{n1+n2} − m_{n1} − m_{n2} = D, with D(1,1) = q−1 (0.10998 at q0). The centre-of-mass split behind the
  series law needs M = m1+m2; with the corpus inertia the composite differs by D, so the reduced-mass derivation here does
  not apply to it unchanged. At q = 1 it does (D→0).
- Not tested (no corpus definition): an angular velocity ω or moment of inertia I = L/ω for the network; inductance as
  flux/current with flux = chiral holonomy; whether p_q gives L·W = 1/(2q²). p_q is an integer exponent sum, so a dispersion
  E(p_q) has no continuous momentum to differentiate against; the corpus uses a velocity jet instead.
- Chiral holonomy note (`/mnt/project-files/chiral-holonomy/findings.md`): ground nuclear blocks carry no chiral holonomy
  energy (holonomies are roots of unity); chiral energy appears in higher isospin blocks only.
Verdict: gyroscopic inertia is not derived. Labels: Conditional only.

## Is the ground conductance g an integral? (owner 2026-12-12)
No: g is a finite edge sum. The chain operator is T = [2]_q·1 − A (A = nearest-neighbour adjacency, unit edges), so the row sum
at any site is g = [2]_q − (1 + 1) = diagonal minus the conductances of the two edges (equivalently the conductance from the
site to the grounded complement after Kron reduction). g = q + q⁻¹ − 2 = (q^½ − q^−½)² = 4 sinh²(ln q /2).
The integral appears for the inverse: G(x) = ∫₀^{2π} dθ/(2π) e^{iθx}/([2]_q − 2cosθ) = q^{−|x|}/(q − q⁻¹) (q > 1), poles at θ = ±i ln q.
Same object: the symbol ω²(θ) = [2]_q − 2cosθ has ω²(0) = g (the mass²), and the propagator's decay rate κ = ln q satisfies
g = 4 sinh²(κ/2), i.e. m* = 2 sinh(κ/2) (lattice Yukawa: mass ↔ inverse correlation length). Also Σ_x G(x) = Ĝ(0) = 1/g.
Checked numerically (`probes/reduced_mass/green_mass_probe.py`, 40 dps quadrature, agreement ≤ 2.2e-39, quadrature-limited):
G(0), G(1), G(3), Σ_x G·g = 1, g = 4 sinh²(ln q/2). Standard algebra; written after the run, not preregistered.

## Ring-first Green function and inertia readings (Lean, lean-direct exit 0, no sorry)
- `QOU/Observations/ChainGreenFunctionFiltered.lean` (CommRing, no field, no ordering): partial sums Σ_{k<N} ri^(1+x+2k) satisfy
  (1 − ri²)·Σ = ri^(1+x)(1 − ri^(2N)) exactly (the closed form q^(−|x|)/(q − q⁻¹) modulo the ri-adic filtration);
  the infinite chain and the periodic chain on Z/(M+2) solve (r+ri)g(x) − g(x+1) − g(x−1) = δ_x with no integral, limit or roots of
  unity. The θ-integral is the constant-term functional on z = e^{iθ}. Different strands/vertex operators = different r (different fall-off).
  Divided powers are not needed here (the exponential is the monomial z^x); the corpus's divided-powers use is Mathlib `DividedPowers` on ideals
  (BringSelbergZetaFormal); not checked beyond that grep.
- `QOU/Observations/InertiaFromQEnergy.lean`: readings m_n = [n]_q/ħ_q, I_rot = 1/(2ħ_q) off the corpus q-energy (Conditional, not derivations);
  m_2 − 2m_1 = q − 1; m_1 = 2 I_rot (same ħ_q, not independent evidence); I_rot is not extensive. Emergent inductance L_eff = γ(q)² C already
  exists (`Suq2NetworkElectrodynamics.emergentInductance`). Angular velocity and flux/current as a categorical ratio are NOT yet defined or tested.

## Ribbon definitions of angular velocity and moment of inertia (Conditional)

`QOU/Observations/RibbonInertiaDefinitions.lean` (lean-direct exit 0, no sorry, generic field).
Definitions: `omega T n = T/n` (twist per braid step, from the additive total twist of
`FramedBraidWord`), `Imom L T n = L/omega T n` (response; `L` an input such as a Casimir value).
Preregistered expectation, stated before the check: `T`, `n`, `L` add under composition, so
`omega` is a mediant and `Imom` is not additive and has no series law.
Result: confirmed. Rational witness (L,T,n) = (1,1,1)+(1,2,1): `Imom` of the composite is 4/3, the sum is 3/2,
and the reciprocal sum is 3 against 3/4. `Imom` is additive only at a common rate.
Not done: flux and current as categorical ratios, and a value of `L` from q-momentum.
Readings only; nothing here derives a mass. Series law for inertia is therefore NOT inherited from
these definitions, and stays attached to `InertiaIsEdgeWeight` (Conditional).

## Ring-first restatement (strangler)
The four division-law files are restated over a commutative ring with no division: reduced mass is `μ = m₁ m₂ s` with `s (m₁+m₂) = 1`, the defining relation is `μ (m₁+m₂) = m₁ m₂`, the series law is `μ (i₁+i₂) = 1` for inverses `i`, and the noncommutative version is over any `Ring`. `strangler-ratchet-diff.py` reports clean against main. Lean files compile lean-direct, no sorry.

## One-strand comparison: shell inertia vs chain mass (preregistered)
`probes/reduced_mass/PREREGISTRATION_shell_vs_chain.md`, `shell_vs_chain_probe.py` (mpmath, 50 dps, q0 proton pin, units m_e = 1).
Shell: m_kin = (q-1)^2 e0 with e0 = 1/(q(q-1)) gives (q-1)/q = 0.0990817. Chain: sqrt(g) = (q-1)/sqrt(q) = 0.1043881.
Prediction ratio = sqrt(q): PASS to 1e-45. So the two inertias do not agree: they differ by exactly sqrt(q), the same factor as m1 * m*_chain = sqrt(q). They would agree if the energy unit were e0 sqrt(q) rather than m_e/(q(q-1)). A relation, not a derivation; the equivalence with the holonomy mass stays Conditional.

## n strands (preregistered, n = 1..12)
`probes/reduced_mass/PREREGISTRATION_n_strand.md`, `n_strand_probe.py`, PASS to 1e-45.
(1) Under the same composition law (additive n x, or series x/n) chain/shell = sqrt(q) for every n.
(2) The corpus translational reading m_n = [n]_q/hbar_q against n times the one-strand chain mass: m_n/(n sqrt(g)) = [n]_q sqrt(q)/(n g), growing with n (96.7 at n=1 to 123.8 at n=12); and m_n - n m_1 grows (0, 0.110, 0.441, ... 33.9), so m_n is neither additive nor series.
So the sqrt(q) offset is a one-strand fact that persists under both composition laws; the [n]_q reading is a different object.

## Same comparison in u, q = u^2 (no square root; owner: "use u")
Over a commutative ring with u ui = 1 (`QOU/Observations/ShellChainInertiaU.lean`, lean-direct clean, no sorry):
shell_1 = (u^2-1) ui^2 = (u^2-1)/u^2; chain_1 = (u^2-1) ui = u - ui; chain = u * shell (so the ratio is u, `chain_eq_u_mul_shell`).
n strands: additive n*shell, n*chain; series shell/n, chain/n (n ni = 1); ratio u for every n (`additive_ratio`, `series_ratio`).
Corpus reading: m_n = [n]_q/hbar_q = u^(4-2n) (u^(4n)-1) / ((u^4-1)(u^2-1)) (not additive, not series, as before).

## Over the vacuum ring (owner: "work over vacuum ring, prove from there")
Vacuum ring = End(1_C) of a preadditive monoidal category with additive tensor, a commutative ring (`MathlibExt.endUnitCommRing`, stage T2, glossary `vacuum-ring`). `ShellChainInertiaVacuumRing.lean` instantiates the u-form at R = End(1_C): chain = u * shell and the additive and series ratios u hold for closed-diagram scalars u with an inverse ui. No square root, field or ordering; lean-direct clean, no sorry.

## Inverse audit (vacuum ring; owner: no unnecessary inversion of q or q-1)
`DivisionFreeInertiaRelations.lean` (lean-direct clean) gives the division-free forms.
| witness | file | needed? | division-free form |
|---|---|---|---|
| s (inverse of m1+m2) | ReducedMass | only to define mu | `lagrange_split`: (m1+m2)(m1 a^2+m2 b^2) = m1 m2 (a+b)^2 + (m1 a - m2 b)^2 |
| i1, i2 (inverses of m1, m2) | ReducedMass | no | series law as `mu (m1+m2) = m1 m2` |
| t (inverse of omega+omega0) | EffectiveMass | no | `omega_sq_sub`: (w - w0)(w + w0) = s |
| ri (inverse of r) | EffectiveMass g_eq | yes if g is q + 1/q - 2; no if g is the diagonal minus 2 | `ground_conductance`: q g = (q-1)^2 with q d = q^2+1 |
| c with c(2 w0) = 1 | EffectiveMass | yes: effective mass is an inverse curvature (one witness) | none |
| w (inverse of q - qi) in [n]_q | InertiaFromQEnergy | no: [n]_q is a Laurent polynomial | write [n] = sum q^(n-1-2k) |
| hi (inverse of hbar), half | InertiaFromQEnergy | hi yes: the pole at q = 1 is real (m_n diverges); half no | `mTrans_relation`: (q-1) m = q [n] |
| ni, Ti | Ribbon | no | omega n = T, Imom T = L n |
| ui | ShellChainU | one witness; qi = ui^2, so not independent | `shell_chain_relations`: u^2 shell = u^2 - 1, u chain = u^2 - 1 |
So the genuinely needed inverses are: inverse curvature (effective mass), the hbar pole, and u. The rest are notation.
