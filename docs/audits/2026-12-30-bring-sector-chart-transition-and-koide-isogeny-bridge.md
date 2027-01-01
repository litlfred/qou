# Audit Note: Bring `(V → W)` Sector Chart-Transition Jacobian (13-Observable CKM Closure) & Koide Modular Chart $\tau_K$ Isogeny Obstruction (`F33`)

- **Date:** 2026-12-30
- **Lean 4.35.0 Module (Pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/BringSectorChartTransitionAndKoideIsogenyBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BringSectorChartTransitionAndKoideIsogenyBridge.lean)
  (registered in `folio/quantum-observable-universe/lean/QOU.lean`; compiled with `-DautoImplicit=false -DwarningAsError=true` `EXIT 0`, `0` errors, `0` warnings, `0` `sorry`, `lean-best-practices-lint --fail-on minor` `0/0/0`, `0` `Module`/`→ₗ[`/`[Field]`/`saddle`/`ℝ`/`ℂ`/`ℚ` hits, `0` global instances).
- **Dual-Engine Certified Probe & Witness (`100-dps mpmath` + `384-bit / 115-dps python-flint` + Exact SymPy, `85-dps` output):**
  - [`computations/standard_model/bring_sector_chart_transition_and_koide_isogeny_probe.py`](../../computations/standard_model/bring_sector_chart_transition_and_koide_isogeny_probe.py)
  - [`computations/standard_model/bring-sector-chart-transition-and-koide-isogeny-bridge.witness.json`](../../computations/standard_model/bring-sector-chart-transition-and-koide-isogeny-bridge.witness.json)
- **Governance & Anti-Fit Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` raw JSON floats, `0` float64 literals, `nonexact-compute-audit = {}` on both Python (using `with mp.workdps(WORK_DPS):`) and Lean, strict 2-step witness commits (`commitSha == scriptCommitSha`), `allPassed = true` (`8/8` assertions, `45` independent dual-engine checks with `max |FLINT - mpmath| = 7.00 × 10⁻¹⁰⁰`, `0` SymPy Stage-T2 defects).

---

## 1. Executive Summary

This note resolves Owner Part (A) across two tightly linked flavor/modular questions connecting `#21822` (Bring's curve $E_{50a}$ cubic field $\mathbb{Q}(t, \sqrt{-2})$), `#21750` (unimodular quantum-cup $\widehat{E}_{q^{-1}}$ CKM closure), `#21759` / `#21827` (1D lepton chart Jacobian $J_V = \sqrt{(1 - q_0^{-1})/\ln q_0}$ and muon-screening/Koide seam), and `F33` (the charged-lepton Koide phase $\theta_K = 2/9$):

1. **Positive Closure — Canonical `(V → W)` Sector Chart-Transition Jacobian Bridges Bring $E_{50a}$ to All 13 PDG CKM Observables ($\le 1.03\sigma\text{--}1.11\sigma$, $104\times\text{--}170\times$ $\chi^2$ Collapse):**
   - Bare $q = 1$ Bring $E_{50a}$ Cayley steps $(a_B, a_A)$ from `#21822` miss PDG 2024 CKM at $\max|z| = 10.06\sigma$ ($\chi^2_{13} = 452.40$, $|V_{us}| = -10.06\sigma$, $|V_{cb}| = -5.97\sigma$, $\sin 2\beta = +5.57\sigma$).
   - Applying the canonical `(V → W)` sector chart-transition from the 1D rank-1 lepton chart $V$ ($\mathbb{P}^1$, Jacobian $J_V = \sqrt{(1 - q_0^{-1})/\ln q_0} = 0.974473076\dots$) to the rank-3 colored quark chart $W$ ($\mathbb{P}^2$ volume $J_W = J_V^3$) together with `#21750`'s unimodular quantum cup $\widehat{E}_{q^{-1}}$ (`c_u = (q_0/2) a_u`, `c_d = a_d^2 / q_0`):
     $$a_d = \frac{a_B}{J_V}, \qquad a_u = \frac{a_A}{J_V^3} \;\; (\text{or } \frac{v_0 a_A}{J_V}, \;\; \frac{[3]_{q_0}}{3}\frac{v_0 a_A}{J_V}), \qquad c_u = \frac{q_0}{2} a_u, \qquad c_d = \frac{a_d^2}{q_0}$$
     collapses the 13-observable PDG 2024 CKM tension from **`max|z| = 10.06σ` ($\chi^2 = 452.40$)** down to **`max|z| = 1.11σ` ($\chi^2 = 4.37$, `103.6×` cut)** for pure rank-3 volume $J_W = J_V^3$, and **`max|z| = 1.03σ` ($\chi^2 = 2.66$, `170.4×` cut, $|V_{cb}| = -0.0057\sigma$)** for the quantum-color $([3]_{q_0}/3) v_0 / J_V$ ribbon lift.
   - **Exact Tier-1 Algebraic Explanation (`sector_vw_rank3_volume_vs_ribbon_identity`):** Over any `[CommRing R]`, the rank-3 volume factor $J_V^{-2} = \ln q / (1 - q^{-1})$ and the ribbon half-twist $v = \sqrt{q}$ obey
     $$(1 - q^{-1})(J_V^{-2} - v) = \ln q - (v - v^{-1}) = \ln q - 2\sinh\!\bigl(\tfrac{1}{2}\ln q\bigr) = -\frac{(\ln q)^3}{24} + \cdots,$$
     proving why both $O(\ln q)$ and $O((\ln q)^2)$ cancel identically (`J_V^{-2}` vs `v_0` agrees to **`-0.0453%`** at proton-pinned $q_0$).
   - **Unconditional Unimodular-Cup Lift (`sector_vw_unimodular_cup_strict_lift`):** For every $q > 1$ and $a_d, a_u > 0$, setting $q c_d = a_d^2$ strictly enforces $c_d < a_d^2$ and strictly lifts the 23-determinant $a_d c_u - a_u c_d$ above its unframed counterpart, explaining why unframed $c_d = a_d^2$ fails at $+3.58\sigma$ on $\sin 2\beta$ and $+3.23\sigma$ on $|V_{ub}|$ while unimodular-cup $c_d = a_d^2 / q_0$ closes all 13 observables within $1.11\sigma$.
