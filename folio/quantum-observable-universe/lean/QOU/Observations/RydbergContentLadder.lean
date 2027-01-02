import HeckeTemperleyLieb.MurphyProductTwist
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.FinCases
import QOU.Core.RingInverse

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
   `q^{2c(λ)}` (`murphyProd_twoRow_pauli`, built on Ram's Thm 3.22 as proved in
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
5. *No-go for the Kibler–Négadi ladder* `1/(4[j]_q[j+1]_q + 1)`: its `E_2/E_1` is `1/4`
   only at `q = 1` (`kn_ratio_ne_rydberg`).
6. *Pauli's two constraints on `End_k(R)`*: left and right multiplication by `J_a` with
   `Σ J_a² = c` give `L · M = 0` and `L² + M² = 4c` (`selfSquare_End_pauli`), checked on the
   spin-`½` Pauli matrices, where `L² + M² + 1 = 2²` (`spinHalf_selfSquare`).

**What stays open.**  Why the energy is `-κ / (4C + 1)`: classically this is
Pauli's Runge–Lenz norm identity, or Fock's map of the Coulomb problem onto
free motion on `S³ = SU(2)`, whose Laplacian has eigenvalue `n² - 1` on
`V_j ⊗ V_j*` (degeneracy `n²`, the self-square of one irrep, no second `SU(2)`).
No empirical value enters this file.
-/

namespace QOU.Observations.RydbergContentLadder

open Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `Ring.inverse` is injective at a unit (in a nontrivial ring). -/
private lemma eq_of_inverse_eq {R : Type*} [CommRing R] [Nontrivial R] {a b : R} (hb : IsUnit b)
    (h : Ring.inverse a = Ring.inverse b) : a = b := by
  by_cases ha : IsUnit a
  · obtain ⟨u, rfl⟩ := ha; obtain ⟨v, rfl⟩ := hb
    rw [Ring.inverse_unit, Ring.inverse_unit] at h
    exact congrArg _ (inv_inj.mp (Units.ext h))
  · rw [Ring.inverse_non_unit _ ha] at h
    exact absurd (h ▸ isUnit_ringInverse.mpr hb) not_isUnit_zero

/-- The inverse of a positive unit is positive. -/
private lemma inverse_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a : R} (ha : 0 < a) (hu : IsUnit a) : 0 < Ring.inverse a := by
  have h : a * Ring.inverse a = 1 := Ring.mul_inverse_cancel a hu
  exact (pos_iff_pos_of_mul_pos (h ▸ one_pos : 0 < a * Ring.inverse a)).mp ha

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
    ∀ n : ℕ, 1 ≤ n → IsUnit (n : K) → E n = -κ * Ring.inverse ((n : K) ^ 2) := by
  intro n hn hu
  have h := pauli n hn
  have hc : ((fourCasimir (n - 1) 0 : K) + 1) = (n : K) ^ 2 := by
    exact_mod_cast every_n_occurs n hn
  rw [hc] at h
  rw [← h, mul_assoc, Ring.mul_inverse_cancel _ (hu.pow 2), mul_one]

/-- The Rydberg ratio `E_n / E_1 = 1/n²` under the Pauli relation. -/
theorem rydberg_ratio_of_pauli (κ : K) (hκ : IsUnit κ) (E : ℕ → K)
    (pauli : ∀ n, 1 ≤ n → E n * ((fourCasimir (n - 1) 0 : K) + 1) = -κ) :
    ∀ n : ℕ, 1 ≤ n → IsUnit (n : K) → E n * Ring.inverse (E 1) = Ring.inverse ((n : K) ^ 2) := by
  intro n hn hu
  rw [rydberg_of_pauli κ E pauli n hn hu, rydberg_of_pauli κ E pauli 1 le_rfl (by simp)]
  have hk : κ * Ring.inverse κ = 1 := Ring.mul_inverse_cancel κ hκ
  rw [show Ring.inverse (-κ * Ring.inverse (((1 : ℕ) : K) ^ 2)) = -Ring.inverse κ from
    QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (by push_cast; simp only [one_pow, Ring.inverse_one]; linear_combination hk)]
  linear_combination Ring.inverse ((n : K) ^ 2) * hk

/-- **No-go for the quantum-dimension route.**  The quantum-dimension ladder
`E_n ∝ 1/[n]_q²` has `E_2/E_1 = 1/[2]_q² = 1/(q + q⁻¹)²`, which is the
Rydberg `1/4` only at `q = 1`. -/
theorem qdim_ladder_ne_rydberg (q : K) (hq : 0 < q) (hq1 : q ≠ 1) (hqu : IsUnit q)
    (h2 : IsUnit (2 : K)) :
    Ring.inverse ((q + Ring.inverse q) ^ 2) ≠ Ring.inverse 4 := by
  intro h
  have h4 : IsUnit (4 : K) := by
    rw [show (4 : K) = 2 * 2 by norm_num]; exact h2.mul h2
  have he := eq_of_inverse_eq h4 h
  have hi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hqu
  have h2' : (q ^ 2 - 1) ^ 2 = 0 := by
    linear_combination q ^ 2 * he + (-2 * q ^ 2 - q * Ring.inverse q - 1) * hi
  have h3 : q ^ 2 = 1 := by
    have := pow_eq_zero_iff (n := 2) two_ne_zero |>.mp h2'; linarith
  have h4' : (q - 1) * (q + 1) = 0 := by ring_nf; linarith
  rcases mul_eq_zero.mp h4' with h5 | h5
  · exact hq1 (by linarith)
  · linarith

