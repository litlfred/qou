# `F18` Non-Circular Flat `d ≤ 4` EFT Selection, `ξ R |H|²` Obstruction & UV `d = 5, 6` Decoupling Audit

**Date:** 2026-12-25 (updated 2026-12-26)
**Bean / Row:** `F18` (`qou-2laq`), reopened as **`Open`** by owner ruling `#19344` (`docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md`).
**Formal Artifacts:**
- Stage-`T2` Lean 4: [`QOU.StandardModel.F18NonCircularFlatEftSelectionBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/F18NonCircularFlatEftSelectionBridge.lean) (registered in `QOU.lean`; **11** constructive theorems, `0 sorry`, `0` custom axioms, `0 Matrix`, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Classical`, `0 by_contra`, `0` global instances, `0/0/0` lint).
- Dual 400-bit FLINT / 115-dps `mpmath` + exact `SymPy` probe & witness:
  [`f18_noncircular_flat_eft_selection_probe.py`](../../computations/standard_model/f18_noncircular_flat_eft_selection_probe.py),
  [`f18-noncircular-flat-eft-selection.witness.json`](../../computations/standard_model/f18-noncircular-flat-eft-selection.witness.json) (`8/8` pure algebraic assertions, `28/28` SymPy zero defects, `5.05e-114` FLINT-vs-`mpmath`, `0` measurement-based pass/fail gates, `0` measured literals in model expressions, `fitted_parameters = 0`, `selected = "none"`).

---

## 1. Formal Diagnosis of the Old `T(B) = -1320(N_H - 1)` Circularity

Owner ruling `#19344` reopened `F18` because the earlier `N_H = 1` retirement (`NTableRootReductionN70F18Bridge.lean`, using `TriangleThresholdChargeClassification.lean`) constructed `smTriangle = 115 α₁⁻¹ − 333 α₂⁻¹ + 218 α₃⁻¹` as `-(1, 1, 1) × B(3, 1)`.

Theorem 1 (`f18_old_triangle_tautology_exposure`) formalizes this circularity in complete generality over every strictly ordered commutative ring `R`: for **any** target `N_0`,
$$W(N_0) := -(1, 1, 1) \times B(3, N_0) = (110 + 5 N_0,\; -330 - 3 N_0,\; 220 - 2 N_0)$$
satisfies $W(1) = (115, -333, 218)$, $W(N_0)\cdot(1,1,1) = 0$, and
$$T_{N_0}(B(N_g, N_H)) = W(N_0) \cdot B(N_g, N_H) = -1320\,(N_H - N_0) = 0 \iff N_H = N_0.$$
Because $T_{N_0} = 0$ selects whatever integer $N_0$ is hardcoded into its weights (and the empirical SM triangle is $\approx -1217 \neq 0$), the triangle argument cannot non-circularly retire `F18`.

---

## 2. What **Is** Proved Non-Circularly (Zero Beta-Slope Inputs)

1. **Representation-Theoretic `N_H = 1` Slot Count from `Λ(W ⊕ V)` (`N34`) + `F21` Lock (Theorems 2 & 2b):**
   Without invoking any 1-loop gauge beta slope, across all 12 bidegrees $(p, r) \in \{0,1,2,3\}\times\{0,1,2\}$ of `N34`'s exterior algebra $\Lambda(W \oplus V)$ ($\dim W = 3$, $\dim V = 2$, total dimension $32$, cleared hypercharge $6Y(p,r) = 3r - 2p$), the colour-singlet ($p \in \{0, 3\}$) weak-doublet ($r = 1$) slots are **uniquely** $(0, 1)$ ($6Y = +3$, i.e. $H$) and its conjugate $(3, 1)$ ($6Y = -3$, i.e. $\tilde H$), spanning a unique $4\text{D}$ real custodial bidoublet with $6Y(0,1) + 6Y(3,1) = 0$. On real $q > 1$ ($qp = 1$), `F21`'s hyperbolic square $(q - p)^2 > 0$ and $q^2 \neq p^2$ forbid splitting the 4D custodial bidoublet $\Phi = (\tilde H, H)$ into two independent complex doublets. Theorem 2b (`f18_flat_d4_scalar_operator_completeness_minimality`) further proves that the flat $d \le 4$ Hermitian scalar-potential operator budget $2 P(N_H) = N_H^2(N_H^2 + 3)$ takes its unique minimum $P(1) = 2$ ($|H|^2, |H|^4$) versus $P(2) = 14$ (strict jump $\ge +12$ operators for every $N_H \ge 2$) and enforces exact single-doublet Yukawa-mass alignment $v_f y_f - M_f = 0$ (zero tree-level Higgs FCNC).
