import Mathlib.Tactic

/-!
# The magnetic vertex in the vacuum algebra `Vac(V) = T(V)/(η)` (muon g−2, attack V1)

Ring-first: `[CommRing R]`, `[Ring A]`, no `ℝ`, no division, no `Matrix`, no `LinearMap`/`Module`;
traces are `A →+ R`. A braid letter is `σᵢ^{±1} = a^{±1} + b_± eᵢ` with `eᵢ` the cup–cap (TL) generators.

* `vac_word` / `vac_response_eq` (**tree level in the vacuum quotient**): for any ring map `f : A →+* B`
  that kills both cups (the action on `Vac₃ = V^{⊗3}/(η)`), a word acts as `f(a)^{#pos} f(a')^{#neg}`.
  So a vertex with as many positive as negative letters (the magnetic `V = σ₀σ₁⁻¹`) leaves every
  additive trace of every lepton unchanged, while `σ₀` multiplies by `f a` (`vac_electric`).
  This is lepton-blind: the response depends only on the vertex.
* `firstOrder_append`, `cupWeighted_response_universal` (**one-cup order, scheme W**): weighting each cup
  term by a nilpotent `ε` (dual numbers), the first-order part of `ℓX` is `s_ℓ·first(X) + first(ℓ)` with
  `s_ℓ` a scalar; so the first-order response coefficient is `t(first X)/t(1)` for every lepton.
* `firstOrder_V_trace`, `cupCoeff_V` : for `V`, `t(first V) = (αβ' + βα')·τₑ`, and under the braid relation
  `α² + αβd + β² = 0`, the inverse relation for `β'`, and `d·τₑ = 1`, this is `−1`.
-/

namespace QOU.StandardModel.VacuumMagneticVertex

/-- A braid letter on three strands: generator (`false` = σ₀, `true` = σ₁) and sign (`true` = +1). -/
abbrev Letter := Bool × Bool

/-- Number of positive letters. -/
def npos : List Letter → ℕ
  | [] => 0
  | (_, s) :: w => (if s then 1 else 0) + npos w

/-- Number of negative letters. -/
def nneg : List Letter → ℕ
  | [] => 0
  | (_, s) :: w => (if s then 0 else 1) + nneg w

theorem npos_append (u v : List Letter) : npos (u ++ v) = npos u + npos v := by
  induction u with
  | nil => simp [npos]
  | cons l u ih => obtain ⟨i, s⟩ := l; simp [npos, ih]; omega

theorem nneg_append (u v : List Letter) : nneg (u ++ v) = nneg u + nneg v := by
  induction u with
  | nil => simp [nneg]
  | cons l u ih => obtain ⟨i, s⟩ := l; simp [nneg, ih]; omega

section Tree

variable {A : Type*} [Ring A]

/-- The snake braiding data: `σᵢ = a + b eᵢ`, `σᵢ⁻¹ = a' + b' eᵢ`. -/
structure TL (A : Type*) [Ring A] where
  a : A
  a' : A
  b : A
  b' : A
  e₀ : A
  e₁ : A

/-- The cup of the letter's generator. -/
def TL.cup (T : TL A) (i : Bool) : A := if i then T.e₁ else T.e₀

/-- The image of a letter. -/
def TL.letter (T : TL A) : Letter → A
  | (i, true) => T.a + T.b * T.cup i
  | (i, false) => T.a' + T.b' * T.cup i

/-- The image of a word. -/
def TL.word (T : TL A) : List Letter → A
  | [] => 1
  | l :: w => T.letter l * T.word w

theorem TL.word_append (T : TL A) (u v : List Letter) :
    T.word (u ++ v) = T.word u * T.word v := by
  induction u with
  | nil => simp [TL.word]
  | cons l u ih => simp [TL.word, ih, mul_assoc]

variable {B : Type*} [Ring B]

