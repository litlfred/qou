import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Tauto

/-!
# The quantum group of type A on words of three letters

Let `L` be a set of letters. Two different letters `a` and `b` give three operators on `R^L`: `E` takes the letter `b` to `a`,
`F` takes `a` to `b`, and `K` multiplies `a` by `q` and `b` by `q⁻¹`. The coproduct

  `Δ(E) = E ⊗ K + 1 ⊗ E`,  `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`,  `Δ(K) = K ⊗ K`

lets them act on functions of words of three letters: `raise`, `lower` and `torus`. This module proves the relations of the quantum
group for letters `a, b, c`, where `a, b` and `b, c` are the two neighbouring pairs:

* `raise_eq_tensor`, `lower_eq_tensor`, `torus_eq_tensor`: the operators are the ones that the coproduct gives;
* `torus_torus`, `torus_comm`, `torus_raise`, `torus_lower`, `torus_raise_next`, `raise_lower`, `raise_lower_next`,
  `serre_raise`, `serre_lower` and so on: the relations of `U_q(sl₃)`;
* `rootRaise_rootLower`: the root vectors `E_θ = E₁E₂ - q⁻¹E₂E₁` and `F_θ = F₂F₁ - qF₁F₂` satisfy
  `E_θ F_θ - F_θ E_θ = (K_θ - K_θ⁻¹) / (q - q⁻¹)` with `K_θ = K₁K₂`, and `torus_rootRaise`,
  `torus_rootLower` are the relations with `K_θ`. So they are the quantum group of the root that joins `a` and `c`.

Everything holds over a commutative ring, with a unit `q`; `p` stands for `q⁻¹`. The proofs compare the coefficients of every word:
a letter is `a`, `b`, `c` or none of them, which leaves finitely many identities in `q` and `p` with `p q = 1`.
-/

set_option autoImplicit false

namespace QOU.Core.QuantumGroupWords

variable {R : Type*} [CommRing R] {L : Type*} [DecidableEq L]

/-- The eigenvalue of `K` on the letter `x`. -/
def weight (q p : R) (a b x : L) : R := if x = a then q else if x = b then p else 1

/-- `E` on words of three letters. -/
def raise (q p : R) (a b : L) (v : L × L × L → R) : L × L × L → R := fun w =>
  (if w.1 = a then weight q p a b w.2.1 * weight q p a b w.2.2 * v (b, w.2.1, w.2.2) else 0) +
    (if w.2.1 = a then weight q p a b w.2.2 * v (w.1, b, w.2.2) else 0) +
      if w.2.2 = a then v (w.1, w.2.1, b) else 0

/-- `F` on words of three letters. -/
def lower (q p : R) (a b : L) (v : L × L × L → R) : L × L × L → R := fun w =>
  (if w.1 = b then v (a, w.2.1, w.2.2) else 0) +
    (if w.2.1 = b then weight p q a b w.1 * v (w.1, a, w.2.2) else 0) +
      if w.2.2 = b then weight p q a b w.1 * weight p q a b w.2.1 * v (w.1, w.2.1, a) else 0

/-- `K` on words of three letters. The inverse is `torus p q a b`. -/
def torus (q p : R) (a b : L) (v : L × L × L → R) : L × L × L → R := fun w =>
  weight q p a b w.1 * weight q p a b w.2.1 * weight q p a b w.2.2 * v w

section Tensor

variable [Fintype L]

/-- The operator `A ⊗ B ⊗ C` on words, from tables on letters. -/
def tensor (A B C : L → L → R) (v : L × L × L → R) : L × L × L → R := fun w =>
  ∑ x, ∑ y, ∑ z, A w.1 x * B w.2.1 y * C w.2.2 z * v (x, y, z)

/-- The table of `E` on one letter; with `a` and `b` exchanged it is the table of `F`. -/
def letterE (a b x y : L) : R := if x = a ∧ y = b then 1 else 0

/-- The table of a diagonal operator on one letter. -/
def letterDiag (d : L → R) (x y : L) : R := if x = y then d x else 0

/-- `Δ²(E) = E ⊗ K ⊗ K + 1 ⊗ E ⊗ K + 1 ⊗ 1 ⊗ E`. -/
theorem raise_eq_tensor (q p : R) (a b : L) (v : L × L × L → R) :
    raise q p a b v = tensor (letterE a b) (letterDiag (weight q p a b)) (letterDiag (weight q p a b)) v +
      tensor (letterDiag fun _ => 1) (letterE a b) (letterDiag (weight q p a b)) v +
        tensor (letterDiag fun _ => 1) (letterDiag fun _ => 1) (letterE a b) v := by
  funext ⟨x, y, z⟩
  simp [raise, tensor, letterE, letterDiag, ite_and]

