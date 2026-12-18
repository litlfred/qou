# Wave-3 Standard Model Operator & Vertex Derivation-Gap Drain (`qou-faa1`, `qou-cedi`, `qou-cdjm`)

- **Date:** `2026-12-16`
- **Branch:** `claude/sm-ffz-vertex-row34-mirror-exclusion-2026-12-16`
- **Tracking Issue:** `#15181`
- **Beans Addressed:** `qou-faa1` (*$f\bar{f}Z$ neutral-current vertex word & 16-state vector/axial split*), `qou-cedi` (*Row-34 Euler logarithmic operator bridge & concrete `[CommRing R]` quantum-pressure profile instance*), `qou-cdjm` (*Chiral & dynamical exclusion of mirror generations $\Lambda^{\mathrm{odd}}\mathbf{5}$ and vector-like $\mathbf{5} \oplus \bar{\mathbf{5}}$ pairs*) under Epic `qou-4iop` (*SM closure*)
- **Calibration & Selection Discipline:** `NO FITTING, EXCEPT CAL-1/2/3` (`m_e`, proton-pinned local patch benchmark `q_0`, `m_{\pi^\pm}`); `selected = "none"` across all electroweak scales; `0` measured values in Lean proofs; $q(x) > 1$ varies locally across simplicial patches with $q_0$ serving as our local solar/galactic patch benchmark.

---

## 1. Executive Summary & Deliverables

This Wave-3 tranche delivers four net-new files (`0` edits to existing files) discharging three algebraic and renormalization-group gaps in the Standard Model closure catalog:

