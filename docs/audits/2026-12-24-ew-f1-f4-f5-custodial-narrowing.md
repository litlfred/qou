# Custodial $\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R$ Bidoublet Narrowing of Open Electroweak Free Factors `F1`, `F4`, and `F5` (2026-12-24)

**Status:** Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` Lean theorem module + 85-dps certified `python-flint` (`arb`) & SymPy witness. **Zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`). Continues PR `#18917` (`ElectroweakVevCustodialClosure.lean`, Gap #10) by unifying open free factors **`F1`**, **`F4`**, and **`F5`** (`folio/quantum-observable-universe/introduction/intro-named-choices.md`) through the custodial Higgs bidoublet $\Phi = V_L \otimes V_R \cong V_0 \oplus V_1$ under unbroken $\mathrm{SU}(2)_V \subset \mathrm{SU}(2)_L \times \mathrm{SU}(2)_R$.

---

## 1. Master Custodial Unification Identity (`master_f1_f4_f5_custodial_unification`)

Over every commutative ring $R$ with reciprocal units $q \cdot q^{-1} = 1$, $h = q - q^{-1}$, $[2]_q = q + q^{-1}$, $[3]_q = q^2 + 1 + q^{-2}$, and custodial bidoublet quantum dimension $t_F = \dim_q(\Phi) = [2]_q^2 = 1 + [3]_q = 4 + h^2$:
$$
  4\,N_v^{\mathrm{tree}}(q) \;=\; \bigl(\underbrace{t_F(q)}_{F5:\;[2]_q^2} + [2]_q h\bigr)\,[4]_q[6]_q[8]_q \;=\; \bigl(1 + \underbrace{[3]_q}_{F4:\;3\mu_{V_1}} + [2]_q h\bigr)\,[4]_q[6]_q[8]_q.
$$
All three open electroweak factors (`F1`, `F4`, `F5`) live inside the representation algebra of the single 4-dimensional custodial Higgs bidoublet $\Phi = V_L \otimes V_R = V_0 \oplus V_1$.

---

## 2. `F4` — Custodial Goldstone-Triplet Origin of `V_1` (`m_H = [3]_q v / 6`) & Zero-Fit 1-Loop Radiative `m_H`

### 2.1 Representation-theoretic narrowing of the channel premise
`HiggsPrefactorDecomposition.lean` (audit `docs/audits/2026-12-13-higgs-prefactor-and-ew-tree-structure.md`) decomposed `6 m_H = [3]_q v` into the N18 arithmetic mean $\mu_{V_1} = [3]_q / 3$ on the spin-1 module $V_1$ times the classical point $2 m_H = v$ ($\lambda_0 = 1/8$), flagging the spin-1 channel $V_1$ as mismatched against a bare spin-$1/2$ Higgs doublet $V_L$.

Under Standard Model custodial symmetry $\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R \to \mathrm{SU}(2)_V$ (Sikivie–Susskind–Voloshin–Zakharov 1980, *Nucl. Phys. B* **173**, 189; Furey–Hughes 2022, arXiv:2210.10126 §3), the Higgs bidoublet decomposes as $\Phi = V_L \otimes V_R = V_0 \oplus V_1$:
- $V_0$ ($\dim = 1$, $\mu_{V_0} = 1$) is the CP-even radial singlet $h$;
- $V_1$ ($\dim = 3$, $3\mu_{V_1} = [3]_q = 3 + h^2$) is the **custodial Goldstone triplet** $\vec{\pi} = (\pi^1, \pi^2, \pi^3)$ eaten by $W^\pm, Z$.

By the **Goldstone Equivalence Theorem** (Cornwall–Levin–Tiktopoulos 1974, *Phys. Rev. D* **10**, 1145; Lee–Quigg–Thacker 1977, *Phys. Rev. D* **16**, 1519; Chanowitz–Gaillard 1985, *Nucl. Phys. B* **261**, 379), the Higgs quartic self-coupling $\lambda$ is directly the longitudinal Goldstone scattering amplitude on $V_1$, NOT a doublet amplitude on $V_L$. Over `[CommRing R]` (`custodial_bidoublet_mean_split`, `four_q3_sub_three_q2_sq`, `custodial_channel_means_strict_order`):
- $4 \mu_\Phi = 1 + 3 \mu_{V_1}$ and $4 [3]_q - 3 [2]_q^2 = h^2 > 0$;
- Strictly ordered custodial channel hierarchy for $q > 1$: $\mu_{V_0} < \mu_{V_L} < \mu_\Phi < \mu_{V_1}$;
- Classical $O(4)$ point: $m_H^2 = v^2 / \dim_{\mathbb{R}} \Phi = v^2/4 \iff \lambda_0 = 1/(2\dim_{\mathbb{R}} \Phi) = 1/8$, yielding $72 \lambda_{\mathrm{Pl}} = [3]_q^2 = 9 + 6 h^2 + h^4$ (`CustodialGoldstoneQuarticPremise`, `custodialGoldstone_discharges_f4`).

### 2.2 Exact 85-dps `m_H` comparison (proton pin `q_at(105)`, custodial `v_weak = 246.2196436 GeV`, PDG 2024 `125.20 ± 0.11 GeV`, `selected = "none"`)

| Channel / Zero-Fit 1-Loop Arm | Formula | $m_H$ (GeV) | Rel. Err. | Pull vs PDG |
|---|---|---:|---:|---:|
| Singlet $V_0$ (tree) | $\tfrac{1}{2} v$ | `123.1098` | `-1.669%` | `-19.00 σ` |
| Doublet $V_L$ (tree) | $\tfrac{[2]_q}{4} v$ | `123.7806` | `-1.134%` | `-12.90 σ` |
| Bidoublet $\Phi = V_L \otimes V_R$ (tree) | $\tfrac{[2]_q^2}{8} v$ | `124.4550` | `-0.595%` | `-6.77 σ` |
| **Goldstone triplet $V_1$ (tree, `F4`)** | **$\tfrac{[3]_q}{6} v$** | **`124.9034`** | **`-0.237%`** | **`-2.70 σ`** |
| **Zero-fit Bring–Goldstone 1-loop (`selected = "none"`)** | $m_H^{(0)}\bigl(1 + \tfrac{\mu_{V_1} - 1}{2\pi}\bigr) = m_H^{(0)}\bigl(1 + \tfrac{h_0^2}{6\pi}\bigr)$ | **`125.1930`** | **`-0.0056%`** | **`-0.064 σ`** (`42.3×` collapse) |
| Zero-fit Bring–Goldstone square-root (`selected = "none"`) | $m_H^{(0)}\sqrt{1 + \tfrac{h_0^2}{3\pi}}$ | `125.1927` | `-0.0059%` | `-0.067 σ` |
| Zero-fit EM Schwinger 1-loop (`selected = "none"`) | $m_H^{(0)}\bigl(1 + \tfrac{\alpha_{\mathrm{EM}}}{\pi}\bigr)$ | `125.1935` | `-0.0052%` | `-0.059 σ` |

*Transparency note:* The Degrassi–Buttazzo SM MS-bar-to-pole 1-loop / 2-loop benchmarks (`125.59` / `125.39` / `125.13 GeV`, `higgs_quartic_plancherel_rg_probe.py`) and the zero-fit QOU Bring–Goldstone excess $1 + (\mu_{V_1} - 1)/(2\pi) = 1 + h_0^2/(6\pi)$ (`f4_bring_goldstone_excess_cleared`) are reported side-by-side with `selected = "none"`; deriving the exact loop prefactor from the QOU effective action remains open.

---

## 3. `F5` — Complete 5-Partition Classification of 4D `Rep(U_q(sl_2))` & Separation of `c ∈ {0, 1, 5/2}`

In `docs/audits/2026-12-13-weinberg-period-family-reduction.md`, three finite-limit candidates for the Georgi–Quinn–Weinberg (1974) running period $t = \ln(M_U/M_Z)/(2\pi) = 4 + c h^2 + O(h^4)$ remained unselected: $t_G = 4$ ($c = 0$), $t_F = [2]_q^2 = 4 + h^2$ ($c = 1$), and $t_Q = [4]_q$ ($c = 5/2$).

Enumerating **all five partitions of $4$** in $\mathrm{Rep}(U_q(\mathfrak{sl}_2))$ (`five_partitions_of_four_strict_order`, `f5_squared_period_h2_coefficients`, `f5_q4_exceeds_five_halves_linear`, `f5_bosonic_so3_filter_classification`):

| Partition of 4 | $U_q(\mathfrak{sl}_2)$ Rep | $\dim_q$ | Custodial $\mathrm{SO}(3)_V$ $(-1)^{2j}$ | $O(h^2)$ coeff $c$ | $t(q_0)$ | $\sin^2\theta_W(A_{\mathrm{PDG}})$ | Pull vs PDG `0.23122(4)` |
|---|---|---|---|---:|---:|---:|---:|
| `(1,1,1,1)` | $V_0^{\oplus 4}$ | $4$ ($t_G$) | **Bosonic (`+1`)**, trivial | `0` | `4.000000` | `0.233019` | `+44.96 σ` |
| `(2,1,1)` | $V_{1/2} \oplus V_0^{\oplus 2}$ | $2 + [2]_q$ | Fermionic (`-1`) | `1/4` | `4.010897` | `0.232632` | `+35.29 σ` |
| `(2,2)` | $V_{1/2}^{\oplus 2}$ | $2[2]_q$ | Fermionic (`-1`) | `1/2` | `4.021794` | `0.232245` | `+25.62 σ` |
| **`(3,1)`** | **$V_0 \oplus V_1 \cong \Phi$** | **$[2]_q^2 = 4 + h^2$ ($t_F$)** | **Bosonic (`+1`), UNIQUE non-trivial** | **`1`** | **`4.043706`** | **`0.231467`** (`0.23117` mesonic) | **`+6.18 σ`** (**`-1.25 σ`** mesonic) |
| `(4)` | $V_{3/2}$ ($\cong S^{(2,1,1,1)}$) | $[4]_q$ ($t_Q$) | Fermionic (`-1`), irreducible | `5/2` | `4.109682` | `0.229125` | `-52.37 σ` |

Key proved theorems:
1. **Strict ordering of all 5 partitions (`five_partitions_of_four_strict_order`):** $4 < 2 + [2]_q < 2[2]_q < [2]_q^2 < [4]_q$ whenever $[2]_q > 2$.
2. **Division-free $c \in \{0, 1, 5/2\}$ certificate (`f5_squared_period_h2_coefficients`, `f5_q4_exceeds_five_halves_linear`):** $t_G^2 = 16$, $t_F^2 = 16 + 8 h^2 + h^4$, $t_Q^2 = 16 + 20 h^2 + 8 h^4 + h^6$, and $4 [4]_q^2 - (8 + 5 h^2)^2 = h^4(7 + 4 h^2) > 0$.
3. **Sharp separation (`f5_bosonic_so3_filter_classification`, `custodialBosonicWeinberg_selects_tF`):**
   - Requiring **irreducibility** ($H_5(q)$ Specht hook $S^{(2,1,1,1)}$ or $V_{3/2}$) selects $c = 5/2$ ($t_Q = [4]_q$), which is fermionic under $(-1)_V$ and misses PDG by `-52.4 σ` (`8.5×` worse than $t_F$).
   - Requiring **non-trivial custodial $\mathrm{SO}(3)_V$ bosonic admissibility** (`isCustodialBosonic4D = true`, $p \neq (1,1,1,1)$) uniquely selects **`c = 1` (`t_F = [2]_q^2 = dim_q(Φ)`)**, which is `7.28×` closer to PDG than $t_G$ and `8.47×` closer than $t_Q$ at $A_{\mathrm{PDG}} = 127.951$, and `-1.25 σ` (`0.022%`) on the QOU mesonic arm!

---

## 4. `F1` — Bar-Even/Odd Custodial Decomposition & Weyl Index `[W(C_4) : W(D_4)] = 2`

Over `[CommRing R]` (`f1_prefactor_hecke_symmetriser`, `f1_bar_even_odd_decomposition`, `f1_bar_conjugate_identities`, `f1_classical_limit_wd4_wc4`, `f1_exponent_ladder_strict_mono`):
- $q [2]_q = 1 + q^2$ is the exact eigenvalue of the Hecke $q$-symmetriser $1 + q\sigma$ on $\mathrm{Sym}^2 V = V_1$.
- $N_v^{\mathrm{tree}}(q) = \underbrace{\mu_\Phi [4]_q[6]_q[8]_q}_{237.417373\;(90.583\%)} + \underbrace{\tfrac{[2]_q h}{4}[4]_q[6]_q[8]_q}_{+24.682791\;(+9.417\%)}$ splits cleanly into its bar-even custodial-bidoublet average and its bar-odd chiral shift.
- $(2 N_v^{\mathrm{tree}}(q))(2 N_v^{\mathrm{tree}}(q^{-1})) = \mathrm{sp8Product}(q)^2$ and $N_v^{\mathrm{tree}}(q) = q^2 N_v^{\mathrm{tree}}(q^{-1})$ (the full-twist eigenvalue $\theta_{\mathrm{sym}} = q^2$).
- Classical limit: $N_v^{\mathrm{tree}}(1) = 192 = |W(D_4)|$ and $2 N_v^{\mathrm{tree}}(1) = 384 = |W(C_4)|$ (Bott 1954; Solomon 1966), identifying the factor $1/2$ as the exact Weyl subgroup index $[W(C_4) : W(D_4)] = 2$.
- Strict monotonicity $N_v^{(k)}(q) < N_v^{(k+1)}(q)$ isolates $k = 1$ cleanly from $k = 0$ (`236.131`, `-10.02%`) and $k = 2$ (`290.926`, `+10.86%`).

---

## 5. Verification & Reproducibility

- **Lean compile:** `LEAN_NUM_THREADS=1 nice -n 15 scripts/lean-direct-cone.sh -j 1 QOU.StandardModel.ElectroweakF1F4F5CustodialBridge` (0 errors, 0 warnings, 0 `sorry`).
- **85-dps certified witness:** `python3 -u computations/standard_model/electroweak_f1_f4_f5_custodial_bridge_probe.py` → `computations/standard_model/electroweak-f1-f4-f5-custodial-bridge.witness.json` (27/27 assertions `allPassed: true`, `python-flint` `arb` 100-dps compute / 85-dps output + SymPy exact 0 defects).
