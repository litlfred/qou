# Preregistration: the bulk terms on the site-sum geometry (route 4 of gap 3)

Committed and pushed before any code in this directory runs. Scope (a): nothing wired, nothing Derived, no measured
value enters a model number or a proof. AME2020 is the comparison boundary only.

## Context

The site-sum Coulomb (branch `claude/coulomb-site-sum-radii-2026-12-14`, `coulomb_fcc_site_radii/RESULTS.md`) puts the
nucleons on the FCC sites at spacing d = (3/2)·λ̄_π. Charge radii select that spacing on their own, and the Coulomb
isobar slope κ_C goes from +0.135 to −0.020. With every other arm_4 term held, the Z-independent residual over the
2,150 measured bulk nuclides is dB = g_v·A + g_s·A^(2/3) with g_v = −0.858, g_s = +2.54 MeV (arm X½), the same pair
T10 of PR #14257 found at c_fcc. The analysis of the structural gaps (route 4) asks for the bulk terms to be
re-derived at this geometry before any binding or Q-value score can test the Coulomb.

## Literature first

* Weizsäcker 1935, Bethe–Bacher 1936: B = a_v A − a_s A^(2/3) − … (comparison only).
* Wigner 1937 (SU(4) saturation) and Hafstad–Teller 1938 (constant per α–α contact): the corpus's strong-volume
  deficit map (`docs/audits/2026-12-05-strong-volume-deficit-map.md`) places the missing strong binding in contacts
  the three-strand cap does not count.
* Slater, Phys. Rev. 81 (1951) 385; Bethe, Rev. Mod. Phys. 8 (1936); Myers–Swiatecki 1966 and Möller et al. FRDM
  (ADNDT 109–110, 2016): the Coulomb exchange (antisymmetry) correction
  E_x = −(3/4)(3/(2π))^(2/3)·e²·Z^(4/3)/R for a uniform proton gas of radius R. FRDM carries it as its c₄ term.
* Fermi gas with spin–isospin degeneracy 4: k_F³ = (3π²/2)ρ, ε_F = ħ²k_F²/(2m).
* Nolen–Schiffer 1969: direct Coulomb with the measured radius overshoots mirror splits by 5–10 %; exchange is one
  of the standard contributions to that anomaly.

## What production does now (read from the code, no run)

* Volume and surface: a_vol, a_surf are the two-term regression of the model's own TFCG cluster energy per nucleon,
  y(A) = a_vol − a_surf·A^(−1/3), over the eight closed FCC shells A = 68 … 312. The cluster energy is topological
  (q-weights on cells); it does not depend on the spacing. No measured value enters it.
* Three different densities sit in arm_4 side by side:
  1. Coulomb: uniform ball with R = λ̄_π·A^(1/3) (c = 1), ρ = 3/(4π) λ̄_π⁻³ = 0.239 λ̄_π⁻³.
  2. Symmetry: a_kin_fcc = (1/6)(3π²/4)^(2/3)·m_π²/m_p is ε_F/3 at ρ = 1/2 λ̄_π⁻³ (cubic cell 2λ̄_π, NN spacing
     √2·λ̄_π).
  3. Site sum: NN spacing (3/2)·λ̄_π, ρ_s = √2/d³ = 16√2/27 · (1/2) = 0.419 λ̄_π⁻³ (the r0_fcc of the producer, unused
     there).

## Arms (all on X½: site-sum Coulomb, spread Y½, spacing D2, every other term as in arm_4)

* **B0** X½ reproduction. Must reproduce `compensation-X_half.json` (binding 4.41 %, g_v −0.858, g_s +2.54).
* **B1 one density.** a_kin evaluated at ρ_s instead of ρ = 1/2: a_kin → a_kin·(ρ_s/(1/2))^(2/3) =
  a_kin·(16√2/27)^(2/3) = 0.8889·a_kin, everywhere arm_4 uses a_kin_fcc (bulk symmetry term and the Q_β
  symmetry term). The κ_ss surface-stiffness factor is unchanged (it carries no density).
* **B2 Coulomb exchange.** E_x(Z, A) = −(3/4)(3/(2π))^(2/3)·α_q ħc·Z^(4/3)/R_s(A), R_s = (3A/(4πρ_s))^(1/3)·d-units,
  added to the site-sum E_C wherever arm_4 uses E_C (binding, Bohr–Wheeler coefficients, Q-values). Caveat stated
  in advance: the site sum already drops the self-pair (Z(Z−1)), and LDA exchange also removes a self-interaction,
  so B2 double-counts roughly (3/5)e²Z/R (≈ 10 MeV at ²⁰⁸Pb). Reported, not corrected.
* **B12** B1 and B2 together.

Nothing is tuned. Each arm is one fixed formula.

## Diagnostics (no AME)

