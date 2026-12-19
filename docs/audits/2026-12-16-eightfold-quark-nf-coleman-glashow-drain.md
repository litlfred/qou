# Eightfold Way & Quark-State Derivation-Gap Drain (`qou-qs1d`, `qou-usxh`, `qou-agc6`, `qou-8q7e`)

**Date:** `2026-12-16`  
**Epics:** `qou-8lxd` (*Eightfold Way / SM derived from QOU*), `qou-4iop` (*Standard Model closure*)  
**Beans addressed:** `qou-qs1d`, `qou-usxh`, `qou-agc6`, `qou-8q7e`  
**Tracking issue:** `#15217`  
**Anti-fit & local-patch discipline:** `NO FITTING, EXCEPT CAL-1/2/3` (`fitted_parameters = 0`, `selected = "none"`). Across the framework $q(x) > 1$ varies locally across spacetime patches; $q_0 = q_{\mathrm{at}}(95)$ enters strictly in the companion 85-dps witness as our local proton-pinned ambient patch benchmark (`q0Anchor = "proton"`).

---

## 1. Deliverables & Pre-Transcription Stage-`T2` Footprint

This tranche adds **four net-new files** (`0` edits to existing tracked files, `0` conflicts with sibling branches):

1. **Stage-`T2` Lean 4 proof module:**
   `folio/quantum-observable-universe/lean/QOU/EightfoldWay/GammaGammaQuarkHookAndColemanGlashow.lean`
   - **Pre-transcription stage:** `Stage T2` (`t4_hits = 0`, `t3_hits = 0`).
   - **Base ring:** `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`.
   - **Axiom & strangler audit:** `0` `sorryAx`, `0` custom axioms, `0` `Matrix`, `0` post-transcription `Module`/`LinearMap`/`Algebra`, `0` `[Field]`, `0` `Classical`, `0` `noncomputable`, `0` `ℝ`/`ℂ`, `0` empirical literals, `0` global instances on provenance structures (Rule 13a).
