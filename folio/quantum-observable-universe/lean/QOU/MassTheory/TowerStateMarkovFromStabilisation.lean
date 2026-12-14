import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# N13: what "compatible with the tower" leaves free, and what stabilisation adds

Named choice N13 says the centre state of the mass channel is Markov. This file separates the
two halves of that sentence at level three of the Hecke tower `H₁ ⊂ H₂ ⊂ H₃`, the first level
at which the rank-two row cap says anything.

Notation. `q qi` with `q * qi = 1` (so `qi = q⁻¹` without a field), `[2] = q + qi`.
A trace on `H₂` is `a χ_(2) + b χ_(1,1)`; on the basis `1, σ` it takes the values `a + b` and
`q a − qi b`. A trace on `H₃` is `y₃ χ_(3) + y₂₁ χ_(2,1) + y₁₁₁ χ_(1³)`; on the class
representatives `1, σ₀, σ₀σ₁` it takes the values `y₃ + 2y₂₁ + y₁₁₁`,
`q y₃ + (q − qi) y₂₁ − qi y₁₁₁` and `q² y₃ − y₂₁ + qi² y₁₁₁` (the `H₃(q)` character table used in
`prop:markov-trace-frobenius-selection`).

* **Compatibility alone does not fix the state** (`compatible_rowCap_weights`). A level-3 trace
  whose restriction to `H₂` is the level-2 trace (`H₂ ⊂ H₃`), normalised (`a + b = 1`) and with
  the row cap `y₁₁₁ = 0`, has weights `(1 − 2b, b, 0)` for a free `b`. The only hypothesis
  beyond the ring is that `[2]` is not a zero divisor, which holds in `ℤ[q, q⁻¹]`.
* **The Markov defect** (`markov_defect`). On that family,
  `τ₃(σ₀σ₁) − τ₂(σ)² = b (1 − [2]² b)`. So the Markov equation at level three holds exactly when
  `b (1 − [2]² b) = 0` (`markov_iff_defect_zero`); over a domain with `b ≠ 0` (faithfulness)
  this is `[2]² b = 1`, and then `z [2] = q²` with `z = τ₂(σ)` (`markov_forces_z`).
* **The classical (post-transcription) state is compatible and not Markov**
  (`classical_defect`). The product state `Tr((½)^{⊗n} ·)` has `b = d²`, `2d = 1`, and defect
  `−(q − qi)² d⁴`: zero only if `(q − qi)² d⁴ = 0`, i.e. `q² = 1` at a unit `d`.
* **Product states** (`product_state_compatible`, `product_markov_point`). The state
  `Tr(D^{⊗n} ·)`, `D = diag(d₁, d₂)`, `d₁ + d₂ = 1`, has level-2 weights `(h₂(d₁,d₂), d₁d₂)` (Schur functions `s_(2)`, `s_(1,1)`),
  so `b = d₁ d₂`, and is Markov at level three iff `d₁ d₂ (1 − [2]² d₁ d₂) = 0`.
  If `[2]² d₁ d₂ = 1` and `[2] s = 1`, then `(d₁ − q s)(d₁ − qi s) = 0`: the only faithful Markov
  product state is `D = K/[2]`, the quantum trace (up to the Weyl flip, which gives the same trace).
* **Stabilisation is the Markov equation** (`unknot_invariance_gives_markov`). The words
  `1 ∈ B₁`, `σ₁ ∈ B₂`, `σ₁σ₂ ∈ B₃` all close to the unknot, with writhe `0, 1, 2`. If a
  normalisation `F(β) = λⁿ θ^{−e(β)} τ(β)` (one factor per strand, one per crossing, both units)
  gives the three the same value, then `τ₂(σ) = θ λ⁻¹ =: z` and `τ₃(σ₀σ₁) = z²`, which is the
  level-three Markov equation above.

