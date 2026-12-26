# Wave-12B Eightfold Way & Mass-Tower Derivation-Gap Drain Audit: Coulomb & Asymmetry `q`-Integers (`qou-nxvg`), `Z = N` Dimensional-Anomaly Law (`qou-o3qr`), and Unified Curvature-Rank Stratification (`qou-fq4l`)

- **Date:** 2026-12-16
- **Tracking Issue:** `#15284`
- **Beans Addressed:**
  - `qou-nxvg` (*derive or isolate the Coulomb and asymmetry $q$-integer assignments $\lambda_C = (q - q^{-1})[6]_q m_e$ and $a_{\mathrm{asym}} = 3[2]_q[7]_q m_e$, and audit the $(N - Z)^2 / A$ vs $(N - Z)^2 / (4A)$ dual normalisation*)
  - `qou-o3qr` (*open conjecture `conj:z-eq-n-rho-correction`: $Z = N$ dimensional-anomaly correction $B(q) = m_e \mathrm{Vol}_{\mathrm{hyp}}(K_A)(\rho_{\mathrm{struct}} + A - [A]_q)$*)
  - `qou-fq4l` (*open conjecture `conj:unified-curvature-rank-mass-formula`: GB-filtration stratum decomposition $\mathfrak{m} = \sum_{k=0}^{n-1} \alpha_k \Phi_k$*)
