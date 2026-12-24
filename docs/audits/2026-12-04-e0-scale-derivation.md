# E₀ energy scale: inventory, literature, tests, and the one choice it needs (2026-12-04)

Issue #11264. Beans `qou-b7w0`, `qou-y3bm`, `qou-91w7`. Preregistration (committed before any run):
[`2026-12-04-e0-scale-preregistration.md`](2026-12-04-e0-scale-preregistration.md), commit `825802253`.
Probe: `computations/qbeta/e0_scale_readings_probe.py`. Lean:
`QOU/Transcendental/Observations/E0PlanckReading.lean`. Builds on the red team (PR #11213:
`E0ScaleChart.lean`, `2026-12-04-gg-gap-e0.md`) and the Markov-lens probes (PR #11253).

## Result

**E₀ is not derivable within the axioms, and the reason is now stated as one missing choice.**
CAL-1 fixes a unit only once the electron's categorical weight `e_E` is fixed (`E0ScaleChart.rescale`).
E₀ = m_e/(q(q−1)) is that unit exactly when `e_E = q(q−1)`. No pipeline supplies that weight
(PR #11213), and neither reading tested here forces it:

| test | prediction | outcome | label |
|---|---|---|---|
| T1a: is `m_e c_q² ℏ_q` an energy, if the constants carry their named dimensions? | no | no: `M² L⁴ T⁻³` | Negative, scope (b) relative to the assignment |
| T1b: is `t_P = 1/ℏ_q` a time? | no | no: `M⁻¹ L⁻² T` | same |
| T1c: do the corpus' two Planck times agree? | no | no: `q/(q−1) = 10.093` vs `√q (q−1) = 0.1159` at q₀ | Negative, scope (b) on 1 < q < 3/2 |
| T1d: energies `m_e c^a ℏ^b G^c` | only `m_e c²` | only `m_e c_q² = 42.248` MeV | Derived (dimensional analysis) |
| T2: convergent single-channel resolvents equal to `1/(q(q−1))` | exactly one | exactly one: eigenvalue `q⁻¹` of `σ⁻¹`, powers `k ≥ 2` | Reading |
| T3: first-order electron weights other than `q(q−1)` within 1 % of E₀ | none | none (`ℏ_q` +23.2 %, `q−1` +11.0 %, `h` −41.6 %) | Negative, scope (a) |

So the "q-Planck" wording does not derive E₀: in dimensional terms the only energy linear in m_e
is `m_e c_q²`, and the extra factor `ℏ_q` is unforced. The `t_P` it divides by is the
information-theory Planck time `q/(q−1)`; the corpus' own gravitational Planck triple gives a
different `t_P` (about 87 times smaller at q₀).

The resolvent reading is the one positive structural match: E₀/m_e = Σ_{k≥2} q^{−k} is the
`q⁻¹`-eigenvalue channel of `σ⁻¹` summed over exactly the powers the Hecke relation rewrites, and
no other convergent single channel gives that function (`other_channels_differ`). It is a Reading:
nothing in the axioms says the electron mass is the weight of one rewritten word.

## Where physical scales enter the compute

| # | scale | where | status |
|---|---|---|---|
| 1 | `m_e` (MeV unit) | `qou_substrate.constants.M_E_MEV_STR` | CAL-1, calibration |
| 2 | `E₀ = m_e/(q(q−1))` | `rem:energy-scale-planck`, `qbeta_e0` | **one unforced choice: `e_E = q(q−1)`** (this audit) |
| 3 | tower factor `1/(1−ℏ_q²)` | `qbeta_e0.TOWER_FACTOR_DOC` | ruled, not derived (`qou-y3bm`; owner 2026-12-03) |
| 4 | log unit `m_e/(−ln τ_e)` | `cal1_unique`, 9-strand Q_β | Derived from additivity + CAL-1, given the electron word; proved ≠ E₀ (PR #11213) |
| 5 | `Λ = 8 G_q m_e` (C9-Λ / Weyl-balanced row) | `WeylBalancedFiniteQDilogScale` | Selected (red team E item 18) |
| 6 | binding unit = measured `Q_β(n)` | colour-fidelity row | CAL-2 modulus used as input; circular with the scored Q_β row |
| 7 | `Q_β = |ε|·E₀` | C3 `DecayEnergyScale` | class field is the conclusion; E₀ free (red team E item 9) |

Items 2, 3, 5 and 7 each carry a choice the axioms do not make. Items 2 and 4 are two per-nat units
for the same kind of quantity, proved different functions of q.

## Literature (read first)

- **Chamseddine, Connes, Marcolli 2007** (`chamseddine-connes-marcolli-2007`, held as
  `library/arxiv-hep-th-0610241v1`). The spectral action `Tr f(D/Λ)` has "Λ fixes the energy scale"
  (§1), and Λ is taken as "the energy scale of the meeting point of the electroweak and strong
  couplings" (§4.7): the most developed dimensionless-algebra-to-physics framework takes its one
  scale from data.
- **Buckingham 1914**, Phys. Rev. 4, 345 (doi:10.1103/PhysRev.4.345; not held): a system with
  one dimensionful input fixes one unit; the rest are pure numbers. T1d is this theorem.
- **Coleman–Weinberg 1973**, Phys. Rev. D 7, 1888 (not held): dimensional transmutation trades a
  dimensionless coupling for a scale, but a renormalisation point is still an input.
- **Doplicher–Roberts 1990**, Comm. Math. Phys. 131, 51 (not held; the held key `doplicher-roberts1989` is their Invent. Math. 98 duality paper): the
  superselection category reconstructs a compact gauge group; it carries no energy scale.

None of these derives a unit from a dimensionless algebra. Every one takes exactly one scale from
outside. That is the expected shape here too.

## Proposed ruling (needs the owner)

Name the choice: **U-1, the electron weight `e_E = q(q−1)`**, equivalently "E₀ is the CAL-1 unit
of the chart in which one rewritten Hecke word weighs m_e". Label it a Reading, not Derived and not
a fourth measured calibration (no measured value enters it).

Demotions this implies (content changes, not made here):

1. `rem:energy-scale-planck`: the "Physical meaning" and "Planck units" sections become a Reading
   and say that the dimension-consistent energy is `m_e c_q²`; mention the two Planck times.
2. Every scorecard row scaled by E₀ (Q_β, binding with `E₀_tower`) carries "in the U-1 convention".
3. C3 `DecayEnergyScale` keeps E₀ as an explicit parameter; no row cites it as Derived.
4. The two per-nat units (items 2 and 4) need one owner choice (already raised by the red team).

## Not done

No content block or number was changed. The tower factor (`qou-y3bm`) is untouched.