/-! ## No-go for the Kibler–Négadi ladder

Kibler and Négadi (1991) put `E_j = E_0 / (4 [j]_q [j+1]_q + 1)` with `j = (n − 1)/2`, i.e. they
replace `4C + 1` by its `q`-deformation.  Write `q = s²`, so `[k/2]_q = (s^k − s^{−k})/(s² − s^{−2})`.
The ground state `n = 1` has level `1`; the first excited state `n = 2` has level `≠ 4` unless
`s = 1`.  So the ratio `E_2/E_1` is not the Rydberg `1/4` at any `q ≠ 1`. -/

/-- `[k/2]_q` with `q = s²`. -/
noncomputable def qHalfInt {F : Type*} [CommRing F] (s : F) (k : ℕ) : F :=
  (s ^ k - Ring.inverse s ^ k) * Ring.inverse (s ^ 2 - Ring.inverse s ^ 2)

/-- The Kibler–Négadi level `4 [j]_q [j+1]_q + 1`, `j = (n − 1)/2`. -/
noncomputable def knLevel {F : Type*} [CommRing F] (s : F) (n : ℕ) : F :=
  4 * qHalfInt s (n - 1) * qHalfInt s (n + 1) + 1

theorem knLevel_one {F : Type*} [CommRing F] (s : F) : knLevel s 1 = 1 := by
  simp [knLevel, qHalfInt]

/-- **No-go.**  For `s > 0`, `s ≠ 1`, the Kibler–Négadi level at `n = 2` is not `4 = 2²`.
Algebraically, `4[1/2]_q[3/2]_q + 1 − 4 = (s² − 1)⁴ / (s⁴ − 1)²`. -/
theorem knLevel_two_ne_four (s : K) (hs : 0 < s) (hs1 : s ≠ 1) (hsu : IsUnit s) :
    knLevel s 2 ≠ 4 := by
  intro h
  have ht : s ^ 2 ≠ 1 := by
    intro h2
    have : (s - 1) * (s + 1) = 0 := by ring_nf; linarith
    rcases mul_eq_zero.mp this with h3 | h3
    · exact hs1 (by linarith)
    · linarith
  unfold knLevel qHalfInt at h
  simp only [show (2:ℕ) - 1 = 1 from rfl, show (2:ℕ)+1 = 3 from rfl, pow_one] at h
  set si := Ring.inverse s with hsi_def
  have hsi : s * si = 1 := Ring.mul_inverse_cancel s hsu
  clear_value si
  by_cases hdu : IsUnit (s ^ 2 - si ^ 2)
  · set di := Ring.inverse (s ^ 2 - si ^ 2)
    have hdi : (s ^ 2 - si ^ 2) * di = 1 := Ring.mul_inverse_cancel _ hdu
    clear_value di
    have h1 : 4 * (s - si) * (s ^ 3 - si ^ 3) = 3 * (s ^ 2 - si ^ 2) ^ 2 := by
      linear_combination (s ^ 2 - si ^ 2) ^ 2 * h
        - 4 * (s - si) ^ 2 * (s ^ 2 + s * si + si ^ 2) * (di * s ^ 2 - di * si ^ 2 + 1) * hdi
    have key : (s ^ 2 - 1) ^ 4 = 0 := by
      linear_combination s ^ 4 * h1
        + (2 * s ^ 2 - s * si - 1) * (2 * s ^ 4 - 2 * s ^ 3 * si + s ^ 2 * si ^ 2 - 2 * s ^ 2 + 1)
          * hsi
    have : s ^ 2 - 1 = 0 := pow_eq_zero_iff (n := 4) (by norm_num) |>.mp key
    exact ht (by linarith)
  · rw [Ring.inverse_non_unit _ hdu] at h
    norm_num at h

/-- **Kibler–Négadi is not Rydberg.**  `E_2/E_1 = knLevel 1 / knLevel 2 ≠ 1/4` for `q ≠ 1`. -/
theorem kn_ratio_ne_rydberg (s : K) (hs : 0 < s) (hs1 : s ≠ 1) (hsu : IsUnit s)
    (h4 : IsUnit (4 : K)) :
    knLevel s 1 * Ring.inverse (knLevel s 2) ≠ Ring.inverse 4 := by
  rw [knLevel_one, one_mul]
  intro h
  exact knLevel_two_ne_four s hs hs1 hsu (eq_of_inverse_eq h4 h)