/-- `Δ²(F) = F ⊗ 1 ⊗ 1 + K⁻¹ ⊗ F ⊗ 1 + K⁻¹ ⊗ K⁻¹ ⊗ F`. -/
theorem lower_eq_tensor (q p : R) (a b : L) (v : L × L × L → R) :
    lower q p a b v = tensor (letterE b a) (letterDiag fun _ => 1) (letterDiag fun _ => 1) v +
      tensor (letterDiag (weight p q a b)) (letterE b a) (letterDiag fun _ => 1) v +
        tensor (letterDiag (weight p q a b)) (letterDiag (weight p q a b)) (letterE b a) v := by
  funext ⟨x, y, z⟩
  simp [lower, tensor, letterE, letterDiag, ite_and]

/-- `Δ²(K) = K ⊗ K ⊗ K`. -/
theorem torus_eq_tensor (q p : R) (a b : L) (v : L × L × L → R) :
    torus q p a b v =
      tensor (letterDiag (weight q p a b)) (letterDiag (weight q p a b)) (letterDiag (weight q p a b)) v := by
  funext ⟨x, y, z⟩
  simp [torus, tensor, letterDiag]

end Tensor

/-- The root vector `E_θ = E₁E₂ - q⁻¹E₂E₁` of the root that joins `a` and `c`. -/
def rootRaise (q p : R) (a b c : L) (v : L × L × L → R) : L × L × L → R := fun w =>
  raise q p a b (raise q p b c v) w - p * raise q p b c (raise q p a b v) w

/-- The root vector `F_θ = F₂F₁ - qF₁F₂` of the root that joins `a` and `c`. -/
def rootLower (q p : R) (a b c : L) (v : L × L × L → R) : L × L × L → R := fun w =>
  lower q p b c (lower q p a b v) w - q * lower q p a b (lower q p b c v) w

variable {q p : R} {a b c : L}

omit [DecidableEq L] in
private theorem letter_cases (a b c x : L) : x = a ∨ x = b ∨ x = c ∨ (x ≠ a ∧ x ≠ b ∧ x ≠ c) := by tauto