So, given the derived rank-two fibre (row cap) and faithfulness, N13 is equivalent to: *the state,
up to a per-strand and per-crossing normalisation, takes the same value on braids with the same
closure* — Markov's theorem (conjugation and stabilisation generate closure equivalence;
Markov 1936, Birman 1974 Thm 2.3) reads this as "the state reads the closed framed link". That
the general statement follows at every level is Ocneanu–Jones uniqueness (Jones 1987, §5), cited
and not formalised here. Compatibility with the inclusions alone leaves a free parameter
already at level three (at `q = 1` the extremal compatible states are the Thoma family
`α₁ + α₂ = 1`; Thoma 1964, Vershik–Kerov 1981).

Ring-first: every statement is over a commutative ring; the two field-type steps (cancel a
non-zero `b`, cancel `[2]`) are named hypotheses. No measured value. No `sorry`, no axiom.
-/

namespace QOU.MassTheory.TowerStateMarkov

variable {R : Type*} [CommRing R]

/-! ## Level-two and level-three trace values -/

/-- Level-2 trace value on `σ` for weights `a` on `(2)` and `b` on `(1,1)`. -/
def t2Sigma (q qi a b : R) : R := q * a - qi * b

/-- Level-3 trace value on `1`. -/
def t3One (y3 y21 y111 : R) : R := y3 + 2 * y21 + y111

/-- Level-3 trace value on `σ₀` (equal to its value on `σ₁`: they are conjugate in `B₃`). -/
def t3S (q qi y3 y21 y111 : R) : R := q * y3 + (q - qi) * y21 - qi * y111

/-- Level-3 trace value on `σ₀σ₁`. -/
def t3SS (q qi y3 y21 y111 : R) : R := q ^ 2 * y3 - y21 + qi ^ 2 * y111

/-! ## 1. Compatibility with the inclusion plus the row cap leaves `b` free -/

/-- A normalised level-3 trace with the row cap, whose restriction to `H₂` is the level-2 trace
`(a, b)` with `a + b = 1`, has weights `(1 − 2b, b, 0)`. Hypothesis: `[2]` is not a zero divisor. -/
theorem compatible_rowCap_weights (q qi a b y3 y21 y111 : R)
    (h2 : ∀ x : R, (q + qi) * x = 0 → x = 0)
    (hab : a + b = 1) (hcap : y111 = 0)
    (hone : t3One y3 y21 y111 = 1)
    (hsig : t3S q qi y3 y21 y111 = t2Sigma q qi a b) :
    y21 = b ∧ y3 = 1 - 2 * b := by
  subst hcap
  unfold t3One at hone
  unfold t3S t2Sigma at hsig
  have hy3 : y3 = 1 - 2 * y21 := by linear_combination hone
  have hk : (q + qi) * (y21 - b) = 0 := by
    rw [hy3] at hsig
    have ha : a = 1 - b := by linear_combination hab
    rw [ha] at hsig
    linear_combination -hsig
  have hy21 : y21 = b := by
    have := h2 _ hk
    linear_combination this
  exact ⟨hy21, by rw [hy3, hy21]⟩

/-- Conversely every `b` gives a compatible, normalised, row-capped level-3 trace. -/
theorem compatible_rowCap_exists (q qi b : R) :
    t3One (1 - 2 * b) b 0 = 1 ∧
      t3S q qi (1 - 2 * b) b 0 = t2Sigma q qi (1 - b) b := by
  constructor
  · unfold t3One; ring
  · unfold t3S t2Sigma; ring

/-! ## 2. The Markov defect on the compatible family -/

/-- `τ₃(σ₀σ₁) − τ₂(σ)² = b (1 − [2]² b)` on the compatible row-capped family. -/
theorem markov_defect (q qi b : R) (hq : q * qi = 1) :
    t3SS q qi (1 - 2 * b) b 0 - (t2Sigma q qi (1 - b) b) ^ 2
      = b * (1 - (q + qi) ^ 2 * b) := by
  unfold t3SS t2Sigma
  linear_combination (2 * b) * hq

