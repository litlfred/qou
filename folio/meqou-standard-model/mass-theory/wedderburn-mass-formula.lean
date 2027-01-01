import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Three-invariant Wedderburn functional of a transfer chain

Formal content of `thm:wedderburn-mass-formula`, over a generic commutative
ring `R` with the Hecke parameter `q` a unit (ring-first, no fractions).

* The **crossing algebra** `A = R[σ]/((σ - q)(σ + q⁻¹))`, in which
  `σ² = h σ + 1` with `h = q - q⁻¹`. An element `c σ + d` is stored as the
  pair `⟨c, d⟩` (`Crossing`), with the product of `A` (`Crossing.mul`).
* The **transfer matrix** `T(cσ + d) = !![c h + d, c; c, d]`, the matrix of
  left multiplication by `cσ + d` in the basis `(σ, 1)`. It is multiplicative
  (`transfer_mul`, `transfer_chain`), so the chained matrix of a word is the
  transfer matrix of the chained crossing element.
* The two **extremal characters** `ε_sym(σ) = q`, `ε_alt(σ) = -q⁻¹`, the
  restrictions to each `R[σ_k]` of the one-dimensional representations `(n)` and
  `(1ⁿ)` of `H_n(R, q)`. They are multiplicative (`epsSym_mul`, `epsAlt_mul`),
  and they are the eigenvalues of the transfer matrix: `det T = ε_sym · ε_alt`,
  `tr T = ε_sym + ε_alt` (`det_transfer`, `trace_transfer`).
* The **Markov readout** `τ_z(cσ + d) = c z + d`, the restriction of a Markov
  trace with `tr(1) = 1`, `tr(σ_k) = z` to `R[σ_k]`, read off the transfer
  matrix as `z · T₀₁ + T₁₁` (`markov_readout`).
* The **log readouts** `Φ₁, Φ₂, Φ₃` of a chain, for any readout map `L : R → G`
  into an additive group that turns products of nonzero elements into sums (at a
  real point, `L = ln |·|`): `Φ₂` is the sum of the two extremal-character
  readouts and `Φ₃` their difference (`phi2_eq`, `phi3_eq`).
* The weight relation `2 β₃ + β₂ + 6 = 0` for `β₂ = -2[3]_q`, `β₃ = h²`, with
  `[3]_q = q² + 1 + q⁻²` (`qInt3_mul_h`, `weights_relation`), and the
  functional `𝒲_α = α (Φ₁ + β₂ Φ₂ + β₃ Φ₃)` (`wedderburnFunctional`).
* The partitions `(n-2, 2)` and `(n-2, 1, 1)` of `n ≥ 4` are distinct from
  the three extremal partitions `(n)`, `(n-1, 1)`, `(1ⁿ)`
  (`extra_partitions_of_four_le`).

-- Ref: [leitner2026] thm:wedderburn-mass-formula
-/

namespace QOU.WedderburnMass

open Matrix BigOperators

universe u

variable {R : Type u} [CommRing R]

/-- An element `c σ + d` of the crossing algebra `R[σ]/((σ - q)(σ + q⁻¹))`. -/
@[ext]
structure Crossing (R : Type u) where
  c : R
  d : R

namespace Crossing

/-- The Hecke parameter `h = q - q⁻¹`. -/
def hecke (q : Rˣ) : R := (q : R) - ((q⁻¹ : Rˣ) : R)

/-- The unit `1 = 0 σ + 1`. -/
def one : Crossing R := ⟨0, 1⟩

/-- The product of the crossing algebra, using `σ² = h σ + 1`:
`(cσ + d)(c'σ + d') = (c c' h + c d' + c' d) σ + (c c' + d d')`. -/
def mul (q : Rˣ) (X Y : Crossing R) : Crossing R :=
  ⟨X.c * Y.c * hecke q + X.c * Y.d + Y.c * X.d, X.c * Y.c + X.d * Y.d⟩

/-- The chained crossing element `X₁ X₂ ⋯ X_m` of a list of crossings. -/
def chain (q : Rˣ) : List (Crossing R) → Crossing R
  | [] => one
  | X :: Xs => mul q X (chain q Xs)

/-- The transfer matrix: left multiplication by `cσ + d` in the basis `(σ, 1)`. -/
def transfer (q : Rˣ) (X : Crossing R) : Matrix (Fin 2) (Fin 2) R :=
  !![X.c * hecke q + X.d, X.c; X.c, X.d]

