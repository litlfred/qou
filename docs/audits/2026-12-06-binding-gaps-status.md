# Nuclear binding energy: complete gap status (closed, open, tried, highest impact)

**Date:** 2026-12-06 · **Issue:** qou#12278 · **Scope:** audit only. Nothing is wired, no paper text is edited, no number in the model changes. No empirical value enters any derivation: AME2020 is the comparison boundary only.

How to read the labels. **Derived**: follows from the corpus with a proof (Lean or exact symbolic). **Conditional**: wired or stated, resting on a named Lean class that has no instance. **Reading**: a stated interpretation consistent with the corpus, not derived. **Comparison**: a measurement against AME2020 or another data table. **Free datum**: an input the corpus does not fix. Where a source is a PR that I only know from its title or body, it is marked *(title only)*. Items I could not check against the repo are marked **UNVERIFIED**.

Which numbers: unless stated, "mean error" is the mean of |B_pred − B_AME| / B_AME over the 2542 AME2020 nuclides with A ≥ 2 and a measured binding, "weighted" is Σ|ΔB| / ΣB, Coulomb column is the **corpus** `coulomb_energy_mev(Z, A)` (the lattice column `coul_cas` is 3 to 10 times weaker and is not used for these numbers), and the shell term is the production folded-Yukawa shell for A ≥ 16.

---

## 1. Executive summary

* **Where the model stands.** Production binding (PR 12115, Conditional) gives **6.11 % mean error, 4.55 % weighted, 2240 of 2542 within 10 %**. Its status is Conditional on the Lean class `BondShareIsContactCount` (no instance). It was 23.78 % with the old cap rule on the same Coulomb column, so the contact budget is the single largest improvement to date, but it is a Reading, not a derivation.
* **The error is one structural fact.** PR 12236 (binding error budget): mean signed error **−47.9 MeV** (under-binding), rms 52.7 MeV; **83 % of the squared error is that mean bias**. Heavy nuclei (A ≥ 60) carry **90.9 %** of the squared error in MeV, while light nuclei (A ≤ 20) carry the worst percent (15.8 %) and almost none of the MeV error (0.24 %).
* **The biggest lever is the edge share.** Production uses a bond share of 1/2. The best single global share is 0.5296 (a fit, a size only): it removes **63 % of the squared error** (6.11 → 3.73 %). The principled alternative z_D = q₀³/(q₀²+1) = 0.6127 fixes alpha multiples and medium nuclei and ruins heavy ones (7.88 %). A cell-count exponent s = z_D^(n_t/n_e) gives **3.92 %** (PR 12238) but **the exponent is not derived**; six independent attempts failed (§4).
* **The next big pieces are asymmetry and the alpha-cluster over-binding.** The model carries 0.54 of the AME asymmetry coefficient; the derived Pauli ladder lifts the captured curvature share from 0.28 to 0.66 (PR 12273) and combined with the edge share gives 3.43 % mean / 1.98 % weighted (open PR 12275) but doubles the light-nucleus error.
* **Everything else is small in the mean.** Pairing is 0.06 % of the squared error, shell lowers the error only at A = 16..20 (net harmful elsewhere, +6.7 % squared error), the corpus Coulomb column is 0.71 of its liquid-drop value.
* **Nothing in the held literature closes any gap** (`2026-12-05-literature-and-gaps-table.md`, 918 library documents re-reviewed).

### One-screen table: highest-impact gaps