2. **Microscopic `q`-Ladder Operator-Dimension Grading & `d ≤ 4 / d = 5 / d = 6` Truncation (Theorem 3):**
   For $1109/1000 < q < 1110/1000$ (enclosing $q_0$), the Sweedler step $s = q^2 - 1$ satisfies $0 < 4 s < 1$ ($4 s_0 = 0.92821$). Every UV ladder step $k \to k+1$ suppresses $d = 5$ operators by $> 4\times$ and $d = 6$ operators by $> 16\times$, proving strict threshold ordering $M_Z < M_{H_2}^{(2)} < M_{4C}^{(7)} < M_R^{(14)} < M_U^{(20)}$ and constructive geometric bounds $(4s)^4 < 1$, $(4s)^{14} < 1$, $(4s)^{28} < 1$, $(4s)^{52} < 1$.
3. **`N32` Bar-Even Curved-`q(x)` All-Odd Gradient Protection & `d = 6` Hyperbolic Hierarchy (Theorems 4 & 4b):**
   Under `N32` ($h \mapsto -h$, $\nabla h \mapsto -\nabla h$), bar-evenness kills **every** odd-power curved-$q(x)$ gradient operator $c\,(\nabla h)^{2k+1}$ ($2 c (\nabla h)^{2k+1} = 0 \implies c (\nabla h)^{2k+1} = 0$, in particular linear $c_1 \nabla h = 0$), pushing curved-$q(x)$ gradient deformations to even quadratic order $c_2 (\nabla h)^2 \ge 0$ ($d \ge 6$), where the leading `N32`-even invariants satisfy the exact hyperbolic separation $(\nabla h)^2 - (\nabla Q)^2 = (4 + h^2) g_2 - h^2 g_2 = 4 g_2 > 0$.
4. **Weinberg `d = 5`, Warsaw `d = 6` & Pati–Salam `X_μ / N_R / H_2` Completeness and Decoupling (Theorems 6 & 6b + Pure-$q_0$ Probe):**
   Using **zero** measured literals in any model expression:
   - Exact operator completeness counts at $N_g = 3$: $2 N_W(3) = 12$ ($6$ complex / $12$ real $d = 5$ Weinberg operators) and $4 N_6(3) = 4 \times 2499$ ($2{,}499$ baryon-conserving $d = 6$ Warsaw operators, $+546$ $\Delta B = 1$ $= 3{,}045$ total).
   - $H_2$ ($k = 2$): exact tree-level $\Delta T_{\mathrm{tree}} = \Delta S_{\mathrm{tree}} = 0$, unconditional 1-loop custodial SOS $12 L_{16} M_2^2 c_{H\Box}^{1\mathrm{L}} = -(\lambda_3^2 + (\lambda_3 + \lambda_4)^2 + \lambda_5^2) \le 0$, and $|\Delta\kappa_V| \approx 2.23\times 10^{-7}$ at $\lambda_3 = 0.1$ (vs LHC Run 2 $\sim 3\times 10^{-2}$).
   - Pati–Salam $X_\mu$: exact Fierz cancellation $c_{lq}^{(1)} = c_{lq}^{(3)}$ (vanishing tree-level $K \to \pi\nu\bar\nu$), constructive $k_{4C} = 7$ vs $6$ rate separation $256 M_{4C,6}^4 < M_{4C,7}^4$ ($s_0^{-4} = 344.87\times > 256\times$), while gauge-consistent Option A ($M_{4C} := M_U^{(20)}$) suppresses the $K_L \to \mu e$ rate by a further $s_0^{-52} = 9.76\times 10^{32}\times > 4^{52}$ relative to $M_{4C}^{(7)}$!
   - Seesaw $N_R$ ($k_R = 14$): exact charged-lepton $Z$-coupling protection $c_{Hl}^{(1)} + c_{Hl}^{(3)} = 0$ ($\delta g_{Z\ell_L}^{\mathrm{tree}} = 0$), exact $d = 5 \leftrightarrow d = 6$ lock $M_R \eta = m_\nu$ (relative residual `0.0`), and quartic LFV suppression $4 M_R^4 \eta^2 = v^4 y_\nu^4$, yielding $\mathrm{BR}(\mu \to e \gamma) \approx 2.28\times 10^{-47}$ (vs MEG II 2024 $< 3.1\times 10^{-13}$).

