# Units and scale factors: every unit in the corpus, its source, and the factors between them (2026-12-12)

**Scope:** (a). Nothing is wired, no number in the paper moves, no Conditional row is added, no Lean class is needed because no row is wired.
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/unit_scale_factors/PREREGISTRATION.md), committed alone first (`44242436f`). **Probe:** `computations/probes/unit_scale_factors/probe.py`, output `probe.out.txt` (exact Fractions at q = 9/4 for closure, 50-digit Decimal at the proton pin; measured constants appear only in comparison lines).
**Owner question:** "which energy unit is the dimensionless temperature 0.0990 measured in?" Answer in one line: T_q = ħ_q is a pure number in step units; the kelvin value needs one number, E_step/m_e, and the corpus offers several candidates that differ by 10²; none is derived, and the diatomic route does not need it (U7).

## Literature and corpus first
SI 2019 fixes k_B, h and c, so a step-to-kelvin map needs exactly one energy per step. Corpus: `def:discrete-planck-step`, `def:quantum-temperature`, `def:boltzmann-constant`, `g-q-closed-form`, `spacetime-length-distance-layers` (three layers, two base-ring walls), audit 2026-07-11 (Planck tick is Compton, gravity is a fourth calibration), audit 2026-12-07 (nuclear length), `energy-scale-planck` (U-1). No corpus text derives an energy per step.

## 1. The units (q = q₀ proton pin, q-rational unless noted)

| quantity | step-unit value | source | fixed by |
|---|---|---|---|
| ħ_q (action, Reeb phase per iteration) | (q−1)/q = 0.0990 | `def:quantum-planck-constant` | q₀ (CAL-2) |
| c_q | 1/(q−1) = 9.09 | Lieb–Robinson, `speed-of-light-regimes-lieb-robinson` | q₀ |
| T_q, β_q, k_B | ħ_q, 1/ħ_q = t_I, 1 | `def:quantum-temperature`, `def:boltzmann-constant` | convention k_B = 1 |
| t_I (Layer I Planck time = one Reeb circuit) | q/(q−1) = 10.09 | `def:discrete-planck-step` | q₀ |
| ℓ_I (Layer I "Planck length") | 1 (a Reeb phase, not a fibre length) | same | normalisation |
| G_q | q²/(q−1)⁴ | `g-q-closed-form` (S_cell = c ħ³ is the content) | q₀; no field equation carries it |
| ℓ_G, t_G, m_G (gravitational triple) | √q, √q(q−1) = 0.116, (q−1)²/q^{3/2} | same | q₀ |
| E_G = m_G c² | q^{−3/2} | derived | q₀ |
| m_e | the mass unit of the weak chart | CAL-1 | CAL-1 |
| E = m c_q² | 82.68 m_e = 42.25 MeV for m = m_e | `cor:braid-rest-energy` | CAL-1, q₀ |
| E₀ | m_e c²ħ = m_e/(q(q−1)) = 8.19 m_e = 4.186 MeV | `energy-scale-planck`, U-1 Reading | CAL-1, q₀, one choice |
| nuclear length ℓ = λ̄_π | one length for the whole nuclear model | audit 2026-12-07 | CAL-3 (not q₀) |
| Compton length / time of m_e | (q−1)²/q = 0.0109, (q−1)³/q = 1.2e-3 | closure | CAL-1 |
| electric charge | not located in a block in this pass; the coordinator's |Q| = qħ_q² is unverified here | — | — |

## 2. Pairwise factors: derived, assumed, missing

