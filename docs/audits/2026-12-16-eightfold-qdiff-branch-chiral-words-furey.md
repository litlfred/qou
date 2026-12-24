# Wave-13B Eightfold Way Derivation-Gap Audit: Branch-Locus Automorphism Invariance & $q$-Difference Prolongation Wall (`qou-d8de`), Chiral Fermion Braid Words (`qou-h0zz`), and Division-Free Furey $R[i] \otimes \mathbb{O}_R$ Minimal-Ideal Obstructions (`qou-s4xb`)

- **Date:** 2026-12-16
- **Epic:** `qou-8lxd` (Eightfold Way Derivation-Gap Drain)
- **Beans Drained:**
  - `qou-d8de` — *GAP W1: construct the $q$-difference prolongation $D_q$ from the color spectral curve $\Sigma$ (closing the remaining branch-locus automorphism prose link, cleared palindromic lift & reciprocal quotient cubic, and DVRSZ twisted-gauge rigidity)*
  - `qou-h0zz` (and `htw2`) — *V6: braid words per chiral fermion — framed lepton vs Borromean baryon words, writhe-sign hypercharge non-factorisation, and shared-quark-word determinant-square obstruction*
  - `qou-s4xb` — *Furey $\mathbb{C} \otimes \mathbb{O}$ minimal left ideals: Stage-`T2` `[CommRing R]` division-free formalisation and tower flavour/chirality embedding test*
