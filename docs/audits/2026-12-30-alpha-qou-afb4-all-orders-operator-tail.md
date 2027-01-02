# Audit: All-Orders Operator-Norm Convergence ($\|T(A)\|_{\mathrm{op}} \le 5 < \delta_f(q_0)$), Walk-by-Walk Gram Multiplicativity No-Go, and Heavy-Strand Closure on $A_4^*$ (`qou-afb4`)

**Date:** 2026-12-30  
**Lean module:** [`SpinHalfAllOrdersOperatorTailBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/SpinHalfAllOrdersOperatorTailBridge.lean) (Pure Stage-T2 `[CommRing R]` / `[Ring A] [StarRing A] [Algebra R A]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `sorry`, zero `[Field]`, zero archimedean reals)  
**Witness producer:** [`alpha_em_qou_afb4_all_orders_operator_tail_probe.py`](../../computations/alpha/alpha_em_qou_afb4_all_orders_operator_tail_probe.py)  
**Witness:** [`alpha-em-qou-afb4-all-orders-operator-tail-probe.witness.json`](../../computations/alpha/alpha-em-qou-afb4-all-orders-operator-tail-probe.witness.json)  
**Scope:** Closing the all-orders analytic tail of `qou-afb4` (epic `qou-afb0`) on $A_4^*$, directly extending PR `#21757`.

---

## 1. Executive Summary

PR `#21757` proved in exact integer $\mathrm{Cl}(A_4^*)$ arithmetic that all $12{,}560 / 12{,}560$ closed non-backtracking walks of length $L \le 7$ carry strictly positive fermion loop weights ($w_\gamma > 0$), dominating the first negative sector at $L = 8$ by `63.5355×` at $\delta_f(q_0) = 5.1650520\dots$. This follow-up resolves the **all-orders tail $L \ge 8$** along two complementary, completely rigorous axes:

1. **Exact All-Orders No-Go for Walk-by-Walk Matrix-Norm Bounds (`cleared_walk_gram_multiplicative`):**
   We first tested whether a $k$-step ($k = 2, 3, 4, \dots$) non-backtracking Clifford transfer matrix of walk norms could lower the single-step corner row sum $r_{\mathrm{walk}} = 1 + 4\sqrt{3/8} + 4\sqrt{5/8} = 6.6117674\dots$ below $\delta_f(q_0) = 5.1650520\dots$. The answer is **provably NO at every block length $k \ge 1$**:
   - In pure `[CommRing R] [Ring A] [StarRing A] [Algebra R A]`, every valid Clifford walk $W_L = Q_{g_L}\cdots Q_{g_1}$ satisfies the exact step-by-step Gram identity:
     $$W_L^* W_L = \left(2 \prod_{k=1}^{L-1} (2 + 2 c_k)\right)\bullet Q_{g_1}.$$
   - Thus $\|P_{d_L}\cdots P_{d_1}\|_{\mathrm{op}} = \prod_{k=1}^{L-1} \sqrt{(1 + e_{d_{k+1}}\cdot e_{d_k})/2}$ is **exact** for every walk of every length $L \ge 1$, so every $k$-step walk-norm transfer matrix has the identical spectral radius $r_{\mathrm{walk}} = 6.6117674\dots > \delta_f(q_0)$.
   - In the convergent heavy-strand regime $\delta_f > r_{\mathrm{walk}}$, combining our exact $L \le 7$ positivity with the exact $L = 8$ negative sum (`172275/128`) and the exact infinite geometric tail $L \ge 9$ yields the **first explicit unconditional all-orders thresholds on $A_4^*$** (`heavy_strand_rhombus_beats_all_orders_tail`):
     - $\delta_f > \delta_c^{(1\times)} = 16.75684\dots$ (undressed): $W_{\mathrm{pos}}^{(L \le 7)} > W_{\mathrm{neg}}^{(\text{all } L \ge 8)}$ unconditionally.
     - $\delta_f \ge 20$ ($\delta_c^{(2\times)} = 19.01323\dots$): even the $L = 4$ positive rhombi alone strictly exceed **twice** the combined $L = 8$ negative sector plus the entire infinite $L \ge 9$ tail — unconditionally closing worst-case $|1 - \rho_\gamma| \le 2$ dressed tails to all orders on $A_4^*$.

