# Standard Model Derivation-Gap Drain: Weinberg $\gamma\text{--}Z$ Rotation, $\nu\bar\nu Z$ Neutral Current, Tree-Level GIM, and $\Lambda^{\mathrm{even}}\mathbf{5}$ Trace Ratio $3/8$

- **Date:** `2026-12-16`
- **Epics:** `qou-4iop` (*Standard Model closure*), `qou-20sx` (*Weak-isospin grading*)
- **Beans addressed:** `qou-4b84`, `qou-cyna`, `qou-79ra`, `qou-zd6l` (algebraic trace ratio $3/8$, fundamental $\mathbf{5}$ trace $4/3$, and Higgs-VEV photon stabilizer)
- **Tracking issue:** `#15163`
- **Deliverables:**
  - `folio/quantum-observable-universe/lean/QOU/StandardModel/WeinbergRotationAndTreeLevelGIM.lean` (Stage `T2`, `[CommRing R]`, `0 sorry`, `0` custom axioms, `0 Matrix`, `0 Classical`, `0 [Field]`, `0 ℝ/ℂ`, `0` measured literals)
  - `computations/standard_model/sm_weinberg_gim_neutral_current_probe.py` (`95`-dps working / `85`-dps serialized `mpmath`, proton-pinned $q_0 = \text{q\_at}(95)$, `0` float64, `0` root-finders/quadratures/fits, `selected = "none"`)
  - `computations/standard_model/sm_weinberg_gim_neutral_current_probe.witness.json`

---

## 1. Machine-Checked Stage-`T2` Theorem Map (`WeinbergRotationAndTreeLevelGIM.lean`)

To stay strictly pre-fibre (`Stage T2` in `scripts/pre-transcription-audit.py`: `t4_hits = 0, t3_hits = 0`) with zero `Matrix` or post-transcription module tokens, Section 1 constructs basis-free `R`-linear endomorphisms `RLinearEnd R M` and two-sided invertible equivalences `RLinearEquiv R M` over generic `[CommRing R] [AddCommGroup M] [DistribMulAction R M]`.