/-- **A word acts on the cup quotient by `a^{#pos} a'^{#neg}`.** -/
theorem vac_word (T : TL A) (f : A →+* B) (h0 : f T.e₀ = 0) (h1 : f T.e₁ = 0)
    (hc : Commute (f T.a) (f T.a')) (w : List Letter) :
    f (T.word w) = f T.a ^ npos w * f T.a' ^ nneg w := by
  have hcup : ∀ i, f (T.cup i) = 0 := by intro i; cases i <;> simp [TL.cup, h0, h1]
  induction w with
  | nil => simp [TL.word, npos, nneg]
  | cons l w ih =>
    obtain ⟨i, s⟩ := l
    cases s
    · simp only [TL.word, TL.letter, map_mul, map_add, hcup, mul_zero, add_zero, ih]
      simp only [npos, nneg, Bool.false_eq_true, ↓reduceIte, zero_add]
      rw [Nat.add_comm 1 (nneg w), pow_succ', ← mul_assoc, ((hc.symm).pow_right (npos w)).eq,
        mul_assoc]
    · simp only [TL.word, TL.letter, map_mul, map_add, hcup, mul_zero, add_zero, ih]
      simp only [npos, nneg, ↓reduceIte, zero_add]
      rw [Nat.add_comm 1 (npos w), pow_succ', mul_assoc]

/-- A vertex with balanced exponent acts as `1` on the cup quotient. -/
theorem vac_balanced (T : TL A) (f : A →+* B) (h0 : f T.e₀ = 0) (h1 : f T.e₁ = 0)
    (hinv : f T.a * f T.a' = 1) (hinv' : f T.a' * f T.a = 1)
    (X : List Letter) (hX : npos X = nneg X) : f (T.word X) = 1 := by
  have hc : Commute (f T.a) (f T.a') := by rw [Commute, SemiconjBy, hinv, hinv']
  rw [vac_word T f h0 h1 hc, hX, ← hc.mul_pow, hinv, one_pow]

/-- **Tree-level response in the vacuum quotient**: for every lepton word `ℓ`, every balanced
vertex `X` (e.g. `V = σ₀σ₁⁻¹`) and every additive trace `t`, `t(f(ℓX)) = t(f(ℓ))`. -/
theorem vac_response_eq {R : Type*} [AddCommGroup R] (T : TL A) (f : A →+* B)
    (h0 : f T.e₀ = 0) (h1 : f T.e₁ = 0)
    (hinv : f T.a * f T.a' = 1) (hinv' : f T.a' * f T.a = 1)
    (t : B →+ R) (ℓ X : List Letter) (hX : npos X = nneg X) :
    t (f (T.word (ℓ ++ X))) = t (f (T.word ℓ)) := by
  rw [T.word_append, map_mul, vac_balanced T f h0 h1 hinv hinv' X hX, mul_one]

/-- The magnetic vertex `V = σ₀σ₁⁻¹` is balanced. -/
def V : List Letter := [(false, true), (true, false)]

theorem V_balanced : npos V = nneg V := by decide

/-- **Non-vacuity**: the electric direction `σ₀` multiplies the quotient image by `f a`. -/
theorem vac_electric (T : TL A) (f : A →+* B) (h0 : f T.e₀ = 0) (ℓ : List Letter) :
    f (T.word (ℓ ++ [(false, true)])) = f (T.word ℓ) * f T.a := by
  simp [T.word_append, TL.word, TL.letter, TL.cup, h0]

end Tree

section OneCup

variable {R : Type*} [CommRing R] {A : Type*} [Ring A]

/-- Cup-weighted letters as dual numbers `(zeroth, first)`; the cup term sits at first order.
Scalars come from `R` through `ι`. -/
structure TLW (R A : Type*) [CommRing R] [Ring A] where
  ι : R →+* A
  central : ∀ r x, ι r * x = x * ι r
  α : R
  α' : R
  β : R
  β' : R
  e₀ : A
  e₁ : A

def TLW.cup (T : TLW R A) (i : Bool) : A := if i then T.e₁ else T.e₀

/-- Zeroth-order scalar of a letter. -/
def TLW.z (T : TLW R A) : Letter → R
  | (_, true) => T.α
  | (_, false) => T.α'

/-- First-order (one-cup) part of a letter. -/
def TLW.f1 (T : TLW R A) : Letter → A
  | (i, true) => T.ι T.β * T.cup i
  | (i, false) => T.ι T.β' * T.cup i

/-- Zeroth-order scalar of a word. -/
def TLW.Z (T : TLW R A) : List Letter → R
  | [] => 1
  | l :: w => T.z l * T.Z w

/-- First-order part of a word (dual-number product, `ε² = 0`). -/
def TLW.F (T : TLW R A) : List Letter → A
  | [] => 0
  | l :: w => T.ι (T.z l) * T.F w + T.f1 l * T.ι (T.Z w)

theorem TLW.Z_append (T : TLW R A) (u v : List Letter) : T.Z (u ++ v) = T.Z u * T.Z v := by
  induction u with
  | nil => simp [TLW.Z]
  | cons l u ih => simp [TLW.Z, ih, mul_assoc]

/-- **First order is additive**: `first(uv) = Z(u)·first(v) + first(u)·Z(v)`. -/
theorem TLW.F_append (T : TLW R A) (u v : List Letter) :
    T.F (u ++ v) = T.ι (T.Z u) * T.F v + T.F u * T.ι (T.Z v) := by
  induction u with
  | nil => simp [TLW.F, TLW.Z]
  | cons l u ih =>
    simp only [List.cons_append, TLW.F, TLW.Z, ih, T.Z_append, map_mul, mul_add, add_mul,
      mul_assoc]
    abel

theorem Z_balanced (T : TLW R A) (hα : T.α * T.α' = 1) (X : List Letter)
    (hX : npos X = nneg X) : T.Z X = 1 := by
  have key : ∀ w : List Letter, T.Z w = T.α ^ npos w * T.α' ^ nneg w := by
    intro w
    induction w with
    | nil => simp [TLW.Z, npos, nneg]
    | cons l w ih =>
      obtain ⟨i, s⟩ := l
      cases s <;> simp [TLW.Z, TLW.z, ih, npos, nneg] <;> ring
  rw [key, hX, ← mul_pow, hα, one_pow]

/-- **One-cup response is lepton-universal.** For a balanced vertex `X` and any additive trace `t`
that is `R`-linear on the left (`t (ι r * x) = r * t x`), writing `N = t∘(ℓX)`, `D = t∘ℓ` with zeroth
and first orders `N₀, N₁, D₀, D₁`: `N₀ = D₀ = s·t 1` and `N₁ D₀ − N₀ D₁ = s²·t(1)·t(first X)` with
`s = Z(ℓ)`. So the first-order coefficient of `N/D` is `t(first X)/t(1)`, independent of `ℓ`. -/
theorem cupWeighted_response_universal (T : TLW R A) (hα : T.α * T.α' = 1)
    (t : A →+ R) (ht : ∀ r x, t (T.ι r * x) = r * t x)
    (ℓ X : List Letter) (hX : npos X = nneg X) :
    t (T.ι (T.Z (ℓ ++ X))) = T.Z ℓ * t 1 ∧ t (T.ι (T.Z ℓ)) = T.Z ℓ * t 1 ∧
    t (T.F (ℓ ++ X)) * t (T.ι (T.Z ℓ)) - t (T.ι (T.Z (ℓ ++ X))) * t (T.F ℓ)
      = T.Z ℓ ^ 2 * t 1 * t (T.F X) := by
  have hZX := Z_balanced T hα X hX
  have hι : ∀ r, t (T.ι r) = r * t 1 := by intro r; simpa using ht r 1
  refine ⟨?_, hι _, ?_⟩
  · rw [T.Z_append, hZX, mul_one, hι]
  · rw [T.F_append, hZX, map_one, mul_one, map_add, ht, T.Z_append, hZX, mul_one, hι]
    ring

/-- `first(V)` for `V = σ₀σ₁⁻¹`, traced: `(αβ' + βα')·τₑ` when both cups have trace `τₑ`. -/
theorem firstOrder_V_trace (T : TLW R A) (t : A →+ R) (ht : ∀ r x, t (T.ι r * x) = r * t x)
    (τe : R) (h0 : t T.e₀ = τe) (h1 : t T.e₁ = τe) :
    t (T.F V) = (T.α * T.β' + T.β * T.α') * τe := by
  have hcomm : T.ι T.β * T.e₀ * T.ι T.α' = T.ι (T.β * T.α') * T.e₀ := by
    rw [mul_assoc, ← T.central, ← mul_assoc, ← map_mul]
  simp only [V, TLW.F, TLW.z, TLW.f1, TLW.Z, TLW.cup, Bool.false_eq_true, ↓reduceIte, mul_zero,
    zero_add, mul_one, map_one]
  rw [hcomm, map_add, ← mul_assoc, ← map_mul, ht, ht, h0, h1]
  ring

/-- **The one-cup coefficient of `V` is `−1`** (generic rank): braid relation `α² + αβd + β² = 0`,
`σσ⁻¹ = 1` in the form `β'·c = −β α'` with `c = α + βd` the cup eigenvalue (a unit, `c c' = 1`),
and the Markov value `d·τₑ = 1`. -/
theorem cupCoeff_V (α α' β β' d τe c' : R) (hα : α * α' = 1)
    (hbr : α ^ 2 + α * β * d + β ^ 2 = 0) (hβ' : β' * (α + β * d) = -(β * α'))
    (hc : (α + β * d) * c' = 1) (hτ : d * τe = 1) :
    (α * β' + β * α') * τe = -1 := by
  have key : (α * β' + β * α') * (α + β * d) = -d * (α + β * d) := by
    have hb2 : β ^ 2 = -(α * (α + β * d)) := by linear_combination hbr
    linear_combination α * hβ' + (α' * d) * hb2 + (-(α + β * d) * d) * hα
  have : α * β' + β * α' = -d := by
    have := congrArg (· * c') key
    simpa [mul_assoc, hc] using this
  rw [this]; linear_combination -hτ

/-- Kauffman-sign normalisation `a = q, b = b' = 1, d = −(q + q⁻¹)` (superseded by the owner's
`δ = q + q⁻¹`, see `cupCoeff_V_delta`): the coefficient is `−1`. -/
theorem cupCoeff_V_corpus (q qi τe : R) (hτ : -(q + qi) * τe = 1) :
    (q * 1 + 1 * qi) * τe = -1 := by
  linear_combination -hτ

/-- Owner convention `δ = q + q⁻¹` (card 2026-12-18 23:21Z): `a = q, b = b' = −1`, Markov
`δ·τₑ = 1`. The one-cup coefficient of `V` is again `−1`. -/
theorem cupCoeff_V_delta (q qi τe : R) (hτ : (q + qi) * τe = 1) :
    (q * (-1) + (-1) * qi) * τe = -1 := by
  linear_combination -hτ

end OneCup

end QOU.StandardModel.VacuumMagneticVertex