**Derived (exact, probe U1/U2).**
- The gravitational triple closes: c = ℓ_G/t_G, ħ = E_G t_G, G(ħ/c)² = 1 (the last is equivalent to S_cell's value, it adds no constraint).
- c·ħ = 1/q, i.e. c = q⁻¹/ħ_q: the speed is the horizontal coupling q⁻¹ per iteration over the Reeb share ħ_q per iteration. Also t_I·q⁻¹ = c_q: one Reeb circuit (t_I iterations) correlates c_q fibres.
- E₀/m_e = c²ħ = 1/(q(q−1)): E₀ is the mass–energy factor c² times one ħ_q.

**Missing, and now sized.**
- **M2, the two clocks.** Layer I fails c = ℓ/t: c/(ℓ_I/t_I) = q/(q−1)² = 91.77. Layer I's ℓ_I = ħ_q t_I = 1 is a Reeb **phase**, and the spatial length of one circuit is c_q fibre spacings (identity above), so the two layers measure different quantities. Conversion between the Layer I and triple scales: ℓ_G/ℓ_I = √q, t_I/t_G = E_G/E_I = √q c² = 87.10 (exact, 50 digits). So the "two Planck times" (10.09 and 0.116) differ by √q c_q², the same c² that defines E = mc².
- **M1, the energy per step** (the owner's question). Candidates in m_e units and the implied T_q·E_step (comparison, k_B = 8.617e-11 MeV/K):

| E_step | m_e units | T_q·E_step | kelvin |
|---|---|---|---|
| m_e | 1 | 0.0506 MeV | 5.9e8 |
| m_e c² (q-Planck/inertia) | 82.68 | 4.186 MeV | 4.9e10 |
| E₀ = m_e c²ħ | 8.19 | 0.415 MeV | 4.8e9 |
| U-1 unit m_e/f (the ruled Reading) | 8.81 | 0.446 MeV | 5.2e9 |
| m_e c²ħ² | 0.812 | 0.0411 MeV | 4.8e8 |
| class unit m_e q³/[4] (backup) | 0.333 | 0.0169 MeV | 2.0e8 |
| that times c² (backup) | 27.5 | 1.393 MeV | 1.6e10 |

  **U4:** for T_q to be 300 K the unit would be 0.261 eV = 5.1e-7 m_e, which matches no candidate. So T_q is the aether's quantum temperature (10⁸ to 10¹⁰ K), not a gas temperature.
- **M4, gravity chart.** If one step mass M satisfies m_e = x M and G_q is Newton's G, then x = 4.3e-25 (step mass = 2.3e24 m_e), against E₀ ≈ 8 m_e from the weak chart. No single unit serves both. This is CAL-4, excluded by the 2026-07-11 ruling; recorded as missing, not derived.
- **M3, step length to metres.** The nuclear length is λ̄_π (CAL-3), and the audit of 2026-12-07 shows no tower length fixes it; the Compton length (q−1)²/q of m_e is a different candidate. Not derived.
- **M5, charge and α:** not derived here.

**Assumed:** k_B = 1; m_e = unit mass in the weak chart; ℓ_I = 1 normalisation; U-1 electron weight; E = m c_q².

## 3. Derivation attempts (preregistered; results)

- **Chosen route (kinematic closure).** Require c = ℓ/t, ħ = Et, E = mc² with the electron as the unit mass. This fixes E_step = κ⁻¹ m_e c_q² with κ the electron's mass in step units, and moves the whole question into κ: **the energy per step is not a new choice, it is the already-recorded U-1 choice** (under U-1, E_step = m_e/f, which equals E₀ at the u → 1 truncation). The probe cannot select κ: the candidates differ by c² = 82.7, ħ_q, 1/f, [4]/q³. No derivation of κ. Result: reduced to U-1, not derived.
- **Backup B1 (Compton clock as the step time).** t_C = 1.2e-3 matches neither t_I (ratio 1.2e-4) nor t_G (ratio 1.034e-2 = m_G): t_C = t_G only if m_e = m_G, i.e. the gravity chart again. Fails closure with Layer I (U1 fails there already).
- **Backup B2 (pion range as the step length).** Nothing in q₀ ties m_π (audit 2026-12-07); the Planck-step reading 2m_π = 3ħ_q m_p was tested there and failed T1/T2. No new content.
- **Backup B3 (U-1 unit) and B4 (whole class mass [4]/q³).** Both tabulated above; they differ by a factor 26 and are not distinguished without an electron-weight choice.
- **U6 (Reeb-step thermal energy).** From q = e^{−βε} with β = t_I: ε = ħ_q ln q = 0.01034 and ε/T_q = ln q = 0.1043, a pure number. It ties the step energy to the temperature without giving a kelvin.
- **U7 (diatomic route needs no unit).** A bond of energy D in m_e units has Boltzmann weight set by k T/D. Laboratory T is a state variable, not T_q, so the unit never enters; a kelvin value of E_step is only needed to quote T_q itself.

## 4. What this means for the open threads
- The sentence "the same unresolved choice as for E₀" is correct, and sharper: it is U-1's choice of how much of the electron's class mass is m_e, times c².
- Do not read T_q = 0.099 as a gas temperature (U4). The diatomic thread can proceed with kT in m_e units from SI and no step unit.
- Missing factors worth a derivation attempt next: M2 (a rule that identifies the circuit phase with c_q fibres would unify the two clocks), and κ.

Nothing here is Derived. All new identities are exact rational-function facts about the corpus's own primitives.

## 5. Addendum: unifying the two Planck clocks (owner "go", 14:17Z)
Preregistration [`PREREGISTRATION_CLOCKS.md`](../../computations/probes/unit_scale_factors/PREREGISTRATION_CLOCKS.md), committed alone first; not blind (the algebra preceded the probe). Corpus grep for a circuit duration q^(3/2) or a Layer I/triple dilation: none (D1).

- **C1 (holds, exact at q = 9/4 and to 50 digits).** Close Layer I by c: ℓ_I' = c t_I = q/(q−1)². Then both layers satisfy c = ℓ/t and differ by **one dilation** λ = t_G/t_I = ℓ_G/ℓ_I' = (q−1)²/√q = 0.01148 = q·m_G, with c fixed. Equivalent form: one Reeb circuit lasts T_c = t_G/ħ_q = q^{3/2} = 1/E_G triple-time units, i.e. E_G·T_c = 1 (one unit of phase per circuit, ħ_q per iteration).
- **C2 (as predicted, negative for derivation).** λ = q·m_G needs m_G, which is the gravity-chart content S_cell = cħ³. So the unification is **equivalent to the existing S_cell value**; it derives no new constraint and no independent value of λ from (ħ_q, c_q, q) alone. Conditional on G_q, which the paper does not tie to Newton's G.
- **C3.** No braid or strand count enters either clock, so the all-strands rule is not engaged.

Net: the two clocks are one clock up to a dilation λ that only the gravity sector fixes. Without G (CAL-4) they stay two independent normalisations; the weak chart (m_e, q₀) uses Layer I (t_I, E₀ = m_e c²ħ) and never needs the triple.

**Backups, results.** B1 Compton clock: t_C/t_G = m_G, so it coincides with the triple only if m_e = m_G (gravity chart). B2 pion range: no new content (2026-12-07). B3 U-1 and B4 class unit: tabulated in section 2, not distinguished. **Charge unit:** a grep of the folio finds no block defining a charge unit as qħ_q², so it stays unchecked and missing. **Step length in metres:** candidates are ℓ_G, the Compton length (q−1)²/q of m_e in step units, and λ̄_π (CAL-3); none is selected by q₀ (section 2, M3).

## 6. Owner choice A, and the gravity vertex test (14:21Z to 14:30Z)
**Lean.** [`QOU/Units/ClockAlignment.lean`](../../folio/quantum-observable-universe/lean/QOU/Units/ClockAlignment.lean): Layer I is the base, the triple follows by one dilation, ring-first over a commutative ring with q·qi = 1, no measured value. Lean-direct (`-DautoImplicit=false -s 65536`) exit 0, no `sorry`, axioms only propext, Classical.choice, Quot.sound. Theorems: `eta_eq`, `scell_reduction`, `scell_value`, `gravity_length_sq` (ℓ_G² = q), `dilation` (λ·t_I = t_G), `circuit_time` (t_G = ħ·(q·ℓ_G)). Class `GravitySectorValue` has **no instance** (Conditional). Nothing wired.

**Gravity vertex test.** Preregistration [`PREREGISTRATION_GRAVITY.md`](../../computations/probes/unit_scale_factors/PREREGISTRATION_GRAVITY.md), committed alone first; not blind. Corpus first: the forces catalogue (PR 13815, §0b) lists gravity as a gap with no vertex operator; `gravitational-constant-properties` derives S_cell = η_q ħ²/(1−ħ²) from the area ansatz η ħ^{2k}, which is stated as not derived.
- **G1 (holds, exact at two q).** η_q = (1−ħ²)/q, so the level sum cancels and **S_cell = ħ_q²/q**, equivalently ℓ_G² = q and G_q = q c³/ħ_q. The entire gravity value, and so λ, is one statement: ℓ_G² = 1/(one horizontal link weight q⁻¹).
- **G2 (Reading, not derived).** S_cell = two Reeb vertices (ħ_q each) times one horizontal link (q⁻¹). That is a one-exchange diagram, and it recasts the area ansatz "ħ^{2k} per level" as two vertices per level. The corpus has no statement that a Reeb vertex carries ħ_q or that a level carries two. Free choices: vertex count 2 and link count 1.
- **G3 (recorded, not used).** With e = −q⁻¹ the antisymmetric Hecke eigenvalue, S_cell = −e(1+e)², a cubic in e. Selection hazard high: every rational function of q is a polynomial in e.
- **G4 (all strands).** Neither the area ansatz nor the reduction depends on the strand count. A vertex trace on the 3-strand γγ words could change the count, but it would be a new choice. Not computed.

**Verdict (scope a).** The vertex-operator picture does not fix λ: the corpus has no gravity vertex word, and the best reading, two Reeb vertices and one link, restates the area ansatz instead of deriving it. Next derivation target: show a vertex word's trace weight is ħ_q², which needs the gravity row of the forces catalogue (`qou-sof5`).

## 7. Markov-trace test of S_cell (T1-T4, scope (a))

Preregistration: `computations/probes/unit_scale_factors/PREREGISTRATION_TRACE.md`; probe `trace_probe.py`, output `trace_probe.out.txt` (exact Fractions, q = 9/4 and 7/3). H_3(q) 2-dim irrep with sigma1 = diag(q, -1/q) and sigma2 = qP - (1/q)(1-P), P entry a = q^2/(q^2+1)^2 (braid relation verified exactly).

- T1 holds: tr(sigma1 sigma2) = z_D^2 with y_(111) = 0 (convention D, reading 3).
- T2 negative: no named vertex word (sigma, sigma^2, sigma^4, sigma1 sigma2, sigma1 sigma2^-1, its square, sigma^-1) has trace hbar^2/q. Closest: tr(sigma1 sigma2^-1) = y_(21) = 1296/9409 vs S = 100/729 at q = 9/4, ratio 1.0041. Not equal; recorded as a near miss with no derivation behind it (selection hazard).
- T3 negative: 160 reduced words of length <= 4, 0 hits at both q.
- T4: S = -e(1+e)^2 (e = -1/q) equals the sign-character value, not the Markov trace. The Markov trace of that element differs.
Verdict: the convention-D Markov trace does not single out S_cell. Value stays a Conditional class (GravitySectorValue, no instance).

## 8. All-strands rerun and the mass-pair test (A1-A3, scope (a))

Preregistration: `PREREGISTRATION_ALLSTRANDS.md`. Probes: `allstrands_probe.py` (exact Fractions, q = 9/4 and 7/3) and `masspair_probe.py` (mpmath at the proton pin). Strand counts: the clocks and the unit table carry none; section 7 used 3 strands; this section uses 3 and 6 (A = 1, 2).

Setup. The 2-row irreps of H_n(q) are built in seminormal form for all of (6), (5,1), (4,2), (3,3), with braid, Hecke and far-commutation relations checked exactly. Convention D weights y_(n-k,k) = [n-2k+1]_q / d^n (d = q + 1/q) reproduce the n = 3 weights of section 7 and satisfy sum f y = 1 and the Markov property tr(w sigma_5) = z tr(w) at n = 6.

- A1 negative: 8200 freely-reduced words of length <= 4 on sigma_1..sigma_5^(+-1) at n = 6 (and 160 at n = 3): 0 hits against S, S/2, 2S, h^2, h^2/q, |Q|/q^2, at both q.
- A2 confirmed: traces of two-body words equal the one-body values. tr(sigma_1 sigma_2^-1) = tr(sigma_3 sigma_4^-1) = tr(sigma_1 sigma_4^-1) = y_(21)-type value (1296/9409 at q = 9/4), and the inter-nucleon tr(sigma_3) = z. No new weight appears at 6 strands. The near miss of section 7 (ratio 1.0041) persists unchanged and stays unexplained.
- A3 negative: with alpha_G = (m/m_P)^2 (CODATA 2022, comparison only) and S = (q-1)^2/q^3 at the proton pin (0.0088445), N = ln alpha_G / ln S is 21.80 (electron), 18.62 (proton), 18.62 (neutron). None is an integer, and the electron and nucleon exponents differ by 3.18, so no common power of S gives the three couplings. Neutrino: no numeric mass row in the corpus, not tested.
- Reeb pressure at sigma^2 (diatomic thread): h^2 = |Q(q^2)|, while S = |Q(q)|/q^2; h^2/S = q(q+1)^2, not a power of q. No hit in the word search either.

Verdict: S_cell is not singled out by the Markov trace on 3 or 6 strands, and a pair-power law for the gravitational couplings is not supported. The class GravitySectorValue stays without an instance.

## 9. Wake free length versus the unit table (M1, M3, U-1)

Source: PR 13929 (`2026-12-12-wake-dual-of-dispersion.md`): the wake shape is mass-free and fixed by U/c; the scale is one free length l = hbar_q/(2 kappa c_q), with kappa the edge/step weight; b = (1/2) lambda_j^2 is the relational Rayleigh-quotient square (Conditional premise P2', single weight family). Probe `wake_length_probe.py` (mpmath, proton pin; scope (a), Conditional; no measured value).

- Same datum as M1, not a new one. l depends on kappa alone and l is the reduced Compton length of the step mass up to the pure number 1/2, so kappa is exactly the U-1 step energy choice (candidates differ by c^2, hbar_q, 1/f): l = 0.00545 (kappa = m_e), 6.65e-4 (E_0/m_e), 6.19e-4 (U-1 unit m_e/f), 6.59e-5 (c^2), 0.0164 (class unit q^3/[4]), in step units.
- M3 follows from M1 here. Because hbar_q and c_q are fixed numbers in the q-units, a step energy fixes a Compton-type step length, so M1 and M3 are one choice under this reading (the metre value of the q-length unit remains the separate chart factor of section 2).
- No candidate lands on a corpus length. The kappa needed for l to equal l_I = 1, l_I' = q/(q-1)^2, l_G = sqrt(q) or hbar_q is 0.00545, 5.94e-5, 0.00517, 0.0550 (m_e units), none within a simple factor of any of the five candidates (smallest ratios 6.3e-4 to 0.17, none near 1). Negative; the wake does not select kappa.
- So the wake neither removes nor adds a free unit: its scale is the U-1 datum, and the Rayleigh-quotient form makes b dimensionless in kappa units. Nothing wired; GravitySectorValue and the U-1 Reading are unchanged.

## 10. The needed gravity value and the SM-36 rows (scope (a), Conditional)

Source: SM-36 operator audit, PR 13817 (`2026-12-12-sm36-operator-audit-vs-open-gaps.md`), rows 33-35.

- Needed value, one line: S_cell = (q-1)^2/q^3 = hbar_q^2/q = |Q|/q^2 = c_q hbar_q^3 = 0.0088445 at the proton pin, with |Q| = q + 1/q - 2 = (q-1)^2/q = q hbar_q^2. It is the single number that, with the unit table, fixes G_q = q c_q^3/hbar_q (CAL-4 slot, excluded by the 2026-07-11 ruling) and the dilation lambda = sqrt(q)|Q| between the two Planck clocks.
- Relation to quantum pressure and the q-spiral step: |Q| = -Q_bulk is the bulk quantum pressure of row 34 (D[1,+;h_q], the Euler operator q^n -> n q^n), and S_cell = |Q|/q^2 is that pressure divided by two q-spiral steps (one per link end). The SM-36 audit already records this identity as a row-33 output (`S_cell_from_neg_Q_bulk_over_q0_sq`, residual 8.78e-97), so the relational reading (a pressure between two vertices over two steps) is the corpus's own, not new here.
- The gravity/two-vertex row is row 33, D[2,+;A3] (simplicial Regge, cell braid entropy). Its two inputs are row 34 (|Q|) and row 35 (D[1,-;hbar_q] Reeb dissipation, supplying hbar_q): S = hbar_q^2/q reads as two row-35 factors and one inverse link, the same reading as section 6. Row 33 is a differential operator on a cell, not a braid word, so the vertex-word Markov trace of sections 7 and 8 does not apply to it directly; those tests (3 and 6 strands) found no braid word with weight S.
- Net: row 33 defines S_cell and identifies it as |Q|/q^2, but gives no independent derivation, since the identity is an output of the same definition. Row 33 has no scorecard comparison, and rows 33-35 have no empirical consumer, so nothing here moves a number. Consolidation of the N table: S_cell and the dilation lambda are one datum (N33-type), not two.

## 11. Remaining gaps M3 and M5, status after the corpus-first check (bean qou-jaj4)

- M5 charge unit: not an open derivation but a recorded no-go. `docs/audits/2026-12-05-facet-capacitor-model.md` (Addendum, Lean `QOU/Core/FacetCapacitorScale.lean`, `FacetCapacitorEnergy.rescale`, `not_identifiable`) shows every energy-valued corpus identity is invariant under (eps, Q^2) -> (s eps, s Q^2), scope (b) for "the charge unit is fixed by energy-valued identities". It is fixed only by a named premise (P1/P2, "one strand quantum stores E0"), a Reading. The earlier |Q| = q hbar_q^2 of section 10 is the gravity-side pressure |Q| (Q_bulk), a different object from the electric charge unit: the name collision is the reason no charge-unit block was found. Net: M5 is a free datum, as in the facet audit; nothing to add.
- M3 step length in metres: three Compton-type candidates (l_G = sqrt q; the Compton length (q-1)^2/q of m_e; lambda-bar_pi from CAL-3). Section 9 shows the wake length is the same U-1 datum, and no candidate is selected by a corpus length. Open, one choice (the U-1 energy choice), equivalent to M1; the metre value of the q-length unit is the chart factor tied to CAL-3.
