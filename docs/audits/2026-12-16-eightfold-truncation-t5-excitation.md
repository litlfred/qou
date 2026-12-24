# Eightfold Way Derivation-Gap Drain: SM Gauge-Truncation Carrier, `T5` Closed Calibration-DAG Algebra, & General-`n` Hecke Writhe Character and GS Excitation Dichotomy (`qou-ny41`, `qou-s16e`, `qou-xc7g`)

**Date:** `2026-12-16`  
**Epic:** `qou-8lxd` (*Eightfold Way / SM derived from QOU*)  
**Beans addressed:** `qou-ny41`, `qou-s16e`, `qou-xc7g`  
**Tracking issue:** `#15281`  
**Anti-fit & local-patch discipline:** `NO FITTING, EXCEPT CAL-1/2/3` (`fitted_parameters = 0`, `selected = "none"`). Across the framework $q(x) > 1$ varies locally across spacetime patches; $q_0 = q_{\mathrm{at}}(95)$ enters strictly in the companion 85-dps witness as our local proton-pinned ambient patch benchmark (`q0Anchor = "proton"`).

---

## 1. Deliverables & Pre-Transcription Stage-`T2` Footprint

This tranche adds **four net-new files** (`0` edits to existing tracked files or baselines, `0` conflicts with sibling branches):

1. **Stage-`T2` Lean 4 proof module:**
   `folio/quantum-observable-universe/lean/QOU/EightfoldWay/GaugeTruncationNoFreeParamAndExcitationGsWords.lean`
   - **Pre-transcription stage:** `Stage T2` (`t4_hits = 0`, `t3_hits = 0`).
   - **Base ring:** `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`.
   - **Axiom & strangler audit:** `0` `sorryAx`, `0` custom axioms, `0` `Matrix`, `0` post-transcription `Module`/`LinearMap`/`Algebra`, `0` `[Field]`, `0` `Classical`, `0` `noncomputable`, `0` `ℝ`/`ℂ`, `0` empirical literals, `0` global instances on provenance structures (Rule 13a).
