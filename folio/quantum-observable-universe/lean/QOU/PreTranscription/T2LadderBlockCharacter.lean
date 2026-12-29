import QOU.PreTranscription.T2VacuumAetherHypothesisStrata
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Positivity

set_option autoImplicit false

/-!
# The character of the stabilised ladder on the two-dimensional block of `H₃`

Over a commutative ring with `q * qi = 1` the two-dimensional block is written with the integral
matrices `σ₀ = (q, 1; 0, -qi)`, `σ₁ = (-qi, 0; 1, q)`. With `h = q - qi`, `δ = q + qi` and
`U` the second-kind Chebyshev sequence (`U 0 = 0`, `U 1 = 1`), for every `g`

* `χ(σ₀^{2(j+1)} σ₁) = -h · U j (δ² - 2)`,
* `χ(σ₀^{2g} σ₁⁻¹) = -h · U (g+1) (δ² - 2)`.

No division is used. Over the quadratic extension of `(k, δ)` the value is anti-invariant under
the deck involution and its square lies in `k`.
-/

namespace QOU.PreTranscription.T2LadderBlockCharacter

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata
  QOU.PreTranscription.T2VacuumAetherHypothesisStrata.AetherExt

section Ring

variable {R : Type*} [CommRing R]

/-- Two-by-two arrays `(a, b; c, d)`. -/
@[ext] structure Block (R : Type*) where
  a : R
  b : R
  c : R
  d : R

/-- Row-by-column product. -/
def Block.mul (x y : Block R) : Block R :=
  ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d, x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩

/-- The trace. -/
def Block.tr (x : Block R) : R := x.a + x.d

/-- The unit array. -/
def Block.unit : Block R := ⟨1, 0, 0, 1⟩

/-- `σ₀` on the two-dimensional block. -/
def s0 (q qi : R) : Block R := ⟨q, 1, 0, -qi⟩

/-- `σ₁` on the two-dimensional block. -/
def s1 (q qi : R) : Block R := ⟨-qi, 0, 1, q⟩

/-- `σ₁⁻¹ = σ₁ - h` on the two-dimensional block. -/
def s1Inv (q qi : R) : Block R := ⟨-q, 0, 1, qi⟩

/-- The arrays satisfy the braid relation, the Hecke relation and `σ₁ σ₁⁻¹ = 1`. -/
theorem block_relations (q qi : R) (hq : q * qi = 1) :
    ((s0 q qi).mul (s1 q qi)).mul (s0 q qi) = ((s1 q qi).mul (s0 q qi)).mul (s1 q qi) ∧
      (s0 q qi).mul (s0 q qi) = ⟨(q - qi) * q + 1, q - qi, 0, (q - qi) * (-qi) + 1⟩ ∧
      (s1 q qi).mul (s1 q qi) = ⟨(q - qi) * (-qi) + 1, 0, q - qi, (q - qi) * q + 1⟩ ∧
      (s1 q qi).mul (s1Inv q qi) = Block.unit := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp only [Block.mul, s0, s1, s1Inv, Block.unit] <;>
    first
      | ring1
      | linear_combination (exp := 1) hq
      | linear_combination (exp := 1) -hq
      | linear_combination (exp := 1) (q + qi) * hq
      | linear_combination (exp := 1) -(q + qi) * hq

/-- `σ₀^m`. -/
def s0Pow (q qi : R) : ℕ → Block R
  | 0 => Block.unit
  | m + 1 => (s0Pow q qi m).mul (s0 q qi)

