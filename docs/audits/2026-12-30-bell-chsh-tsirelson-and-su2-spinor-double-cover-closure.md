# Bell–CHSH Algebraic Tsirelson Sum-of-Squares Bound ($B^2 \le 8$), `SU(2)` `4π` Spinor Double-Cover (`720°`), and Local `SU(2)` Gauge-Invariant Wilson-Loop Braiding

**Date:** 2026-12-30  
**Scope:** Algebraic Bell–CHSH classical ceiling ($|S| \le 2$), non-commutative star-ring Landau–Tsirelson 3-term Sum-of-Squares certificate ($B^2 \le 8$), `SU(2)` `2π → -1` / `4π → +1` spinor double-cover (`SO(3)` `2 : 1` kernel), and local `SU(2)` gauge-invariant triangular Wilson-loop trace (directly grounding Issue `#21933`).  
**Lean Formalization:** [`BellCHSHClassicalTsirelsonAndSU2SpinorDoubleCoverBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BellCHSHClassicalTsirelsonAndSU2SpinorDoubleCoverBridge.lean) (Stage-`T2`, pure `[Ring A] [StarRing A]` / `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `15` theorems + `4` zero-global-typeclass quarantine premises, `0` warnings).  
**Dual-Engine Certified Probe:** [`bell_chsh_tsirelson_and_su2_spinor_double_cover_probe.py`](../../computations/standard_model/bell_chsh_tsirelson_and_su2_spinor_double_cover_probe.py) (`python-flint` `128`-dps `arb` cross-checked against `mpmath` `120`-dps inside `with mp.workdps(120):`, `85`-dps witness output, `29` certified quantities, max cross-engine discrepancy `3.56e-120`, max internal residual `0e-127`, `0` numerical quadrature calls).  
**Stamped Witness:** [`bell-chsh-tsirelson-and-su2-spinor-double-cover.witness.json`](../../computations/standard_model/bell-chsh-tsirelson-and-su2-spinor-double-cover.witness.json).  
**Honesty & Anti-Fit Contract:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, **`F26` (`G_N / M_Pl`) = OPEN**.

---

## 1. Executive Summary

Directly grounding Issue `#21933` (non-commutative quantum correlations, spinor double-cover topology, and local `SU(2)` gauge-invariant holonomy), this audit formally proves and certifies to `3.56e-120` cross-engine precision three foundational algebraic pillars without fields, coordinates, or fitted parameters:

1. **Exact Classical Bell–CHSH Ceiling (`S² = 4`, `-2 ≤ S ≤ 2`):** Every deterministic local hidden-variable assignment $a_i^2 = b_j^2 = 1$ in a strictly ordered commutative ring satisfies $(a_0(b_0 + b_1) + a_1(b_0 - b_1))^2 = 4$ identically, confining all convex probability mixtures to $|S| \le 2$ ($P_{\mathrm{win}}^{\mathrm{cl}} \le 3/4 = 75\%$).
2. **Exact Non-Commutative Landau–Tsirelson 3-Term Sum-of-Squares Certificate (`B² ≤ 8`):** Over **any** non-commutative star-ring `[Ring A] [StarRing A]` with self-adjoint involutions $A_i^2 = B_j^2 = 1$ and spacelike commutation $[A_i, B_j] = 0$, the Bell operator $B = A_0 B_0 + A_0 B_1 + A_1 B_0 - A_1 B_1$ obeys Landau's exact identity $B^2 = 4 - [A_0, A_1][B_0, B_1]$ and the exact integer-coefficient sum-of-squares certificate:
   $$2(8 - B^2) = (C - D)^*(C - D) + \{A_0, A_1\}^*\{A_0, A_1\} + \{B_0, B_1\}^*\{B_0, B_1\},$$
   where $C = [A_0, A_1]$ and $D = [B_0, B_1]$. This single identity proves simultaneously:
   - Bilateral non-commutativity (`[A₀, A₁] ≠ 0` **and** `[B₀, B₁] ≠ 0`) is strictly necessary to exceed `2` (otherwise $B^2 = 4$);
   - Under any positive linear state, $\langle B^2 \rangle \le 8$, locking $|\langle B \rangle| \le 2\sqrt{2} = \mathbf{2.82842712474619}$ (`+41.4214%` above `2`, $P_{\mathrm{win}}^Q = \cos^2(\pi/8) = \mathbf{85.3553\%}$), strictly below the Popescu–Rohrlich no-signaling box ($S = 4$, $P_{\mathrm{win}}^{\mathrm{PR}} = 100\%$);
   - Tsirelson saturation ($B^2 = 8$) occurs if and only if all three squares vanish: $\{A_0, A_1\} = 0$, $\{B_0, B_1\} = 0$, and $[A_0, A_1] = [B_0, B_1]$ on the entangled state (realized by singlet correlators $E(a,b) = -\cos(a-b)$ at $(0, \pi/2, \pi/4, -\pi/4)$ or $(0, \pi/2, \pi/4, 3\pi/4)$).