- **Tracking Issue:** `#15293`
- **Deliverables (`4` net-new files, `0` edits to existing tracked files or baselines):**
  - Stage-`T2` Lean 4 module: `folio/quantum-observable-universe/lean/QOU/EightfoldWay/QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals.lean` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` unproved goals, `0` custom axioms, `0` coordinate-array or post-transcription linear-map types, `0 Classical`, `0` division-ring hypotheses, `0` empirical decimal literals)
  - 85-dps exact verification probe: `computations/eightfold_way/eightfold_qdiff_branch_chiral_words_furey_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` `float64` entry points, `0` `nonexact-compute` hits)
  - 85-dps stamped witness: `computations/eightfold_way/eightfold-qdiff-branch-chiral-words-furey.witness.json`
  - Audit report: `docs/audits/2026-12-16-eightfold-qdiff-branch-chiral-words-furey.md`

---

## 1. Executive Summary

| Bean | Mathematical Target | Stage-`T2` Lean Theorem(s) & Zero-Instance Premise Carrier | Outcome (`selected = "none"`, `0` fits) |
| :--- | :--- | :--- | :--- |
| **`qou-d8de`** | Close the last unformalised prose link of W1 (*"an automorphism of $\Sigma$ permutes the branch locus"*), upgrade the palindromic elliptic-involution lift $\tilde{\iota} : (X, z) \mapsto (X/z, 1/z)$ and reciprocal quotient cubic $16 w^3 + 24 w^2 - 13 w + 2$ to `[CommRing R]`, prove DVRSZ scalar twisted-gauge non-stability for $t > 1$, and isolate the open $q$-jet prolongation premise | `cubicDisc_pullbackAffineScale_and_branch_locus_invariance`, `colorCubic_cleared_palindromic_lift_and_reciprocal_quotient`, `dvrsz_twisted_gauge_cubic_nonstability`, `QDifferenceJetBundleProlongationPremise` (`0` instances), `qdiffProlongationPremise_two_step_and_classical_exclusion` | **Final W1 prose link closed at Stage `T2`; open $q$-jet bundle lift honestly isolated.** Proves $\mathrm{disc}_X(\mu P(\alpha X + \beta)) = \mu^4 \alpha^6 \mathrm{disc}_X(P)$ over any `[CommRing R]`, so unit $(\mu, \alpha)$ fibrewise automorphisms preserve $\mathrm{disc}_X = 0$; upgrades `z^6 D(z⁻¹) = D(z)` and $D(z) = z^3(16 w^3 + 24 w^2 - 13 w + 2)$ from `[Field]` to `[CommRing R]`, proves DVRSZ twisted gauge forces $X^3 = 0$ for all $t > 1$, and keeps `QDifferenceJetBundleProlongationPremise` at `0` instances. |
| **`qou-h0zz`** (`htw2`) | Formalise 1-component framed lepton $B_3$ braid words vs 3-component Borromean baryon words, mirror-free writhe sign $L(\beta) = \mathrm{sign}(w)$ & $Y = B - L$ non-factorisation through writhe, and the shared-quark-word $\det M_u \cdot \det M_d = (\det M_0)^2 \ge 0$ obstruction | `framed_lepton_vs_borromean_braid_word_properties`, `writheSignLepton_and_hypercharge_nonfactorisation`, `shared_quark_word_det_product_is_nonneg_square`, `ChiralQuarkFockSlotBraidPremise` (`0` instances), `chiralQuarkPremise_nucleon_totals_and_chiral_separation` | **Lepton-word half & writhe non-factorisation proved; shared-quark-word obstruction proved; chiral quark Fock-slot bridge isolated.** Proves $\beta_\nu = \sigma_0 \sigma_1$ ($w = +2$) vs mirror $\bar{\beta}_\nu$ ($w = -2$) forces constant strand framing via 3-cycle transitivity while $\beta_B = (\sigma_0 \sigma_1^{-1})^3$ ($w = 0$, $\pi = \mathrm{id}$) admits `{0,1,1}`/`{-1,0,0}`; proves $3Y = 3B - 3\,\mathrm{sign}(w)$ cannot factor through $w$; and proves $\det(K_u M_0)\det(K_d M_0) = (\det M_0)^2 \ge 0$ over `[IsStrictOrderedRing R]` when $K_u K_d = 1$. |
| **`qou-s4xb`** | Upgrade Furey's $\mathbb{C} \otimes \mathbb{O}$ minimal left ideal ladder, $\mathfrak{su}(3)_{e_1}$ colour-blind singlet theorem, ordered-ring $\sqrt{-1}$ obstruction, and $G$-parity flavour obstruction from Stage-`T3/T4` (`[Field K]`, `Matrix`, `Module`) to pure Stage-`T2` `[CommRing R]` (`GaussOctonion16 R`) | `no_sqrt_neg_one_in_strictOrderedRing`, `gaussOctonion_witt_clifford_car`, `gaussOctonion_vacuum_projectors_and_fock_ladder`, `gaussOctonion_su3_singlets_and_gparity_flavour_obstruction`, `FureyTowerFlavourBridgePremise` (`0` instances), `fureyBridgePremise_triplet_not_su3_invariant` | **Verdict (c) proved completely division-free over `[CommRing R]`.** Proves $\forall j \in R,\; j^2 \neq -1$ in strict ordered rings; proves cleared `Cl(6)` CAR $\{2\alpha_a, 2\alpha_b^\dagger\} = 4\delta_{ab}$, `64`-cleared orthogonal vacuum projectors onto $\Omega_u = 1 + i e_1$ and $\Omega_d = 1 - i e_1$, $1 + 3 + 3 + 1 = 8$ Fock grading, exact octonion Leibniz derivations `su3CartanA`/`su3CartanB` whose joint kernel is strictly the leptonic singlet plane $(c_0, c_1, 0,\dots,0)$, and $G$-parity exclusion of chirality-blind $\Omega_u \mapsto \Omega_d$ whenever $2 \neq 0$. |

---

## 2. Stage-`T2` Algebraic Proofs & 85-dps Witness Results

Across the framework $q(x) > 1$ varies locally across cosmic patches; $q_0 = 1.10997858275138080759\dots$ (with spacetime ratio $z_0 = \sqrt{q_0} - 1/\sqrt{q_0} = 0.10438805825918163783\dots$ and reciprocal coordinate $w_0 = z_0 + z_0^{-1} = 9.68402788178318340332\dots$) enters strictly in the companion 85-dps witness as our local proton-pinned ambient patch benchmark.

### 2.1 Section 1 (`qou-d8de`): Closing the Branch-Locus Automorphism Prose Link & Cleared Reciprocal Geometry of $\Sigma$

1. **Closing the remaining prose link of `DilationBranchLocusRigidity` (`cubicDisc_pullbackAffineScale_and_branch_locus_invariance`):**
   In `QOU/MassTheory/DilationBranchLocusRigidity.lean` and the `2026-09-12` progress table of `qou-d8de`, three of four links excluding base/curve dilations on $\Sigma : C_z(X) = X^3 + (z+1)X^2 + (z^2+z+1)X + (z^3+z^2+z+1) = 0$ were formalised in Lean while the first link — *"an automorphism of $\Sigma$ covering a base map permutes the branch locus"* — remained prose. On `GeneralCubic R` ($P(X) = a_3 X^3 + a_2 X^2 + a_1 X + a_0$) over arbitrary `[CommRing R]`, `pullbackAffineScale mu alpha beta P` represents $\mu\,P(\alpha X + \beta)$ and satisfies the universal weight-$(4, 6)$ identity
   $$\mathrm{disc}_X\bigl(\mu\,P(\alpha X + \beta)\bigr) \;=\; \mu^4 \alpha^6\,\mathrm{disc}_X(P).$$
   Whenever $\mu \cdot \mu^{-1} = 1$ and $\alpha \cdot \alpha^{-1} = 1$, $\mu^4 \alpha^6$ is invertible with inverse $(\mu^{-1})^4 (\alpha^{-1})^6$, giving $\mathrm{disc}_X(P_{\mathrm{source}}) = 0 \iff \mathrm{disc}_X(P_{\mathrm{target}}) = 0$ (`2.996e-94` 85-dps residual at $z_0$).
2. **Division-free palindromic involution lift & reciprocal quotient cubic (`colorCubic_cleared_palindromic_lift_and_reciprocal_quotient`):**
   - For $D(z) = 16 z^6 + 24 z^5 + 35 z^4 + 50 z^3 + 35 z^2 + 24 z + 16 = -\mathrm{disc}_X(C_z)$, the elliptic involution $\tilde{\iota} : (X, z) \mapsto (X z^{-1}, z^{-1})$ lifts algebraically over `[CommRing R]` (`z * zinv = 1`) as `pullbackAffineScale (z ^ 3) zinv 0 (colorSpectralCubic zinv) = colorSpectralCubic z`, immediately yielding $z^6 D(z^{-1}) = D(z)$ without `[Field R]`.
   - Over **every** `[CommRing R]` (without even $z \cdot z^{-1} = 1$), $D(z)$ admits the exact cleared reciprocal decomposition
     $$16(z^2 + 1)^3 + 24 z(z^2 + 1)^2 - 13 z^2(z^2 + 1) + 2 z^3 \;=\; D(z),$$
     and $D(z) = z^3\bigl(16 w^3 + 24 w^2 - 13 w + 2\bigr)$ for $w = z + z^{-1}$ (at $z_0$: $D(z_0) = 18.94805301822645204943\dots$, $Q_{\mathrm{rec}}(w_0) = 16657.588658307248866376\dots$, `5.993e-95` residual).
   - At the base involution fixed points $z = \pm 1$, $D(1) = 200 \neq 0$ and $D(-1) = 4 \neq 0$ are unramified; $\tilde{\iota}$ fixes all $3$ sheets over $z = 1$ and the unique sheet $X = 0$ of $C_{-1}(X) = X(X^2 + 1)$ over $z = -1$, accounting for $3 + 1 = 4$ elliptic involution fixed points on genus-$1$ $\Sigma$ ($2g - 2 = 3(-2) + 6 = 0$).
3. **Ordered-ring DVRSZ twisted-gauge rigidity (`dvrsz_twisted_gauge_cubic_nonstability`):**
   Under Di Vizio–Ramis–Sauloy–Zhang eq. (2.4.1) scalar twisted gauge $(a_2, a_1, a_0) \mapsto (t a_2, t^2 a_1, t^3 a_0)$ with $t > 1$ in `[IsStrictOrderedRing R]`, $(t^k - 1) > 0$ for $k \in \{1, 2, 3\}$ forces $a_2 = a_1 = a_0 = 0$ ($X^3 = 0$), excluding $C_z(X)$ at every $z \ge 0$ (at $t = q_0, z = z_0$: $|q_0(z_0 + 1) - (z_0 + 1)| = 0.12145903345489417612\dots > 0$) and leaving `QDifferenceJetBundleProlongationPremise` honestly un-instantiated (`0` instances, `selected = "none"`).

### 2.2 Section 2 (`qou-h0zz` & `htw2`): Framed Chiral Lepton vs Borromean Baryon Braid Words & Shared-Quark-Word Determinant Square

1. **Mirror-free braid writhe & transitive lepton framing vs Borromean identity permutation (`framed_lepton_vs_borromean_braid_word_properties`):**
   - `b3Mirror` negates `b3Writhe` on every $B_3$ word, so $\beta_\nu = \sigma_0 \sigma_1$ ($w = +2$) and $\bar{\beta}_\nu = \sigma_0^{-1}\sigma_1^{-1}$ ($w = -2$) are separated by mirror despite both closing to the 1-component unknot (`LeptonNumberCarrierChirality`).
   - Because $\beta_\nu$ induces the transitive 3-cycle `(0 ↦ 1 ↦ 2 ↦ 0)`, any component-constant strand framing $t : \mathrm{Fin}\;3 \to \mathbb{Z}$ satisfies $t_0 = t_1 = t_2$, whereas $\beta_B = (\sigma_0 \sigma_1^{-1})^3$ has $w = 0$ and **identity** permutation, leaving `{0, 1, 1}` ($u$) and `{-1, 0, 0}` ($d$, ribbon-equivalent to `{-1, -1, 1}` via $q^{-1} q^{-1} q = q^{-1}$) unobstructed.
2. **Dissolving the $L = \mathrm{sign}(w)$ vs $Y = B - L$ writhe-independence tension (`writheSignLepton_and_hypercharge_nonfactorisation`):**
   `clearedThreeYLH threeB w = threeB - 3 * writheSignL w` reproduces $(-3, +3, -3, +3, 0, +1)$ across $(\nu_L, \bar{\nu}_R, e_L^-, e_R^+, \text{gluon}, Q_L)$ and provably does **not** factor through $w$ alone because `threeB` varies (`0` on the gluon unit vs `1` per Borromean quark) at fixed $w = 0$.
3. **Shared $u/d$ strand-word determinant-square obstruction (`shared_quark_word_det_product_is_nonneg_square`):**
   On coordinate-array-free `End3Quark R`, whenever $M_u = K_u M_0$ and $M_d = K_d M_0$ share the 3-generation strand-word operator $M_0$ and differ only by reciprocal weak-isospin weights $K_u \cdot K_d = 1$ ($K = q^{2 T_3}$),
   $$\det(K_u M_0)\cdot \det(K_d M_0) \;=\; (K_u K_d)^3 (\det M_0)^2 \;=\; (\det M_0)^2 \;\ge\; 0$$
   over every `[IsStrictOrderedRing R]` (`0.0` 85-dps residual at $q_0$, with $(\det M_0)^2 = 1.71720088316835305740\dots > 0$), leaving `ChiralQuarkFockSlotBraidPremise` un-instantiated (`0` instances, `selected = "none"`).

### 2.3 Section 3 (`qou-s4xb`): Stage-`T2` `[CommRing R]` Division-Free `GaussOctonion16 R` & Tower Embedding Obstructions

1. **Ordered-ring $\sqrt{-1}$ obstruction (`no_sqrt_neg_one_in_strictOrderedRing`):**
   In any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (including bare $\mathbb{Z}[q, q^{-1}] \subset \mathbb{R}$), $j^2 \ge 0 > -1$ proves $\forall j \in R,\; j^2 \neq -1$, so Furey's complexified octonions require adjoining the quadratic extension `GaussR R = R[i]/(i^2 + 1)`.
2. **Division-free `Cl(6)` CAR, `64`-cleared vacuum projectors, and $1 + 3 + 3 + 1 = 8$ Fock grading (`gaussOctonion_witt_clifford_car`, `gaussOctonion_vacuum_projectors_and_fock_ladder`):**
   On 16-component `GaussOctonion16 R` (`0 [Field]`, `0 Matrix`, `0 Module`, compiling in milliseconds at default heartbeats because $i^2 = -1$ is reduced directly in `GaussR.mul`):
   - `{2\alpha_a, 2\alpha_b} = 0`, `{2\alpha_a^\dagger, 2\alpha_b^\dagger} = 0`, and `{2\alpha_a, 2\alpha_b^\dagger} = 4\delta_{ab}` (`3.745e-96` max 85-dps residual);
   - `(64 \omega \omega^\dagger)(x) = 32(x_0 - i x_1)\,\Omega_u`, `(64 \omega \omega^\dagger)^2 = 64\,(64 \omega \omega^\dagger)`, `(64 \omega \omega^\dagger)(64 \omega^\dagger \omega) = 0`, `(4 N)(\text{fock } k) = 4\,\mathrm{level}(k)\,\text{fock } k$ (`[0,1,1,1,2,2,2,3]`), and $G^2 = \mathrm{id}$ with $G(\Omega_u) = +\Omega_u$, $G(\Omega_d) = -\Omega_d$ (`0.0` 85-dps residual).
