# Fine-Structure Constant ($\alpha_{\mathrm{EM}}$) Derivation — Phase 6 Synthesis: Monopole Quantization / $S$-Duality, Reidemeister–Alexander Torsion, the $+\frac{2}{3\pi}$ Residual, and the $\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)$ Clebsch–Gordan Bridge

Date: 2027-01-02. Branch: `claude/fsc-phase6-torsion-monopole-cs-2027-01-02`. Work item: `qou-vwl3`.
Pre-registration committed BEFORE evaluation: [`docs/audits/2027-01-02-fsc-phase6-preregistration.md`](2027-01-02-fsc-phase6-preregistration.md) (commit `225ad93e631`).
Reproducible pure-exact script: [`docs/audits/scripts/fsc_phase6_torsion_monopole_cs_audit.py`](scripts/fsc_phase6_torsion_monopole_cs_audit.py) (pure `sympy` / `fractions.Fraction`; zero `float64`, zero `mpmath`, zero `mp.dps`; verified exit 0).

---

## 1. Executive Verdict

Phase 6 exhausts the remaining non-action topological mechanisms capable of fixing a dimensionless coupling without a free linear constant $f_0$ (Dirac–Schwinger–Zwanziger monopole quantization / $S$-duality and Reidemeister–Alexander–Milnor torsion), audits the $+\frac{2}{3\pi}$ subleading shift and `-4.26 ppm` residual, and proves an exact $\mathrm{SU}_q(2)$ Clebsch–Gordan unification for $\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)$:

| Test | Positive Structure Verified | Proved Obstruction / Remaining Gap | Verdict |
| :--- | :--- | :--- | :---: |
| **6A — Monopole Quantization & $S$-Duality ($\alpha_e\alpha_g = n^2/4$)** | Dimensionless product $\alpha_e\alpha_g = 1/4$ eliminates one of $(e, g)$ with zero free $f_0$. | Under $\mathcal{L} = -\frac{K}{4}F^2$, $R_{ge} := \alpha_g/\alpha_e = 4\pi^2 K^2$ — **fixing $R_{ge}$ is algebraically identical to fixing $K^2 \propto f_0^2$**. Reaching `137.036` requires $R_{ge}^* = 4694.72$ ($q_0^{2k}$ with $2k = 81.025$); all 13 canonical QOU primal/dual asymmetries (`S1–S5`) give $1/\alpha_e \in [2.00, 34.00]$, missing CODATA by **$-75.2\%$ to $-98.5\%$**. | **NO-GO PROVED** |
| **6B — Reidemeister / Alexander / Milnor Torsion on $T(2,9)$, $T(3,5)$, $4_1$, $A_n$** | Exact symbolic identity at Burau sign $t = -q^2$: $\Delta_{T(2,9)}(-q^2) = [9]_q$ (exact!). | $\Delta_{T(3,5)}(-q^2) = q^8 + q^6 - q^2 - 1 - q^{-2} + q^{-6} + q^{-8}$ (`1` at $q=1$, `2.0994` at $q_0$) is **NOT $[10]_q$**! All 12 canonical Alexander / Milnor / Bring-chain torsion evaluations (`Delta_T29*Delta_T35`, `tau_Milnor`, `tau(A_9)/tau(A_8)`, `tau(A_8)*tau(A_9) = q^{17}[9][10]`) miss `137.036` by **$-66.3\%$ to $+430.1\%$**. | **NO-GO PROVED** |
| **6C — Deep Audit of $+\frac{2}{3\pi}$ & `-4.26 ppm` Residual** | `em-coupling-bring-zero-mode.md` already uses $+\frac{2}{3\pi} = b_1/\mathrm{Area} = 8/(12\pi)$ (`137.035415`, `-4.26 ppm`), and $\frac{1}{2\pi}\sum_{V\oplus W^*} Q^2 = \frac{2}{3\pi}$ matches on the generating `SU(5)` 5-plet. | Physical 1-generation $\mathcal{G}$ gives $\frac{8}{3\pi}$ ($4\times$ larger), QED Dirac $\frac{2}{3\pi}\sum_{\text{Dirac}} Q^2$ gives $\frac{16}{9\pi}$ ($8/3\times$), and 3 generations $\mathcal{M}$ give $\frac{8}{\pi}$ ($12\times$). `QOU/Electromagnetism/ZeroModeReadingFree.lean` already proves `b_1/Area` is 1 of 6 free zero-mode readings, and `FormCTwoLoopIndependence` proves $c_2$ free; remaining `+0.0005837` gap matches Form B's selected $\alpha H(1-h^2\alpha)$ (`-0.365 ppb`), not $\alpha/(2\pi)$ (`+4215 ppb`) or $1/(2\pi^2)$ (`+365,430 ppb`). | **REDUCED TO ALREADY-FORMALIZED OPEN READING (`ZeroModeReadingFree`)** |
| **6D — Exact $\mathrm{SU}_q(2)$ Clebsch–Gordan & Subfactor Audit of $\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)$** | **New exact categorical theorem** (verified over $\mathbb{Z}[x,x^{-1}]$ for all $N = 1\dots 12$): $(\mathrm{Sym}^{N-1} V)^* \otimes \mathrm{Sym}^N V \cong \bigoplus_{k=1}^N \mathrm{Sym}^{2k-1} V \implies \dim_q(\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)) = [9]_q[10]_q = \sum_{k=1}^9 [2k]_q$. Categorically explains `qou-sw31`'s Hopf-link sum as the 9 half-integer-spin irreps $j = \frac{1}{2} \dots \frac{17}{2}$ without any Verlinde cutoff! | Neither $\mathrm{SU}_q(2)$ Clebsch–Gordan nor Jones/Pimsner–Popa subfactor indices ($[M_1:M_0] = [2]_{q_0}^2 = 4.0437$, bimodule index $d^2 = 15{,}194.64$) fixes $N = 9$ or bridges a weak-strand bimodule statistical dimension to $1/\alpha_{\mathrm{EM}}$. | **REDUCED TO 1 EXACT GAP** (why $N=9$ & why $\alpha_{\mathrm{EM}} = q^{-1}/d$) |

