# Wave-12D Eightfold Way Derivation-Gap Audit: Colour-Sheet vs Charm Additive Sector (`qou-q6lw`), Boyle Virial & Resonance Diagnostic (`qou-tekm`), Blow-Up Exceptional-Divisor Vertex Invariants (`qou-qb7u`), and Stratified Quantum-Dilogarithm Identities (`qou-reya`)

- **Date:** 2026-12-16
- **Epic:** `qou-8lxd` (Eightfold Way Derivation-Gap Drain)
- **Beans Drained:**
  - `qou-q6lw` — *CHARM-side hypothesis assessment: is the additive term colour sector (gluon colour-tube) vs heavy-flavour charm $\mathfrak{c}$*
  - `qou-tekm` — *SIDE QUESTION (owner): what does QOU say about a Boyle resonance at $q_0$*
  - `qou-qb7u` — *Open conjecture `conj:vertex-is-exceptional-divisor`: settle or keep tracked*
  - `qou-reya` — *Open conjecture `conj:quantum-dilogarithm-stratified`: settle or keep tracked*
- **Tracking Issue:** `#15283`
- **Deliverables (`4` net-new files, `0` edits to existing tracked files or baselines):**
  - Stage-`T2` Lean 4 module: `folio/quantum-observable-universe/lean/QOU/EightfoldWay/ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog.lean` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorryAx`, `0` custom axioms, `0` coordinate-array or post-transcription linear-map types, `0 Classical`, `0` division-ring hypotheses, `0` empirical decimal literals)
  - 85-dps exact verification probe: `computations/eightfold_way/eightfold_colorcharm_boyle_excdiv_qdilog_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` `float64` entry points, `0` `nonexact-compute` hits)
  - 85-dps stamped witness: `computations/eightfold_way/eightfold-colorcharm-boyle-excdiv-qdilog.witness.json`
  - Audit report: `docs/audits/2026-12-16-eightfold-colorcharm-boyle-excdiv-qdilog.md`

---

## 1. Executive Summary

| Bean | Mathematical Question | Stage-`T2` Lean Theorem(s) & Zero-Instance Premise Carrier | Outcome (`selected = "none"`, `0` fits) |
| :--- | :--- | :--- | :--- |
| **`qou-q6lw`** | Does the inter-nucleon additive Skein shift arise from the colour-singlet gluon-exchange sector or from heavy-flavour charm $\mathfrak{c}$ dressing | `cleared_colour_avg_hecke_and_line_collapse`, `colour_sector_charge_conjugation_and_zero_nucleon_charm` | **Settled (colour sector, not charm).** The `1/2`-cleared colour-averaged generator $2\sigma_{\mathrm{avg}} = \sigma + \sigma^{-1} = 2\sigma - (q - q^{-1})\cdot 1$ collapses every 9-sheet channel onto $\mathrm{span}\{1, \sigma\}$, discrete charge conjugation $C$ ($C^2 = \mathrm{id}$) preserves all $64$ signed flavour-pair chiralities, and `{p, n, p̄, n̄}` carry **identically zero** charm $\mathfrak{c}$ projection (`0` vs `1` for $(c, \bar{d})$). |
| **`qou-tekm`** | What does QOU say about a thermodynamic Boyle zero ($B_2 = 0$) or cyclotomic resonance across locally varying $q(x) > 1$ evaluated at our local ambient patch benchmark $q_0$ | `boyle_virial_and_cyclotomic_resonance_diagnostic`, `BoyleVirialResonancePremise` (`0` instances), `boylePremise_annihilates_two_body_virial_pressure`, `not_boyleVirialResonancePremise_of_attractive_mayer_factor` | **Settled algebraically + open premise isolated.** Corpus search finds `0` thermodynamic Boyle mentions (`boyle2020.json` is Latham Boyle's exceptional-Jordan-algebra paper). QOU's dense EOS (`eos-borromean-cfl.md`) is a cold degenerate Fermi-gas polytrope ($P \propto n_B^{5/3}$, $5 \neq 2\cdot 3$, `0` quadratic virial $\rho^2$ term), its 2-body Mayer/Markov trace excess is strictly negative ($B_2^{\mathrm{raw}}(q_0) \approx -0.214166 < 0$, $B_2^{\mathrm{red}}(q_0) \approx -0.607240 < 0$), and $[2]_q > 2, [3]_q > 3$ for all real $q(x) > 1$ preclude cyclotomic resonance. |
| **`qou-qb7u`** | Open conjecture `conj:vertex-is-exceptional-divisor`: blow-up exceptional-divisor self-intersection $E^2 = -1$ vs Hecke vertex operator localisation, confinement, and completeness | `exceptionalDivisor_self_intersection_and_blowdown`, `fibreHecke_satisfies_localisation_invertibility_and_skein`, `refutes_base_shift_and_unrestricted_noninjective_completeness`, `ExceptionalDivisorQuantumNumberCompletenessPremise` (`0` instances), `exceptionalDivisorPremise_transitions_preserve_divisor_and_base` | **Clauses 1–2 proved satisfiable; unrestricted Clause 3 refuted; scoped Clause 3 isolated.** Picard intersection $(d H - m E)^2 = d^2 H^2 - m^2$ (`E^2 = -1`, `H \cdot E = 0`) and fibrewise reduced-Burau Hecke vertex operators satisfy localisation, two-sided invertibility, and Skein difference $T_+ - T_- = (q - q^{-1})\,\mathrm{id}$. Because every Hecke generator is injective, finite words cannot equal constant/non-injective maps on multi-point spaces, proving completeness must scope to admissible invertible quantum-number transitions. |
| **`qou-reya`** | Open conjecture `conj:quantum-dilogarithm-stratified`: finite $q$-Pochhammer $(x; q)_N$ functional equation, Weyl pentagon defect, and Gröbner-depth Frobenius stratification | `qPochhammerTrunc_functional_eq_and_depth3`, `weyl_qbinomial_and_pentagon_defect`, `frobeniusPartialSum_truncation_and_tail_sensitivity`, `QuantumDilogarithmGbDepthStratificationPremise` (`0` instances), `qdilogStratificationPremise_matches_every_cutoff_ge_kstar`, `not_qdilogStratificationPremise_of_nonzero_higher_stratum` | **Algebraic backbone proved; analytic-to-finite GB truncation isolated.** Proves $(1 - q^N x)(x; q)_N = (1 - x)(q x; q)_N$, non-commuting Weyl $U V = q V U$ Schützenberger $q$-binomial $(U + V)^2 = U^2 + (1 + q) V U + V^2$ and pentagon commutator $(1 - U)(1 - V) - (1 - V)(1 - U) = (q - 1) V U$, and Frobenius cutoff stabilisation above $k_\star$ alongside non-zero-tail refutability. |

---

## 2. Stage-`T2` Algebraic Proofs & 85-dps Witness Results

### 2.1 Section 1A (`qou-q6lw`): Colour-Sheet Gluon Exchange vs Heavy-Flavour Charm $\mathfrak{c}$

In `folio/quantum-observable-universe/brings-surface/inter-nucleon-channel-color-tube.md`, two nucleons interact across $3 \times 3 = 9$ directed colour-sheet pairings decomposing under Bring's $A_5$ icosahedral symmetry as
$$T_1 \otimes T_1 \;=\; A \oplus T_1 \oplus H \qquad (3 \times 3 \;=\; 1 + 3 + 5 \;=\; 9).$$
On mixed-flavour $(u, d)$ sheet crossings, colour-singlet gluon exchange averages over over- and under-crossings:
$$\sigma_{\mathrm{avg}} \;=\; \frac{\sigma + \sigma^{-1}}{2} \;=\; \sigma - \frac{q - q^{-1}}{2}\cdot 1.$$
Clearing the factor of $1/2$ over arbitrary `[CommRing R]` (`H2Elem R`, `σ² = h σ + 1` with $h = q - q^{-1}$):

1. **Cleared additive shift & square law (`cleared_colour_avg_hecke_and_line_collapse`):**
   $$2\sigma_{\mathrm{avg}} \;=\; \sigma + \sigma^{-1} \;=\; 2\sigma - (q - q^{-1})\cdot 1, \qquad (2\sigma_{\mathrm{avg}})^2 \;=\; (q + q^{-1})^2\cdot 1 \;=\; [2]_q^2\cdot 1,$$
   with integer-spin $\mathrm{SO}(3)_q$ Clebsch–Gordan identity $[3]_q = q^2 + 1 + q^{-2} = (q + q^{-1})^2 - 1 = [2]_q^2 - 1$, Markov trace factor $\mathrm{tr}_M(2\sigma_{\mathrm{avg}}) = 2 z - (q - q^{-1})$, and single-line channel collapse
   $$2\bigl(w_+ \sigma + w_- \sigma^{-1} + w_0 \sigma_{\mathrm{avg}}\bigr) \;=\; 2(w_+ + w_- + w_0)\,\sigma \;-\; (2 w_- + w_0)(q - q^{-1})\cdot 1.$$
2. **Discrete charge conjugation $C$ vs heavy-flavour charm $\mathfrak{c}$ (`colour_sector_charge_conjugation_and_zero_nucleon_charm`):**
   - In `folio/quantum-observable-universe/brings-surface/c-from-color-flavor-swap.md`, $C$ is discrete **charge conjugation** swapping each quark flavour with its antiflavour ($u \leftrightarrow \bar{u}$, $d \leftrightarrow \bar{d}$, $s \leftrightarrow \bar{s}$, $c \leftrightarrow \bar{c}$), satisfying $C^2 = \mathrm{id}$ and preserving the pair-chirality sign $\varepsilon(f_1, f_2) \in \{+1, -1, 0\}$ across all $8 \times 8 = 64$ signed flavour pairs and all $4 \times 4 = 16$ nucleon/antinucleon pairs $\{p, n, \bar{p}, \bar{n}\}^2$.
   - Across all $9$ colour-sheet pairs, $pp = (u, u, d)^2$ and $nn = (u, d, d)^2$ both have `5` same-flavour + `4` mixed-flavour pairs (`2` same-flavour + `4` mixed-flavour on the `6` distinct-colour off-diagonal pairs, compared to `4` total / `2` off-diagonal for $pn$), giving **identically zero** (`5 - 5 = 0`) weight-tensor charge-symmetry breaking prior to electromagnetic/isospin mass splitting.
   - All four nucleon/antinucleon states $\{p, n, \bar{p}, \bar{n}\}$ have **`0` charm quark projection** (`totalSheetCharm = 0`), whereas heavy open-charm mesons such as $D^+ = (c, \bar{d})$ carry `charmIndicator = 1`. Thus the additive term $-(q - q^{-1})/2 \cdot 1$ belongs strictly to the colour-sheet gluon-exchange sector, not heavy-flavour charm $\mathfrak{c}$.

### 2.2 Section 1B (`qou-tekm`): Boyle Virial & Cyclotomic Resonance Diagnostic Across Locally Varying $q(x) > 1$

Across the framework $q(x) > 1$ varies locally across cosmic patches while $q_0 = 1.10997858275138080759\dots$ enters strictly as our local proton-pinned ambient patch benchmark:

1. **Corpus & bibliography disambiguation (`0` thermodynamic Boyle occurrences):**
   Searching the entire manuscript `.md` and `.lean` corpus finds **`0` occurrences** of thermodynamic Boyle temperature or virial Boyle resonance. The sole repository string match (`folio/references/boyle2020.json`) is **Latham Boyle (2020)**, `arXiv:2006.16265`, on the complexified exceptional Jordan algebra $J_3(\mathbb{O}_{\mathbb{C}})$, unrelated to gas-law virial thermodynamics.
2. **Cold polytropic EOS vs quadratic virial expansion (`boyle_virial_and_cyclotomic_resonance_diagnostic`):**
   In `folio/quantum-observable-universe/observations/eos-borromean-cfl.md`, QOU's dense-matter equation of state is a zero-temperature degenerate Fermi-gas polytrope ($P_B \propto n_B^{5/3}/M_B$, $P_D \propto (3 n_B)^{5/3}/M_D + 3\Delta_{\mathrm{CFL}}^2 \mu_q^2 / \pi^2$) with polytropic exponent $5/3 \neq 2$ (`(5 : Nat) ≠ 2 * 3`) and **zero** thermal two-body virial $n_B^2$ term. At $q_0$, with Borromean hyperbolic volume $V_B = 8 G = 7.32772475341775212044\dots$ ($G$ Catalan's constant), $\hbar_{q_0} = (q_0 - 1)/q_0$, $M_B = V_B/\hbar_{q_0}^2 = 746.418007597967138988\dots$, and $M_D = (q_0 + q_0^{-1})/3 = 0.67029895556904076658\dots$, the Borromean-to-CFL kinetic stiffness ratio is
   $$\frac{M_B}{M_D}\,3^{5/3} \;=\; 6948.89351955395843107865\dots$$
3. **Strict negativity of 2-body Mayer/Markov trace excess & absence of cyclotomic resonance:**
   - Evaluating a formal 2-body Markov bond excess $B_2 = f(q) - f_{\mathrm{uncoupled}}$ on the colour-averaged crossing $\sigma_{\mathrm{avg}}$ yields exact rational $q = 1$ values $B_2^{\mathrm{raw}}(1) = -1/8$ (`8 B_2^raw(1) = -1`) and $B_2^{\mathrm{red}}(1) = -1/2$ (`2 B_2^red(1) = -1`), becoming strictly more negative at $q_0$:
     $$B_2^{\mathrm{raw}}(q_0) \;=\; -0.21416645582609388682\dots < 0, \qquad B_2^{\mathrm{red}}(q_0) \;=\; -0.60723960379290410172\dots < 0.$$
     In Lean (`not_boyleVirialResonancePremise_of_attractive_mayer_factor`), any attractive bond factor $f(q_\star) < 1$ over `[IsStrictOrderedRing R]` satisfies $f(q_\star) - 1 < 0$ and provably refutes `BoyleVirialResonancePremise`.
   - For every real local patch parameter $q(x) > 1$ (`q * qinv = 1`), `boyle_virial_and_cyclotomic_resonance_diagnostic` proves $[2]_q = q + q^{-1} > 2$ and $[3]_q = q^2 + 1 + q^{-2} > 3$ (at $q_0$: $[2]_{q_0} = 2.01089686670712229975\dots$, $[3]_{q_0} = 3.04370620853252198940\dots$), ruling out all root-of-unity cyclotomic quantum-dimension resonances $[m]_q = 0$.

### 2.3 Section 2 (`qou-qb7u`): Blow-Up Exceptional Divisor $E^2 = -1$ vs Hecke Vertex Operator Invariants

Inspecting `folio/quantum-observable-universe/braids-and-knots/vertex-is-exceptional-divisor.{md,lean}` reveals a sharp algebraic split across its three clauses:

1. **Blow-up Picard intersection (`exceptionalDivisor_self_intersection_and_blowdown`):**
   On `BlowupPicardClass R` (`d · H - m · E`), $(d_1 H - m_1 E)\cdot(d_2 H - m_2 E) = d_1 d_2 H^2 - m_1 m_2$ gives exact self-intersection $E^2 = -1$, pullback orthogonality $H \cdot E = 0$, strict-transform self-intersection $(d H - m E)^2 = d^2 H^2 - m^2$, and blow-down pushforward $\pi_*(E) = 0$.
2. **Satisfiability of Clauses 1 & 2 (`fibreHecke_satisfies_localisation_invertibility_and_skein`):**
   On `(base, u, v) ∈ R × R × R` where `base = 0` cuts out the exceptional fibre $\mathcal{S}_p = \pi^{-1}(0)$, the reduced-Burau Hecke pair
   $$T_+(b, u, v) \;=\; (b,\; q u,\; q u - q^{-1} v), \qquad T_-(b, u, v) \;=\; (b,\; q^{-1} u,\; q u - q v)$$
   preserves `base = 0`, acts as the identity on `toBaseAlgebra`, satisfies two-sided invertibility $T_+ \circ T_- = T_- \circ T_+ = \mathrm{id}$ whenever $q \cdot q^{-1} = 1$, and obeys the fibrewise Skein difference $(T_+ - T_-)(b, u, v) = (0, (q - q^{-1}) u, (q - q^{-1}) v)$ (`1.87e-96` max 85-dps residual at $q_0$).
3. **Refutation of naive unrestricted Clause 3 & honest zero-instance carrier (`refutes_base_shift_and_unrestricted_noninjective_completeness`):**
   In the existing Stage-`T3` carrier `VertexIsExceptionalDivisor.lean`, `vertex_completeness` quantifies over **all** `R`-linear maps `target : V →ₗ[R] V`. However, every Hecke generator action is invertible (`Function.Injective`), and `foldEndoWord_injective_of_all_injective` proves by induction that every finite word of injective endomorphisms is injective. Consequently, on any state space containing two distinct states $v_1 \neq v_2$, **no** finite word of invertible Hecke vertex operators can equal a constant/projection map `fun _ => v₁` (or any base-modifying map). Thus `ExceptionalDivisorQuantumNumberCompletenessPremise` (`0` instances, `selected = "none"`) scopes completeness honestly to admissible invertible, divisor-localised quantum-number transitions.

### 2.4 Section 3 (`qou-reya`): Finite $q$-Pochhammer $(x; q)_N$, Weyl Pentagon Defect, and GB-Depth Stratification

Inspecting `folio/quantum-observable-universe/mass-endomorphism/quantum-dilogarithm-stratified.{md,lean}`:

1. **Finite $q$-Pochhammer functional equation (`qPochhammerTrunc_functional_eq_and_depth3`):**
   For $(x; q)_N = \prod_{j=0}^{N-1} (1 - q^j x)$ over `[CommRing R]`, mathematical induction proves for every $N \in \mathbb{N}$:
   $$(1 - q^N x)\,(x; q)_N \;=\; (1 - x)\,(q x; q)_N, \qquad (x; q)_{N+1} - (x; q)_N \;=\; -q^N x\,(x; q)_N,$$
   and depth-3 expansion $(x; q)_3 = 1 - (1 + q + q^2) x + (q + q^2 + q^3) x^2 - q^3 x^3$ (`9.36e-97` max 85-dps residual across $N = 0\dots 12$ at $x_0 = q_0 - q_0^{-1}$).
2. **Non-commuting Schützenberger $q$-binomial & pentagon commutator (`weyl_qbinomial_and_pentagon_defect`):**
   On coordinate-array-free `End2Weyl R`, `weylU q = diag(q, 1)` and `weylV = E₁₂` satisfy $U V = q V U$, and for **any** Weyl pair $U V = q V U$:
   $$(U + V)^2 \;=\; U^2 + (1 + q)\,V U + V^2, \qquad (1 - U)(1 - V) - (1 - V)(1 - U) \;=\; (q - 1)\,V U$$
   (`0.0` exact 85-dps residual at $q_0$), isolating the non-commutative degree-2 defect cancelled in Faddeev–Kashaev's five-term quantum-dilogarithm pentagon identity.
3. **Frobenius GB-depth stabilisation vs tail sensitivity (`frobeniusPartialSum_truncation_and_tail_sensitivity`):**
   Proves that $\sum_{k=0}^N \mathrm{pairing}(k)$ stabilises identically for all $N \ge k_\star$ whenever $\mathrm{pairing}(k) = 0$ for $k > k_\star$, whereas any non-vanishing stratum $\mathrm{pairing}(k_\star + 1) \neq 0$ shifts the partial sum (at $q_0, x_0 = h_0, k_\star = 3$: unstratified $k = 4$ term magnitude $q_0^4 h_0^4 = 2.89964388\dots \times 10^{-3} \neq 0$), isolating `QuantumDilogarithmGbDepthStratificationPremise` (`0` instances, `selected = "none"`).

### 2.5 85-dps Witness Summary Table (`eightfold-colorcharm-boyle-excdiv-qdilog.witness.json`)

| Assertion Name | Computed Residual | Expected | Tolerance | Verdict |
| :--- | :--- | :--- | :--- | :--- |
| `qou_q6lw_cleared_colour_avg_hecke_and_line_collapse_85dps_check` | `0.0` | `0.0` | `1.0e-86` | **PASS** |
| `qou_q6lw_charge_conjugation_9sheet_symmetry_and_zero_nucleon_charm_check` | `0.0` | `0.0` | `0.0` | **PASS** |
| `qou_tekm_polytropic_eos_negative_mayer_b2_and_no_cyclotomic_resonance_check` | `4.79403659e-94` | `0.0` | `1.0e-86` | **PASS** |
| `qou_qb7u_blowup_e2_minus1_fibre_hecke_skein_and_injectivity_refutation_check` | `1.87267054e-96` | `0.0` | `1.0e-86` | **PASS** |
| `qou_reya_finite_qpochhammer_functional_eq_and_depth3_85dps_check` | `9.36335271e-97` | `0.0` | `1.0e-86` | **PASS** |
| `qou_reya_noncommuting_weyl_pentagon_defect_and_frobenius_strata_85dps_check` | `0.0` | `0.0` | `1.0e-86` | **PASS** |

---

## 3. Literature Checked

1. **L. D. Faddeev & R. M. Kashaev (1994)**, *"Quantum Dilogarithm"*, Modern Physics Letters A **9**(5), 427–434 (`arXiv:hep-th/9310070`) — establishes the shift functional equation $(1 + q^{1/2} x)\Psi_q(x) = \Psi_q(q x)$ for the infinite $q$-Pochhammer product $(x; q)_\infty$ and the five-term Weyl-pair pentagon relation $\Psi_q(U)\Psi_q(V) = \Psi_q(V)\Psi_q(q^{-1/2} U V)\Psi_q(U)$ whose degree-2 commutator defect $(1 - U)(1 - V) - (1 - V)(1 - U) = (q - 1) V U$ is proved in Section 3 (`weyl_qbinomial_and_pentagon_defect`).
2. **M. P. Schützenberger (1953)**, *"Une interprétation de certaines solutions de l'équation fonctionnelle: $F(x + y) = F(x) F(y)$"*, Comptes Rendus de l'Académie des Sciences Paris **236**, 352–353 — proves the non-commutative $q$-binomial expansion $(U + V)^n = \sum_{k=0}^n \binom{n}{k}_q V^k U^{n-k}$ for $U V = q V U$ over associative rings.
3. **R. Hartshorne (1977)**, *Algebraic Geometry*, Graduate Texts in Mathematics **52**, Springer, Ch. V §3 (Proposition V.3.1 & V.3.2) — proves that blowing up a point on a smooth surface introduces an exceptional divisor $E \simeq \mathbb{P}^1$ with Picard group $\mathrm{Pic}(\widetilde{X}) \simeq \mathrm{Pic}(X) \oplus \mathbb{Z} E$, self-intersection $E^2 = -1$, orthogonality $\pi^* D \cdot E = 0$, and strict-transform intersection $(\pi^* D - m E)^2 = D^2 - m^2$ (`exceptionalDivisor_self_intersection_and_blowdown`).
4. **C. Kassel (1995)**, *Quantum Groups*, Graduate Texts in Mathematics **155**, Springer — Chapters IV & X for the quadratic Iwahori–Hecke relation $(T_i - q)(T_i + q^{-1}) = 0$, invertibility $T_i^{-1} = T_i - (q - q^{-1})$, reduced Burau representation, and quantum-integer positivity $[m]_q > m$ for real $q > 1$.
5. **J. E. Mayer & M. G. Mayer (1940)**, *Statistical Mechanics*, John Wiley & Sons, Ch. 13 — defines the thermal cluster virial expansion $P/(k_B T) = \rho + B_2(T)\rho^2 + \dots$ and the Boyle point $B_2(T_B) = 0$ separating net two-body attraction ($B_2 < 0$) from net repulsion ($B_2 > 0$).
6. **L. Boyle (2020)**, *"The Standard Model, The Exceptional Jordan Algebra, and Triality"*, `arXiv:2006.16265` (`folio/references/boyle2020.json`) — disambiguated in Section 1B: sole `boyle` key in the repository bibliography, treating $J_3(\mathbb{O}_{\mathbb{C}})$ fermion generations rather than thermodynamic Boyle virial behaviour.

---

## 4. Open Modelling Decisions (Full Six-Part Decision Frame)

### Decision Lead (What Is Being Decided and Why It Requires the Author)

While `qou-q6lw` (confirming that the inter-nucleon additive term $-(q - q^{-1})/2 \cdot 1$ belongs to the 9-sheet colour-singlet gluon-exchange sector rather than charm $\mathfrak{c}$) and the algebraic diagnostics of `qou-tekm` are settled outright, two manuscript conjecture blocks — `conj:vertex-is-exceptional-divisor` (`folio/quantum-observable-universe/braids-and-knots/vertex-is-exceptional-divisor.{md,lean}`, bean `qou-qb7u`) and `conj:quantum-dilogarithm-stratified` (`folio/quantum-observable-universe/mass-endomorphism/quantum-dilogarithm-stratified.{md,lean}`, bean `qou-reya`) — require an author modelling decision on **whether to narrow `vertex_completeness` in the authoritative manuscript triple to invertible divisor-supported transitions (`ExceptionalDivisorQuantumNumberCompletenessPremise`) in a follow-up manuscript PR, or leave both manuscript triples untouched as tracked open conjectures alongside this PR's zero-instance Stage-`T2` carriers**. Note that in `VertexIsExceptionalDivisor.lean` line 48, `vertex_completeness` currently asks finite words of invertible Hecke vertex operators to generate **every** linear endomorphism `target : V →ₗ[R] V`, which `refutes_base_shift_and_unrestricted_noninjective_completeness` proves impossible on any multi-point state space because compositions of injective maps cannot equal non-injective projections.

### Option 1 — Keep All Manuscript Content Triples Untouched and Track the Three Zero-Instance Stage-`T2` Premise Carriers (`BoyleVirialResonancePremise`, `ExceptionalDivisorQuantumNumberCompletenessPremise`, `QuantumDilogarithmGbDepthStratificationPremise`)

- **What it means:** Merge only the four net-new Wave-12D files (`ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog.lean`, the 85-dps probe and stamped witness, and this audit doc). Do not modify `vertex-is-exceptional-divisor.{md,lean}`, `quantum-dilogarithm-stratified.{md,lean}`, or `eos-borromean-cfl.md` in this tranche.
- **What it costs:** Zero edits to existing manuscript `.ts`/`.md`/`.lean` triples, zero `kg-update` content-graph churn, and zero conflict risk with concurrent Eightfold Way branches.
- **What it risks:** Readers inspecting `folio/quantum-observable-universe/braids-and-knots/vertex-is-exceptional-divisor.lean` directly will still see the over-broad `∀ target : V →ₗ[R] V` quantification in `VertexExceptionalDivisorConjecture.vertex_completeness` until a dedicated Stage-`T2` content-triple migration PR narrows that clause.
- **What it commits to:** Keeps `conj:vertex-is-exceptional-divisor` and `conj:quantum-dilogarithm-stratified` open and falsifiable (`0` instances, `selected = "none"`), while recording the exact injectivity refutation and scoped replacement carrier in Lean's kernel for the later Stage-`T3 → T2` content-block migration.

### Option 2 — Open a Follow-Up Manuscript Content-Triple PR Narrowing `conj:vertex-is-exceptional-divisor` Clause 3 to Invertible Divisor-Supported Quantum-Number Transitions

- **What it means:** In a dedicated follow-up manuscript PR, update `folio/quantum-observable-universe/braids-and-knots/vertex-is-exceptional-divisor.{md,lean}` so Clause 3 ("Completeness for quantum-number change") quantifies over admissible invertible, base-fixing fibre transitions (`ExceptionalDivisorQuantumNumberCompletenessPremise`) rather than arbitrary non-injective linear maps `V →ₗ[R] V`, while keeping `conj:quantum-dilogarithm-stratified` open pending an explicit finite Gröbner-basis cutoff $k_\star$ on $H_n(q)$.
- **What it costs:** One focused 2-file edit (`vertex-is-exceptional-divisor.md` and `vertex-is-exceptional-divisor.lean`), plus a full `kg-update-check.sh --check` and LaTeX render pass (~15 minutes, no long compute).
- **What it risks:** Touches an authoritative Stage-`T3` Lean content block (`Module R V`, `LinearMap`), which must either be migrated simultaneously to Stage `T2` or carefully scoped so `pre-transcription-audit.py` ratchets do not regress.
- **What it commits to:** Permanently aligns the formal Lean statement of `conj:vertex-is-exceptional-divisor` with its prose intent ("every quantum-number transition admissible within the model") by excluding non-bijective projection maps from the target space of invertible braid words.

### Explicit Default (If the Author Takes No Action)

If the author says nothing or defers, **Option 1 holds by default**: no existing manuscript `.ts`, `.md`, or `.lean` file is altered, `BoyleVirialResonancePremise`, `ExceptionalDivisorQuantumNumberCompletenessPremise`, and `QuantumDilogarithmGbDepthStratificationPremise` remain at `0` instances (`selected = "none"`), and all empirical comparison tables are completely unchanged.

### Blast Radius in Physics-and-Paper Terms

- **Empirical comparisons moved:** **Zero** (`0` CODATA, AME2020, or PDG comparison numbers read any symbol in this module or the two open conjecture blocks).
- **Manuscript sections informed:**
  - `folio/quantum-observable-universe/brings-surface/inter-nucleon-channel-color-tube.md` and `c-from-color-flavor-swap.md` (`qou-q6lw`: confirms the additive Skein term is colour-tube gluon exchange and $C$ is discrete charge conjugation, with zero charm $\mathfrak{c}$ content in nucleons).
  - `folio/quantum-observable-universe/observations/eos-borromean-cfl.md` (`qou-tekm`: confirms the cold $n_B^{5/3}$ Fermi-gas polytrope has no quadratic thermal virial $B_2 \rho^2$ term and no real-$q(x) > 1$ cyclotomic resonance).
  - `folio/quantum-observable-universe/braids-and-knots/vertex-is-exceptional-divisor.{md,lean}` (`qou-qb7u`) and `folio/quantum-observable-universe/mass-endomorphism/quantum-dilogarithm-stratified.{md,lean}` (`qou-reya`), neither of which has downstream theorem consumers in the empirical mass or nuclear-binding pipeline.

### Recommendation (Marked as Judgement)

**Judgement (not a finding):** Take **Option 1** for Wave-12D so this derivation-gap drain lands cleanly with zero existing-file blast radius, and schedule **Option 2** inside the Stage-`T3 → T2` transcription pass on `braids-and-knots/vertex-is-exceptional-divisor.lean` so the `Module`/`LinearMap` removal and the invertible-transition narrowing of Clause 3 happen together in one coherent edit.
