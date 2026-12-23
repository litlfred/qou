import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Fin.VecNotation

/-!
# `QOU.Nuclear.ExchangeAsymmetryPairingRatio` — asymmetry and pairing from one exchange term

Beans `qou-o16c`, `qou-r6r0`, `qou-nvoq`.  On a network with one nucleon per site the term that
survives is the exchange of spin-isospin labels (`QOU.Nuclear.PackedNetworkNoTransfer`).  Summed
over all pairs, it acts on a four-row Young diagram as the content sum (Frobenius; Jucys–Murphy).

For `N ≥ Z` the most antisymmetric diagram that contains the weight (neutron up, neutron down,
proton up, proton down) has rows `(N+ε)/2, (N−ε)/2, (Z+η)/2, (Z−η)/2`, with `ε, η ∈ {0, 1}` the
parities of `N` and `Z`.  When `N` and `Z` are both odd and `N = Z` these rows are not in
decreasing order and the diagram is `(a+1, a+1, a, a)` instead.

* `content_eight`: `8 · content = A² − 16 A + D² + 8 D + 6 (ε + η)`, `D = N − Z`, `A = N + Z`.
* `asymmetry_step`, `pairing_step`: one coefficient `κ` fixes both terms: `κ D²/8` for asymmetry
  and `3κ/4` for each odd species.  So the pairing step is `6 ×` the coefficient of `D²`,
  and the linear (Wigner) term is `8 ×` it.
* `odd_odd_symmetric`: at `N = Z` odd the excess over the smooth even-even value is `20/8`, not `12/8`.
* `contacts_average`: averaged over all placements, a sum over contacts is the fraction
  `|C|/(A(A−1))` of the sum over all ordered pairs.  With a bounded number of contacts per site
  both terms therefore fall as `1/A`, at the fixed ratio above.

* `sign_ignores_parity`, `conjugate_sign_alternates`: the sign `(−1)^{n(λ)}` of the partition weight
  `Δ_λ` is not an odd-even term, for the diagram or for its conjugate.

Nothing here fixes the strength of the exchange, and no measured value is used.
-/

namespace QOU.Nuclear.ExchangeRatio

open Finset

variable {R : Type*} [CommRing R]

/-- Twice the content sum of a diagram with rows `r i`: `Σ_i r_i² − (2i+1) r_i`, `i = 0,1,2,3`. -/
def content2 (r : Fin 4 → R) : R := ∑ i, (r i ^ 2 - (2 * ((i : ℕ) : R) + 1) * r i)

/-- Twice the content of the boxes of one row, box by box. -/
theorem row_content (r i : ℕ) :
    ∑ j ∈ range r, (2 * ((j : R) - (i : R))) = (r : R) ^ 2 - (2 * (i : R) + 1) * (r : R) := by
  induction r with
  | zero => simp
  | succ r ih => rw [sum_range_succ, ih]; push_cast; ring

/-- `content2` is twice the sum of the contents `column − row` over the boxes. -/
theorem content2_eq_boxes (r : Fin 4 → ℕ) :
    content2 (fun i => (r i : R)) = ∑ i, ∑ j ∈ range (r i), (2 * ((j : R) - ((i : ℕ) : R))) := by
  simp only [content2, row_content]

/-- The rows for `N = 2a + ε` neutrons and `Z = 2b + η` protons. -/
def rows (a b ε η : R) : Fin 4 → R := ![a + ε, a, b + η, b]

/-- Eight times the content, with the parities as indicators (`ε² = ε`, `η² = η`). -/
theorem content_eight (a b ε η N Z : R) (hε : ε ^ 2 = ε) (hη : η ^ 2 = η)
    (hN : N = 2 * a + ε) (hZ : Z = 2 * b + η) :
    4 * content2 (rows a b ε η)
      = (N + Z) ^ 2 - 16 * (N + Z) + (N - Z) ^ 2 + 8 * (N - Z) + 6 * (ε + η) := by
  subst hN; subst hZ
  simp only [content2, rows, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
    Fin.val_zero, Fin.val_one, Fin.val_two]
  simp only [show ((3 : Fin 4) : ℕ) = 3 from rfl]
  push_cast
  linear_combination 2 * hε + 2 * hη

/-- Even-even nuclei of the same mass: asymmetry `D²` with a linear term `8 D`. -/
theorem asymmetry_step (κ a b m : R) (h : a + b = 2 * m) :
    κ * (4 * content2 (rows a b 0 0) - 4 * content2 (rows m m 0 0))
      = κ * ((2 * a - 2 * b) ^ 2 + 8 * (2 * a - 2 * b)) := by
  rw [content_eight a b 0 0 (2 * a) (2 * b) (by ring) (by ring) (by ring) (by ring),
    content_eight m m 0 0 (2 * m) (2 * m) (by ring) (by ring) (by ring) (by ring)]
  linear_combination κ * (4 * (a + b + 2 * m) - 32) * h

/-- The odd species: at the same `N − Z` and `A`, each odd species adds `6` where `D²` has
coefficient `1`.  Stated for the smooth part `f(N, Z)` removed. -/
theorem pairing_step (a b ε η N Z : R) (hε : ε ^ 2 = ε) (hη : η ^ 2 = η)
    (hN : N = 2 * a + ε) (hZ : Z = 2 * b + η) :
    4 * content2 (rows a b ε η)
      - ((N + Z) ^ 2 - 16 * (N + Z) + (N - Z) ^ 2 + 8 * (N - Z)) = 6 * (ε + η) := by
  rw [content_eight a b ε η N Z hε hη hN hZ]; ring