2. **85-dps proton-pinned zero-fit verification probe:**
   `computations/eightfold_way/eightfold_quark_nf_coleman_glashow_probe.py`
   - `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `selected = "none"`, `0` `float64` literals, `0` pasted reference literals (all six PDG 2024 baryon-octet comparison masses read directly from `qou_substrate.library` `pdg-2024` and formatted via `fmt_datum`).
3. **Committed 85-dps witness (`0` `SELF-stale` via two-commit stamp):**
   `computations/eightfold_way/eightfold-quark-nf-coleman-glashow.witness.json`
4. **Audit report:**
   `docs/audits/2026-12-16-eightfold-quark-nf-coleman-glashow-drain.md`

---

## 2. Theorem-by-Theorem Summary & 85-dps Local Patch Benchmark Verification

### Part I — `qou-qs1d` & `qou-usxh`: `(2, 1)`-Hook Projected Degree-$\ge 1$ $\mathrm{NF}(\gamma_+\gamma_-)$ Quark-Pair State

Prior files (`PhotonPairNormalForm.lean`, `GammaGammaPairChannels.lean`, `QuarkFromHookProjection.lean`) established the 6-basis normal form of $H_3(h)$ (`[1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0]`) and the abstract $6 = 1 + 4 + 1$ dimension split, but left open the explicit ring-first $(2, 1)$ Wedderburn central idempotent action on $\mathrm{deg}_{\ge 1}\mathrm{NF}(\gamma(\varphi)\gamma(\psi))$ and why opposite-helicity `N1` chiral photons populate the 4D quark hook block while the bare $\varphi = \psi = 0$ reference vanishes.

In `GammaGammaQuarkHookAndColemanGlashow.lean` (`section GammaGammaHookProjection`), we construct and prove over every `[CommRing R]`:

- **`H3NF R` & `h3nf_hecke_artin_and_assoc`:** Explicit 6-coordinate normal-form algebra (`0` `Matrix`/`Module`) satisfying $\sigma_0^2 = h\sigma_0 + 1$, $\sigma_1^2 = h\sigma_1 + 1$, $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$, and full associativity `(a * b) * c = a * (b * c)`.
- **`hookIdemp21_central_idempotent_and_wedderburn_split`:** Defines the $[3]_q$-cleared central $(2, 1)$ Wedderburn hook idempotent
  $$e_{(2,1)}(h) = 2\cdot 1 + h(\sigma_0 + \sigma_1) - (\sigma_0\sigma_1 + \sigma_1\sigma_0)$$
  (requiring **zero division and zero $q^{-1}$**) and proves:
  1. $e_{(2,1)}(h) \cdot x = x \cdot e_{(2,1)}(h)$ for all $x \in H_3(h)$;
  2. $e_{(2,1)}(h)^2 = (h^2 + 3)\, e_{(2,1)}(h)$ (since $[3]_q = q^2 + 1 + q^{-2} = h^2 + 3$);
  3. Whenever $q \cdot q_i = 1$ and $h = q - q_i$ ($d = q + q_i = [2]_q$), combining $e_{(2,1)}(h)$ with the $[2]_q[3]_q$-cleared 1D trivial idempotent $e_{(3)}(q_i)$ and 1D sign idempotent $e_{(1,1,1)}(q)$ yields the complete orthogonal Wedderburn decomposition
     $$d(h^2 + 3)\cdot 1 = d\, e_{(2,1)}(h) + e_{(3)}(q_i) + e_{(1,1,1)}(q), \qquad e_{(2,1)} e_{(3)} = e_{(2,1)} e_{(1,1,1)} = e_{(3)} e_{(1,1,1)} = 0.$$
  Independent 95-dps check in the $2 \times 2$ reduced-Burau $(2, 1)$ representation confirms $\rho_{(2,1)}(e_{(2,1)}) = [3]_{q_0} I_2$ and $\rho_{(2,1)}(e_{(3)}) = \rho_{(2,1)}(e_{(1,1,1)}) = 0$ to residual $3.75 \times 10^{-96}$.
- **`quarkHookPairState` & `bare_vacuum_vs_chiral_photon_pair_hook21_population`:** Defines the $(2, 1)$-hook projected degree-$\ge 1$ photon-pair state
  $$\Psi_{\mathrm{hook}}(h; \varphi, \psi) := e_{(2,1)}(h)\cdot \mathrm{deg}_{\ge 1}\bigl(\mathrm{NF}(\gamma(\varphi)\cdot \gamma(\psi))\bigr)$$
  and single-letter quark-flavour extractor `extractHookLetterChannels` $(\sigma_0, \sigma_1)$, proving:
  1. **Bare vacuum collapse (`qou-usxh`):** At $\varphi = \psi = 0$, $\gamma(0)\cdot\gamma(0) = 1$, so $\mathrm{deg}_{\ge 1}(\gamma_0^2) = 0$, $\Psi_{\mathrm{hook}}(h; 0, 0) = 0$, and `extractHookLetterChannels = (0, 0)` identically for every $h \in R$.
  2. **Opposite-helicity `N1` chiral pair (`qou-qs1d`, `qou-usxh`):** For $\gamma_+ = 1 + (q h) V$ and $\gamma_- = 1 + (-q^{-1} h) V$ where $V = \sigma_0\sigma_1^{-1} = -h\sigma_0 + \sigma_0\sigma_1$:
     $$\gamma_+ \cdot \gamma_- = 1 + h^2(V - V^2), \qquad e_{(2,1)}(h)\cdot (V - V^2) = (h^2 + 3)(V - V^2),$$
     so $V - V^2$ lies **$100\%$ inside the 4D $(2, 1)$ Wedderburn hook block** (zero leakage into $(3)$ or $(1, 1, 1)$).
  3. **Strict positivity for $1 < q$ (`chiral_photon_pair_hook21_strictly_nonzero`):** On $\Psi_{\mathrm{hook}}(h; \gamma_+, \gamma_-)$,
     $$c_{01} - c_{10} = h^2(h^2 + 2)(h^2 + 3) > 0, \qquad c_{\sigma_1} - c_{\sigma_0} = h^3(h^2 + 2)(h^2 + 3) > 0.$$
     At our local ambient patch benchmark $q_0 = 1.10997858\dots$, $c_{01} - c_{10} = +0.27187190\dots$ and $c_{\sigma_1} - c_{\sigma_0} = +0.05683762\dots$ (`residual = 9.36e-96`).

---

### Part II — `qou-agc6`: $(q - 1)^3$ Triple-Zero Flavour Valuation vs $U_q(\mathfrak{sl}_2)$ Casimir & Pivot Simple-Zero Obstruction

Bean `qou-agc6` requires an exact algebraic audit of why neither $U_q(\mathfrak{sl}_2)$ Casimirs nor Schur–Weyl pivot powers $1 - q^{2k}$ can produce a $(q - 1)^3$ per-quark flavour splitting, together with the ring-first valuation and bar-parity properties of candidate $(q - 1)^3$ carriers (`selected = "none"`):

- **`triple_zero_valuation_and_bar_parity_commRing` (`[CommRing R]`, `0 [Field]`):** Parameterising $s \cdot s_i = 1$ ($q = s^2$, $q_i = s_i^2$, $h = q - q_i$, $\hbar_q = 1 - q_i$, $t = q - 1$):
  1. **Exact $(q - 1)^3$ valuation of $h^2 \hbar_q$:**
     $$q^3 (h^2 \hbar_q) = (q + 1)^2 (q - 1)^3 = (4 + 4t + t^2) t^3,$$
     confirming valuation $v_{q-1} = 3$ with non-zero leading coefficient $4$.
  2. **Non-bar-oddness of $A(s) = h^2 \hbar_q s_i = h^2 \hbar_q / \sqrt{q}$:** Under $s \leftrightarrow s_i$ ($q \leftrightarrow q^{-1}$),
     $$A(s_i) = -q^2 A(s) \neq -A(s)$$
     (at $q_0$, $A(q_0) = +0.004110355\dots$ while $A(q_0^{-1}) = -0.005064173\dots$, leaving bar-sum $-0.000953818\dots \neq 0$).
  3. **Exact bar-oddness & matching $4(q - 1)^3$ jet of the chiral hook amplitude $B(q) = h^3 / [2]_q$:** Notice that Part I's single-letter quark-channel asymmetry $c_{\sigma_1} - c_{\sigma_0} = h^3 (h^2 + 2)(h^2 + 3)$ carries the natural $h^3$ factor! Dividing by $[2]_q = q + q^{-1}$ gives $B(q) = h^3 / (q + q^{-1})$ (`+0.004543860...` at $q_0$), which is **rational in $q$** (requiring no $\sqrt{q}$ choice), **strictly bar-odd** ($B(q^{-1}) = -B(q)$), and satisfies
     $$q(q^3 h^3) - (q^2 + 1)\bigl(q^3(h^2 \hbar_q)\bigr) = (q + 1)^2 (q - 1)^4,$$
     proving that $h^3 / [2]_q$ and $h^2 \hbar_q / \sqrt{q}$ share the **identical $4(q - 1)^3$ leading jet** and diverge first at $(q - 1)^4$. Both carriers are recorded honestly with `selected = "none"`.
- **`uq_casimir_degeneracy_and_pivot_simple_zero_obstruction` (`[CommRing R]`):**
  1. Any $U_q(\mathfrak{sl}_2)$-invariant Casimir $C$ commuting with the lowering generator $F$ has identical eigenvalue on $p$ and $n = F p$ ($C(Fp) = F(Cp) = c \cdot Fp$).
  2. Every cleared Schur–Weyl pivot numerator $6(1 - q^{2k})$ factors over `[CommRing R]` as $(q - 1)\cdot (-6 \sum_{j=0}^{2k-1} q^j)$, whose cofactor evaluates at $q = 1$ to $-12 k \neq 0$ for all $k \ge 1$ — proving $v_{q-1} = 1$, never $3$.

---

### Part III — `qou-8q7e`: Discriminating Prediction Beyond Gell-Mann–Okubo — Zero-Parameter Second-Order Coleman–Glashow Breaking vs PDG 2024

First-order $U$-spin symmetry yields the Coleman–Glashow baryon-octet relation (Coleman & Glashow 1961)
$$\mathrm{CG} := (\Delta_\Sigma - \Delta_N) - \Delta_\Xi = 0, \qquad \Delta_N = M_n - M_p,\quad \Delta_\Sigma = M_{\Sigma^-} - M_{\Sigma^+},\quad \Delta_\Xi = M_{\Xi^-} - M_{\Xi^0}.$$
In `GammaGammaQuarkHookAndColemanGlashow.lean` (`section ColemanGlashowSecondOrderDiscriminator`), we prove why $\mathrm{CG}$ is a clean second-order discriminator beyond Gell-Mann–Okubo (`E8` / `qou-8q7e`):

1. **Unconstrained $\mathrm{SU}(3)_f$ $27$-plet freedom (`coleman_glashow_first_order_and_su3_27plet_freedom`):** While first-order $U$-spin gives $\mathrm{CG} = 0$, adding an arbitrary $\mathrm{SU}(3)_f$ second-order $27$-plet $\Delta I = 1$ operator shifts $\mathrm{CG} = c_{27}$, leaving both sign and magnitude completely free in conventional $\mathrm{SU}(3)_f$ phenomenology.
2. **Morpurgo $1 + 2$-body blindness & $3$-strand Borromean Vandermonde sign (`coleman_glashow_two_body_blind_and_borromean_vandermonde`, `borromean_vandermonde_cg_neg_of_ordered`):**
   - For *every* 1-body + symmetric 2-body constituent Hamiltonian $M_{1+2}(q_1, q_2, q_3) = \sum_i m(q_i) + \sum_{i < j} V(q_i, q_j)$ — even with completely arbitrary $U$-spin-breaking $V_{ds} \neq V_{us}$ and $V_{dd} \neq V_{uu}$ — $\mathrm{CG} = 0$ identically (Morpurgo 1989).
   - Adding a 3-strand multiplicative Borromean interaction $\kappa_3 w(q_1) w(q_2) w(q_3)$ yields the exact Vandermonde product
     $$\mathrm{CG} = -\kappa_3 (w_d - w_u)(w_s - w_u)(w_s - w_d) < 0 \qquad (\kappa_3 > 0,\ w_u < w_d < w_s).$$
3. **Zero-free-parameter $q$-Chebyshev strangeness-curvature law (`coleman_glashow_qCheb_second_order_zero_parameter_law`):**
   Because $\Delta(-I_3) = (1, 2, 1)$ across the three strangeness rungs $(N, \Sigma, \Xi)$ ($s = 0, 1, 2$), modulating $(-I_3)$-linear isospin breaking across strangeness rungs by the unit-step balanced $q$-Chebyshev ladder $f(s) = \alpha + \kappa_I [s + 1]_q$ ($[1]_q = 1, [2]_q = d, [3]_q = d^2 - 1$, so $\Delta_N = f(0), \Delta_\Sigma = 2 f(1), \Delta_\Xi = f(2)$) eliminates **both** $(\alpha, \kappa_I)$:
   $$(d^2 - 2)\,\mathrm{CG} = -d(d - 2)(\Delta_\Xi - \Delta_N),$$
   proving over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that for $1 < q$ and $\Delta_N < \Delta_\Xi$, $\mathrm{CG} < 0$ unconditionally with **zero fitted parameters**. We also prove the two-step $[2s + 2]_q$ companion identity $([6]_q - [2]_q)\,\mathrm{CG}_2 = -h^2 [4]_q (\Delta_\Xi - \Delta_N)$ (`coleman_glashow_twoStep_qCheb_companion_law`, `selected = "none"`).

#### 85-dps Comparison Against PDG 2024 (`qou_substrate.library`, `pdg-2024`, `0` fitted parameters)

| Quantity | Value (`MeV` or dimensionless) | Provenance / Status |
|---|---|---|
| $\Delta_N = M_n - M_p$ | $1.29333234\ \mathrm{MeV}$ | PDG 2024 (`939.5654205 - 938.27208816`) |
| $\Delta_\Sigma = M_{\Sigma^-} - M_{\Sigma^+}$ | $8.079\ \mathrm{MeV}$ | PDG 2024 (`1197.449 - 1189.37`) |
| $\Delta_\Xi = M_{\Xi^-} - M_{\Xi^0}$ | $6.85\ \mathrm{MeV}$ | PDG 2024 (`1321.71 - 1314.86`) |
| $\Delta_\Xi - \Delta_N$ | $5.557\ \mathrm{MeV}$ | PDG 2024 baseline difference |
| $\mathrm{CG}_{\mathrm{obs}} = (\Delta_\Sigma - \Delta_N) - \Delta_\Xi$ | $-0.0643 \pm 0.225\ \mathrm{MeV}$ | PDG 2024 quadrature uncertainty |
| Unit-step $[s + 1]_{q_0}$ ratio $-d_0(d_0 - 2)/(d_0^2 - 2)$ | $-0.01072193\dots$ | Zero-parameter Stage-`T2` ratio at $q_0$ |
| **Unit-step $\mathrm{CG}_{\mathrm{pred}}(q_0)$** | **$-0.05958\ \mathrm{MeV}$** | **$|z| = 0.0211\sigma$ (`0` fitted parameters, `selected = "none"`)** |
| Two-step $[2s + 2]_{q_0}$ ratio $-h_0^2 [4]_{q_0}/([6]_{q_0} - [2]_{q_0})$ | $-0.04103515\dots$ | Companion zero-parameter ratio at $q_0$ |
| **Two-step $\mathrm{CG}_{\mathrm{pred},2}(q_0)$** | **$-0.2280\ \mathrm{MeV}$** | **$|z| = 0.727\sigma$ (`0` fitted parameters, `selected = "none"`)** |

Both zero-parameter $q$-Chebyshev candidates predict the **negative sign** ($\mathrm{CG} < 0$) and lie well inside the $1\sigma$ PDG 2024 band ($0.021\sigma$ for unit-step $[s + 1]_{q_0}$, $0.73\sigma$ for two-step $[2s + 2]_{q_0}$), whereas conventional first-order $U$-spin gives $0$, any $1 + 2$-body constituent model gives $0$, and $\mathrm{SU}(3)_f$ $27$-plet perturbation theory leaves sign and magnitude unconstrained.

---

## 3. Literature Checked

1. **S. Coleman & S. L. Glashow (1961),** *Electrodynamic Properties of Baryons in the Unitary Symmetry Scheme*, Phys. Rev. Lett. **6**, 423–426 — original derivation of the first-order $U$-spin baryon-octet mass relation $(M_{\Sigma^-} - M_{\Sigma^+}) - (M_n - M_p) - (M_{\Xi^-} - M_{\Xi^0}) = 0$.
2. **M. Gell-Mann (1962),** *Symmetries of Baryons and Mesons*, Phys. Rev. **125**, 1067–1084; **S. Okubo (1962),** *Note on Unitary Symmetry in Strong Interactions*, Prog. Theor. Phys. **27**, 949–966 — Eightfold Way $\mathbf{8}$ octet mass formula and second-order $\mathbf{27}$-plet representation structure.
3. **G. Morpurgo (1989),** *Field-theory parameterization of baryon masses and the Coleman-Glashow relation*, Phys. Rev. D **40**, 2997–3011 — theorem that every 1-body + 2-body additive/pairwise operator cancels identically in the Coleman–Glashow combination, isolating genuine 3-quark (3-strand) interactions as the sole contributor to $\mathrm{CG} \neq 0$.
4. **N. Iwahori (1964),** *On the structure of a Hecke ring of a Chevalley group over a finite field*, J. Fac. Sci. Univ. Tokyo Sect. I **10**, 215–236; **H. Wenzl (1988),** *Hecke algebras of type $A_n$ and subfactors*, Invent. Math. **92**, 349–383 — Wedderburn decomposition $H_3(q) \cong K \oplus M_2(K) \oplus K$ and central $(2, 1)$ hook idempotent formula.
5. **S. Navas et al. (Particle Data Group, 2024),** *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (`qou_substrate.library` dataset `pdg-2024`) — experimental baryon-octet masses and uncertainties for $p, n, \Sigma^\pm, \Xi^{0,-}$.

---

## 4. Framed Owner Decision (`qou-agc6` Carrier Choice & `qou-8q7e` Umbrella Wiring)

**Decision required:** Whether to keep both $(q - 1)^3$ triple-zero carriers ($h^2 \hbar_q / \sqrt{q}$ vs bar-odd rational $h^3 / [2]_q$) and both zero-parameter $q$-Chebyshev Coleman–Glashow step conventions ($[s + 1]_q$ vs $[2s + 2]_q$) recorded side-by-side with `selected = "none"` until an operator-level Hecke derivation selects between them, or to wire one of them into `QOU.lean` and the Eightfold Way paper prose now.

### Option 1 — Keep `selected = "none"` in standalone Stage-`T2` + 85-dps witness until operator-level selection is derived (Recommended)
- **What it means:** Land `GammaGammaQuarkHookAndColemanGlashow.lean`, `eightfold_quark_nf_coleman_glashow_probe.py`, `eightfold-quark-nf-coleman-glashow.witness.json`, and this audit report as self-contained Stage-`T2` artefacts with `selected = "none"`, recording both $(q - 1)^3$ carriers and both $q$-Chebyshev step conventions without picking a winner empirically or editing `.md` prose.
- **What it costs:** Zero extra files touched (`4` net-new files only, `0` `.md`/`.ts`/`QOU.lean` merge conflicts with active swarm PRs).
- **What it risks:** Paper prose in `folio/quantum-observable-universe/eightfold-way/` does not yet cite `GammaGammaQuarkHookAndColemanGlashow.lean` until a dedicated exposition wiring tranche runs.
- **What it commits to:** Preserves strict `NO FITTING, EXCEPT CAL-1/2/3` anti-selection discipline — whichever carrier/step law wins later must be forced by the 3-strand Hecke trace map rather than by $0.02\sigma$ vs $0.73\sigma$ proximity to PDG 2024.

### Option 2 — Wire `GammaGammaQuarkHookAndColemanGlashow` into `QOU.lean` and `eightfold-way/*.md` prose in a follow-up PR keeping `selected = "none"`
- **What it means:** Import the new Stage-`T2` Lean module in `QOU.lean` and add a comparison remark in the Eightfold Way Coleman–Glashow block presenting both unit-step ($-0.0596\ \mathrm{MeV}$) and two-step ($-0.228\ \mathrm{MeV}$) predictions alongside PDG 2024 ($-0.064 \pm 0.225\ \mathrm{MeV}$).
- **What it costs:** Touches `QOU.lean` (high-contention root umbrella) plus 1–2 `.ts`/`.md`/`.lean` content triples and `.attestations.json` regeneration (~20 minutes once swarm Lean traffic clears).
- **What it risks:** Rebase contention on `QOU.lean` if done mid-swarm; fully reversible.
- **What it commits to:** Makes the second-order Coleman–Glashow bound visible to paper readers while still keeping `selected = "none"` until the strangeness-step index ($s + 1$ vs $2s + 2$) is derived from the baryon-octet diquark projector.

- **Default (if the author says nothing):** Option 1 holds; all four net-new files remain self-contained with `selected = "none"`, zero existing files or paper blocks are altered, and no consumer breaks.
- **Blast radius:** Zero existing Python producers, witnesses, or Lean modules import these four net-new files (`0` downstream callers affected).
- **Recommendation (judgement, not finding):** Take **Option 1** during the active swarm wave (zero contention, strict anti-selection hygiene), then execute **Option 2** in the post-swarm Eightfold Way exposition consolidation pass.
