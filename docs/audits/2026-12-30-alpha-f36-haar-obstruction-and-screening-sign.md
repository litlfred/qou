# Fine-Structure Constant `1/α`: `F36` Two-Prime Markov / Single-Haar Obstruction, Product-Haar Uniqueness, and Källén–Lehmann vs One-Loop Ceiling Sign Dichotomy (2026-12-30)

**Scope:** The two remaining derivation walls on `1/α`:
- **Wall A (`F36`: `α = q⁻¹ / ([9]_q [10]_q)`):** `prop:em-coupling-projection`, `docs/audits/2026-12-26-haar-form-of-alpha.md`, `docs/audits/2026-12-27-implicit-rules-ledger.md` (#34–#35).
- **Wall B (Dynamical Bar-Odd Loop Sign `(1 - h² α)` & `qou-afb0` Spin-1/2 Screening):** `conj:alpha-em-two-loop-bloch-schwinger`, PRs `#21611`, `#21618`, `#21622`, `#21638`, `#21661`, and `#21746`.

**Lean module:** [`AlphaF36HaarObstructionAndScreeningSignBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaF36HaarObstructionAndScreeningSignBridge.lean) (pure Stage-`T2` ring-first over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`; `0` placeholders, `0` custom axioms, `0` division-ring binders, `0` continuum number imports, `0` matrix-type imports, `0` measured values).
**Certified 85-dps witness:** [`alpha_em_f36_haar_obstruction_and_screening_sign_probe.py`](../../computations/alpha/alpha_em_f36_haar_obstruction_and_screening_sign_probe.py) → [`alpha_em_f36_haar_obstruction_and_screening_sign_probe.witness.json`](../../computations/alpha/alpha_em_f36_haar_obstruction_and_screening_sign_probe.witness.json) (`0` `nonexact-compute-audit` hits, `0` fitted parameters, both `q_proton` and `q_muon`).

No paper text, definition, named choice, calibration `q₀`, or scored table changes here.

---

## 1. Wall A (`F36`: `α = q⁻¹ / ([9]_q [10]_q)`) — Sharp Obstructions vs Product-Haar Uniqueness

**Question:** Can the multiplicative factorization `tr_M(T(2,9) # T(3,5)) ∝ [9]_q⁻¹ [10]_q⁻¹` be proved from a Markov trace on braids or from the `SU_q(2)` Haar integral / Bring genus-4 homology in pure `[CommRing R]`?

**Exact Answer (Sharp Obstruction + Positive Product-Haar Classification):**

1. **Obstruction 1 — NO Markov / HOMFLY / Jones trace on `T(2,9) # T(3,5)` (or any ≤ 8-strand Bring homology ring) can produce `q⁻¹ / ([9]_q [10]_q)` (`no_markov_eight_strand_tree_coupling_mod37`, `no_markov_eight_strand_tree_coupling_mod41`):**
   Although `HomflyConnectedSum.homflyTot_csum` proves multiplicative factorization `P(β₁ # β₂) = P(β₁) · P(β₂)` for every Markov trace on a braided tower, the resulting trace of `T(2,9)` (2 strands), `T(3,5)` (3 strands), their connected sum `T(2,9) # T(3,5)` (4 strands), and any 8-strand Bring genus-4 homology trace (`b₁(Σ₄) = 8`) lies in the 8-strand localization `R₈ = ℤ[s, s⁻¹][(q - q⁻¹)⁻¹, [2]_q⁻¹, …, [8]_q⁻¹]` (`q = s²`).
   Two explicit finite-field ring homomorphisms obstruct `[9]_q` and `[10]_q` **independently**:
   - **`ZMod 37` (`s = 2, q = 4, q⁻¹ = 28`):** `q - q⁻¹ = 13`, `[1]_q, …, [8]_q = (1, 32, 24, 33, 33, 24, 32, 1)`, and `[10]_q = 36` are **all nonzero units**, while **`[9]_q = 0`**. Hence `[9]_q` is not a unit even after inverting `[2]_q, …, [8]_q` and `[10]_q`, and no `x ∈ R₈` solves `[9]_q [10]_q · x = q⁻¹`.
   - **`ZMod 41` (`s = 6, q = 36, q⁻¹ = 8`):** `q - q⁻¹ = 28` and `[1]_q, …, [9]_q = (1, 3, 8, 21, 14, 21, 8, 3, 1)` are **all nonzero units**, while **`[10]_q = 0`**. Hence `[10]_q` is not a unit even after inverting `[2]_q, …, [9]_q`.

2. **Obstruction 2 — NO single-copy `O_q(SU(2))` diagonal Haar weight matches `q⁻¹ / ([9]_q [10]_q)` (`no_single_haar_diagonal_matches_tree`):**
   A single diagonal Haar moment `h(α^k δ^k) = q⁻ᵏ / [k + 1]_q` or `h(δ^k α^k) = qᵏ / [k + 1]_q` specialized to `ℤ` at `q = 1` forces `k + 1 = 90`, i.e. `k = 89`. Specializing to **`ZMod 31` (`q = 3, q⁻¹ = 21`)** gives `[90]_3 = 0` (by `sub_mul_sym`, since `3⁹⁰ - 21⁹⁰ = 0` and `3 - 21 = 13` is a unit), while `3^{±89} [9]_3 [10]_3 ∈ {17, 29} ≠ 0`. Hence no single copy of `O_q(SU(2))` produces `q⁻¹ / ([9]_q [10]_q)`.

3. **Positive Half — Product-Haar Uniqueness on `O_q(SU(2)) ⊗ O_q(SU(2))` (`genus_four_torus_pair_unique`, `product_haar_four_orientations`, `four_orientations_strict_order`):**
   - For coprime `2 ≤ p < r`, `2g = (p - 1)(r - 1) = 8` uniquely selects `(2, 9)` (crossings `9`, Haar degree `n₁ = 8 = 2g`) and `(3, 5)` (crossings `10`, Haar degree `n₂ = 9 = 2g + 1`).
   - On the **two-channel product Haar functional** `hProd x y := h x * h y` (`O_q(SU(2)) ⊗ O_q(SU(2))`), the four chirality orientations on degrees `(8, 9)` produce `{q⁻¹⁷, q⁻¹, q, q¹⁷} / ([9]_q [10]_q)`, strictly ordered for `1 < q` (`q⁻¹⁷ < q⁻¹ < q < q¹⁷`), singling out `(δ⁸ α⁸, α⁹ δ⁹)` as the unique orientation giving `q⁻¹ / ([9]_q [10]_q)`.

**What stays open in `F36` (honest boundary):** This narrows `F36` cleanly: any derivation of `α = q⁻¹ / ([9]_q [10]_q)` *cannot* come from an ≤ 8-strand Markov/HOMFLY trace or a single `SU_q(2)` Haar average; it *requires* a two-channel Haar product at crossing-number degrees `(c₁ - 1, c₂ - 1) = (8, 9)`. Why force carriers saturate genus 4, why their crossing numbers set the `SU_q(2)` representation degrees, and why that product Haar weight sets the Coulomb strength remain open physical hypotheses.

---

## 2. Wall B (Dynamical Bar-Odd Loop Sign & `qou-afb0` Spin-1/2 Screening) — Exact Källén–Lehmann vs One-Loop Ceiling Dichotomy

**Question:** Does `#21638` + `#21661` spin-1/2 screening (`|det M(A)| ≤ det M(0)`, `0 ≤ P ≤ 1/t`, `1/α_far ≥ 1/α_bare`) + Källén–Lehmann positivity force the negative bar-odd 2-loop sign (`-h² α` and Form C `c₂ - h² H_q < 0`) over `+h² α`?

**Exact Answer (Three-Part Theorem + Honest Counterexample):**

1. **What Källén–Lehmann screening DOES force (`kallen_lehmann_screening_forces_one_loop_sign`):**
   It forces the **1-loop sign** `s₁ = +1` (`1/α_far > T₀`), strictly excluding anti-screening `s₁ = -1` (at `q₀`: `137.034831757`, `-8519.1 ppb`, `-55,591σ`).

2. **Sharp Obstruction — Källén–Lehmann screening + `#21661` determinant ceiling ALONE do NOT force `-h² α` over `+h² α` (`kallen_lehmann_alone_does_not_fix_two_loop_sign`):**
   A constant / quenched response `P(t) = P₀` (`0 < P₀ < 1/t`) satisfies both Källén–Lehmann screening (`0 ≤ P ≤ 1/t`) and the constant determinant ceiling (`|det M(A)| ≤ det M(0)`), yet its exact all-orders shift `4π P₀ / (1 - t P₀)` has **strictly positive** `O(α₀²)` remainder:
   $$(4\pi P_0 r) - C_0 - C_0^2 \alpha_0 = +C_0^3 \alpha_0^2 r > 0.$$
   (This is the same sign as continuum 4D QED's two-loop Jost–Luttinger coefficient `β₁ = +4 > 0`.)

3. **Exact Necessary & Sufficient Condition That DOES Force `-h² α` over `+h² α` (`one_loop_ceiling_iff_neg_two_loop_sign`, `six_arm_screening_and_sign_hierarchy`, `nonpert_sublinear_curvature_threshold_cleared`):**
   In the dressed effective self-energy `A = T₀ + α H (1 - c_eff α)` (`α > 0, H > 0`), the **dressed one-loop ceiling** `A < T₀ + α H` (matching `#21611`/`#21622`: `P_eff(α) ≤ X_ν(α) ≤ X`) holds **if and only if `c_eff > 0`**.
   In the full lattice response `4π P(t)/(1 - t P(t))` with `P(t) = P₀ - p₁ t + p₂ t²`, negative `O(α₀²)` curvature holds if and only if photon-induced loop damping satisfies `2 C₀ (-C₁) > C₀³ + C₂`.

   This produces a strict 6-arm ordered-ring hierarchy (`A_AntiScr < T₀ < A_FormB < A_FormC < A_FormA < A_FormB_+ < A_FormC_+`), certified at 85 dps (`0` `nonexact-compute-audit` hits, residuals `< 10⁻⁷⁸`):

| Arm | Effective `O(α²)` coeff `c_eff` | Proton `q_p` `1/α` (85 dps) | Pull vs CODATA-22 | Satisfies 1-loop ceiling `A < A_FormA`? |
|---|---|---:|---:|---|
| Anti-screening (`-H α (1 - h² α)`) | `s₁ = -1` | `137.034831756821964` | `-55,591σ` (`-8519 ppb`) | Violates Källén–Lehmann screening (`A < T₀`) |
| **Form B (`-h²`)** | `+h² = +0.043706` | `137.035999126950912` | `-2.383σ` (`-0.365 ppb`) | **Yes** (`c_eff > 0`) |
| **Form C (`-h² + c₂`)** | `+0.032735` | `137.035999173695761` | **`-0.157σ` (`-0.024 ppb`)** | **Yes** (`c_eff > 0`) |
| Form A (1-loop ceiling, `c_eff = 0`) | `0` | `137.035999313169008` | `+6.484σ` (`+0.994 ppb`) | Boundary (`A = A_FormA`) |
| Form B₊ (`+h²`, flipped sign) | `-h² = -0.043706` | `137.035999499387102` | `+15.35σ` (`+2.353 ppb`) | **No** (violates 1-loop ceiling) |
| Form C₊ (`+h² + c₂`, flipped sign) | `-0.054677` | `137.035999546131949` | `+17.58σ` (`+2.694 ppb`) | **No** (violates 1-loop ceiling) |

Thus, while Källén–Lehmann positivity + `#21661` alone fix only the 1-loop sign (`s₁ = +1`), adding the **dressed one-loop ceiling** (`P_eff(α) < H`, proved for spinless strands in `#21611`/`#21622` and numerically verified on 80/80 spin-1/2 lattices in `#21611`, still open as a general spin-1/2 theorem in `qou-afb4`) is **necessary and sufficient** to force `-h² α` over `+h² α` and to require `Δ_{B₃}/(8π) < h²` in Form C.

---

## 3. Literature

- S. L. Woronowicz, *Twisted `SU(2)` group. An example of a non-commutative differential calculus*, Publ. RIMS 23 (1987), 117–181 (`woronowicz1987`): Haar state and orthogonality relations on `O_q(SU(2))`.
- V. F. R. Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. 126 (1987), 335–388 (`jones1987`): Ocneanu–Markov trace and HOMFLY polynomial on braided towers.
- G. Källén, *On the definition of the renormalization constants in quantum electrodynamics*, Helv. Phys. Acta 25 (1952), 417; H. Lehmann, *Über Eigenschaften von Ausbreitungsfunktionen und Renormierungskonstanten quantisierter Felder*, Nuovo Cim. 11 (1954), 342: spectral positivity of vacuum polarization.
- R. Jost and J. M. Luttinger, *Vacuumpolarisation und `e⁴`-Ladungsrenormierung für Elektronen*, Helv. Phys. Acta 23 (1950), 201: positive two-loop QED beta-function coefficient `β₁ > 0`.
- M. Lüscher, *Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories*, Commun. Math. Phys. 54 (1977), 283–292 (`luscher1977`): lattice reflection/transfer positivity underlying `#21638` and `#21661`.