3. **Exact $\mathfrak{su}(3)_{e_1}$ Cartan derivations, colour-blind singlet plane, & $G$-parity flavour obstruction (`gaussOctonion_su3_singlets_and_gparity_flavour_obstruction`):**
   - `su3CartanA` ($R_{56} - R_{24}$) and `su3CartanB` ($R_{24} - R_{37}$) satisfy the full octonion Leibniz derivation identity $D(x \cdot y) = D(x)\cdot y + x\cdot D(y)$ and $D(e_1) = 0$ (`7.491e-96` max 85-dps residual);
   - Over **every** `[CommRing R]` (`0` division!), $\mathrm{su3CartanA}(x) = 0 \land \mathrm{su3CartanB}(x) = 0 \iff x_{c_2} = \dots = x_{c_7} = 0$, proving every colour-invariant image lands strictly in the 2-component leptonic singlet plane $\mathrm{span}(1, e_1)$ and kills all 6 quark/antiquark Fock states;
   - Whenever $(2 : R) \neq 0$, **no** $G$-commuting (chirality-blind) map $F$ can satisfy $F(\Omega_u) = \Omega_d$, isolating `FureyTowerFlavourBridgePremise` (`0` instances, `selected = "none"`).

### 2.4 85-dps Witness Summary Table (`eightfold-qdiff-branch-chiral-words-furey.witness.json`)