/-- **The Hecke side of Pauli's `4C + 1 = n²`.**  For the two-row diagram `(a, b)` with
`a + b = n + 1` cells, the Murphy product `L_0 ⋯ L_n ∈ H_{n+1}(q)` acts on the seminormal
representation by the scalar `q^{2 c}`, and its integer exponent `c` satisfies
`4c − k² + 4k + 1 = (a − b + 1)²`, `k = a + b`.  No identification is chosen: `n = a − b + 1`
is the dimension of the `sl₂` irrep, and every `n ≥ 1` occurs. -/
theorem murphyProd_twoRow_pauli {F : Type*} [CommRing F] (q qi : F) (hqi : q * qi = 1)
    (hq2 : QOU.SchurWeyl.GenericParameter.GenericUnits q) (a b n : ℕ) (hab : b ≤ a)
    (hN : (YoungDiagram.ofRowLens [a, b] (List.sortedGE_iff_pairwise.mpr (by simpa using hab))).cells.card = n + 1) :
    QOU.SchurWeyl.SeminormalRep.seminormalRepOf q qi hqi hq2 n hN
        (QOU.SchurWeyl.murphyProd F q qi n n)
      = (QOU.SchurWeyl.GenericParameter.rzpow q (2 * contentSum a b)) • (1 : Matrix _ _ F)
    ∧ 4 * contentSum a b - ((a : ℤ) + b) ^ 2 + 4 * ((a : ℤ) + b) + 1 = ((a : ℤ) - b + 1) ^ 2 := by
  refine ⟨?_, four_contentSum_two_row a b⟩
  rw [QOU.SchurWeyl.SeminormalRep.seminormalRep_murphyProd q qi hqi hq2 n hN]
  congr 3
  exact QOU.SchurWeyl.MurphyTwoRow.twoRow_content_sum a b

/-! ## Pauli's two constraints hold on the self-square

On `End(V_j) = V_j ⊗ V_j*`, left multiplication `A_a = (X ↦ J_a X)` and right multiplication
`B_a` commute (associativity) and have the same Casimir `C = j(j+1)`.  Put `L = A + B`
(angular momentum) and `M = A − B` (the Runge–Lenz partner).  Then `L · M = 0` and
`L² + M² = 4C`, so `L² + M² + 1 = n²`: Pauli's two constraints are identities of the self-square,
not assumptions.  Below, in any ring, with three commuting pairs of components. -/

/-- `Σ_a (A_a + B_a)(A_a − B_a) = Σ A_a² − Σ B_a²` when every `A_a` commutes with every `B_b`. -/
theorem selfSquare_LdotM {R : Type*} [Ring R] (A B : Fin 3 → R)
    (hc : ∀ a b, A a * B b = B b * A a) :
    ∑ a, (A a + B a) * (A a - B a) = ∑ a, A a * A a - ∑ a, B a * B a := by
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl (fun a _ => ?_)
  rw [add_mul, mul_sub, mul_sub, hc a a]
  abel

/-- **`L · M = 0`** when the two Casimirs agree. -/
theorem selfSquare_LdotM_zero {R : Type*} [Ring R] (A B : Fin 3 → R)
    (hc : ∀ a b, A a * B b = B b * A a) (hC : ∑ a, A a * A a = ∑ a, B a * B a) :
    ∑ a, (A a + B a) * (A a - B a) = 0 := by
  rw [selfSquare_LdotM A B hc, hC, sub_self]

/-- **`L² + M² = 2(C_A + C_B)`**, so `= 4C` when the Casimirs agree. -/
theorem selfSquare_LsqMsq {R : Type*} [Ring R] (A B : Fin 3 → R) :
    ∑ a, ((A a + B a) * (A a + B a) + (A a - B a) * (A a - B a))
      = 2 * (∑ a, A a * A a + ∑ a, B a * B a) := by
  rw [mul_add, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun a _ => ?_)
  noncomm_ring

/-! ### The self-square on `End_k(R)`

For a `k`-algebra `R` (for instance `R = End(V_j)` as a matrix algebra) and `J : Fin 3 → R` with
`Σ J_a² = C`, take `A_a = mulLeft J_a`, `B_a = mulRight J_a` in `End_k(R)`.  They commute by
associativity and have the same Casimir, so Pauli's two constraints hold exactly. -/

theorem mulLeft_casimir {k R : Type*} [CommRing k] [Ring R] [Algebra k R] (J : Fin 3 → R) :
    ∑ a, LinearMap.mulLeft k (J a) * LinearMap.mulLeft k (J a)
      = LinearMap.mulLeft k (∑ a, J a * J a) := by
  ext X; simp [Finset.sum_apply, Finset.sum_mul, mul_assoc]

theorem mulRight_casimir {k R : Type*} [CommRing k] [Ring R] [Algebra k R] (J : Fin 3 → R) :
    ∑ a, LinearMap.mulRight k (J a) * LinearMap.mulRight k (J a)
      = LinearMap.mulRight k (∑ a, J a * J a) := by
  ext X; simp [Finset.sum_apply, Finset.mul_sum, mul_assoc]