| Bean | Declaration | Statement proved over generic `[CommRing R]` |
|---|---|---|
| `qou-4b84` | `weinbergCurrentEnd`, `weinbergCurrentEquiv` | Rotates cleared currents $(2 T_3, Y_W) \in R \times R$ into $(2 Q, 2 J_Z) = (2 T_3 + Y_W,\; c_W^2 (2 T_3) - s_W^2 Y_W)$, satisfies $2 J_Z = (2 T_3) - s_W^2 (2 Q)$ (`weinbergCurrentEnd_snd_eq_sub_sW2_twoQ`), exterior determinant $-(s_W^2 + c_W^2) = -1$ (`weinbergCurrentEnd_det_eq_neg_one`), and two-sided division-free inverse $(2 Q, 2 J_Z) \mapsto (s_W^2 (2 Q) + 2 J_Z,\; c_W^2 (2 Q) - 2 J_Z)$ whenever $s_W^2 + c_W^2 = 1$. |
| `qou-4b84` | `couplingWeinbergEnd`, `couplingWeinbergEquiv` | Unnormalized gauge-coupling rotation $(2 T_3, Y_W) \mapsto (2 T_3 + Y_W,\; g^2 (2 T_3) - g'^2 Y_W)$ with determinant $-(g^2 + g'^2)$ (`couplingWeinbergEnd_det`), promoted to `RLinearEquiv R (R × R)` whenever $u : R^\times$ witnesses $(u : R) = g^2 + g'^2$. |
| `qou-4b84`, `qou-zd6l` | `Q_annihilates_higgs_vacuum`, `mem_ker_twoQDoubletEnd_iff`, `JZ_higgs_vacuum_eigenvalue`, `JZ_higgs_vacuum_nonvanishing` | On the electroweak scalar doublet $(\phi^+, \phi^0) \in R \times R$ ($2 T_3 = (+1, -1)$, $Y_W = (+1, +1)$), $(0, v_0) \in \ker(2 Q)$ (`mem_ker_twoQDoubletEnd_iff`: $\phi \in \ker(2 Q) \leftrightarrow 2 \phi^+ = 0$) while $(2 J_Z)(0, v_0) = (0, -v_0)$ (i.e. $J_Z(0, v_0) = -\frac{1}{2} v_0$ independently of $\theta_W$), which is non-zero whenever $v_0 \neq 0$. |
| `qou-cyna` | `chiral_gellMann_nishijima_and_count_16`, `cleared2gV_gA_chiral_split`, `cleared6gV_gA_chiral_split` | Enumerates all 8 chiral multiplet sectors $(\nu_L, e_L, u_L, d_L, e_R, u_R, d_R, N_R)$ of $\Lambda^{\mathrm{even}}\mathbf{5} = \mathbf{1} \oplus \Lambda^2\mathbf{5} \oplus \bar{\mathbf{5}}$ ($\sum \dim = 16$, $6 Q = 3(2 T_3) + 6 Y$) and proves fraction-free chiral decomposition $6 g_V = 6 g_L + 6 g_R$, $6 g_A = 6 g_L - 6 g_R$, $6 g_V - 6 g_A = 2(6 g_R)$ across $(\nu, e, u, d, N_{\mathrm{sterile}})$. |
| `qou-cyna` | `neutrino_neutral_current_purely_left_handed`, `sterile_singlet_neutral_current_zero`, `georgiGlashow_tree_vector_couplings` | Proves $2 g_V(\nu) = 2 g_A(\nu) = 1$ ($6 g_V(\nu) = 6 g_A(\nu) = 3$) **for every $s_W^2 \in R$**, identical vanishing of right-handed $g_R(\nu) = 0$ ($g_V(\nu) - g_A(\nu) = 0$), complete decoupling $g_V = g_A = g_L = g_R = 0$ of the sterile singlet $\mathbf{1} = \Lambda^0\mathbf{5}$, and exact Georgi–Glashow tree evaluations at $8 s_W^2 = 3$ (including $6 g_V(u) = 0$). |
| `qou-79ra` | `tree_level_fcnc_absent_scalar`, `tree_level_fcnc_absent_Q_and_JZ` | Over arbitrary `[AddCommGroup G] [DistribMulAction R G] [SMulCommClass R R G]`, fixed-chirality neutral operators $2 Q = (2 T_3 + Y_W)\cdot \mathrm{id}_G$ and $2 J_Z = (c_W^2 (2 T_3) - s_W^2 Y_W)\cdot \mathrm{id}_G$ satisfy $U_f^{-1} \circ (2 Q) \circ U_f = 2 Q$ and $U_f^{-1} \circ (2 J_Z) \circ U_f = 2 J_Z$ for **every** generation equivalence $U_f : \mathrm{RLinearEquiv}\;R\;G$ (**exact zero tree-level FCNC for both $\gamma$ and $Z$**). |
| `qou-79ra` | `ckmEquiv`, `ckm_gim_unitarity`, `gim_mass_independent_cancellation`, `algebra_tree_fcnc_and_gim_cancellation`, `gen3_all_six_offDiagonal_fcnc_and_gim_zero` | Defines $V_{\mathrm{CKM}} := U_u^{-1} \circ U_d$, proves two-sided GIM unitarity $V_{\mathrm{CKM}}^{-1} \circ V_{\mathrm{CKM}} = \mathrm{id}_G = V_{\mathrm{CKM}} \circ V_{\mathrm{CKM}}^{-1}$, proves $V_{\mathrm{CKM}}^{-1} \circ (m_0 \cdot \mathrm{id}_G + \Delta M) \circ V_{\mathrm{CKM}} = m_0 \cdot \mathrm{id}_G + V_{\mathrm{CKM}}^{-1} \circ \Delta M \circ V_{\mathrm{CKM}}$ (plus its `[Ring E] [Algebra R E]` operator-unit twin), and proves all 6 off-diagonal transitions on `Gen3 R = R × R × R` vanish identically on $m_0 \cdot \mathrm{id}$. |
| `qou-zd6l` | `lambdaEven5_enumeration_complete_16`, `lambdaEven5_weinberg_trace_ratio_int`, `lambdaEven5_weinberg_trace_ratio_commRing`, `fund5_trace_four_thirds_and_lambdaEven5_bridge` | Explicit 16-state sum over $\Lambda^{\mathrm{even}}\mathbf{5} = \Lambda^0\mathbf{5} \oplus \Lambda^2\mathbf{5} \oplus \Lambda^4\mathbf{5}$ ($1 + 10 + 5 = 16$): $\sum (6 T_3)^2 = 72$ ($\mathrm{tr}(T_3^2) = 2$), $\sum (6 Q)^2 = 192$ ($\mathrm{tr}(Q^2) = 16/3$), $8 \sum (6 T_3)^2 = 3 \sum (6 Q)^2 = 576$ per generation for all $N_g \ge 1$ (and separately on $\Lambda^2\mathbf{5}$ and $\Lambda^4\mathbf{5}$), bridged by exact Dynkin factor $4$ to fundamental $\mathbf{5} = W \oplus V$ where $\sum_{\mathbf{5}} (3 Q)^2 = 12$ ($\mathrm{tr}_{\mathbf{5}}(Q^2) = 4/3$, `F8`) and $8 \sum_{\mathbf{5}} (6 T_3)^2 = 3 \sum_{\mathbf{5}} (6 Q)^2 = 144$. |

---