/-- `[2] · h · U g (δ² - 2) = q^{2g} - q^{-2g}`, that is `h · U g (δ² - 2) = (q^{2g} - q^{-2g})/[2]`,
together with the one-step recursion that contains no `[2]`. -/
theorem offdiag_pair (q qi : R) (hq : q * qi = 1) (m : ℕ) :
    (q + qi) * ((q - qi) * chebU ((q + qi) ^ 2 - 2) m) = q ^ (2 * m) - qi ^ (2 * m) ∧
      (q - qi) * chebU ((q + qi) ^ 2 - 2) (m + 1)
        = q ^ 2 * ((q - qi) * chebU ((q + qi) ^ 2 - 2) m) + qi ^ (2 * m) * (q - qi) := by
  induction m with
  | zero => constructor <;> simp [chebU]
  | succ m ih =>
    obtain ⟨h1, h2⟩ := ih
    have hs : chebU ((q + qi) ^ 2 - 2) (m + 1 + 1)
      = ((q + qi) ^ 2 - 2) * chebU ((q + qi) ^ 2 - 2) (m + 1)
        - chebU ((q + qi) ^ 2 - 2) m := rfl
    have e1 : q ^ (2 * (m + 1)) = q ^ (2 * m) * q ^ 2 := by ring
    have e2 : qi ^ (2 * (m + 1)) = qi ^ (2 * m) * qi ^ 2 := by ring
    refine ⟨?_, ?_⟩
    · rw [h2, e1, e2]
      linear_combination q ^ 2 * h1
    · rw [hs, e2]
      generalize chebU ((q + qi) ^ 2 - 2) (m + 1) = u1 at *
      generalize chebU ((q + qi) ^ 2 - 2) m = u0 at *
      generalize qi ^ (2 * m) = z at *
      linear_combination qi ^ 2 * h2
        + (2 * (q - qi) * u1 + (q - qi) * u0 * (q * qi + 1)) * hq

/-- The even powers in closed form: the off-diagonal entry is `h · U g (δ² - 2)`. -/
theorem s0Pow_even (q qi : R) (hq : q * qi = 1) (g : ℕ) :
    s0Pow q qi (2 * g)
      = ⟨q ^ (2 * g), (q - qi) * chebU ((q + qi) ^ 2 - 2) g, 0, qi ^ (2 * g)⟩ := by
  induction g with
  | zero => ext <;> simp [s0Pow, Block.unit, chebU]
  | succ g ih =>
    have hp : s0Pow q qi (2 * (g + 1))
        = ((s0Pow q qi (2 * g)).mul (s0 q qi)).mul (s0 q qi) := rfl
    obtain ⟨h1, h2⟩ := offdiag_pair q qi hq g
    rw [hp, ih, h2]
    ext <;> simp only [Block.mul, s0]
    · ring1
    · linear_combination (-(q - qi)) * h1
    · ring1
    · ring1

/-- `χ(σ₀^{2g} σ₁)` on the two-dimensional block. -/
def chiPlus (q qi : R) (g : ℕ) : R := ((s0Pow q qi (2 * g)).mul (s1 q qi)).tr

/-- `χ(σ₀^{2g} σ₁⁻¹)` on the two-dimensional block. -/
def chiMinus (q qi : R) (g : ℕ) : R := ((s0Pow q qi (2 * g)).mul (s1Inv q qi)).tr

/-- **Positive stabilisations, without `[2]`**: `χ(σ₀^{2(j+1)} σ₁) = -h · U j (δ² - 2)`. -/
theorem chiPlus_eq (q qi : R) (hq : q * qi = 1) (j : ℕ) :
    chiPlus q qi (j + 1) = -((q - qi) * chebU ((q + qi) ^ 2 - 2) j) := by
  obtain ⟨h1, h2⟩ := offdiag_pair q qi hq j
  unfold chiPlus
  rw [s0Pow_even q qi hq, h2]
  simp only [Block.mul, Block.tr, s1]
  have e1 : q ^ (2 * (j + 1)) = q ^ (2 * j) * q ^ 2 := by ring
  have e2 : qi ^ (2 * (j + 1)) = qi ^ (2 * j) * qi ^ 2 := by ring
  rw [e1, e2]
  generalize q ^ (2 * j) = y at *
  generalize qi ^ (2 * j) = z at *
  generalize chebU ((q + qi) ^ 2 - 2) j = u at *
  linear_combination q * h1 + (-(y * q) + z * qi - (q - qi) * u) * hq