---

## 2. Test 6A — Monopole Quantization & $S$-Duality (NO-GO PROVED)

### 2.1 Exact Modulus-Equivalence Obstruction (6A-i)
In natural units ($\hbar = c = 1$) with Maxwell kinetic term $\mathcal{L} = -\frac{K}{4} F_{\mu\nu} F^{\mu\nu}$, $\alpha_e = \frac{1}{4\pi K}$. Imposing minimal Dirac–Schwinger–Zwanziger quantization $\alpha_e \alpha_g = \frac{1}{4}$ ($n = 1$) yields $\alpha_g = \frac{1}{4\alpha_e} = \pi K$, so the electric–magnetic coupling ratio is identically
$$
  R_{ge} \;:=\; \frac{\alpha_g}{\alpha_e} \;=\; 4\pi^2 K^2 \;\propto\; f_0^2.
$$
Thus Dirac quantization eliminates one of $(e, g)$ while leaving the **exact same free action-layer modulus $K$ ($f_0$)** disguised as $\sqrt{R_{ge}}/(2\pi)$.

### 2.2 Canonical QOU Electric–Magnetic Asymmetry Ratios (6A-ii)
At $n = 1$, $1/\alpha_e = 2\sqrt{R_{ge}}$, so matching CODATA `137.035999` requires $R_{ge}^* = 4694.71627$ (corresponding to $q_0^{2k}$ with $2k = 81.0249$, i.e., $k \approx 40.5$!). All 13 pre-registered QOU asymmetries miss by $75\%$ to $98.5\%$:

| Candidate Asymmetry $R_{ge} = \alpha_g / \alpha_e$ | Predicted $1/\alpha_e = 2\sqrt{R_{ge}}$ | Error vs CODATA (`137.036`) |
| :--- | :---: | :---: |
| `S1`: Symmetric $S$-duality ($R_{ge} = 1$, $\tau = \mathrm{i}$) | `2.00000` | `-98.54%` |
| `S2a–S2e`: Aether duality $R_{ge} = q_0^{2k}$ ($k = 1, 2, 4, 8, 9$) | `2.220` – `5.115` | `-98.38%` to `-96.27%` |
| `S3a–S3b`: Bring $A_4/A_4^*$ covolume ($R_{ge} = 5, 25$) | `4.472`, `10.000` | `-96.74%`, `-92.70%` |
| `S4a–S4c`: Torus-knot crossing/linking ($18/15$, $17$, $17^2 = 289$) | `2.191`, `8.246`, `34.000` | `-98.40%` to `-75.19%` |
| `S5a–S5b`: $W/V$ quantum-dim ratio ($[3]/[2]$, $[3]^2/[2]^2$) | `2.461`, `3.027` | `-98.20%`, `-97.79%` |

