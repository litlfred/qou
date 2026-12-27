# Hard-Root Attack #3 Audit: `N70` (Bring-Curve Quantum Reeb Transfer-Operator Resolvent on $\Sigma_4$) & `F7` (`1/α` Bloch–Schwinger Form C Unification)

- **Date:** 2026-12-24
- **Branch:** `antigravity/attack-root-n70-bring-reeb-transfer-resolvent-and-f7`
- **Status:** Certified zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Lean 4.24.0 Module (Stage T2, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `10` public theorems, `0 sorry`, `0` custom axioms, `0` boundary hits, `0/0/0` lint):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/N70BringReebResolventAndF7Attack.lean` (imported in `QOU.lean`)
- **110/85-dps Certified Producer & Witness (`python-flint` `arb` + `mpmath` + `SymPy`, strict 2-step SHA):**
  `computations/standard_model/n70_bring_reeb_resolvent_f7_attack_probe.py`
  `computations/standard_model/n70-bring-reeb-resolvent-f7-attack.witness.json`

> **Register separation:** Per swarm rules, this PR does not edit `folio/quantum-observable-universe/introduction/intro-named-choices.md`.

---

## 1. Executive Verdict on `N70` & `F7`

| Structural Root | Attack Vector | Exact Proved Result | Honest Verdict |
|---|---|---|---|
| **`N70`** (Bring residue $F_n(q) = (1 - h_q q^n)^{-1}$) | $S_5$-equivariant quantum Reeb transfer operator $\mathcal{L}_n(q)$ on $H^{1,0}(\Sigma_4) \cong \mathbf{4}_{\mathrm{std}}$, Fredholm Poincaré resolvent, $\infty \to 1$ shift collapse, and contractivity ceiling | 1. **Schur-handle collapse:** $\sum_{g \in S_5} \chi_{\mathrm{std}}(g)^2 = 120 = |S_5|$ forces any $S_5$-equivariant transfer operator $\mathcal{L}_n$ on $H^{1,0}(\Sigma_4)$ to be scalar $\lambda_n I_4$ with $\det(I_4 - \mathcal{L}_n) = (1-\lambda_n)^4$ and normalized resolvent $\frac{1}{g_{\mathrm{Bring}}}\mathrm{Tr}((I_4 - \mathcal{L}_n)^{-1}) = (1-\lambda_n)^{-1}$ (sharing `F7`'s exact $r = 1/g_{\mathrm{Bring}} = 1/4$ and $b_1 = 2g_{\mathrm{Bring}} = 8$!).<br>2. **$\infty \to 1$ collapse & deck-norm pinning:** The parameter-free shift $F_{n+1}^{-1} - q F_n^{-1} = 1 - q$ collapses all rungs to a single scalar $c = \lambda_0 / h_q$; matching the $H_3(q)$ skein deck-norm $(1 - c h_q)(1 + c h_q) = 1 - h_q^2$ with strict enhancement $F_0 > 1$ uniquely pins **$c = 1$**.<br>3. **Exact finite tower ceiling `n_max(q_0) = 15`:** Proved purely over ordered rings that on `[1106/1000, 1109979/1000000]` (enclosing proton-pinned $q_0 = 1.10997858\dots$), **`0 < D_n(q) ↔ n ≤ 15`** (`n_crit = 15.0002085`, `D_15 = +2.175 × 10⁻⁵ > 0 > -0.10995 = D_16`), explaining why Bring's tower terminates finitely and certifying all physical rungs ($n = 0, 3, 4, 10$) inside the strict contraction disk. | **SHARPLY NARROWED (stays honest active root):** All multi-rung freedom ($\infty \to 1$) and $4\times 4$ matrix structure are algebraically eliminated, and $c = 1$ is uniquely pinned by the $H_3(q)$ deck-norm. What remains open is the analytic construction of the $q$-deformed Reeb-twisted Szegő/Schwarz kernel on $\Sigma_4$ whose contour residue at $T(p,k)$ equals this Fredholm resolvent. |
| **`F7`** (`1/α` Form C two-loop Bloch $B_3$ defect $\Delta_{B_3}(q)$) | Stepping `N70`'s Reeb shift one rung down to $n = -1$, Form C cubic monotonicity, non-perturbative cutoffs, & CODATA 2022 sensitivity | 1. **Exact `N70` ↔ `F7` unification at `n = -1`:** Stepping $D_0 - q D_{-1} = 1 - q$ down one rung yields **`D_{-1}(q) = q⁻²` (`F_{-1}(q) = q²`)** and **`λ_{-1}(q) = h_q q⁻¹ = 1 - q⁻²`** — literally the exact polylogarithm fugacity and fundamental mode of `F7`'s Bloch–Schwinger defect $\Delta_{B_3}(q) = \zeta(3) - \mathrm{Li}_3(D_{-1}(q))$, with exact $k$-th mode factorization $1 - q^{-2k} = \lambda_{-1} S_k(q^{-2})$.<br>2. **Strict cubic monotonicity & Form B → Form C collapse:** Under $D_{-1}^{(c)} = 1 - c(1 - q^{-2})$, $1/\alpha(c)$ is strictly increasing in $c$: $c = 0$ recovers Form B (`-0.3652 ppb`, `-2.383σ`), while $c = 1$ lands on Form C (`-0.02411 ppb`, **`-0.157σ`**, **`15.15×` collapse** vs CODATA 2022).<br>3. **Non-perturbative cutoffs & honest `q_*^{(15)}` separation:** Exact ceilings $c < 1.000022$ ($n \le 15$), $c < 1.6849$ ($n \le 10$), $c < 5.3094$ ($n = -1$); Form C turning point at $\alpha_{\max} = 142.636$ ($1/\alpha_{\max} = 0.007011$); and evaluating Form C at $q_*^{(15)}$ (`+0.884 ppm` above $q_0$) is excluded by **`+39,400.7σ`** vs CODATA 2022 (certifying $q_0 \neq q_*^{(15)}$). | **NARROWED & UNIFIED WITH `N70`:** Ties `F7`'s fugacity $q^{-2}$ and Schur-handle factor $r = 1/4$ directly to `N70`'s $n = -1$ Bring Reeb resolvent. Deriving the dynamic identification $\Delta = \Delta_{B_3}(q)$ from a microscopic two-loop Schwinger calculation remains open. |

---

## 2. Formalized Stage-T2 Lean Theorems (`10` Public Theorems, `0 sorry`)

`QOU/StandardModel/N70BringReebResolventAndF7Attack.lean` proves 10 theorems over pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0` boundary hits, `0/0/0` lint):

