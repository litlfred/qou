# Wave-8 Eightfold Way Derivation-Gap Drain: Braid-Groupoid Hecke Representation (`qou-4wjm`), RG Scale Obstructions (`qou-abzr`), and Bring Genus-4 Tritangent Orbits (`qou-9l0d`)

- **Date:** 2026-12-16
- **Epic:** `qou-8lxd` (*Eightfold Way / Standard Model derived from QOU*)
- **Beans Drained:** `qou-4wjm`, `qou-abzr`, `qou-9l0d`
- **Tracking Issue:** `#15238`
- **Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/EightfoldWay/GaugeHeckeGroupoidRgScaleAndBringTritangents.lean`
- **85-dps Exact Probe & Stamped Witness:**
  - `computations/eightfold_way/eightfold_gaugehecke_rgscale_tritangents_probe.py`
  - `computations/eightfold_way/eightfold-gaugehecke-rgscale-tritangents.witness.json`
- **Anti-Fit & Patch-Locality Discipline:** `NO FITTING, EXCEPT CAL-1/2/3`, `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`. Across the framework, the substrate deformation parameter $q(x) > 1$ varies locally across cosmic patches; $q_0 = 1.109978582751380807591669\ldots$ enters only in the companion 85-dps witness as our local proton-pinned patch benchmark.

---

## 1. Executive Summary & Algebraic Scope Split

### 1.1 `qou-4wjm` — Braid-Groupoid Representation into $H_3(R, q)$ vs `GaugeHeckeContinuumBundlePremise`

`conj:gauge-hecke-realization` (`folio/quantum-observable-universe/appendix-standard-model/gauge-hecke-realization.lean`) bundles two mathematically distinct layers:
1. **Unconditionally proved discrete holonomy groupoid functor (`H3NF`, `braidGroupoidFunctor_laws`, `b2_t0_pow_succ_ne_one_of_one_lt_q`):**
   Over any `[CommRing R]` with $q \cdot q^{-1} = 1$ and $h = q - q^{-1}$, the 6-basis normal-form ring $H_3(R, q)$ (`[1, T_0, T_1, T_0 T_1, T_1 T_0, T_0 T_1 T_0]`) satisfies associativity, two-sided identity, quadratic Hecke skein relations $(T_i - q)(T_i + q^{-1}) = 0$ (`t0_quadratic_skein`, `t1_quadratic_skein`), the Artin braid relation $T_0 T_1 T_0 = T_1 T_0 T_1$ (`t0_t1_braid_relation`), and explicit two-sided invertibility $T_i^{-1} = T_i - (q - q^{-1})$ (`t0_mul_t0Inv_and_rev`, `t1_mul_t1Inv_and_rev`). Consequently, evaluation `evalBraidHom` of discrete 3-strand braid-groupoid morphisms preserves identity, morphism composition (`evalWord3_append`), and two-sided word inversion (`evalWord3_mul_invWord3`). Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with $q > 1$, every positive generator power $T_0^{m+1}$ satisfies $(T_0^{m+1})_{T_0} > 0$, proving $T_0^{m+1} \neq 1$ (`b2_t0_pow_succ_ne_one_of_one_lt_q`, infinite-order faithfulness of $B_2 \cong \mathbb{Z} \hookrightarrow H_3(R, q)^{\times}$).
2. **Irreducible zero-instance continuum fibre-bundle premise (`GaugeHeckeContinuumBundlePremise`):**
   Identifying the continuum gauge automorphism monoid $\mathrm{Aut}_{\mathbf{G}}(X)$ of every topological state $X$ with a discrete braid sector such that $\mathrm{Aut}_{\mathbf{G}}(X) \to H_n(R, q)^{\times}$ is injective (which for $n \ge 5$ also subsumes the open Iwahori–Hecke faithfulness problem for $B_n$) remains an open primary premise with `0` global instances, accompanied by the conditional non-triviality theorem `gaugeHeckeContinuum_nontrivial_aut_ne_one` and refutation theorem `not_gaugeHeckeContinuumBundlePremise_of_collapsed_pair`.

### 1.2 `qou-abzr` — Scope-(a) Algebraic Obstructions to Tower-$n$ and Real-$\kappa$ Log-RG Running

Formalises over `[CommRing R]` and `[IsStrictOrderedRing R]` the three Scope-(a) algebraic obstructions established in `computations/probes/qcd_scale_candidates/RESULT.md`:
- **Arm (a) Ocneanu isotypic weight ratio (`N1`):** For $SU(N)$ at strand count $n = N k$, the Frobenius hook ratio between adjoint $(k+1, k^{N-2}, k-1)$ and singlet $(k^N)$ satisfies $f_{\mathrm{adj}}/f_{\mathrm{sing}} = (N^2 - 1)k/(k + N)$ (`su3_ocneanu_frobenius_hook_identity`), with cleared discrete step numerator $(N^2 - 1)N > 0$ (`ocneanu_power_law_and_discrete_step`), exact $q \leftrightarrow q^{-1}$ bar-invariance of $\dim_q(\mathrm{adj}) = [2]_q [4]_q$ (`su3_ocneanu_bar_even_and_nf_independent`), and reciprocal power-law $1/g^2 \propto 1 + N/k$ (finite-size saturation with zero $\ln k$ running and zero $n_f$ fermion-flavour parameter).
- **Arm (b) Jucys–Murphy last-strand Plancherel branching (`N2`):** On the three removable corners of $(k+1, k, k-1)$ (`N = 3`), the cleared corner weights sum identically to $8k$: $(k + 3) + (2k + 2) + (5k - 5) = 8k$ (`jmSu3_corner_weights_sum_to_8k`). The cleared discrete step numerator of $g^2_{N2}(k+1, q) - g^2_{N2}(k, q)$ factors as
  $$-8 q^2 (q^2 - 1)(q^2 + 1)(3 q^4 + 5)$$
  (`jmSu3_discrete_step_factorised`), while scaling the $q^{-1}$ step by $q^{10}$ yields $+8(q^2 - 1)(q^2 + 1)(5 q^4 + 3)$ (`jmSu3_discrete_step_bar_odd_reversal`). Hence over `[IsStrictOrderedRing R]` with $q > 1$, the `N2` running step is strictly negative at $q$ and strictly positive at $q^{-1}$ for every $k$ (`jmSu3_discrete_step_sign_flips_ordered`).
- **Arm (c) Drinfeld–Kohno / KZ collision exponents (`K1–K3`):** Doubled two-point KZ collision exponents $2\omega_R = C_R - C_1 - C_2$ satisfy $2(\omega_{\mathrm{adj}} - \omega_{\mathrm{sing}}) = N = C_A$ universally across quark–antiquark ($3 \otimes \bar{3}$) and gluon–gluon ($8 \otimes 8$) pairs (`kz_real_patch_q_zero_running_and_no_resonance`). Under Drinfeld–Kohno $q(x) = e^{i \pi \kappa(x)}$ with real local patch deformation $q(x) > 1$, $\mathrm{Re}\,\kappa(x) = 0$ identically, forcing $b_{K1} = \mathrm{Re}(\kappa) C_A = 0$ and forbidding non-zero integer Fuchsian log-resonances (`0 * \Delta \neq m` for $m \neq 0$). Any $n_f$-blind Scope-(a) functional is refuted against $3\beta_0 = 11 N - 2 n_f$ (`not_renormalisationScaleVariablePremise_of_nf_blind`), leaving `RenormalisationScaleVariablePremise` open with `0` instances (`selected = "none"`).

### 1.3 `qou-9l0d` — Genus-4 Theta Characteristics $120 + 136 = 256$ & Bring's Tritangent $S_5$-Orbits

- **Riemann theta-characteristic counts (`thetaCount_sum_eq_two_pow_two_mul`, `bring_genus4_theta_counts`):** Proves $2^{g-1}(2^g - 1) + 2^{g-1}(2^g + 1) = 2^{2g}$ for all $g \ge 1$. At genus $g = 4$, Bring's canonical curve $\mathbb{V}(\sum_{i=1}^5 x_i, \sum x_i^2, \sum x_i^3) \subset \mathbb{P}^4 \cong \mathbb{V}(Q_2, C_3) \subset \mathbb{P}^3$ carries $8 \times 15 = 120$ odd theta characteristics (tritangent planes) and $8 \times 17 = 136$ even theta characteristics ($120 + 136 = 256 = 2^8$).
- **Exact Braden–Disney-Hogg (2024) symplectic $S_5$-orbit decompositions & correction/reconciliation of the coarse `60 + 60 = 120` grouping (`bring_odd_tritangent_orbits_bdh`, `bring_even_spin_orbits_bdh`, `bring_tritangent_stabilisers_and_60_60_split`):**
  On the symplectic mod-2 homology model `B8 = Bool^8` ($V_0 \oplus V_0^* \cong \mathbb{F}_2^8$) under the $S_5$ generators `{bFive, bSwap}`:
  - **Odd theta characteristics (tritangent planes, BDH Corollary 5.7):** Partition into **4** $S_5$-orbits of exact cardinalities **`[20, 20, 20, 60]`** (`20 + 20 + 20 + 60 = 120`), with stabiliser orders `[120/20, 120/20, 120/20, 120/60] = [6, 6, 6, 2]` and `0` points fixed by the 5-cycle ($120 = 24 \times 5$). Grouping coarsely by stabiliser order ($|S_3| = 6$ vs $|C_2| = 2$) decomposes the $120$ planes as **$(20 + 20 + 20) + 60 = 60 + 60 = 120$**, while every plane has nontrivial stabiliser order $\ge 2 > 1$. This simultaneously refutes (i) the naive regular single-orbit bijection $120 = |S_5|$ (`|Stab| = 1`) and (ii) the legacy top-of-bean `qou-9l0d` / unmerged `#8150` two-orbit `[60, 60]` conflation (matching the bottom warning note on `qou-9l0d` and `BraidKnotOctonion.BringThetaCharacteristicsSymplectic`).
  - **Even theta characteristics (BDH Theorem 5.9 & Corollary 5.10):** Partition into **10** $S_5$-orbits of exact cardinalities **`[1, 5, 5, 5, 10, 10, 10, 30, 30, 30]`**, with a unique $S_5$-invariant even spin structure (orbit of size `1`, classical theorem of algebraic geometry, not a QOU vacuum prediction).