---

## 3. Test 6B — Reidemeister / Alexander / Milnor Torsion (NO-GO PROVED)

Exact balanced Alexander polynomials ($\Delta_K(1) = 1$, palindromic in $t \leftrightarrow t^{-1}$):
- $\Delta_{T(2,9)}(t) = t^4 - t^3 + t^2 - t + 1 - t^{-1} + t^{-2} - t^{-3} + t^{-4}$,
- $\Delta_{T(3,5)}(t) = t^4 - t^3 + t - 1 + t^{-1} - t^{-3} + t^{-4}$,
- $\Delta_{4_1}(t) = -t + 3 - t^{-1}$.

**Sharp symbolic finding at the Burau/Seifert sign $t = -q^2$:**
- $\Delta_{T(2,9)}(-q^2) = [9]_q$ **EXACTLY** (at $q=1$: `9`),
- **BUT** $\Delta_{T(3,5)}(-q^2) = q^8 + q^6 - q^2 - 1 - q^{-2} + q^{-6} + q^{-8}$ (`1` at $q=1$, `2.09937` at $q_0$) is **NOT $[10]_q$**! (And at $t = +q^2$, both equal `1` at $q=1$.)

| Torsion / Alexander Combination | Exact Value at $q_0$ | Error vs CODATA (`137.036`) |
| :--- | :---: | :---: |
| $\Delta_{T(2,9)}(-q_0^2) = [9]_{q_0}$ | `10.3635` | `-92.44%` |
| $\Delta_{T(3,5)}(-q_0^2)$ | `2.0994` | `-98.47%` |
| $\Delta_{T(2,9)}(-q_0^2)\,\Delta_{T(3,5)}(-q_0^2)$ | `21.7569` | `-84.12%` |
| $\Delta_{T(2,9)}(+q_0^2)\,\Delta_{T(3,5)}(+q_0^2)$ | `2.0191` | `-98.53%` |
| $\kappa_{\mathrm{Seifert}}(q_0) = q_0^8 / (\Delta_{T(2,9)}(q_0)\Delta_{T(3,5)}(q_0))$ | `1.9052` | `-98.61%` |
| $\tau_{\mathrm{Milnor}}(T(2,9); q_0^2) = \Delta_{T(2,9)}(q_0^2)/h_0$ | `7.0138` | `-94.88%` |
| $\tau_{\mathrm{Milnor}}(T(3,5); q_0^2) = \Delta_{T(3,5)}(q_0^2)/h_0$ | `6.5865` | `-95.19%` |
| $\tau_{\mathrm{Milnor}}(4_1; q_0^2) = \Delta_{4_1}(q_0^2)/h_0$ | `4.5742` | `-96.66%` |
| $\tau_{\mathrm{Milnor}}(T(2,9); q_0^2)\,\tau_{\mathrm{Milnor}}(T(3,5); q_0^2)$ | `46.1965` | `-66.29%` |
| Bring chain torsion ratio $\tau(A_9)/\tau(A_8) = q_0[10]_{q_0}/[9]_{q_0}$ | `1.2739` | `-99.07%` |
| Bring chain torsion product $\tau(A_8)\tau(A_9) = q_0^{17}[9]_{q_0}[10]_{q_0}$ | `726.4293` | `+430.1%` |

---

## 4. Test 6C — Deep Audit of $+\frac{2}{3\pi}$ and the `-4.26 ppm` Residual