/-- The level-3 Markov equations (`τ₃(σ₂) = z`, `τ₃(σ₁σ₂) = z τ₂(σ₁)` with `z = τ₂(σ)`) hold on
the compatible family exactly when the defect vanishes. The first is automatic from
compatibility (`compatible_rowCap_exists`); the second is the content. -/
theorem markov_iff_defect_zero (q qi b : R) (hq : q * qi = 1) :
    t3SS q qi (1 - 2 * b) b 0 = (t2Sigma q qi (1 - b) b) * (t2Sigma q qi (1 - b) b) ↔
      b * (1 - (q + qi) ^ 2 * b) = 0 := by
  have h := markov_defect q qi b hq
  constructor
  · intro hm; rw [← h, hm]; ring
  · intro hz; rw [hz] at h; linear_combination h

/-- With faithfulness (`b` cancellable), Markov forces `[2]² b = 1` and `z [2] = q²`. -/
theorem markov_forces_z (q qi b : R) (hq : q * qi = 1)
    (hfaith : ∀ x : R, b * x = 0 → x = 0)
    (hm : t3SS q qi (1 - 2 * b) b 0 = (t2Sigma q qi (1 - b) b) * (t2Sigma q qi (1 - b) b)) :
    (q + qi) ^ 2 * b = 1 ∧ t2Sigma q qi (1 - b) b * (q + qi) = q ^ 2 := by
  have hz := (markov_iff_defect_zero q qi b hq).1 hm
  have h1 : 1 - (q + qi) ^ 2 * b = 0 := hfaith _ hz
  have hb : (q + qi) ^ 2 * b = 1 := by linear_combination -h1
  refine ⟨hb, ?_⟩
  unfold t2Sigma
  linear_combination (1 : R) * hq - hb

/-! ## 3. The classical state is compatible and not Markov -/

/-- The classical product state `D = ½·1` has `b = d²` with `2d = 1`; its Markov defect is
`−(q − qi)² d⁴`. -/
theorem classical_defect (q qi d : R) (hq : q * qi = 1) (hd : 2 * d = 1) :
    t3SS q qi (1 - 2 * d ^ 2) (d ^ 2) 0 - (t2Sigma q qi (1 - d ^ 2) (d ^ 2)) ^ 2
      = -((q - qi) ^ 2 * d ^ 4) := by
  rw [markov_defect q qi (d ^ 2) hq]
  have h4 : 4 * d ^ 2 = 1 := by linear_combination (2 * d + 1) * hd
  linear_combination (-(d ^ 2)) * h4 + (-4 * d ^ 4) * hq

/-! ## 4. Product states `Tr(D^{⊗n} ·)` -/

/-- The product state with `D = diag(d₁, d₂)`, `d₁ + d₂ = 1`, has level-2 weights
`(h₂, d₁ d₂) = (s_(2), s_(1,1))(d₁, d₂)` on `((2), (1,1))` (the weight of block `λ` under
`Tr(D^{⊗n} ·)` is the Schur function `s_λ(d₁, d₂)`, by Schur–Weyl duality), and level-3 weights
`(h₃, d₁d₂(d₁ + d₂), 0)`. They are normalised and compatible. -/
theorem product_state_compatible (q qi d1 d2 : R) (hd : d1 + d2 = 1) :
    let a := d1 ^ 2 + d1 * d2 + d2 ^ 2
    let b := d1 * d2
    let y3 := d1 ^ 3 + d1 ^ 2 * d2 + d1 * d2 ^ 2 + d2 ^ 3
    let y21 := d1 * d2 * (d1 + d2)
    a + b = 1 ∧ t3One y3 y21 0 = 1 ∧ t3S q qi y3 y21 0 = t2Sigma q qi a b := by
  intro a b y3 y21
  have hd2 : d2 = 1 - d1 := by linear_combination hd
  subst hd2
  refine ⟨?_, ?_, ?_⟩
  · simp only [a, b]; ring
  · simp only [y3, y21]; unfold t3One; ring
  · simp only [y3, y21, a, b]; unfold t3S t2Sigma; ring