2. **85-dps proton-pinned zero-fit verification probe:**
   `computations/eightfold_way/eightfold_truncation_t5_excitation_probe.py`
   - `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `selected = "none"`, `0` `float64` literals, `0` `nonexact-compute` hits.
3. **Committed 85-dps witness (`0` `SELF-stale` via two-commit stamp):**
   `computations/eightfold_way/eightfold-truncation-t5-excitation.witness.json`
4. **Audit report:**
   `docs/audits/2026-12-16-eightfold-truncation-t5-excitation.md`

---

## 2. Theorem-by-Theorem Summary & 85-dps Local Patch Benchmark Verification

### Section 1 — `qou-ny41`: Non-Vacuous Stage-`T2` Algebraic Carrier for `conj:sm-gauge-truncation`

The 2026-11-28 P0 conjecture audit identified that `StandardModelTruncation` (`appendix-standard-model/sm-gauge-truncation.lean`) left $G_{\mathrm{arch}}$ unbound (satisfiable by any group containing $\mathrm{SU}(3) \times \mathrm{SU}(2) \times \mathrm{U}(1)$ without reference to QOU framework structure) while relying on post-transcription `Matrix.specialUnitaryGroup` over `ℂ`.

In `GaugeTruncationNoFreeParamAndExcitationGsWords.lean` (`section SmGaugeTruncationCarrier`), we construct a Stage-`T2` `[CommRing R]` carrier (`ArchimedeanGaugeTruncationDatum R`, `AdmitsSmContainment`) enforcing the exact framework constraints from `sm-gauge-truncation.md`:

- **Single-Fibre $\mathrm{SU}(2)$ Refutability (`single_fibre_su2_refutes_sm_truncation`):**
  Incorporating `thm:su2-emergence` (`fibreCount = 1 → archRank = 1 ∧ archLieDim = 3`), **no single-fibre truncation can satisfy `AdmitsSmContainment`** ($4 \not\le 1$ and $12 \not\le 3$), proving that any realisation of $(\mathrm{SU}(3) \times \mathrm{SU}(2) \times \mathrm{U}(1))/\Gamma$ must emerge from multi-fibre groupoid symmetries (`2 ≤ fibreCount`).
- **Geng–Marshak Chiral Anomaly Factorisation over `[CommRing R]` (`sm_chiral_anomaly_polynomial_factorisation`):**
  Under the three linear $(N_c, N_w) = (3, 2)$ gauge and gravitational anomaly equations ($2 y_Q + y_u + y_d = 0$, $3 y_Q + y_L = 0$, $6 y_Q + 3 y_u + 3 y_d + 2 y_L + y_e = 0$), we prove unconditionally $y_L = -3 y_Q$, $y_e = 6 y_Q$, $y_d = -2 y_Q - y_u$, and
  $$6 y_Q^3 + 3 y_u^3 + 3 y_d^3 + 2 y_L^3 + y_e^3 = 18\, y_Q (2 y_Q - y_u)(4 y_Q + y_u),$$
  vanishing on the `6×`-cleared Standard Model chiral hypercharges $(1, -4, 2, -3, 6)$ (and its $u_R^c \leftrightarrow d_R^c$ conjugate $y_u = 2 y_Q$).
- **Four Tong Global Quotients $\Gamma \subseteq \mathbb{Z}_6$ & Zero-Instance Premise (`sm_truncation_carrier_nonvacuous_refutable_and_satisfiable`, `SmArchimedeanGaugeTruncationPremise`):**
  Proves satisfiability for all four admissible diagonal centre quotient orders $|\Gamma| \in \{1, 2, 3, 6\}$ (`6 % γ = 0`, Tong 2017) and refutability for $|\Gamma| \in \{4, 5\}$ and `singleFibreSu2DatumZ`, while keeping `SmArchimedeanGaugeTruncationPremise` at `0` instances (`selected = "none"`).

---

### Section 2 — `qou-s16e`: `T5` Closed Calibration-DAG Rigidity, Facade Provenance Guard, & $A_\omega$ Underdetermination

Following the 2026-10-10 `qou-s16e` measurement (which established that `computations/no_free_parameter_certificate.py` already certifies `0 UNTRACEABLE` across the 17-module `canonical_mass` / `meson_mass_from_hecke` / `binding_K_direct` closure while flagging $A_\omega = 3$ by design, and showed that `qou_mass.api.predict()` is a JSON shard lookup rather than a closed arithmetic expression):

1. **Closed Calibration-DAG Rigidity (`CalibratedExprDAG`, `calibratedExpr_unique_of_pinned_cal123`):**
   Defines an inductive ring-expression DAG built solely from `ℤ` constants, $(q, q_i)$, and `Fin 3` calibration anchors (`CAL-1, CAL-2, CAL-3` — **zero fourth-parameter constructors**), proving over every `[CommRing R]` that any `CalibratedExprDAG` evaluates uniquely once $(q, q_i)$ and the three admissible calibrations are pinned (`0` free parameters).
2. **Lookup Facade Provenance Guard (`lookup_facade_provenance_soundness_and_counterexample`):**
   Proves by explicit counterexample that `facadeLiteralCount = 0` on a lookup-table row (`FacadeShardRow`) **does not imply** agreement with a calibrated DAG when `recordedProducerHash ≠ liveHash`, whereas matching `recordedProducerHash = liveHash` transfers `CalibratedExprDAG` zero-free-parameter rigidity to the shard row.
3. **$\theta$-Channel $A_\omega$ Cramer Nullspace (`theta_channel_two_anchors_three_unknowns_underdetermined`):**
   Proves over `[CommRing R]` that any two linear anchor equations in three unknowns $(x_1, x_2, A_\omega)$ are preserved identically under the $1$-parameter Cramer shift $v = (a_{12} a_{23} - a_{13} a_{22},\ a_{13} a_{21} - a_{11} a_{23},\ a_{11} a_{22} - a_{12} a_{21})$ (`95-dps residual = 0.0`), matching `AfreeThetaConstraint.lean`'s proof that $A_\omega$ is genuinely underdetermined by two anchors (`0` laundering).

---

### Section 3 — `qou-xc7g`: General-`n` Hecke Index Character $\chi_{\mathrm{ind}}(w) = q^{\mathrm{writhe}(w)}$, Hopf Electron $+1$ Bruhat Stabilisation vs Non-Reduced $\sigma_0^{2k+3}$, & Scope-(a) Non-Balmer Theorem

Drains the general-$n$ Lean formalisation tasks recorded in the 2026-11-21 coordinator note on `qou-xc7g` (leaving the corpus-level prose choice open with `selected = "none"`):

1. **General-$n$ Hecke Index Character (`general_n_indexChar_eq_q_writhe_and_hecke_invariant`, `[CommRing R]`):**
   On signed multi-strand Hecke words `GenHeckeWord := List (ℕ × Bool)` for arbitrary generator indices $i, j \in \mathbb{N}$ ($q \cdot q_i = 1, h = q - q_i$), proves $\chi_{\mathrm{ind}}(w) = q^{\mathrm{writhe}(w)}$ (`ringZPow q qi (genWrithe w)`), multiplicativity on concatenation, and exact invariance under **all four** general-$n$ Hecke / Gröbner–Shirshov rewrite relations ($\sigma_i \sigma_i^{-1} = 1$, $\sigma_i^2 = h \sigma_i + 1$, far commutativity, and Artin braid relation $\sigma_i \sigma_{i+1} \sigma_i = \sigma_{i+1} \sigma_i \sigma_{i+1}$), while proving `gs_rewrite_count_not_hecke_invariant` (`immediateRedexCount [(0, true), (0, false)] = 1 ≠ 0 = immediateRedexCount []`).
2. **General-$k$ Hopf Electron Stabilisation vs Same-Strand Odd Powers (`hopf_stabilised_strictly_reduced_vs_sameStrand_nonreduced`):**
   - For the 2026-11-21 owner-ruled Hopf electron ground word $e_0 = \sigma_0 \sigma_1 \sigma_0 \in B_3$ and its $k$-curl strand-adding stabilisations $e_k = \sigma_0 \sigma_1 \sigma_0 \sigma_2 \cdots \sigma_{k+1} \in B_{k+3}$, proves **for all $k \in \mathbb{N}$** that the underlying permutation is $[2, 1, 3, 4, \dots, k+2, 0]$, whose exact Bruhat inversion count equals word length:
     $$\ell_{\mathrm{Bruhat}}(\pi(e_k)) = 3 + k = \mathrm{length}(e_k) \qquad (\forall k \in \mathbb{N}).$$
     By Matsumoto's reduced-word theorem, **every strand-adding excited state $e_k$ is strictly Coxeter / Gröbner–Shirshov reduced**, with convention-D Markov trace $\mathrm{tr}_{M, z_D}(e_k) = (h_0 z_D^2 + z_D) z_D^k$ (`0.69116750... * 0.61268804...^k` at $q_0$, step $-\ln z_D = 0.48989941\dots$ per curl).
   - By contrast, the same-strand backup family $\sigma_0^{2k+3} \in B_2$ has word length $2k + 3$ and Bruhat inversion count $1 < 2k + 3$ (**non-reduced for all $k \ge 0$**, ground state $\sigma_0^3$ included).
3. **Scope-(a) Non-Balmer Theorem (`affine_sequence_cannot_match_balmer_inv_sq`, `[IsStrictOrderedRing R]`):**
   Proves that any affine-in-$n$ logarithmic/writhe ladder $f(n) = \alpha + \beta n$ satisfies the universal identity
   $$36\bigl(1^2 f(1)\bigr) - 18\bigl(2^2 f(2)\bigr) + 4\bigl(3^2 f(3)\bigr) = 0,$$
   whereas a Balmer $1/n^2$ law $n^2 f(n) = C \neq 0$ yields $22 C \neq 0$ — proving as a **scope-(a)** result that neither braid-word family alone supplies a $1/n^2$ Balmer spectrum without the Coulomb/Dirac Green's operator.

---

## 3. Literature Checked

1. **D. Tong (2017),** *Line operators in the Standard Model*, JHEP **07**, 104 (arXiv:1705.01853) — classification of the four admissible global Standard Model gauge groups $(\mathrm{SU}(3) \times \mathrm{SU}(2) \times \mathrm{U}(1))/\Gamma$ for $\Gamma \subseteq \mathbb{Z}_6$ ($|\Gamma| \in \{1, 2, 3, 6\}$).
2. **C. Q. Geng & R. E. Marshak (1989),** *Uniqueness of quark and lepton representations in the standard model from the anomalies viewpoint*, Phys. Rev. D **39**, 693–696 — algebraic uniqueness (up to scale and $u_R^c \leftrightarrow d_R^c$ exchange) of 1-generation chiral hypercharges from `[SU(3)]²U(1)`, `[SU(2)]²U(1)`, `[grav]²U(1)`, and `[U(1)_Y]³` anomaly cancellation.
3. **H. Matsumoto (1964),** *Générateurs et relations des groupes de Weyl généralisés*, C. R. Acad. Sci. Paris **258**, 3419–3422; **N. Iwahori (1964),** *On the structure of a Hecke ring of a Chevalley group over a finite field*, J. Fac. Sci. Univ. Tokyo **10**, 215–236 — equivalence of Coxeter-reduced word representations with Bruhat inversion length $\ell(w)$ and Hecke normal-form basis elements $T_w$.
4. **V. F. R. Jones (1987),** *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. **126**, 335–388 — 1D index character $\sigma_i \mapsto q$ and Markov stabilisation rule $\mathrm{tr}_M(x \sigma_n) = z\, \mathrm{tr}_M(x)$ on the Iwahori–Hecke tower $H_n(q)$.

---

## 4. Framed Owner Decision (`qou-ny41` Block Update & `qou-xc7g` Prose Alignment)

**Decision required:** Whether to keep `GaugeTruncationNoFreeParamAndExcitationGsWords.lean` standalone (`selected = "none"`) during the active swarm wave, or to update `appendix-standard-model/sm-gauge-truncation.lean` (`qou-ny41`) and `hydrogen-orbitals.md` / `transfer-matrix-operator-properties.md` (`qou-xc7g`) in a dedicated content-block PR once swarm Lean traffic clears.

### Option 1 — Land standalone Stage-`T2` module + 85-dps witness now; defer `.lean`/`.md` content-block edits to post-swarm exposition pass (Recommended)
- **What it means:** Land these four net-new files (`0` edits to existing `.md`/`.ts`/`.lean` content triples), discharging the general-$n$ Lean proofs for `qou-xc7g` ($\chi_{\mathrm{ind}} = q^{\mathrm{writhe}}$, $+1$ Bruhat length additivity, scope-(a) non-Balmer theorem), the Stage-`T2` `G_arch` anomaly/multi-fibre carrier for `qou-ny41`, and the closed calibration-DAG + provenance-hash algebra for `qou-s16e` with `selected = "none"`.
- **What it costs:** Zero existing files touched (`0` block-QA attestation churn, `0` merge conflicts with active sibling PRs).
- **What it risks:** `appendix-standard-model/sm-gauge-truncation.lean` keeps its legacy `StandardModelTruncation G` class until a content-triple PR swaps in `SmArchimedeanGaugeTruncationPremise`; `qou-xc7g` stays open on prose unification until `hydrogen-orbitals.md` is updated to the 2026-11-21 Hopf electron ruling.
- **What it commits to:** Respects `qou-xc7g`'s explicit rule (*"Do not close while (1) is undecided"*) and `qou-s16e`'s rule against adding `qou-mass` as a false literal-audit entry point.

### Option 2 — Edit `appendix-standard-model/sm-gauge-truncation.{ts,md,lean}` and `hydrogen-orbitals.md` directly in a follow-up content PR
- **What it means:** Replace the unbound `StandardModelTruncation G` carrier in `sm-gauge-truncation.lean` with `SmArchimedeanGaugeTruncationPremise` + `single_fibre_su2_refutes_sm_truncation`, and align `hydrogen-orbitals.md` with the 2026-11-21 Hopf $\sigma_0\sigma_1\sigma_0$ strand-adding ruling.
- **What it costs:** Touches 2 content triples (6 files) plus `gen-block-jsonld` and block-QA `.attestations.json` refresh (~25 minutes).
- **What it risks:** Contends with `result-completeness` / `appendix-standard-model` sibling PRs if run mid-wave; fully reversible.
- **What it commits to:** Closes `qou-ny41` on the rendered block side and resolves the two-construction prose divergence in `qou-xc7g`.

- **Default (if the author says nothing):** Option 1 holds; all four net-new files remain self-contained with `selected = "none"`, zero existing files or content blocks are modified, and no consumer breaks.
- **Blast radius:** Zero existing Lean modules, Python producers, or committed witnesses import these four net-new files (`0` downstream consumers affected).
- **Recommendation (judgement, not finding):** Take **Option 1** now (`0` contention, strict Stage-`T2` & anti-laundering hygiene), then run **Option 2** in the post-swarm content-triple consolidation tranche.
