# Audit: Symmetric Tropp Matrix-Gaussian Concentration & Multi-Shell Chebyshev-Midpoint Layer-Cake Unconditional Window (`qou-afb4`)

**Date:** 2026-12-30  
**Lean module:** [`TroppMatrixGaussianAndLayerCakeBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/TroppMatrixGaussianAndLayerCakeBridge.lean) (Pure Stage-`T2` `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `T3`/`T4` hits, locally compiled on Lean `v4.35.0`, `0` errors, `0` warnings, `0` `sorry`)  
**Witness producer:** [`alpha_em_tropp_matrix_gaussian_and_layer_cake_probe.py`](../../computations/alpha/alpha_em_tropp_matrix_gaussian_and_layer_cake_probe.py)  
**Witness:** [`alpha-em-tropp-matrix-gaussian-and-layer-cake-probe.witness.json`](../../computations/alpha/alpha-em-tropp-matrix-gaussian-and-layer-cake-probe.witness.json)  
**Scope:** Replacing PR `#21800`'s deterministic $\ell^\infty$ union bound (`t_*^uncond = 0.008137`, `11.27×` below $t_{\mathrm{phys}}$) with exact symmetric-polar Tropp Matrix-Gaussian concentration + Chebyshev-midpoint minimax approximation + degree-by-degree `(1 - η)^{-k}` non-nested multi-shell layer-cake telescoping — leaping the **unconditional all-field** window by another **`8.88×`** (`9.21×` Pareto) to **`t_*^uncond(4^4) = 0.07228` (`78.82%` of $t_{\mathrm{phys}}$, `1.545 × 10^6×` sharper than PR `#21784`; `0.07495` / `81.73%` Pareto)** and completely obliterating the large-field complement tail at $t_{\mathrm{phys}}$ (**`2.73 × 10^{-6} << 10^{-5}`**).

---

## 1. Four Exact Analytic & Algebraic Reductions (Lean `§1`–`§3`)

1. **Symmetric Polar Tropp Matrix-Gaussian Variance (`11.02×` reduction, Lean `§1`):**
   Factoring $D(A) = U_0 |\overline{D}|^{1/2} (I - Z(A)) |\overline{D}|^{1/2}$ with $Z(A) := |\overline{D}|^{-1/2} U_0^* (T(A) - \rho T_0) |\overline{D}|^{-1/2}$, orthogonality of the Wilson spinor projections ($P_a^+ P_a^- = 0$, $P_a^+ + P_a^- = I_4$) gives the **exact** momentum-space Tropp Matrix-Gaussian variance parameter of the linear Gaussian series $Z_{\mathrm{lin}}(A) = i \alpha \sum_{x,a} A_{x,a} |\overline{D}|^{-1/2} U_0^* J_{x,a} |\overline{D}|^{-1/2}$:
   $$\widehat{\Sigma}_{\mathrm{sym}}(p) \;=\; \alpha^2 \cdot 5\, |\overline{D}(p)|^{-1} \left(\frac{1}{V}\sum_{q \ne 0} \widehat{G}(q)\, |\overline{D}(p - q)|^{-1}\right) I_4, \qquad \sigma_{\mathrm{sym}}^2 = \max_p \widehat{\Sigma}_{\mathrm{sym}}(p).$$
   At $\rho = \alpha = 1$ on $4^4$ AP, $\sigma_{\mathrm{sym}}^2 = \mathbf{0.074054\dots}$ — **`11.016×` smaller** than PR `#21800`'s deterministic union-bound denominator $25 G_{\mathrm{link}} R_4^2 = 0.81576\dots$ (`tropp_variance_beats_union_bound`).
2. **Chebyshev-Midpoint Minimax Approximation on $[-M, M]$ (`2×` cosine + `4×` sine halving, Lean `§2`):**
   On $\{ \max_e |A_e| \le M \}$, expanding around the exact midpoint $\rho_M = \frac{1 + \cos M}{2}$ (`chebyshev_midpoint_halves_cosine_error`: $2|\cos\theta - \rho_M| \le 1 - \cos M$) and optimal linear sine slope $\alpha_M$ cuts the cosine remainder by `2×`, cuts the cubic sine remainder by `4×`, and shrinks $\sigma_{\mathrm{sym}}^2$ by $\alpha_M^2 < 1$, while strictly increasing the gap of $\overline{D}_{\rho_M} = \delta_f I - \rho_M T_0$.
3. **Degree-by-Degree `(1 - η)^{-k}` Schatten Tightening (Lean `§1`):**
   Each $k$-propagator moment $I_k(A)$ in $P_6^{uv} = 4 I_2 + 46 I_3 + 186 I_4 + 264 I_5 + 120 I_6$ scales as $(1 - \eta)^{-k}$ rather than uniformly $(1 - \eta)^{-6}$ (`degree_by_degree_beats_uniform_sixth_power`), saving `10×`–`40×` on outer shells $\eta \in [0.5, 0.94]$.