/-- **Pauli's constraints on `End_k(R)`.**  If `Σ J_a² = c`, then with `L = A + B`, `M = A − B`:
`L · M = 0` and `L² + M² = 4c`. -/
theorem selfSquare_End_pauli {k R : Type*} [CommRing k] [Ring R] [Algebra k R]
    (J : Fin 3 → R) (c : k) (hJ : ∑ a, J a * J a = algebraMap k R c) :
    (∑ a, (LinearMap.mulLeft k (J a) + LinearMap.mulRight k (J a))
        * (LinearMap.mulLeft k (J a) - LinearMap.mulRight k (J a)) = 0)
    ∧ (∑ a, ((LinearMap.mulLeft k (J a) + LinearMap.mulRight k (J a))
          * (LinearMap.mulLeft k (J a) + LinearMap.mulRight k (J a))
        + (LinearMap.mulLeft k (J a) - LinearMap.mulRight k (J a))
          * (LinearMap.mulLeft k (J a) - LinearMap.mulRight k (J a)))
        = (4 * c) • (1 : Module.End k R)) := by
  have hcomm : ∀ a b, LinearMap.mulLeft k (J a) * LinearMap.mulRight k (J b)
      = LinearMap.mulRight k (J b) * LinearMap.mulLeft k (J a) := fun a b =>
    (LinearMap.commute_mulLeft_right (J a) (J b)).eq
  have hA : ∑ a, LinearMap.mulLeft k (J a) * LinearMap.mulLeft k (J a)
      = c • (1 : Module.End k R) := by
    rw [mulLeft_casimir, hJ]; ext X; simp [Algebra.smul_def]
  have hB : ∑ a, LinearMap.mulRight k (J a) * LinearMap.mulRight k (J a)
      = c • (1 : Module.End k R) := by
    rw [mulRight_casimir, hJ]; ext X; simp [Algebra.smul_def, Algebra.commutes]
  refine ⟨?_, ?_⟩
  · rw [selfSquare_LdotM _ _ hcomm, hA, hB, sub_self]
  · rw [selfSquare_LsqMsq, hA, hB, ← add_smul, ← two_mul,
      show (4 : k) * c = 2 * c + 2 * c by ring, add_smul, two_mul]

/-- The three Pauli matrices over a field with `i² = −1`. -/
def pauliMat {F : Type*} [CommRing F] (i : F) : Fin 3 → Matrix (Fin 2) (Fin 2) F
  | 0 => !![0, 1; 1, 0]
  | 1 => !![0, -i; i, 0]
  | 2 => !![1, 0; 0, -1]

theorem pauliMat_sq_sum {F : Type*} [CommRing F] (i : F) (hi : i * i = -1) :
    ∑ a, pauliMat i a * pauliMat i a = algebraMap F _ 3 := by
  rw [Fin.sum_univ_three]
  ext x y
  fin_cases x <;> fin_cases y <;>
    simp [pauliMat, hi, Matrix.algebraMap_matrix_apply] <;>
    norm_num [hi]

/-- **Spin `½`, an even `n`.**  On `End(V_{1/2}) = End(F²)` with `J_a = σ_a / 2`, the
self-square has `L · M = 0` and `L² + M² + 1 = 2²`: Pauli's `4C + 1 = n²` at `n = 2`, checked
on actual matrices. -/
theorem spinHalf_selfSquare {F : Type*} [CommRing F] (i : F) (hi : i * i = -1)
    (h2 : IsUnit (2 : F)) :
    let J : Fin 3 → Matrix (Fin 2) (Fin 2) F := fun a => Ring.inverse (2 : F) • pauliMat i a
    (∑ a, (LinearMap.mulLeft F (J a) + LinearMap.mulRight F (J a))
        * (LinearMap.mulLeft F (J a) - LinearMap.mulRight F (J a)) = 0)
    ∧ (∑ a, ((LinearMap.mulLeft F (J a) + LinearMap.mulRight F (J a))
          * (LinearMap.mulLeft F (J a) + LinearMap.mulRight F (J a))
        + (LinearMap.mulLeft F (J a) - LinearMap.mulRight F (J a))
          * (LinearMap.mulLeft F (J a) - LinearMap.mulRight F (J a)))
        + 1 = ((2 : F) ^ 2) • (1 : Module.End F (Matrix (Fin 2) (Fin 2) F))) := by
  intro J
  have ht : (2 : F) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  have hJ : ∑ a, J a * J a = algebraMap F _ (3 * Ring.inverse (2 : F) ^ 2 : F) := by
    have : ∀ a, J a * J a = (Ring.inverse (2 : F) ^ 2) • (pauliMat i a * pauliMat i a) := by
      intro a; simp only [J, smul_mul_smul_comm]; congr 1; ring
    rw [Finset.sum_congr rfl (fun a _ => this a), ← Finset.smul_sum, pauliMat_sq_sum i hi,
      Algebra.smul_def, ← map_mul]
    congr 1; ring
  obtain ⟨h1, h3⟩ := selfSquare_End_pauli J (3 * Ring.inverse (2 : F) ^ 2 : F) hJ
  refine ⟨h1, ?_⟩
  rw [h3]
  have : (4 : F) * (3 * Ring.inverse (2 : F) ^ 2) = 3 := by
    linear_combination 3 * (2 * Ring.inverse (2 : F) + 1) * ht
  rw [this]
  calc (3 : F) • (1 : Module.End F (Matrix (Fin 2) (Fin 2) F)) + 1
      = ((3 : F) + 1) • (1 : Module.End F (Matrix (Fin 2) (Fin 2) F)) := by rw [add_smul, one_smul]
    _ = ((2 : F) ^ 2) • 1 := by norm_num