| Section | Theorem | Exact Algebraic Content |
|---|---|---|
| §1 | `n70_f7_bring_s5_std4_schur_and_a4_gram` | $|S_5| = 120$, $\sum |C|\chi_{\mathrm{std}}^2 = 120$, $\sum |C|\chi_{\mathrm{std}} = 0$, $(1-\lambda)^4 F^4 = 1$, $4(1-\lambda)F = 4$, and exact $A_4$ Gram form on $\sum x_i = 0$ ($\det = 5$). |
| §2 | `reebPoincareSum_telescoping` | Exact finite-order telescoping $(1 - \lambda) S_K(\lambda) = 1 - \lambda^K$. |
| §2 | `n70_reeb_poincare_series_telescoping_and_contraction` | Exact resolvent remainder $F - S_K(\lambda) = \lambda^K F$, $1 < F$, and strict geometric contraction on $0 < \lambda < 1$. |
| §2 | `n70_multi_rung_collapse_and_minimal_datum_uniqueness` | Parameter-free shift $D_c(n+1) - q D_c(n) = 1 - q$, cleared resolvent shift $F_n - q F_{n+1} = (1-q) F_n F_{n+1}$, $\infty \to 1$ collapse $D_n = 1 - (1-D_0)q^n$, strict separation $D_c = D_1 \leftrightarrow c = 1$, and $H_3(q)$ deck-norm pinning of $c = 1$. |
| §3 | `n70_contractivity_equivalence_and_exact_low_rung_roots` | Strict monotonicity $\lambda_n < \lambda_{n+1}$, cleared contractivity $0 < D_n \leftrightarrow q^{n+1} - q^{n-1} < 1$, and exact critical thresholds at $n = 0$ ($\phi$), $n = 1$ ($\sqrt{2}$), and $n = 3$ ($\sqrt{\phi}$). |
| §3 | `n70_proton_patch_exact_tower_ceiling_nmax_15` | On $1106/1000 \le q \le 1109979/1000000$ (containing $q_0$), exact iff **`0 < D_n(q) ↔ n ≤ 15`**. |
| §4 | `n70_f7_minus_one_rung_fugacity_bridge` | Exact $n = -1 \to 0$ shift $D_0^{(c)} - q D_{-1}^{(c)} = 1 - q$, $D_{-1}^{(1)} = q^{-2}$, $k$-th mode factorization $1 - q^{-2k} = \lambda_{-1} S_k(q^{-2})$, ceiling $c(1-q^{-2}) < 1$, and strict $c$-monotonicity. |
| §4 | `f7_formC_sensitivity_and_turning_point_cutoff` | Exact cleared Form C cubic difference identity, strict monotonicity $c_2 < c_2' \leftrightarrow \alpha' < \alpha \leftrightarrow N < N'$, and non-perturbative large-$\alpha$ barrier when $H h^2 > c_2$. |
| §5 | `nonvacuity_int_witnesses` | Concrete `ℤ` satisfiability witnesses across §§1–4. |
| §5 | `n70_f7_attack_capstone_package` | Capstone bundling §§1–4 on the proton-pinned bracket. |

---

## 3. 110/85-dps Certified Numerical Verification (`python-flint` `arb` + `mpmath` + `SymPy`)