1. **Corpus status:** [`em-coupling-bring-zero-mode.md`](../../folio/meqou-empirics/predicted-spectra/em-coupling-bring-zero-mode.md) (`def:em-coupling-bring-zero-mode`) already introduces $+\frac{2}{3\pi} = \frac{2g}{4\pi(g-1)} = \frac{b_1(\Sigma_4)}{\mathrm{Area}(\Sigma_4)}$ (`137.035415444`, `-4.26 ppm`), and `QOU/Electromagnetism/ZeroModeReadingFree.lean` already proves `zero_mode_reading_free` (it is one of 6 canonical zero-mode counts on Bring's surface, none forced by the tree formula).
2. **Charge-sum check ($\frac{1}{2\pi}\sum Q^2$ across QOU representations):**
   - Generating `SU(5)` 5-plet $V \oplus W^*$ ($Q = (1, 0, -\frac{1}{3}, -\frac{1}{3}, -\frac{1}{3})$): $\sum Q^2 = \frac{4}{3} \implies \frac{1}{2\pi}\sum Q^2 = \mathbf{\frac{2}{3\pi}} = 0.2122066$.
   - Physical 1 Weyl generation $\mathcal{G} = \Lambda^{\mathrm{even}}(W_x \oplus V_y)$ (16 states): $\sum Q^2 = \frac{16}{3} \implies \frac{1}{2\pi}\sum Q^2 = \frac{8}{3\pi} = 0.8488264$ ($4\times$ larger).
   - Standard 1-loop QED Dirac coefficient $\frac{2}{3\pi}\sum_{\text{Dirac}} Q^2$ (1 generation, $\sum_{\text{Dirac}} Q^2 = \frac{8}{3}$): $\frac{16}{9\pi} = 0.5658842$ ($8/3\times$ larger).
   - Three generations $\mathcal{M} = \mathcal{G}^{\oplus 3}$ (48 states): $\sum Q^2 = 16 \implies \frac{1}{2\pi}\sum Q^2 = \frac{8}{\pi} = 2.546479$ ($12\times$ larger).
   No parity-anomaly / boundary Chern–Simons axiom in the corpus singles out the generating 5-plet $V \oplus W^*$ over $\mathcal{G}$ or $\mathcal{M}$.
3. **Exact comparison of the remaining `-4.26 ppm` gap ($\Delta_2 = +0.0005837326$):**

| Benchmark Scale | Value | Final Error vs CODATA (`137.035999177`) |
| :--- | :---: | :---: |
| $\alpha / (4\pi)$ (pre-$q$ Schwinger scale) | `0.000580705` | `-22.10 ppb` |
| $\alpha [2]_{q_0} / (8\pi)$ (Form B $\alpha H$) | `0.000583869` | `+0.994 ppb` |
| $\alpha H(1 - h_0^2 \alpha)$ (Full Form B, *Selected*) | `0.000583683` | `-0.365 ppb` |
| $\alpha / (2\pi)$ (Schwinger $g-2$) | `0.001161410` | `+4215.5 ppb` |
| $\alpha^2 / \pi^2$ (2-loop QED scale) | `5.39549e-6` | `-4220.3 ppb` |
| $1 / (2\pi^2)$ ($1/\mathrm{Vol}(S^3)$) | `0.05066059` | `+365,430 ppb` |

---

## 5. Test 6D — Exact $\mathrm{SU}_q(2)$ Clebsch–Gordan & Subfactor Audit of $\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)$

### 5.1 Brand-New Exact Categorical Unification Theorem (6D-i)
Verified symbolically in $\mathbb{Z}[x, x^{-1}]$ for all $N = 1, \dots, 12$ via $U_q(\mathfrak{sl}_2)$ characters $\chi_m(x) = \sum_{j=0}^m x^{m-2j}$:
$$
  (\mathrm{Sym}^{N-1} V)^* \otimes \mathrm{Sym}^N V \;\cong\; \bigoplus_{k=1}^{N} \mathrm{Sym}^{2k-1} V
  \qquad\Longrightarrow\qquad
  \dim_q\!\bigl(\mathrm{Hom}(\mathrm{Sym}^{N-1} V, \mathrm{Sym}^N V)\bigr) \;=\; [N]_q[N+1]_q \;=\; \sum_{k=1}^{N} [2k]_q.
$$
At $N = 9$, this **categorically unifies** `qou-sw31`'s Hopf-link sum $\sum_{k=1}^9 [2k]_q = [9]_q[10]_q$ (`#23030`) with Phase 5B-ii's unique bimodule $\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)$: the 9 terms $[2]_q, [4]_q, \dots, [18]_q$ are literally the 9 half-integer-spin irreps $j = \frac{1}{2}, \frac{3}{2}, \dots, \frac{17}{2}$ in the exact $\mathrm{SU}_q(2)$ Clebsch–Gordan decomposition — requiring **zero** Hopf-link or Verlinde cutoff once $N = 9$ is specified!