3. **Exact `SU(2)` `4π` Spinor Double-Cover & Local Gauge-Invariant Wilson-Loop Trace:** Over any commutative ring via unit quaternions $q = (w,x,y,z)$ ($w^2+x^2+y^2+z^2 = 1$), half-angle spinor composition maps $\theta = 2\pi$ strictly to $-1$ (producing complete destructive neutron interference $I_O(360^\circ) = 0$) while leaving the `SO(3)` vector adjoint $(-q)v(-q)^* = qvq^*$ identically invariant (`2 : 1` kernel), and restores $+1$ only at $\theta = 4\pi = 720^\circ$ ($I_O(720^\circ) = 1$). For arbitrary local vertex transformations $g_1, g_2, g_3 \in \mathrm{SU}(2)$, the closed triangular Wilson-loop trace is strictly invariant: $\operatorname{Re}(g_1 U_{12} g_2^* \cdot g_2 U_{23} g_3^* \cdot g_3 U_{31} g_1^*) = \operatorname{Re}(U_{12} U_{23} U_{31})$ (`0e-126` numerical residual).

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization Map

All algebraic, non-commutative star-ring, and quaternion identities are formally proved in [`BellCHSHClassicalTsirelsonAndSU2SpinorDoubleCoverBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BellCHSHClassicalTsirelsonAndSU2SpinorDoubleCoverBridge.lean) with zero global typeclass declarations:

| Section | Lean Theorem | Exact Cleared Statement |
| :--- | :--- | :--- |
| §1 | `classical_chsh_exact_square_four` | `a_i^2 = b_j^2 = 1 → (a0*(b0+b1) + a1*(b0-b1))^2 = 4` |
| §1 | `classical_chsh_bounded_between_neg2_and_2` | `-2 ≤ S ∧ S ≤ 2` for every deterministic local hidden-variable sign assignment |
| §1 | `classical_chsh_convex_mixture_bound` | `-2*(w1+w2) ≤ w1*S1 + w2*S2 ≤ 2*(w1+w2)` for `0 ≤ w1, w2` |
| §2 | `landau_chsh_square_commutator_identity` | Over `[Ring A]`: `B * B = 4 - [A0, A1] * [B0, B1]` |
| §2 | `chsh_commutativity_forces_classical_four` | `[A0, A1] = 0 ∨ [B0, B1] = 0 → B * B = 4` |
| §2 | `involution_anticommutator_commutator_pythagoras` | `{A0, A1}^2 - [A0, A1]^2 = 4` |
| §2 | `tsirelson_exact_sum_of_squares_certificate` | Over `[Ring A] [StarRing A]`: `2*(8 - B*B) = star(C-D)*(C-D) + star X*X + star Y*Y` |
| §3 | `qNormSq_mul`, `qMul_conj_eq_one`, `qRe_mul_comm` | Euler 4-square norm, unit quaternion inverse, cyclic trace `qRe(p*q) = qRe(q*p)` |
| §3 | `su2_spinor_double_cover_2pi_neg_4pi_one` | `qNormSq = 1`, half-angle doubling, `q(2π) = -1`, `(-1)^2 = +1` |
| §3 | `su2_to_so3_adjoint_two_to_one_kernel` | `(-q) * v * (-q)^* = q * v * q^*` (`2 : 1` `SU(2) → SO(3)` cover) |
| §3 | `su2_local_gauge_invariant_wilson_loop_trace` | `qRe(U12' * U23' * U31') = qRe(U12 * U23 * U31)` under local `g1, g2, g3 ∈ SU(2)` |
| §4 | `chsh_classical_quantum_pr_strict_hierarchy`, `bell_chsh_su2_premises_constructive_nonvacuity_int`, `bell_chsh_tsirelson_su2_and_wilson_master_capstone` | `4 < 8 < 16`, constructive `ℤ` inhabitation, and unified capstone |

---

## 3. Dual-Engine `128/120/85`-dps Certified Quantitative Tables

### 3.1 CHSH Correlation Hierarchy & Equal-Step Singlet Angle Sweep

| Regime / Angle | Exact Expression | Certified `128/120`-dps Value | Winning Probability $P_{\mathrm{win}}$ |
| :--- | :--- | :--- | :--- |
| Classical Local Realism | $S_{\mathrm{cl}} = 2$ ($S^2 = 4$) | `2` | `0.750000000000000` (`75.00%`) |
| Equal-Step $\theta = \pi/2$ | $|3\cos(\pi/2) - \cos(3\pi/2)|$ | `0` | `0.500000000000000` |
| Equal-Step $\theta = \pi/8$ | $|3\cos(\pi/8) - \cos(3\pi/8)|$ | `2.38895516517` | `0.798619395646` |
| Equal-Step $\theta = \pi/3$ | $|3\cos(\pi/3) - \cos(\pi)|$ | `2.50000000000` | `0.812500000000` |
| Equal-Step $\theta = \pi/6$ | $|3\cos(\pi/6) - \cos(\pi/2)|$ | `2.59807621135` | `0.824759526419` |
| **Quantum Tsirelson ($\theta = \pi/4$)** | **$S_Q = 2\sqrt{2}$ ($S^2 = 8$)** | **`2.82842712474619`** (`+41.4214%`) | **`0.853553390593274`** ($\cos^2(\pi/8)$) |
| Popescu–Rohrlich Box | $S_{\mathrm{PR}} = 4$ ($S^2 = 16$) | `4` (unphysical in star-ring QM) | `1.000000000000000` (`100%`) |

### 3.2 Quarantined Experimental Benchmarks (`fake_retirements = 0`)

| Experiment | Physical System | Published Measurement | Significance vs. Classical | Consistency vs. Theory |
| :--- | :--- | :--- | :--- | :--- |
| **`Hensen et al. 2015`** (Nature 526, 682) | Delft 1.3 km diamond NV electron spins (`245` trials) | $S = 2.42 \pm 0.20$ ($P = 0.039$) | **`+2.10σ`** above `2` | `-2.04σ` below $2\sqrt{2}$ |
| **`Giustina et al. 2015`** (PRL 115, 250401) | Vienna loophole-free entangled photons | $P \le 3.74 \times 10^{-31}$ | **`11.5σ`** | Strictly inside $[2, 2\sqrt{2}]$ |
| **`Shalm et al. 2015`** (PRL 115, 250402) | NIST loophole-free entangled photons | $p = 5.9 \times 10^{-9}$ ($2.3\times 10^{-7}$ adj.) | Loophole-free rejection | Strictly inside $[2, 2\sqrt{2}]$ |
| **`Storz et al. 2023`** (Nature 617, 265) | ETH Zurich 30 m cryogenic superconducting link (`> 10⁶` trials) | $S = 2.0747 \pm 0.0033$ ($P < 10^{-108}$) | **`+22.64σ`** above `2` | Strictly inside $[2, 2\sqrt{2}]$ |
| **`Rauch+1975` / `Werner+1975` / `Rauch+1978`** | Perfect-crystal neutron `4π` spinor interferometry | $\alpha = 716.8^\circ \pm 3.8^\circ$ (`Rauch+1978` ZPB 29, 281; `715.8° ± 3.8°` ref.) | **`+93.89σ`** vs. classical `360°` (`+93.63σ` for `715.8°`) | **`-0.84σ`** from exact `720°` (`-1.11σ` for `715.8°`) |

---

## Literature

- **J. S. Bell (1964):** *On the Einstein Podolsky Rosen paradox*, Physics Physique Fizika **1**, 195–200 (1964).
- **J. F. Clauser, M. A. Horne, A. Shimony, & R. A. Holt (1969):** *Proposed experiment to test local hidden-variable theories*, Phys. Rev. Lett. **23**, 880–884 (1969).
- **B. S. Tsirelson (Cirel'son) (1980):** *Quantum generalizations of Bell's inequality*, Lett. Math. Phys. **4**, 93–100 (1980).
- **L. J. Landau (1987):** *On the violation of Bell's inequality in quantum theory*, Phys. Lett. A **120**, 54–56 (1987).
- **S. Popescu & D. Rohrlich (1994):** No-signaling PR-box nonlocality ceiling ($S_{\mathrm{PR}} = 4$), Found. Phys. **24**, 379–385 (1994).
- **H. Rauch, A. Zeilinger, G. Badurek, A. Wilfing, W. Bauspiess, & U. Bonse (1975):** *Verification of coherent spinor rotation of fermions*, Phys. Lett. A **54**, 425–427 (1975).
- **S. A. Werner, R. Colella, A. W. Overhauser, & C. F. Eagen (1975):** *Observation of the phase shift of a neutron due to precession in a magnetic field*, Phys. Rev. Lett. **35**, 1053–1055 (1975).
- **H. Rauch, A. Wilfing, W. Bauspiess, & U. Bonse (1978):** *Precise determination of the $4\pi$-periodicity factor of a spinor wave function*, Z. Phys. B **29**, 281–284 (1978).
- **B. Hensen et al. (2015):** *Loophole-free Bell inequality violation using electron spins separated by 1.3 kilometres*, Nature **526**, 682–686 (2015), `arXiv:1508.05949`.
- **M. Giustina et al. (2015):** *Significant-Loophole-Free Test of Bell's Theorem with Entangled Photons*, Phys. Rev. Lett. **115**, 250401 (2015), `arXiv:1511.03190`.
- **L. K. Shalm et al. (2015):** *Strong Loophole-Free Test of Local Realism*, Phys. Rev. Lett. **115**, 250402 (2015), `arXiv:1511.03189`.
- **S. Storz et al. (2023):** *Loophole-free Bell inequality violation with superconducting circuits*, Nature **617**, 265–270 (2023).
- **QOU Context:** Grounding Issue `#21933` (local `SU(2)` Wilson-loop braiding and algebraic Bell/Tsirelson foundations); **`F26` (`G_N / M_Pl`) = OPEN**, `fake_retirements = 0`.
