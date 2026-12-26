# 85-dps Certified Witness & N-Table / F-Table Closure Audit: `YukawaGenerationSplittingBridge` (`N64`, `F7`, `F11`, `F15`) (2026-12-24)

**Companion Lean 4 Modules (Stage T2 `[CommRing R]` / `[IsStrictOrderedRing R]`, `0` sorry, `0` custom axioms, `0` Matrix, `0` `[Field]`):**
- `folio/quantum-observable-universe/lean/QOU/StandardModel/YukawaGenerationSplittingBridge.lean` (PR `#18910`, 14 theorems)
- `folio/quantum-observable-universe/lean/QOU/Core/FormCQDilogBridge.lean` (`F7` per-mode quantum-dilogarithm second difference & two-loop cubic injectivity)
- `folio/quantum-observable-universe/lean/QOU/Core/FormCModeCountAndBringRatio.lean` (`F7` Woronowicz 3D/`4D_+` mode count `b = 1` & Bring genus-4 ratio `r = 1/4`)

**85-dps Probe & Witness:**
- Producer: [`computations/standard_model/yukawa_generation_splitting_bridge_probe.py`](../../computations/standard_model/yukawa_generation_splitting_bridge_probe.py)
- Witness: [`computations/standard_model/yukawa-generation-splitting-bridge.witness.json`](../../computations/standard_model/yukawa-generation-splitting-bridge.witness.json)

