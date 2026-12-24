import Mathlib.Tactic

set_option autoImplicit false

/-!
# The colour-singlet reading is the unique multiplicative colour factor (N30 into N34)

Held reduction (a) of the 2026-12-07 n-table card: N30 ("the colour factor of a hadron is read on
its colour-singlet channel") would merge into N34 (the colour fundamental `W`, rank three, volume
form `Λ³W ≅ 1`, non-self-dual). Audit: `docs/audits/2026-12-07-n-table-held-reductions.md` §(a).

Everything is over a commutative ring `R` with a unit `q` (`q * qi = 1`) and an `R`-algebra `A`
holding two crossings `g₀, g₁` with the Hecke relation `gᵢ² = (q − qi) gᵢ + 1` and the braid
relation. No field step is used except where it is a named hypothesis.

## Results

1. **Characters.** `char_gen_eq`: a one-dimensional colour factor (an `R`-algebra map
   `χ : A → R`) takes the same value on `g₀` and `g₁` (the braid relation and invertibility of the
   generators; no domain hypothesis). `char_val_cases`: that value is a root of
   `(x − q)(x + qi) = 0`; `char_val_eq` (with `NoZeroDivisors R`, named) it is `q` or `−qi`. So
   there are exactly two candidate one-dimensional colour factors: the trivial channel `q`
   (`Sym`) and the sign channel `−q⁻¹` (`Λ`).
2. **The N34 datum picks the sign channel.** The volume form of N34 is the antisymmetriser
   (`def:flavoured-quantum-observable-universe`, clause 1; in the trace it is `Sym` at `−q⁻¹`,
   `ColourWeightFromTrace.alt_hqh`, `tr_singlet`). Any `P` with `gᵢ P = −qi • P` gives, for every
   braid word `w`, `word w * P = signChar w • P` (`word_mul_singlet`), where
   `signChar w = (−q⁻¹)^{n₊} (−q)^{n₋}` is the register's baryon factor. For any linear `T`
   (the Markov trace in particular), `T (word w * P) = signChar w * T P` (`colourFactor_eq`). If
   `P` has no `R`-torsion (named), the factor read on `P` is unique (`colourFactor_unique`).
3. **The exact obstruction to dropping the channel.** `markov_not_character`: the full Markov
   trace at the `sl₃` parameter `[3] z = q³` is multiplicative on one generator only if
   `(q² + 1)² (q⁴ + 1) = 0`. So, away from those roots of unity, the unrestricted trace of the
   colour sub-braid is not a colour factor of this kind; a channel must be named, and N34's volume
   form names the sign channel.

What stays a premise: that the colour factor is *multiplicative* (read on a one-dimensional
channel). That is the DHR/Doplicher–Roberts reading of a gauge object, "observables are the
invariants `Hom(1, −)`". The meson factor `q^{−16/3}` (on `W ⊗ W̄`) is a ribbon-twist value and is
not covered by this file.

Ref: Doplicher–Roberts, Invent. Math. 98 (1989) 157; Jones, Ann. of Math. 126 (1987) 335
(the one-dimensional representations of the Hecke algebra); Kassel–Turaev, *Braid Groups*, §4.1.
-/

namespace QOU.StandardModel.ColourSingletUniqueCharacter

variable {R : Type*} [CommRing R]

/-! ## 1. One-dimensional colour factors -/

/-- Two invertible scalars satisfying the braid relation are equal. Here invertibility is written
as `x (x − h) = 1`, which is what the Hecke relation gives. -/
theorem braid_scalar_eq (h x y : R) (hx : x * (x - h) = 1) (hy : y * (y - h) = 1)
    (hb : x * y * x = y * x * y) : x = y := by
  linear_combination (x - h) * (y - h) * hb - (x - y) * (y * (y - h)) * hx - (x - y) * hy

variable {A : Type*} [Ring A] [Algebra R A]

/-- The Hecke relation with parameter `q`. -/
def IsHecke (q qi : R) (g : A) : Prop := g * g = (q - qi) • g + 1

