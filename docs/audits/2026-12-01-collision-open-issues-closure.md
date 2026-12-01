# Open Collision Issues (#1, #3, #4, #5) & Electrical/Metastability Literature Closure

- **Date:** 2026-12-01
- **Branch:** `claude/collision-open-issues-bovier-lasserre-gamow-20261201`
- **Lean formalization (`0 sorry`, `0` transcendental imports, `0 [Coev]`):**
  `folio/quantum-observable-universe/lean/ToricConicOpt/BovierKramersResistanceAndCanonicalPenalty.lean`
- **Certified `70 dps` `mpmath` probe & witness (`0` `float64`):**
  `computations/probes/collision_open_issues_canonical_rho_gamow_probe.py`
  `computations/probes/collision-open-issues-canonical-rho-gamow-probe.witness.json`
- **Companion sibling lane (`S14`, disjoint files):**
  `ToricConicOpt/ElectricalCollisionSaddle.lean` (Kennelly $Y$-$\Delta$ R3 exactness, sequential minimax vs. parallel cut laws, and equality-Lagrangian Dirichlet lift).

---

## 1. Open Issue #1 — Parameter-Free Canonical Exact-Penalty Threshold $\rho_\star$

### Why equality-style augmented Lagrangian `eqAugHeight` fails on $A=3$ ($H_9$)

In `PR #10162`, the linear Lagrangian height $L_{\mu^*}(s) = c(s) - \mu^* \cdot \chi(s)$ suffered from two distinct degeneracies:

1. **Complementary-slackness flatness on fractional primal support:** Every unconfined state $s$ in the optimal LP relaxation mixture satisfies $L_{\mu^*}(s) = g^*$, tying with or undercutting confined integer states.
2. **Positive character slack distortion on $A=3$ ($H_9$, $1{,}944$ states):** Adding a quadratic violation penalty $\frac{\rho}{2}\|\mathrm{viol}(s)\|_2^2$ on top of $L_{\mu^*}(s)$ (`eqAugHeight`) leaves every confined state ($\mathrm{viol}(s) = 0$) fixed at $L_{\mu^*}(s) = c(s) - \mu^* \cdot \chi(s)$ (`eqAugHeight_eq_cost_iff_zero_slack`). On $H_9$, the higher-cost confined state $(3,3,3;2,2)$ ($c = 34$) has zero slack ($L_{\mu^*}(3,3,3;2,2) = g^* = 18.524638$), whereas the true ILP-optimal mirror pair $(3,3,3;1,2)$ and $(3,3,3;2,1)$ ($c_{\mathrm{ILP}} = 30$) carries strictly positive character slack $\mu^* \cdot \chi > 0$. Consequently, **no value of $\rho$** in `eqAugHeight` can make the cost-$30$ ILP pair global minima, and `eqAugHeight` recovers only **$8/16$** of the $\mu = \infty$ metastable confined states on $A=3$.

### Exact violation-only augmented penalty `violAugHeight` & canonical $\rho_\star$

Define over any ordered field `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`:
$$\mathrm{viol}_\lambda(s) := \max(0, -\chi_\lambda(s)), \qquad
H^{\mathrm{viol}}_{\mu^*, \rho}(s) := c(s) + \sum_\lambda \mu^*_\lambda\,\mathrm{viol}_\lambda(s) + \frac{\rho}{2}\sum_\lambda \mathrm{viol}_\lambda(s)^2.$$

In `ToricConicOpt/BovierKramersResistanceAndCanonicalPenalty.lean`, we prove (`0 sorry`):

