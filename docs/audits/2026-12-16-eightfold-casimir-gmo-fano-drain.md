# Eightfold Way Derivation-Gap Drain Audit (`qou-0wfc`, `qou-cb3r`, `qou-8pl2`)

- **Date:** 2026-12-16
- **Branch:** `claude/eightfold-casimir-gmo-fano-drain-2026-12-16`
- **Intake Issue:** `#15162`
- **Epic & Beans:** Epic `qou-8lxd` (*Eightfold Way / SM derived from QOU*); Beans `qou-0wfc`, `qou-cb3r`, `qou-8pl2`
- **Calibration & Anti-Fit Status:** `NO FITTING, EXCEPT CAL-1/2/3` (`fitted_parameters = 0`, `selected = "none"`, proton-pinned `q_0 = q_at(95)`). Zero measured numbers enter any Lean module.

---

## 1. Deliverables & Functor-Boundary Footprint

| Artifact | Stage / Precision | Key Properties |
|---|---|---|
| `folio/quantum-observable-universe/lean/QOU/EightfoldWay/CasimirBetaZeroAndFanoColourBridge.lean` | Stage `T2` (`[CommRing R]` / `[IsStrictOrderedRing R]`) | `0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `Module`/`LinearMap`, `0` `[Field]`, `0` `Classical`, `0` `ℝ`/`ℂ` |
| `folio/quantum-observable-universe/lean/QOU/EightfoldWay/CrossingEnergySecondOrderDiscriminator.lean` | Stage `T2` (`[CommRing R]` / `[IsStrictOrderedRing R]`) | `0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `Module`/`LinearMap`, `0` `[Field]`, `0` `Classical`, `0` `ℝ`/`ℂ` |
| `computations/eightfold_way/eightfold_casimir_gmo_second_order_probe.py` + `.witness.json` | `WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1` | Canonical `qou_substrate.library` (`pdg-2024`) lookups, `fmt_datum` on experimental combinations, 2-commit producer-first `scriptCommitSha` |

---

## 2. Bean `qou-0wfc` — Rank-3 Volume Pin, Cleared $\mathfrak{sl}_N$ Casimirs, and One-Loop $\beta_0$ Provenance Split

### 2.1 Stage-`T2` Formalized Results (`CasimirBetaZeroAndFanoColourBridge.lean`, Part I)
1. **Unique Rank-3 Exterior Volume Pin (`n34_unique_rank_three_volume_ring`, `n34_unique_rank_three_volume_int`):**
   Over every `[CommRing R]`, the cleared degree-3 exterior binomial $6 \binom{N}{3} = N(N-1)(N-2)$ satisfies
   $$N(N - 1)(N - 2) - 6 = (N - 3)(N^2 + 2).$$
   Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, $N^2 + 2 > 0$ holds unconditionally, so $N(N-1)(N-2) = 6 \iff N = 3$. This links the `N34` colour volume form $\Lambda^3 W \cong \mathbf{1}$ directly to $N = 3$ without division or finite-domain case enumeration.
2. **Cleared $\mathfrak{sl}_N$ Casimirs & Two-Strand Braid Channel Duality (`slN_cleared_casimir_invariants`, `two_strand_antisym_matches_fund_iff_rank_three`, `traceless_adjoint_sum_rule_forces_casimirAdj`):**
   - Formalizes $\dim \mathfrak{sl}_N = N^2 - 1$ ($= 8$ at $N = 3$), cleared fundamental Casimir $2 N C_F = N^2 - 1$ ($6 C_F = 8 \iff 3 C_F = 4$ at $N = 3$), adjoint Casimir $C_A = N$ ($= 3$ at $N = 3$), Dynkin index $2 T_F = 1$, and universal ratio $N(2 N C_F) = (N^2 - 1) C_A$ ($C_F / C_A = 4/9$ at $N = 3$).
   - On two fundamental strands $\mathbf{N} \otimes \mathbf{N} = \mathrm{Sym}^2 \mathbf{N} \oplus \Lambda^2 \mathbf{N}$, proves $N C_2(\mathrm{Sym}^2 \mathbf{N}) = (N - 1)(N + 2)$ ($3 C_2(\mathbf{6}) = 10$ at $N = 3$) and $N C_2(\Lambda^2 \mathbf{N}) = (N + 1)(N - 2)$ ($3 C_2(\bar{\mathbf{3}}) = 4 = 3 C_F$ at $N = 3$), with
     $$2 N C_2(\Lambda^2 \mathbf{N}) - 2 N C_F = (N - 3)(N + 1),$$
     so for $N > 0$, $C_2(\Lambda^2 \mathbf{N}) = C_F$ holds **if and only if** $N = 3$.
   - On $\mathbf{N} \otimes \bar{\mathbf{N}} = \mathfrak{sl}_N \oplus \mathbf{1}$, trace-zero of $\mathfrak{sl}_N$ forces the Casimir sum rule $(\dim \mathfrak{sl}_N) C_A = N(2 N C_F)$, which at $N = 3$ reads $8 C_A = 24 \implies C_A = 3$.
