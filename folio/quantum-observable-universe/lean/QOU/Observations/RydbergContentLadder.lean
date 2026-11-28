import HeckeTemperleyLieb.MurphyProductTwist
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Field.Basic

/-!
# QOU.Observations.RydbergContentLadder — where an exact `n²` lives in the Hecke setting

Research file for bean `qou-ezhl` (derive `E_n ∝ 1/n²` for every `n`, even `n`
included, with no identification chosen to match).

**What this file proves (sorry-free).**

1. *The exact `n²` is a content sum.*  For a two-row partition `λ = (a, b)` the
   sum of contents `c(λ) = Σ_{i<a} i + Σ_{i<b} (i - 1)` satisfies
   `4 c(λ) - k² + 4k + 1 = (a - b + 1)²`,  `k = a + b`.
   Since `n := a - b + 1` is the dimension of the `sl₂` irrep `V_{(a-b)/2}`,
   this is Pauli's `4C + 1 = n²` with `C = j(j+1)` read off the Hecke side:
   the content sum is the exponent of the full-twist eigenvalue on the Specht
   module `S^λ` of `H_k(q)`: the full twist `Δ² = L_0 ⋯ L_{k-1}` acts there by the scalar
   `q^{2c(λ)}` (`murphyProd_twoRow_pauli`, built on Ram's Thm 4.1 as proved in
   `HeckeTemperleyLieb.QJucysMurphyEigen`).  The exponent is an integer, so it
   is **independent of `q`**: no deformation of `n²`.
2. *Every `n ≥ 1` occurs*, even `n` included: `λ = (n - 1, 0)` gives `n²`.
   (Route R3, `n = 2k + 1`, reached odd `n` only.)
3. *Pauli relation ⇒ Rydberg.*  If a level energy satisfies
   `E · (4C + 1) = -κ`, then `E_n = -κ / n²` exactly.  This is a
   **conditional**: the Pauli relation itself is the open step (see below).
4. *No-go for the quantum-dimension route.*  Replacing `n` by the quantum
   dimension `[n]_q` (the `q`-deformed Runge–Lenz / `U_q(so(4))` reading)
   gives `E_2 / E_1 = 1 / (q + q⁻¹)²`, which equals the Rydberg `1/4` only at
   `q = 1`.  So a naive `q`-deformed `so(4)` does **not** give `1/n²` at the
   proton pin; it gives `1/[n]_q²`, which decays like `q^{-2n}` (a geometric
   ladder again, cf. `geometric_ne_rydberg`).

**What stays open.**  Why the energy is `-κ / (4C + 1)`: classically this is
Pauli's Runge–Lenz norm identity, or Fock's map of the Coulomb problem onto
free motion on `S³ = SU(2)`, whose Laplacian has eigenvalue `n² - 1` on
`V_j ⊗ V_j*` (degeneracy `n²`, the self-square of one irrep, no second `SU(2)`).
No empirical value enters this file.
-/

namespace QOU.Observations.RydbergContentLadder

open Finset

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Content sum of the two-row Young diagram `(a, b)`: row 1 has contents
`0, …, a-1`, row 2 has contents `-1, …, b-2`. -/
def contentSum (a b : ℕ) : ℤ :=
  (∑ i ∈ range a, (i : ℤ)) + ∑ i ∈ range b, ((i : ℤ) - 1)

lemma two_sum_range_id (m : ℕ) : 2 * (∑ i ∈ range m, (i : ℤ)) = (m : ℤ) * (m - 1) := by
  induction m with
  | zero => simp
  | succ k ih => rw [sum_range_succ, mul_add, ih]; push_cast; ring

lemma two_sum_range_pred (m : ℕ) :
    2 * (∑ i ∈ range m, ((i : ℤ) - 1)) = (m : ℤ) * (m - 3) := by
  induction m with
  | zero => simp
  | succ k ih => rw [sum_range_succ, mul_add, ih]; push_cast; ring

/-- **Pauli's `4C + 1 = n²` from the Hecke content sum.**  With `k = a + b`
boxes and `n = a - b + 1`, the shifted content sum is exactly `n²`. -/
theorem four_contentSum_two_row (a b : ℕ) :
    4 * contentSum a b - ((a : ℤ) + b) ^ 2 + 4 * ((a : ℤ) + b) + 1
      = ((a : ℤ) - b + 1) ^ 2 := by
  have h1 := two_sum_range_id a
  have h2 := two_sum_range_pred b
  unfold contentSum
  nlinarith [h1, h2]

/-- The Casimir `C(λ) = c(λ) - k²/4 + k`, carried as `4C` to stay in `ℤ`. -/
def fourCasimir (a b : ℕ) : ℤ := 4 * contentSum a b - ((a : ℤ) + b) ^ 2 + 4 * ((a : ℤ) + b)

theorem fourCasimir_add_one (a b : ℕ) : fourCasimir a b + 1 = ((a : ℤ) - b + 1) ^ 2 := by
  unfold fourCasimir; linarith [four_contentSum_two_row a b]