- **Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/EightfoldWay/CoulombAsymmetryQIntegersZeqNRhoAndCurvatureRank.lean` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `stage = 2`, `t4_hits = 0`, `t3_hits = 0`, `0 sorryAx`, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice/field/analytic imports, `0` empirical literals)
- **95/85-dps Exact Probe & Witness:**
  - `computations/eightfold_way/eightfold_coulomb_asym_zeqn_curvrank_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`)
  - `computations/eightfold_way/eightfold-coulomb-asym-zeqn-curvrank.witness.json`

---

## 1. Executive Summary & Proved Stage-`T2` Results

Substrate variation note: $q(x) > 1$ is a **locally varying substrate deformation field** across cosmic and gravitational patches (increasing in gravitational cusps $q(x) > q_0$ and approaching $1^+$ near conformal/horizon boundaries); $q_0 = 1.109978582751380807591669\ldots$ is solely our local solar/galactic ambient patch benchmark (`q0Anchor = "proton"`).

### 1.1 Bean `qou-nxvg` — Coulomb & Asymmetry `q`-Integer Algebra, Hook-Product Obstruction, and Dual Normalisation

1. **Exact Laurent Telescoping & Chebyshev Identities (`qIntPoly_telescoping_eq_power_diff`, `coulomb_and_asymmetry_chebyshev_and_laurent_identities`):**
   Over any `[CommRing R]` with $q \cdot q_{\mathrm{inv}} = 1$:
   - The dimensionless Coulomb factor $\tilde{\lambda}_C(q) := (q - q^{-1})[6]_q$ telescopes identically to $q^6 - q^{-6}$ (`1.33549529169261732425...` at local patch $q_0$, `0` at $q = 1$), with $[6]_q = [2]_q [3]_q (q^2 - 1 + q^{-2})$;
   - $[7]_q = \sum_{j=0}^{6} q^{6 - 2j}$ equals the unnormalised middle Markov-trace Laurent sum of a $c = 6$-crossing Borromean braid, and $[2]_q [7]_q = [8]_q + [6]_q$, giving $\tilde{a}_{\mathrm{asym}}(q) = 3 [2]_q [7]_q = 46.00132923011952946404\ldots$ and $\tilde{\lambda}_V(q) = 2 [2]_q [7]_q = 30.66755282007968630936\ldots$ at local patch $q_0$ ($2 \tilde{a}_{\mathrm{asym}} = 3 \tilde{\lambda}_V$, $2 [2]_q \tilde{\delta}_P = [3]_q \tilde{\lambda}_V$).
2. **Constructive Proof That Neither Assignment Is a Young-Diagram Hook Product (`hook_product_obstruction_for_coulomb_and_asymmetry`):**
   - Every classical Young-diagram hook product satisfies $\prod_{(i,j)\in\lambda} h(i,j) \ge 1 \neq 0 = \tilde{\lambda}_C(1)$, ruling out $(q - q^{-1})[6]_q$ as a quantum hook product for **all** partitions $\lambda$.
   - At $q = 1$, $\tilde{a}_{\mathrm{asym}}(1) = 42 \equiv 0 \pmod 7$. If all hook lengths of $\lambda$ satisfy $1 \le h \le 6$, then $(\prod h) \bmod 7 \neq 0$, whereas if any cell of $\lambda$ has hook length $a + b + 1 \ge 7$ ($a + b \ge 6$), the distinct arm and leg cells along that single hook already contribute $(a + b + 1) \cdot a! \cdot b! \ge 252 > 42$ (exhaustively confirmed across all $390$ non-empty partitions of sizes $1 \le m \le 14$, where the minimum $7$-divisible hook product is $252$ at $\lambda = [4, 1, 1, 1] \vdash 7$).
3. **Symmetric Channel-Product Ratio Obstruction & Dual-Normalisation Factor of Four (`valley_ratio_from_stationarity`, `channel_product_ratio_obstruction_and_dual_normalisation`):**
   - In `prop:eigenvalue-product-expansion`, $4 \ell_2 Z N = \ell_2 (Z + N)^2 - \ell_2 (N - Z)^2$: dividing by $A = Z + N$ gives asymmetry-to-volume ratio $4 : 1$ under $(N - Z)^2 / (4A)$ and $1 : 1$ under $(N - Z)^2 / A$, neither matching the stated $3 : 2$ ratio ($2 \cdot 4 \neq 3 \cdot 1$ and $2 \cdot 1 \neq 3 \cdot 1$).
   - Between the two coexistently recorded corpus conventions using the same $a_{\mathrm{asym}} = 3[2]_q[7]_q m_e$ — `prop:beta-stability` ($a_{\mathrm{asym}}(N - Z)^2 / A$, valley ratio $c(q_0) = \lambda_C / (2 a_{\mathrm{asym}}) = 0.01451583371658527164\ldots$) versus `binding_energy_bw` ($a_{\mathrm{asym}}(N - Z)^2 / (4A)$, valley ratio $c'(q_0) = 4\lambda_C / (2 a_{\mathrm{asym}}) = 4 c(q_0) = 0.05806333486634108657\ldots$; for the Coulomb ($Z^2$) and asymmetry terms alone; corrected 2026-12-26, the first version had $2c$) — the open derivation of prefactor $3$ and $(q - q^{-1})[6]_q$ together with the denominator choice (`1` vs `4`) is isolated in zero-instance `CoulombAsymmetryQIntegerPremise` (`selected = "none"`).

### 1.2 Bean `qou-o3qr` — `conj:z-eq-n-rho-correction` (`Z = N` Decoupling L-3, Second-Difference Anomaly Law, and Non-Vacuity)

1. **Lemma L-3 Settled Over `[CommRing R]` (`zeqN_isospin_asymmetry_decoupling_L3`):**
   Every $Z \leftrightarrow N$ antisymmetric-factor asymmetry expression $(Z - N) F(Z, N)$ — including $(N - Z)^2$, $(Z + N)^2 - 4 Z N$, and the symmetric channel product's half-crossing numerator $(Z - N)(Z + N - 1)$ — vanishes identically on the doubly-symmetric line $Z = N = k$.
2. **Discrete Second-Difference Quantum-Pressure Law & Patch Monotonicity (`qIntPoly_second_diff_eq_pressure_mul`, `dimensional_anomaly_and_qfactor_patch_monotonicity`):**
   $[n + 2]_q - 2 [n + 1]_q + [n]_q = P_{\mathrm{press}}(q) \cdot [n + 1]_q$ with $P_{\mathrm{press}}(q) = q + q^{-1} - 2$. Consequently, over any `[IsStrictOrderedRing R]`, on every deformed patch $q(x) > 1$ and for every $A \ge 2$, the dimensional anomaly $\Delta_{\dim}(q(x), A) = A - [A]_{q(x)}$ is **strictly negative** and becomes strictly more negative in steeper gravitational cusps $1 < q_1 \le q_2$ (at local patch $q_0$: $\Delta_{\dim}(q_0, 4) = -0.10968241120794116\ldots$, $\Delta_{\dim}(q_0, 20) = -17.9561263151053515\ldots$).
3. **Non-Tautological Satisfiability & Refutability (`zeqN_rho_anomaly_satisfiable_and_refutable`):**
   Separating the actual binding functional `B_actual` from the conjectural formula in `ZeqNRhoAnomalyModel ℤ` exhibits both a non-trivial $A = 4$ model satisfying `SatisfiesZeqNRhoAnomalyLaw` and an $A = 20$ (${}^{20}\mathrm{Ne}$-type) countermodel satisfying classical $q = 1$ integer Kashaev recovery + Lemma L-3 yet violating the finite-$q$ anomaly law, proving open Lemma L-1 cannot be bypassed (`ZeqNRhoCorrectionPremise`, `0` instances, `selected = "none"`).

### 1.3 Bean `qou-fq4l` — `conj:unified-curvature-rank-mass-formula` over `[CommRing R]`

1. **Stage-`T2` `[CommRing R]` 7-Term Partition, Chiral Split, & Unit-Weight Collapse (`ring_curvature_rank_seven_term_partition`, `ring_chiral_nonchiral_orthogonal_split`, `unit_alpha_collapses_depth_dependence`):**
   Without `ℝ` or `Real.log`, the curvature-rank functional $\sum_{k=0}^{n-1} \alpha_k \Phi_k$ partitions exhaustively for $n \ge 4$ into Terms 1–3 ($k \in \{0, 1, 2\}$), Term 6 ($k = 3$), and Term 7 ($k \ge 4$), splits additively into chiral ($c_\lambda = 0$, realized at $n = 6$ by $[3, 2, 1]$) and non-chiral ($c_\lambda \neq 0$) summands, and collapses under uniform $\alpha_k \equiv 1$ to the unstratified Wedderburn sum independently of the partition-depth map `depth(λ)`.
2. **Mutual Independence of the Two Open Premises (`curvature_rank_two_open_premises_nonvacuous_and_independent`):**
   Under non-uniform weights $\alpha_k = k + 1$, hook-excess depth $d_{\mathrm{row}}(\lambda) = 6 - \lambda_1$ and Frobenius rank $r_F(\lambda)$ yield strictly distinct masses both over `ℤ` and at 85-dps $q_0$-Plancherel weights ($\Delta = 1.067279365688298986\ldots$), while fixing `d_row` still leaves $\alpha_k$ load-bearing across distinct sequences ($\Delta = 5.265343858212422934\ldots$), isolated in zero-instance `UnifiedCurvatureRankMassPremise` (`selected = "none"`).

---

## 2. Framed Owner Decision Record (`qou-nxvg`, `qou-o3qr`, `qou-fq4l`)

**Decision needed (not taken by this PR):** In `qou-nxvg` (*Coulomb and asymmetry $q$-integer assignments*), the paper currently retains **two** factor-of-4-incompatible normalisations of the isospin-asymmetry energy with the same coefficient $a_{\mathrm{asym}} = 3[2]_q[7]_q m_e$: `prop:beta-stability` uses $a_{\mathrm{asym}}(N - Z)^2 / A$ (valley parameter $c = \lambda_C / (2 a_{\mathrm{asym}}) \approx 0.0145158$, giving $Z^*(208) \approx 82.9$), whereas `binding_energy_bw` in `QIntegerMassFormula.lean` uses $a_{\mathrm{asym}}(N - Z)^2 / (4A)$ (valley parameter $c' = 4\lambda_C / (2 a_{\mathrm{asym}}) \approx 0.0580633$, giving $Z^{*\prime}(208) \approx 51.5$ for the Coulomb and asymmetry terms alone; corrected 2026-12-26). Simultaneously, `qou-o3qr` (`conj:z-eq-n-rho-correction`, marked `deprecated` / `NOT-A-CONJECTURE` in the 2026-11-28 M2 audit) and `qou-fq4l` (`conj:unified-curvature-rank-mass-formula`) remain open conjecture blocks in `mass-theory`. Selecting a single canonical asymmetry denominator or retiring/restating published conjecture blocks alters reader-facing mathematical claims (`ask-owner-before-changing`), so it requires the author's ruling.

### Option 1 — Keep all three tracked as explicit conditional/conjectural premises with zero-instance Stage-`T2` carriers, and retain the recorded dual-normalisation caveat on `a_asym` (Recommended — agent judgement; also Default if unanswered)
- **What it means:** Leave `conj:q-integer-mass-formula`, `conj:z-eq-n-rho-correction` (already carrying its 2026-11-28 deprecation note), and `conj:unified-curvature-rank-mass-formula` honestly labelled as open/deprecated conjectures until a zero-fit categorical derivation of `(q - q⁻¹)[6]_q`, prefactor `3`, Lemma L-1, and `(depth(λ), α_k)` exists, using the zero-instance Stage-`T2` carriers landed in this PR.
- **What it costs:** Zero prose edits beyond the net-new Stage-`T2` Lean module, 85-dps witness, and audit landed here.
- **What it risks:** Leaves `qou-nxvg`, `qou-o3qr`, and `qou-fq4l` open on the long-term derivation backlog and preserves the documented `(N - Z)^2 / A` vs `(N - Z)^2 / (4A)` split between `prop:beta-stability` and `binding_energy_bw`.
- **What it commits to:** Zero premise laundering and zero accuracy-driven selection (`NO FITTING, EXCEPT CAL-1/2/3`); safe no-op default if the author says nothing.

### Option 2 — Standardize `binding_energy_bw` onto `(N - Z)^2 / A` (`asymDenominatorScale = 1`) to match `prop:beta-stability` and standard Bethe–Weizsäcker textbook convention, while keeping `conj:q-integer-mass-formula` conjectural
- **What it means:** Replace $(N - Z)^2 / (4A)$ (`T_z^2 / A`) in `QIntegerMassFormula.lean` and its two diagnostic scripts (`bw_chirality_isotopes.py`, `unified_low_isotope_predictor.py`) by $(N - Z)^2 / A$ so $a_{\mathrm{asym}} = 3[2]_q[7]_q m_e \approx 23.51\text{ MeV}$ carries one consistent meaning across the entire corpus.
- **What it costs:** ~15 lines across `QOU/Transcendental/Confinement/QIntegerMassFormula.lean`, `bw_chirality_isotopes.py`, `unified_low_isotope_predictor.py`, and their witnesses (~30 minutes, fast compute).
- **What it risks:** Alters numbers produced by `bw_chirality_isotopes.py` and `unified_low_isotope_predictor.py` (quadrupling their asymmetry penalty) and risks looking like an accuracy-motivated convention pick unless explicitly framed as textbook $a_A (N - Z)^2 / A$ symbol alignment (reversing the 2026-10-11 "keep both recorded" ruling).
- **What it commits to:** Fixes $(N - Z)^2 / A$ as the sole definition of the symbol $a_{\mathrm{asym}}$, requiring any future derivation from $T_z^2 = (N - Z)^2 / 4$ to supply a factor of $12 [2]_q [7]_q$ rather than $3 [2]_q [7]_q$.

### Option 3 — Convert `conj:z-eq-n-rho-correction` (`qou-o3qr`) from `conjecture` to a historical `remark` per the 2026-11-28 M2 `NOT-A-CONJECTURE` audit verdict
- **What it means:** Re-type `folio/quantum-observable-universe/mass-theory/z-eq-n-rho-correction.ts` from `conjecture` (`conj:z-eq-n-rho-correction`) to `remark` (`rem:z-eq-n-rho-correction`, with `renamedFrom`) documenting its falsifiability at ${}^{20}\mathrm{Ne}$ and ungrounded branch-link choice $K_A$, closing `qou-o3qr`.
- **What it costs:** Block kind rename in `mass-theory/z-eq-n-rho-correction.{ts,md}`, checking any internal cross-references, and `kg:update` (~20 minutes).
- **What it risks:** Any reader or external link referencing `conj:z-eq-n-rho-correction` sees a `renamedFrom` redirect to a remark rather than an active conjecture. Fully reversible in git.
- **What it commits to:** Retires `z-eq-n-rho-correction` as a target theorem of the paper in favour of the active multi-nucleon Hecke/octupole binding engine.

**Blast radius in paper-and-scorecard terms:** None of `ACCURACY.md`'s 102 zero-fit production rows consumes `ZeqNRhoCorrection.lean` or `unified_curvature_rank_mass`; `conj:q-integer-mass-formula` is referenced conditionally by `prop:beta-stability`, `prop:neutron-prediction-comparison`, `wigner-coefficient-derivation`, and 6 molecular LP-dual conjecture blocks (`h2`, `co`, `co2`, `ch4`, `benzene`, `q-value-transition`). **Recommendation (judgement):** **Option 1** for `qou-nxvg` and `qou-fq4l` (honor the 2026-10-11 owner ruling keeping both normalisations recorded until a genuine operator derivation selects one without peeking at $Z^*(A)$), paired optionally with **Option 3** if the author wishes to close the already-deprecated `qou-o3qr` block cleanly.

---

## 3. Literature Checked

1. **C. F. von Weizsäcker (1935)**, *Zur Theorie der Kernmassen*, Z. Phys. **96**, 431–458, and **H. A. Bethe and R. F. Bacher (1936)**, *Nuclear Physics A. Stationary States of Nuclei*, Rev. Mod. Phys. **8**, 82–229 — standard liquid-drop Coulomb $a_C Z^2 / A^{1/3}$ and asymmetry $a_A (N - Z)^2 / A$ convention and beta-stability valley $Z^*(A) = A / (2 + (a_C / 2 a_A) A^{2/3})$.
2. **E. Wigner (1937)**, *On the consequences of the symmetry of the nuclear Hamiltonian on the spectroscopy of nuclei*, Phys. Rev. **51**, 106–119, and **W. D. Myers and W. J. Swiatecki (1966)**, *Nuclear masses and deformations*, Nucl. Phys. **81**, 1–60 — $Z = N$ symmetry-energy cusp and isospin $T = |N - Z| / 2$ versus $(N - Z)^2 / (4A) = T_z^2 / A$ conventions.
3. **R. M. Kashaev (1997)**, *The hyperbolic volume of knots from the quantum dilogarithm*, Lett. Math. Phys. **39**, 269–275, and **H. Murakami and J. Murakami (2001)**, *The colored Jones polynomials and the simplicial volume of a knot*, Acta Math. **186**, 85–104 — classical $q \to 1$ volume-conjecture asymptotics contrasted with finite-$q$ balanced quantum-dimension shifts.
4. **V. F. R. Jones (1987)**, *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. **126**, 335–388 — Markov trace weights and Schur–Weyl quantum hook-length formula $\dim_q(\lambda) = [n]_q! / \prod_{(i,j)\in\lambda} [h(i,j)]_q$.
5. **R. Dipper and G. James (1986)**, *Representations of Hecke algebras of general linear groups*, Proc. London Math. Soc. (3) **52**, 20–52, and **M. Geck and G. Pfeiffer (2000)**, *Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras*, Oxford University Press — generic semisimple Wedderburn central idempotents $e_\lambda \in Z(H_n(R, q))$ and Plancherel weights.