* **G1 class shapes.** Over the eight production shells, the two-term regression count(A)/A = n_v − n_s·A^(−1/3) of
  raw geometric classes: NN contacts, second- and third-neighbour pairs, tetrahedra, complete octahedra, and
  tetrahedron–octahedron face-sharing pairs. Ratio n_s/n_v reported per class.
* **G2 required ratio.** g_s/|g_v| from each arm's residual (2.95 for X½). A single added contact class with
  positive weight w closes the residual only if its n_s/n_v equals this ratio and w·n_v = |g_v|.
* **G3 shape of the residual.** Over the same 2,150 bulk nuclides, fit dB on (A, A^(2/3)), (A, Z²/A^(1/3)) and
  (A^(2/3), Z²/A^(1/3)), and report the rms of each. A Coulomb-shaped pair that fits as well as the liquid-drop pair
  says the residual is not separable into volume and surface on these data.

## Predictions (written before any run)

* **P1 (B0)** reproduces X½ to ≤ 0.01 % binding median and ≤ 0.005 MeV in g_v.
* **P2 (B1)** κ_S rises from 0.103 to 0.15–0.25 (the symmetry cost falls by 11 % and was already about 10 % too weak);
  binding median between 3.5 and 4.4 %; |g_v| changes by less than 0.15.
* **P3 (B2)** ΔB(²⁰⁸Pb) between +25 and +40 MeV; κ_C rises from −0.020 to between 0.00 and +0.06; binding median
  between 2.5 and 4.0 %; g_v moves toward zero by 0.1 to 0.3.
* **P4 (B12)** does not close the gap: |g_v| > 0.3 and binding median > 1.5 %.
* **P5 (G1)** no raw class has n_s/n_v ≥ 2.5 except possibly the longest-reach pairs (third neighbour); NN contacts
  and inter-quartet-like contacts stay near 1.2–1.3, octahedra near 1.8–2.2.
* **P6 (G3)** (A, Z²/A^(1/3)) fits with rms within 10 % of (A, A^(2/3)).

## What would count

* A closing arm needs |g_v| ≤ 0.3, |g_s| ≤ 0.8, binding median ≤ 1.0 % and Q_α, Q_β medians no worse than production
  (18.4 %, 9.63 %). None is expected. Whatever the outcome, no arm is selected or wired; a passing arm would go to the
  owner as a card.
* Failures are recorded as they come; any later change to a formula above is an addendum with the reason, pushed
  before the rerun.

## Addendum 1 (pushed after B0–B12 ran, before the runs it names)

G3 came out far from P6: on X½ the residual fits (A, Z²/A^(1/3)) with rms 2.15 MeV against 5.85 MeV for
(A, A^(2/3)), with a volume coefficient of only −0.039 MeV. The deficit grows like A^(5/3) along the valley, which
no volume or surface term can do, while the Coulomb isobar slope (κ_C) is right. Two exploratory diagnostics follow,
labelled exploratory because they were chosen after seeing G3:

* **G4** the same residual-shape fits for production C0 (ball Coulomb, c = 1), so the X½ residual can be read as
  "C0 residual + change of Coulomb", and the fits (A, A^(2/3), (N−Z)²/A), (A, A^(5/3)), (A, A^(2/3), Z²/A^(1/3)) on
  every arm.
* **G5** the A-trend of the site-sum E_C against the c = 1 ball along the measured valley (no AME energy), to see
  whether the A^(5/3) deficit is just the difference of the two Coulomb energies.

Expectation written now: G4 shows C0 with a small (A, Z²/A^(1/3)) Coulomb coefficient of the opposite sign, so the
deficit on X½ is mostly the Coulomb change itself, and the bulk terms were compensating the A-trend of the weak ball
Coulomb, not its isobar slope. No new arm is scored for binding from these.

## Addendum 2: the admissible cell-cap rule (arm M), pushed before M runs

**What G4 showed.** On every site-sum arm the residual is best described by (A, A^(2/3), (N−Z)²/A), rms 1.95–1.98 MeV.
On B2 (site sum + exchange) the coefficients are volume −0.88, surface +3.36, asymmetry +1.56 MeV: the model needs
about 0.9 MeV per nucleon more volume binding, 21 % more surface cost and a slightly stiffer symmetry term. The total
bulk target is then a_s/a_v ≈ 19.3/15.6 = 1.23, the surface-to-volume ratio of a raw contact count (1.23–1.27, strong
volume deficit map), against the TFCG's 1.08. The surface is where the shape is wrong.

**Corpus fact used.** `docs/audits/2026-12-07-port-cap-spectral-measure.md`, T3 (Lean `geomean_not_joint`,
`joint_le_left`, `joint_le_right`): for any placement of strands, the probability that all ends of a cell are
occupied is at most the smallest end cap, and the geometric mean that production uses for cell caps,
(Π c_i)^(1/k) with c_i = min(1, 3/deg_i), exceeds that bound whenever the caps differ. So production's cell cap is
not a joint occupancy on any cell that touches the surface. In the bulk every cap is 1/4 and the geometric mean is
already admissible.