/-- Compare the coefficients of every word: split each letter into `a`, `b`, `c` or another one. -/
local macro "words" "[" a:term "," b:term "," c:term "]" x:term "," y:term "," z:term : tactic => `(tactic|
  (rcases letter_cases $a $b $c $x with h1 | h1 | h1 | ⟨h1, h2, h3⟩ <;>
    rcases letter_cases $a $b $c $y with h4 | h4 | h4 | ⟨h4, h5, h6⟩ <;>
    rcases letter_cases $a $b $c $z with h7 | h7 | h7 | ⟨h7, h8, h9⟩ <;>
    simp [*, rootRaise, rootLower, raise, lower, torus, weight] <;> grobner))

/-- `K K⁻¹ = 1`. -/
theorem torus_torus (h : p * q = 1) (a b : L) (v : L × L × L → R) (w : L × L × L) :
    torus q p a b (torus p q a b v) w = v w := by
  obtain ⟨x, y, z⟩ := w
  have key : ∀ x, weight q p a b x * weight p q a b x = 1 := fun x => by
    unfold weight; split_ifs
    · rw [mul_comm, h]
    · exact h
    · exact one_mul 1
  simp only [torus]
  linear_combination v (x, y, z) * (weight q p a b y * weight p q a b y * (weight q p a b z * weight p q a b z) * key x +
    weight q p a b z * weight p q a b z * key y + key z)

/-- `K₁ K₂ = K₂ K₁`. -/
theorem torus_comm (a b c d : L) (v : L × L × L → R) (w : L × L × L) :
    torus q p a b (torus q p c d v) w = torus q p c d (torus q p a b v) w := by
  simp only [torus]; ring

/-- `K₁ E₁ = q² E₁ K₁`. -/
theorem torus_raise (h : p * q = 1) (hab : a ≠ b) (v : L × L × L → R) (w : L × L × L) :
    torus q p a b (raise q p a b v) w = q ^ 2 * raise q p a b (torus q p a b v) w := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm
  words [a, b, b] x, y, z

/-- `K₁ F₁ = q⁻² F₁ K₁`. -/
theorem torus_lower (h : p * q = 1) (hab : a ≠ b) (v : L × L × L → R) (w : L × L × L) :
    torus q p a b (lower q p a b v) w = p ^ 2 * lower q p a b (torus q p a b v) w := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm
  words [a, b, b] x, y, z

/-- `E₁ F₁ - F₁ E₁ = (K₁ - K₁⁻¹) / (q - q⁻¹)`, without the denominator. -/
theorem raise_lower (h : p * q = 1) (hab : a ≠ b) (v : L × L × L → R) (w : L × L × L) :
    (q - p) * (raise q p a b (lower q p a b v) w - lower q p a b (raise q p a b v) w) =
      torus q p a b v w - torus p q a b v w := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm
  words [a, b, b] x, y, z

section Three

variable (h : p * q = 1) (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) (v : L × L × L → R) (w : L × L × L)

include h hab hbc hac

/-- `K₁ E₂ = q⁻¹ E₂ K₁`. -/
theorem torus_raise_next : torus q p a b (raise q p b c v) w = p * raise q p b c (torus q p a b v) w := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  words [a, b, c] x, y, z

/-- `K₂ E₁ = q⁻¹ E₁ K₂`. -/
theorem torus_raise_prev : torus q p b c (raise q p a b v) w = p * raise q p a b (torus q p b c v) w := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  words [a, b, c] x, y, z

/-- `K₁ F₂ = q F₂ K₁`. -/
theorem torus_lower_next : torus q p a b (lower q p b c v) w = q * lower q p b c (torus q p a b v) w := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  words [a, b, c] x, y, z

/-- `K₂ F₁ = q F₁ K₂`. -/
theorem torus_lower_prev : torus q p b c (lower q p a b v) w = q * lower q p a b (torus q p b c v) w := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  words [a, b, c] x, y, z

/-- `E₁ F₂ = F₂ E₁`. -/
theorem raise_lower_next : raise q p a b (lower q p b c v) w = lower q p b c (raise q p a b v) w := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  words [a, b, c] x, y, z

/-- `E₂ F₁ = F₁ E₂`. -/
theorem raise_lower_prev : raise q p b c (lower q p a b v) w = lower q p a b (raise q p b c v) w := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  words [a, b, c] x, y, z

/-- `E₁² E₂ - (q + q⁻¹) E₁ E₂ E₁ + E₂ E₁² = 0`. -/
theorem serre_raise : raise q p a b (raise q p a b (raise q p b c v)) w -
    (q + p) * raise q p a b (raise q p b c (raise q p a b v)) w + raise q p b c (raise q p a b (raise q p a b v)) w = 0 := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  words [a, b, c] x, y, z

/-- `E₂² E₁ - (q + q⁻¹) E₂ E₁ E₂ + E₁ E₂² = 0`. -/
theorem serre_raise' : raise q p b c (raise q p b c (raise q p a b v)) w -
    (q + p) * raise q p b c (raise q p a b (raise q p b c v)) w + raise q p a b (raise q p b c (raise q p b c v)) w = 0 := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  words [a, b, c] x, y, z

/-- `F₁² F₂ - (q + q⁻¹) F₁ F₂ F₁ + F₂ F₁² = 0`. -/
theorem serre_lower : lower q p a b (lower q p a b (lower q p b c v)) w -
    (q + p) * lower q p a b (lower q p b c (lower q p a b v)) w + lower q p b c (lower q p a b (lower q p a b v)) w = 0 := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  words [a, b, c] x, y, z

/-- `F₂² F₁ - (q + q⁻¹) F₂ F₁ F₂ + F₁ F₂² = 0`. -/
theorem serre_lower' : lower q p b c (lower q p b c (lower q p a b v)) w -
    (q + p) * lower q p b c (lower q p a b (lower q p b c v)) w + lower q p a b (lower q p b c (lower q p b c v)) w = 0 := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  words [a, b, c] x, y, z

/-- `K_θ E_θ = q² E_θ K_θ`, where `K_θ = K₁K₂`. -/
theorem torus_rootRaise : torus q p a b (torus q p b c (rootRaise q p a b c v)) w =
    q ^ 2 * rootRaise q p a b c (torus q p a b (torus q p b c v)) w := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  words [a, b, c] x, y, z

/-- `K_θ F_θ = q⁻² F_θ K_θ`, where `K_θ = K₁K₂`. -/
theorem torus_rootLower : torus q p a b (torus q p b c (rootLower q p a b c v)) w =
    p ^ 2 * rootLower q p a b c (torus q p a b (torus q p b c v)) w := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  words [a, b, c] x, y, z

set_option maxHeartbeats 1600000 in
-- the proof compares the coefficients of 64 kinds of words in one step
/-- **The root vectors generate the quantum group of the root that joins `a` and `c`**:
`E_θ F_θ - F_θ E_θ = (K₁K₂ - (K₁K₂)⁻¹) / (q - q⁻¹)`, without the denominator. -/
theorem rootRaise_rootLower : (q - p) * (rootRaise q p a b c (rootLower q p a b c v) w -
    rootLower q p a b c (rootRaise q p a b c v) w) =
      torus q p a b (torus q p b c v) w - torus p q a b (torus p q b c v) w := by
  obtain ⟨x, y, z⟩ := w
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  words [a, b, c] x, y, z

end Three

end QOU.Core.QuantumGroupWords