/-- **Every principal number occurs, even ones included.**  The one-row
diagram `(n - 1)` has `4C + 1 = n²`. -/
theorem every_n_occurs (n : ℕ) (hn : 1 ≤ n) : fourCasimir (n - 1) 0 + 1 = (n : ℤ) ^ 2 := by
  rw [fourCasimir_add_one]
  have : ((n - 1 : ℕ) : ℤ) = (n : ℤ) - 1 := by push_cast [Nat.cast_sub hn]; ring
  rw [this]; push_cast; ring

/-- **Pauli relation ⇒ Rydberg ladder (conditional).**  If the level energy
of the diagram `(n-1)` satisfies `E n · (4C + 1) = -κ`, then `E n = -κ / n²`. -/
theorem rydberg_of_pauli (κ : K) (E : ℕ → K)
    (pauli : ∀ n, 1 ≤ n → E n * ((fourCasimir (n - 1) 0 : K) + 1) = -κ) :
    ∀ n, 1 ≤ n → E n = -κ / (n : K) ^ 2 := by
  intro n hn
  have h := pauli n hn
  have hc : ((fourCasimir (n - 1) 0 : K) + 1) = (n : K) ^ 2 := by
    exact_mod_cast every_n_occurs n hn
  rw [hc] at h
  have hn0 : (n : K) ≠ 0 := by positivity
  field_simp; linarith

/-- The Rydberg ratio `E_n / E_1 = 1/n²` under the Pauli relation. -/
theorem rydberg_ratio_of_pauli (κ : K) (hκ : κ ≠ 0) (E : ℕ → K)
    (pauli : ∀ n, 1 ≤ n → E n * ((fourCasimir (n - 1) 0 : K) + 1) = -κ) :
    ∀ n, 1 ≤ n → E n / E 1 = 1 / (n : K) ^ 2 := by
  intro n hn
  rw [rydberg_of_pauli κ E pauli n hn, rydberg_of_pauli κ E pauli 1 le_rfl]
  have hn0 : (n : K) ≠ 0 := by positivity
  field_simp
  simp

/-- **No-go for the quantum-dimension route.**  The quantum-dimension ladder
`E_n ∝ 1/[n]_q²` has `E_2/E_1 = 1/[2]_q² = 1/(q + q⁻¹)²`, which is the
Rydberg `1/4` only at `q = 1`. -/
theorem qdim_ladder_ne_rydberg (q : K) (hq : 0 < q) (hq1 : q ≠ 1) :
    1 / (q + q⁻¹) ^ 2 ≠ 1 / 4 := by
  intro h
  have hq0 : q ≠ 0 := hq.ne'
  field_simp at h
  -- h : q ^ 2 * 4 = (q ^ 2 + 1) ^ 2, i.e. (q² - 1)² = 0
  have h2 : (q ^ 2 - 1) ^ 2 = 0 := by nlinarith [h]
  have h3 : q ^ 2 = 1 := by
    have := pow_eq_zero_iff (n := 2) two_ne_zero |>.mp h2; linarith
  have h4 : (q - 1) * (q + 1) = 0 := by ring_nf; linarith
  rcases mul_eq_zero.mp h4 with h5 | h5
  · exact hq1 (by linarith)
  · linarith

/-- **The Hecke side of Pauli's `4C + 1 = n²`.**  For the two-row diagram `(a, b)` with
`a + b = n + 1` cells, the Murphy product `L_0 ⋯ L_n ∈ H_{n+1}(q)` acts on the seminormal
representation by the scalar `q^{2 c}`, and its integer exponent `c` satisfies
`4c − k² + 4k + 1 = (a − b + 1)²`, `k = a + b`.  No identification is chosen: `n = a − b + 1`
is the dimension of the `sl₂` irrep, and every `n ≥ 1` occurs. -/
theorem murphyProd_twoRow_pauli {F : Type*} [Field F] (q : F) (hq0 : q ≠ 0)
    (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (a b n : ℕ) (hab : b ≤ a)
    (hN : (YoungDiagram.ofRowLens [a, b] (by simpa using hab)).cells.card = n + 1) :
    QOU.SchurWeyl.SeminormalRep.seminormalRep q hq0 hq2 n hN
        (QOU.SchurWeyl.murphyProd F q q⁻¹ n n)
      = (q ^ (2 * contentSum a b)) • (1 : Matrix _ _ F)
    ∧ 4 * contentSum a b - ((a : ℤ) + b) ^ 2 + 4 * ((a : ℤ) + b) + 1 = ((a : ℤ) - b + 1) ^ 2 := by
  refine ⟨?_, four_contentSum_two_row a b⟩
  rw [QOU.SchurWeyl.SeminormalRep.seminormalRep_murphyProd q hq0 hq2 n hN]
  congr 3
  exact QOU.SchurWeyl.MurphyTwoRow.twoRow_content_sum a b

end QOU.Observations.RydbergContentLadder
