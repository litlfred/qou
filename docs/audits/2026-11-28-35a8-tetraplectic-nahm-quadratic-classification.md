# Audit: `qou-35a8` — Nahm Quadratic-Form Classification & Unconditional `RᵃL` Interior Volume Maximization

**Date:** 2026-11-28  
**Bean:** `qou-35a8` (*Which Nahm datum $A$ does the tetraplectic sum give beyond $4_1$?* — conjecture-tracking bean under Rule 13a; stays `Refs: qou-35a8` until the state-integral identification is formalized)  
**Deliverables:**
- `folio/quantum-observable-universe/lean/QOU/MassTheory/TetraplecticNahmQuadraticClassification.lean`
- `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/NZVolumeInteriorMax.lean`
- `computations/probes/tetraplectic_nahm_quadratic_classification_probe.py`
- `computations/probes/tetraplectic-nahm-quadratic-classification-probe.witness.json`
- `computations/probes/script-qa/tetraplectic_nahm_quadratic_classification_probe.script-qa.json`

---

## 1. Summary of Newly Formalized Results (`0 sorry`, `0` Custom Axioms)

### 1.1 Pre-Archimedean `[CommRing R]` & `ℤ`-Quadratic-Form Classification (`TetraplecticNahmQuadraticClassification.lean`)
Zero `Real`/`Complex` imports (`transcendental-boundary-audit.py --check` preserved):
1. **`[CommRing R]` Cleared Nahm Form & `GL_n(R)` Row-Polarization Invariance:**
   - Defines `clearedNahmForm A B := -B.adjugate * A` over any commutative ring `R`.
   - Proves `det_smul_clearedNahmForm_isSymm : (A * Bᵀ).IsSymm → (B.det • clearedNahmForm A B).IsSymm` unconditionally over every `[CommRing R]`, and `clearedNahmForm_isSymm` over `[CommRing R] [NoZeroDivisors R]` when `B.det ≠ 0`.
   - Proves `det_smul_eq_clearedNahmForm`, `det_dvd_clearedNahmForm_of_rect`, `symm_of_rowChange`, and `rect_iff_of_rowUnits` (`GL_n(R)` row-basis invariance of `A + B * N = 0`).
2. **Symbolic Right-Border Columns of `-(raB a)⁻¹(raA a)` for All `a ≥ 3`:**
   - `raB_mulVec_vLast`: `(raB a) *ᵥ vLast a = (a - 2) • col_a(raA a)` with `vLast a = (0, 2, 4, …, 2(a - 1), -a)`.
   - `raB_mulVec_vPrev`: `(raB a) *ᵥ vPrev a = (a - 2) • col_{a-1}(raA a)` with `vPrev a = (2(a - 2), …, 0, -a, 2a - 2)`.
3. **Explicit `R³L` (`a = 3`) Symmetric Integer Nahm Datum & Quartic Solution (`disc = +697`):**
   - Formalizes `r3lNahm : Matrix (Fin 4) (Fin 4) ℤ`, `r3l_rect_identity : raA 3 + raB 3 * r3lNahm = 0`, and `r3lSolution` over any characteristic-zero field containing a root `s` of `s⁴ - 4s³ + 9s² - 9s + 4 = 0` (`r3lX s = 1/2 + 3/2 s - s² + 1/2 s³`), proving `r3lClass_mem_blochGroup : nahmClass (r3lSolution hs) ∈ BlochGroup F`.
4. **Exact Integrality Classification (`ra_nahm_integral_iff`):**
   - Proves symbolically for **every `a ≥ 3`** that in the standard Floyd–Hatcher `(cusp₀, edge₂..a)` polarization:
     $$\exists N \in M_{a+1}(\mathbb{Z}),\; \mathrm{raA}(a) + \mathrm{raB}(a)\,N = 0 \iff a = 3 \lor a = 4.$$
   - For all `a ≥ 5`, `clearedNahmForm (raA a) (raB a)` remains a symmetric integer matrix while `N_a` has non-unit denominator dividing `2(a - 2)` (`cleared_ra_isSymm_and_not_integral`).

### 1.2 Archimedean Futer–Guéritaud Boundary Repulsion & Unconditional `RᵃL` Non-Vanishing (`NZVolumeInteriorMax.lean`)
Closes the interior-maximum frontier recorded in `qou-35a8` (`PR #9901` / `#9906` / `#9912`):
1. **General Semiflat Boundary Repulsion (`no_semiflat_at_max`):**
   - Proves `tendsto_atTop_lob_div`: for `u > 0`, `Lob (t * u) / t → +∞` as `t → 0⁺` via the Mean Value Theorem on `[0, t * u]`.
   - Proves that whenever `(A, B)` admits a positive angle structure `(α_in, β_in)`, every maximizer `p ∈ closedPolytope A B` of `totV` satisfies `TetDichotomy (p.1 j) (p.2 j)` for every tetrahedron `j` (no tetrahedron can have a single zero angle).
2. **Flat-Tetrahedron Exclusion on `RᵃL` (`ra_pos_of_dichotomy`):**
   - Combines `glue_scalar_of_mulVec` on `vLast a` and `vPrev a` with the `RᵃL` gluing rows to rule out `(π, 0)` and `(0, π)` corners and show that any `(0, 0)` corner forces `(α, β) = (0, 0)` everywhere (`totV = 0 < totV α_in β_in`).
3. **Unconditional Existence & Non-Zero Regulator (`ra_exists_isVolMax`, `raClass_unconditional_ne_zero`):**
   - For **every `a ≥ 3`**, proves unconditional existence of an upper-half-plane gluing solution `s : NZSolution ℂ (Fin (a + 1)) (raA a) (raB a)` (`∀ j, 0 < (s.w j : ℂ).im`) satisfying `(raB a).det • nzClass s ∈ BlochGroup ℂ`, `0 < regulator (nzClass s)`, and `regulator ((raB a).det • nzClass s) ≠ 0`.

---

## 2. 85-dps `physical_proton` Probe & Remaining Open Conjecture Boundary

- `computations/probes/tetraplectic_nahm_quadratic_classification_probe.py` (`WORK_DPS = 115`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `0` `float64`) verifies:
  1. `ra_nahm_integral_iff` (`a ∈ {3, 4}`), `|det(raB a)| = 2(a - 2)`, `clearedNahmForm` symmetry, and border-column identities across `a = 3..12`;
  2. Exact number-field Nahm / saddle equations and 85-dps regulators for `RL` (`4₁`), `R²L`, `R³L` (`disc = 697`), `R⁴L` (`disc = -176`), `5₂` (`disc = -23`), and Whitehead `5²₁` (`4G`);
  3. 115-dps damped-Newton Rivin volume maximization across `RᵃL` (`a = 3..10`), confirming strict interiority, gluing residuals `< 10^{-85}`, and `< 10^{-85}` agreement between the Casson–Rivin maximizer regulator and the exact algebraic `R³L` / `R⁴L` Nahm regulators;
  4. 85-dps finite-`q₀` (`q_at(115)`) Habiro (`4₁`) and Masbaum (`5₂`) shift-ratio fixed points vs `q → 1` Nahm saddles.
- **Why `qou-35a8` stays open (`Refs: qou-35a8`, Rule 13a):** The algebraic identification between the tetraplectic `sinh`-lattice state sum of a general knot/bundle and the Andersen–Kashaev / Dimofte–Garoufalidis `Φ_b` state integral of its Floyd–Hatcher layering remains cited rather than derived in Lean.