/-! ## The Pauli relation from scale balance

The Pauli relation is what a Bohr-type scale balance produces.  Take a scale `s > 0` and the
two-term functional `𝓔(s) = K / s² − κ / s`, with a degree `−2` term (coefficient `K`) and a
degree `−1` term (coefficient `κ`).  Its minimum over `s` is `−κ² / (4K)`, attained at
`s = 2K/κ`.  If the degree `−2` coefficient is the full-twist Casimir, `K = τ (4C + 1)`, then
the minimum is `−κ² / (4τ (4C + 1))`, which is the Pauli relation with `κ_P = κ²/(4τ)`.  So
the reciprocal in Pauli's relation is derived from the two degrees.  The inputs are the
degrees `−2, −1` and the identification of the degree `−2` coefficient with `4C + 1`. -/

/-- The two-term scale functional `K / s² − κ / s`. -/
noncomputable def scaleEnergy {K' : Type*} [CommRing K'] (K κ s : K') : K' :=
  K * Ring.inverse (s ^ 2) - κ * Ring.inverse s

/-- **Scale balance.**  For `K, κ > 0` and every `s > 0`,
`K / s² − κ / s ≥ −κ² / (4K)`. -/
theorem scaleEnergy_ge {K' : Type*} [CommRing K'] [LinearOrder K'] [IsStrictOrderedRing K']
    (K κ s : K') (hK : 0 < K) (hKu : IsUnit (4 * K)) (hsu : IsUnit s) :
    -κ ^ 2 * Ring.inverse (4 * K) ≤ scaleEnergy K κ s := by
  unfold scaleEnergy
  rw [← Ring.inverse_pow]
  have hk := Ring.mul_inverse_cancel _ hKu
  have hsi := Ring.mul_inverse_cancel _ hsu
  have hkp : 0 < Ring.inverse (4 * K) := inverse_pos (by positivity) hKu
  set kI := Ring.inverse (4 * K)
  set sI := Ring.inverse s
  clear_value kI sI
  have key : K * sI ^ 2 - κ * sI + κ ^ 2 * kI = (2 * K - κ * s) ^ 2 * kI * sI ^ 2 := by
    linear_combination sI ^ 2 * (κ * s - K) * hk
      - κ * (kI * κ * s * sI + kI * κ - sI) * hsi
  have hnn : 0 ≤ (2 * K - κ * s) ^ 2 * kI * sI ^ 2 := by positivity
  linarith

/-- The minimum is attained at `s = 2K/κ`. -/
theorem scaleEnergy_at_min {K' : Type*} [CommRing K'] (K κ : K') (h2 : IsUnit (2 : K'))
    (hK : IsUnit K) (hκ : IsUnit κ) :
    scaleEnergy K κ (2 * K * Ring.inverse κ) = -κ ^ 2 * Ring.inverse (4 * K) := by
  unfold scaleEnergy
  have ht := Ring.mul_inverse_cancel _ h2
  have hk := Ring.mul_inverse_cancel _ hK
  have hc := Ring.mul_inverse_cancel _ hκ
  set tI := Ring.inverse (2 : K')
  set kI := Ring.inverse K
  set cI := Ring.inverse κ
  clear_value tI kI cI
  rw [← Ring.inverse_pow,
    QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (b := κ * tI * kI) (by linear_combination K * cI * kI * κ * ht + cI * κ * hk + hc),
    QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (b := tI ^ 2 * kI) (by linear_combination K * kI * (2 * tI + 1) * ht + hk)]
  linear_combination κ ^ 2 * tI ^ 2 * kI * hk + κ ^ 2 * tI * kI * ht

/-- **Rydberg from scale balance.**  With the degree `−2` coefficient `τ (4C + 1)` of the
one-row diagram `(n − 1)`, the minimum of the scale functional is `−κ² / (4τ n²)`. -/
theorem rydberg_of_scale_balance {K' : Type*} [CommRing K']
    (τ κ : K') (h2 : IsUnit (2 : K')) (hτ : IsUnit τ) (hκ : IsUnit κ) (n : ℕ) (hn : 1 ≤ n)
    (hnu : IsUnit (n : K')) :
    scaleEnergy (τ * ((fourCasimir (n - 1) 0 : K') + 1)) κ
        (2 * (τ * ((fourCasimir (n - 1) 0 : K') + 1)) * Ring.inverse κ)
      = -κ ^ 2 * Ring.inverse (4 * τ * (n : K') ^ 2) := by
  have hc : ((fourCasimir (n - 1) 0 : K') + 1) = (n : K') ^ 2 := by
    have := congrArg (Int.cast : ℤ → K') (every_n_occurs n hn); push_cast at this; exact this
  rw [hc, scaleEnergy_at_min _ _ h2 (hτ.mul (hnu.pow 2)) hκ]
  ring_nf

/-! ## The Fock reading

Fock's route reads the same `n²` as `L² + M² + 1 = −Δ_{S³} + 1` on the block `End(V_j)` of
`L²(S³)`.  The Coulomb operator is `(−Δ + 1)^{−1/2}`, so on the block it is the positive `ω`
with `ω² n² = 1`, i.e. `ω = 1/n`, and Fock's energy `E = −κ ω²` is `−κ/n²`.  The identification
`E = −κ ω²` is Fock's, and is an input here. -/

/-- **Fock reading.**  If `ω > 0` and `ω² · (4C + 1) = 1` on the one-row diagram `(n − 1)`,
then `ω = 1/n` and `−κ ω² = −κ/n²`. -/
theorem fock_coulomb_eigenvalue {K' : Type*} [CommRing K'] [LinearOrder K']
    [IsStrictOrderedRing K'] (κ ω : K') (n : ℕ) (hn : 1 ≤ n) (hω : 0 < ω)
    (h : ω ^ 2 * ((fourCasimir (n - 1) 0 : K') + 1) = 1) :
    ω = Ring.inverse (n : K') ∧ -κ * ω ^ 2 = -κ * Ring.inverse ((n : K') ^ 2) := by
  have hc : ((fourCasimir (n - 1) 0 : K') + 1) = (n : K') ^ 2 := by
    exact_mod_cast every_n_occurs n hn
  rw [hc] at h
  have hnpos : (0 : K') < n := by exact_mod_cast hn
  have h1 : (ω * n) ^ 2 = 1 := by rw [mul_pow]; exact h
  have h2 : ω * n = 1 := by
    have hp : 0 < ω * n := mul_pos hω hnpos
    nlinarith [h1, hp]
  refine ⟨(QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (by linear_combination h2)).symm, ?_⟩
  rw [QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (b := ω ^ 2) (by linear_combination (ω * n + 1) * h2)]

/-- **Statement of `prop:rydberg-scale-balance`.**  Let `J : Fin 3 → R` in a `k`-algebra `R`
(for instance `R = End(V_j)`) have Casimir `Σ J_a² = C = j(j+1)`, and let `n = 2j + 1`.
With `A_a = mulLeft J_a`, `B_a = mulRight J_a`, `L = A + B`, `M = A − B`:

1. `L · M = 0`;
2. `L² + M² + 1 = n²` (as `(4C + 1) • 1`), and `4C + 1 = n²` is the ring identity
   `4 j(j+1) + 1 = (2j+1)²`;
3. for `τ > 0` and `K = τ n²` (the scalar of `τ (L² + M² + 1)`), every scale `s > 0` has
   `K/s² − κ/s ≥ −κ²/(4τ n²)`;
4. the value `−κ²/(4τ n²)` is attained at `s = 2K/κ`.

This holds for every `n ≥ 1`, even `n` included. -/
theorem rydberg_scale_balance_statement
    {k R : Type*} [CommRing k] [Ring R] [Algebra k R]
    {K' : Type*} [CommRing K'] [LinearOrder K'] [IsStrictOrderedRing K']
    (J : Fin 3 → R) (j : k) (n : ℕ) (hjn : 2 * j + 1 = (n : k))
    (hJ : ∑ a, J a * J a = algebraMap k R (j * (j + 1)))
    (τ κ : K') (hτ : 0 < τ) (h2 : IsUnit (2 : K')) (hτu : IsUnit τ) (hκu : IsUnit κ)
    (hnu : IsUnit (n : K')) :
    (∑ a, (LinearMap.mulLeft k (J a) + LinearMap.mulRight k (J a))
        * (LinearMap.mulLeft k (J a) - LinearMap.mulRight k (J a)) = 0)
    ∧ (∑ a, ((LinearMap.mulLeft k (J a) + LinearMap.mulRight k (J a))
          * (LinearMap.mulLeft k (J a) + LinearMap.mulRight k (J a))
        + (LinearMap.mulLeft k (J a) - LinearMap.mulRight k (J a))
          * (LinearMap.mulLeft k (J a) - LinearMap.mulRight k (J a))) + 1
        = ((n : k) ^ 2) • (1 : Module.End k R))
    ∧ 4 * (j * (j + 1)) + 1 = (n : k) ^ 2
    ∧ (∀ s : K', 0 < s → IsUnit s →
        -κ ^ 2 * Ring.inverse (4 * τ * (n : K') ^ 2) ≤ scaleEnergy (τ * (n : K') ^ 2) κ s)
    ∧ scaleEnergy (τ * (n : K') ^ 2) κ (2 * (τ * (n : K') ^ 2) * Ring.inverse κ)
        = -κ ^ 2 * Ring.inverse (4 * τ * (n : K') ^ 2) := by
  obtain ⟨h1, h3⟩ := selfSquare_End_pauli J (j * (j + 1)) hJ
  have hring : 4 * (j * (j + 1)) + 1 = (n : k) ^ 2 := by
    rw [← hjn]; ring
  have hK : IsUnit (τ * (n : K') ^ 2) := hτu.mul (hnu.pow 2)
  have h4K : IsUnit (4 * (τ * (n : K') ^ 2)) := by
    have : (4 : K') = 2 * 2 := by norm_num
    rw [this]; exact (h2.mul h2).mul hK
  have hnpos : (0 : K') < (n : K') ^ 2 := by
    rcases (sq_nonneg (n : K')).lt_or_eq with h | h
    · exact h
    · exfalso
      have := (hnu.pow 2)
      rw [← h] at this
      exact not_isUnit_zero this
  refine ⟨h1, ?_, hring, ?_, ?_⟩
  · rw [h3, ← hring, add_smul, one_smul]
  · intro s _ hsu
    have := scaleEnergy_ge (τ * (n : K') ^ 2) κ s (mul_pos hτ hnpos) h4K hsu
    rwa [← mul_assoc] at this
  · rw [scaleEnergy_at_min _ _ h2 hK hκu, mul_assoc]

/-- **Every item of the page on the content ladder.** Let `F` be a field, `q ≠ 0` not a root of
unity, and `a ≥ b ≥ 0` with `a + b = n + 1`. In the Hecke algebra on `n + 1` strands the product of
the Murphy elements `L 0 = 1`, `L (i + 1) = σ i · L i · σ i` is the full twist, it is central, and it
acts on the seminormal representation of the diagram `(a, b)` by `q ^ (2 c)`, with `c` the sum of the
contents. With `k = a + b` and `m = a − b + 1`: `4 c − k² + 4 k + 1 = m²`; and every `m ≥ 1` occurs,
at the diagram `(m − 1)`. -/
theorem content_ladder_every_item :
    (∀ {F : Type*} [CommRing F] (hF : IsField F),
      letI := hF.toField
      ∀ (q : F) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q)
        (a b n : ℕ) (hab : b ≤ a), a + b = n + 1 →
        ∃ hN : (YoungDiagram.ofRowLens [a, b] (List.sortedGE_iff_pairwise.mpr (by simpa using hab))).cells.card = n + 1,
        (QOU.SchurWeyl.qJM F q q⁻¹ n 0 = 1 ∧ ∀ i : Fin n, QOU.SchurWeyl.qJM F q q⁻¹ n (i + 1) =
          QOU.SchurWeyl.Hecke.σ F q q⁻¹ n i * QOU.SchurWeyl.qJM F q q⁻¹ n i *
            QOU.SchurWeyl.Hecke.σ F q q⁻¹ n i) ∧
        QOU.SchurWeyl.murphyProd F q q⁻¹ n n = QOU.SchurWeyl.FullTwist.fullTwist F q q⁻¹ n n ∧
        (∀ x, Commute (QOU.SchurWeyl.murphyProd F q q⁻¹ n n) x) ∧
        QOU.SchurWeyl.SeminormalRep.seminormalRep q hq0 hq2 n hN
          (QOU.SchurWeyl.murphyProd F q q⁻¹ n n) = (q ^ (2 * contentSum a b)) • 1) ∧
    (∀ a b : ℕ, contentSum a b = ∑ j ∈ range a, (j : ℤ) + ∑ j ∈ range b, ((j : ℤ) - 1) ∧
      4 * contentSum a b - ((a : ℤ) + b) ^ 2 + 4 * ((a : ℤ) + b) + 1 = ((a : ℤ) - b + 1) ^ 2) ∧
    ∀ m : ℕ, 1 ≤ m →
      4 * contentSum (m - 1) 0 - ((m - 1 : ℕ) : ℤ) ^ 2 + 4 * ((m - 1 : ℕ) : ℤ) + 1 = (m : ℤ) ^ 2 := by
  refine ⟨fun {F} _ hF => ?_, fun a b => ⟨rfl, four_contentSum_two_row a b⟩, fun m hm => ?_⟩
  · letI := hF.toField
    intro q hq0 hq2 a b n hab h
    have hN : (YoungDiagram.ofRowLens [a, b] (List.sortedGE_iff_pairwise.mpr (by simpa using hab))).cells.card = n + 1 := by
      have h0 := QOU.SchurWeyl.MurphyTwoRow.sum_cellsOfRowLens [a, b] 0
      have h1 := QOU.SchurWeyl.MurphyTwoRow.sum_cellsOfRowLens [a, b] 1
      simp [List.mapIdx_cons, Finset.sum_sub_distrib] at h0 h1
      change (YoungDiagram.cellsOfRowLens [a, b]).card = n + 1
      have h2 : ((YoungDiagram.cellsOfRowLens [a, b]).card : ℤ) = n + 1 := by
        linarith
      exact_mod_cast h2
    have e := QOU.SchurWeyl.FullTwist.fullTwist_eq_murphyProd F q q⁻¹ n n le_rfl
    refine ⟨hN, ⟨?_, fun i => ?_⟩, e.symm, fun x => ?_, ?_⟩
    · rw [QOU.SchurWeyl.qJM]
    · rw [QOU.SchurWeyl.qJM, dif_pos i.2]
    · rw [← e]; exact QOU.SchurWeyl.FullTwist.fullTwist_central F q q⁻¹ n x
    · refine (murphyProd_twoRow_pauli q q⁻¹ (mul_inv_cancel₀ hq0)
        (QOU.SchurWeyl.GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) a b n hab hN).1.trans ?_
      rw [QOU.SchurWeyl.GenericParameter.rzpow_eq_zpow]
  · have := four_contentSum_two_row (m - 1) 0
    push_cast [Nat.cast_sub hm] at this ⊢
    linear_combination this

/-- `4 [1/2]_q [3/2]_q + 1 - 4 = (s² - 1)⁴ / (s⁴ - 1)²` with `q = s²`, cleared of the denominator. -/
theorem knLevel_two_formula {F : Type*} [CommRing F] (s : F) (hs : IsUnit s)
    (hd : IsUnit (s ^ 4 - 1)) : (knLevel s 2 - 4) * (s ^ 4 - 1) ^ 2 = (s ^ 2 - 1) ^ 4 := by
  have e : knLevel s 2 = 4 * ((s ^ 1 - Ring.inverse s ^ 1) * Ring.inverse (s ^ 2 - Ring.inverse s ^ 2)) *
      ((s ^ 3 - Ring.inverse s ^ 3) * Ring.inverse (s ^ 2 - Ring.inverse s ^ 2)) + 1 := rfl
  rw [e, pow_one, pow_one]
  have hsi := Ring.mul_inverse_cancel s hs
  set si := Ring.inverse s
  clear_value si
  have h5 : s ^ 4 - 1 = s ^ 2 * (s ^ 2 - si ^ 2) := by linear_combination (s * si + 1) * hsi
  have hu : IsUnit (s ^ 2 - si ^ 2) := isUnit_of_mul_isUnit_right (h5 ▸ hd)
  have hdi := Ring.mul_inverse_cancel _ hu
  set di := Ring.inverse (s ^ 2 - si ^ 2)
  clear_value di
  rw [h5]
  linear_combination s ^ 4 * 4 * (s - si) * (s ^ 3 - si ^ 3) *
      ((s ^ 2 - si ^ 2) * di + 1) * hdi
    - (2 * s ^ 2 - s * si - 1) * (2 * s ^ 4 - 2 * s ^ 3 * si + s ^ 2 * si ^ 2 - 2 * s ^ 2 + 1) * hsi

/-- **Every item of the `q`-dimension ladder statement.** For the ladder `E n = c / [n]_q²`, with
`[n]_q = q^{n-1} + q^{n-3} + ⋯ + q^{1-n}`, the ratio `E 2 / E 1` is `1 / (q + q⁻¹)²`, and it is not
`1/4` for `q > 0`, `q ≠ 1`. The ladder of Kibler and Négadi, with `q = s²`, has
`4 [1/2]_q [3/2]_q + 1 - 4 = (s² - 1)⁴ / (s⁴ - 1)²`, and its ratio is not `1/4` either. -/
theorem qdim_ladder_every_item (q : Kˣ) (hq : 0 < (q : K)) (hq1 : (q : K) ≠ 1)
    (h2 : IsUnit (2 : K)) (c : K) (hc : IsUnit c) (E : ℕ → K)
    (hE : ∀ n, E n = c * Ring.inverse
      ((∑ i ∈ range n, ((q ^ ((n : ℤ) - 1 - 2 * i) : Kˣ) : K)) ^ 2)) :
    E 2 * Ring.inverse (E 1) = Ring.inverse (((q : K) + ↑q⁻¹) ^ 2) ∧
    E 2 * Ring.inverse (E 1) ≠ Ring.inverse 4 ∧
    ∀ s : K, 0 < s → s ≠ 1 → IsUnit s →
      (IsUnit (s ^ 4 - 1) → (knLevel s 2 - 4) * (s ^ 4 - 1) ^ 2 = (s ^ 2 - 1) ^ 4) ∧
      knLevel s 1 * Ring.inverse (knLevel s 2) ≠ Ring.inverse 4 := by
  have e1 : E 1 = c := by rw [hE]; simp
  have e2 : E 2 = c * Ring.inverse (((q : K) + ↑q⁻¹) ^ 2) := by
    rw [hE, sum_range_succ, sum_range_one]; norm_num
  have e : E 2 * Ring.inverse (E 1) = Ring.inverse (((q : K) + ↑q⁻¹) ^ 2) := by
    rw [e1, e2, mul_right_comm, Ring.mul_inverse_cancel c hc, one_mul]
  have h4 : IsUnit (4 : K) := by
    rw [show (4 : K) = 2 * 2 by norm_num]; exact h2.mul h2
  refine ⟨e, ?_, fun s hs hs1 hsu => ⟨knLevel_two_formula s hsu, kn_ratio_ne_rydberg s hs hs1 hsu h4⟩⟩
  rw [e, ← Ring.inverse_unit q]
  exact qdim_ladder_ne_rydberg (q : K) hq hq1 q.isUnit h2

end QOU.Observations.RydbergContentLadder