theorem char_sq (q qi : R) (g : A) (hg : IsHecke q qi g) (χ : A →ₐ[R] R) :
    χ g * (χ g - (q - qi)) = 1 := by
  have := congrArg χ hg
  simp only [map_mul, map_add, map_smul, map_one, smul_eq_mul] at this
  linear_combination this

/-- **A colour factor does not see which generator.** -/
theorem char_gen_eq (q qi : R) (g₀ g₁ : A) (h₀ : IsHecke q qi g₀) (h₁ : IsHecke q qi g₁)
    (hb : g₀ * g₁ * g₀ = g₁ * g₀ * g₁) (χ : A →ₐ[R] R) : χ g₀ = χ g₁ := by
  have := congrArg χ hb
  simp only [map_mul] at this
  exact braid_scalar_eq (q - qi) _ _ (char_sq q qi g₀ h₀ χ) (char_sq q qi g₁ h₁ χ) this

/-- **The two candidate values.** -/
theorem char_val_cases (q qi : R) (hqq : q * qi = 1) (g : A) (hg : IsHecke q qi g)
    (χ : A →ₐ[R] R) : (χ g - q) * (χ g + qi) = 0 := by
  linear_combination char_sq q qi g hg χ - hqq

/-- With `NoZeroDivisors R` (the field-type step, named): `χ g = q` or `χ g = −qi`. -/
theorem char_val_eq [NoZeroDivisors R] (q qi : R) (hqq : q * qi = 1) (g : A)
    (hg : IsHecke q qi g) (χ : A →ₐ[R] R) : χ g = q ∨ χ g = -qi := by
  rcases mul_eq_zero.mp (char_val_cases q qi hqq g hg χ) with h | h
  · exact Or.inl (sub_eq_zero.mp h)
  · exact Or.inr (eq_neg_of_add_eq_zero_left h)

/-! ## 2. The singlet channel -/

/-- A crossing of a word: generator `i ∈ {0, 1}`, positive iff the flag is `true`. The inverse
of a Hecke generator is `g − (q − qi)`. -/
def gen (q qi : R) (g₀ g₁ : A) : Bool × Bool → A
  | (false, true) => g₀
  | (false, false) => g₀ - (q - qi) • 1
  | (true, true) => g₁
  | (true, false) => g₁ - (q - qi) • 1

theorem gen_inv (q qi : R) (g : A) (hg : IsHecke q qi g) : g * (g - (q - qi) • 1) = 1 := by
  rw [mul_sub, mul_smul_comm, mul_one, hg]; abel

/-- The element of a braid word. -/
def word (q qi : R) (g₀ g₁ : A) : List (Bool × Bool) → A
  | [] => 1
  | x :: w => gen q qi g₀ g₁ x * word q qi g₀ g₁ w

/-- The sign character: `−qi` on a positive crossing, `−q` on a negative one. -/
def signChar (q qi : R) : List (Bool × Bool) → R
  | [] => 1
  | x :: w => (if x.2 then -qi else -q) * signChar q qi w

theorem gen_mul_singlet (q qi : R) (g₀ g₁ P : A) (h₀ : g₀ * P = (-qi) • P)
    (h₁ : g₁ * P = (-qi) • P) (x : Bool × Bool) :
    gen q qi g₀ g₁ x * P = (if x.2 then -qi else -q) • P := by
  rcases x with ⟨_ | _, _ | _⟩ <;>
    simp only [gen, sub_mul, smul_mul_assoc, one_mul, h₀, h₁, if_true, if_false,
      Bool.false_eq_true] <;>
    rw [← sub_smul] <;> congr 1 <;> ring

/-- **Every braid word acts on the singlet by the sign character** `(−q⁻¹)^{n₊}(−q)^{n₋}`. -/
theorem word_mul_singlet (q qi : R) (g₀ g₁ P : A) (h₀ : g₀ * P = (-qi) • P)
    (h₁ : g₁ * P = (-qi) • P) : ∀ w, word q qi g₀ g₁ w * P = signChar q qi w • P
  | [] => by simp [word, signChar]
  | x :: w => by
    rw [word, mul_assoc, word_mul_singlet q qi g₀ g₁ P h₀ h₁ w, mul_smul_comm,
      gen_mul_singlet q qi g₀ g₁ P h₀ h₁ x, smul_smul, signChar, mul_comm]

