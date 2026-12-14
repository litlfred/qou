# The nuclear length: one datum, no tower length, and a Planck-step candidate (2026-12-07)

**Gap:** structural gap 3 of the 2026-12-07 structural-gap audit ("the nuclear model has no length of its own; m_π is a third scale nothing ties to q₀"), with gap 6 (one binding row reads three densities).
**Scope:** (b) for the Lean statements, (a) for the comparison. Nothing is wired, no number in the paper moves, no Conditional row is added, no N-table row changes.
**Lean:** [`QOU/Nuclear/NuclearLengthReduction.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearLengthReduction.lean), ring-first, no measured value.
**Probe:** `computations/probes/nuclear_length_from_q0/probe.py` (exact rational arithmetic). **Not blind:** the Planck-step reading in §4 was found after looking at the measured masses.

## Literature and corpus first

- Yukawa 1935: the range of the nuclear force is the pion Compton length λ̄_π = ħc/m_π. Chiral perturbation theory (Gell-Mann–Oakes–Renner): m_π² ∝ (m_u + m_d)·|⟨q̄q⟩|/f_π², so in the Standard Model m_π is not fixed by m_N or m_e. No held paper gives m_N/m_π as a function of a deformation parameter.
- Corpus: `knots-particles-confinement/meson-scale-independence-calibration.md` and `pion-mass-hyperbolic-threshold.md` (the pion word σ₀² closes to the Hopf link, Vol = 0, so the volume route cannot set m_π: this is why m_π is CAL-3); `def:discrete-planck-step`, t_P(q) = 1/ħ_q; `conj:one-nuclear-density` and `OneDensityThreeReadings.lean`; audits `2026-12-07-one-density-three-radii.md`, `2026-12-07-units-analysis-folding-and-groebner.md`, `2026-12-07-proton-identity-vs-ruled-tower.md` (`mass_ratio_le`), `2026-12-06-bond-length-*` (d = (3/2)λ̄_π is asserted, the half-amplitude reading is a recorded selection hazard).

## 1. The nuclear model has exactly one length (proved, `one_length_ruled`, `strong_ratio_scale_free`)

The ruled lengths are the FCC spacing d = (3/2)ℓ and the strand-pair range a = ℓ/2, with ℓ = λ̄_π. So 3a = d at every scale: the strong part reads lengths only through a/d = 1/3 and carries no length (this is the units report's k = 0). The core radius c_fcc·ℓ·A^{1/3} is the FCC Wigner–Seitz radius of spacing d, and the Coulomb c = q₀² is a pure number times ℓ. **Every nuclear length is a fixed multiple of ℓ.** Gap 3 is therefore exactly one dimensionless datum, ℓ·m_e/ħc (equivalently m_π/m_e = 273.13), and gap 6 is the separate question of which pure multiple each term reads.

## 2. The ruled mass tower cannot supply it (proved, `tower_compton_lower_bound`)

From `ProtonTowerBound.mass_ratio_le`, every rest mass of the ruled tower satisfies m·q²(q² − 1) ≤ m_e·B(q), B(q) = ([2]² − 1)(q⁴ + 1). So its reduced Compton length obeys ħc·q²(q² − 1) ≤ ℓ·m_e·B(q), for every word, truncation and colour data, at every q > 1.

At the proton pin (comparison only): m ≤ 26.81 m_e, so every tower length is ≥ 14.41 fm, against the nuclear spacing d = 2.12 fm and λ̄_π = 1.41 fm. **No word of the ruled tower has a nuclear Compton length.** Together with the volume obstruction (Vol(Hopf) = 0), the two mass routes the corpus has both fail to set ℓ from (m_e, q₀).

## 3. What remains: the one q₀-tied hadronic length

The only hadronic length the corpus ties to q₀ is the proton's, λ̄_p = λ̄_e/I(q₀) through the identity m_p = m_e·I(q). (That the identity is not a tower mass is gap 2, handled separately.) So ℓ can be tied to q₀ only as λ̄_p times a pure number, and that number has to come from structure, not from a fit.

## 4. Candidate: the spacing is one discrete Planck step of proton lengths (conjecture, no instance)

`PlanckStepNuclearLength`: d·m_p·ħ_q = ħc, i.e. **d = t_P(q₀)·λ̄_p**. With the ruled d = (3/2)λ̄_π this is equivalent (proved, `pion_mass`) to

  2·m_π = 3·ħ_q·m_p.

Comparison (probe):

| reading | value | vs measured |
|---|---|---|
| d = λ̄_p/ħ_q | 2.12258 fm | (3/2)λ̄_{π±} = 2.12073 fm, +0.087 % |
| m_π = (3/2)ħ_q m_p | 139.448 MeV | m_{π±} = 139.570 MeV, −0.087 % |
| with the nucleon mean m_N | 139.545 MeV | −0.019 % |

**Selection hazard, stated plainly.** I looked at m_N/m_π before writing this reading. Look-elsewhere count in the probe: 480 readings (10 simple q-quantities such as 1/ħ_q, 1/ħ_q², [2]/ħ_q, q/ħ_q; 8 small rational coefficients; p, n or mean nucleon; π± or π⁰). Within 10⁻³ there are exactly 3 hits, all the same reading (1/ħ_q, 3/2, π±) with the three nucleon choices. At this density the chance of one stray hit within 10⁻³ is of order 0.1 to 0.3, so the match is suggestive, not evidence. The 0.087 % miss at the proton pin is far outside the precision goal, so it is at best a leading-order relation.

What it would buy, if derived: CAL-3 leaves the nuclear model (all lengths become λ̄_e times a function of q₀), and m_π/m_e = (3/2)ħ_q·I(q₀) has a simple pole at q = 1, the order the ruled tower allows (`no_double_pole`), not the identity's double pole. What it would need: a reason in the corpus why the spacing is one Planck step of the proton's Compton length (for instance, a nucleon's Reeb step measured in its own Compton length), and an independent test the reading was not fitted to.

## 5. Gap 6, the three densities

Nothing new is decided here. The owner rulings stand (00:50Z: derive one shared density; 02:12Z: one-density column). §1 reduces gap 6 to three pure numbers (q₀², 1, c_fcc) on one length; the one-density probe already showed that unifying them at the mirror-preferred density raises E_C by about 40 % and exposes the strong shortfall. A Planck-step length would not change that, because it moves ℓ by 0.09 %.

## 6. Status

- Proved: one length (§1), no tower nuclear length (§2), the Planck-step reading implies 2m_π = 3ħ_q m_p (§4).
- Conjecture, no instance: `PlanckStepNuclearLength`.
- Open: a derivation of the Planck-step reading; the shared density coefficient (gap 6).

## 7. Preregistered test of the Planck-step reading (owner card 17:10:51Z)

Preregistration [`PREREGISTRATION.md`](../../computations/probes/nuclear_length_from_q0/PREREGISTRATION.md), committed alone before the test code (`b6fd6729e`). Code `t2_grid.py`, output `t2.out.txt`.

- **D1 (corpus).** No block, Lean file or audit states that a lattice spacing is a Planck step times a Compton length, or that m_π is ħ_q times a baryon mass. The nearest items are `def:discrete-planck-step` (t_P = 1/ħ_q) and the Reeb-thermal audit's t_P(q₀) ≈ 10.09, neither about nuclei. As predicted: no corpus derivation.
- **T1 (exactness): fails, as predicted.** (3/2)ħ_q m_p − m_π± = −0.122 MeV, 678σ. The reading is at most a leading-order relation.
- **T2 (look-elsewhere, 4002 distinct readings c·q^j ħ_q^k [n]^l): the prediction of at least 3 other hits failed; there are 2.** Within the reading's own miss (8.7·10⁻⁴) of m_p/m_π± lie (3/5)·q/ħ_q at **1.5·10⁻⁴**, six times closer than the reading, and (5/2)·q⁻²/(ħ_q[3]_q) at 8.7·10⁻⁴. The reading under test sits at 8.75·10⁻⁴. So the match is not special: a grid of this size holds a closer reading with no structural motivation.
- **T3 (scored rows, analytic).** The reading lengthens every nuclear length by 0.087 %, so it moves a 1/R term by −0.087 % and a 1/R² term by −0.17 %, below 0.1 point on every headline. The scored rows cannot test it.

**Verdict.** The Planck-step reading has no corpus derivation, is not exact, and is not distinguished from look-alikes on a modest grid. It stays a conjecture with no instance (`PlanckStepNuclearLength`) and a recorded selection hazard. What is proved stands: one nuclear length (§1) and no tower nuclear length (§2). The nuclear length is recorded on the N-table as **N47** (N46 is taken by the polynomial-growth row of PR #13006).

## 8. Which network the aether is, and its shunt (owner "Go" 17:43:34Z)

Preregistration [`PREREGISTRATION_AETHER_SHUNT.md`](../../computations/probes/nuclear_length_from_q0/PREREGISTRATION_AETHER_SHUNT.md), committed alone first (`3ffb1e3e8`). Code `aether_shunt.py`, output `aether_shunt.out.txt`.

**Corpus first.** The corpus defines the aether as a categorical object A with parameter q (`def:aether-parameter`). No block identifies it with a graph. The two networks the corpus does carry are the colour ladder (the A_∞ fusion graph of U_q(sl₂): sites are colour levels; `colour-ladder-massive-kenyon-chain`, Lean `MassiveKenyonChain`) and the nucleon FCC lattice of the binding pipeline.

**Lean (proved, ring-first):** `shunt_iff_decay`: on a chain with unit hops, the geometric profile tⁿ solves the source-free equation iff m² = t + t⁻¹ − 2. So a shunt and a decay per hop fix each other. `sl3_shunt`: [3]_q − 3 = (q − q⁻¹)².

| reading | result | prediction |
|---|---|---|
| R1 colour ladder, hop = colour level, t = q | m² = [2] − 2 = (q−1)²/q = 0.01090, derived | held: consistent, carries no length |
| R2 nucleon lattice with t = q per spacing | range 1/ln q₀ = 9.58 spacings, against the ruled 1/3 (×28.75) | held: fails |
| R3 nucleon spacing = n colour levels | n = 3/ln q₀ = 28.752, 0.248 from an integer | held: not an integer |
| R4 sl₃ fusion graph | m² = (q − q⁻¹)² = 0.0437, an identity | held: no length |

**Verdict.** The corpus answer to "which network" is the colour ladder, and its shunt is derived: m² = [2]_q − 2. That network's hop is a colour level, not a distance, so it carries no length, as the quantum-pressure thread said. Reading the aether as the nucleon lattice does not work with the ruled bond range: one nucleon spacing would have to be 28.75 colour levels, which is not a whole number. A nucleon-lattice shunt would be 2cosh 3 − 2 = 18.1, where e³ comes from the ruled range and not from q. So the aether network does not supply the nuclear length either, and gap 3 stays the one datum of §1 (N47).