1. **Stage-`T2` Lean 4 Module:**
   [`folio/quantum-observable-universe/lean/QOU/StandardModel/NeutralCurrentVertexRow34EulerAndMirrorExclusion.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NeutralCurrentVertexRow34EulerAndMirrorExclusion.lean)
   (`stage = 2`, `t4_hits = 0`, `t3_hits = 0`, `0 sorry`, `0` custom axioms, `0 Matrix`, `0 Classical`, `0` `noncomputable`, `0 [Field]`, `0 ℝ/ℂ`, `0` measured literals, `lean-best-practices-lint` `critical=0, major=0, minor=0`).
2. **85-dps Zero-Fit Verification Probe & Witness:**
   [`computations/standard_model/sm_ffz_vertex_row34_mirror_probe.py`](../../computations/standard_model/sm_ffz_vertex_row34_mirror_probe.py) (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `selected = "none"`, `11/11` assertions passing in `~10 ms`) and [`computations/standard_model/sm-ffz-vertex-row34-mirror.witness.json`](../../computations/standard_model/sm-ffz-vertex-row34-mirror.witness.json).
3. **Audit Report:**
   `docs/audits/2026-12-16-sm-ffz-vertex-row34-mirror-drain.md` (this document).

---

## 2. Mathematical Results & `85`-dps Verification Summary

### 2.1 Bean `qou-faa1`: $f\bar{f}Z$ Neutral-Current Vertex Word & Complete 16-State $V/A$ Table

- **Three-leg $f\bar{f}Z$ vertex word on `Particles.zBosonWord` (`Z = T(2,6)`):**
  `FFZVertexWord n` and `mkFFZVertex` pair any incoming $n$-strand fermion braid word $w_f$ and its CP-mirror antifermion word `Particles.crossingReversal w_f` with `Particles.zBosonWord = σ₀⁶ ∈ B₂` (instantiated explicitly for $e^- e^+ Z$, $\mu^- \mu^+ Z$, $\tau^- \tau^+ Z$, and $\nu \bar{\nu} Z$). Theorem `ffz_vertex_word_linking_writhe_and_charge_conservation` proves:
  1. `linkingSum zBosonWord = 6`, `BraidWord.writhe zBosonWord = 6`, `components zBosonWord = 2`, and `linkingSum wBosonWord + linkingSum higgsBosonWord = 4 + 8 = 2 · 6 = 2 · linkingSum zBosonWord`;
  2. Exact fermion–antifermion braid writhe cancellation `writhe w_f + writhe (crossingReversal w_f) = 0`;
  3. Exact neutral-current charge cancellation `6 T₃ + (-6 T₃) = 0`, `6 Y + (-6 Y) = 0`, `6 Q + (-6 Q) = 0`.
- **Complete 16-state $\Lambda^{\mathrm{even}}\mathbf{5}$ & 8-Dirac channel $V/A$ and chiral projector table over `[CommRing R]`:**
  Parametrized by cleared $s_W^2 \in R$, we define across all 8 colour-resolved Dirac channels (`ν, e, u₁, u₂, u₃, d₁, d₂, d₃`, spanning `16` chiral states) and all 16 left-handed Weyl states (`LambdaEven5State16`):
  $$6 g_V(f) = 6 T_{3L}(f) - 12 Q(f) s_W^2, \qquad 6 g_A(f) = 6 T_{3L}(f),$$
  $$6 g_L(f) = 6 T_{3L}(f) - 6 Q(f) s_W^2, \qquad 6 g_R(f) = -6 Q(f) s_W^2,$$
  proving `2 · (6 g_L) = 6 g_V + 6 g_A` (`3 (6 g_V + 6 g_A) = 6 (6 g_L)`, i.e. $6 g_L = 3(g_V + g_A)$) and `2 · (6 g_R) = 6 g_V - 6 g_A` (`ffz_vector_axial_chiral_projector_split`).
- **Generation-wide trace neutrality & mixed sum rules (`ffz_generation16_vector_axial_and_chiral_trace_neutrality`, `ffz_mixed_em_z_and_quadratic_width_sum_rules`):**
  For **every** `sW2 : R`:
  $$\sum_{f \in 8} 6 g_V(f) = 0, \quad \sum_{f \in 8} 6 g_A(f) = 0, \quad \sum_{f \in 8} 6 g_L(f) = 0, \quad \sum_{f \in 8} 6 g_R(f) = 0, \quad \sum_{s \in 16} 6 g_Z^{\mathrm{Weyl}}(s) = 0,$$
  $$\sum_{f \in 8} (6 Q(f))(6 g_A(f)) = 72, \qquad \sum_{f \in 8} (6 Q(f))(6 g_V(f)) = 24(3 - 8 s_W^2),$$
  $$\sum_{f \in 8} \bigl((6 g_V(f))^2 + (6 g_A(f))^2\bigr) = 48(3 - 6 s_W^2 + 8 s_W^4).$$
- **Tree-level LEP/SLD $Z$-pole chiral asymmetries $A_f = 2 g_V g_A / (g_V^2 + g_A^2)$ (`lep_z_pole_asymmetry_exact_identities`, `selected = "none"`):**

| Electroweak scale (`selected = "none"`) | $s_W^2$ | $A_\nu$ | $A_e$ | $A_u = A_c$ | $A_d = A_b$ |
|---|---:|---:|---:|---:|---:|
| Georgi–Glashow UV boundary ($3/8$) | `0.3750000000` | `1` (exact) | `-4/5 = -0.800000` | `0` (exact) | `+4/5 = +0.800000` |
| 1-loop Sweedler $k=18$ RG at $M_Z$ | `0.2188162156` | `1` | `+0.2456482692` | `+0.7098472435` | `+0.9433135807` |
| Plancherel torus-link ratio at local benchmark $q_0$ | `0.2234740228` | `1` | `+0.2098453701` | `+0.6947116075` | `+0.9405277144` |
| PDG 2024 $\sin^2\theta_W(M_Z)_{\overline{\mathrm{MS}}}$ (comparison boundary) | `0.2312200000` | `1` | `+0.1493969509` | `+0.6685464688` | `+0.9357135799` |
| **LEP/SLD measured benchmark** ([Phys. Rept. 427 (2006) 257](#3-literature-checked)) | — | — | `0.1515 ± 0.0019` (`-1.11σ`) | `0.670 ± 0.027` (`-0.05σ`) | `0.923 ± 0.020` (`+0.64σ`) |

---

### 2.2 Bean `qou-cedi`: Row-34 Euler Operator Bridge & Concrete `[CommRing R]` Quantum-Pressure Profile

- **Direct import & closed Euler 2-cycle (`row34_euler_quantum_pressure_two_cycle`):**
  Importing `QOU.StandardModel.TransferChannelAndQuantumPressureCalculus` (`euler R : R[T;T⁻¹] →+ R[T;T⁻¹]`) and `QOU.StandardModel.StandardModelCompletenessAndObstructions` (`qPressureBulk`, `hSkein`, `sCell`, `hbarQ`, `hbarQBar`, `operatorMultiIndex`), we define positive bulk quantum pressure $P_{\mathrm{press}}(q, q^{-1}) = -Q_{\mathrm{bulk}}(q, q^{-1}) = (q + q^{-1}) - 2$ and prove over generic `[CommRing R]`:
  $$D_{\ln}(P_{\mathrm{press}}) = h_q, \qquad D_{\ln}(h_q) = 2 + P_{\mathrm{press}} = d_q, \qquad (D_{\ln}^2 - 1) P_{\mathrm{press}} = 2, \qquad h_q^2 = P_{\mathrm{press}}(P_{\mathrm{press}} + 4).$$
- **Concrete `[CommRing R]` instance & non-degeneracy (`Row34QuantumPressureProfile`, `instRow34QuantumPressureProfileLaurent`, `instEvaluatedRow34ProfileUnits`, `row34_laurent_profile_nondegenerate`):**
  `Row34QuantumPressureProfile` is instantiated unconditionally on `R[T;T⁻¹]` for every `[CommRing R]`, specialized via `LaurentPolynomial.eval₂ (RingHom.id R) u` to any invertible local-patch unit `u : Rˣ` (`row34_euler_specialization_to_commRing_unit`), and proved strictly non-degenerate (`h_q ≠ 0` and `P_press ≠ 0` on `ℤ[T;T⁻¹]`).
- **Strict variation across locally varying $q(x) > 1$ patches (`row34_local_patch_strict_variation`):**
  Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for any $1 < q_1 < q_2$, both $0 < P_{\mathrm{press}}(q_1) < P_{\mathrm{press}}(q_2)$ and $0 < h_{q_1} < h_{q_2}$ hold strictly:

| Local patch regime ($q(x) > 1$ varies locally) | $q(x)$ | $P_{\mathrm{press}}(q(x))$ | Row-34 gradient $h_q = D_{\ln} P_{\mathrm{press}}$ | $d_q = D_{\ln} h_q = 2 + P_{\mathrm{press}}$ |
|---|---:|---:|---:|---:|
| Local solar/galactic proton-pinned benchmark $q_0$ | `1.109978582751` | `0.010896866707` | `0.209060298796` | `2.010896866707` |
| Intermediate throat patch ($6/5$) | `1.200000000000` | `0.033333333333` | `0.366666666667` | `2.033333333333` |
| Strong-curvature cusp patch ($3/2$) | `1.500000000000` | `0.166666666667` | `0.833333333333` | `2.166666666667` |

---

### 2.3 Bean `qou-cdjm`: Chiral & Dynamical Exclusion of Mirror Generations and Vector-Like $\mathbf{5} \oplus \bar{\mathbf{5}}$

- **Mirror generation $\Lambda^{\mathrm{odd}}\mathbf{5}$ chiral-index collapse (`mirror_generation_kills_chiral_index_and_allows_bare_dirac_mass`):**
  $\dim(\Lambda^1\mathbf{5} \oplus \Lambda^3\mathbf{5} \oplus \Lambda^5\mathbf{5}) = 5 + 10 + 1 = 16 = \dim\Lambda^{\mathrm{even}}\mathbf{5}$, collapsing the net chiral Euler index $16 - 16 = 0$ and pairing all `6` chiral multiplets (`q_L, u_R^c, d_R^c, l_L, e_R^c, ν_R^c`) with Poincaré-dual mirror partners into unprotected $G_{\mathrm{SM}}$-invariant, $B$- and $L$-conserving dimension-$3$ bare Dirac mass bilinears requiring zero Higgs doublets.
- **Vector-like $\mathbf{5} \oplus \bar{\mathbf{5}}$ diagonal 1-loop $\beta_0$ shift & asymptotic-freedom loss (`vectorlike_5_5bar_diagonal_beta_shift_and_difference_invariance`, `vectorlike_5_5bar_destroys_asymptotic_freedom`):**
  - Each Dirac vector-like $\mathbf{5}_D \oplus \bar{\mathbf{5}}_D$ pair (`20` Weyl states, equal in Dynkin index to one `16`-state mirror generation) shifts **all three** GUT-normalized 1-loop beta coefficients by $\Delta(3 b_{0,i}) = -4 n_{\mathrm{Dirac}}$ (`ΔB_i = +40 n_Dirac` in `cleared30GaugeSlopes`); each minimal Weyl $\mathbf{5}_L \oplus \bar{\mathbf{5}}_L$ pair (`10` Weyl states = one Dirac $\mathbf{5}$) shifts $\Delta(6 b_{0,i}) = -4 n_{\mathrm{Weyl}}$ (`Δ(3 b_{0,i}) = -2 n_Weyl`, `ΔB_i = +20 n_Weyl`).
  - All pairwise differences $B_i - B_j$ and `minimalSmTriangleForm` (`115 B_1 - 333 B_2 + 218 B_3`) are **identically invariant** (`115 - 333 + 218 = 0`).
  - At physical baseline $(N_g, N_H) = (3, 1)$, $\mathrm{SU}(2)_L$ (`6 b_{0,2} = 19 - 8 n_Dirac - 4 n_Weyl`) loses asymptotic freedom at **`n_Weyl ≥ 5`** (`6 b_{0,2} = +3 > 0` at $n_{\mathrm{Weyl}} = 4 \to -1 < 0$ at $n_{\mathrm{Weyl}} = 5$) and **`n_Dirac ≥ 3`** (`6 b_{0,2} = -21 < 0` at $n_{\mathrm{Dirac}} = 5$), while $\mathrm{SU}(3)_c$ (`3 b_{0,3} = 21 - 4 n_Dirac - 2 n_Weyl`) drops to `1` at $n_{\mathrm{Dirac}} = 5$ and loses asymptotic freedom at **`n_Dirac ≥ 6`** (`-3 < 0`).

---

## 3. Literature Checked

1. **S. L. Glashow**, *"Partial-symmetries of weak interactions"*, Nucl. Phys. **22** (1961) 579–588; **S. Weinberg**, *"A model of leptons"*, Phys. Rev. Lett. **19** (1967) 1264–1266; **A. Salam**, in *Elementary Particle Theory* (Nobel Symposium No. 8, Almqvist & Wiksell, 1968), p. 367 — canonical $\mathrm{SU}(2)_L \times \mathrm{U}(1)_Y$ neutral-current $f\bar{f}Z$ vector/axial decomposition $g_V(f) = T_{3L}(f) - 2 Q(f) \sin^2\theta_W$, $g_A(f) = T_{3L}(f)$ and chiral projectors $g_{L,R} = \frac{1}{2}(g_V \pm g_A)$.
2. **H. Georgi and S. L. Glashow**, *"Unity of All Elementary-Particle Forces"*, Phys. Rev. Lett. **32** (1974) 438–441 — $\mathrm{SU}(5)$ exterior representation $\mathbf{1} \oplus \mathbf{10} \oplus \bar{\mathbf{5}} \cong \Lambda^{\mathrm{even}}\mathbf{5}$ (`1 + 10 + 5 = 16`), generation charge neutrality, and tree-level unification anchor $\sin^2\theta_W(0) = 3/8$ where electromagnetic–$Z$ fermion trace mixing $\mathrm{tr}(Q g_V)$ vanishes.
3. **H. Georgi, H. R. Quinn, and S. Weinberg**, *"Hierarchy of Interactions in Unified Gauge Theories"*, Phys. Rev. Lett. **33** (1974) 451–454 — 1-loop $\mathrm{SU}(3)_c \times \mathrm{SU}(2)_L \times \mathrm{U}(1)_1$ RG evolution, complete $\mathrm{SU}(5)$-multiplet diagonal $\beta_0$ shifts leaving $b_i - b_j$ invariant at one loop, and non-abelian asymptotic-freedom breakdown / UV Landau-pole bounds under extra vector-like $\mathbf{5} \oplus \bar{\mathbf{5}}$ matter.
4. **ALEPH, DELPHI, L3, OPAL, SLD Collaborations and LEP Electroweak Working Group**, *"Precision Electroweak Measurements on the $Z$ Resonance"*, Phys. Rept. **427** (2006) 257–454 (`hep-ex/0509008`), and **Particle Data Group (S. Navas et al.)**, Phys. Rev. D **110** (2024) 030001 — $Z$-pole chiral coupling asymmetry definition $A_f = 2 g_V g_A / (g_V^2 + g_A^2) = (g_L^2 - g_R^2)/(g_L^2 + g_R^2)$, forward–backward asymmetry $A_{\mathrm{FB}}^{0,f} = \frac{3}{4} A_e A_f$, and measured comparison-boundary values $A_\ell = 0.1515 \pm 0.0019$, $A_c = 0.670 \pm 0.027$, $A_b = 0.923 \pm 0.020$.
5. **E. Madelung**, *"Quantentheorie in hydrodynamischer Form"*, Z. Phys. **40** (1927) 322–326; **C. Kassel**, *Quantum Groups*, GTM 155 (Springer, 1995) — hydrodynamic quantum-pressure potential and Laurent $q$-calculus logarithmic derivation $D_{\ln} = q \partial_q$ relating $P_{\mathrm{press}}(q) = q + q^{-1} - 2$ to $h_q = q - q^{-1}$ and $d_q = q + q^{-1}$.
