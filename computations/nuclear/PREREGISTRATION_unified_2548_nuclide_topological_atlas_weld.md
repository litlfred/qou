# Preregistration: Unified `2,548`-Nuclide (`A = 2..270`) Simplicial Topological Regime Splice, Cross-Boundary Light-Cluster `Q_α` Continuity, and Isobaric `Q_{β⁻}` Atlas Weld (`w8a5` / Target `C1`)

- **Date (UTC):** `2026-12-09`
- **Branch:** `claude/w8a5-unified-2548-nuclide-topological-weld-20261209`
- **Backing Stage-`T2` Lean Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/UnifiedTopologicalAtlasWeld.lean`
- **Probe Script (authored after this preregistration commit):** `computations/nuclear/unified_2548_nuclide_topological_atlas_weld_probe.py`
- **Output Witness:** `computations/nuclear/unified-2548-nuclide-topological-atlas-weld.witness.json`
- **Calibration & Anti-Fit Policy (`STRICT`):**
  `NO FITTING, EXCEPT CAL-1/2/3` — `fitted_parameters = 0`, `selected = "none"`.
  Every continuous scale is determined strictly by CAL-1 ($m_e$), CAL-2 (proton-pinned $q_0 = 1.1099785827513808\dots$), and CAL-3 ($m_{\pi^\pm}$), routed exclusively by parameter-free simplicial and four-row Wigner $\mathrm{SU}(4)$ Jucys–Murphy invariants (`twentyFourSimplicialTets A = A(A-1)(A-2)(A-3)` and `balancedFourRowContentTwo A`) with zero hand-picked mass-number cutoffs, zero blending windows, and zero post-hoc arm selection.

---

## 1. Exact AME2020 `2,548`-Nuclide Atlas Scope (`2,542 + 6 = 2,548`, `A = 2..270`)

Filtering `computations/data/ame2020.json` strictly to non-estimated (`binding_energy_per_A_estimated == false`) multi-nucleon (`A >= 2`) nuclides with measured `binding_energy_per_A_keV != null` yields **2,548** nuclides across $A \in [2, 270]$:

- **2,542 nuclides** present in `computations/mass-table-comprehensive.witness.json`; plus
- **6 measured light nuclides** ($A \in \{3, 4, 5, 6\}$) omitted from the legacy `2,542`-row bulk table:
  1. ${}^3\mathrm{He}\;(Z = 2, N = 1, A = 3)$ ($B_{\mathrm{AME}} = 7.71804132\;\mathrm{MeV}$), whose restoration closes the fundamental mirror transition ${}^3\mathrm{H} \to {}^3\mathrm{He}$ inside the unified chart;
  2. ${}^4\mathrm{He}\;(Z = 2, N = 2, A = 4)$ ($B_{\mathrm{AME}} = 28.2956624\;\mathrm{MeV}$), the unique $(0s)^4$ single-tetrahedron $K_4$ flux-ring singlet, whose restoration makes self-consistent $Q_\alpha(Z, N) = B(Z - 2, N - 2) + B(2, 2) - B(Z, N)$ internal to a single unified binding table across all $A \ge 6$ (including ${}^8\mathrm{Be} \to 2\,{}^4\mathrm{He}$);
  3. ${}^4\mathrm{H}\;(Z = 1, N = 3, A = 4)$ ($B_{\mathrm{AME}} = 6.8817964\;\mathrm{MeV}$) and ${}^4\mathrm{Li}\;(Z = 3, N = 1, A = 4)$ ($B_{\mathrm{AME}} = 4.6150412\;\mathrm{MeV}$), Pauli-promoted $0p$-shell resonances ($Z > 2$ or $N > 2$ at $A = 4$);
  4. ${}^5\mathrm{H}\;(Z = 1, N = 4, A = 5)$ ($B_{\mathrm{AME}} = 6.681796\;\mathrm{MeV}$) and ${}^6\mathrm{H}\;(Z = 1, N = 5, A = 6)$ ($B_{\mathrm{AME}} = 5.769837\;\mathrm{MeV}$), extreme neutron-drip hydrogen resonances.

Restoring these 6 nuclides expands the unified differential decay benchmarks to:
- **Unified $\beta^-$ transitions ($Q_{\beta^-}^{\mathrm{AME}} > 10\;\mathrm{keV}$, non-estimated, both parent and daughter in the 2,548 table):** **1,013** transitions (the canonical **1,009** subset plus ${}^3\mathrm{H} \to {}^3\mathrm{He}$, ${}^4\mathrm{H} \to {}^4\mathrm{He}$, ${}^5\mathrm{H} \to {}^5\mathrm{He}$, and ${}^6\mathrm{H} \to {}^6\mathrm{He}$).
- **Unified $\alpha$-emitters (both parent and daughter in the 2,548 table):** **1,051** emitters with $Q_\alpha^{\mathrm{AME}} > 0.5\;\mathrm{MeV}$, and **1,119** exothermic emitters with $Q_\alpha^{\mathrm{AME}} > 0\;\mathrm{MeV}$ (restoring ${}^8\mathrm{Be} \to {}^4\mathrm{He} + {}^4\mathrm{He}$ at $Q_\alpha^{\mathrm{AME}} = +0.091840\;\mathrm{MeV}$).

---

## 2. Stage-`T2` Mathematical Mechanisms (`QOU/Nuclear/UnifiedTopologicalAtlasWeld.lean`)

### M1. Exhaustive 3-Regime Simplicial Interior-Cell Partition of `A ≥ 2` & $(0s)^4$ Pauli Closure
On the complete $A$-nucleon 1-skeleton and 3-skeleton $K_A$ (`twentyFourSimplicialTets A = A(A - 1)(A - 2)(A - 3) = 24\,\binom{A}{4}`):
1. **Sub-tetrahedral regime (`subTetrahedralK2K3`, `24 T(K_A) = 0 ↔ A ∈ {2, 3}`):** Zero interior 3-simplices (`K_2` coupled ${}^3S_1\text{--}{}^3D_1$ Reeb deuteron dimer at $A = 2$; open $2$-simplex triangle $K_3 = \partial\Delta^2$ with Watson–$\Lambda_{\mathrm{FCC}}$ Coulomb splitting at $A = 3$).
2. **Single-tetrahedron `K_4` flux-ring closure (`singleTetrahedronK4`, `24 T(K_A) = 24 ↔ A = 4`):** Exactly $T(K_4) = 1$ interior 3-cell and $\binom{T(K_4)}{2} = 0$ shared inter-tetrahedral faces. Moreover, under $0s$ Kramers spin capacity ($Z \le 2 \land N \le 2$), $Z + N = 4$ satisfies $(Z \le 2 \land N \le 2) \iff (Z = 2 \land N = 2)$, certifying ${}^4\mathrm{He}$ as the unique Pauli-unpromoted $K_4$ quartet while routing $Z > 2 \lor N > 2$ (${}^4\mathrm{H}, {}^4\mathrm{Li}$) through the $0s \to 0p$ oscillator shell jump.
3. **Multi-simplex tetrahedral–octahedral complex (`multiSimplexComplex`, `24 < 24 T(K_A) ↔ A ≥ 5`):** Contains $T(K_A) \ge 5$ tetrahedral 3-simplices and shared faces, refining seamlessly via the proved four-row Jucys–Murphy content `balancedFourRowContentTwo A` (`QOU.Nuclear.SimplicialRegimeBoundary`) into the octahedral-void-free Ikeda $\alpha$-polyhedral window ($C_4^{(2)}(A) \le 0 \iff 5 \le A \le 16$) and the `w8a1` 3D bulk honeycomb engine ($C_4^{(2)}(A) > 0 \iff A \ge 17$).

### M2. Cross-Boundary `Q_α` Continuity (`A ∈ {6, 7, 8} → A - 4 ∈ {2, 3, 4}`) & `${}^8\mathrm{Be} / {}^5\mathrm{He} / {}^5\mathrm{Li}$` Instability Signs
For $Z \ge 2, N \ge 2$ ($A = Z + N \ge 6$), `unifiedQAlpha B Z N := B(Z - 2, N - 2) + B(2, 2) - B(Z, N)` is total across `A ≥ 2`:
- $A \in \{6, 7\}$ peels a `.multiSimplexComplex` parent into `(2, 2) ∈ .singleTetrahedronK4` plus daughter `A - 4 ∈ {2, 3} ∈ .subTetrahedralK2K3`;
- $A = 8$ peels `(4, 4) ∈ .multiSimplexComplex` into two `(2, 2) ∈ .singleTetrahedronK4` clusters. Because two touching $K_4$ $\alpha$-tetrahedra saturate the Tait 3-edge-colouring cap with zero inter-cluster hinge bonds ($n_{\mathrm{Tait}}(8) = 12 = 2\,n_{\mathrm{Tait}}(4)$, $h(2) = 0$), $B({}^8\mathrm{Be}) = 2 B({}^4\mathrm{He}) - V_{\mathrm{coul}}(2\alpha)$ yields $Q_\alpha({}^8\mathrm{Be}) = 2 B({}^4\mathrm{He}) - B({}^8\mathrm{Be}) = +V_{\mathrm{coul}}(2\alpha) > 0$ alongside $B({}^4\mathrm{He}) > 0$ and $B({}^8\mathrm{Be}) > 0$ (for $V_{\mathrm{coul}} < 2 B({}^4\mathrm{He})$);
- $A \ge 9$ keeps both parent and daughter in `.multiSimplexComplex`, recovering the shared-$(A - 4)$ peel operator of `w8a1`;
- At $A = 5$ (${}^5\mathrm{He}, {}^5\mathrm{Li}$), $S_{1N} = B_5 - B({}^4\mathrm{He}) = \Delta B_{\mathrm{val}} - \Delta E_{\mathrm{Pauli}} < 0 \iff \Delta B_{\mathrm{val}} < \Delta E_{\mathrm{Pauli}}$.

### M3. Isobaric `Q_{β⁻}` Regime Conservation Across All `A ≥ 3` (`3H → 3He` Restored)
For all $Z \ge 1, N \ge 1$ with $A = Z + N \ge 3$, $(Z + 1) + (N - 1) = A$ preserves `classifySimplicialAtlas` identically (`0` cross-regime $\beta^-$ jumps). At $A = 3$, ${}^3\mathrm{H}\;(1, 2) \to {}^3\mathrm{He}\;(2, 1)$ stays inside `.subTetrahedralK2K3` with $Q_{\beta^-}(1, 2) = Q_n(q_0) - \Delta E_C({}^3\mathrm{He}) + \Delta B_e^{\mathrm{TFS}}(1) > 0$.

---

## 3. Pre-Registered Four-Arm Zero-Fit Ablation Matrix (`selected = "none"`, `fitted_parameters = 0`)

| Arm ID | `A ∈ {2, 3}` (`subTetrahedralK2K3`) | `A = 4` & `5 ≤ A ≤ 16` (`singleTetrahedronK4` + light `multiSimplex`) | `A ≥ 17` (`bulkFccHoneycomb`) & Isobaric `Q_{β⁻}` | Purpose |
|---|---|---|---|---|
| `arm_0_unspliced_w8a1_bulk_2548` | Unspliced `w8a1` bulk TFCG + `Y1` extrapolated down to $A = 2$ | Unspliced `w8a1` bulk TFCG + `Y1` ($K_4$ core at $(2,2)$ only) | `w8a1` `arm_7` (`Y1` Coulomb + $Y_{20}/Y_{30}/Y_{40}$ + signed Landé–Nordheim GM) | Control quantifying low-$A$ macroscopic distortion on $N = 2{,}548$ & ${}^3\mathrm{H}\to{}^3\mathrm{He}$ |
| `arm_1_unified_topological_weld_y1` | Coupled ${}^3S_1\text{--}{}^3D_1$ Reeb ${}^2\mathrm{H}$ + open-$K_3$ Watson–FCC ${}^3\mathrm{H}/{}^3\mathrm{He}$ | $(0s)^4$ $K_4$ ${}^4\mathrm{He}$, Sierpiński $K_4 + N$ (${}^5\mathrm{He}, {}^5\mathrm{Li}$), ${}^6\mathrm{Li}$ halo, Ikeda $n_\alpha \in \{2, 3, 4\}$ rings ($h(2)=0$ on ${}^8\mathrm{Be}$), Pauli-jump radial-star on open/drip $4 \le A \le 16$ | `w8a1` `arm_7` (`Y1` Coulomb + $Y_{20}/Y_{30}/Y_{40}$ + signed Landé–Nordheim GM, topological splice on $Q_{\beta^-}$) | Full unified $N = 2{,}548$ zero-fit topological weld on single-Yukawa `Y1` |
| `arm_2_unified_topological_weld_dn` | Same as `arm_1` | Same as `arm_1` | `w8a1` `arm_3` (`DN` double-Yukawa Coulomb + $Y_{20}/Y_{30}/Y_{40}$ + signed Landé–Nordheim GM) | Full unified $N = 2{,}548$ weld paired with double-Yukawa heavy $Q_\alpha$ / `0.8289 dex` WKB |
| `arm_3_pure_simplicial_partition_weld_y1` | Open-$K_2$ $b_{\mathrm{pair}}$ ${}^2\mathrm{H}$ + open-$K_3$ Watson–FCC ${}^3\mathrm{H}/{}^3\mathrm{He}$ | $(0s)^4$ $K_4$ ${}^4\mathrm{He}$, Sierpiński $K_4 + N$ (${}^5\mathrm{He}, {}^5\mathrm{Li}$), and pure balanced-4-row radial-star across $6 \le A \le 16$ (no explicit ${}^6\mathrm{Li} / 2\alpha / 3\alpha / 4\alpha$ cluster override) | Same as `arm_1` | Ablation isolating explicit ${}^6\mathrm{Li}$ halo & $2\alpha/3\alpha/4\alpha$ cluster-ring geometry (`8Be` bound vs unbound control) |