3. **One-Loop $\beta_0$ Sign Reconciliation & Structured Provenance Split (`threeBetaZeroQCD_at_three_and_ewVev_bridge`, `qcd_asymptotic_freedom_iff_le_sixteen`, `BetaZeroProvenanceSplit`, `betaZero_provenance_factorization`):**
   - At $N = 3$, cleared $3 b_0(3, N_f) = 33 - 2 N_f$ evaluates to $(27, 25, 23, 21)$ at $N_f \in \{3, 4, 5, 6\}$ ($b_0(3, 6) = 7$), and $0 < 3 b_0(3, N_f) \iff 2 N_f < 33 \iff N_f \le 16$ (for $N_f : \mathbb{N}$).
   - Reconciles `StrongCouplingBetaCascade` ($+7$ at $N_f = 6$) with `ElectroweakVevGaps.oneLoopB0` ($-7$ at $N_f = 6$, screening-positive sign convention): `sixEwVevOneLoopB0 3 (2 * nf) 0 = -2 * threeBetaZeroQCD 3 nf` ($= -42 = 6 \times (-7)$ at $N_f = 6$, and $-19 = 6 \times (-19/6)$ for SM $SU(2)_L$).
   - `BetaZeroProvenanceSplit` (with two explicit non-vacuous witnesses `gwpStandardBetaZeroSplit` at `11` and `matterOnlyCounterBetaZeroSplit` at `0`) proves that `h_n34_volume_pin` forces $(N = 3, C_A = 3, 2 N C_F = 8)$ independently of the imported Gross–Wilczek–Politzer 4D transverse-gluon loop numerator `gwpFourDimLoopNum = 11`, yielding $3 b_0 = 3 \cdot g_{\mathrm{GWP}} - 2 N_f$.

---

## 3. Bean `qou-cb3r` — Fano $7 = 1 \oplus 3 \oplus \bar{3}$ Stabilizer to Georgi–Glashow $\Lambda^3 W$ Colour Bridge

### 3.1 Stage-`T2` Formalized Results (`CasimirBetaZeroAndFanoColourBridge.lean`, Part II)
1. **3-vs-4 Fano Line Partition & Transverse Complex Structure (`fano_lines_through_axis0_partition`, `fano_axis0_partition_and_J0_complex_structure`):**
   On the 7 cyclic Baez Fano lines $(a, a+1, a+3) \bmod 7$ of `Fin 7`:
   - Exactly 3 lines (`a ∈ {0, 4, 6}`) contain the distinguished axis `0 : Fin 7` ($e_1$), pairing the 6 transverse imaginary units into $(1, 3)$, $(2, 6)$, and $(4, 5)$.
   - Left cross-multiplication `fanoJ0 := fanoCross eAxis0` annihilates `eAxis0`, maps `Fin 7 → R` into `{u | u 0 = 0}`, and satisfies $J_0^2 = -\mathrm{id}$ on $\{u \mid u_0 = 0\}$ ($J_0^3 + J_0 = 0$ globally).
2. **`7 = 1 ⊕ 3 ⊕ 3̄` Split & Exact Recovery of Georgi–Glashow $\Lambda^3 W$ from the 4 Residual Fano Lines (`fano_transverse_split_three_plus_bar_three`, `fano_four_residual_lines_recover_colourVol3`):**
   - Over any `[CommRing R]` with `imUnit * imUnit = -1`, `holoTriplet` ($u_p + i u_q$) and `antiHoloTriplet` ($u_p - i u_q$) are $+i$ and $-i$ eigenspaces of `fanoJ0` reconstructing $2 u$ without division.
   - **Key geometric bridge:** For any transverse $u, v, w$ (`u 0 = v 0 = 0`), the Fano cross product on the **4 residual Fano lines disjoint from `0`** (`a ∈ {1, 2, 3, 5}`, i.e., `(1,2,4), (2,3,5), (3,4,6), (5,6,1)`) equals the exterior cross product $\Lambda^2 \bar{W} \to W$:
     $$\mathrm{holoTriplet}_i(u \times_{\mathrm{Fano}} v) = \mathrm{exteriorCross3}(\mathrm{antiHoloTriplet}_i\, u,\; \mathrm{antiHoloTriplet}_i\, v),$$
     and contracting with $\mathrm{antiHoloTriplet}_i(w)$ recovers the 3-fold antisymmetric determinant `colourVol3` ($\Lambda^3 W \cong \mathbf{1}$ of Georgi–Glashow $\Lambda^{\mathrm{even}}(W \oplus V)$, `N34`).