/-- `N = Z = 2a + 1`: the diagram is `(a+1, a+1, a, a)`, and the excess is `20`. -/
theorem odd_odd_symmetric (a A : R) (hA : A = 2 * (2 * a + 1)) :
    4 * content2 ![a + 1, a + 1, a, a] - (A ^ 2 - 16 * A) = 20 := by
  subst hA
  simp only [content2, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
    Fin.val_zero, Fin.val_one, Fin.val_two]
  simp only [show ((3 : Fin 4) : ℕ) = 3 from rfl]
  push_cast
  ring

/-! ### The sign `(−1)^{n(λ)}` is not a pairing term (bean `qou-nvoq`) -/

/-- `n(λ) = Σ_i i·λ_i` for the four rows. -/
def nStat4 (r : Fin 4 → ℕ) : ℕ := ∑ i : Fin 4, (i : ℕ) * r i

/-- For the spin-isospin diagram the sign `(−1)^{n(λ)}` does not see the parities of `N` and `Z`. -/
theorem sign_ignores_parity (a b ε η : ℕ) :
    (-1 : R) ^ nStat4 ![a + ε, a, b + η, b] = (-1) ^ (a + b) := by
  have h : nStat4 ![a + ε, a, b + η, b] = (a + b) + 2 * (2 * b + η) := by
    simp only [nStat4, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      Fin.val_zero, Fin.val_one, Fin.val_two]
    simp only [show ((3 : Fin 4) : ℕ) = 3 from rfl]
    ring
  rw [h, pow_add, pow_mul]; simp

/-- For the conjugate (spatial) diagram `n(λ') = Σ_i C(λ_i, 2)`.  With `N` odd and `Z` even the sign
is `(−1)^a`, so it flips between the neighbours `N = 2a + 1` and `N = 2a + 3`; a pairing term takes
the same value at both. -/
theorem conjugate_sign_alternates (a b : ℕ) :
    (-1 : R) ^ ((a + 1).choose 2 + a.choose 2 + b.choose 2 + b.choose 2) = (-1) ^ a := by
  have h : (a + 1).choose 2 + a.choose 2 + b.choose 2 + b.choose 2
      = a + 2 * (a.choose 2 + b.choose 2) := by
    rw [Nat.choose_succ_succ' a 1, Nat.choose_one_right]; ring
  rw [h, pow_add, pow_mul]; simp

/-! ### Contacts against all pairs -/

section Average

variable {V : Type*} [Fintype V] [DecidableEq V]

omit [Fintype V] in
/-- Some permutation carries one ordered pair of sites to any other. -/
theorem exists_perm_pair {i j k l : V} (hij : i ≠ j) (hkl : k ≠ l) :
    ∃ τ : Equiv.Perm V, τ i = k ∧ τ j = l := by
  refine ⟨Equiv.swap (Equiv.swap i k j) l * Equiv.swap i k, ?_, ?_⟩
  · have h : k ≠ Equiv.swap i k j := fun h => hij (by
      have := congrArg (Equiv.swap i k) h
      simpa using this)
    simp [Equiv.swap_apply_of_ne_of_ne h hkl]
  · simp

/-- **Averaging over placements.** Summed over all relabellings of the `A` sites, the pair terms on
any set `C` of contacts are the fraction `|C|/(A(A−1))` of the sum over all ordered pairs. -/
theorem contacts_average (g : V → V → R) (C : Finset (V × V)) (hC : ∀ e ∈ C, e.1 ≠ e.2) :
    ((Fintype.card V * (Fintype.card V - 1) : ℕ) : R)
        * ∑ τ : Equiv.Perm V, ∑ e ∈ C, g (τ e.1) (τ e.2)
      = (C.card : R) * ((Fintype.card V).factorial
          * ∑ e ∈ (univ : Finset V).offDiag, g e.1 e.2) := by
  have hS : ∀ i j k l : V, i ≠ j → k ≠ l →
      ∑ τ : Equiv.Perm V, g (τ i) (τ j) = ∑ τ : Equiv.Perm V, g (τ k) (τ l) := by
    intro i j k l hij hkl
    obtain ⟨ρ, h1, h2⟩ := exists_perm_pair hij hkl
    refine (Fintype.sum_equiv (Equiv.mulRight ρ) _ _ fun τ => ?_).symm
    simp [h1, h2]
  have hall : ∀ e ∈ C, ((Fintype.card V * (Fintype.card V - 1) : ℕ) : R)
        * ∑ τ : Equiv.Perm V, g (τ e.1) (τ e.2)
      = (Fintype.card V).factorial * ∑ e ∈ (univ : Finset V).offDiag, g e.1 e.2 := by
    intro e he
    have h1 : ∑ f ∈ (univ : Finset V).offDiag, ∑ τ : Equiv.Perm V, g (τ f.1) (τ f.2)
        = ((Fintype.card V * (Fintype.card V - 1) : ℕ) : R)
          * ∑ τ : Equiv.Perm V, g (τ e.1) (τ e.2) := by
      rw [sum_congr rfl fun f hf => hS f.1 f.2 e.1 e.2 (mem_offDiag.mp hf).2.2 (hC e he),
        sum_const, nsmul_eq_mul, offDiag_card, card_univ, Nat.mul_sub_one]
    have h2 : ∀ τ : Equiv.Perm V, ∑ f ∈ (univ : Finset V).offDiag, g (τ f.1) (τ f.2)
        = ∑ f ∈ (univ : Finset V).offDiag, g f.1 f.2 := fun τ =>
      sum_equiv (Equiv.prodCongr τ τ) (fun f => by simp) (fun f _ => by simp)
    rw [← h1, sum_comm, sum_congr rfl fun τ _ => h2 τ, sum_const, nsmul_eq_mul, card_univ,
      Fintype.card_perm]
  rw [sum_comm, mul_sum, sum_congr rfl hall, sum_const, nsmul_eq_mul]

end Average

end QOU.Nuclear.ExchangeRatio
