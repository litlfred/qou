# Audit Report — Bring-Map Ribbon-Subgraph Euler/Partial-Dual Identities (`fx2l`), `S₅`-Typed `1`-Form Hodge Spectrum (`qou-02zy`), and `8`-Handle Homology Period Pairing (`qou-1881`)

**Date:** 2026-12-16
**Epic / Beans:** `qou-tpzf` (`fx2l`, `qou-02zy`, `qou-1881`)
**Tracking Issue:** `#15296`
**Authoring Session:** Slot W5 (`https://claude.ai/code/session_61627919c59b4302a5e0f204c5ba1f13`)
**Ring-First Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/BringsSurface/BringRibbonEulerHodgeTypesAndHandlePeriods.lean`

---

## 1. Executive Summary & Claims Verified

This Ready PR drains three pure mathematical tasks under **`qou-tpzf`** (*Bring-map graph theory*) on the regular `{5,4}` Bring map (`30` vertices, `60` edges, `24` pentagonal faces, `120` darts, automorphism group `S₅`) strictly in constructive ring-first form (`[CommRing R]`, `0` unfinished goals, `0` custom postulates, `0` coordinate array imports, `0` division-ring assumptions, `0` physical constants, `0` empirical comparisons, `0` modelling choices):

1. **`fx2l` — Universal Partial-Dual Face Theorem & Ribbon-Subgraph Euler/Genus Bounds for All `2⁶⁰` Subsets (`Section 1`):**
   - **Universal partial-dual face identity** (`partial_dual_perm_general`, `partial_dual_faces_all_subsets`, `coEdgeSet_treeT_eq_coTree`): proves for *every* involution-invariant dart subset and directly on `QOU.Brings.DartRibbon.comp`, `s0T`, `s1T`, `restr` for *every* `W : List ℕ` that
     $$(\sigma_0 \circ \sigma_1|_W) \circ \sigma_1 = \sigma_0 \circ \sigma_1|_{E \setminus W},$$
     recovering `DartRibbon.partial_dual_faces` (`W = treeT`, `coEdgeSet treeT = coTree`) without `2⁶⁰` subset enumeration.
   - **Constructive permutation transposition cycle surgery** (`permCycles_mul_swap_of_mem_orbit`, `permCycles_mul_swap_dichotomy`): proves constructively on `Equiv.Perm (Fin n)` that right-multiplying `σ` by `Equiv.swap a b` (`a ≠ b`) increments the cycle count by `+1` when `b ∈ orbitFinset σ a` (cycle split) and decrements it by `1` when `b ∉ orbitFinset σ a` (cycle merge).
   - **Universal ribbon Euler identity & genus monotonicity** (`bring_ribbon_euler_and_insert_step`, `ribbonGenus_mono`, `bring_ribbon_euler_and_genus_bounds_all_subsets`): connects `DartRibbon.bc (edgeRepList F)` to `permCycles (phiPerm F)` and `30`-step constructive vertex components `numComps F` (`k(F)`), proving by `Finset.cons_induction` across **all `2⁶⁰` edge subsets `F : Finset (Fin 60)`**:
     $$\mathrm{bc}(F) + 2\,g(F) = k(F) + n(F), \qquad 30 - |F| + \mathrm{bc}(F) = 2\,k(F) - 2\,g(F),$$
     with single-edge step `g(insert e F) ∈ {g(F), g(F) + 1}`, subset monotonicity `F₁ ⊆ F₂ → g(F₁) ≤ g(F₂)`, and global bounds **`0 = g(∅) ≤ g(F) ≤ g(E) = 4`**.

2. **`qou-02zy` — `S₅`-Typed Spectral Decomposition of the `1`-Form Hodge Laplacian `Δ₁ = d₀ d₀ᵀ + d₁ᵀ d₁` (`Section 2`):**
   - Constructs the exact `S₅` left signed-permutation representation on the `60` oriented edges directly from `DartRibbon.permsT` via `O(1)` verified Lehmer indexing (`lehmerIdx_matches_permsT`, `s5ClassReps_valid`), proves `Δ₁` commutes with the `S₅` generators `(0 1)` (`permsT[24]`) and `(0 1 2 3 4)` (`permsT[33]`) (`lap1_commutes_with_s5_generators`), and exhibits a complete `60`-cochain block-orthogonal integer eigenbasis `typedBasisT` partitioned into `11` pairwise-orthogonal `S₅`-invariant Hodge blocks (`c1_s5_typed_basis_orthogonality_and_characters`, `delta1_eigenvalues_and_hodge_provenance`):
     $$C^1 \cong \mathrm{sgn} \oplus 4 \oplus 3 \cdot 4' \oplus 2 \cdot 5 \oplus 3 \cdot 5' \oplus 3 \cdot 6 \qquad (1 + 4 + 12 + 10 + 15 + 18 = 60).$$
   - Certifies full rank `60` via small-integer reduced Gram inverses (`blockGramScales = [60, 30, 420, 15120, 432, 48, 432, 432, 24, 40, 40]`), verifies exact `S₅` characters across all `7` conjugacy classes, and classifies every block's Hodge provenance (`60 = 29 + 23 + 8`):

     | `S₅` Type | Copies in `C¹` | Eigenvalue(s) (Dimension) | Hodge Summand (`60 = 29 + 23 + 8`) |
     | :--- | :---: | :--- | :--- |
     | `sgn` (`[1⁵]`) | `1` | `10 (1)` | `1` co-exact (`im d₁ᵀ`) |
     | `4` (`[4,1]`) | `1` | `5 (4)` | `4` exact (`im d₀`) |
     | `4'` (`[2,1³]`) | `3` | **`0 (8)`**, `7 (4)` | **`8` harmonic (`H¹ = 4' ⊕ 4'`)**, `4` exact |
     | `5` (`[3,2]`) | `2` | `2 (5)`, `4 (5)` | `5` exact, `5` co-exact |
     | `5'` (`[2²,1]`) | `3` | `4 (5)`, `6 (10)` | `5` exact (`λ=4`), `5` exact `⊕ 5` co-exact (`λ=6`) |
     | `6` (`[3,1²]`) | `3` | `2 (6)`, `(5 + √5) (6)`, `(5 - √5) (6)` | `6` exact (`λ=2`), `12` co-exact (`5 ± √5`) |

   - Proves `105 · P_harm` fixes the `8`-dimensional `4'` harmonic basis (`H¹ = 4' ⊕ 4'`), and over the ring-first quadratic extension `QuadSqrt5` (`ℤ[√5]`, `QuadSqrt5.golden_roots_identities`), splits the `12`-dimensional type-`6` golden block `[U₆; V₆]` (`(Δ₁ - 5) U₆ = V₆`, `(Δ₁ - 5) V₆ = 5 U₆`) into `6` independent `(5 + √5)`-eigencochains `5 U₆ + √5 V₆` and `6` independent `(5 - √5)`-eigencochains `5 U₆ - √5 V₆` (`type6_golden_zsqrt5_eigenspace_split`).