- **Canonical triple-tangency, Hulek–Craig plane sextic, and $X_0(50)$ Jacobian (`bring_canonical_tritangent_and_hulek_craig_invariants`, `BringTritangentThreeBodyPremise`):**
  Verifies Bézout canonical degree $2 \times 3 = 6 = 2g - 2$, triple double-tangency $2 + 2 + 2 = 6$ (half-canonical divisor degree $3 = g - 1$), Hulek–Craig plane-sextic geometric genus $\binom{5}{2} - 6 = 10 - 6 = 4$, and modular Jacobian level $50 = 2 \times 5^2$, isolating `BringTritangentThreeBodyPremise` (`0` instances, `selected = "none"`).

---

## 2. 85-dps Witness Verification Summary (`q0Anchor = "proton"`)

All 8 assertions in `computations/eightfold_way/eightfold-gaugehecke-rgscale-tritangents.witness.json` pass at `WORK_DPS = 95`, `OUT_DPS = 85` under `QOU_WITNESS_STRICT_FLOAT64=1`:

| Quantity / Check | Value / Result at Proton Benchmark $q_0$ | Lean Theorem Anchor |
|---|---|---|
| Local patch benchmark $q_0$ | `1.109978582751380807591669...` | `q0Anchor = "proton"` |
| Hecke skein parameter $h_0 = q_0 - q_0^{-1}$ | `0.209060303063814802798842...` | `skein_param_pos_of_one_lt_q` |
| $H_3(R, q_0)$ skein, braid, word-inverse & $2\times 2$ Burau hom max residual | `< 10^{-88}` | `braidGroupoidFunctor_laws` |
| $B_2$ spectral power formula & $(T_0^m)_{T_0} > 0$ ($m = 1..12$) max residual | `< 10^{-88}` | `b2_t0_pow_succ_ne_one_of_one_lt_q` |
| Ocneanu `N1` $\dim_{q_0}(\mathrm{adj}) = [2]_{q_0}[4]_{q_0}$ (bar-even) | `8.532775641422829144732944...` | `su3_ocneanu_bar_even_and_nf_independent` |
| Jucys–Murphy `N2` sign vector ($k = 2..12$) at $q_0$ vs $q_0^{-1}$ | `[-1, ..., -1]` vs `[+1, ..., +1]` | `jmSu3_discrete_step_sign_flips_ordered` |
| Drinfeld–Kohno $\mathrm{Im}(\kappa)$ at real $q_0 > 1$ / running slope $b_{K1}$ | `-0.033212767054822577789506...` / `0` (exact) | `kz_real_patch_q_zero_running_and_no_resonance` |
| Bring genus-4 odd / even theta `S_5`-orbits | `[20, 20, 20, 60]` (`120`) / `[1, 5, 5, 5, 10, 10, 10, 30, 30, 30]` (`136`) | `bring_odd_tritangent_orbits_bdh`, `bring_even_spin_orbits_bdh` |