| rank | gap | size on the 2542-nucleus table | what blocks it | owner / bean / thread | recommended next attack |
|---|---|---|---|---|---|
| 1 | **Edge-share rule** (s = 1/2 vs z_D^(n_t/n_e)) | 6.11 → 3.92 % mean if exponent adopted; fit s* = 0.5296 removes 63 % of squared error | exponent n_t/n_e is a count choice, not derived; τ's Markov step is per strand, not per triangle | edge-share thread (PRs 12136, 12151, 12159, 12185, 12238, 12242…); beans qou-h1e0, qou-brng | Stop testing weights per edge. Derive what fixes the *cell count* the Markov step runs over (a state-sum on the complex), or state the exponent as a Lean class and wire as Conditional (§6.1) |
| 2 | **Asymmetry (N−Z)²/A and Wigner cusp** | model has 0.54 of AME coefficient; ladder reaches curvature share 0.66; combined with edge share 3.43 / 1.98 % | ladder is a T_z² term only; model A-shape falls with A while AME rises; cusp is 5.5× too large | "Derive nuclear asymmetry term" thread; bean qou-o16c | Land the combined ladder + share only after the light-nucleus doubling (14.3 → 27.3 %) is explained; derive the A-shape (surface-symmetry) and the cusp (§6.2) |
| 3 | **Alpha-multiple inter-alpha over-binding** (8Be − 2·4He = +4.39 vs −0.09 MeV) | alpha class 12.6 % mean (4.3 % with s = z_D); 0.07 % of squared error | no share, cap, cell weight or node budget fixes 8Be, 12C, 16O, 20Ne together | "Close nuclear binding accuracy gaps" thread (alpha-contact term in progress) | An inter-alpha contact term needs a derived count, not a fitted weight; start from Hafstad–Teller constant per alpha–alpha contact (§6.3) |
| 4 | **Bond length d and Coulomb scale** | corpus Coulomb 0.71 of liquid drop; d and c(A) are one datum | d needs a repulsive partner, ε (U-1) and an unfixed mass ratio | qou-mbfv, PR 12152 | Only a derived stiffness or mass ratio can move it; do not tune d (§6.4) |
| 5 | **Shell closures and spin-orbit factor 1/2** | 6.8 MeV rms shape, but production term is net harmful outside A = 16..20 | factor 1/2 not derived (7 PRs); literature shows 0.50, 0.38, 0.34, 1.06, not universal | qou-jn4w; PR 12145 and the N43 series | Test whether *any* rule beats zero on the magic ± 2 set; if not, make the shell term a free-datum row (§6.5) |
| 6 | **Pairing scale** | 0.06 % of squared error (invisible in the mean); would give 42/56/75 % of AME staggering with P = 1.2785 MeV | size ×29.7 off every derived trial; shape Ω_F/A matches slope | qou-r6r0; PRs 12132, 12149 | Needs a derived pair strength; scored on staggering, not on the mean (§6.6) |
| 7 | **Light nuclei ²H, ³H** | 2H −48.8 %, 3H −29.8 % in production | not a twist (issue 12117 test negative); scale E⁺ carries A ≤ 3 | issue 12117 | Treat as a model defect to be explained, not a missing term |

---

## 2. What is closed

Levels are as the repo states them. "Closed" never means "derived from nothing": most rows are Conditional.

### 2.1 Production binding rows (all Conditional unless stated)

| piece | level | Lean class / source | PR / file |
|---|---|---|---|
| contact-budget bond share (s = 1/2 at every contact, cells keep the three-strand cap min(1, 3/deg)) | **Conditional** (Reading) | `BondShareIsContactCount` (no instance), `QOU/Nuclear/ContactDependentBudgetConjecture.lean` | PR 12115; scorecard row `binding_contact_budget`, `computations/scorecard_epistemic_status.py` |
| 3D tetrahedral simplicial binding | Conditional | same class + `three-strand-port-cap`, `linear-spectral-measure`, `folded-yukawa-shell-term` | scorecard rows `tetrahedral_3d_simplicial`, `nuclear_rest_mass_3d` |
| min-of-vertex-caps port budget | Conditional (older alternative, 31–44 % scale) | `PerNucleonPortBudget` | scorecard row `binding_min_port_budget` |
| folded-Yukawa shell term (A ≥ 16) | Conditional | `ShellTerm`, resting on bond-range and radial spin-orbit classes | scorecard rows above |
| derived Pauli ladder (a_kin from the Fermi level) | Conditional row | see PR 11262 and PR 12110 *(title only)*; production a_kin = 11.673 MeV (FCC radius law), **not** the 8.025 MeV used in PR 12273 (correction in PR 12275 body; confirmed by the coordinator) | PR 12275 body |

### 2.2 Derived or proved pieces that bear on binding