- **`violAugHeight_eq_cost_of_feasible`:** For every confined state ($\forall \lambda,\; \chi_\lambda(s) \ge 0$), $H^{\mathrm{viol}}_{\mu^*, \rho}(s) = c(s)$ identically.
- **`dual_le_cost_add_violLinear`:** Whenever $\mu^* \ge 0$, $-\chi_\lambda(s) \le \mathrm{viol}_\lambda(s)$ implies $c(s) + \mu^* \cdot \mathrm{viol}(s) \ge c(s) - \mu^* \cdot \chi(s) \ge g^*$ on **every** state $s$.
- **`canonical_rho_makes_ilp_global_min` & `strict_canonical_rho_separates_infeasible`:** Define the parameter-free canonical threshold determined solely by $(c, \chi, \mu^*)$:
  $$\rho_\star \;:=\; \frac{2\,(c(s_{\mathrm{ILP}}) - g^*)}{v_{\min}^2}, \qquad
  v_{\min}^2 := \min\bigl\{\|\mathrm{viol}(s)\|_2^2 : \mathrm{viol}(s) \neq 0,\; c(s) + \mu^*\cdot\mathrm{viol}(s) \le c(s_{\mathrm{ILP}})\bigr\}.$$
  At $\rho = \rho_\star$, $s_{\mathrm{ILP}}$ is a global minimum of $H^{\mathrm{viol}}_{\mu^*, \rho_\star}$ over the entire unconfined + confined state space, and for every $\rho > \rho_\star$ (and already at $\rho = \rho_\star$ whenever $\sum_\lambda \mu^*_\lambda \max(0, \chi_\lambda(s)) > 0$), every infeasible state satisfies $H^{\mathrm{viol}}_{\mu^*, \rho}(s) > c(s_{\mathrm{ILP}})$.

### Certified `70 dps` `mpmath` results (`duality_gap < 10^{-55}`, zero `float`)

| System | States | Confined | $g^*$ | $c_{\mathrm{ILP}}$ | Canonical $\rho_\star$ | Form A (`eqAugHeight`) metastable | Form B (`violAugHeight` at $\rho_\star$) metastable |
|---|---:|---:|---:|---:|---:|---:|---:|
| $A=1$ ($H_3$, $k \in 0..12$) | $13$ | $5$ | $3.37425057$ | $6$ ($k=1..12$) | $6.33219391$ | $5/5$ | **$5/5$** (`{0,3,6,9,12}`) |
| $A=2$ ($H_6$, $1$ bond) | $108$ | $12$ | $11.08806185$ | $16$ (`(3,3,1)`) | $6.05751028$ | $4/4$ | **$4/4$** (`m=1` lattice, global min `(3,3,1)`) |
| $A=3$ ($H_9$, $2$ bonds) | $1{,}944$ | $72$ | $18.52463810$ | $30$ (`(3,3,3,1,2)`, `(3,3,3,2,1)`) | $2866.088291$ | $8/16$ (fails ILP min) | **$16/16$** (exact ILP global minima at $30$) |

---

## 2. Open Issue #5 — Bovier–Doyle–Snell Resistor Network $\to$ Tropical Minimax Saddle

On a reversible state-transition network with Kramers / $q$-power edge resistances $r_n(e) = q^{n \cdot h(e)}$ ($q > 1$), `BovierKramersResistanceAndCanonicalPenalty.lean` proves two-sided non-asymptotic bounds over any ordered field $K$ (`0` `Real.log` or topology required):

1. **`series_resistance_sandwiches_max`:** $\max_{e \in P} r_e \le \sum_{e \in P} r_e \le |P| \max_{e \in P} r_e$.
2. **`parallel_effective_resistance_sandwich`:** $\frac{\min_{\gamma \in \Gamma} R_\gamma}{|\Gamma|} \le \bigl(\sum_{\gamma \in \Gamma} R_\gamma^{-1}\bigr)^{-1} \le \min_{\gamma \in \Gamma} R_\gamma$.
3. **`tropical_q_power_effective_resistance_sandwich` & `strict_saddle_orders_effective_resistance`:** Letting $L^* = \min_{\gamma \in \Gamma} \max_{e \in P_\gamma} h(e)$ be the `CollisionBarrier` minimax disconnectivity ceiling and $M = \max_{\gamma \in \Gamma} |P_\gamma|$,
   $$\frac{q^{n L^*}}{|\Gamma|} \;\le\; R_{\mathrm{eff}}(n) \;\le\; M \cdot q^{n L^*},$$
   so $\frac{1}{n} \log_q R_{\mathrm{eff}}(n) = L^* + O(1/n)$, and strict saddle separation $L_1^* < L_2^*$ forces $R_{\mathrm{eff},1}(n) < R_{\mathrm{eff},2}(n)$ as soon as $M_1 |\Gamma_2| < q^{n(L_2^* - L_1^*)}$.