---

## 3. Literature Checked

1. **V. F. R. Jones (1987),** *"Hecke algebra representations of braid groups and link polynomials,"* *Annals of Mathematics* **126** (1987), 335–388 — Iwahori–Hecke quadratic skein presentation $(T_i - q)(T_i + q^{-1}) = 0$, Wedderburn decomposition of $H_n(q)$, and Markov trace tower weights.
2. **A. Ocneanu (1987/1988),** *"Quantized groups, string algebras, and Galois theory for algebras,"* in *Operator Algebras and Applications*, Vol. 2, LMS Lecture Note Series **136**, Cambridge University Press (1988), 119–172 — Ocneanu–Wenzl isotypic Plancherel/quantum-dimension weights $f^\lambda \dim_q V_\lambda$ on the Hecke tower (`N1` arm of `qou-abzr`).
3. **V. G. Drinfeld (1990) & T. Kohno (1987),** V. G. Drinfeld, *"Quasi-Hopf algebras,"* *Leningrad Math. J.* **1** (1990), 1419–1457; T. Kohno, *"Monodromy representations of braid groups and Yang–Baxter equations,"* *Ann. Inst. Fourier* **37** (1987), 139–160 — Drinfeld–Kohno monodromy identification $q = e^{i \pi \kappa}$ of the Knizhnik–Zamolodchikov connection (`K1–K3` arms of `qou-abzr`, establishing purely imaginary $\kappa$ and $b = 0$ at real $q(x) > 1$).
4. **W. L. Edge (1978/1981),** *"Bring's curve,"* *J. London Math. Soc.* (2) **18** (1978), 539–545; *"Tritangent planes of Bring's curve,"* *Proc. Roy. Soc. Edinburgh Sect. A* **89** (1981), 303–319 — Classical geometry of Bring's canonical genus-4 curve $\mathbb{V}(\sum x_i, \sum x_i^2, \sum x_i^3) \subset \mathbb{P}^4$ and its $2^{g-1}(2^g - 1) = 120$ tritangent planes.
5. **H. W. Braden & L. Disney-Hogg (2024),** *"Bring's curve: old and new,"* *European Journal of Mathematics* **10** (2024), Article 3 (`arXiv:2208.13692`) — Corollary 5.7 (exact $S_5$-orbit decomposition `120 = 20 + 20 + 20 + 60` of the 120 odd theta characteristics / tritangent planes), Theorem 5.9 (`136 = 1 + 5 + 5 + 5 + 10 + 10 + 10 + 30 + 30 + 30` even spin orbits), Corollary 5.10 (unique $S_5$-invariant even theta characteristic), §3 (Hulek–Craig birational plane model), and modular Jacobian isogeny $J(\Sigma_{\mathrm{Bring}}) \sim E_{50a}^4$.