3. **`qou-1881` — `8`-Handle Homology Cycles, Harmonic Period Pairing, and Ampère Dual-Distance Balls (`Section 3`):**
   - Exhibits `8` explicit hexagonal `{-1, 0, +1}` fundamental `1`-cycles `C₀, …, C₇` (`d₀ᵀ C_a = 0`, `∑ |C_a(e)| = 6`, co-tree edges `[3, 7, 8, 12, 14, 15, 22, 23]` of `DartRibbon.treeT`) and the `8` integer-cleared harmonic `1`-cochains `h₀, …, h₇` (`d₁ h_b = 0`, `d₀ᵀ h_b = 0`, `Δ₁ h_b = 0` on `basisEdges = [0, 1, 2, 3, 4, 6, 8, 24]`).
   - Certifies the `8 × 8` period pairing matrix `Π_{a,b} = ⟨C_a, h_b⟩` via the small-integer scaled inverse `periodScaledInv8` (entries in `[-17, 18]`) satisfying `Π · periodScaledInv8 = 210 · I₈ = periodScaledInv8 · Π` and `det(Π) = 583686101250 ≠ 0` (`handle_cycles_harmonic_basis_and_period_pairing`).
   - Proves over *every* `[CommRing R]` that harmonic periods are homology-invariant (`⟨C + d₁ᵀ w, h⟩ = ⟨C, h⟩` while general Ampère solutions jump by enclosed current `∑_f w(f) (d₁ B)(f)`, `harmonic_period_homology_invariant_and_ampere_jump`), and proves that *every* Biot–Savart wire field `biotSavartWire1440 I = d₁ᵀ (1440 G₂ I)` has **identically zero harmonic handle periods** on all `8` basis forms `h_b` and harmonic cycle representatives `105 · P_harm C_a` (`biotSavart_wire_zero_handle_periods`).
   - Proves for all `24` base pentagons `f₀ : Fin 24` and dual-distance radii `r ∈ {0, 1, 2, 3, 4}` (with dual adjacency certified against `Δ₂ = d₁ d₁ᵀ` in `dualNbrs_eq_d1_gram_offdiag`) that the dual-distance balls `B_r(f₀)` have sizes `[1, 6, 16, 23, 24]`, cleared single-wire-plus-uniform-return enclosed currents **`[23, 18, 8, 1, 0]`** (`= 24 × [23/24, 3/4, 1/3, 1/24, 0]`), and exact Biot–Savart boundary circulations `1440 × [23, 18, 8, 1, 0]` (`ampere_dual_distance_ball_enclosed_current_table`).