Exact Kirchhoff grounded-Laplacian linear solves on the full state graphs under $H^{\mathrm{viol}}_{\mu^*, \rho_\star}$ at $q_0$ confirm $O(1/n)$ convergence to `CollisionBarrier`'s minimax ceiling:

- **$A=1$ ($0 \to 3$ in $H_3$):** exact minimax ceiling $L^* = 7.8248406$; $(n \ln q_0)^{-1} \ln R_{\mathrm{eff}}(q_0^{512}) = 7.8378154$ (`|err| = 0.01297`).
- **$A=2$ ($(3,3,1) \to (3,6,1)$ in $H_6$, $108 \times 108$ Laplacian):** exact minimax ceiling $L^* = 27.751080$; $(n \ln q_0)^{-1} \ln R_{\mathrm{eff}}(q_0^{512}) = 27.764055$ (`|err| = 0.01297`).

---

## 3. Open Issue #4 — Breaking Mirror Degeneracy via Internal Repulsive $pp$-Pair Counting

In `FusionResonance.lean` (`PR #10162`), any charge-blind mass-number bond count $n_{\mathrm{Bonds}}(A)$ gives identical $Q$-values for the mirror branches $d+d \to t+p$ and $d+d \to {}^3\mathrm{He}+n$ (`dd_mirror_degenerate_at_zero_coulomb`). Meanwhile, replacing uniform bonds by per-type trace bonds ($b_{nn} > b_{pn} > b_{pp}$) made the unbound tetraneutron $K_4$ ($6\,b_{nn}$) bind more strongly than ${}^4\mathrm{He}$.

Adding the repulsive internal electrostatic $pp$-pair term $-e_{\mathrm{Coul}} \binom{Z}{2}$ (`ppPairs Z = Z.choose 2`: $0$ in $n, p, d, t$ and $1$ in ${}^3\mathrm{He}, {}^4\mathrm{He}$) cleanly separates the electromagnetic mirror asymmetry from the strong bond count:

- **`dd_mirror_coulomb_split`:** For **every** mass-number bond rule `nBonds` and every $(b, e_{\mathrm{Coul}})$,
  $$Q(d+d \to t+p) - Q(d+d \to {}^3\mathrm{He}+n) = +e_{\mathrm{Coul}} > 0 \quad (e_{\mathrm{Coul}} > 0).$$
- **`he3he3_tt_coulomb_split` & `mirror_coulomb_split_ratio_eq_two`:**
  $$Q({}^3\mathrm{He}+{}^3\mathrm{He} \to {}^4\mathrm{He}+2p) - Q(t+t \to {}^4\mathrm{He}+2n) = +2\,e_{\mathrm{Coul}}.$$
  *(Scope note on the factor of $2$:* the ratio $2$ is a stoichiometric identity of any two-body nuclear mass table — both differences reduce to multiples of $[M({}^3\mathrm{He}) - M(t)] - [M(p) - M(n)]$ after ${}^4\mathrm{He}$ cancels — so the nontrivial model content is the **strictly positive sign $+e_{\mathrm{Coul}} > 0$ and derived MeV scale** rather than the integer ratio $2.0000$ itself.)*
- Evaluating $e_{\mathrm{Coul}} = f \cdot \alpha_{\mathrm{EM}} \cdot M_p / D$ (`f = 0.520011` $0s$ $q$-Hankel overlap, Form-B $\alpha_{\mathrm{EM}}^{-1} = 137.035999127$, CAL-1/2 nucleon scale, zero fitting) across the four derived radius routes $D$ of `nucleon_split_two_scale_probe.py` yields strictly positive $d+d$ branch splittings ($+0.155\;\mathrm{MeV}$ on the $\beta$-gap route; full 4-route table recorded in `collision-open-issues-canonical-rho-gamow-probe.witness.json`), matching the positive sign of the AME2020 comparison value $4.033 - 3.269 = +0.7638\;\mathrm{MeV}$.