## 2. Measured `85-dps` Zero-Fit Probe Verification (`sm_weinberg_gim_neutral_current_probe.py`)

Evaluated at proton-pinned $q_0 = \text{q\_at}(95)$ (`WORK_DPS = 95`, `OUT_DPS = 85`, `selected = "none"` across all three derived Weinberg scales):

| Flavour $f$ | $2 T_{3L}$ | $6 Q$ | $2 g_A(f)$ (all scales) | $2 g_V(f)$ at UV $s_W^2 = 3/8$ | $2 g_V(f)$ at Plancherel $s_W^2(q_0) = 0.223474\dots$ | $2 g_V(f)$ at 1-loop RG $s_W^2(M_Z) = 0.218816\dots$ |
|---|---:|---:|---:|---:|---:|---:|
| $\nu$ | $+1$ | $0$ | $+1$ | `+1.000000000000000000` | `+1.000000000000000000` | `+1.000000000000000000` |
| $e$ | $-1$ | $-6$ | $-1$ | `+0.500000000000000000` | `-0.106103908791575875` | `-0.124735137447120685` |
| $u$ | $+1$ | $+4$ | $+1$ | `0.0` (exact zero) | `+0.404069272527717250` | `+0.416490091631413790` |
| $d$ | $-1$ | $-2$ | $-1$ | `-0.500000000000000000` | `-0.702034636263858625` | `-0.708245045815706895` |
| $N_{\mathrm{sterile}}$ | $0$ | $0$ | $0$ | `0.0` | `0.0` | `0.0` |

- **Skew-Cayley 3-generation GIM & FCNC checks (`17/17` assertions passing in `6 ms`):**
  - Exact rational $\mathrm{SO}(3, \mathbb{Q})$ and $q_0$-hierarchical skew-Cayley $U_u(q_0), U_d(q_0)$ (`U = (I - A)(I + A)^{-1}`) produce non-trivial off-diagonal CKM mixing ($\min_{i \neq j} |V_{\mathrm{CKM}, ij}| = 2.08116 \times 10^{-2}$) with two-sided unitarity residual $5.62 \times 10^{-96} \le 10^{-80}$.
  - Across all 8 chiral sectors of $\Lambda^{\mathrm{even}}\mathbf{5}$, off-diagonal tree-level FCNC entries of $U_f^T (6 Q) U_f$ and $U_f^T (6 J_Z) U_f$ vanish to working precision ($\le 2.44 \times 10^{-95}$).
  - Under $M_u^2 = m_0^2 I_3 + \mathrm{diag}(0, (q_0^2 - 1)^4, 1)$, the degenerate baseline $V_{\mathrm{CKM}}^T (m_0^2 I_3) V_{\mathrm{CKM}}$ has max off-diagonal entry $3.75 \times 10^{-94}$ (`0` in exact `Fraction` arithmetic), while the mass-split residual carries $\min_{i \neq j} |(V_{\mathrm{CKM}}^T \Delta M^2 V_{\mathrm{CKM}})_{ij}| = 1.80316 \times 10^{-3}$.

---

## 3. Scope Boundaries & Remaining Open Items

1. **Beans discharged algebraically:**
   - `qou-4b84` ($\gamma\text{--}Z$ Weinberg rotation operator & Higgs-VEV photon stabilizer): **discharged** over generic `[CommRing R]`.
   - `qou-cyna` (fermion vector/axial split & $\theta_W$-independent purely left-handed $\nu\bar\nu Z$ neutral current): **discharged** over generic `[CommRing R]`.
   - `qou-79ra` (universal tree-level FCNC absence & GIM mechanism): **discharged** over generic `[CommRing R]` for arbitrary generation modules, pre-fibre `R`-algebras, and `Gen3 R = R × R × R`.
2. **Remaining open categorical threads (kept open):**
   - `qou-zd6l` (*6-strand Hoefsmit projector automorphism half*): this drain discharges the $\Lambda^{\mathrm{even}}\mathbf{5}$ / fundamental-$\mathbf{5}$ Georgi–Glashow trace ratio $\sin^2\theta_W^{(0)} = 3/8$ (`576 = 576`, $\mathrm{tr}_{\mathbf{5}}(Q^2) = 4/3$) and the Higgs-doublet photon stabilizer $\ker(2 Q)$, whereas the 6-strand $H_6(q_0)$ Hoefsmit projector-automorphism derivation linking the exterior trace directly to the $O(h_0^2)$ Plancherel splitting (avoiding the naive order-zero $\cot\theta_W = q_0^{-4}$ pure-pattern value $0.69735$) remains open.
   - `qou-faa1` (*braided 3-strand word realization of the $f\bar{f}Z$ vertex*): awaits the owner's Yukawa and braided covariant-derivative thread before wiring a 3-strand braid word directly into `cleared6gV` / `cleared6gA`.