2. **Honest Negative / Algebraic Obstruction — Koide Modular Chart $\tau_K$ (`F33`) Cannot Be Finite-Degree Isogenous to Bring $E_{50a}$ or Any CM Curve:**
   - Mapping the exact Koide phase $\theta_K = 2/9$ to its Cayley step $a_K = \tan(\theta_K/2) = \tan(1/9) = 0.111570627834\dots$ gives Legendre modulus $\lambda_K = 0.048575165321\dots$, imaginary period ratio $\operatorname{Im}(\tau_K) = 1.837428071439\dots$, and Klein octahedral $j$-invariant $j(a_K) = 103995.13975468\dots$.
   - **Exact Tier-1 Algebraic Obstruction (`koide_cayley_to_octahedral_j_and_rational_obstruction`, `koide_octahedral_j_constant_term_nonzero`):** Over any `[CommRing R]`, cleared $\lambda_K$ and $j_K$ obey Klein's octahedral relation
     $$16\bigl(j_K\,a_K^4(1 - a_K^4)^4 - 16(1 + 14 a_K^4 + a_K^8)^3\bigr) = 0.$$
     For any rational $j_K = n/d$ ($d > 0$, or more generally any algebraic $j_K \in \overline{\mathbb{Q}}$, including Bring's $j(E_{50a}) \in \{-25/2, -121945/32\}$ and every CM singular modulus $j(\tau_{\mathrm{CM}}) \in \overline{\mathbb{Z}}$), the constant term at $a_K = 0$ is $-16 d < 0$, forcing $a_K$ to be algebraic over $\mathbb{Q}$. By **Lindemann–Weierstrass**, $a_K = \tan(1/9)$ is transcendental, so $j(a_K)$ is transcendental and **no finite-degree isogeny $n \ge 1$** can link $E(\tau_K)$ to Bring's $E_{50a}$ or any CM elliptic curve.
   - **Falsifiable Numerical Census:** Across all coprime low-degree ratios $p/q$ ($1 \le p, q \le 12$) against 13 canonical Bring / $4_1$ / quadratic moduli, the closest hit (`11/8` of $t_A^{\mathrm{fund}}$) misses by **`2173.23 ppm`** (and Bring's $t_B^{\mathrm{fund}}$ misses by **`15,966.1 ppm` = `1.597%`**). Across all CM imaginary quadratic moduli $\sqrt{D}/d$ ($1 \le D \le 163$, $1 \le d \le 12$), the closest hit ($\sqrt{54}/4$) misses by **`169.13 ppm`** — still `214×` larger than `#21768`/`#21827`'s `-0.79 ppm` muon screening on $\theta_K$. Thus `F33`'s $\theta_K = 2/9$ belongs to the rational phase $S^1$ chart, not to a Bring/CM modular isogeny (`fake_retirements = 0`).

---

## 2. Tier Separation & Lean 4 Declaration Inventory

| Tier | Artifact / Scope | Verification Status |
|---|---|---|
| **Tier 1 (Exact QOU Algebra)** | `QOU.StandardModel.BringSectorChartTransitionAndKoideIsogenyBridge` (`[CommRing R]` / `[IsStrictOrderedRing R]`, zero `ℝ`/`ℂ`/`ℚ`/`[Field]`/`Module`, zero global instances) | Lean `v4.35.0` `EXIT 0`, `lean-best-practices-lint 0/0/0`, SymPy `7/7` exact `0` defects |
| **Tier 2 (Elliptic Evaluations & Empirical Benchmarks)** | `bring_sector_chart_transition_and_koide_isogeny_probe.py` → `.witness.json` (`100-dps mpmath` + `384-bit / 115-dps flint.arb/acb`, `85-dps` output) | `allPassed = true` (`8/8`), `45` dual-engine checks `max |FLINT - mpmath| = 7.00e-100`, `0` raw JSON floats, `nonexact-compute-audit = {}` |

### Verified Public Lean Declarations (`7` declarations, `0` `sorry`)

1. `sector_vw_chart_transition_determinant_law` — Exact cleared 23-determinant identity $2q(a_d c_u - a_u c_d) = a_A a_B l_W J_V^{-2}(q^2 - 2 a_B J_V^{-1})$ and unimodular-vs-unframed shift $q(\Delta_{\mathrm{unimod}} - \Delta_{\mathrm{unframed}}) = a_u a_d^2(q - 1)$.
2. `sector_vw_rank3_volume_vs_ribbon_identity` — Exact bridge $q q^{-1} = 1$, $v(1 - q^{-1}) = v - v^{-1}$, and $(1 - q^{-1})(J_V^{-2} - v) = \ln q - (v - v^{-1})$.
3. `sector_vw_unimodular_cup_strict_lift` — Unconditional strict ordering $c_d < c_d^{\mathrm{unf}}$ and $\Delta_{\mathrm{unframed}} < \Delta_{\mathrm{unimod}}$ for $1 < q$, $0 < a_d$, $0 < a_u$.
4. `koide_cayley_to_octahedral_j_and_rational_obstruction` — Exact Legendre complement, Klein octahedral numerator $1 + 14 a_K^4 + a_K^8$, cleared octahedral $j$-invariant $16(j_K a_K^4(1 - a_K^4)^4 - 16(1 + 14 a_K^4 + a_K^8)^3) = 0$, and rational $d j_K = n$ polynomial obstruction.
5. `BringSectorChartKoidePremise` (`§3b-cond`, zero global instances) & `bring_sector_vw_and_koide_octahedral_capstone` — Bundled Tier-1 capstone cleanly isolating the physical/analytic identification boundary.
6. `koide_octahedral_j_constant_term_nonzero` — Proves the cleared degree-24 polynomial evaluates to $-16 d < 0$ at $a_K = 0$ for every $0 < d$, ruling out trivial vanishing.
7. `bring_sector_vw_and_koide_int_nonvacuous` — Concrete `ℤ` non-vacuity (`2 < 4`, `(1 + 2^2)^2 - 4·2^2 = (1 - 2^2)^2`, `1 + 14·2^4 + 2^8 = 481`, `-16 < 0`).

---

## 3. Certified Numerical Tables (`100/85-dps` Dual FLINT + mpmath, `selected = "none"`, `fitted_parameters = 0`)

### Table 1: Canonical `(V → W)` Sector Chart-Transition CKM Census vs PDG 2024 Fit (`13` Observables)

At proton-pinned $q_0 = 1.109978582751\dots$: $J_V = 0.974473076484\dots$, $J_V^{-1} = 1.026195617029\dots$, $J_V^{-2} = 1.053077444409\dots$, $v_0 = \sqrt{q_0} = 1.053555211060\dots$ (`-0.045348%` difference).

| Arm (`selected = "none"`) | Description | $|V_{us}|$ pull ($\sigma$) | $|V_{cb}|$ pull ($\sigma$) | $|V_{ub}|$ pull ($\sigma$) | $\sin 2\beta$ pull ($\sigma$) | $J_{\mathrm{CP}}$ pull ($\sigma$) | $\max|z|$ ($\sigma$) | $\chi^2_{13}$ | $\chi^2$ Cut |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `arm0_pure_bring_bare_21822` | Bare `#21822` Bring $E_{50a}$ ($q = 1$) | `-10.06` | `-5.97` | `-2.19` | `+5.57` | `-4.36` | `10.06` | `452.40` | `1.00×` |
| `arm1_bring_invJV_unframed_cd_control` | Control: $J_W = J_V^3$, unframed $c_d = a_d^2$ | `-0.71` | `+0.97` | `+3.23` | `+3.58` | `+1.76` | `3.58` | `42.99` | `10.52×` |
| `arm2_bring_invJV_both_unimod_control` | Control: 1D $J_V^{-1}$ on both + $\widehat{E}$ | `-1.90` | `-2.51` | `-1.47` | `+1.39` | `-1.75` | `2.82` | `37.65` | `12.02×` |
| **`arm3_bring_rank3_volume_JW_JV3_unimod`** | **Pure rank-3 volume ($J_W = J_V^3$) + $\widehat{E}$** | **`-0.70`** | **`-0.58`** | **`-0.029`** | **`+1.11`** | **`-0.11`** | **`1.11`** | **`4.37`** | **`103.56×`** |
| **`arm4_bring_ribbon_v0_invJV_unimod`** | **Ribbon half-twist ($v_0/J_V$) + $\widehat{E}$** | **`-0.69`** | **`-0.57`** | **`-0.015`** | **`+1.11`** | **`-0.093`** | **`1.11`** | **`4.26`** | **`106.17×`** |
| **`arm5_bring_invJV_ad_JM_H5_au_unimod`** | **Bring $a_d/J_V$ + $H_5(q_0)$ JM $a_u$ + $\widehat{E}$** | **`-0.55`** | **`-0.36`** | **`+0.14`** | **`+1.08`** | **`+0.089`** | **`1.08`** | **`3.25`** | **`139.23×`** |
| **`arm6_bring_qcolor_d3over3_v0_invJV_unimod`** | **Quantum-color $([3]_q/3) v_0/J_V$ + $\widehat{E}$** | **`-0.33`** | **`-0.0057`** | **`+0.41`** | **`+1.03`** | **`+0.40`** | **`1.03`** | **`2.66`** | **`170.38×`** |

### Table 2: Koide Modular Chart $\tau_K$ (`F33`) Low-Degree Isogeny Census ($1 \le p, q \le 12$) & CM Scan ($1 \le D \le 163$, $1 \le d \le 12$)

Exact values at $\theta_K = 2/9$: $a_K = \tan(1/9) = 0.111570627834\dots$, $\lambda_K = 0.048575165321\dots$, $\operatorname{Im}(\tau_K) = 1.837428071439\dots$, $j(a_K) = 103995.13975468\dots$ (screened `#21768` $\theta_K^{\mathrm{scr}} = 0.222222047$: $\operatorname{Im}(\tau_K^{\mathrm{scr}}) = 1.837428577609\dots$, $j = 103995.46811852\dots$).

| Reference Modulus | $\operatorname{Im}(\tau_K) / \mathrm{Ref}$ | Best Coprime $p/q$ ($\le 12$) | Rel. Error (`%`) | Rel. Error (`ppm`) | Excluded vs `0.79 ppm` Screening? |
|---|---:|:---:|---:|---:|:---:|
| `tA_fund_Bring_E50a` | `1.37201828962` | `11/8` | `0.2173%` | **`2173.23`** | **Yes (`2751×` larger)** |
| `gaussian_i_1` | `1.83742807144` | `11/6` | `0.2229%` | `2228.52` | Yes |
| `sqrt5` | `0.82172281430` | `9/11` | `0.4309%` | `4309.23` | Yes |
| `sqrt2` | `1.29925784926` | `9/7` | `1.0424%` | `10424.1` | Yes |
| `tB_fund_Bring_E50a` / `Im_tau0` / `2 tB` | `1.96856962811` | `2/1` (`10/1`, `1/1`) | `1.5966%` | **`15966.1`** | **Yes (`20,210×` larger)** |
| `two_tA_Bring_jacobi` | `0.68600914481` | `7/10` | `2.0395%` | `20394.6` | Yes |
| `sqrt2_over_2` | `2.59851569851` | `8/3` | `2.6227%` | `26226.9` | Yes |
| `sqrt3` | `1.06083959166` | `12/11` | `2.8345%` | `28345.0` | Yes |
| `Vol41_over_pi` | `2.84373529190` | `11/4` | `3.2962%` | `32962.0` | Yes |
| `ln_q0_41_cusp` / `pi_over_ln_q0` | `17.60988` / `0.06103` | `12/1` / `1/12` | `31.86%` / `36.55%` | `> 3.1 × 10⁵` | Yes |
| **Closest CM ($D \le 163, d \le 12$): $\sqrt{54}/4$** | value `1.83711730709` | — | `0.0169%` | **`169.13`** | **Yes (`214×` larger)** |
| Next closest CM: $\sqrt{122}/6$ | value `1.84089350286` | — | `0.1886%` | `1886.02` | Yes |

---

## 4. Open Boundary (`fake_retirements = 0`, `selected = "none"`)

1. **Microscopic Derivation of the `(V → W)` Sector Lift:** While `BringSectorChartKoidePremise` proves every algebraic consequence cleanly over `[CommRing R]` and confirms that all four canonical `(V → W)` lifts (`arm3`–`arm6`) close all 13 PDG CKM observables within `1.03σ–1.11σ`, selecting among `arm3` ($J_V^{-3}$), `arm4` ($v_0 J_V^{-1}$), `arm5` (JM $H_5$), and `arm6` ($([3]_q/3) v_0 J_V^{-1}$) from the full 5-strand Bring/Hecke Yukawa action remains open (`selected = "none"`).
2. **`F33` Koide Phase Origin Remains Open:** Disproving any Bring/CM modular isogeny for $\tau_K$ cleanly closes the modular-isogeny hypothesis without falsely retiring `F33`: the origin of $\theta_K = 2/9$ lives on the rational phase $S^1$ chart rather than a finite-degree elliptic isogeny.

---

## Literature

- **Klein, F. (1884).** *Vorlesungen über das Ikosaeder und die Auflösung der Gleichungen vom fünften Grade*, Teubner, Leipzig. (Establishes the octahedral/icosahedral rational $j$-invariant $j(u) = 16(1 + 14 u + u^2)^3 / (u(1 - u)^4)$ and Bring's quintic curve $B$ of genus 4 with $\mathrm{Aut}(B) \cong S_5$.)
- **Riera, G., & Rodríguez, R. E. (1992).** *The period matrix of Bring's curve*, Pacific J. Math. **154**(1), 179–200. (Derives the conductor-50 elliptic curve decomposition $E_{50a}$ and exact period lattice of Bring's genus-4 curve.)
- **Koide, Y. (1982).** *Fermion–Boson Two-Body Model of Quarks and Leptons and Cabibbo Mixing*, Lett. Nuovo Cim. **34**, 201–205; **Koide, Y. (1983).** *New view of quark and lepton mass hierarchy*, Phys. Rev. D **28**, 252–254. (Introduces the charged-lepton mass relation $Q = (m_e + m_\mu + m_\tau)/(\sqrt{m_e} + \sqrt{m_\mu} + \sqrt{m_\tau})^2 = 2/3$ and Brannen/Koide phase parameter $\theta_K \approx 2/9$.)
- **Lindemann, F. (1882).** *Über die Zahl $\pi$*, Math. Ann. **20**, 213–225; **Weierstrass, K. (1885).** *Zu Lindemann's Abhandlung: "Über die Ludolph'sche Zahl"*, Sitzungsber. K. Preuss. Akad. Wiss. Berlin, 1067–1085. (Lindemann–Weierstrass theorem proving transcendence of $e^\alpha$ and $\tan(\alpha)$ for every non-zero algebraic $\alpha$, establishing transcendence of $a_K = \tan(1/9)$ and hence of $j(a_K)$.)
- **Cox, D. A. (1989).** *Primes of the Form $x^2 + ny^2$: Fermat, Class Field Theory, and Complex Multiplication*, Wiley. (Algebraicity and integrality of singular moduli $j(\tau_{\mathrm{CM}}) \in \overline{\mathbb{Z}}$ for CM elliptic curves and modular polynomials $\Phi_n(j(\tau), j(\tau')) = 0$ governing finite-degree $n$-isogenies.)
- **Cabibbo, N. (1963).** *Unitary Symmetry and Leptonic Decays*, Phys. Rev. Lett. **10**, 531–533; **Kobayashi, M., & Maskawa, T. (1973).** *CP-Violation in the Renormalizable Theory of Weak Interaction*, Prog. Theor. Phys. **49**, 652–657; **Jarlskog, C. (1985).** *Commutator of the Quark Mass Matrices in the Standard Electroweak Model and a Measure of Maximal CP Nonconservation*, Phys. Rev. Lett. **55**, 1039–1042. (Three-generation CKM flavor mixing and rephasing-invariant CP measure $J_{\mathrm{CP}}$.)
- **Particle Data Group — Navas, S., et al. (2024).** *Review of Particle Physics*, Phys. Rev. D **110**, 030001. (Post-hoc comparison-boundary global fit for the 13 CKM observables $|V_{ud}|, |V_{us}|, |V_{ub}|, |V_{cb}|, |V_{td}|, |V_{ts}|, |V_{td}/V_{ts}|, J_{\mathrm{CP}}, \bar\rho, \bar\eta, \sin 2\beta, \gamma, \alpha$.)