/-- The faithful Markov product states are the quantum trace: if `[2] s = 1` and
`[2]² d₁d₂ = 1`, `d₁ + d₂ = 1`, then `d₁ ∈ {q s, qi s}`, i.e. `D = K/[2]` or its Weyl flip. -/
theorem product_markov_point (q qi s d1 d2 : R) (hq : q * qi = 1)
    (hs : (q + qi) * s = 1) (hd : d1 + d2 = 1) (hm : (q + qi) ^ 2 * (d1 * d2) = 1) :
    (d1 - q * s) * (d1 - qi * s) = 0 := by
  have hss : s ^ 2 = d1 * d2 := by
    linear_combination (-(s ^ 2)) * hm + (d1 * d2) * ((q + qi) * s + 1) * hs
  linear_combination (-d1) * hs + s ^ 2 * hq + hss + d1 * hd

/-- And the quantum point is Markov: `D = K/[2]`, i.e. `d₁ = q s`, `d₂ = qi s`, has
`[2]² d₁ d₂ = 1`. -/
theorem quantum_point_markov (q qi s : R) (hq : q * qi = 1) (hs : (q + qi) * s = 1) :
    q * s + qi * s = 1 ∧ (q + qi) ^ 2 * ((q * s) * (qi * s)) = 1 := by
  constructor
  · linear_combination hs
  · linear_combination ((q + qi) * s + 1) * hs + ((q + qi) * s) ^ 2 * hq

/-! ## 5. Stabilisation invariance on the unknot is the Markov equation -/

/-- `1 ∈ B₁`, `σ₁ ∈ B₂`, `σ₁σ₂ ∈ B₃` close to the unknot with writhe `0, 1, 2`. If the
normalisation `F(β) = λⁿ θ^{−e(β)} τ(β)` (`λ, θ` units, inverses `lami`, `thi`) takes the same
value on the three, then `τ₂(σ) = z := θ λ⁻¹` and `τ₃(σ₁σ₂) = z²`. -/
theorem unknot_invariance_gives_markov (lam lami th thi t2 t3 : R)
    (hL : lam * lami = 1) (hT : th * thi = 1)
    (h1 : lam = lam ^ 2 * thi * t2) (h2 : lam = lam ^ 3 * thi ^ 2 * t3) :
    t2 = th * lami ∧ t3 = (th * lami) ^ 2 := by
  constructor
  · linear_combination (-lami ^ 2 * th) * h1
      + (th * lami - t2 * (lam * lami + 1)) * hL + (-t2 * (lam * lami) ^ 2) * hT
  · linear_combination (-lami ^ 3 * th ^ 2) * h2
      + (th ^ 2 * lami ^ 2 - t3 * (1 + lam * lami + (lam * lami) ^ 2)) * hL
      + (-t3 * (lam * lami) ^ 3 * (1 + th * thi)) * hT

/-- Combined: on the compatible row-capped family, unknot invariance under a per-strand,
per-crossing normalisation forces the Markov defect to vanish. -/
theorem unknot_invariance_forces_defect_zero (q qi b lam lami th thi : R) (hq : q * qi = 1)
    (hL : lam * lami = 1) (hT : th * thi = 1)
    (h1 : lam = lam ^ 2 * thi * t2Sigma q qi (1 - b) b)
    (h2 : lam = lam ^ 3 * thi ^ 2 * t3SS q qi (1 - 2 * b) b 0) :
    b * (1 - (q + qi) ^ 2 * b) = 0 := by
  obtain ⟨e2, e3⟩ := unknot_invariance_gives_markov lam lami th thi _ _ hL hT h1 h2
  apply (markov_iff_defect_zero q qi b hq).1
  rw [e3, e2]; ring

end QOU.MassTheory.TowerStateMarkov