- **Cross-precision certification:** `FLINT` (110-dps `arb`) vs `mpmath` (105-dps) maximum discrepancy is **`1.28 × 10⁻¹⁰⁵`** across the entire Reeb spectrum $n = -1..17$ and **`3.82 × 10⁻¹⁰⁶`** on $\Delta_{B_3}(q_0)$; all `10` exact `SymPy` symbolic checks have `0` defect; all `20/20` assertions pass.
- **Bring Reeb Contractivity Spectrum at Proton-Pinned $q_0 = 1.1099785827513808\ldots$ (`h_0 = 0.2090602987956393...`):**
  - Exact continuous crossover: $n_{\mathrm{crit}}(q_0) = -\ln h_0 / \ln q_0 = \mathbf{15.000208479028\ldots}$ (`n_max = 15` EXACT!).
  - Critical roots: $q_*^{(0)} = \phi = 1.618034$, $q_*^{(1)} = \sqrt{2} = 1.414214$, $q_*^{(3)} = \sqrt{\phi} = 1.272020$, $q_*^{(10)} = 1.141686$, $q_*^{(15)} = 1.1099795635$ (`+0.8836 ppm` above $q_0$), $q_*^{(16)} = 1.1055010857$ (`< q_0`).
  - Terminal rungs: $\lambda_{14} = 0.90090$ ($F_{14} = 10.091$), $\lambda_{15} = 0.99997825$ ($D_{15} = +2.1753 \times 10^{-5} > 0$, $F_{15} = 45971.48$), $\lambda_{16} = 1.109954 > 1$ ($D_{16} = -0.109954 < 0$, **pole crossed**).
- **`F7` (`1/α`) Sensitivity to `N70` Base Datum $c$ via $D_{-1}^{(c)} = 1 - c(1 - q_0^{-2})$ vs CODATA 2022 (`137.035999177 ± 2.1 × 10⁻⁸`):**

| Reeb Datum `c` | $D_{-1}^{(c)}(q_0)$ | $\Delta_{B_3}^{(c)}(q_0)$ | $1/\alpha(0)$ (Form C Cubic) | Residual vs CODATA 2022 |
|---:|---:|---:|---:|---:|
| `0.00` (Form B) | `1.000000` | `0.000000` | `137.035999126951` | `-0.3652 ppb` (`-2.383σ`) |
| `0.50` | `0.905827` | `0.143962` | `137.035999151356` | `-0.1871 ppb` (`-1.221σ`) |
| **`1.00` (`N70` canonical)** | **`0.811654` (`q_0⁻²`)** | **`0.275737`** | **`137.035999173696`** | **`-0.0241 ppb` (`-0.157σ`, `15.15×` collapse!)** |
| `1.50` | `0.717481` | `0.399684` | `137.035999194708` | `+0.1292 ppb` (`+0.843σ`) |
| `2.00` | `0.623308` | `0.517646` | `137.035999214706` | `+0.2752 ppb` (`+1.796σ`) |

- **Honest Non-Perturbative & Boundary Checks:**
  - Requiring contractivity through $n = 15$ pins $c < 1.00002175$; through $n = 10$ pins $c < 1.68493$; and positivity of $D_{-1}^{(c)} > 0$ pins $c < q_0 / h_0 = 5.30937$.
  - Form C turning point (where $v_0 = H h^2 - c_2 > 0$ turns the cubic downward): $\alpha_{\max} = 142.636$ ($1/\alpha_{\max} = 0.007011$, $P(\alpha_{\max}) = 13572.38$).
  - Testing $q = q_*^{(15)}$ directly in Form C gives $1/\alpha = 137.03682659$ (`+6.038 ppm`, **`+39,400.7σ`** vs CODATA 2022), rigorously excluding $q_0 = q_*^{(15)}$ and confirming $q_0$ sits strictly inside the contractive disk.

---

## 4. Literature

1. E. S. Bring (1786); F. Klein, *Vorlesungen über das Ikosaeder* (Teubner, 1884); W. L. Edge, *Bring's curve*, J. London Math. Soc. **18**, 539 (1978).
2. G. Riera and R. E. Rodríguez, *The period matrix of Bring's curve*, Pacific J. Math. **154**(1), 179–200 (1992).
3. H. W. Braden and T. P. Northover, *Bring's curve: its period matrix and the vector of Riemann constants*, J. Algebra **371**, 169–196 (2012) [arXiv:1108.1510]; H. W. Braden and L. Disney-Hogg, Eur. J. Math. **10**, 3 (2024).
4. D. Ruelle, *Zeta-functions for expanding maps and Anosov flows*, Invent. Math. **34**, 231–242 (1976); *Dynamical Zeta Functions for Piecewise Monotone Maps of the Interval*, AMS CRM Monograph Series **4** (1994).
5. L. D. Faddeev and R. M. Kashaev, *Quantum dilogarithm*, Mod. Phys. Lett. A **9**, 427–434 (1994).
6. E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), *CODATA Recommended Values of the Fundamental Physical Constants: 2022*, Rev. Mod. Phys. / NIST (2024) [$\alpha^{-1} = 137.035999177(21)$].
7. Upstream QOU Waves: PR `#18942` (`NTableRootReductionN70F18Bridge`), PR `#18948` (`NTableWave5HardRootsWaveA`), PR `#18950` (`ElectroweakF6F7RunningBridge`), PR `#18984` (`NTableWave7BringN70AndN47Variational`).