---

## 4. Open Issue #3 — Salvage Audit of Draft `PR #10153` (`γγ` Endpoint Confinement)

Inspection of `origin/pr-10153` (`folio/quantum-observable-universe/lean/QOU/MassTheory/GammaGammaEndpointConfinement.lean` and 4 touched content blocks) against current `main` + `PR #10809` (Hopf meson rewrite $\sigma_0^{\pm 2}$) separates `#10153` cleanly into two parts:

### A. 100% Valid & Salvageable Core (Keep / Port)
1. **Abstract endpoint-confinement layer:** `EndpointConfined`, `StepwiseConfined`, `ConfinedIsland`, `EndpointConfined.of_stepwise`, and `frobeniusFeasible_congr` (normal-form rewrites preserve confinement; only partial photon products or individual summands enter unconfined states). Predicate-parametric versions (`EndpointConfinedProcess`, `StepwiseConfinedProcess`, `ConfinedIslandAt`, `endpointConfined_of_stepwise`, `endpointConfined_congr`, `not_stepwiseConfined_of_unconfined_first_step`) are now proved in `ToricConicOpt/BovierKramersResistanceAndCanonicalPenalty.lean` §4.
2. **$H_3$ Borromean photon-vertex tunnelling chain (`1 < q ≤ 23/20`):**
   - `vertexChain_tunnel_vacuum_borromean` ($1 \to V \to V^2 \to V^3 = \beta_{\mathrm{Bor}}$ has confined endpoints and unconfined interior points $V, V^2$).
   - `vertexChain_tunnel_borromean_six` ($V^3 \to V^4 \to V^5 \to V^6$) and `confinedIsland_three`, `confinedIsland_six`.
   - `vertexChain_not_stepwise` (under stepwise confinement, no photon-vertex path ever leaves the vacuum).
   - `hoefsmit_braid`, `hoefsmit_twist_std`, `frobeniusFeasible_twist_append_iff` (central full twist $\Delta^2 = (\sigma_0\sigma_1)^3$ preserves reading-3 confinement on $H_3$).

### B. Superseded Portion (Retire — Do NOT Merge from `#10153`)
- **Declarations to drop:** `h3Blocks_pion_eq`, `pion_not_frobeniusFeasible`, `pion_not_endpoint`, and `#10153`'s prose edits to `categorical-meson.{ts,md}`.
- **Why superseded:** `#10153` modelled the pion as the 3-strand word $(\sigma_0\sigma_1)^2\sigma_1\sigma_0 = \Delta^2 \sigma_0\sigma_1^{-1} \in H_3$, which has $\chi_{(2,1)} = -1 - h^2 < 0$ and is therefore unconfined. Under the 2026-12-01 particle-catalogue ruling and `PR #10809`, all meson blocks migrate to the **2-strand Hopf link word $\sigma_0^{\pm 2} \in H_2$ (`TL_2`)**.
- **New positive result on the Hopf meson (`run_hopf_meson_endpoint_audit`):**
  In $H_2$ under convention D ($y_{(2)} = q^4/(q^2+1)^2 > 0$, $y_{(1,1)} = 1/(q^2+1)^2 > 0$),
  $$\chi_{(2)}(\sigma_0^{\pm 2}) = q^{\pm 2} > 0, \qquad \chi_{(1,1)}(\sigma_0^{\pm 2}) = (-q^{-1})^{\pm 2} = q^{\mp 2} > 0,$$
  whereas a single crossing $\sigma_0^{\pm 1}$ has $\chi_{(1,1)}(\sigma_0^{\pm 1}) = -q^{\mp 1} < 0$.
  **Consequence:** Rather than being an unconfined dead end, the Hopf meson $\sigma_0^{\pm 2}$ is **reading-3 confined** on $H_2$, and the two-step creation path $\sigma_0^0 \to \sigma_0^{\pm 1} \to \sigma_0^{\pm 2}$ is an **endpoint-confined tunnelling process** across a single unconfined crossing (`not_stepwiseConfined_of_unconfined_first_step`), unifying meson and baryon ($\beta_{\mathrm{Bor}} = V^3$) production under the exact same endpoint-confinement law!