| Assertion Name | Computed Residual | Expected | Tolerance | Verdict |
| :--- | :--- | :--- | :--- | :--- |
| `qou_d8de_cubic_disc_affine_pullback_branch_invariance_85dps_check` | `2.99627287e-94` | `0.0` | `1.0e-85` | **PASS** |
| `qou_d8de_palindromic_lift_reciprocal_cubic_and_dvrsz_nonstability_85dps_check` | `5.99254573e-95` | `0.0` | `1.0e-85` | **PASS** |
| `qou_h0zz_framed_b3_words_multiset_normal_form_and_hypercharge_check` | `0.0` | `0.0` | `0.0` | **PASS** |
| `qou_h0zz_shared_quark_word_det_product_square_and_ribbon_cancel_85dps_check` | `0.0` | `0.0` | `1.0e-85` | **PASS** |
| `qou_s4xb_gauss_octonion16_witt_cl6_car_85dps_check` | `3.74534108e-96` | `0.0` | `1.0e-85` | **PASS** |
| `qou_s4xb_vacuum_projectors_fock_ladder_and_chirality_grading_85dps_check` | `0.0` | `0.0` | `1.0e-85` | **PASS** |
| `qou_s4xb_su3_cartan_derivations_and_singlet_gparity_obstruction_85dps_check` | `7.49068217e-96` | `0.0` | `1.0e-85` | **PASS** |