---

## 3. Non-Minimal Curvature Coupling `ξ R |H|²` Classification & Honest Obstruction (Theorem 5)

Theorem 5 (`f18_nonminimal_higgs_curvature_coupling_xi_classification`) classifies $\xi R |H|^2$ algebraically:
- **4D classical Weyl invariance** holds iff $6\xi = 1$ ($\xi_{\mathrm{conf}} = 1/6$);
- **Chamseddine–Connes $a_4$ spectral action** (Lichnerowicz shift $1/4 - 1/6 = 1/12$) gives $12\xi_{\mathrm{SA}} = 1$ ($\xi_{\mathrm{SA}} = 1/12$);
- Strict ordering $0 = \xi_{\mathrm{min}} < \xi_{\mathrm{SA}} = 1/12 < \xi_{\mathrm{conf}} = 1/6$;
- **1-loop RG fixed point:** $\beta_\xi \propto (6\xi - 1)(24\lambda + 12 y_t^2 - 3 g_1^2 - 9 g_2^2)$ vanishes identically at $\xi = 1/6$, whereas both $\xi = 0$ and $\xi = 1/12$ run logarithmically;
- **Flat-space degeneracy obstruction:** at $R = 0$, $\xi_1 R |H|^2 = \xi_2 R |H|^2 = 0$ for all $\xi_1, \xi_2$, proving no flat-space SM observable can determine $\xi$.

---

## 4. Honest Status Verdict & Exact `F18` Narrowing (`fake_retirements = 0`)

**`F18` remains honestly `Open`** (no register change in `intro-named-choices.md` or `scripts/named-choices-baseline.json` in this PR). The circular `T(B)` argument is formally refuted and cleanly replaced by:
- **Non-circular flat $d \le 4$ selection & minimality:** $\Lambda(W \oplus V)$ + `F21` unique $N_H = 1$ slot count, minimal scalar potential budget $P(1) = 2$ (jump $\ge +12$ for $N_H \ge 2$), and tree-level Yukawa-mass alignment;
- **Curved-$q(x)$ & UV $d = 5, 6$ EFT completeness:** $s_0 < 1/4$ Wilsonian geometric grading, `N32` all-odd curved-$q(x)$ gradient killing + $(\nabla h)^2 - (\nabla Q)^2 = 4 g_2$ hierarchy, and Weinberg/Warsaw/Pati–Salam/Seesaw/$H_2$ operator completeness and decoupling.

The **exact residual open core of `F18`** is narrowed to three genuine dynamical/curved UV premises:
1. **Dynamical UV decoupling of $H_2$:** why the $(2,1)$-hook doublet sits at $M_{H_2}^{(2)} \approx 1.7\;\mathrm{TeV} \gg v$ while the single $(0,1)$ doublet $H$ stays light at the electroweak scale (hierarchy / threshold dynamics);
2. **Non-minimal curvature coupling $\xi R |H|^2$:** flat-space degenerate; fixing $\xi$ ($\xi = 0$ vs $1/12$ vs $1/6$ vs Higgs-inflation $\xi$) requires curved-$q(x)$ Palatini/spectral-action matching (coupled to `F26` $G_N$);
3. **Non-perturbative curved-$q(x)$ curvature-squared matching and multi-loop finite UV thresholds.**