### 5.2 Degenerate $6j$-Orthogonality Dual & Exact Diagnosis of the "Factor-of-Two" Gap (`qou-sw31` Sync)
1. **Degenerate $6j$-orthogonality dual:** For $j_1 = \frac{N-1}{2}$, $j_2 = \frac{N}{2}$, and every admissible $j_3 \in \{\frac{1}{2}, \frac{3}{2}, \dots, \frac{2N-1}{2}\}$ in the triangle $(j_1, j_2, j_3)$, the degenerate $6j$ symbol with one empty edge ($j = 0$) satisfies
   $$
     \left\{\begin{matrix} j_1 & j_2 & j_3 \\ j_2 & j_1 & 0 \end{matrix}\right\}_q^2 \;=\; \frac{1}{[2j_1+1]_q\,[2j_2+1]_q} \;=\; \frac{1}{[N]_q\,[N+1]_q}, \qquad
     \sum_{k=1}^{N} [2k]_q \left\{\begin{matrix} j_1 & j_2 & k-\tfrac{1}{2} \\ j_2 & j_1 & 0 \end{matrix}\right\}_q^2 \;=\; 1
   $$
   (for $j_1 = 4, j_2 = 9/2$, this is literally $1/([9]_q[10]_q)$, dual to 6D-i!).
2. **Exact algebraic diagnosis of `qou-sw31`'s "factor-of-two" gap on the 9 steps $\{-4, -3, -2, -1, 0, 1, 2, 3, 4\}$:** Taking $V$ ($\mathrm{Sym}^1$, doubled weights $2m \in \{-1,+1\}$) and $W$ ($\mathrm{Sym}^2$, doubled weights $2m \in \{-2, 0, +2\}$), the 9 pairwise differences $d \in \{-4, \dots, +4\}$ are already doubled ($d = 2\Delta m$ with $\Delta m \in \{-2, -\tfrac{3}{2}, \dots, +2\}$), so their character is
   $$
     \sum_{k=-4}^{4} q^k \;=\; [5]_q + [4]_q \;=\; [9]_{\sqrt{q}} \;\; (\text{`9.3301` at } q_0) \quad\neq\quad [9]_q \;=\; \sum_{k=-4}^{4} q^{2k} \;\; (\text{`10.3635` at } q_0),
   $$
   the exact same $\sqrt{q}$ (step $q$) vs $q$ (step $q^2$) obstruction uncovered in Phase 4b for $\dim_q(\mathcal{G}\setminus\{\nu_R\}) = [3]_{\sqrt{q}}[5]_{\sqrt{q}} \neq [3]_q[5]_q$! Reaching $[9]_q$ requires $j_1 = 4$ (8 strands of $V$, $2m \in \{-8, -6, \dots, +8\}$). Furthermore, in **S0**, $W$ is an $SU(2)_V$ singlet (weak weight $0$) and uniform in hypercharge ($Y = -2m$), so $\{-2, 0, +2\}$ is the principal $\mathfrak{sl}_2 \subset \mathfrak{sl}_3$ Cartan, not a shared gauge generator with $V$.

### 5.3 Jones / Pimsner–Popa Indices & Remaining Gap (6D-ii)
At $q_0$:
- Jones–Wenzl basic inclusion index: $[M_1 : M_0] = [2]_{q_0}^2 = 4.043706$;
- Bimodule statistical dimension: $d(\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)) = [9]_{q_0}[10]_{q_0} = 123.266531$ ($q_0 d = 136.823209$);
- Bimodule Jones index: $d^2 = ([9]_{q_0}[10]_{q_0})^2 = 15{,}194.6375$.

**Verdict (REDUCED TO 1 EXACT GAP):** While $(\mathrm{Sym}^8 V)^* \otimes \mathrm{Sym}^9 V \cong \bigoplus_{k=1}^9 \mathrm{Sym}^{2k-1} V$ is the cleanest categorical explanation yet for the algebraic coincidence $\sum_{k=1}^9 [2k]_q = [9]_q[10]_q$ (and ready as Theorem #7 in our Lean 4 blueprint once a Lean slot opens!), neither Clebsch–Gordan nor Pimsner–Popa index theory forces $N = 9$ or bridges a weak-strand bimodule dimension to $1/\alpha_{\mathrm{EM}}$.