/-- **The colour factor read through any linear functional** (the Markov trace included). -/
theorem colourFactor_eq (q qi : R) (g₀ g₁ P : A) (h₀ : g₀ * P = (-qi) • P)
    (h₁ : g₁ * P = (-qi) • P) (T : A →ₗ[R] R) (w : List (Bool × Bool)) :
    T (word q qi g₀ g₁ w * P) = signChar q qi w * T P := by
  rw [word_mul_singlet q qi g₀ g₁ P h₀ h₁ w, map_smul, smul_eq_mul]

/-- **Uniqueness.** If `P` has no `R`-torsion (named hypothesis), the only factor `F` with
`word w * P = F w • P` for every word is the sign character. -/
theorem colourFactor_unique (q qi : R) (g₀ g₁ P : A) (h₀ : g₀ * P = (-qi) • P)
    (h₁ : g₁ * P = (-qi) • P) (htf : ∀ r : R, r • P = 0 → r = 0)
    (F : List (Bool × Bool) → R) (hF : ∀ w, word q qi g₀ g₁ w * P = F w • P) :
    F = signChar q qi := by
  funext w
  have h := (hF w).symm.trans (word_mul_singlet q qi g₀ g₁ P h₀ h₁ w)
  exact sub_eq_zero.mp (htf _ (by rw [sub_smul, h, sub_self]))

/-- The singlet and the trivial channel cannot share a nonzero vector unless `[2] = q + qi`
kills it: `g P = −qi P` and `g P = q P` give `(q + qi) • P = 0`. -/
theorem singlet_not_trivial (q qi : R) (g P : A) (hs : g * P = (-qi) • P) (ht : g * P = q • P) :
    (q + qi) • P = 0 := by
  have := ht.symm.trans hs
  rw [add_smul, ← sub_eq_zero.mpr this, neg_smul, sub_neg_eq_add]

/-! ## 3. The unrestricted trace is not a colour factor -/

/-- **Exact obstruction.** At the `sl₃` parameter `z · [3] = q³` (`[3] = q² + 1 + qi²`), if the
trace value `z = tr g` satisfies the character equation `(z − q)(z + qi) = 0`, then
`(q² + 1)² (q⁴ + 1) = 0`. Over a domain this means `q` is a primitive 4th or 8th root of unity. -/
theorem markov_not_character (q qi z : R) (hqq : q * qi = 1)
    (hz : z * (q ^ 2 + 1 + qi ^ 2) = q ^ 3) (hc : (z - q) * (z + qi) = 0) :
    (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) = 0 := by
  set D := q ^ 2 + 1 + qi ^ 2 with hD
  have e1 : (z * D - q * D) * (z * D + qi * D) = 0 := by
    have : (z * D - q * D) * (z * D + qi * D) = D ^ 2 * ((z - q) * (z + qi)) := by ring
    rw [this, hc, mul_zero]
  rw [hz] at e1
  have a1 : q * D = q ^ 3 + q + qi := by rw [hD]; linear_combination qi * hqq
  have a2 : qi * D = q + qi + qi ^ 3 := by rw [hD]; linear_combination q * hqq
  rw [a1, a2] at e1
  have b1 : q * (q + qi) = q ^ 2 + 1 := by linear_combination hqq
  have b2 : q ^ 3 * (q ^ 3 + q + qi + qi ^ 3) = q ^ 6 + q ^ 4 + q ^ 2 + 1 := by
    linear_combination (q ^ 2 + (q * qi) ^ 2 + q * qi + 1) * hqq
  have : (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1)
      = -(q ^ 4) * ((q ^ 3 - (q ^ 3 + q + qi)) * (q ^ 3 + (q + qi + qi ^ 3))) := by
    rw [show (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) = (q * (q + qi)) * (q ^ 3 * (q ^ 3 + q + qi + qi ^ 3))
      by rw [b1, b2]; ring]
    ring
  rw [this, e1, mul_zero]

end QOU.StandardModel.ColourSingletUniqueCharacter