/-- **Positive stabilisations.** `[2] χ(σ₀^{2g} σ₁) = q^{2-2g} - q^{2g-2}` with `g = j + 1`. -/
theorem two_mul_chiPlus (q qi : R) (hq : q * qi = 1) (j : ℕ) :
    (q + qi) * chiPlus q qi (j + 1) = qi ^ (2 * j) - q ^ (2 * j) := by
  rw [chiPlus_eq q qi hq]
  linear_combination -(offdiag_pair q qi hq j).1

/-- **Negative stabilisations**: `χ(σ₀^{2g} σ₁⁻¹) = -h · U (g+1) (δ² - 2)` for every `g`. -/
theorem chiMinus_eq (q qi : R) (hq : q * qi = 1) (g : ℕ) :
    chiMinus q qi g = -((q - qi) * chebU ((q + qi) ^ 2 - 2) (g + 1)) := by
  obtain ⟨h1, h2⟩ := offdiag_pair q qi hq g
  unfold chiMinus
  rw [s0Pow_even q qi hq, h2]
  simp only [Block.mul, Block.tr, s1Inv]
  generalize q ^ (2 * g) = y at *
  generalize qi ^ (2 * g) = z at *
  generalize chebU ((q + qi) ^ 2 - 2) g = u at *
  linear_combination q * h1 - ((q - qi) * u) * hq

/-- The electron class: `χ(σ₀² σ₁) = 0` over every commutative ring with a unit `q`. -/
theorem chiPlus_one (q qi : R) (hq : q * qi = 1) : chiPlus q qi 1 = 0 := by
  rw [chiPlus_eq q qi hq 0]; simp [chebU]

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For `q > 1` in an ordered commutative ring, `χ(σ₀^{2g} σ₁)` with `g ≥ 1` vanishes only at
`g = 1` and is negative for `g ≥ 2`; every `χ(σ₀^{2g} σ₁⁻¹)` is negative. -/
theorem ladder_sign (q qi : R) (hq : q * qi = 1) (h1 : 1 < q) :
    (∀ j : ℕ, chiPlus q qi (j + 1) = 0 ↔ j = 0) ∧
      (∀ j : ℕ, chiPlus q qi (j + 2) < 0) ∧ (∀ g : ℕ, chiMinus q qi g < 0) := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hqi : 0 < qi := by
    by_contra hn
    have := mul_nonpos_of_nonneg_of_nonpos hq0.le (not_lt.1 hn)
    rw [hq] at this
    exact absurd this (not_le.2 zero_lt_one)
  have hqi1 : qi < 1 := by
    by_contra hn
    have := mul_le_mul_of_nonneg_left (not_lt.1 hn) hq0.le
    rw [hq, mul_one] at this
    exact absurd this (not_le.2 h1)
  have hs : 0 < q + qi := add_pos hq0 hqi
  have hU : ∀ j : ℕ, 0 < (q - qi) * chebU ((q + qi) ^ 2 - 2) (j + 1) := by
    intro j
    have h := (offdiag_pair q qi hq (j + 1)).1
    have hlt : qi ^ (2 * (j + 1)) < q ^ (2 * (j + 1)) :=
      pow_lt_pow_left₀ (lt_trans hqi1 h1) hqi.le (by omega)
    have hp : 0 < (q + qi) * ((q - qi) * chebU ((q + qi) ^ 2 - 2) (j + 1)) := by
      rw [h]; exact sub_pos.2 hlt
    exact (mul_pos_iff_of_pos_left hs).1 hp
  refine ⟨fun j => ⟨fun h0 => ?_, ?_⟩, fun j => ?_, fun g => ?_⟩
  · rcases j with _ | j
    · rfl
    · rw [chiPlus_eq q qi hq] at h0
      have := hU j
      rw [neg_eq_zero] at h0
      exact absurd h0 this.ne'
  · rintro rfl; exact chiPlus_one q qi hq
  · rw [show j + 2 = (j + 1) + 1 from rfl, chiPlus_eq q qi hq]; exact neg_lt_zero.2 (hU j)
  · rw [chiMinus_eq q qi hq]; exact neg_lt_zero.2 (hU g)

end Ordered

section Aether

variable {k : Type*} [CommRing k] (δ : k)