2. **All-Orders Operator-Norm Breakthrough at the Physical Gap $\delta_f(q_0) = 5.1650520\dots$ (`cleared_axis_hop_unitary`, `cleared_axis_current_unitary`, `hop_operator_norm_and_gap_pos`):**
   Keeping each $A_4^*$ axis hop pair $H_a(A) = P_{+a} U_a + P_{-a} U_a^*$ and gauge current $K_a(A) = P_{+a} U_a - P_{-a} U_a^*$ intact completely bypasses the `6.6118` walk-by-walk barrier:
   - In pure `[Ring A] [StarRing A]` (`0` `[Field]`), both cleared operators $H_2 = (1+g)u + (1-g)u^*$ and $K_2 = (1+g)u - (1-g)u^*$ satisfy $H_2^* H_2 = H_2 H_2^* = 4$ and $K_2^* K_2 = K_2 K_2^* = 4$ for **every** unitary gauge link $u$.
   - Hence $\|H_a(A)\|_{\mathrm{op}} = \|K_a(A)\|_{\mathrm{op}} = 1$ and
     $$\|T(A)\|_{\mathrm{op}} \le \sum_{a=0}^4 \|H_a(A)\|_{\mathrm{op}} = 5 < 5.16505201231\dots = \delta_f(q_0)$$
     **uniformly over every $U(1)$ gauge field $A$ and every lattice volume $V$!**
   - Immediate unconditional consequences at $q_0$:
     1. **Zero sign problem & uniform resolvent bound:** $\operatorname{Re} D(A) \ge (\delta_f - 5) I = \frac{5}{4} m_s(q_0) I > 0$ ($\det D(A) > 0$ strictly) and $\|D(A)^{-1}\|_{\mathrm{op}} \le (\delta_f - 5)^{-1} = 6.058696\dots$.
     2. **All-orders geometric convergence at $q_0$:** Both the free-energy trace series $-\frac{1}{4V}\log\det(I - \delta_f^{-1} T(A)) = \sum_{L \ge 4} \frac{1}{L}\delta_f^{-L}\frac{\operatorname{tr}(T(A)^L)}{4V}$ and the second-derivative polarization series $-\frac{1}{4V}W''(A)$ converge absolutely and uniformly in $(A, V)$ with exact geometric ratio $r_{\mathrm{op}} = 5/\delta_f(q_0) = 0.96804446\dots < 1$ (`geometric_tail_upper_bound`, `weighted_geometric_tail_upper_bound`).
     3. **Uniform operator tail bound beats $W_{\mathrm{pos}}^{(L \le 7)}$ at $q_0$:** At cutoff $N = 200$, the uniform all-orders operator free-energy tail $(4/N) r_{\mathrm{op}}^N/(1 - r_{\mathrm{op}}) = 9.452 \times 10^{-4}$ is **`22.33×` smaller** than $W_{\mathrm{pos}}^{(L \le 7)} = 2.110 \times 10^{-2}$.