**Arm M.** Replace the cell cap (Π c_i)^(1/k) by min_i c_i for every cell (edge caps used by hinges, triangles,
tetrahedra, hinges, octahedra) wherever arm_4 builds the complex (light and heavy). Reason for min and not another
admissible value: every admissible joint occupancy is ≤ min (Fréchet–Hoeffding upper bound, attained by the
comonotone placement), and min equals production's value wherever production is admissible. So min is the
admissible rule closest to production: the projection, not a choice among several. The independent-ends product
(T4) is not this arm, because it changes the bulk value (1/4 → 1/4^k) and so is not a correction of production.

Run on B0 (site sum) and B2 (site sum + exchange): **M0**, **M2**.

**Predictions.**
* **PM1** a_vol moves by less than 0.3 MeV (bulk caps are equal); a_surf rises by 0.5 to 3 MeV.
* **PM2** the residual surface coefficient g_s (three-term fit) falls by roughly the same amount as a_surf rises,
  and the volume coefficient barely moves, so the binding median gets **worse** on both M0 and M2: M fixes shape,
  not size.
* **PM3** light nuclei (A ≤ 16) lose binding (their sites are all surface).

A volume term is still missing after M; that part stays open and is reported as such.

## Addendum 3: the two derivations the owner chose (card 2026-12-14 21:50Z, "Do both derivations"), pushed before they run

Base: **B2** (site sum + Coulomb exchange). Target from the B2 residual: about +0.9 MeV per nucleon volume binding,
+3.4 MeV × A^(2/3) surface cost. Both routes were opened on 2026-12-05 and left without a weight; the values used
below were computed then (disclosed: they are known before this addendum), and only their effect on the bulk terms
at the site-sum geometry is new.

### Route 1: the inter-quartet junction (arms JL, JM)

Corpus object: J(a, b) = M(a) + M(b) − M(a+b), the trace increment of the junction word (s₂s₃⁻¹)³ between two
blocks of a and b nucleons (`quartet_junction_weight/`, Arb-exact, proton q₀). J(1,1) = b1_k2_markov is exactly the
pair bond. So J(4,4)/J(1,1) is the corpus's own weight of a bond between two quartets **relative to an ordinary
pair bond**: it replaces, it does not add.

* **JL** lowest-spin (Wigner-singlet analogue, reading S of 2026-12-05): r = J₀(4,4)/J(1,1) = −0.13129.
* **JM** full Markov trace: r = J(4,4)/J(1,1) = 0.86438.

Each arm multiplies the edge share of every inter-quartet edge (the two ends in different quartets of tiling 000,
the tiling fixed on 2026-12-05) by r, in the TFCG complexes of the eight heavy shells that give a_vol and a_surf.
Light nuclei are untouched (stated limit).

Prediction: **both lower a_vol** (JM by 0.4–0.9 MeV, JL by 3–7 MeV), so both worsen binding. Route 1 then fails in
sign: the corpus junction trace makes an inter-quartet bond weaker than an ordinary one, while the residual asks for
more binding.

### Route 2: the octahedral Turaev–Viro weight (arm O1; O2, O3 for sensitivity)

Corpus object: Z_oct(j) = Σ_k d_k Π 6j (octahedron split about a diagonal; diagonal-independent in modulus), and
n_eff(j) = ln Z_oct / ln |{j j j; j j j}|, the number of tetrahedron weights an octahedron is worth
(`octahedral_tv_weight/`, 2026-12-05). n_eff = 2.2647 (j = 1), 1.7100 (j = 2), 2.6309 (j = 3).

Edge label, fixed before scoring: **j = 1**. Reason: a bond uses one strand pair (P1 of the port-cap derivation),
so an edge carries ½ ⊗ ½ = 0 ⊕ 1. Label ½ has no invariant on a triangle; label 0 gives Z = 1 and no energy. So j = 1
is the only label with nonzero energy that one strand pair can carry. j = 2 and 3 are run only to show how
sensitive the answer is, and are not selected whatever they give.

* **O1** w_oct = n_eff(1)·w_tet = 2.2647·b·ρ², in place of production's b·ρ⁴ = 1.4893·b·ρ² (everything else held,
  same caps). **O2**, **O3**: the same with n_eff(2), n_eff(3).

Prediction for O1: Δa_vol ≈ +0.58, Δa_surf ≈ +1.05 MeV (octahedra carry 1.115 / 2.024 per nucleon now); binding
better than B2's 2.33 % but not closed (residual volume about −0.3, surface about +2.3); Q_α still far off.

### What would count