---

## 2. Verification Commands & Gate Results

- **Single-threaded overlay Lean 4.24 compile (`0` errors, `0` warnings):**
  ```bash
  LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 \
    nice -n 15 bash scripts/lean-overlay-env.sh check \
    QOU/BringsSurface/BringRibbonEulerHodgeTypesAndHandlePeriods.lean \
    --overlay /tmp/lean-ovl-w5
  ```
- **Strangler ratchets (`14/14`), duplicate-FQN, FSH guard, & KG-UPDATE:**
  - `python3 scripts/strangler-ratchet-diff.py`: `14/14` clean
  - `python3 scripts/lean-duplicate-fqn-audit.py --check-baseline`: `PASS` (`0` collisions)
  - `python3 scripts/fsh-guts-deletion-guard.py`: `PASS` (`0` deletions)
  - `bash scripts/kg-update-check.sh --check`: `KG-UPDATE: PASS`

---

## 3. Literature Checked

1. **Chmutov, S. (2009),** *"Generalized duality for graphs on surfaces and the signed Bollobás–Riordan polynomial,"* *Journal of Combinatorial Theory, Series B* **99**(3), 617–638 — partial-dual ribbon graph `Γ^W` with vertex permutation `σ₀ σ₁|_W` and face permutation `(σ₀ σ₁|_W) σ₁ = σ₀ σ₁|_{E \setminus W}` (`partial_dual_perm_general`, `partial_dual_faces_all_subsets`).
2. **Bollobás, B. & Riordan, O. (2001),** *"A polynomial invariant of graphs on orientable surfaces,"* *Proceedings of the London Mathematical Society* **83**(3), 513–531; **Ellis-Monaghan, J. A. & Moffatt, I. (2013),** *Graphs on Surfaces: Dualities, Polynomials, and Knots* (Springer) — single-edge ribbon boundary-cycle surgery (`Δ bc ∈ {+1, -1}`), Euler ribbon-genus formula `bc(F) + 2 g(F) = k(F) + n(F)`, and genus monotonicity `0 ≤ g(F) ≤ g(E)` (`bring_ribbon_euler_and_genus_bounds_all_subsets`).
3. **Eckmann, B. (1945),** *"Harmonische Funktionen und Randwertaufgaben in einem Komplex,"* *Commentarii Mathematici Helvetici* **17**, 240–255; **Dodziuk, J. (1976),** *"Finite-difference approach to the Hodge theory of harmonic forms,"* *American Journal of Mathematics* **98**(1), 79–104 — combinatorial Hodge decomposition `C¹ = im(d₀) ⊕ im(d₁ᵀ) ⊕ ker(Δ₁)`, discrete Biot–Savart minimum-energy co-exact solution, and de Rham period pairing `H₁ × H¹ → R` (`delta1_eigenvalues_and_hodge_provenance`, `handle_cycles_harmonic_basis_and_period_pairing`, `biotSavart_wire_zero_handle_periods`).
4. **Fulton, W. & Harris, J. (1991),** *Representation Theory: A First Course* (Springer GTM 129, §2.3) — character table and orthogonality of irreducible representations of `S₅` (`c1_s5_typed_basis_orthogonality_and_characters`).
5. **Weber, H. (1878) / Edge, W. L. (1978),** *"Bring's curve,"* *Journal of the London Mathematical Society* **18**(3), 539–545 — regular `{5,4}` map of genus `4` with `30` vertices, `60` edges, `24` pentagonal faces, and orientation-preserving automorphism group `S₅`.