**Calibration & Anti-Fit Scope:** $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ only (`q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, working precision `95` dps in `mpmath`, independent `110`-dps rigorous ball certification in `python-flint` `arb`, serialized at `85` dps, zero raw `float64`).

---

## 1. Executive Summary of Certified Algebraic & Numerical Closures

This audit certifies the exact 85-dps numerical consequences of `QOU.StandardModel.YukawaGenerationSplittingBridge` together with the companion `F7` Form-C algebraic prefactors (`FormCQDilogBridge`, `FormCModeCountAndBringRatio`), and records the corresponding honest narrowings in [`intro-named-choices.md`](../../folio/quantum-observable-universe/introduction/intro-named-choices.md) (active counted choices unchanged at **16**, active IDs unchanged at **18**, zero ansatz-laundering):

1. **Exact Specht `(2, 1)` Evaluation & Non-Vanishing of the `F15` Yukawa Chirality Sandwich (`yukawaSandwich_specht21_exact`, `yukawa_frohman_gelca_and_higgs_identities`):**
   - In the division-free `H_3(q)` Specht `(2, 1)` representation (`BetaWordTraceSeparation`: $\sigma_1 = \bigl(\begin{smallmatrix}q & 1\\ 0 & -q^{-1}\end{smallmatrix}\bigr)$, $\sigma_2 = \bigl(\begin{smallmatrix}-q^{-1} & 0\\ 1 & q\end{smallmatrix}\bigr)$) with chiral projectors $\Pi_L(\sigma_1) = \sigma_1 + q^{-1}I$ and $\Pi_R(\sigma_1) = q I - \sigma_1$, every even twist rung $k \in \mathbb N$ satisfies
     $$\Pi_L(\sigma_1)\,\sigma_2^{2k}\,\Pi_R(\sigma_1) = \begin{pmatrix} 0 & Y_{2k}(q) \\ 0 & 0 \end{pmatrix}, \qquad Y_{2k}(q) = [3]_q\,(q - q^{-1})\,[k]_{q^2}.$$
   - The scalar amplitude is strictly bar-odd ($Y_{2k}(q^{-1}) = -Y_{2k}(q)$) and locks directly to the Markov-invariant Frohman–Gelca torus-skein winding $W_{\mathrm{FG}}(g) = q^g - q^{-g}$ (`CoendGenerationSplitting.frohmanGelcaWeight`):
     $$[2]_q\,Y_{2k}(q) = [3]_q\,W_{\mathrm{FG}}(2k) = [3]_q\,(q^k + q^{-k})\,W_{\mathrm{FG}}(k).$$
   - At the `F15` Higgs rung $k = 4$ ($T(2, 8) = \sigma_2^8$), $Y_8(q) = [3]_q (q - q^{-1})(q^2 + q^{-2})(q^4 + q^{-4}) > 0$ for every ordered commutative ring with $q > 1$, closing the non-vanishing gap previously noted in `YukawaCovariantVertexWords.lean` and establishing the strict generation hierarchy $0 = Y_0 < Y_2 < Y_4 < Y_6 < Y_8$.

2. **Exact `F11`–`F15` Bar-Breaking Defect Unification & `q`-Deformed Georgi–Jarlskog Laws (`gj_clebsch_bar_defect_eq_f15_yukawa`, `q_georgi_jarlskog_mass_ratio_laws`):**
   - For the `F11` second-generation $U_q(\mathfrak{gl}_5)$ Clebsch $g = -q^4 [3]_q$ and bar conjugate $\overline{g} = -q^{-4} [3]_q$:
     $$g\,\overline{g} = [3]_q^2 = c_{10}, \qquad g^2 - \overline{g}^2 = [2]_q\,[3]_q\,Y_8(q) > 0 \quad (q > 1).$$
   - Thus the bar-breaking defect of the `F11` charm-lock Clebsch is **identically** $[2]_q [3]_q$ times the `F15` Higgs Yukawa sandwich amplitude $Y_8(q)$, while $[3]_q^2 - 9 = (q - q^{-1})^2([3]_q + 3) > 0$ quantifies the strict quantum enhancement above the classical Georgi–Jarlskog value $9$ (`+2.934972%` at $q_0$).
   - Over every commutative ring with $q q^{-1} = 1$, $y_\mu = -g y_s$, $y_d = -g y_e$, and their conjugate-block counterparts force exact $q$-independent reciprocity $y_\mu y_e = y_s y_d$, transported ratio $g^2 m_s m_e = m_d m_\mu$, bar-even mass-squared ratio $[3]_q^4 (m_s m_s')(m_e m_e') = (m_d m_d')(m_\mu m_\mu')$, and the bar-even charm lock $y_b y_b' y_c = [3]_q^2 (y_s y_s') y_t \iff y_\tau y_\tau' y_c = (y_\mu y_\mu') y_t$.

3. **Division-Free Bring `N64` `W_4` `4 = 3 + 1` Orthogonal Generation Splitting (`bring_w4_four_eq_three_plus_one_orthogonal`, `bring_w4_projectors_s4_equivariant`):**
   - On Bring's 4D zero-sum hyperplane $W_4 = \{v \in R^5 : \sum_{i=1}^5 x_i = 0\}$ equipped with the unique `N64` $S_5$-isotropic metric $\lVert v\rVert^2 = \sum_{i=1}^5 x_i^2$, the $4\times$-cleared projectors $(4 P_3 v) = (4x_1 + x_5, 4x_2 + x_5, 4x_3 + x_5, 4x_4 + x_5, 0)$ and $(4 P_1 v) = (-x_5, -x_5, -x_5, -x_5, 4x_5)$ satisfy completeness ($4 P_3 v + 4 P_1 v = 4 v$), cleared idempotence, mutual annihilation, $W_4$-closure, exact $S_4$ Coxeter equivariance (`swap12`, `swap23`, `swap34`), and exact Pythagorean orthogonality $16 \lVert v\rVert^2 = \lVert 4 P_3 v\rVert^2 + \lVert 4 P_1 v\rVert^2$ with $\lVert 4 P_1 v\rVert^2 = 20 x_5^2$.

4. **Companion `F7` Form-C Prefactor & Quantum-Dilogarithm Verification (`FormCQDilogBridge`, `FormCModeCountAndBringRatio`):**
   - Verified symbolically for $n = 1, \dots, 10$ and at 85 dps across all 5 patches $q(x) > 1$: $q^n(1 - q^{-2n}) = (q - q^{-1})[n]_q$, Bring Riemann–Hurwitz $20(2 - 2g) + 120 = 40(4 - g)$ uniquely fixing $g = 4$, unified Gauss–Bonnet / Betti / $S_5 \times \mathbb Z_2$ Schur-handle ratio $r = 1/4 = 1/g_{\mathrm{Bring}}$, $H(q_0) = [2]_{q_0}/(8\pi) = 0.08001104409611\dots$, and ordered-ring cubic bounds $[3]_{q_0} = h_0^2 + 3 \le q_0 [9]_{q_0} [10]_{q_0} = 136.823208853582\dots$.

---

## 2. Exact 85-dps Proton-Pinned Values (`q0Anchor = "proton"`, `python-flint` `arb` Certified)

At the proton-pinned local ambient benchmark $q_0 = 1.10997858275138080759\dots$ ($[2]_{q_0} = 2.01089686670712\dots$, $[3]_{q_0} = 3.04370620853252\dots$, $h_0 = q_0 - q_0^{-1} = 0.20906029879563\dots$):

| Rung / Quantity | Exact Algebraic Formula | 85-dps Leading Digits (`q0Anchor = "proton"`) | `flint.arb` 110-dps Radius |
| :--- | :--- | :--- | :--- |
| $Y_0(q_0)$ (`k = 0`, vacuum) | $0$ | `0.0` | `0` |
| $Y_2(q_0)$ (`k = 1`, gen 1) | $[3]_{q_0}(q_0 - q_0^{-1})$ | `0.6363181294019515...` | `8.20e-111` |
| $Y_4(q_0)$ (`k = 2`, gen 2) | $Y_2(q_0)(q_0^2 + q_0^{-2})$ | `1.3004473116605690...` | `2.41e-110` |
| $Y_6(q_0)$ (`k = 3`, gen 3) | $Y_2(q_0)(q_0^4 + 1 + q_0^{-4})$ | `2.0214141153081809...` | `4.29e-110` |
| $Y_8(q_0)$ (`k = 4`, `F15` Higgs) | $Y_2(q_0)(q_0^2 + q_0^{-2})(q_0^4 + q_0^{-4})$ | `2.8307292658100357...` | `6.66e-110` |
| $g(q_0)$ (`F11` Clebsch) | $-q_0^4 [3]_{q_0}$ | `-4.6202037307342...` | `< 2.3e-109` |
| $\overline{g}(q_0)$ (`F11` bar conjugate) | $-q_0^{-4} [3]_{q_0}$ | `-2.0051383063982...` | `< 2.3e-109` |
| $c_{10}(q_0) = g\,\overline{g}$ | $[3]_{q_0}^2$ (`+2.934972%` vs `9`) | `9.26414748385942...` | `< 2.3e-109` |
| $g(q_0)^2 - \overline{g}(q_0)^2$ (`F11`–`F15` defect) | $[2]_{q_0}[3]_{q_0} Y_8(q_0)$ | `17.3257028857046...` | `< 2.3e-109` |
| $H(q_0)$ (`F7` Form-C linear prefactor) | $[2]_{q_0}/(8\pi)$ | `0.08001104409611...` | exact `mpmath` `< 1e-94` |

### Five-Patch $q(x) > 1$ Strict Monotonicity Sweep

| Spacetime Patch | $q(x)$ | $Y_2(q)$ | $Y_4(q)$ | $Y_6(q)$ | $Y_8(q)$ (`F15`) | $c_{10} = [3]_q^2$ (`F11`) | $g^2 - \overline{g}^2$ | $H(q) = [2]_q/(8\pi)$ (`F7`) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `near_horizon_21_20` | `1.05000000` | `0.29378740` | `0.59037444` | `0.89258744` | `1.20330634` | `9.05726768` | `7.25139416` | `0.07967220` |
| `sub_local_27_25` | `1.08000000` | `0.46587975` | `0.94281895` | `1.44213955` | `1.97569485` | `9.14299645` | `11.9833718` | `0.07981325` |
| `local_ambient_proton_q0` | `1.10997858` | `0.63631812` | `1.30044731` | `2.02141411` | `2.83072926` | `9.26414748` | `17.3257028` | `0.08001104` |
| `moderate_cusp_8_7` | `1.14285714` | `0.82278949` | `1.70461203` | `2.70873614` | `3.90720516` | `9.43563239` | `24.2182154` | `0.08028798` |
| `deep_cusp_6_5` | `1.20000000` | `1.14929629` | `2.45310909` | `4.08672878` | `6.26978645` | `9.82474197` | `39.9596711` | `0.08090376` |

### Exact Integer Bring `N64` `W_4` `4 = 3 + 1` Pythagorean Test Vectors

| Test Vector $v \in W_4$ | $\lVert v\rVert^2$ | $\lVert 4 P_3 v\rVert^2$ | $\lVert 4 P_1 v\rVert^2 = 20 x_5^2$ | 3-Gen Share | Singlet Share |
| :--- | ---: | ---: | ---: | ---: | ---: |
| `(-1, -1, -1, -1, 4)` (`A_4` pure singlet vertex) | `20` | `0` | `320` | `0` | `1` |
| `(4, -1, -1, -1, -1)` (`A_4` coordinate-1 vertex) | `20` | `300` | `20` | `15/16` | `1/16` |
| `(3, 3, -2, -2, -2)` (`A_4` balanced face) | `30` | `400` | `80` | `5/6` | `1/6` |
| `(2, -1, -1, 0, 0)` (pure 3-generation sector) | `6` | `96` | `0` | `1` | `0` |
| `(5, -2, -1, 1, -3)` (mixed generation-fission) | `40` | `460` | `180` | `23/32` | `9/32` |
| `(7, -4, 2, -2, -3)` (asymmetric chiral state) | `82` | `1132` | `180` | `283/328` | `45/328` |

---

## 3. Honest N-Table / F-Table Status Update (Zero Ansatz-Laundering)

| ID | Status | What Is Proved & Certified Here | What Remains Open / Conditional |
| :--- | :--- | :--- | :--- |
| **`N64`** | **Open** (count stays `16`) | Bring $S_5$ $W_4$ Schur quadratic isotropy (`BringS5HyperplaneSchurQuadraticIsotropyN64`) + division-free `[CommRing R]` `4 = 3 + 1` $S_4$-equivariant orthogonal generation splitting (`YukawaGenerationSplittingBridge`) | The long-wavelength effective action itself at finite $q_0$ |
| **`F7`** | **Open** (narrowed) | Per-mode quantum-dilogarithm second difference, $b = 1$ mode count, Bring $g = 4$ ratio $r = 1/4$, $8\pi H = [2]_q$, cubic injectivity (`FormCQDilogBridge`, `FormCModeCountAndBringRatio`), certified at 85 dps | Identifying $\Delta = \Delta_{B_3}(q)$ |
| **`F11`** | **Retired** (from premise B) | Exact `F11`–`F15` defect identity $g^2 - \overline{g}^2 = [2]_q[3]_q Y_8(q) > 0$, $[3]_q^2 > 9$, and `[CommRing R]` $q$-deformed GJ/Fritzsch/charm-lock laws (`YukawaGenerationSplittingBridge`), certified at 85 dps | Premise B (`conj:bar-even-vertex-conjugate-mass`) itself |
| **`F15`** | **Reading** (narrowed) | Exact Specht `(2, 1)` evaluation $\Pi_L(\sigma_1)\sigma_2^{2k}\Pi_R(\sigma_1) = [[0, Y_{2k}(q)], [0, 0]]$, Frohman–Gelca tie, strict hierarchy $0 = Y_0 < Y_2 < Y_4 < Y_6 < Y_8$, and `F15` Higgs non-vanishing $Y_8(q_0) = 2.830729\dots > 0$, certified at 85 dps | Reading that Hecke element as the physical Yukawa vertex |
| **`N12`** | **Open** (count stays `16`) | Dual-Role Sector-2 Coevaluation Synthesis (`#18901`) + non-vanishing of the $T(2, 8)$ Higgs sandwich on Specht `(2, 1)` | Two-component boson-triplet carrier assignment and `F4` quartic premise $6 m_H = [3]_q v$ |

---

## 4. Literature

1. **V. F. R. Jones**, *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. **126** (1987) 335–388 — 2-dimensional Specht `(2, 1)` representation of the 3-strand Hecke algebra $H_3(q)$ and Markov trace structure.
2. **C. Frohman and R. Gelca**, *Skein modules and the noncommutative torus*, Trans. Amer. Math. Soc. **352** (2000) 4877–4888 — product-to-sum formula on the Kauffman bracket skein algebra of the torus underlying the winding weight $W_{\mathrm{FG}}(g) = q^g - q^{-g}$.
3. **H. Georgi and C. Jarlskog**, *A new lepton-quark mass relation in a unified theory*, Phys. Lett. B **86** (1979) 297–300 — classical `SU(5)` Clebsch factor `-3` (`(-3)^2 = 9`) in the second-generation down-quark / charged-lepton mass relation.
4. **W. L. Edge**, *Bring's curve*, J. London Math. Soc. (2) **18** (1978) 539–545; **W. Fulton and J. Harris**, *Representation Theory: A First Course*, Springer (1991), Lecture 4 — canonical $S_5$ geometry of Bring's genus-4 curve $\Sigma_4$, standard representation $W_4$, and branching $\operatorname{Res}_{S_4}^{S_5} W_4 \cong V_{(3,1)} \oplus V_{(4)}$.
5. **J. E. Humphreys**, *Reflection Groups and Coxeter Groups*, Cambridge University Press (1990), Ch. 2 — $A_4$ root system on the zero-sum hyperplane $W_4 \subset \mathbb R^5$ and $S_5$-invariant quadratic form.
6. **L. D. Faddeev and R. M. Kashaev**, *Quantum dilogarithm*, Mod. Phys. Lett. A **9** (1994) 427–434; **V. V. Fock and A. B. Goncharov**, *The quantum dilogarithm and representations of quantum cluster varieties*, Invent. Math. **175** (2009) 223–286 — functional difference equation $\Psi(\lambda x) = (1 - x)\Psi(x)$ governing the `F7` Form-C Bose kernel.
