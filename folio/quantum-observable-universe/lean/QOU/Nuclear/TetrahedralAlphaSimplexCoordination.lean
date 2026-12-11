/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Closed-Form 3D Tetrahedral $\alpha$-Simplex Coordination & Young Content-Sum Isospin Quadratic Identity

Bean `qou-n0so` (paired with `qou-pg2f`, retiring ad-hoc all-pairs `alpha_cluster_recursion.py`).
Formalizes strictly over `ℕ`, `ℤ`, `[CommRing R]`, and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0` custom `axiom`s, `0` `[Field]` binders, `0` `field_simp` calls, `0` `Real.*` or
transcendental imports per §7c) the exact algebraic mechanism separating 3D close-packed
tetrahedral $\alpha$-simplex coordination and Pauli Young-diagram symmetry from the two opposite
truncation failures diagnosed across ${}^{56}\mathrm{Fe}$, ${}^{208}\mathrm{Pb}$, and ${}^{238}\mathrm{U}$:

1. **§1 — Exact 3D Tetrahedral `3`-Simplex Intra-Cell Coordination & Linear `O(A)` Saturation vs
   `1D` Chain Under-Binding and All-Pairs $\binom{A}{2}$ Quadratic Blowup:**
   - Intra-cell `4`-nucleon $SU(4)$ singlet $(1^4)$ tetrahedral `3`-simplex has `Nat.choose 4 2 = 6`
     edges (`2 * 6 = 3 * 4`, i.e. `3` bonds/nucleon interior), whereas the `1D` open chain on $A$
     nucleons has $A - 1 < A$ bonds (`< 1` bond/nucleon; at $A = 4$, `3 < 6`, missing half the
     intra-$\alpha$ bonds).
   - Exact division-free identity `two_mul_choose_two : 2 * Nat.choose A 2 = A * (A - 1)`.
   - Linear `O(A)` 3D close-packed coordination saturation (`3 * A` interior bound) vs quadratic
     all-pairs $\binom{A}{2}$ blowup:
     * `three_mul_lt_choose_two_of_ge_eight` (`6 * A < A * (A - 1)` and `3 * A < Nat.choose A 2`
       for all $A \ge 8$);
     * `six_mul_lt_choose_two_of_ge_fourteen` (`6 * A < A * (A - 1)` and `6 * A < Nat.choose A 2`,
       i.e. `12 * A < A * (A - 1)`, for all $A \ge 14$), certified on ${}^{40}\mathrm{Ca}$,
       ${}^{56}\mathrm{Fe}$, ${}^{208}\mathrm{Pb}$, and ${}^{238}\mathrm{U}$.
   - Division-free 3D close-packed tetrahedral coordination along $A = u^3$ over `[CommRing R]`:
     `threeDSimplexBondsCube u = 3 * u ^ 3 - 3 * u ^ 2 = 3 * u ^ 2 * (u - 1)` vanishes at the
     monomer $u = 1$ ($A = 1$), is strictly positive for $u > 1$, and carries pure surface deficit
     $3 u^2 = 3 A^{2/3}$.

2. **§2 — Exact Young-Diagram Content-Sum Isospin Quadratic Identity (Denominator-Cleared over `ℤ`
   and `[CommRing R]`):**
   - Recursive finite-row box content sum `youngRowContentSum rowIdx L = ∑_{j=0}^{L-1} (j - rowIdx)`
     over `ℤ`, with exact closed form
     `two_mul_youngRowContentSum_eq : 2 * youngRowContentSum rowIdx L = L * (L - 1) - 2 * rowIdx * L`.
   - Over any `[CommRing R]`, defines the cleared-denominator content-sum functionals `twoContentSum2`,
     `twoRowSqSum2`, `twoContentSum4`, and `twoRowSqSum4`, and proves:
     * **2-Row `3A`-Quark Isospin Quadratic Law (`9/4 (N - Z)^2` Coefficient):**
       for $Z + N = 2 k$,
       `2 * (twoRowSqSum2 (3 * N) (3 * Z) - twoRowSqSum2 (3 * k) (3 * k)) = 9 * (N - Z) ^ 2`
       (i.e. $4 \Delta C_2^{\mathrm{horiz}}(3N, 3Z) = 9(N - Z)^2$) and
       `2 * (twoContentSum2 (3 * N) (3 * Z) - twoContentSum2 (3 * k) (3 * k)) = 9 * (N - Z) ^ 2 + 6 * (N - Z)`.
     * **4-Row Spin-Paired `SU(4)` Quark & Nucleon Content-Sum Quadratic Laws:**
       for spin-paired $N = 2 n$, $Z = 2 z$, $n + z = 2 m$ ($A = 4 m$):
       - at `3A`-quark scale $\lambda_{3\mathrm{q}} = (3n, 3n, 3z, 3z)$ vs $(3m, 3m, 3m, 3m)$,
         `4 * (twoRowSqSum4 (3 * n) (3 * n) (3 * z) (3 * z) - twoRowSqSum4 (3 * m) (3 * m) (3 * m) (3 * m)) = 9 * (N - Z) ^ 2`
         and
         `4 * (twoContentSum4 (3 * n) (3 * n) (3 * z) (3 * z) - twoContentSum4 (3 * m) (3 * m) (3 * m) (3 * m)) = 9 * (N - Z) ^ 2 + 24 * (N - Z)`;
       - at nucleon scale $\lambda_{\mathrm{nuc}} = (n, n, z, z)$ vs $(m, m, m, m)$,
         `4 * (twoRowSqSum4 n n z z - twoRowSqSum4 m m m m) = (N - Z) ^ 2`
         and
         `4 * (twoContentSum4 n n z z - twoContentSum4 m m m m) = (N - Z) ^ 2 + 8 * (N - Z)`;
       - parity-free `4`-cleared identity for arbitrary $Z, N \in R$ without evenness hypotheses.

3. **§3 — Strict Pauli Content-Sum Positivity (`= 0 ↔ N = Z`) & Refutation of Spurious Attractive
   $f_{nn} = z_D - h_0$ Sign:**
   - Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for sorted rows $Z \le N$, the
     content-sum excess is strictly nonnegative (`0 ≤ ΔC_2`) and vanishes **if and only if** $N = Z$.
   - Conversely, in an unscreened all-pairs model with $b_{pp} = b_{pn} < b_{nn}$ (induced by
     $f_{nn} = z_D - h_0 < z_D = f_{pn}$ for $h_0 > 0$), shifting an $N = Z = m$ isobar to
     $(m - d, m + d)$ ($d > 0$) *increases* strong binding by $(b_{nn} - b_{pn}) d (2 m + d - 1) > 0$,
     proving algebraically why `OLD m_can` spuriously over-binds neutron-rich heavy nuclei.

-- Ref: [wigner1937] E. Wigner, Phys. Rev. 51 (1937) 106–119
-- Ref: [leitner2026] QOU.Nuclear.AlphaClusterFccSaturationAndPeak, QOU.Nuclear.AlphaQuartetPauliWignerSaturation
-/

set_option autoImplicit false

namespace QOU.Nuclear.TetrahedralAlphaSimplexCoordination

/-! ## §1. Tetrahedral `3`-Simplex Intra-Cell Coordination & Linear Saturation vs `C(A, 2)` Blowup -/

section TetrahedralCoordinationAndLinearSaturation

/-- Number of pairwise bonds in the `1D` open-chain nuclear model on `A` nucleons (`A - 1`). -/
def chain1DBonds (A : ℕ) : ℕ := A - 1

/-- Upper interior 3D close-packed tetrahedral coordination bond cap `3 * A` (`6` half-bonds per
nucleon, realized in the bulk limit of `3 A (1 - A^{-1/3})`). -/
def bulkTetrahedralBonds (A : ℕ) : ℕ := 3 * A

/-- **Exact Tetrahedral `3`-Simplex (`K₄`) Intra-Cell Bond Count (`tetrahedral_simplex_intra_bonds`):**
1. A single `4`-nucleon `(1⁴)` tetrahedral `3`-simplex has `Nat.choose 4 2 = 6` edges;
2. Twice the intra-cell edge count equals `3 * 4 = 12` (`3` bonds per nucleon);
3. The `1D` open chain on `4` nucleons has only `4 - 1 = 3` bonds, missing half of the `6`
   intra-tetrahedral bonds (`4 - 1 < Nat.choose 4 2` and `2 * chain1DBonds 4 = Nat.choose 4 2`). -/
theorem tetrahedral_simplex_intra_bonds :
    Nat.choose 4 2 = 6 ∧
      2 * Nat.choose 4 2 = 3 * 4 ∧
      chain1DBonds 4 = 3 ∧
      chain1DBonds 4 < Nat.choose 4 2 ∧
      2 * chain1DBonds 4 = Nat.choose 4 2 := by
  decide

/-- **Global `1D` Open-Chain Coordination Deficit (`chain1D_bonds_lt_one_per_nucleon`):**
For every positive mass number `A ≥ 1`, the `1D` open chain has strictly fewer than `1` bond per
nucleon (`A - 1 < A`) and strictly fewer than the 3D tetrahedral interior rate (`A - 1 < 3 * A`). -/
theorem chain1D_bonds_lt_one_per_nucleon {A : ℕ} (hA : 1 ≤ A) :
    chain1DBonds A < A ∧ chain1DBonds A < bulkTetrahedralBonds A := by
  unfold chain1DBonds bulkTetrahedralBonds
  omega

/-- **Division-Free All-Pairs Identity (`two_mul_choose_two`):**
For every `A : ℕ`, twice the all-pairs count `Nat.choose A 2` equals `A * (A - 1)`. -/
theorem two_mul_choose_two (A : ℕ) : 2 * Nat.choose A 2 = A * (A - 1) := by
  induction A with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero => rfl
    | succ m =>
      rw [Nat.choose_succ_succ, Nat.choose_one_right, Nat.mul_add, ih]
      simp only [Nat.add_sub_cancel]
      ring

/-- **Strict Quadratic Blowup Above `3 * A` Starting at `A = 8` (`three_mul_lt_choose_two_of_ge_eight`):**
For every `A ≥ 8` (${}^8\mathrm{Be}$ and heavier), `6 * A < A * (A - 1)` and equivalently the
3D tetrahedral bulk coordination cap `3 * A` is strictly smaller than the unscreened all-pairs
count `Nat.choose A 2` (with equality `3 * 7 = Nat.choose 7 2 = 21` at `A = 7`). -/
theorem three_mul_lt_choose_two_of_ge_eight {A : ℕ} (hA : 8 ≤ A) :
    6 * A < A * (A - 1) ∧ bulkTetrahedralBonds A < Nat.choose A 2 := by
  unfold bulkTetrahedralBonds
  have h1 : 6 * A < A * (A - 1) := by
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hA
    have hd : (8 + d) - 1 = 7 + d := by omega
    rw [hd]
    nlinarith
  have h2 : 2 * Nat.choose A 2 = A * (A - 1) := two_mul_choose_two A
  exact ⟨h1, by omega⟩

/-- **Strict Quadratic Blowup `6 * A < A * (A - 1)` and `6 * A < C(A, 2)` for `A ≥ 14`
(`six_mul_lt_choose_two_of_ge_fourteen`):**
For every `A ≥ 14`, both `6 * A < A * (A - 1)` and the doubled FCC/coordination bound
`12 * A < A * (A - 1)` (equivalently `6 * A < Nat.choose A 2`) hold strictly. -/
theorem six_mul_lt_choose_two_of_ge_fourteen {A : ℕ} (hA : 14 ≤ A) :
    6 * A < A * (A - 1) ∧ 12 * A < A * (A - 1) ∧ 6 * A < Nat.choose A 2 := by
  have h12 : 12 * A < A * (A - 1) := by
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hA
    have hd : (14 + d) - 1 = 13 + d := by omega
    rw [hd]
    nlinarith
  have h2 : 2 * Nat.choose A 2 = A * (A - 1) := two_mul_choose_two A
  exact ⟨by omega, h12, by omega⟩

/-- **Heavy-Nuclide All-Pairs vs 3D Tetrahedral vs `1D` Chain Bond-Count Certificate:**
Exact integer bond counts at ${}^{12}\mathrm{C}$, ${}^{16}\mathrm{O}$, ${}^{40}\mathrm{Ca}$,
${}^{56}\mathrm{Fe}$, ${}^{208}\mathrm{Pb}$, and ${}^{238}\mathrm{U}$, certifying the `39.5×`
all-pairs over-counting at ${}^{238}\mathrm{U}$ (`28203` pairs vs `714` bulk tetrahedral cap and
`237` open-chain bonds). -/
theorem benchmark_nuclide_bond_counts :
    (chain1DBonds 12, bulkTetrahedralBonds 12, Nat.choose 12 2) = (11, 36, 66) ∧
      (chain1DBonds 16, bulkTetrahedralBonds 16, Nat.choose 16 2) = (15, 48, 120) ∧
      (chain1DBonds 40, bulkTetrahedralBonds 40, Nat.choose 40 2) = (39, 120, 780) ∧
      (chain1DBonds 56, bulkTetrahedralBonds 56, Nat.choose 56 2) = (55, 168, 1540) ∧
      (chain1DBonds 208, bulkTetrahedralBonds 208, Nat.choose 208 2) = (207, 624, 21528) ∧
      (chain1DBonds 238, bulkTetrahedralBonds 238, Nat.choose 238 2) = (237, 714, 28203) := by
  unfold chain1DBonds bulkTetrahedralBonds
  have c12 : 2 * Nat.choose 12 2 = 12 * (12 - 1) := two_mul_choose_two 12
  have c16 : 2 * Nat.choose 16 2 = 16 * (16 - 1) := two_mul_choose_two 16
  have c40 : 2 * Nat.choose 40 2 = 40 * (40 - 1) := two_mul_choose_two 40
  have c56 : 2 * Nat.choose 56 2 = 56 * (56 - 1) := two_mul_choose_two 56
  have c208 : 2 * Nat.choose 208 2 = 208 * (208 - 1) := two_mul_choose_two 208
  have c238 : 2 * Nat.choose 238 2 = 238 * (238 - 1) := two_mul_choose_two 238
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (simp only [Prod.mk.injEq]; refine ⟨trivial, trivial, by omega⟩)

/-- Division-free 3D close-packed tetrahedral coordination polynomial along $A = u^3$ over
`[CommRing R]`: $N_{\mathrm{bonds}}^{(3\mathrm{D})}(u^3) = 3 u^3 (1 - u^{-1}) = 3 u^3 - 3 u^2$. -/
def threeDSimplexBondsCube {R : Type*} [CommRing R] (u : R) : R :=
  3 * u ^ 3 - 3 * u ^ 2

/-- **3D Simplex Surface-Deficit Factorization & Monomer Vanishing over `[CommRing R]`:**
`threeDSimplexBondsCube u = 3 * u ^ 2 * (u - 1)`, vanishing identically at the single-nucleon
monomer $u = 1$ ($A = 1$) and carrying pure surface deficit $3 u^2 = 3 A^{2/3}$ below `3 * u ^ 3`. -/
theorem threeDSimplexBondsCube_factored_and_monomer {R : Type*} [CommRing R] (u : R) :
    threeDSimplexBondsCube u = 3 * u ^ 2 * (u - 1) ∧
      threeDSimplexBondsCube (1 : R) = 0 ∧
      3 * u ^ 3 - threeDSimplexBondsCube u = 3 * u ^ 2 := by
  unfold threeDSimplexBondsCube
  exact ⟨by ring, by ring, by ring⟩

/-- **Strict Positivity & Upper Saturation of `threeDSimplexBondsCube` over `[IsStrictOrderedRing R]`:**
Whenever $1 < u$, `0 < threeDSimplexBondsCube u` and `threeDSimplexBondsCube u < 3 * u ^ 3`. -/
theorem threeDSimplexBondsCube_pos_and_lt_bulk
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u : R} (hu : 1 < u) :
    0 < threeDSimplexBondsCube u ∧ threeDSimplexBondsCube u < 3 * u ^ 3 := by
  have hfac : threeDSimplexBondsCube u = 3 * u ^ 2 * (u - 1) := by
    unfold threeDSimplexBondsCube; ring
  have hu0 : 0 < u := lt_trans zero_lt_one hu
  have hu_sub : 0 < u - 1 := sub_pos.mpr hu
  have hpos : 0 < 3 * u ^ 2 * (u - 1) := by positivity
  have hsurf : 0 < 3 * u ^ 2 := by positivity
  have hdef : 3 * u ^ 3 - threeDSimplexBondsCube u = 3 * u ^ 2 := by
    unfold threeDSimplexBondsCube; ring
  exact ⟨hfac ▸ hpos, by linarith⟩

end TetrahedralCoordinationAndLinearSaturation

/-! ## §2. Exact Young-Diagram Content-Sum Isospin Quadratic Identity -/

section YoungContentSumIdentities

/-- Exact finite-row Young content sum $\sum_{j=0}^{L-1} (j - \mathrm{rowIdx}) \in \mathbb{Z}$
for `0`-indexed row `rowIdx` of length `L : ℕ`. -/
def youngRowContentSum (rowIdx : ℕ) : ℕ → ℤ
  | 0 => 0
  | L + 1 => youngRowContentSum rowIdx L + ((L : ℤ) - (rowIdx : ℤ))

/-- Exact 2-row finite Young content sum $C_2(r_0, r_1) = \sum_{\square \in (r_0, r_1)} c(\square)$. -/
def youngContentSum2 (r₀ r₁ : ℕ) : ℤ :=
  youngRowContentSum 0 r₀ + youngRowContentSum 1 r₁

/-- Exact 4-row finite `SU(4)` Young content sum
$C_2(r_0, r_1, r_2, r_3) = \sum_{i=0}^{3} \sum_{j=0}^{r_i - 1} (j - i)$. -/
def youngContentSum4 (r₀ r₁ r₂ r₃ : ℕ) : ℤ :=
  youngRowContentSum 0 r₀ + youngRowContentSum 1 r₁ +
    youngRowContentSum 2 r₂ + youngRowContentSum 3 r₃

/-- **Closed-Form Row Content Sum (`two_mul_youngRowContentSum_eq`):**
For every `0`-indexed row `rowIdx` and row length `L : ℕ`,
`2 * youngRowContentSum rowIdx L = L * (L - 1) - 2 * rowIdx * L` over `ℤ`. -/
theorem two_mul_youngRowContentSum_eq (rowIdx L : ℕ) :
    2 * youngRowContentSum rowIdx L =
      (L : ℤ) * ((L : ℤ) - 1) - 2 * (rowIdx : ℤ) * (L : ℤ) := by
  induction L with
  | zero =>
    simp [youngRowContentSum]
  | succ k ih =>
    rw [youngRowContentSum, mul_add, ih]
    push_cast
    ring

/-- Cleared-denominator `2×` row content polynomial `L * (L - 1) - 2 * rowIdx * L` over `[CommRing R]`. -/
def twoRowContent {R : Type*} [CommRing R] (rowIdx L : R) : R :=
  L * (L - 1) - 2 * rowIdx * L

/-- Cleared-denominator `2×` horizontal (row-symmetric Casimir) content polynomial `L * (L - 1)`
over `[CommRing R]`. -/
def twoRowSqContent {R : Type*} [CommRing R] (L : R) : R :=
  L * (L - 1)

/-- Cleared-denominator `2×` 2-row Young content sum over `[CommRing R]`. -/
def twoContentSum2 {R : Type*} [CommRing R] (r₀ r₁ : R) : R :=
  twoRowContent 0 r₀ + twoRowContent 1 r₁

/-- Cleared-denominator `2×` 2-row horizontal Casimir content sum over `[CommRing R]`. -/
def twoRowSqSum2 {R : Type*} [CommRing R] (r₀ r₁ : R) : R :=
  twoRowSqContent r₀ + twoRowSqContent r₁

/-- Cleared-denominator `2×` 4-row `SU(4)` Young content sum over `[CommRing R]`. -/
def twoContentSum4 {R : Type*} [CommRing R] (r₀ r₁ r₂ r₃ : R) : R :=
  twoRowContent 0 r₀ + twoRowContent 1 r₁ + twoRowContent 2 r₂ + twoRowContent 3 r₃

/-- Cleared-denominator `2×` 4-row `SU(4)` horizontal Casimir content sum over `[CommRing R]`. -/
def twoRowSqSum4 {R : Type*} [CommRing R] (r₀ r₁ r₂ r₃ : R) : R :=
  twoRowSqContent r₀ + twoRowSqContent r₁ + twoRowSqContent r₂ + twoRowSqContent r₃

/-- **Exact Bridge from Finite Box Sums to `[CommRing ℤ]` Polynomials (`two_mul_youngContentSum_bridge`):**
Twice the recursive box-by-box content sums `youngContentSum2` and `youngContentSum4` coincide
identically with `twoContentSum2` and `twoContentSum4` over `ℤ`. -/
theorem two_mul_youngContentSum_bridge (r₀ r₁ r₂ r₃ : ℕ) :
    2 * youngContentSum2 r₀ r₁ = twoContentSum2 (r₀ : ℤ) (r₁ : ℤ) ∧
      2 * youngContentSum4 r₀ r₁ r₂ r₃ =
        twoContentSum4 (r₀ : ℤ) (r₁ : ℤ) (r₂ : ℤ) (r₃ : ℤ) := by
  constructor
  · unfold youngContentSum2 twoContentSum2 twoRowContent
    rw [mul_add, two_mul_youngRowContentSum_eq, two_mul_youngRowContentSum_eq]
    push_cast
    ring
  · unfold youngContentSum4 twoContentSum4 twoRowContent
    have h0 := two_mul_youngRowContentSum_eq 0 r₀
    have h1 := two_mul_youngRowContentSum_eq 1 r₁
    have h2 := two_mul_youngRowContentSum_eq 2 r₂
    have h3 := two_mul_youngRowContentSum_eq 3 r₃
    push_cast at h0 h1 h2 h3 ⊢
    linarith

/-- **`3A`-Quark 2-Row Isospin Content-Sum Quadratic Identity (`9/4 (N - Z)^2` Law over `[CommRing R]`):**
For any even-mass isobar `Z + N = 2 * k` in a commutative ring `R`:
1. Four times the horizontal content-sum excess of `(3 * N, 3 * Z)` over `(3 * k, 3 * k)` equals
   `9 * (N - Z) ^ 2` (`ΔC_2^{horiz} = (9/4)(N - Z)^2`);
2. Four times the full Young content-sum excess (including row-index shift `-i · λ_i` on sorted
   rows `3 * N ≥ 3 * Z`) equals `9 * (N - Z) ^ 2 + 6 * (N - Z)`. -/
theorem four_mul_quark_twoRow_content_diff_eq
    {R : Type*} [CommRing R] (Z N k : R) (hk : Z + N = 2 * k) :
    2 * (twoRowSqSum2 (3 * N) (3 * Z) - twoRowSqSum2 (3 * k) (3 * k)) =
        9 * (N - Z) ^ 2 ∧
      2 * (twoContentSum2 (3 * N) (3 * Z) - twoContentSum2 (3 * k) (3 * k)) =
        9 * (N - Z) ^ 2 + 6 * (N - Z) := by
  unfold twoRowSqSum2 twoContentSum2 twoRowSqContent twoRowContent
  have hk2 : 2 * k = Z + N := hk.symm
  constructor
  · calc
      2 * (3 * N * (3 * N - 1) + 3 * Z * (3 * Z - 1) -
          (3 * k * (3 * k - 1) + 3 * k * (3 * k - 1)))
        = 18 * N ^ 2 + 18 * Z ^ 2 - 6 * (Z + N) - 9 * (2 * k) ^ 2 + 6 * (2 * k) := by ring
      _ = 18 * N ^ 2 + 18 * Z ^ 2 - 6 * (Z + N) - 9 * (Z + N) ^ 2 + 6 * (Z + N) := by rw [hk2]
      _ = 9 * (N - Z) ^ 2 := by ring
  · calc
      2 * (3 * N * (3 * N - 1) - 2 * 0 * (3 * N) + (3 * Z * (3 * Z - 1) - 2 * 1 * (3 * Z)) -
          (3 * k * (3 * k - 1) - 2 * 0 * (3 * k) + (3 * k * (3 * k - 1) - 2 * 1 * (3 * k))))
        = 18 * N ^ 2 + 18 * Z ^ 2 - 6 * N - 18 * Z - 9 * (2 * k) ^ 2 + 12 * (2 * k) := by ring
      _ = 18 * N ^ 2 + 18 * Z ^ 2 - 6 * N - 18 * Z - 9 * (Z + N) ^ 2 + 12 * (Z + N) := by rw [hk2]
      _ = 9 * (N - Z) ^ 2 + 6 * (N - Z) := by ring

/-- **4-Row Spin-Paired `3A`-Quark `SU(4)` Content-Sum Quadratic Identity over `[CommRing R]`:**
For spin-paired even-even counts `N = 2 * n`, `Z = 2 * z`, and `n + z = 2 * m` (`A = 4 * m`),
comparing the sorted 4-row `SU(4)` diagram `(3 * n, 3 * n, 3 * z, 3 * z)` against the symmetric
quartet diagram `(3 * m, 3 * m, 3 * m, 3 * m)`:
1. `4 * (twoRowSqSum4 ... - twoRowSqSum4_sym) = 9 * (N - Z) ^ 2` (`8 * ΔC_2^{horiz} = 9 (N - Z)^2`,
   so summed across both spin projections `4 * (2 * ΔC_2^{horiz}) = 9 (N - Z)^2`);
2. `4 * (twoContentSum4 ... - twoContentSum4_sym) = 9 * (N - Z) ^ 2 + 24 * (N - Z)`. -/
theorem four_mul_quark_fourRow_spinPaired_content_diff_eq
    {R : Type*} [CommRing R] (z n m Z N : R)
    (hZ : Z = 2 * z) (hN : N = 2 * n) (hm : z + n = 2 * m) :
    4 * (twoRowSqSum4 (3 * n) (3 * n) (3 * z) (3 * z) -
          twoRowSqSum4 (3 * m) (3 * m) (3 * m) (3 * m)) =
        9 * (N - Z) ^ 2 ∧
      4 * (twoContentSum4 (3 * n) (3 * n) (3 * z) (3 * z) -
          twoContentSum4 (3 * m) (3 * m) (3 * m) (3 * m)) =
        9 * (N - Z) ^ 2 + 24 * (N - Z) := by
  unfold twoRowSqSum4 twoContentSum4 twoRowSqContent twoRowContent
  subst hZ hN
  have hm2 : 2 * m = z + n := hm.symm
  constructor
  · calc
      4 * (3 * n * (3 * n - 1) + 3 * n * (3 * n - 1) + 3 * z * (3 * z - 1) +
            3 * z * (3 * z - 1) -
          (3 * m * (3 * m - 1) + 3 * m * (3 * m - 1) + 3 * m * (3 * m - 1) +
            3 * m * (3 * m - 1)))
        = 72 * n ^ 2 + 72 * z ^ 2 - 24 * (z + n) - 36 * (2 * m) ^ 2 + 24 * (2 * m) := by ring
      _ = 72 * n ^ 2 + 72 * z ^ 2 - 24 * (z + n) - 36 * (z + n) ^ 2 + 24 * (z + n) := by rw [hm2]
      _ = 9 * (2 * n - 2 * z) ^ 2 := by ring
  · calc
      4 * (3 * n * (3 * n - 1) - 2 * 0 * (3 * n) + (3 * n * (3 * n - 1) - 2 * 1 * (3 * n)) +
            (3 * z * (3 * z - 1) - 2 * 2 * (3 * z)) + (3 * z * (3 * z - 1) - 2 * 3 * (3 * z)) -
          (3 * m * (3 * m - 1) - 2 * 0 * (3 * m) + (3 * m * (3 * m - 1) - 2 * 1 * (3 * m)) +
            (3 * m * (3 * m - 1) - 2 * 2 * (3 * m)) + (3 * m * (3 * m - 1) - 2 * 3 * (3 * m))))
        = 72 * n ^ 2 + 72 * z ^ 2 - 48 * n - 144 * z - 36 * (2 * m) ^ 2 + 96 * (2 * m) := by ring
      _ = 72 * n ^ 2 + 72 * z ^ 2 - 48 * n - 144 * z - 36 * (z + n) ^ 2 + 96 * (z + n) := by rw [hm2]
      _ = 9 * (2 * n - 2 * z) ^ 2 + 24 * (2 * n - 2 * z) := by ring

/-- **4-Row Spin-Paired Nucleon `SU(4)` Content-Sum Quadratic Identity over `[CommRing R]`:**
At nucleon level $\lambda_{\mathrm{nuc}} = (n_\uparrow, n_\downarrow, p_\uparrow, p_\downarrow) = (n, n, z, z)$
vs $(m, m, m, m)$ for $N = 2 n$, $Z = 2 z$, $n + z = 2 m$:
1. `4 * (twoRowSqSum4 n n z z - twoRowSqSum4 m m m m) = (N - Z) ^ 2`;
2. `4 * (twoContentSum4 n n z z - twoContentSum4 m m m m) = (N - Z) ^ 2 + 8 * (N - Z)`. -/
theorem four_mul_nucleon_fourRow_spinPaired_content_diff_eq
    {R : Type*} [CommRing R] (z n m Z N : R)
    (hZ : Z = 2 * z) (hN : N = 2 * n) (hm : z + n = 2 * m) :
    4 * (twoRowSqSum4 n n z z - twoRowSqSum4 m m m m) = (N - Z) ^ 2 ∧
      4 * (twoContentSum4 n n z z - twoContentSum4 m m m m) =
        (N - Z) ^ 2 + 8 * (N - Z) := by
  unfold twoRowSqSum4 twoContentSum4 twoRowSqContent twoRowContent
  subst hZ hN
  have hm2 : 2 * m = z + n := hm.symm
  constructor
  · calc
      4 * (n * (n - 1) + n * (n - 1) + z * (z - 1) + z * (z - 1) -
          (m * (m - 1) + m * (m - 1) + m * (m - 1) + m * (m - 1)))
        = 8 * n ^ 2 + 8 * z ^ 2 - 8 * (z + n) - 4 * (2 * m) ^ 2 + 8 * (2 * m) := by ring
      _ = 8 * n ^ 2 + 8 * z ^ 2 - 8 * (z + n) - 4 * (z + n) ^ 2 + 8 * (z + n) := by rw [hm2]
      _ = (2 * n - 2 * z) ^ 2 := by ring
  · calc
      4 * (n * (n - 1) - 2 * 0 * n + (n * (n - 1) - 2 * 1 * n) +
            (z * (z - 1) - 2 * 2 * z) + (z * (z - 1) - 2 * 3 * z) -
          (m * (m - 1) - 2 * 0 * m + (m * (m - 1) - 2 * 1 * m) +
            (m * (m - 1) - 2 * 2 * m) + (m * (m - 1) - 2 * 3 * m)))
        = 8 * n ^ 2 + 8 * z ^ 2 - 16 * n - 48 * z - 4 * (2 * m) ^ 2 + 32 * (2 * m) := by ring
      _ = 8 * n ^ 2 + 8 * z ^ 2 - 16 * n - 48 * z - 4 * (z + n) ^ 2 + 32 * (z + n) := by rw [hm2]
      _ = (2 * n - 2 * z) ^ 2 + 8 * (2 * n - 2 * z) := by ring

/-- **Parity-Free 4-Row `SU(4)` Content-Sum Quadratic Identity over ANY `[CommRing R]`:**
For *arbitrary* `Z, N : R` (without evenness or divisibility assumptions), comparing the `4`-cleared
4-row `3A`-quark diagram `(6 * N, 6 * N, 6 * Z, 6 * Z)` against the symmetric `(3 * (N + Z), ...)`
diagram yields identically `36 * (N - Z) ^ 2` (`= 16 * (9 / 4) * (N - Z)^2`) on horizontal contents
and `36 * (N - Z) ^ 2 + 24 * (N - Z)` on full Young contents. -/
theorem parity_free_fourRow_quark_content_diff_eq {R : Type*} [CommRing R] (Z N : R) :
    twoRowSqSum4 (6 * N) (6 * N) (6 * Z) (6 * Z) -
        twoRowSqSum4 (3 * (N + Z)) (3 * (N + Z)) (3 * (N + Z)) (3 * (N + Z)) =
      36 * (N - Z) ^ 2 ∧
    twoContentSum4 (6 * N) (6 * N) (6 * Z) (6 * Z) -
        twoContentSum4 (3 * (N + Z)) (3 * (N + Z)) (3 * (N + Z)) (3 * (N + Z)) =
      36 * (N - Z) ^ 2 + 24 * (N - Z) := by
  unfold twoRowSqSum4 twoContentSum4 twoRowSqContent twoRowContent
  exact ⟨by ring, by ring⟩

/-- **Exact Integer Finite-Partition Content-Sum Certificate on ${}^{56}\mathrm{Fe}$ and ${}^{208}\mathrm{Pb}$:**
Verifies on the actual `ℕ → ℤ` box sums `youngContentSum4` and `youngContentSum2`:
- ${}^{56}\mathrm{Fe}$ ($Z = 26, N = 30$): `8 * ΔC_2(3n,3n,3z,3z) = 240 = 9 * 4^2 + 24 * 4` and
  `4 * ΔC_2(3N,3Z) = 168 = 9 * 4^2 + 6 * 4`;
- ${}^{208}\mathrm{Pb}$ ($Z = 82, N = 126$): `8 * ΔC_2(3n,3n,3z,3z) = 18480 = 9 * 44^2 + 24 * 44`
  and `4 * ΔC_2(3N,3Z) = 17688 = 9 * 44^2 + 6 * 44`. -/
theorem benchmark_fe56_pb208_young_content_certificates :
    8 * (youngContentSum4 45 45 39 39 - youngContentSum4 42 42 42 42) =
        9 * (30 - 26 : ℤ) ^ 2 + 24 * (30 - 26 : ℤ) ∧
      4 * (youngContentSum2 90 78 - youngContentSum2 84 84) =
        9 * (30 - 26 : ℤ) ^ 2 + 6 * (30 - 26 : ℤ) ∧
      8 * (youngContentSum4 189 189 123 123 - youngContentSum4 156 156 156 156) =
        9 * (126 - 82 : ℤ) ^ 2 + 24 * (126 - 82 : ℤ) ∧
      4 * (youngContentSum2 378 246 - youngContentSum2 312 312) =
        9 * (126 - 82 : ℤ) ^ 2 + 6 * (126 - 82 : ℤ) := by
  have hfe4_a := (two_mul_youngContentSum_bridge 45 45 39 39).2
  have hfe4_b := (two_mul_youngContentSum_bridge 42 42 42 42).2
  have hfe2_a := (two_mul_youngContentSum_bridge 90 78 0 0).1
  have hfe2_b := (two_mul_youngContentSum_bridge 84 84 0 0).1
  have hpb4_a := (two_mul_youngContentSum_bridge 189 189 123 123).2
  have hpb4_b := (two_mul_youngContentSum_bridge 156 156 156 156).2
  have hpb2_a := (two_mul_youngContentSum_bridge 378 246 0 0).1
  have hpb2_b := (two_mul_youngContentSum_bridge 312 312 0 0).1
  unfold twoContentSum4 twoContentSum2 twoRowContent at *
  norm_num at hfe4_a hfe4_b hfe2_a hfe2_b hpb4_a hpb4_b hpb2_a hpb2_b ⊢
  omega

end YoungContentSumIdentities

/-! ## §3. Pauli Content-Sum Positivity (`= 0 ↔ N = Z`) & Spurious `f_nn` Sign Refutation -/

section PauliSymmetryPositivityAndSpuriousSignRefutation

/-- **Strict Nonnegativity & Zero-Iff-Symmetric Theorem (`pauli_content_excess_nonneg_and_zero_iff`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. The horizontal Casimir excess `9 * (N - Z) ^ 2` is nonnegative for *all* `Z, N : R`, and equals
   `0` **if and only if** `N = Z`;
2. On sorted rows `Z ≤ N`, the full 4-row `SU(4)` Young content-sum excess
   `9 * (N - Z) ^ 2 + 24 * (N - Z)` is nonnegative and equals `0` **if and only if** `N = Z`
   (strictly positive whenever `Z < N`). -/
theorem pauli_content_excess_nonneg_and_zero_iff
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Z N : R) :
    (0 ≤ 9 * (N - Z) ^ 2 ∧ (9 * (N - Z) ^ 2 = 0 ↔ N = Z)) ∧
      (Z ≤ N →
        0 ≤ 9 * (N - Z) ^ 2 + 24 * (N - Z) ∧
          (9 * (N - Z) ^ 2 + 24 * (N - Z) = 0 ↔ N = Z)) := by
  refine ⟨⟨by positivity, ?_⟩, ?_⟩
  · constructor
    · intro h0
      have hsq : (N - Z) ^ 2 = 0 := by
        rcases mul_eq_zero.mp h0 with h9 | hsq
        · norm_num at h9
        · exact hsq
      have hsub : N - Z = 0 := sq_eq_zero_iff.mp hsq
      linarith
    · intro hEq
      rw [hEq, sub_self]
      ring
  · intro hZN
    have hd : 0 ≤ N - Z := sub_nonneg.mpr hZN
    refine ⟨by positivity, ?_⟩
    constructor
    · intro h0
      by_contra hne
      have hlt : Z < N := lt_of_le_of_ne hZN (Ne.symm hne)
      have hd_pos : 0 < N - Z := sub_pos.mpr hlt
      have hpos : 0 < 9 * (N - Z) ^ 2 + 24 * (N - Z) := by positivity
      linarith
    · intro hEq
      rw [hEq, sub_self]
      ring

/-- Cleared-`2` all-pairs strong binding polynomial
`2 * B_allpairs(Z, N) = b_pp * Z * (Z - 1) + 2 * b_pn * Z * N + b_nn * N * (N - 1)` over `[CommRing R]`. -/
def twoAllPairsBinding {R : Type*} [CommRing R] (bpp bpn bnn Z N : R) : R :=
  bpp * Z * (Z - 1) + 2 * bpn * Z * N + bnn * N * (N - 1)

/-- **Algebraic Refutation of the Spurious Attractive `f_nn = z_D - h_0` Sign (`spurious_nn_allpairs_overbinds_asymmetry`):**
In `borromean_binding_recompute.py`, setting `f_pp = f_pn = z_D` and `f_nn = z_D - h_0` (`h_0 > 0`)
makes per-pair `nn` attraction strictly stronger than `pp` and `pn` (`b_pp = b_pn < b_nn`).
Along any fixed even isobar `A = 2 * m` (`1 ≤ m`) shifted from symmetric `(m, m)` to neutron-rich
`(m - d, m + d)` (`0 < d`), the cleared all-pairs binding satisfies the exact identity
`twoAllPairsBinding bpn bpn bnn (m - d) (m + d) - twoAllPairsBinding bpn bpn bnn m m = (bnn - bpn) * d * (2 * m + d - 1)`,
which is **strictly positive** (`> 0`) whenever `bpn < bnn`, `1 ≤ m`, and `0 < d` — proving that
neutron excess *increases* `OLD` strong binding instead of incurring the positive Pauli Young
content-sum penalty `-aSym * (2 * d) ^ 2 < 0`! -/
theorem spurious_nn_allpairs_overbinds_asymmetry
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (bpn bnn m d aSym : R)
    (hb : bpn < bnn) (hm : 1 ≤ m) (hd : 0 < d) (ha : 0 < aSym) :
    twoAllPairsBinding bpn bpn bnn (m - d) (m + d) - twoAllPairsBinding bpn bpn bnn m m =
        (bnn - bpn) * d * (2 * m + d - 1) ∧
      0 < twoAllPairsBinding bpn bpn bnn (m - d) (m + d) - twoAllPairsBinding bpn bpn bnn m m ∧
      -aSym * ((m + d) - (m - d)) ^ 2 < 0 := by
  have hdiff :
      twoAllPairsBinding bpn bpn bnn (m - d) (m + d) - twoAllPairsBinding bpn bpn bnn m m =
        (bnn - bpn) * d * (2 * m + d - 1) := by
    unfold twoAllPairsBinding
    ring
  have hb_pos : 0 < bnn - bpn := sub_pos.mpr hb
  have hm_pos : 0 < 2 * m + d - 1 := by linarith
  have hspur_pos : 0 < (bnn - bpn) * d * (2 * m + d - 1) := by positivity
  have hpauli : -aSym * ((m + d) - (m - d)) ^ 2 = -(4 * aSym * d ^ 2) := by ring
  have hpauli_pos : 0 < 4 * aSym * d ^ 2 := by positivity
  exact ⟨hdiff, hdiff ▸ hspur_pos, by linarith⟩

end PauliSymmetryPositivityAndSpuriousSignRefutation

end QOU.Nuclear.TetrahedralAlphaSimplexCoordination