| result | level | evidence |
|---|---|---|
| Lone-edge share equals z_D(q = 1) = 1/2 | Reading with a derivation of the value from the Stokes walk | PR 12136 (`2026-12-05-lone-edge-share-stokes-walk.md`) |
| z_D is the lone-edge and bulk edge share of the tetra Stokes walk (Ocneanu trace normalisation) | Derived for the lone edge | PR 12185 (`2026-12-05-tetra-stokes-edge-share-lone-vs-cycle.md` and related) |
| Bond port neutrality: a bond uses one strand at each end | Proved (Lean) | `QOU/Nuclear/BondPortNeutrality.lean`, PR 11863 |
| Production cap already saturates the 3-strand valence budget: S/(3A/2) = 0.98 for A ≥ 8 | Comparison with a proved valence rule | `2026-12-05-port-cap-is-the-valence-budget.md` |
| One independent 3N contact per site (counts 2, 1, 1, 0, 0 for k = 2..6) | Comparison with a counting prediction held | `2026-12-05-binding-literature-tests-results.md` T2; class `SiteContactCount` **not yet written** |
| Coulomb heavy-pair drift is the self-term (site sum over distinct sites, no self charge) | Derived identity (counting) + comparison | `QOU/Nuclear/CoulombSiteSum.lean` (sorry-free), PR 11819, `2026-12-05-coulomb-site-sum-heavy-drift.md`. Heavy drift is **not** moved by the FCC lattice Green function kernel (PR 12247) |
| FCC site density ρ = √2/a³ | Proved (Lean) | PR 12202 |
| Nucleon SU(4) characters, pair-sum identity | Proved (Lean) | PR 12080 (`nucleon-su4-characters-proved`) |
| Schur–Weyl link (ribbon exponent = full twist + N|λ|) | Conditional theorem; the link itself stays a class | PRs 12198, 12200, 12207; class `UqSU4CasimirOfYoungShape` has no instance |
| Wigner spatial-symmetry ordering inside the 0p contact reading | Derived within the reading | memory note `wigner-ordering-derived` *(not checked against a repo file)* **UNVERIFIED** |
| Two-body pairing channel exists in the algebra: y₍₁,₁₎ = q²/(q²+1)² = 0.2468 > 0 at z_D | Exact (sympy), Reading for its use as the pair channel | `2026-12-05-pairing-scale-from-strand-network.md` |
| Dirac oscillator gives l·s = −2ħΩ for any a, b, independent of q | Exact (sympy, scope-b invariant) | `2026-12-05-shell-knot-per-edge-row-and-dirac-ls.md` |
| Capacitor: the facet capacitance is one object for transfer and attraction (classically); g is the circumcentre separation (DEC premise) | Reading + derived DEC identification; ε is a free datum | PR 12252, `2026-12-05-facet-capacitor-model.md` |
| Cell-consistency d* = 1.4746 λ̄_π given a = λ̄/2 and c(3) = q₀² | Consistency (not a derivation of d) | `2026-12-05-bond-length-d-not-derived.md` |

### 2.3 Measured structure (comparison)