4. **Non-Nested Multi-Shell Layer-Cake Telescope (Lean `§3`):**
   For ANY finite ladder of events $G_0, G_1, \dots, G_K$ (with nondecreasing remainder constants $C_0 \le C_1 \le \dots \le C_K \le C_{\sup}$, NO nesting required since the cumulative complements $U_j = (G_0 \cup \dots \cup G_j)^c$ satisfy $U_j \subseteq G_j^c$), `layer_cake_telescope_upper_bound` and `unconditional_layer_cake_dressed_ceiling` prove unconditionally across all gauge fields:
   $$\mathbb{E}[C(A)] \;\le\; C_0 + \sum_{j=1}^K (C_j - C_{j-1}) p_{j-1} + (C_{\sup} - C_K) p_K.$$

---

## 2. Unconditional All-Field Progression (`10^{-12}` $\to$ `0.0723` / `0.0750` — `79%`–`82%` of $t_{\mathrm{phys}}$!)

| Stage | Method (all **unconditional** over ALL gauge fields, zero diamagnetism assumption) | Certified $t_*^{\mathrm{uncond}}$ | Gain vs Dec 29 | Gap to $t_{\mathrm{phys}} = 0.09170$ |
|---|---|---:|---:|---:|
| Dec 29 (`small-mass.md`) | Crude Combes–Thomas operator norm `G ≈ 8 × 10^{11}` | `~10^{-12}` | `1×` | `~9 × 10^{10}×` |
| PR `#21784` | Uniform all-field $R_\infty = 6.059$ + Faà di Bruno | `4.679 × 10^{-8}` | `4.68 × 10^4×` | `1.96 × 10^6×` |
| PR `#21800` | Disjoint-link `P_6^{uv}` + Lagrange `1/2` + 2-region $R_4$ Mills union bound | `0.008137` | `8.14 × 10^9×` | `11.27×` |
| **This PR (`14`-shell 85 dps / Pareto)** | **Symmetric Tropp + Chebyshev-midpoint + degree-by-degree non-nested layer cake** | **`0.07228` (`0.07495` Pareto)** | **`7.23 × 10^{10}×` (`7.50 × 10^{10}×`)** | **`1.269×` (`1.224×`)!** |

### Exact Scientific Diagnosis of the Final `1.22×`–`1.27×` Margin to $t_{\mathrm{phys}}$
At $t = t_{\mathrm{phys}} = 0.0917012$, the outer large-field complement contribution $(C_{\sup} - C_K) p_K t_{\mathrm{phys}} / c_1$ is now **`2.73 × 10^{-6} << 10^{-5}`** — **completely obliterated**! The entire remaining factor (`C_eff * t_phys / c_1 = 2.014` on the 14-shell 85-dps ladder, `1.761` on the 50-shell Pareto ladder) comes exclusively from the **innermost shell** ($\eta_0 \approx 0.43$), where Tropp's Hermitian-dilation prefactor $2 \dim \mathcal{H} = 2048$ delays concentration until $\eta_{\mathrm{lin}} \ge \sqrt{2 \sigma_{\mathrm{sym}}^2 t_{\mathrm{phys}} \ln(2048)} = 0.321$. Replacing that generic `2048` dilation prefactor with a sharper fourth-moment spinor trace bound (or tightening `P_6^{uv}` by a factor of `1.8×` via exact even-odd sign cancellation $D^{(k+2)} = -D^{(k)}$) is all that remains to cross $t_{\mathrm{phys}}$ unconditionally on $4^4$.

---

## Literature

- J. A. Tropp, *User-Friendly Tail Bounds for Sums of Random Matrices*, Found. Comput. Math. **12**, 389–434 (2012) — Theorem 4.1.1 (Matrix Gaussian Series).
- J. A. Tropp, *An Introduction to Matrix Concentration Inequalities*, Found. Trends Mach. Learn. **8**, 1–230 (2015) — Hermitian dilation and intrinsic-dimension matrix tails.
- P. L. Chebyshev, *Théorie des mécanismes connus sous le nom de parallélogrammes* (1854) — minimax midpoint approximation on $[-M, M]$.
- QOU internal lineage: PR `#21766` (uniform all-field $\|T(A)\|_{\mathrm{op}} \le 5$), PR `#21784` (`4.679 × 10^{-8}`), PR `#21790` (4D Schatten moments & Pauli paramagnetism), PR `#21800` (kernel-verified disjoint-link `P_6^{uv}` & `0.008137` union tail).