---

## 3. Literature Checked

1. **L. Di Vizio, J.-P. Ramis, J. Sauloy & C. Zhang (2004)**, *"Équations aux $q$-différences"*, Astérisque **296**, 115–190 (§2.4–2.5, eq. (2.4.1)) — defines twisted $q$-gauge equivalence $B = (\sigma_q F)^{-1} A F$, under which scalar gauge $F = z^k \cdot I$ rescales $A \mapsto q^{-k} A$ and moves non-nilpotent characteristic cubics (`dvrsz_twisted_gauge_cubic_nonstability`).
2. **J.-P. Ramis, J. Sauloy & C. Zhang (2013)**, *Local Analytic Classification of $q$-Difference Equations*, Astérisque **355** (§2.1.1 & §6.3) — local classification of $q$-difference modules via Newton polygons, Birkhoff connection matrices, and vector bundles over the Tate elliptic curve $\mathbb{C}^*/q^{\mathbb{Z}}$.
3. **C. Furey (2016)**, *Standard Model Physics from an Algebra*, PhD Thesis, University of Waterloo, `arXiv:1611.09182` (§6.6–6.8, eqs. (6.19)–(6.21), held in `library/arxiv-1611.09182v1/`) — constructs the Witt ladder operators $\alpha_j, \alpha_j^\dagger \in \mathbb{C}\otimes\mathbb{O}$, rank-one idempotents $\omega\omega^\dagger$ and $\omega^\dagger\omega$, and minimal left ideals $S_u, S_d$ decomposing as $1 \oplus 3 \oplus \bar{3} \oplus 1$ under $\mathfrak{su}(3) \subset \mathrm{Der}(\mathbb{O})$.
4. **J. C. Baez (2002)**, *"The Octonions"*, Bulletin of the American Mathematical Society **39**(2), 145–205 (`arXiv:math/0105155`) — cyclic Fano multiplication table $e_a e_{a+1} = e_{a+3}\pmod{7}$ and $\mathfrak{g}_2 = \mathrm{Der}(\mathbb{O}) \supset \mathfrak{su}(3)_{e_1}$ derivation structure (`gaussOctonion_su3_singlets_and_gparity_flavour_obstruction`).
5. **S. O. Bilson-Thompson (2005)**, *"A topological model of composite preons"*, `arXiv:hep-ph/0503213` — 3-strand framed helon twist normalisation $Q_{\mathrm{twist}} = (\sum_{i=1}^3 t_i)/3$ referenced in `TwistBatteryVacuity` and `qou-h0zz`.