* Budget by class and term: PR 12236 / `2026-12-05-binding-error-budget.md` (this document's main numeric source).
* Liquid-drop projection on A ≥ 16 (model / AME): volume 0.87, surface 0.91, asymmetry 0.54, Coulomb 0.71, pairing 0.17.
* The bulk volume deficit that existed on 2026-12-05 (a_v 0.63 of AME) has been closed by the contact budget to 0.87.

---

## 3. What is open, ranked by impact

Impact is measured on the PR 12236 table (corpus Coulomb, production shell). "Share of squared error" is the diagnostic share a term would remove, not a promise.

| rank | open item | size | scope | blocker | beans / owner |
|---|---|---|---|---|---|
| 1 | Edge-share rule for all A | bias 47.9 MeV, 83 % of SSE; s* = 0.5296 removes 63 % | all; heavy dominates MeV | exponent of z_D^(n_t/n_e) underived; cell count assumed (§4.1) | qou-h1e0, qou-brng; edge-share thread |
| 2 | Asymmetry term and Wigner cusp | 17 MeV rms; model 0.54 of AME coefficient; model cusp 5.49× AME's | N > Z, A ≥ 16 | A-shape of the base falls with A while AME rises; ladder is T_z² only | qou-o16c |
| 3 | Whether the ladder and the edge share can be combined without making light nuclei worse | combined 3.43 / 1.98 %, light A ≤ 20 14.3 → 27.3 % | light, medium | uncapped class in PR 12275 uncompiled (no Lean toolchain there); compiled class carries the capped exponent and gives 5.23 / 4.78 | merge steward; PR 12275 open |
| 4 | Alpha-multiple inter-alpha edges | 8Be − 2·4He = +4.39 vs −0.09 MeV; 4He itself −28.7 % | N = Z, A = 8..40 | no share/cap/node form fixes 8Be, 12C, 16O, 20Ne | "Close nuclear binding accuracy gaps" thread |
| 5 | Coulomb scale and bond length d | corpus column 0.71 of liquid drop | heavy | d and c(A) one datum; needs repulsive partner, ε, m_N/m_π | qou-mbfv |
| 6 | Shell term (N = 50, 82, 126) and spin-orbit factor | 6.8 MeV rms shape; net +6.7 % squared error outside A = 16..20 | heavy, near magic | factor 1/2 not derived; gaps need a surface term | qou-jn4w |
| 7 | Pairing | 0.41 MeV rms, 0.06 % SSE | even-even, odd-odd | size ×29.7 | qou-r6r0 |
| 8 | Light nuclei 2H, 3H | 2H −48.8 %, 3H −29.8 % | A ≤ 3 | not a twist; scale E⁺ carries A ≤ 3 | issue 12117 |
| 9 | Composite β Q error depends on binding difference | 99 % of composite β⁻ error is binding difference (accuracy campaign, 2026-12-04) | β Q values | follows from items 1–2 | beta thread (PR 12144 open) |

### 3.1 Why percent and MeV rank differently

Light nuclei have the worst percent and almost no MeV error; heavy nuclei the reverse. A fix that lowers the mean percent (light-weighted) can raise the MeV error, and the reverse. PR 12275 is an example: heavy improves 3.35 → 1.98 %, light doubles. Always report both a mean and a weighted number, and a light/medium/heavy split.

---

## 4. What has been tried and failed (do not repeat)

All entries scope (a): "this construction alone does not do it as tested". They do not exclude an ingredient. Each preregistration was committed before the run.

### 4.1 Edge-share exponent (the rule that decides rank 1)

| PR | construction | result |
|---|---|---|
| 12136 | lone-edge share from Stokes walk | gives 1/2 = z_D(q = 1); fixes ²H, ³H, ⁴He only partly |
| 12151 | edge share by triangle count t (R4 = min(1, 2/t), E1, E2, E3 = z_D^max(0, t−2)) | **no rule passes all three checks**; E3 best shape but post hoc; bulk s* matches z_D to 0.2 % at A ≥ 28 and climbs to ≈ 1 below |
| 12159 | S5 vs S6 variants on 2548 nuclei *(title only)* | no new rule |
| 12238 | s = z_D^(n_t/n_e) uncapped, N3 | **3.92 %** mean (heavy 3.35 %); medium narrowly misses 4.2 % (4.59 %); exponent underived |
| 12242 | Markov step per cell, five cell counts | reduces exponent to a cell count; only n_t and n_t + n_tet pass the bulk checks; every count that repairs ⁴He over-binds the bulk (+6 to +26 %) |
| 12245 | Tait word: does a triangle add one crossing? A ≤ 8 | triangles add no crossing of their own |
| 12251 | face-lettered Tait word, A ≤ 8 | exponent not recovered |
| 12264 | Y–Δ fresh-strand face letter, A ≤ 5 | one crossing gives z_D **per face**, the star does not |
| 12267 | edge share from network impedance (NL, NZ1, NZ4), 2548 nuclei | not supported; NZ1 = NZ4 by Foster's theorem (a count, not an impedance fact); the direct-current fraction is a wrong scale |
| 12272 | weighted, face and response-matrix networks | none supported |
| 12140 | input-alignment averaging for bond shares *(memory note: no ordering of 0.98 > 0.90 > 0.61)* | no rule |
| 12252 | capacitor share | clamped-potential reading gives share 1 per facet; t-dependence appears only where charge-limited; a linear three-capacitor network **fails** (S2) |

Lesson recorded across these: s tends to 1 for few cells and to z_D for many, and the transition is smooth in the nucleus; because the strong budget is edges + cells, s is partly the split between those terms, which a per-edge rule cannot see.

### 4.2 Alpha multiples and inter-alpha edges

| PR | construction | result |
|---|---|---|
| 12225 | Elhatisari et al. alpha-multiple test (ten-paper ingest) | FAIL: Δ₂ = B(8Be) − 2B(4He) = +4.39 MeV vs −0.092; 4He itself −28.7 % |
| 12229 | D(n·alpha) under share variants | inter-alpha edges carry the 8Be over-binding; s = z_D moves alpha multiples 12.6 → 4.3 % but ruins heavy |
| 12232 | degree cap, cells off, flat-share solve | no flat share fits |
| 12240 | mpf accumulation follow-up | no value moved |
| 12269 | node weight budget variants | all negative |
| 12280 (open) | alpha-contact term | negative: bridge edges (edges in no tetrahedron) carry the 8Be sign error; zeroing them overshoots; no variant passes (PR body; audit not read) |

### 4.3 Asymmetry

| PR | construction | result |
|---|---|---|
| 12110 | levers on the charge-symmetric base | uniform strong deficit dominates; placement levers do not close it |
| 12273 | shortfall after the derived ladder | curvature share 0.28 → 0.66; P3 monotone half **failed** (band medians +6.3, −24.1, −39.1, −37.5: saturates at A ≈ 120, opposite sign at A 16–40); no band reaches 0.9; model cusp 5.49× AME's |
| 12275 (open) | ladder + uncapped share | 3.43 / 1.98 %, light doubles |

Note: PR 12273 used a_kin = 8.025 MeV; the production ladder is 11.673 MeV (correction in PR 12275). The 0.28 → 0.66 figure is therefore for the 8.025 MeV ladder.

### 4.4 Spin-orbit factor 1/2 and shell

PRs 12145, 12192, 12210, 12215, 12216, 12217, 12262 and the earlier N43 series. Summary:
* W1 (equal average of two orientation sectors) gives 1/2 exactly but PR 12216 shows the algebra does not supply the equal weight; W2 (Markov trace weight τ(P₊) at z_D) gives 0.7527; W3 (tanh(λ/2) = 1/(q+1)) gives 0.4739. **No derivation of 1/2.**
* Dirac oscillator gives |C| = 2, about 36× the 5He-supported value; needs a reduction ≈ (q₀−1)/4, nothing found supplies it.
* Pieper–Wiringa: the two-body force carries 0.50, 0.38, 0.34, 1.06 of splittings, so a universal 1/2 is not what the literature shows.
* Knot-per-closure rule saturates (377 of 384 sites give exponent 3) and hits 0 of 8 closures; 3 of 9 Td orbit closures is chance level.
* Composite β residual has no shell-closure locus (PR 12046).
* Shell shape: 19 passes D1–D19 in bean qou-jn4w (PRs 11271, 11756, 11773, 11791, 11809); open items are the depth rule, a derived deformation stiffness and the shell-free macroscopic base.

### 4.5 Coulomb and bond length

* PR 11819: site sum with d = 3/2 λ̄_π, a = λ̄_π/2 fixes the heavy drift's origin (self-term) but ³H/³He becomes −22.2 % (vs +0.8 % for c = q₀²); only ⁷Li/⁷Be improves (−2.4 %).
* PR 12247: the FCC lattice Green function kernel does not move the heavy drift.
* PR 12152: d and c(A) are one datum; the strand-cluster expansion minimum at 3/2 is a truncation artifact (N = 3 gives ln(9/2) = 1.504, N = 5, 7, 9 give 1.16, 0.96, 0.83; no minimum at all orders); L2 constant skin refuted.
* `2026-12-05-bond-length-d-not-derived.md`: d* = 1.4746 follows from two Conditional rulings with a 1.7 % residual; 3/2 and q₀⁴ are on opposite sides of it. Selecting either is selection.
* Corpus Coulomb replaced by a fitted a_C = 0.447 MeV lowers the mean (6.11 → 4.23 %) by absorbing the under-binding; the fitted value is *smaller* than corpus, so it is not evidence for a Coulomb fix.

### 4.6 Pairing

* Five scale trials T1–T5 (`2026-12-05-pairing-scale-from-strand-network.md`) all fail on size (best ratio to AME Δ₃ 0.43 / 0.48 / 0.62 for T4; the others ≤ 0.12); slope of the shape Ω_F/A (−0.227) matches data (−0.232). Needed strength ≈ 29.7·ε/A, flat across bands.
* PRs 12132, 12149 (open, titles only): surface fractions do not explain the A-shape; step vs smooth shell capacity explains about half.
* Literature: q-Casimir direction R = D_q/D₁ ≥ 1 and nondecreasing in A (1.004 at A = 8, 1.38 at A = 40): a direction, not a size.

### 4.7 Other binding probes

* Connected-channel runaway for A ≥ 5 is binding only in the Pauli-forbidden block; Pauli column cap negative (PRs 11771, 11815 *(title only)*; `a3-pauli-column-cap`).
* Twist/framing does not restore ²H/³H binding; the A ≤ 3 binding is carried by the scale E⁺ (`2026-12-05-light-nuclei-twist-test.md`).
* Outside kinetic route for the volume term: scope-(a) negative (PR 11764).
* Pasquier–Saleur / open TL chain: gapped regime at q₀ > 1, surface energy ≈ 0.81, no binding content; a theorem linking the Jones–Markov trace to the chain ground energy is missing.
* Bezdek–Reid contact ceiling: model edge counts are 0.28–0.79 of the ceiling; passes, not binding.

---

## 5. Error structure in more detail (PR 12236)

### 5.1 By class (production, corpus Coulomb)

| class | n | mean abs % | rms (MeV) | signed (MeV) | share of SSE |
|---|---|---|---|---|---|
| all | 2542 | 6.11 | 52.7 | −47.9 | 100 % |
| light A ≤ 20 | 95 | 15.8 | 13.5 | −5.8 | 0.24 % |
| alpha multiples | 9 | 12.6 | 23.0 | −21.9 | 0.07 % |
| medium 20 < A < 60 | 325 | 11.4 | 43.8 | −38.2 | 8.8 % |
| heavy A ≥ 60 | 2122 | 4.87 | 55.0 | −51.3 | 90.9 % |
| near magic | 974 | 7.75 | 51.8 | −46.9 | 36.9 % |
| N = Z | 41 | 11.3 | 40.6 | −35.8 | 0.96 % |
| N > Z | 2391 | 5.53 | 53.1 | −48.5 | 95.4 % |

Parity classes (even-even, odd-A, odd-odd) all have 6.0 to 6.2 % mean error: the error is not a pairing error.

### 5.2 Edge-share sensitivity (everything else fixed)

| share | all | light | alpha | medium | heavy | near magic |
|---|---|---|---|---|---|---|
| 1/2 (production) | 6.11 % | 15.8 | 12.6 | 11.4 | 4.87 | 7.75 |
| z_D(q₀) = 0.6127 | 7.88 % | 13.9 | 4.3 | 4.2 | 8.2 | 7.06 |
| best single s* = 0.5296 (fit; diagnostic) | 3.73 % | 14.7 | 10.2 | 8.9 | 2.44 | 5.13 |
| z_D^(n_t/n_e) uncapped (PR 12238) | 3.92 % | | | 4.59 | 3.35 | |

### 5.3 Combined states (PR 12275, open; from its body)

| assembly | mean / weighted |
|---|---|
| production | 6.11 / 4.55 |
| edge share alone (uncapped) | 3.92 / 3.90 |
| ladder alone | 11.17 / 9.06 |
| **ladder + edge share (uncapped)** | **3.43 / 1.98** (heavy 1.98; light A ≤ 20 14.3 → 27.3 %) |
| ladder + edge share, compiled capped class | 5.23 / 4.78 |

The compiled Lean class in production carries the **capped** exponent. PR 12275's body says its new uncapped class was uncompiled. **Update (coordinator, 2026-12-06 00:03Z, not re-verified by me):** the class `EdgeShareIsMarkovPowerOfCellsUncapped` has since been compiled lean-direct with axioms propext, Classical.choice, Quot.sound only, after a probe precision fix, and PR 12275 has since **merged** (GitHub, checked 2026-12-06 00:05Z). Wiring is still a separate, Conditional step.

### 5.4 Residual regressions (diagnostic, shapes are collinear)

After the best volume + surface fit (removes 89.4 % of squared error, rms 52.7 → 17.2 MeV): asymmetry unique share 23.2 %, "Coulomb shape" 22.8 % (collinear with asymmetry, fitted coefficient only 0.027 MeV, do not read as a Coulomb error), shell distance 3.3 %, pairing 0.06 %. All four together reach rms 14.3 MeV. A fitted volume + surface + asymmetry strong part reaches 1.95 % mean (rms 9.1 MeV) as a floor for a smooth strong part, but worse at light and N = Z.

---

## 6. Highest-impact gaps and recommended next attack

These are recommendations, marked as my judgement. Each is scope (a) until a derivation exists.

### 6.1 Edge-share exponent (rank 1)

* **State.** n_t/n_e fits (3.92 %), the bulk limit is z_D, the few-cell limit is 1/2 (lone edge). Derivation missing.
* **What has been excluded as sole mechanism.** Per-edge rules (12151), Markov step per triangle (12242), Tait crossings (12245, 12251, 12264), network readouts (12267, 12272), capacitor (12252).
* **Recommended attack.** (1) The one observation that no test has contradicted is that s is a property of the *complex*, not of an edge. Derive a state-sum weight of the whole complex whose geometric mean over edges gives the exponent; the Markov property is per strand, so count strands in the folded word, not triangles. (2) Failing that, write the exponent as a Lean class (a sibling of `BondShareIsContactCount`) and wire as Conditional with the compiled uncapped form, which needs a lean-direct check. (3) Do not spend more effort on per-edge weights or network readouts; seven attempts agree they cannot see it.
* **Risk.** Selecting n_t/n_e because it fits is selection against the target.

### 6.2 Asymmetry (rank 2)

* **State.** The derived Pauli ladder gives the sign and about the right size at light A (over-capture 1.09 at A 16–40) but under-captures at A ≥ 91 (0.51, 0.59). The model's c₂A falls with A (−44.2, −30.3, −13.2, −16.1) while AME's rises (−75.2, −78.8, −86.6, −102.7). Model cusp 5.49× AME's.
* **Recommended attack.** The cusp and the A-shape are separate defects. For the cusp, the model's isospin dependence is a cusp from the cells (−21.5 of −25.6 MeV in c₂A), not a Casimir: test whether the single-Casimir (ratio 1) shape follows from the two-coupling class `nucleon-su4-two-coupling` with the S = 0 coupling fixed. For the A-shape, a surface-symmetry term a_A(A) = a_V/(1 + kA^(−1/3)) is the literature form; the corpus needs a derivation of k from the surface term, not a fit.
* **Dependency.** Do not combine ladder and share (PR 12275) into production before the light-nucleus doubling is explained.

### 6.3 Alpha clusters (rank 3)

* **State.** 8Be − 2·4He = +4.39 MeV against −0.09 (the inter-alpha edges carry an over-binding, PR 12229), while the alpha class as a whole is 12.6 % mean error under production. s = z_D repairs alpha and medium nuclei at the cost of heavy.
* **Recommended attack.** The same smooth-transition structure as §6.1: inter-alpha edges are the edges of the *few-cell* regime. A derived rule for the edge share should reproduce alpha multiples as a by-product; if it cannot, an alpha-contact term in the Hafstad–Teller form (constant per alpha–alpha contact) with a derived count is the next candidate. The alpha-contact term is now PR 12280 and is **negative**: the 8Be sign error sits on bridge edges (edges in no tetrahedron); zeroing them overshoots and no variant passes. So the contact-term route is also closed as tested; the open question stays the smooth few-cell to many-cell transition of §6.1.

### 6.4 Coulomb and d (rank 5)

* **State.** d and c(A) are the same datum; both Conditional inputs (cell q₀², range λ̄/2) leave a 1.7 % residual; the energy-to-length map needs a nucleon-to-pion mass ratio or a bond stiffness the corpus does not derive (absolute mass was excised, 2026-08-11).
* **Recommended attack.** Treat d as a named free datum with a Lean class and state its effect on the mean error; the heavy Coulomb column (0.71 of liquid drop) moves the binding only after the strong part is fixed, because the strong deficit masks it (PR 12049: symmetric strong term exposes the weak Coulomb column).

### 6.5 Shell and spin-orbit (rank 6)

* **State.** No rule beats zero near magic numbers (+1.0 %); production shell worsens SSE by 6.7 % outside A = 16..20.
* **Recommended attack.** The sign test first: score dB_shell against the AME shell correction on the magic ± 2 set only. If no derived rule beats zero, demote the shell to a free-datum Conditional row and stop the 1/2 hunt, because the literature does not support a universal 1/2.

### 6.6 Pairing (rank 7)

* **State.** Cannot move the mean; matters for odd-even staggering (PR 12147 *(closed, not merged)*: P = 1.2785 MeV gives 42/56/75 % of AME staggering).
* **Recommended attack.** Derive the pair strength from the already-existing channel (y₍₁,₁₎ = 0.2468) with the Ω_F/A shape; the missing factor ≈ 29.7 is the open item. Score on staggering only.

---

## 7. Neighbouring gaps (short)

### 7.1 β-decay and the Q_β factor

* Free-neutron Q_β: needed multiplier on the Markov base is **2.2360116**, within 2.5e-5 of √5 (2.2360680). Chance expectation of such a match in the family counted is 0.0035, but the family was chosen after the target, so this is a flag, not a derivation (`2026-12-05-qbeta-needed-multiplier-sqrt5-flag.md`). PR 12157 did not explain it by a √5 part.
* The Q_β / m_n / Δ_pn rows are the binding difference and the n–p unit, not the lepton sector. Dashboard rows (from `per-observable-100x-status.witness.json`, quoted in `2026-12-05-mass-accuracy-gap-status.md`): Q_β error 5.528e8 ppb (miss ×1.138e8); m_n 4.603e5 ppb (×9.009e7); Δ_pn 3.344e8 ppb (×7.711e7).
* Composite β⁻ error is 99 % the binding difference; no shell-closure locus (PR 12046). Beta accuracy table on the contact-budget binding is open (PR 12144).
* y₃ / ε positive Markov traces, E₀ form, N1 phase (qou-pdix): see `2026-12-05-qbeta-*` audits; literature gives no result.

### 7.2 Isospin split and SU(4) scale

* The pair scale g and SU(4) offset κ are the U-1 premise (PRs 12085, 12087, 12097); the deuteron as target for g was run backward (PR 12097). The sign test of the np splitting is one label bit (`2026-12-05-np-splitting-sign-is-one-label-bit.md`). **Free datum.**

### 7.3 Capacitor scale

* ε, g, δ are free (bean qou-fcep). PR 12252 gives the plate gap by the DEC reading (circumcentre separation); ε stays free; the folded geometry fixes area, dihedral angle and the log prefactor but not the gap δ (C_w varies 1.77× between δ = 10⁻³⁵ and 10⁻²⁰). A value of δ chosen to reproduce a corpus number is a fit.

### 7.4 Mass tower and electron origin

* m_μ miss ×970.2 (211.2 ppb); m_μ/m_e = Vol(4₁)/ħ_q² is the CAL-2 proxy, the miss is the 11.6 ppb μ–p pin tension. A closure needs a derived correction of ≈ 2.1e-7 relative; none in the corpus.
* Electron L·W = 1/(2q²): four negative passes (single traces 0/18, f-sum zero in tracial state, e-weighted functional not positive, one-magnon L = 1) (`qou-2k68`, `qou-ku91`). m_s/m̂ not derived (PR 11808). m_τ/m_e measurement-limited. M1–M6 mass-tower items have live owners; see `2026-12-05-mass-tower-milestone-inventory.md`.

### 7.5 Strangler and boundary debt

* Strangler milestones (qou-ifwe) and the boundary blind-spot detector work live in `docs/audits/2026-12-05-*strangler*` and project files `boundary-blind-spot/`. I did not audit their state for this document. **UNVERIFIED.** Constructive-strata census files are in the project folder under `constructive-strata-2026-12-05/`.

---

## 8. What I could not verify

* The beans (`cat/cat-harness/beans`) were not mounted in this container. Bean ids come from the PR text, audit files and the project memory index, not from reading the beans. Bean state (todo, in-progress, completed) is therefore not stated here.
* The coordinator's lead "production edge share 1/2, cap min(z_D, 6/degree)": the repo code (`strong_contact_budget_mev`) uses share 1/2 with **edges not capped**, cells capped by min(1, 3/deg). A cap of 6/degree appears only as the retired BACKUP row ("one fundamental port per bond, cap min(1, 6/deg)") and the W6 row. I could not locate a production rule with `min(z_D, 6/degree)`. **Resolution:** the document is right about production. Where I found it: `computations/tetrahedral_3d_simplicial_binding.py` (`strong_contact_budget_mev`, lines ≈ 832–860: `s = 1/2`, `e_uncapped` for edges; `CAP_PORTS = 3` for cells) and `computations/scorecard_epistemic_status.py` (rows `binding_contact_budget` and the retired BACKUP "cap min(1, 6/deg)"). The `6/deg` cap is the retired one-port-per-bond rule (mean 8.1 %, `2026-12-05-binding-scale-u1-kinetic-term.md`) and the W6 row. The `min(z_D, …)` capped form the lead may mean is the **exponent** cap min(1, n_t/n_e) of the compiled edge-share class (PR 12238, N1), not a production rule. Not verified beyond that.
* PR 12275 numbers are from the PR body only; its audit file `2026-12-05-ladder-plus-edge-share.md` is not on main.
* PR 12280's result is from its body only (one line); I did not read its audit.
* The compile status of `EdgeShareIsMarkovPowerOfCellsUncapped` is the coordinator's report; PR 12275's own body still says uncompiled.
* PRs 12147 (closed, unmerged), 12159, 12132, 12149 are known from titles only here.
* No numbers were recomputed in this session. Every figure is quoted from the audit, PR body or witness named beside it.

## 9. Sources

`2026-12-05-binding-error-budget.md`, `-binding-error-structure.md`, `-strong-volume-deficit-map.md`, `-port-cap-is-the-valence-budget.md`, `-edge-share-by-triangle-count.md`, `-markov-step-per-cell-exponent.md`, `-edge-share-from-network-impedance.md`, `-lone-edge-share-stokes-walk.md`, `-facet-capacitor-model.md`, `-asymmetry-term-on-the-contact-budget-base.md`, `-asymmetry-shortfall-ladder-and-shape.md`, `-n43-factor-half-derivation.md`, `-shell-knot-per-edge-row-and-dirac-ls.md`, `-pairing-scale-from-strand-network.md`, `-coulomb-site-sum-heavy-drift.md`, `-bond-length-d-not-derived.md`, `-bond-length-cell-from-fixed-d.md`, `-light-nuclei-twist-test.md`, `-qbeta-needed-multiplier-sqrt5-flag.md`, `-mass-accuracy-gap-status.md`, `-literature-and-gaps-table.md`, `computations/scorecard_epistemic_status.py`, `computations/probes/contact_dependent_budget/PREREGISTRATION.md`, and PR bodies 12115, 12238, 12275 (via `gh`).