Same bar as the main preregistration (|g_v| ≤ 0.3, |g_s| ≤ 0.8, binding ≤ 1.0 %, Q_α and Q_β no worse than
production). Assumption carried from 2026-12-05 and stated again: the energy reading −ln Z (in units of the
tetrahedron's −ln |W|) of a Turaev–Viro weight is a reading, not derived.

## Addendum 4: min cell cap with the octahedral weight (arm MO1), pushed before it runs

The Fréchet–Hoeffding bound (`2026-12-07-strong-cell-cap.md`) puts every cell cap that a strand placement allows at
or below the min rule, so no allowed rule lies between production's geometric mean and min. The one placement-
consistent surface test is therefore min cap together with the j = 1 octahedral weight: **MO1** = B2 + M + O1.

Predictions: a_vol ≈ 15.1 (O1's +0.58, M's −0.23), a_surf ≈ 21.2 (O1 +1.05, M +4.3); residual surface overshoots to
about −2 MeV and residual volume returns to about −0.5; binding median above 10 % and A ≤ 16 above 15 %. So the
allowed cap and the octahedral weight together still do not give the bulk: a binding term that grows with the
surface (cells the count does not have, or a surface share) would be needed.

## Addendum 5: kinetic surface term at the site-sum surface (arm K), pushed before it runs

Owner, 2026-12-14 22:01Z: "try derove". Target on the placement-consistent base MO1: the surface has too much cost,
residual −2.08 MeV × A^(2/3) (and +2.33 on O1 with production's cap).

Corpus object: the extended Thomas–Fermi kinetic surface energy, σ = ∫[τ(ρ) − (3/5)ε_F ρ] dz with
τ = τ_TF + ξ(ħ²/8m)(ρ′)²/ρ, ξ = 1/9 (Kirzhnits); `2026-12-05-kinetic-surface-term-sign.md`, Lean
`QOU.Nuclear.KineticSurfaceSign` (TF part ≤ 0 for any diffuse profile). There it was evaluated at the D12 surface
(2.31 fm), giving a_s,kin = −20.1 MeV. New here: the profile is the site-sum cluster's own density, the A sites at
d = (3/2)λ̄_π folded with the nucleon spread of each Coulomb arm (Y½: Yukawa range λ̄_π/2; Y4: 4ƛ_p/√6), angle-
averaged about the centroid, at A = 208. ε_F and ρ₀ are taken at the cluster's central density; a_s,kin = 4πr₀²σ with
(4π/3)r₀³ρ₀ = 1. Spin–isospin degeneracy 4; m = the arm's m_n average.

Predictions: Y½ profile 10–90 % thickness 2.0–2.8 fm and a_s,kin between −10 and −25 MeV, which overshoots the
needed |2| MeV by 5× or more in either base; Y4 profile thinner (1.0–1.8 fm) and a_s,kin between −10 and +10.
A pass needs a_s,kin within ±1 MeV of +2.08 − 0 (MO1) or −2.33 (O1), i.e. it must land in [1, 3] on MO1 or [−3.3, −1.3]
on O1. Not expected. No binding arm is scored unless one lands in its window.

Erratum to addendum 5 (pushed before the run): the windows had the sign reversed. a_s,kin is a cost coefficient
(energy + a_s,kin·A^(2/3)). On MO1 the model underbinds by 2.08·A^(2/3), so a pass needs a_s,kin in [−3.1, −1.1];
on O1 it overbinds by 2.33·A^(2/3), so a pass needs a_s,kin in [+1.3, +3.3]. Predictions unchanged.

## Addendum 6: the opposite-spin attraction within each isospin layer (arm AF), pushed before it runs

Owner, 2026-12-14 22:25Z: "try it", in answer to the offer to derive the strength of the term Cook (arXiv:1101.4251)
names: "a small attractive magnetic force between nearest neighbors in each isospin layer", with spin alternating
in layers along one axis and isospin along another.

Geometry (production's own layering, no choice): isospin layers ⟂ z (p_pref = even z). Inside a layer the four
nearest neighbours (±1, ±1, 0) change x-parity, so with Cook's spin layering every in-layer bond joins opposite
spins: 2 in-layer bonds per nucleon in the bulk, all like-isospin, all antiparallel.

**Reading AF-M (Cook's literal reading, primary).** Magnetic dipole–dipole energy of two antiparallel moments at
the site spacing d = (3/2)λ̄_π, moments perpendicular to the layer (the orientation in which the in-plane pair
attracts): U = −(μ₀/4π)μ_aμ_b/d³ = −α_q ħc (ƛ_p²/4) g_a g_b / d³, with g the moments in nuclear magnetons. Corpus-
side moments, no measured input: the Dirac values g_p = 1, g_n = 0 (the anomalous parts are not derived in the
corpus; the Miyazawa route gives only a ratio). The measured moments (2.793, −1.913) are reported as a comparison
upper bound on the size, not as a model number.

**Reading AF-S (corpus spin reading of the bond letter, secondary).** `2026-12-03-spin-reading-14c.md`: read on
spin, the bond letter gives w(S = 0) = 0.0034676 and w(S = 1) = 0.0079585 (b1 units, where b1 = 0.00205537 is the
pair bond). A like-isospin pair in an s-wave is S = 0 (Pauli). Production's like bond already carries
b_like/b_pair = 0.394; the spin reading would put the S = 0 like bond at w(S=0)/w(S=1) = 0.4357 of the pn bond.
The term is the difference: Δ per in-layer bond = (0.4357 − 0.394)·b_pair × the bulk edge share, 2 bonds per
nucleon.

Target: the volume still missing on O1, 0.30 MeV per nucleon (B2 needs 0.88).

Predictions: AF-M gives about 0.002 MeV per nucleon (Dirac) and at most about 0.01 (measured moments), 30× or more
short of 0.30. AF-S gives a few tenths of an MeV per nucleon or less, sign set by 0.4357 vs 0.394 (positive),
order 0.1–0.4 MeV; if it lands in [0.2, 0.4] it is scored in the producer as an arm on O1 (multiplying the like
part of every in-layer edge), otherwise not.

## Addendum 7: the isospin dependence of the cell count itself (arm S), pushed before it runs

Owner, 2026-12-14 22:31Z: "keep trying" (after arm AF). Open piece taken next: the symmetry term, about 1.6 MeV in
(N−Z)²/A too soft on O1/B2.

What production does (read from the code, no run): the TFCG cell count is a degree-4 spline in the proton number Z,
built by filling the p_pref sublattice (even-z isospin layers) star by star from the centre
(`precompute_incident_star_polynomials`). Pair edges weigh b_like + [p(1−p′)+(1−p)p′](b_pair − b_like); faces,
tetrahedra and hinges weigh the mixed-isospin occupancies. Production evaluates it **only at Z = A/2** (for a_vol and
a_surf) and then adds the symmetry term from outside the cell count:
2a_kin/(1+κA^(−1/3))·D(D+2)/A = a_kin/(1+κu)·[D² + D(D+4)]/A, D = |N−Z|. The D² half is the derived kinetic term; the
D(D+4) half is labelled a virial *reading*, not derived (owner card 2026-12-11).

So the cell count already carries an isospin dependence that production throws away, and the potential half of the
symmetry term is the one piece with no derivation. Arm S takes the potential half from the cell count.

**Derivation (no AME).** On each of the eight heavy shells A ∈ {68, …, 312}, with the production cell weights and
shares (and the O1 octahedral weight, which is Z-independent and drops out),
ΔE_cell(A, D) = E(A, A/2) − E(A, (A − D)/2), for even D = 0, 2, …, up to ⌊A/4⌋. Regress the pooled points on the two
shapes (D, D²/A) by least squares (the same kind of regression of the model's own numbers that gives a_vol, a_surf):
ΔE_cell ≈ c_W·D + c_S·D²/A. Diagnostic only: the same with a third shape D²/A^(4/3) (surface softening).

**Arms (on O1, the best binding base: site-sum Coulomb Y½, exchange, octahedral weight j = 1).**
* **S1 (primary):** symmetry = a_kin/(1+κu)·D²/A (derived kinetic half, unchanged) + c_W·D + c_S·D²/A (cell count),
  replacing the virial half.
* **S2 (diagnostic):** production's full symmetry term plus the cell term (tests whether the cell term is what the
  residual is missing on top of the virial reading; it double counts if the virial reading is the potential half).

**Predictions (before any run).** c_S > 0 and c_W ≥ 0 (pn bonds weigh more, so removing protons costs binding).
The bond-letter difference is small (b_like/b_pair = 0.788), so c_S is a few MeV, below a_kin ≈ 13 MeV: S1 makes the
symmetry *softer* than production and fails; S2 stiffens it by c_S and may close part of the 1.6 MeV.

**What counts.** S1 succeeds if the three-term asymmetry residual on O1 drops below 0.5 MeV in size, with binding rms
no worse than O1's 2.33 % and Q_β no worse than O1's. S2 is reported, never adopted (it keeps the unread virial half).

## Addendum 8: the same cells with delocalized isospin (arm S3), pushed after S1/S2, before S3 runs

S1/S2 showed that the cell count's isospin cost, read on the ordered p_pref sublattice, is linear in D (a fixed cost
per p → n swap). The other reading of the same cell weights is the delocalized (mean-field) one: every site has proton
occupancy p = Z/A. Production's spline already uses fractional occupancies inside a star (nodes ¼, ½, ¾), so this is
the same weight formula with p spread evenly rather than star by star. With pq = (1 − δ²)/4, δ = D/A, every cell
weight is a polynomial in δ², so the shape is D²/A by construction:
edge b_like + 2pq·(b_pair − b_like); face 3pq; tetrahedron 6p²q²; hinge p²q²(p² + q²) + 8p³q³; octahedron
Z-independent.

**Derivation.** On the eight heavy shells, with the production caps and shares (the same `comp` complexes):
ΔE_MF(A, D) = E_MF(A, p = ½) − E_MF(A, p = (A − D)/(2A)), for the same points as addendum 7. Regress on (D, D²/A).
**Arm S3:** symmetry = a_kin/(1+κu)·D²/A (kinetic half) + c_W·D + c_S·D²/A (mean-field cells), replacing the virial
half in both copies (binding and Q_β). a_vol and a_surf stay as production's (ordered, at Z = A/2). This mixes the two
readings, and the write-up will say so.

**Predictions.** c_W ≈ 0 (to fit noise) and the D²/A shape is good (rms well under 1 MeV). c_S is of order the
bond-letter difference times the cell counts: a few MeV, well below the ≈ 13 MeV of the virial half. So S3 softens the
symmetry term and **fails**: the asymmetry residual rises above +1.56. It is run to settle whether any bond-count
reading can carry the potential half. The test is the same as addendum 7's.

## Addendum 9: isospin in the octahedral weight (arm S4), owner card 2026-12-14 22:41Z, pushed before it runs

Owner chose "Isospin in the octahedral weight". The octahedron is the one cell treated as isospin-blind in S1–S3.

**Rule, from the 2026-12-05 octahedral Turaev–Viro probe (no new choice).** That probe reads "opposite corners of the
same colour" as the diagonal carrying the trivial label k = 0, and gives Z_same (k = 0 term) and Z_full (the sum over
k). Read colour as isospin. An octahedron whose three diagonals all join same-isospin corners weighs Z_same; any other
octahedron weighs the rest, Z_full − Z_same. In tetrahedron units at j = 1 (n = ln Z / ln W_tet, the probe's own
map): n_same = 2.4942, n_mixed = ln(Z_full − Z_same)/ln W_tet = 2.8755. O1 used n_full = 2.2647 for every octahedron.
On production's ordered layering every octahedron is "same colour" (the equatorial pair shares a z layer; the polar
pair has z = c ± 1, the same parity), which is a consistency check on the reading.

**Mean-field arm S4.** With proton occupancy p on every site, a diagonal is same-isospin with probability
s = p² + q² = (1 + δ²)/2. So E_oct(p) = w_tet·Σ caps·[n_same·s³ + n_mixed·(1 − s³)], and only its δ-dependence
enters: ΔE_oct = (n_mixed − n_same)·w_tet·Σ caps·(s(δ)³ − ⅛). Added to S3's mean-field cell ΔE before the same
(D, D²/A) regression; symmetry replaced as in S3; a_vol, a_surf as O1.

**Predictions.** Right sign (n_mixed > n_same, so asymmetry, which makes more same-colour diagonals, costs binding).
Size: 0.381 × 3.39 MeV × (3/8) per octahedral cell with cap 1, about one cell per nucleon, so c_S(oct) ≈ 0.3–0.5 MeV,
and S4's total c_S ≈ 5.5 MeV, far below the ≈ 14.7 needed. **S4 fails** as S3 did. The bound behind this: any rule that
keeps each octahedron's weight between the j = 1 values n_same and n_mixed gives at most about 0.5 MeV.

## Addendum 10: surface softening of the kinetic symmetry half from split Fermi momenta (arm F1), owner card 2026-12-14 23:08Z, pushed before it runs

Owner chose "Kinetic surface with Fermi split". Production softens **both** symmetry halves by 1/(1 + κ_ss A^(−1/3)),
κ_ss = 9/(4q) ≈ 2.03. That κ is a reading. For the kinetic half there is a derivation from the same ETF functional as
arm K.

**Derivation.** Protons and neutrons share the site-sum profile ρ(r), with ρ_p = (1 − δ)ρ/2 and ρ_n = (1 + δ)ρ/2,
spin degeneracy 2 each. Thomas–Fermi: Σ_q c ρ_q^(5/3) = c 2^(−2/3) ρ^(5/3)[1 + (5/9)δ² + O(δ⁴)]. The Weizsäcker term
Σ_q (ρ_q′)²/ρ_q = (ρ′)²/ρ does not depend on δ when the two species share the profile. So the kinetic symmetry energy
is (5/9)·E_TF(δ=0)·δ². In the volume limit this is (ε_F/3)·D²/A, production's a_kin. With a surface it is
a_kin·F(A)/F_∞·D²/A, where F(A) = ∫ρ^(5/3) d³r / A. Write A/∫ρ^(5/3) = (1 + κ_k u)/F_∞ with u = A^(−1/3), and fit by
least squares over the eight heavy shells (the model's own numbers; same kind of regression as a_vol). This gives
κ_k and does not depend on ρ₀, which avoids arm K's central-density problem.

Profile: the first A sites of the site-sum FCC ball at d = (3/2)λ̄_π, angle-averaged, folded with the Y½ spread
(primary: the spread the O1 Coulomb uses). Y4 is reported as a diagnostic.

**Arm F1 (on O1).** The kinetic half is a_kin/(1 + κ_k u)·D²/A. The virial half is unchanged:
a_kin/(1 + κ_ss u)·D(D+4)/A. Both the binding copy and the Q_β copy are changed.

**Predictions.** With the Y½ spread (range ≈ 0.7 fm against d = 2.12 fm), each site's own peak dominates ρ^(5/3), and
surface sites keep their peaks. So F(A) depends weakly on A and κ_k is between 0 and 1.2, well below 2.03. The kinetic
half then stiffens by a_kin·[1/(1+κ_k u) − 1/(1+κ_ss u)] ≈ 1.5–3.5 MeV in D²/A on heavy nuclei. That moves the
asymmetry residual from +1.56 toward 0, possibly past it. Y4 (more overlap) gives a larger κ_k.

**What counts.** F1 passes if the O1 asymmetry residual is below 0.5 in size, with binding no worse than 2.33 % and Q_β
no worse than 25.4 %. A caveat stands whatever the result: the local density reading of a peaked site density is
outside its usual range (as in arm K).

## Addendum 11: surface softening of the virial half (arm F2), owner card 2026-12-14 23:12Z, pushed before it runs

Owner chose "Same treatment for virial half". After F1 the symmetry term is
a_kin/(1 + κ_k u)·D²/A + a_kin/(1 + κ_ss u)·D(D+4)/A. The second (virial) half keeps production's κ_ss = 9/(4q).

**Derivation.** The virial half is the potential symmetry energy, set equal to the kinetic one in the bulk (the owner's
2026-12-11 label: a reading). The bulk equality stays a reading. What can be derived is its A-dependence, given a form
for the potential. The lowest local isovector potential energy density is a contact term ∝ ρ_3² = (ρ_n − ρ_p)² = δ²ρ²
(the zero-range two-body form). So the potential symmetry energy scales as G(A) = ∫ρ² d³r / A. Fit
A/∫ρ² = (1 + κ_v u)/G_∞ over the eight heavy shells on the same Y½ site-sum profile as F1 (Y4 as a diagnostic).

**Arm F2 (on O1).** The kinetic half is as F1 (κ_k = 1.598). The virial half becomes a_kin/(1 + κ_v u)·D(D+4)/A. Both
the binding copy and the Q_β copy are changed. The D(D+4) shape is unchanged.

**Predictions.** For a smooth diffuse profile the surface deficit of ∫ρ^p grows with p, so κ_v > κ_k. Predict κ_v in
[1.6, 2.4]. If κ_v < 2.03 the virial half stiffens and the asymmetry residual falls below F1's +0.98. If κ_v > 2.03 it
softens and rises. A pass is the same as addendum 10: residual below 0.5 in size, binding no worse than 2.33 %, Q_β no
worse than 25.4 %.

## Addendum 12: a k-mass from the lattice dispersion (arm MK), owner card in the project chat 2026-12-14 ~23:48Z, pushed before it runs

Owner chose to derive the k-mass from the lattice dispersion: the isoscalar effective-mass slot that Hugenholtz–Van Hove
(⅙ ∂U₀/∂k · k_F) leaves empty. Closing the +1.4 MeV needs m*/m ≈ 0.90 on the kinetic half. Rule: no fitting; if it
cannot be derived, say so.

**Object.** Single-nucleon band on the production lattice (sites x ∈ Z³ with even coordinate sum, the 12 nearest
neighbours (±1, ±1, 0) and permutations, spacing d = (3/2)λ̄_π): ε(k) = −t Σ_δ cos(k·δ) = −4t Σ_{i<j} cos k_i cos k_j,
with k in units of √2/d. Near Γ, ε ≈ −12t + 4t k², so the band-bottom mass is m_b = ħ²/(4 t d²). Filling: four
spin–isospin species, one nucleon per site, so each species fills ¼ of the band (as in the 2026-12-06 DOS-mass audit).
k-mass at the Fermi surface: m_k/m_b = ⟨8t k²/(k·∇ε)⟩ over the Fermi shell (k the minimal image about Γ), from a
uniform k grid.

Two ways to fix t:
* **N1 (free mass):** t = ħ²/(4 m d²), so m_b = m. Then m_k/m = m_k/m_b.
* **N2 (corpus bond as hopping, a reading):** t = b_pair = 2.278 MeV. Then m_k/m = (m_b/m)·(m_k/m_b).

**Predictions.** Each cos k_i cos k_j term has negative quartic corrections, so the band rises more slowly than its
parabola and the group velocity at k_F falls below 8t k. Hence m_k/m_b > 1 at filling ¼ (expected about 1.2–1.6).
* N1 gives m_k/m > 1: the wrong direction.
* N2: m_b/m = ħ²/(4 b_pair d² m) ≈ 1.01, so m_k/m > 1 too.

**No nearest-neighbour dispersion yields m* < m.** The arm is scored in the producer (kinetic half × m/m_k, both copies)
only if m_k/m < 1. Not expected.

## Addendum 13: the Lane potential from two-body exchange (arms L1, L2), owner card 2026-12-14 23:50Z, pushed before the producer runs

Owner chose "Lane potential from cells". Hugenholtz–Van Hove: the potential half of the symmetry energy is ½U_sym,1. For
a two-body contact force in Hartree–Fock, the isovector potential comes from the exchange (Fock) term, and its size is
fixed by the force's spin–isospin mixture. No new strength enters.

**Derivation (algebra, no AME).** Contact force with exchange parameter x₀ (the t₀, x₀ form). With species densities
ρ_n, ρ_p:
E_pot/V = (t₀/4)[(2 + x₀)ρ² − (2x₀ + 1)(ρ_n² + ρ_p²)].
At δ = 0 this is (3/8)t₀ρ² for every x₀. The δ² coefficient per nucleon is −(t₀/8)(2x₀ + 1)ρ. Hence:
**c_pot = ((2x₀ + 1)/3) · (−E_pot/A)|_(δ=0)**.
The channel strengths are V(S=1, T=0) ∝ 1 + x₀ and V(S=0, T=1) ∝ 1 − x₀.

−E_pot/A is read from the model itself: binding plus Fermi-gas kinetic energy, a_vol + (3/5)ε_F, with ε_F = 3a_kin
(production's a_kin = ε_F/3). On O1, a_vol = 15.3407 and a_kin = 13.1426, so −E_pot/A = 38.997 MeV.

Two readings of x₀:
* **L1 (Wigner, x₀ = 0):** a pure central force with no spin or isospin exchange. c_pot = 13.00 MeV.
* **L2 (the corpus spin reading of the bond letter, `2026-12-03-spin-reading-14c.md`):**
  (1 − x₀)/(1 + x₀) = w(S=0)/w(S=1) = 0.43571, so x₀ = 0.39304 and c_pot = 23.22 MeV.

**Arms (on O1).** The kinetic half is unchanged: a_kin/(1+κ_ss u)·D(D+2)… specifically the production split, with
a_kin/(1+κ_ss u)·D²/A kept. The virial half a_kin/(1+κ_ss u)·D(D+4)/A becomes c_pot/(1+κ_ss u)·D(D+4)/A. Both copies
(binding and Q_β) change.

**Predictions.** The residual's +1.4 MeV asks for c_pot ≈ 14.5, which is x₀ ≈ 0.06 (stated only to show the bracket; it
is not a choice).
* L1 (13.00) is 0.14 below production's a_kin, so the asymmetry residual stays near +1.6: fails.
* L2 (23.22) overshoots by about 8.7 MeV in D(D+4)/A, so the residual goes strongly negative (about −5) and Q_β worsens:
  fails.

The two readings bracket the target. Neither passes, by addendum 10's test.

Note for the record: L1's c_pot = a_vol/3 + ε_F/5. The a_vol/3 part (5.11) is S3's mean-field cell c_S = 5.115,
which is the same Wigner exchange read on the cells.

## Addendum 14: exactness pass (owner, 2026-12-15: "Send back to make exact"), methods only

No prediction, pass criterion or arm definition changes. Only the arithmetic changes:
* `bulk_arms.py`: numpy, `statistics` and float64 are gone. Every regression diagnostic (the two-, three- and
  four-term rows, the isobar refit) is the exact normal-equations solve in mpmath (`mp.lu_solve` on the Gram matrix).
  The isobar refit's per-A intercepts are removed by within-A demeaning, which gives the same κ_C, κ_S (Frisch–Waugh–
  Lovell). Medians are exact.
* `fermi_split.py`, `kinetic_surface.py`: the radial midpoint sums are replaced by certified arb integrals
  (`certified_profile.py`). The folded density is analytic between consecutive site radii and is a closed form past the
  last one, so every integral over all r is a sum of certified pieces plus incomplete-gamma tails. The "central" ρ₀ is
  the line average over r < R/2, the limit of the grid mean it replaces. The 10–90 % thickness is an enclosure of the
  first crossings, proved by interval arithmetic.
* `k_mass.py`: the sampled grid average is replaced by the exact bound k·∇ε ≤ 8t|k|², hence m_k ≥ m_b. The arm's
  preregistered question (is m_k/m below 0.90?) is answered by the bound; the predicted size 1.2–1.6 is not tested.
* `af_layer.py`: the closed forms are unchanged; the working precision comes from the repo helper.
F1 and F2 are rerun with the certified κ_k, κ_v.
