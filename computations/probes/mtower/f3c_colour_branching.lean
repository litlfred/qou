import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# M_tower front F3c — colour branching of the conditional expectation on `H_3`

Probe-side Lean for `computations/probes/mtower/f3c_colour_branching_probe.py` (epic `qou-mfx2`).
Not a content block.

Colour weights at convention D (`HeckeTemperleyLieb/OcneanuWeightWenzl.lean:130`, with `Q = q²`):
`w μ = s_μ(1, Q) / (1 + Q)^|μ|`, so `w₃ = (1+Q+Q²+Q³)/(1+Q)³`, `w₂₁ = (Q+Q²)/(1+Q)³`,
`w₂ = (1+Q+Q²)/(1+Q)²`, `w₁₁ = Q/(1+Q)²`.

* `weight_branch_2`, `weight_branch_11`: Markov consistency of the colour weights along the
  Bratteli diagram, `w₂ = w₃ + w₂₁` and `w₁₁ = w₂₁` (each level-2 colour collects the weights of
  the level-3 colours above it).
* `colour_branching_H3`: given the Gelfand–Tsetlin restriction `(2,1)↓ = (2) ⊕ (1,1)` (so `y ∈ H₂`
  acts as the scalar `u` on `(3)`, as `diag(u, v)` on `(2,1)`, `u` on `(2)`, `v` on `(1,1)`), the
  colour-branched expectation `E₂ = (w₃ a + w₂₁ B₁₁)/w₂`, `E₁₁ = w₂₁ B₂₂ / w₁₁` satisfies the
  defining property `τ(y x) = τ(y E x)` for every such `y`: the branching rule
  `ρ_μ(E x) = Σ_{λ ⊃ μ} (w_λ / w_μ) [ρ_λ(x)]_{μμ}`.

What is assumed, not proved: that the GT basis diagonalises the restriction (standard
seminormal-form fact) and that `τ = Σ_μ w_μ χ_μ` (the corpus Ocneanu-weight statement).
No `sorry`, no axiom.
-/

namespace QOU.MTowerF3c

variable {K : Type*} [Field K]

/-- Colour weights at convention D, as functions of `Q = q²`. -/
def w3 (Q : K) : K := (1 + Q + Q ^ 2 + Q ^ 3) / (1 + Q) ^ 3
def w21 (Q : K) : K := (Q + Q ^ 2) / (1 + Q) ^ 3
def w2 (Q : K) : K := (1 + Q + Q ^ 2) / (1 + Q) ^ 2
def w11 (Q : K) : K := Q / (1 + Q) ^ 2

theorem weight_branch_2 (Q : K) (hQ : 1 + Q ≠ 0) : w2 Q = w3 Q + w21 Q := by
  unfold w2 w3 w21
  field_simp
  ring

theorem weight_branch_11 (Q : K) (hQ : 1 + Q ≠ 0) : w11 Q = w21 Q := by
  unfold w11 w21
  field_simp

theorem weights_sum_one (Q : K) (hQ : 1 + Q ≠ 0) : w3 Q + 2 * w21 Q = 1 := by
  unfold w3 w21
  field_simp
  ring

/-- **Colour branching on `H₃`.** For `x` with colour data `a = ρ₍₃₎(x)` and the GT-diagonal
entries `B₁₁, B₂₂` of `ρ₍₂,₁₎(x)`, and any `y ∈ H₂` (colour values `u` on `(2)`, `v` on `(1,1)`),
`τ(y x) = w₃ u a + w₂₁ (u B₁₁ + v B₂₂)` equals `τ(y E x) = w₂ u E₂ + w₁₁ v E₁₁`. -/
theorem colour_branching_H3 (Q a B11 B22 u v : K) (hQ : 1 + Q ≠ 0) (hQ0 : Q ≠ 0)
    (h2 : 1 + Q + Q ^ 2 ≠ 0) :
    w3 Q * u * a + w21 Q * (u * B11 + v * B22)
      = w2 Q * u * ((w3 Q * a + w21 Q * B11) / w2 Q) + w11 Q * v * (w21 Q * B22 / w11 Q) := by
  have hw2 : w2 Q ≠ 0 := by
    unfold w2; exact div_ne_zero h2 (pow_ne_zero _ hQ)
  have hw11 : w11 Q ≠ 0 := by
    unfold w11; exact div_ne_zero hQ0 (pow_ne_zero _ hQ)
  field_simp
  ring

/-- **The bond (2-strand) slot.** For colour eigenvalues `l₊, l₋` and weights `w₂, w₁₁`, the
expectation onto `H₁` is the colour-weighted mean `τ = w₂ l₊ + w₁₁ l₋`, and the layer ratio is
`R = (w₂ l₊² + w₁₁ l₋²)/(w₂ l₊ + w₁₁ l₋)²`; with `w₂ + w₁₁ = 1` its excess over `1` is the colour
variance: `R − 1 = w₂ w₁₁ (l₊ − l₋)² / τ²`. -/
theorem bond_ratio_variance (Q lp lm : K) (hQ : 1 + Q ≠ 0)
    (ht : w2 Q * lp + w11 Q * lm ≠ 0) :
    (w2 Q * lp ^ 2 + w11 Q * lm ^ 2) / (w2 Q * lp + w11 Q * lm) ^ 2 - 1
      = w2 Q * w11 Q * (lp - lm) ^ 2 / (w2 Q * lp + w11 Q * lm) ^ 2 := by
  have hs : w2 Q + w11 Q = 1 := by unfold w2 w11; field_simp; ring
  rw [div_sub_one (pow_ne_zero _ ht)]
  congr 1
  have : w11 Q = 1 - w2 Q := by linear_combination hs
  rw [this]
  ring

end QOU.MTowerF3c