3. **Trace-Zero Characterization & Coproduct Obstruction Isolation (`colourVol3_lie_variation_eq_trace`, `sl3_preserves_colour_volume_iff_traceless`, `primCoprod3_commutes_jimboR3_kills_offdiag`, `jimboCoprod3_commutes_jimboR3`, `ColourStabilizerTowerBridgeSpec`):**
   - Infinitesimal preservation of `colourVol3` under `A : Kernel3 R` holds **iff** `traceK3 A = 0`.
   - On two colour strands, commuting with Jimbo's Hecke crossing `jimboR3 q qi` via the **undeformed primitive Lie coproduct** `A ⊗ I + I ⊗ A` kills $(q - 1) A_{ab} = 0$ on all off-diagonal entries $a \ne b$ (evaluated at 85 dps: $\|[Ř(q_0), \Delta_0(E_0)]\|_{\max} = q_0 - 1 = 0.10997858\dots$), whereas **Jimbo's $q$-deformed coproduct** $E_i \otimes I + K_i \otimes E_i$ commutes identically for all $q \cdot q^{-1} = 1$ ($\|[Ř(q_0), \Delta_q(E_i)]\|_{\max} = 0$).
   - `ColourStabilizerTowerBridgeSpec` explicitly isolates the two irreducible choices remaining in `conj:sm-colour-stabilizer-action`: (i) deforming the two-strand Lie action from $\Delta_0$ to Jimbo's $\Delta_q$, and (ii) the Galois sign bit $+i$ vs $-i$ ($3 \leftrightarrow \bar{3}$).

---

## 4. Bean `qou-8pl2` — $q$-Chebyshev Second-Order Crossing-Energy Discriminators & Honest 85-dps PDG Comparison

### 4.1 Stage-`T2` Formalized Results (`CrossingEnergySecondOrderDiscriminator.lean`)
1. **Joint First-Order Blindness (`firstOrder_joint_blindness`):**
   Under $4 M(I, Y) = 4 m_0 + 4 b Y + c (2I(2I+2) - Y^2)$, the charge-averaged meson GMO combination $2(M_{K^+} + M_{K^-}) - 3 M_{\eta_8} - M_\pi$, the baryon GMO combination $2(M_N + M_\Xi) - 3 M_\Lambda - M_\Sigma$, and both decuplet equal-spacing second differences $\Delta^2_{\mathrm{low}} = M_{\Xi^*} - 2 M_{\Sigma^*} + M_\Delta$ and $\Delta^2_{\mathrm{high}} = M_\Omega - 2 M_{\Xi^*} + M_{\Sigma^*}$ vanish identically for all $(m_0, b, c)$.
2. **Universal Balanced $q$-Chebyshev Curvature Laws (`qCheb_unit_second_diff`, `qCheb_two_step_second_diff`):**
   With $h = q - q^{-1}$, $d = q + q^{-1}$ ($d^2 = h^2 + 4$ for $q \cdot q^{-1} = 1$), and $[0]_q = 0, [1]_q = 1, [k+2]_q = d [k+1]_q - [k]_q$:
   $$[k+2]_q - 2 [k+1]_q + [k]_q = (d - 2) [k+1]_q, \qquad [k+4]_q - 2 [k+2]_q + [k]_q = h^2 [k+2]_q \quad (\forall k \in \mathbb{N}).$$
3. **Zero-Parameter Cross-Rung & Cross-Multiplet Ratios + Strict Non-Vanishing (`unit_step_baryon_decuplet_and_octet_discriminators`, `two_step_baryon_decuplet_and_octet_h_sq_discriminators`, `meson_qCheb_gmo_h_sq_and_singlet_mixing`, `qCheb_second_order_discriminators_nonzero`):**
   - **Decuplet curvature ratio (zero free parameters):** $[r+1]_q \Delta^2_{\mathrm{high}} = [r+2]_q \Delta^2_{\mathrm{low}}$ (unit-step; at $r = 0$, $\Delta^2_{\mathrm{high}} / \Delta^2_{\mathrm{low}} = d$) and $[r+2]_q \Delta^2_{\mathrm{high}} = [r+4]_q \Delta^2_{\mathrm{low}}$ (two-step; at $r = 0$, $\Delta^2_{\mathrm{high}} / \Delta^2_{\mathrm{low}} = h^2 + 2$).
   - **Baryon octet-to-decuplet shared-$\kappa$ lock:** $\mathrm{GMO}_{\mathbf{8}} = 2 \Delta^2_{\mathrm{low}}(\mathbf{10})$.
   - **Meson octet unmixed strange-projector defect & $\eta\text{--}\eta'$ split:** At $r = 0, c = 0$ under two-step $[2s]_q$,
     $$\frac{4 M_K^2 - 3 M_{\eta_8}^2 - M_\pi^2}{4(M_K^2 - M_\pi^2)} = -\frac{1}{2} h^2, \qquad 4 M_K^2 - 3 M_\eta^2 - M_\pi^2 = -2(M_K^2 - M_\pi^2) h^2 + 3 \delta_{\mathrm{mix}}^2.$$
   - Over `[IsStrictOrderedRing R]`, for $1 < q$ ($q \cdot q^{-1} = 1$) and $\kappa \ne 0$, every defect above is strictly non-zero.