---

## 4. Open Modelling Decisions (Full Six-Part Decision Frame)

### Decision Lead (What Is Being Decided and Why It Requires the Author)

All algebraic obstructions across `qou-d8de` (closing the branch-locus automorphism prose link and DVRSZ spectral-curve exclusion), `qou-h0zz` (shared-quark-word $\det M_u \cdot \det M_d = (\det M_0)^2 \ge 0$ square identity), and `qou-s4xb` (division-free Verdict (c) showing colour-blind tower states land strictly in leptonic singlets while $S_u \leftrightarrow S_d$ is $G$-odd) are now proved at Stage `T2` over `[CommRing R]`. What remains is a framework research-routing decision for the author across the three isolated zero-instance premises: **whether to keep all three open walls tracked as zero-instance Stage-`T2` premise carriers (`QDifferenceJetBundleProlongationPremise`, `ChiralQuarkFockSlotBraidPremise`, `FureyTowerFlavourBridgePremise`) without adding new structural axioms, or select one of the three non-excluded mathematical routes (such as the Ramis–Sauloy–Zhang Tate-curve bundle route for `qou-d8de` or the $\Lambda^{\mathrm{even}}(V \oplus W^*)$ Fock-slot bridge for `qou-h0zz`) for a dedicated research tranche**.