3. **100% Exact Rational Infinite-Volume Free-Field Trace Census $L = 4 \dots 24$:**
   Using the exact 4D integer Laurent recurrence $X_{L+1} = (4A) X_L - (16B^2) Y_L$, $Y_{L+1} = X_L + (4A) Y_L$ and split constant-term formula $4^{a+b} u_{a+b} = \mathrm{CT}(X_a X_b - (16B^2 Y_a) Y_b)$ (`0` float64), we certify unconditionally that:
   - **ALL 20 lengths $L = 4, 5, \dots, 23$** have strictly negative infinite-volume trace $\operatorname{tr}(T(0)^L)/V < 0$ (net positive fermion loop weight!), accounting for `100.064%` of the entire infinite-volume log-determinant sum (`+0.02528540` at $q_0$).
   - **$L = 24$** is the exact first length where the net trace turns positive ($\operatorname{tr}(T(0)^{24})/V = +6.916430 \times 10^{11} > 0$, weighted contribution $w_{24} = -2.218 \times 10^{-7}$, **`114,096×` smaller** than $W_{\mathrm{pos}}^{(L \le 23)}$!).

---

## 2. Exact Scope & Remaining Open Step at $q_0$

This audit closes unconditionally:
- the all-orders walk-by-walk Gram-multiplicativity obstruction (`cleared_walk_gram_multiplicative`),
- heavy-strand all-orders dressed closure on $A_4^*$ for $\delta_f \ge 20$ (`heavy_strand_rhombus_beats_all_orders_tail`),
- uniform all-orders operator-norm convergence ($\|T(A)\|_{\mathrm{op}} \le 5 < \delta_f(q_0)$), strict determinant positivity ($\det D(A) > 0$), uniform resolvent bound ($\|D(A)^{-1}\|_{\mathrm{op}} \le 6.0587$), and closed-form geometric tail bounds (`geometric_tail_upper_bound`, `weighted_geometric_tail_upper_bound`) at $q_0$,
- exact rational certification that $\operatorname{tr}(T(0)^L)/V < 0$ through $L = 23$ with first net sign flip at $L = 24$, and
- the all-orders cutoff-to-ceiling criterion forcing `-h^2` over `+h^2` (`all_orders_dressed_ceiling_of_operator_cutoff`).

**What remains open at the physical gap $\delta_f(q_0) = 5.16505\dots$:** Turning `all_orders_dressed_ceiling_of_operator_cutoff` into an unconditional proof of $X_\nu < X$ at $q_0$ for arbitrary $t > 0$ is now reduced strictly to a **finite-window** problem: proving that the reweighted difference $\Delta_{<N}(\nu) = \sum_{L=4}^{N-1} \Delta_L(\nu)$ under $\nu \propto \det D(A)\,d\mu(A)$ exceeds $2 T_{\mathrm{pol}}(N)$ at a finite cutoff $N$ (where $T_{\mathrm{pol}}(N) = O(N r_{\mathrm{op}}^N) \to 0$ uniformly in $(A, V)$). Because intermediate lengths $8 \le L < N$ contain mixed-sign walks, evaluating or lower-bounding $\Delta_{<N}(\nu)$ without Monte Carlo still requires a non-perturbative covariance/Griffiths inequality for the reweighted Wilson–Dirac measure $\nu$.

---

## Literature

- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D **10**, 2445–2459 (1974) — Wilson-fermion lattice action and hop projectors.
- J. M. Combes and L. Thomas, *Asymptotic behaviour of eigenfunctions for multiparticle Schrödinger operators*, Commun. Math. Phys. **34**, 251–270 (1973) — uniform resolvent bounds for gapped lattice operators.
- D. Brydges, J. Fröhlich, and E. Seiler, *On the construction of quantized gauge fields. I. General results*, Ann. Phys. **121**, 227–284 (1979) — diamagnetic bounds and determinant upper bounds on lattice gauge backgrounds.
- QOU internal lineage: `docs/audits/2026-12-29-fine-structure-spin-half-small-mass.md`, `docs/audits/2026-12-29-spin-half-loop-bound-a4star.md` (PRs `#21623`, `#21626`), `QOU/Transcendental/StandardModel/SpinorLoopCeiling.lean`, `QOU/Transcendental/StandardModel/WilsonDeterminantBound.lean` (PR `#21661`), and `docs/audits/2026-12-30-alpha-spin-half-dressed-ceiling-qou-afb4.md` (PR `#21757`).