### 4.2 85-dps Proton-Pinned Numerical Results Against PDG 2024 (`q_0 = 1.1099785827513808...`)

- **Proton-pinned $q$-Chebyshev invariants (`85 dps`, first 12 digits shown):**
  - $q_0 = 1.10997858275$, $q_0^{-1} = 0.900918283956$
  - $h_0 = q_0 - q_0^{-1} = 0.209060298796$, $h_0^2 = 0.0437062085325$
  - $d_0 = q_0 + q_0^{-1} = 2.01089686671$, $d_0 - 2 = 0.0108968667071$

| Observable / Test | Zero-Fit QOU Prediction at $q_0$ | PDG 2024 Comparison Value | Honest Verdict |
|---|---|---|---|
| **Meson unmixed octet relative GMO defect** $\frac{4 M_K^2 - 3 M_{\eta_8}^2 - M_\pi^2}{4(M_K^2 - M_\pi^2)}$ (`[2s]_{q_0}, r=0`) | $-\frac{1}{2} h_0^2 = -2.1853\%$ | $+6.9668\%$ (using physical $\eta(548)$) | **Scope-(a) negative without $\eta_8\text{--}\eta_0$ mixing:** bare upward $[2s]_{q_0}$ makes $M_{\eta_8}$ heavier than 1st-order GMO (negative defect), whereas $U(1)_A$ singlet repulsion from $\eta'(958)$ pushes physical $\eta$ downward (`M(η_8) = 572.54 MeV`, implied $\|\theta_P\| = 12.22^\circ$). |
| **Decuplet curvature ratio** $\Delta^2_{\mathrm{high}} / \Delta^2_{\mathrm{low}}$ (unit-step $r = 0$, $d_0$) | $2.01090$ (implies $M_\Delta = 1230.89\text{ MeV}$) | $[1.6987,\; 5.5741]$ across PDG $M_\Delta \in [1230, 1234]\text{ MeV}$ ($2.6039$ at $1232$) | **Consistent within PDG $\Delta(1232)$ Breit–Wigner band** ($\Delta^2_{\mathrm{high}} = -9.773\text{ MeV}$, $\Delta^2_{\mathrm{low}} \in [-5.753, -1.753]\text{ MeV}$). Contrast rational $q$-Casimir $1/(d_0 + 1) = 0.3321 < 1$ (wrong curvature direction). |
| **Decuplet curvature ratio** $\Delta^2_{\mathrm{high}} / \Delta^2_{\mathrm{low}}$ (two-step $r = 0$, $h_0^2 + 2$) | $2.04371$ (implies $M_\Delta = 1230.97\text{ MeV}$) | $[1.6987,\; 5.5741]$ across PDG $M_\Delta \in [1230, 1234]\text{ MeV}$ | **Consistent within PDG $\Delta(1232)$ Breit–Wigner band.** |
| **Single-coupling decuplet sign** ($b_{10} = 0$, $M(s) = M_0 + \kappa [s]_{q_0}$ with $\kappa > 0$) | $\Delta^2_{\mathrm{low}} > 0$ | $\Delta^2_{\mathrm{low}} = -3.753\text{ MeV} < 0$ | **Scope-(a) sign falsification of $b_{10} = 0$:** first-order linear hypercharge $b_{10} Y$ must carry the bulk $+150\text{ MeV}$ strange step while the second-order crossing-screening coupling has $\kappa < 0$. |
| **Baryon cross-multiplet ratio** $\mathrm{GMO}_{\mathbf{8}} / \Delta^2_{\mathrm{low}}(\mathbf{10})$ (shared $\kappa_8 = \kappa_{10}$) | $2$ (same negative sign for both) | $+4.4835$ (at $M_\Delta = 1230$) to $+6.8726$ (at $M_\Delta = 1232$); $\mathrm{GMO}_{\mathbf{8}} = -25.795\text{ MeV}$ | **Sign matches ($\mathrm{GMO}_{\mathbf{8}} < 0$ and $\Delta^2_{\mathrm{low}} < 0$); equal-coupling magnitude falsified by $2.2\text{--}3.4\times$:** establishes spin-dependent hyperfine scaling $\kappa_8 \ne \kappa_{10}$ between $J = 1/2$ octet and $J = 3/2$ decuplet. |