---

## 5. Literature Verification, `qou-private` Storage, & `qou` Fair-Use Ingestion

- **Stored in `litlfred/qou-private` (`PR #6`, commit `dc17d28b05a14d470e23d32b883591ca56a68000`):**
  1. `doyle-snell1984`: Doyle & Snell (1984), *Random Walks and Electric Networks*, `arXiv:math/0001057v1` (PDF + TeX source; snapshot `folio/bib-qa-images/doyle-snell1984.png`).
  2. `bovier-eckhoff-gayrard-klein2002`: Bovier, Eckhoff, Gayrard & Klein (2002), *"Metastability and low lying spectra in reversible Markov chains"*, *Commun. Math. Phys.* **228**(2), 219–255, DOI `10.1007/s002200200609`, `arXiv:math/0007160v1` (PDF + TeX source; snapshot `folio/bib-qa-images/bovier-eckhoff-gayrard-klein2002.png`).
  3. `bovier-eckhoff-gayrard-klein2004`: Bovier, Eckhoff, Gayrard & Klein (2004), *"Metastability in reversible diffusion processes I: Sharp asymptotics for capacities and exit times"*, *J. Eur. Math. Soc.* **6**(4), 399–424, DOI `10.4171/JEMS/14` (EMS Press OA PDF; snapshot `folio/bib-qa-images/bovier-eckhoff-gayrard-klein2004.png`). *(Primary-source check caught that `arXiv:math/0207182` is an unrelated 1996 sphere-packing paper.)*
  4. `kenyon-wilson2011`: Kenyon & Wilson (2011), *"Boundary partitions in trees and dimers"*, *Trans. Amer. Math. Soc.* **363**(3), 1325–1364, DOI `10.1090/S0002-9947-2010-04964-5`, `arXiv:math/0608422v4` (PDF + TeX source; snapshot `folio/bib-qa-images/kenyon-wilson2011.png`).
  5. `foster1924`: Foster (1924), *"A reactance theorem"*, *Bell Syst. Tech. J.* **3**(2), 259–267, DOI `10.1002/j.1538-7305.1924.tb01358.x` (US public-domain scan PDF; snapshot `folio/bib-qa-images/foster1924.png`).
- **Already ingested on `origin/main` (verified, no duplicate created):**
  - `lam-pylyavskyy2015`: Lam & Pylyavskyy, *"Electrical networks and Lie theory"*, *Algebra & Number Theory* **9**(6), 1401–1418 (**2015**), DOI `10.2140/ant.2015.9.1401`, `arXiv:1103.3475v3` (`qou-private@2ec34800a11a:uploads/1103.3475v3.pdf`). *(Note: `ANT 6(6), 1207–1283 (2012)` does not exist; `9(6), 1401–1418 (2015)` is the published record.)*
  - `curtis-ingerman-morrow1998` (enriched with verified DOI `10.1016/S0024-3795(98)10087-3`), `lasserre2001` (DOI `10.1137/S1052623400366802`), and `gamow1928` (DOI `10.1007/BF01343196`).
- **Gated / Paywalled Full-Text Items (Stopped per Anti-Bypass Rule — Owner Optional Upload):**
  - `curtis-ingerman-morrow1998`: UW `sites.math.washington.edu/~morrow/` now redirects to UW NetID sign-in (`~reu/.../CIM.pdf` returns HTTP 404); publisher copy is on ScienceDirect (`10.1016/S0024-3795(98)10087-3`).
  - `lasserre2001`: SIAM *J. Optim.* `10.1137/S1052623400366802` is closed-access (`is_oa: false` on OpenAlex; no author PDF on HAL).
  - Wales (2003), *Energy Landscapes* (Cambridge Univ. Press, DOI `10.1017/CBO9780511721724`) and Bertsekas (1982), *Constrained Optimization and Lagrange Multiplier Methods* (Academic Press): commercial books with no open-access full text.
