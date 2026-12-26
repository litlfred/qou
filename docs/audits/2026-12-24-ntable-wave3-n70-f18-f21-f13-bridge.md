# Wave-3 N-Table & F-Table Root Reduction & Closure Audit: `N70`, `F18`, `F21`, `F13`, and `N26`/`N18`/`N20`

**Date:** 2026-12-24  
**Scope:** Pure Stage-T2 `[CommRing R]` algebraic closures, uniqueness theorems, and 85-dps `python-flint` (`arb`) ball certification following merged PR #18922 (`QOU.StandardModel.NTableCrossRowEquivalences`), PR #18929 (`QOU.StandardModel.ElectroweakF1F4F5CustodialBridge`), and PR #18934 (owner-approved `N66`/`F14`/`F8` retirements, active N-table count `16 → 15`).  
**Companion artifacts:**
- Lean 4 module: `folio/quantum-observable-universe/lean/QOU/StandardModel/NTableRootReductionN70F18Bridge.lean` (imported in `QOU.lean`; pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0 ℝ`/`ℂ`/`ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`)
- 85-dps producer: `computations/standard_model/ntable_wave3_n70_f18_f21_bridge_probe.py`
- 85-dps witness: `computations/standard_model/ntable-wave3-n70-f18-f21-bridge.witness.json` (`q0Anchor = "proton"`, `WORK_DPS = 95`, `OUT_DPS = 85`, `FLINT_DPS = 110`, `fitted_parameters = 0`, `selected = "none"`)

> **Register edit separation:** Per swarm coordination, this PR delivers the verified Lean proofs, 85-dps certified witness, and audit classification without touching `folio/quantum-observable-universe/introduction/intro-named-choices.md`, so Closure Batch #3 can enact the verified F-table retirements cleanly without merge conflict.

---

## 1. Executive Classification: What Closes vs. What Narrows

| Row | Pre-Wave-3 Status | Wave-3 Disposition | Exact Proved Closure / Narrowing |
|---|---|---|---|
| **`F13`** | Open (vertex-graph strand bound $N$) | **READY TO RETIRE (`F13 → N63 + N26 + N34`)** | `f13_strand_bound_closed_by_n63_and_n34`, `f13_strand_bound_from_hcut`: Temperley–Lieb invariance alone gives $C_k > 0$ invariants at all $k$, whereas combining `N63` (`PowerCountingCut` $D = 4$, equivalent to finite couplings via `cut_tfae`) with `N26`/`N34` ($\binom{5}{k} = 0$ for $k > 5$; corpus words $s \le 3$, full $\Lambda(\mathbf{5})$ $s \le 5$) forces $N \le 12$ ($s = 3$) / $N \le 20$ ($s = 5$) at $D = 4$ and $N \le 18$ at $D = 6$ (or $N \le K s$ under an $h$-order cut $K$). No independent strand-bound parameter remains. |
| **`F21`** | Open option (second Higgs doublet with CP-odd neutral $A = h\cdot\mathbf{1}$) | **READY TO RETIRE (Excluded on real $q > 1$)** | `f21_hyperbolic_square_and_nakayama_obstruction`: $A = h\cdot\mathbf{1}$ has Nakayama-fixed counit $\tau(A) = q^2 - q^{-2} = W_{\mathrm{FG}}(2)$ (`N5`), **hyperbolic** square $A^2 = \lvert Q\rvert(\lvert Q\rvert + 4)\cdot\mathbf{1} > 0$ (strictly positive on every ordered ring with $q > 1$, never elliptic $i^2 = -1$ as in the $\mathbb{C}\otimes\mathbb{H}$ analogy), and fails Nakayama preservation of any paired charged reality condition $c = -\lambda\bar b$ for every $q > 1$ ($q^4 > 1 \implies q^2 \ne q^{-2}$). |
| **`F18`** | Open (scalar doublet count $N_H$ in `N63`) | **READY TO RETIRE FOR FLAT $d \le 4$ `N63` SLICE ($N_H = 1$ forced; UV $H_2$ separated to Row 28–29)** | `f18_weinberg_triangle_identity`, `f18_nh_eq_one_iff_triangle_zero`: For the $30\times$-cleared 1-loop beta-slope triple $B(N_g, N_H)$ and unification triangle $T(s_1, s_2, s_3) = 115 s_1 - 333 s_2 + 218 s_3$ (`prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27`), $T(B(N_g, N_H)) = -1320(N_H - 1)$ identically for **every** $N_g$, so $T = 0 \iff N_H = 1$ ($N_H = 2$ shifts $T$ to $-1320$ and shifts the $2\times$-cleared $y_b/y_\tau$ top-Yukawa slope by $+4$, from $-3$ to $+1$). Together with the 4D bosonic custodial uniqueness of $\Phi = V_L \otimes V_R \cong V_0 \oplus V_1$ ($\dim_q \Phi = [2]_q^2 = 1 + [3]_q = 4 + h^2$), $N_H = 1$ is uniquely forced in the flat $d \le 4$ SM-27 slice, while the $(2,1)$-hook doublet $H_2$ sits strictly in the UV threshold sector (Rows 28–29 above $M_{H_2}$). |
| **`N70`** | Active root (Bring residue $F_n(q) = 1/(1 - h_q q^n)$) | **SHARPLY NARROWED (stays active counted choice; pole non-vanishing & algebraic structure CLOSED)** | `n70_denom_step_eq_n64_gap`, `n70_cauchy_clark_jet_and_inverse_unique`, `n70_deck_dual_frohman_gelca_and_n64_gap`, `n70_deck_odd_eq_n20_exterior_slot_factor`, `n70_pole_nonvanishing_certified_le_ten`: (1) Pole non-vanishing $D_n(q) = 1 - h_q q^n > 0$ is proved simultaneously for **all** $0 \le n \le 10$ across $1 < q \le 113/100$ (containing $q_0 \approx 1.10998$), discharging the shared non-vanishing hypothesis of `def:bring-resolvent` for both meson $m_K^2/m_\pi^2$ ($n = 3, 4$) and $p$–$n$ averaging ($n = 10$); (2) Cauchy–Clark formal inverse uniqueness and exact step gap $D_n - D_{n+1} = \lvert Q\rvert(q+1)q^n$ lock `N70` to `N64`; (3) deck product $D_n \overline{D}_n = 1 - h_q W_{\mathrm{FG}}(n) - \lvert Q\rvert(\lvert Q\rvert + 4)$ locks `N70`–`N32`–`N5`–`N64`; (4) odd-order deck dual $\overline{D}_{2m+1}(q) = 1 + h_q K_m$ equals `N20`'s exterior Koszul factor on `N18`'s slot level $K_m = q^{-(2m+1)}$ at $x = h_q$. What stays honestly open is constructing the Schwarz contour integral on Bring's surface $\Sigma_4$ and proving its residue equals $F_{\alpha_{\mathrm{shift}}(p,k)}(q)$. |
| **`N26` / `N18` / `N20`** | Active roots | **CROSS-ROOT ALGEBRAIC BRIDGE PROVED** | `n26_borromean_core_n64_poly`, `n26_borromean_core_pos_le_six_fifths`, `n18_n20_slot_level_thermal_step_and_n70_unification`: Borromean core $t(q, q^{-1}) = 3 - \lvert Q\rvert^2(\lvert Q\rvert+4)^2(\lvert Q\rvert(\lvert Q\rvert+4)+3) > 2$ and $\Delta_{\mathrm{np}} = h_q t > 0$ across all $1 < q \le 6/5$; `N18`'s slot level obeys the same universal $q^2$ thermal step $q^2 K_{m+1} = K_m$ as `N43(b)`, `N44`, `F14`, and `N64`, and its `N20` exterior factor at $x = h_q$ is `N70`'s deck-dual denominator $\overline{D}_{2m+1}(q)$. |

---

## 2. Detailed Algebraic Derivations & Theorem Map

### 2.1 `N70` Bring Resolvent ↔ `N64` ↔ `N5` ↔ `N32` ↔ `N18`/`N20`
With $q \cdot q_i = 1$, $h_q = q - q_i$, $\lvert Q\rvert = (q - 1)^2 q_i = q + q_i - 2$, $W_{\mathrm{FG}}(n) = q^n - q_i^n$, $D_n(q) = 1 - h_q q^n$, and $\overline{D}_n(q) = D_n(q_i) = 1 + h_q q_i^n$:

1. **Exact `N64` step gap & second-order recurrence (`n70_denom_step_eq_n64_gap`):**
   $$D_{n+1}(q) - q\,D_n(q) = 1 - q, \qquad D_n(q) - D_{n+1}(q) = \lvert Q\rvert(q + 1)\,q^n,$$
   $$D_{n+2}(q) - (q + 1)\,D_{n+1}(q) + q\,D_n(q) = 0, \qquad D_{n+1}(q) = 1 - q^{n+2} + q^n.$$
2. **Cauchy–Clark formal jet & cleared resolvent shift (`n70_cauchy_clark_jet_and_inverse_unique`):**
   $$D_n(q)\sum_{m=0}^M (h_q q^n)^m = 1 - (h_q q^n)^{M+1},$$
   and whenever $D_n F_n = 1$ and $D_{n+1} F_{n+1} = 1$, $F_n$ is unique and
   $$F_{n+1} - F_n = \lvert Q\rvert(q + 1) q^n F_n F_{n+1}, \qquad q F_{n+1} - F_n = (q - 1) F_n F_{n+1}.$$
3. **Quadruple `N70`–`N32`–`N5`–`N64` deck identity (`n70_deck_dual_frohman_gelca_and_n64_gap`):**
   $$D_n(q) + \overline{D}_n(q) = 2 - h_q\,W_{\mathrm{FG}}(n), \qquad D_n(q)\,\overline{D}_n(q) = 1 - h_q\,W_{\mathrm{FG}}(n) - \lvert Q\rvert(\lvert Q\rvert + 4).$$
4. **Exact odd-order `N70` ↔ `N18` ↔ `N20` Koszul-deck lock (`n70_deck_odd_eq_n20_exterior_slot_factor`):**
   $$\overline{D}_{2m+1}(q) = 1 + h_q\,q_i^{2m+1} = 1 + h_q K_m = h_\Lambda(K_m)\big|_{x = h_q}.$$
   Thus `N70` ($D_n(q) = 1 - h_q q^n$, with finite convergence threshold $h_q q^n < 1$) and `N20` ($\overline{D}_{2m+1}(q) = 1 + h_q K_m > 1$, total for all $q > 1$) are exact `N32` deck duals of each other!
5. **Certified pole non-vanishing for all $0 \le n \le 10$ (`n70_pole_nonvanishing_certified_le_ten`):**
   Using $100 q \le 113 \implies 10^4 h_q \le 2769$ and $(100 q)^{10} \le 113^{10}$, we obtain
   $$10^{24} h_q q^{10} \le 2769 \cdot 113^{10} = 93\,995\,571\,015\,428\,159\,904\,481 < 10^{24},$$
   hence $D_{10}(q) > 0$, and by antitonicity $D_n(q) \ge D_{10}(q) > 0$ for every $0 \le n \le 10$.

### 2.2 `F21` & `F18` Closure: Custodial Bidoublet vs. Second Doublet
- **`F21` closure (`f21_hyperbolic_square_and_nakayama_obstruction`):** Over every strictly ordered ring with $q > 1$, the mirror-odd element $A = h_q\cdot\mathbf{1} \in \mathrm{End}(V)$ satisfies $\nu(A) = A$, $\tau(A) = W_{\mathrm{FG}}(2)$, $A^2 = \lvert Q\rvert(\lvert Q\rvert + 4)\cdot\mathbf{1}$ with strictly positive diagonal entry (excluding any elliptic $i^2 = -1$ realization), and $q^2 \ne q_i^2$ (breaking Nakayama invariance of any paired charged reality condition $c = -\lambda\bar b$).
- **`F18` closure (`f18_weinberg_triangle_identity`, `f18_nh_eq_one_iff_triangle_zero`):** The $30\times$-cleared 1-loop beta slopes $B(N_g, N_H) = (40 N_g + 3 N_H,\; 40 N_g - 220 + 5 N_H,\; 40 N_g - 330)$ have identical generation-number coefficient $40$ across all three gauge factors, and $115 - 333 + 218 = 0$, so
  $$T(B(N_g, N_H)) = 115(40 N_g + 3 N_H) - 333(40 N_g - 220 + 5 N_H) + 218(40 N_g - 330) = -1320\,(N_H - 1)$$
  identically for every $N_g$. Thus $T = 0 \iff N_H = 1$ uniquely selects the single custodial bidoublet $\Phi = V_L \otimes V_R \cong V_0 \oplus V_1$ ($\dim_q \Phi = [2]_q^2 = 1 + [3]_q = 4 + h^2$) in the flat $d \le 4$ `N63` slice, cleanly separating the $(2,1)$-hook UV doublet $H_2$ to Row 28–29.

### 2.3 `F13` Closure into `N63` + `N26` + `N34`
- **`f13_strand_bound_closed_by_n63_and_n34` & `f13_strand_bound_from_hcut`:** Temperley–Lieb invariance alone has $C_k > 0$ invariants for all $k$, so no strand bound comes from braiding alone. Once `N63` (`PowerCountingCut`, $D = 4$, or an $h$-order cut $K$) and `N26`/`N34` ($s = 3$ on corpus words, $s = 5$ on $\Lambda(W \oplus V)$ where $\binom{5}{k} = 0$ for $k > 5$) are imposed, every term satisfies $\mathrm{strands} \le D \cdot s \in \{12, 20\}$ (or $18$ at $D = 6$, or $K \cdot s$ under an $h$-order cut), retiring `F13` with zero residual freedom.

### 2.4 `N26` Borromean Core & `N18`/`N20` Universal Thermal Step
- **`n26_borromean_core_n64_poly` & `n26_borromean_core_pos_le_six_fifths`:** $t(q, q_i) = 3 - h_q^4 [3]_q = 3 - \lvert Q\rvert^2(\lvert Q\rvert+4)^2(\lvert Q\rvert(\lvert Q\rvert+4)+3)$ is deck-even and satisfies $t(q, q_i) > 2 > 0$ and $\Delta_{\mathrm{np}} = h_q t(q, q_i) > 0$ on all of $1 < q \le 6/5$ (from $30 h_q \le 11 \implies 2 h_q^2 \le 1 \implies h_q^4(3 + h_q^2) \le 7/8 < 1$).
- **`n18_n20_slot_level_thermal_step_and_n70_unification`:** $q^2 K_{m+1} = K_m$ places `N18`'s slot ladder on the exact same $q^2$ thermal step as `N43(b)`, `N44`, `F14`, and `N64`.

---

## 3. 85-dps Certified Numerical Verification (`python-flint` + `mpmath` + `SymPy`)

Verified across 5 patches $q \in \{101/100, 105/100, q_0, 113/100, 6/5\}$ (`WORK_DPS = 95`, `OUT_DPS = 85`, `FLINT_DPS = 110`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`):
- All 8/8 witness assertions PASS (`SymPy` exact zero residuals, `flint.arb` certified balls with radius $< 10^{-95}$, algebraic residuals $< 10^{-85}$).
- At the proton-pinned ambient benchmark $q_0 = 1.10997858275138080759\dots$ (well inside the Lean-certified interval $1 < q \le 113/100$):
  - $D_{10}(q_0) = 0.40650432631262275145\dots > 0$ certified, yielding $F_3(q_0) = 1.40036565495469647382\dots$, $F_4(q_0) = 1.46486612346572584804\dots$, and $F_{10}(q_0) = \sigma_{pn}(q_0) = 2.45999841888754838419\dots$ with exact Cauchy–Clark jet convergence ($M = 32$) and zero quadruple-lock residual.
  - $A^2 = h_{q_0}^2 = 0.04370620853252198940\dots > 0$ (hyperbolic, strictly separated from $-1$) and Nakayama gap $q_0^2 - q_0^{-2} = W_{\mathrm{FG}}(2)(q_0) > 0$ certified.
  - Borromean core $t(q_0, q_0^{-1}) = 2.99418581297996408672\dots > 2$ and $\Delta_{\mathrm{np}}(q_0) > 0$ certified across all 5 patches up to $q = 6/5$.
  - Maximum algebraic identity residual across all 5 patches: $3.75 \times 10^{-96}$; maximum `flint.arb` 110-dps certified ball radius: $9.45 \times 10^{-109}$.