theorem root_mul : qRoot δ * qiRoot δ = 1 := by
  ext <;> simp [qRoot, qiRoot, AetherExt.mul_fst, AetherExt.mul_snd, AetherExt.one_fst,
    AetherExt.one_snd]

theorem root_add : qRoot δ + qiRoot δ = ofBase k δ δ := by
  ext <;> simp [qRoot, qiRoot, ofBase, AetherExt.add_fst, AetherExt.add_snd]

theorem map_chebU {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (x : A) (n : ℕ) :
    f (chebU x n) = chebU (f x) n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rcases n with _ | _ | m
    · simp [chebU]
    · simp [chebU]
    · have h1 := ih (m + 1) (by omega)
      have h0 := ih m (by omega)
      change f (x * chebU x (m + 1) - chebU x m) = f x * chebU (f x) (m + 1) - chebU (f x) m
      rw [map_sub, map_mul, h1, h0]

/-- Over `k_q` the value is `-(q - q⁻¹)` times an element of `k`. -/
theorem chiPlus_aether (j : ℕ) :
    chiPlus (qRoot δ) (qiRoot δ) (j + 1)
      = -((qRoot δ - qiRoot δ) * ofBase k δ (chebU (δ ^ 2 - 2) j)) := by
  rw [chiPlus_eq _ _ (root_mul δ), root_add, map_chebU, map_sub, map_pow, map_ofNat]

/-- The square lies in `k`: `χ² = (δ² - 4) · U j (δ² - 2)²`. -/
theorem chiPlus_sq (j : ℕ) :
    chiPlus (qRoot δ) (qiRoot δ) (j + 1) ^ 2
      = ofBase k δ ((δ ^ 2 - 4) * chebU (δ ^ 2 - 2) j ^ 2) := by
  have hm := root_mul δ
  have ha := root_add δ
  rw [chiPlus_aether, map_mul, map_sub, map_pow, map_pow, map_ofNat, ← ha]
  linear_combination (-4 * ofBase k δ (chebU (δ ^ 2 - 2) j) ^ 2) * hm

/-- The deck involution changes the sign, so the value is not a `k`-valued invariant in general. -/
theorem deck_chiPlus (j : ℕ) :
    deck k δ (chiPlus (qRoot δ) (qiRoot δ) (j + 1)) = -chiPlus (qRoot δ) (qiRoot δ) (j + 1) := by
  rw [chiPlus_aether]
  ext <;> simp [deck, ofBase, qRoot, qiRoot, AetherExt.mul_fst, AetherExt.mul_snd,
    AetherExt.sub_fst, AetherExt.sub_snd, AetherExt.neg_fst, AetherExt.neg_snd] <;> ring

/-- Vanishing in `k_q` is a condition in `k`: both `δ · U j (δ² - 2)` and `2 · U j (δ² - 2)`
are zero. -/
theorem chiPlus_eq_zero_iff (j : ℕ) :
    chiPlus (qRoot δ) (qiRoot δ) (j + 1) = 0 ↔
      δ * chebU (δ ^ 2 - 2) j = 0 ∧ 2 * chebU (δ ^ 2 - 2) j = 0 := by
  have hv : chiPlus (qRoot δ) (qiRoot δ) (j + 1)
      = ⟨δ * chebU (δ ^ 2 - 2) j, -(2 * chebU (δ ^ 2 - 2) j)⟩ := by
    rw [chiPlus_aether]
    ext <;> simp [ofBase, qRoot, qiRoot, AetherExt.mul_fst, AetherExt.mul_snd,
      AetherExt.sub_fst, AetherExt.sub_snd, AetherExt.neg_fst, AetherExt.neg_snd] <;> ring
  rw [hv]
  constructor
  · intro h
    exact ⟨congrArg AetherExt.fst h, neg_eq_zero.1 (congrArg AetherExt.snd h)⟩
  · rintro ⟨h1, h2⟩
    ext
    · exact h1
    · exact neg_eq_zero.2 h2

end Aether

end QOU.PreTranscription.T2LadderBlockCharacter

section AxiomCheck
open QOU.PreTranscription.T2LadderBlockCharacter
end AxiomCheck