/-- The symmetric character `ε_sym(σ) = q`. -/
def epsSym (q : Rˣ) (X : Crossing R) : R := X.c * (q : R) + X.d

/-- The alternating character `ε_alt(σ) = -q⁻¹`. -/
def epsAlt (q : Rˣ) (X : Crossing R) : R := X.d - X.c * ((q⁻¹ : Rˣ) : R)

/-- The Markov readout `τ_z(cσ + d) = c z + d`. -/
def markov (z : R) (X : Crossing R) : R := X.c * z + X.d

lemma unit_mul_inv (q : Rˣ) : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q

/-- The transfer matrix is multiplicative. -/
theorem transfer_mul (q : Rˣ) (X Y : Crossing R) :
    transfer q (mul q X Y) = transfer q X * transfer q Y := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [transfer, mul, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem transfer_one (q : Rˣ) : transfer q (one : Crossing R) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [transfer, one]

/-- The chained transfer matrix is the transfer matrix of the chained element. -/
theorem transfer_chain (q : Rˣ) (Xs : List (Crossing R)) :
    (Xs.map (transfer q)).prod = transfer q (chain q Xs) := by
  induction Xs with
  | nil => simp [chain, transfer_one]
  | cons X Xs ih => simp [chain, ih, transfer_mul]

/-- `ε_sym` is a character of the crossing algebra. -/
theorem epsSym_mul (q : Rˣ) (X Y : Crossing R) :
    epsSym q (mul q X Y) = epsSym q X * epsSym q Y := by
  simp only [epsSym, mul, hecke]
  linear_combination (-(X.c * Y.c)) * unit_mul_inv q

/-- `ε_alt` is a character of the crossing algebra. -/
theorem epsAlt_mul (q : Rˣ) (X Y : Crossing R) :
    epsAlt q (mul q X Y) = epsAlt q X * epsAlt q Y := by
  simp only [epsAlt, mul, hecke]
  linear_combination (-(X.c * Y.c)) * unit_mul_inv q

theorem epsSym_one (q : Rˣ) : epsSym q (one : Crossing R) = 1 := by simp [epsSym, one]

theorem epsAlt_one (q : Rˣ) : epsAlt q (one : Crossing R) = 1 := by simp [epsAlt, one]

theorem epsSym_chain (q : Rˣ) (Xs : List (Crossing R)) :
    epsSym q (chain q Xs) = (Xs.map (epsSym q)).prod := by
  induction Xs with
  | nil => simp [chain, epsSym_one]
  | cons X Xs ih => simp [chain, epsSym_mul, ih]

theorem epsAlt_chain (q : Rˣ) (Xs : List (Crossing R)) :
    epsAlt q (chain q Xs) = (Xs.map (epsAlt q)).prod := by
  induction Xs with
  | nil => simp [chain, epsAlt_one]
  | cons X Xs ih => simp [chain, epsAlt_mul, ih]

/-- Determinant = product of the two extremal characters (sym × alt). -/
theorem det_transfer (q : Rˣ) (X : Crossing R) :
    (transfer q X).det = epsSym q X * epsAlt q X := by
  rw [transfer, Matrix.det_fin_two_of]
  simp only [epsSym, epsAlt, hecke]
  linear_combination (X.c * X.c) * unit_mul_inv q

/-- Trace = sum of the two extremal characters; with `det_transfer`, the
eigenvalues of the transfer matrix are `ε_sym` and `ε_alt`. -/
theorem trace_transfer (q : Rˣ) (X : Crossing R) :
    (transfer q X).trace = epsSym q X + epsAlt q X := by
  rw [transfer, Matrix.trace_fin_two_of]
  simp only [epsSym, epsAlt, hecke]
  ring

/-- The Markov readout is `z · T₀₁ + T₁₁`. -/
theorem markov_readout (q : Rˣ) (z : R) (X : Crossing R) :
    markov z X = z * transfer q X 0 1 + transfer q X 1 1 := by
  simp [markov, transfer]
  ring

/-! ### The chain of a braid word and its three log readouts -/

/-- The chained element `X_i = ∏_{j > i} X_j` of a word `X₀, …, X_{m-1}`. -/
def chainAt (q : Rˣ) (Xs : List (Crossing R)) (i : ℕ) : Crossing R :=
  chain q (Xs.drop (i + 1))

/-- The chained transfer matrix `M_i = ∏_{j > i} T(X_j)`. -/
def chainMat (q : Rˣ) (Xs : List (Crossing R)) (i : ℕ) : Matrix (Fin 2) (Fin 2) R :=
  ((Xs.drop (i + 1)).map (transfer q)).prod

theorem chainMat_eq (q : Rˣ) (Xs : List (Crossing R)) (i : ℕ) :
    chainMat q Xs i = transfer q (chainAt q Xs i) :=
  transfer_chain q _

variable {G : Type*} [AddCommGroup G]

/-- `Φ₁ = Σ_i L(z (M_i)₀₁ + (M_i)₁₁)`. -/
def phi1 (L : R → G) (q : Rˣ) (z : R) (Xs : List (Crossing R)) : G :=
  ∑ i ∈ Finset.range Xs.length, L (z * chainMat q Xs i 0 1 + chainMat q Xs i 1 1)

/-- `Φ₂ = Σ_i L(det M_i)`. -/
def phi2 (L : R → G) (q : Rˣ) (Xs : List (Crossing R)) : G :=
  ∑ i ∈ Finset.range Xs.length, L (chainMat q Xs i).det

/-- `Φ₃ = Σ_i (L(λ_i^sym) - L(λ_i^alt))`, the log of the eigenvalue ratio. -/
def phi3 (L : R → G) (q : Rˣ) (Xs : List (Crossing R)) : G :=
  ∑ i ∈ Finset.range Xs.length,
    (L (epsSym q (chainAt q Xs i)) - L (epsAlt q (chainAt q Xs i)))

/-- `Φ₁` is the Markov readout of the chained elements. -/
theorem phi1_eq (L : R → G) (q : Rˣ) (z : R) (Xs : List (Crossing R)) :
    phi1 L q z Xs = ∑ i ∈ Finset.range Xs.length, L (markov z (chainAt q Xs i)) := by
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [chainMat_eq, markov_readout q]

/-- `Φ₂` is the sum of the two extremal-character readouts (sym × alt). -/
theorem phi2_eq (L : R → G)
    (hL : ∀ x y : R, x ≠ 0 → y ≠ 0 → L (x * y) = L x + L y)
    (q : Rˣ) (Xs : List (Crossing R))
    (hne : ∀ i ∈ Finset.range Xs.length,
      epsSym q (chainAt q Xs i) ≠ 0 ∧ epsAlt q (chainAt q Xs i) ≠ 0) :
    phi2 L q Xs = ∑ i ∈ Finset.range Xs.length,
      (L (epsSym q (chainAt q Xs i)) + L (epsAlt q (chainAt q Xs i))) := by
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [chainMat_eq, det_transfer]
  exact hL _ _ (hne i hi).1 (hne i hi).2

/-- `(Φ₂, Φ₃)` recover the two one-dimensional block readouts:
`Φ₂ + Φ₃ = 2 Σ L(λ^sym)` and `Φ₂ - Φ₃ = 2 Σ L(λ^alt)`. -/
theorem phi2_add_phi3 (L : R → G)
    (hL : ∀ x y : R, x ≠ 0 → y ≠ 0 → L (x * y) = L x + L y)
    (q : Rˣ) (Xs : List (Crossing R))
    (hne : ∀ i ∈ Finset.range Xs.length,
      epsSym q (chainAt q Xs i) ≠ 0 ∧ epsAlt q (chainAt q Xs i) ≠ 0) :
    phi2 L q Xs + phi3 L q Xs
        = 2 • ∑ i ∈ Finset.range Xs.length, L (epsSym q (chainAt q Xs i)) ∧
    phi2 L q Xs - phi3 L q Xs
        = 2 • ∑ i ∈ Finset.range Xs.length, L (epsAlt q (chainAt q Xs i)) := by
  rw [phi2_eq L hL q Xs hne, phi3, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib,
    Finset.smul_sum, Finset.smul_sum]
  constructor
  · refine Finset.sum_congr rfl fun i _ => ?_
    abel
  · refine Finset.sum_congr rfl fun i _ => ?_
    abel

/-- **Headline (`thm:wedderburn-mass-formula`, ring part).** For every word of
typed crossings `Xs` and every position `i`: the chained transfer matrix `M_i` is
the transfer matrix of the chained element `X_i`; its determinant and trace are
the product and sum of the two extremal characters at `X_i` (so these are its
eigenvalues); and the Markov readout of `X_i` is `z (M_i)₀₁ + (M_i)₁₁`. -/
theorem three_invariant_readouts (q : Rˣ) (z : R) (Xs : List (Crossing R)) (i : ℕ) :
    chainMat q Xs i = transfer q (chainAt q Xs i) ∧
    (chainMat q Xs i).det = epsSym q (chainAt q Xs i) * epsAlt q (chainAt q Xs i) ∧
    (chainMat q Xs i).trace = epsSym q (chainAt q Xs i) + epsAlt q (chainAt q Xs i) ∧
    markov z (chainAt q Xs i) = z * chainMat q Xs i 0 1 + chainMat q Xs i 1 1 := by
  refine ⟨chainMat_eq q Xs i, ?_, ?_, ?_⟩
  · rw [chainMat_eq, det_transfer]
  · rw [chainMat_eq, trace_transfer]
  · rw [chainMat_eq, markov_readout q]

/-! ### The weights and the functional -/

/-- `[3]_q = q² + 1 + q⁻²`, the quantum 3-integer. -/
def qInt3 (q : Rˣ) : R := (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2

/-- `[3]_q` is the quotient `(q³ - q⁻³)/(q - q⁻¹)`, stated without division. -/
theorem qInt3_mul_h (q : Rˣ) :
    qInt3 q * hecke q = (q : R) ^ 3 - ((q⁻¹ : Rˣ) : R) ^ 3 := by
  simp only [qInt3, hecke]
  linear_combination (((q⁻¹ : Rˣ) : R) - (q : R)) * unit_mul_inv q

/-- `h² = [3]_q - 3`. -/
theorem hecke_sq (q : Rˣ) : hecke q ^ 2 = qInt3 q - 3 := by
  simp only [qInt3, hecke]
  linear_combination (-2 : R) * unit_mul_inv q

/-- The weights `β₂ = -2[3]_q`, `β₃ = h²` satisfy `2β₃ + β₂ + 6 = 0`. -/
theorem weights_relation (q : Rˣ) :
    2 * hecke q ^ 2 + (-2 * qInt3 q) + 6 = 0 := by
  rw [hecke_sq]
  ring

/-- The three-invariant Wedderburn functional `𝒲_α = α (Φ₁ + β₂ Φ₂ + β₃ Φ₃)`
with the weights `β₂ = -2[3]_q`, `β₃ = h²` (the choice (W)), for invariants
valued in `R`. -/
def wedderburnFunctional (q : Rˣ) (α Φ₁ Φ₂ Φ₃ : R) : R :=
  α * (Φ₁ + (-2 * qInt3 q) * Φ₂ + hecke q ^ 2 * Φ₃)

/-- Expanded form: the coefficient of `Φ₃` is `[3]_q - 3`. -/
theorem wedderburnFunctional_eq (q : Rˣ) (α Φ₁ Φ₂ Φ₃ : R) :
    wedderburnFunctional q α Φ₁ Φ₂ Φ₃
      = α * (Φ₁ - 2 * qInt3 q * Φ₂ + (qInt3 q - 3) * Φ₃) := by
  rw [wedderburnFunctional, hecke_sq]
  ring

end Crossing

/-! ### Extremal and non-extremal partitions -/

/-- The three extremal partitions `(n)`, `(n-1, 1)`, `(1ⁿ)`, as lists. -/
def extremalPartitions (n : ℕ) : List (List ℕ) :=
  [[n], [n - 1, 1], List.replicate n 1]

/-- For `n ≥ 4`, `(n-2, 2)` and `(n-2, 1, 1)` are partitions of `n` (weakly
decreasing, positive parts, sum `n`) that are not extremal. -/
theorem extra_partitions_of_four_le (n : ℕ) (hn : 4 ≤ n) :
    ([n - 2, 2].sum = n ∧ 2 ≤ n - 2 ∧ [n - 2, 2] ∉ extremalPartitions n) ∧
    ([n - 2, 1, 1].sum = n ∧ 1 ≤ n - 2 ∧ [n - 2, 1, 1] ∉ extremalPartitions n) := by
  have hrep : ∀ l : List ℕ, l.length < n → l ≠ List.replicate n 1 := by
    intro l hl h
    rw [h, List.length_replicate] at hl
    exact lt_irrefl _ hl
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · simp; omega
  · omega
  · simp only [extremalPartitions, List.mem_cons, List.not_mem_nil, or_false, not_or]
    refine ⟨?_, ?_, hrep _ (by simp; omega)⟩
    · intro h; simp at h
    · intro h; simp at h
  · simp; omega
  · omega
  · simp only [extremalPartitions, List.mem_cons, List.not_mem_nil, or_false, not_or]
    refine ⟨?_, ?_, hrep _ (by simp; omega)⟩
    · intro h; simp at h
    · intro h; simp at h

end QOU.WedderburnMass