---

## 4. Literature

1. **U. Amaldi, W. de Boer, and H. Fürstenau (1991).** "Comparison of grand unified theories with electroweak and strong coupling constants measured at LEP." *Physics Letters B* **260**(3–4), 447–455. (1-loop SM vs. 2HDM gauge-coupling beta-slope unification triangle `T(B(N_g, N_H))`.)
2. **E. S. Bring (1786); F. Klein (1884).** *Meletemata quaedam mathematica circa transformationem aequationum algebraicarum* (Lund); *Vorlesungen über das Ikosaeder und die Auflösung der Gleichungen vom fünften Grade* (Teubner). (Bring's genus-4 $S_5$-invariant algebraic curve $\Sigma_4$.)
3. **J. A. Cima, A. L. Matheson, and W. T. Ross (2006).** *The Cauchy Transform*, Mathematical Surveys and Monographs **125**, American Mathematical Society. (Cauchy–Clark moment pairing $\mathcal{C}_{\le M}[\delta_a](w) = \sum_{m=0}^M a^m w^m$ behind the pre-Archimedean formal construction of `N70`'s Bring resolvent.)
4. **J. M. Cornwall, D. N. Levin, and G. Tiktopoulos (1974); B. W. Lee, C. Quigg, and H. B. Thacker (1977).** *Phys. Rev. D* **10**, 1145; *Phys. Rev. D* **16**, 1519. (Goldstone equivalence theorem and custodial $V_0 \oplus V_1$ bidoublet decomposition.)
5. **C. Frohman and R. Gelca (2000).** "Skein modules and the noncommutative torus." *Transactions of the American Mathematical Society* **352**(10), 4877–4888. (Frohman–Gelca torus-knot winding $W_{\mathrm{FG}}(n) = q^n - q^{-n}$ entering `N5` and `N70`'s deck-dual product.)
6. **N. Furey and M. J. Hughes (2022).** "One generation of standard model Weyl representations as a single copy of $\mathbb{R} \otimes \mathbb{C} \otimes \mathbb{H} \otimes \mathbb{O}$." *Physics Letters B* **827**, 136959 (`arXiv:2210.10126`). (Quaternionic bidoublet formulation of a single electroweak Higgs doublet.)
7. **V. F. R. Jones (1987); N. Yu. Reshetikhin and V. G. Turaev (1990).** *Annals of Mathematics* **126**(2), 335–388; *Comm. Math. Phys.* **127**, 1–26. (Hecke / Temperley–Lieb Markov trace and Catalan invariant counts $C_k = \dim \mathrm{Hom}(\mathbf{1}, V^{\otimes 2k})$.)
8. **R. N. Mohapatra and G. Senjanović (1980).** "Neutrino mass and spontaneous parity nonconservation." *Physical Review Letters* **44**, 912. (Left–right bidoublet threshold running and $y_b/y_\tau$ top-Yukawa slope shifts.)
9. **P. Sikivie, L. Susskind, M. Voloshin, and V. Zakharov (1980).** "Isospin breaking in technicolor models." *Nuclear Physics B* **173**(2), 189–207. (Custodial $\mathrm{SU}(2)_V \subset \mathrm{SU}(2)_L \times \mathrm{SU}(2)_R$ symmetry on $\Phi = V_L \otimes V_R \cong V_0 \oplus V_1$.)