### Option 1 — Keep All Three Open Walls Tracked via Zero-Instance Stage-`T2` Premise Carriers (`selected = "none"`, Zero New Framework Inputs)

- **What it means:** Land this Wave-13B module, 85-dps witness, and audit report with zero edits to existing manuscript content blocks and zero instances on `QDifferenceJetBundleProlongationPremise` (bean `qou-d8de`, the $q$-jet prolongation wall), `ChiralQuarkFockSlotBraidPremise` (bean `qou-h0zz`, distinct chiral quark Fock-slot words), and `FureyTowerFlavourBridgePremise` (bean `qou-s4xb`, Furey $\mathbb{C}\otimes\mathbb{O}$ triplet/flavour bridge).
- **What it costs:** Zero existing-file edits, zero new named choices (`N`-table count unchanged), and zero conflict risk with active Eightfold Way or Stage-`T2` transcription PRs.
- **What it risks:** `conj:qdifference-kernel-prolongation-symbol` and `conj:sm-hypercharge-invariant` remain open research conjectures in the manuscript rather than promoted theorems.
- **What it commits to:** Preserves strict anti-fit / anti-laundering discipline (`AGENTS.md` §3b-cond and `qou-d8de` anti-laundering clause) by recording every proved exclusion in Lean's kernel while refusing to postulate ad-hoc weights or unforced identifications.

### Option 2 — Launch a Dedicated Research Tranche Comparing Genus-1 $\Sigma / \tilde{\iota}$ Against the Ramis–Sauloy–Zhang Tate Curve $E_q = \mathbb{C}^*/q^{\mathbb{Z}}$ (`qou-d8de` Route 3)

- **What it means:** Open a focused research probe testing whether the genus-1 colour spectral curve $\Sigma$ (whose elliptic involution $\tilde{\iota}$ and reciprocal quotient cubic $16 w^3 + 24 w^2 - 13 w + 2$ are now formalised over `[CommRing R]`) enters the binding $q$-difference module as a Newton-polygon / Birkhoff-connection datum over the Tate elliptic curve rather than as a naive DVRSZ twisted-gauge spectral curve.
- **What it costs:** One standalone exploratory Python/Lean research tranche (~1–2 sessions of algebraic $j$-invariant and Birkhoff-matrix calculation, zero changes to existing witnesses).
- **What it risks:** As `qou-d8de` warns, comparing elliptic structures over $z$ vs $q$ may return a clean negative ($j(\Sigma) \in \mathbb{Q}$ is $q$-independent whereas $j(E_q)$ depends transcendentally on $q$), confirming $\Sigma$ is a base-curve coefficient datum (`QShiftColorCoefficientLadder`) rather than the Tate curve itself.
- **What it commits to:** Tests and settles the final untested literature candidate listed in `qou-d8de` lines 298–305 without touching `qlift_normalized_kernel_exists` (C1 remains independently proved).

### Option 3 — Deprecate the Forced Furey $\mathbb{C}\otimes\mathbb{O}$ Tower-Flavour Route (`qou-s4xb` Verdict (c)) in Favour of the Exterior $\Lambda^{\mathrm{even}}(V \oplus W^*)$ Strand-Slot Architecture (`QuarkHyperchargeFromDeterminant`)

- **What it means:** Record `qou-s4xb` Verdict (c) as an explicit closed-negative route note in the Eightfold Way roadmap: because mapping the Hecke tower into Furey's $S_u, S_d$ requires three unforced external choices (an $\mathfrak{su}(3)_{e_1}$ triplet bridge, a Galois root $\pm i$ absent from ordered $\mathbb{Z}[q, q^{-1}]$, and a $G$-odd flavour flip incompatible with the chirality-blind tower $\sigma \leftrightarrow \sigma^{-1}$), route first-generation charge quantisation exclusively through the already-derived $\Lambda^{\mathrm{even}}(V \oplus W^*)$ determinant-trivialisation architecture (`QuarkHyperchargeFromDeterminant.lean`).
- **What it costs:** One small documentation/roadmap note in a follow-up manuscript currency PR; zero code deletions (`FureyMinimalLeftIdeal.lean`, `FureyIdealTowerTest.lean`, and this Stage-`T2` `GaussOctonion16` module stay intact as the formal negative certificate).
- **What it risks:** Forecloses treating Furey's $\mathbb{C}\otimes\mathbb{O}$ left ideals as an automatic parameter-free corollary of the single-letter Hecke tower unless a future upstream mechanism supplies $\sqrt{-1}$ and a $G$-odd flavour operator.
- **What it commits to:** Concentrates Standard-Model derivation effort on `HyperchargeInputs` ($\Lambda^5(V \oplus W^*) \simeq \mathbb{1}$ + neutral lepton line) rather than maintaining two competing charge-embedding programmes.

### Explicit Default (If the Author Takes No Action)

If the author says nothing or defers, **Option 1 holds by default**: no existing tracked manuscript `.ts`, `.md`, or `.lean` file is modified, all three premise classes remain at `0` instances (`selected = "none"`), and all empirical comparison tables remain unchanged.

### Blast Radius in Physics-and-Paper Terms

- **Empirical comparisons moved:** **Zero** (`0` CODATA, AME2020, or PDG comparison numbers read any declaration in this module; the Lever-1 binding recurrence C1 is already independently proved in `qlift_normalized_kernel_exists`, and first-generation hypercharges in `NeutronInnerRadiativeBox` already route through `QuarkHyperchargeFromDeterminant`).
- **Manuscript & Lean modules informed:**
  - `folio/quantum-observable-universe/lean/QOU/MassTheory/DilationBranchLocusRigidity.lean` and `ColorSpectralCubicGeometry.lean` (`qou-d8de`: closes the remaining branch-locus automorphism prose link and upgrades palindromicity to `[CommRing R]`).
  - `folio/quantum-observable-universe/lean/QOU/StandardModel/TwistBatteryVacuity.lean`, `LeptonNumberCarrierChirality.lean`, and `QuarkHyperchargeFromDeterminant.lean` (`qou-h0zz`).
  - `folio/quantum-observable-universe/lean/QOU/EightfoldWay/FureyMinimalLeftIdeal.lean` and `FureyIdealTowerTest.lean` (`qou-s4xb`: provides their division-free Stage-`T2` `[CommRing R]` counterpart).

### Recommendation (Marked as Judgement)

**Judgement (not a finding):** Take **Option 1** immediately for Wave-13B (landing all three Stage-`T2` algebraic closures and zero-instance carriers cleanly with zero existing-file blast radius), and pair it with **Option 3** in the Eightfold Way roadmap so Standard-Model charge derivation focuses on $\Lambda^{\mathrm{even}}(V \oplus W^*)$ rather than the three-extra-choice Furey $\mathbb{C}\otimes\mathbb{O}$ tower bridge.
