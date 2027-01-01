import QOU.MassTheory.Backing.ChiSymAltClosedForm

/-!
# The alternating-over-symmetric character ratio of a braid word depends only on its writhe

Over a commutative ring `R` with `q · qi = 1`, the two one-dimensional characters of the Hecke
algebra are `χ_sym` (`σ_i ↦ q`) and `χ_alt` (`σ_i ↦ −qi`), from
`QOU.MassTheory.Backing.ChiSymAltClosedForm`. A braid word is a list of letters `(i, s)`:
`s = true` is `σ_i`, and `s = false` is `σ_i⁻¹ = σ_i − (q − qi)`.

`alt_mul_pow_pos` proves, division-free, for every word `β` with `P` positive and `N` negative
letters,

  `χ_alt(β) · q^(2P) = (−1)^(P+N) · χ_sym(β) · q^(2N)`.

Where `q` is a unit this is `χ_alt(β)/χ_sym(β) = (−1)^ℓ q^(−2w)` with `ℓ = P + N` and writhe
`w = P − N`: the ratio is a function of the length and writhe of the word, not of its closure.
A Markov stabilisation changes `w` by `±1` and `ℓ` by `1`, so the ratio is not a link invariant.

Axioms: `propext`, `Classical.choice`, `Quot.sound`.
-/

namespace QOU.Observations.CPWritheRatio

open QOU.MassTheory.Backing.ChiSymAltClosedForm

variable {R : Type*} [CommRing R] {B : Type*} {M : B → B → ℕ}

/-- The Hecke offset of a letter: `0` for `σ_i`, `−(q − qi)` for `σ_i⁻¹`. -/
def offset (q qi : R) (s : Bool) : R := if s then 0 else -(q - qi)

/-- A signed braid word as a word of `ChiSymAltClosedForm`. -/
def toWord (q qi : R) (β : List (B × Bool)) : List (B × R) :=
  β.map fun x => (x.1, offset q qi x.2)

/-- Number of positive letters. -/
def nPos (β : List (B × Bool)) : ℕ := (β.filter fun x => x.2).length

/-- Number of negative letters. -/
def nNeg (β : List (B × Bool)) : ℕ := (β.filter fun x => !x.2).length

theorem nPos_add_nNeg (β : List (B × Bool)) : nPos β + nNeg β = β.length := by
  induction β with
  | nil => simp [nPos, nNeg]
  | cons x β ih =>
    cases h : x.2 <;> simp [nPos, nNeg, List.filter_cons, h] at ih ⊢ <;> omega

/-- **The writhe ratio, division-free.** -/
theorem alt_mul_pow_pos (q qi : R) (hq : q * qi = 1) (hM : ∀ i j, M i j = M j i)
    (β : List (B × Bool)) :
    chiAlt M q hM (wordElt M q qi (toWord q qi β)) * q ^ (2 * nPos β) =
      (-1) ^ (nPos β + nNeg β) * chiSym M q hM (wordElt M q qi (toWord q qi β)) *
        q ^ (2 * nNeg β) := by
  induction β with
  | nil => simp [toWord, wordElt, nPos, nNeg]
  | cons x β ih =>
    set A := chiAlt M q hM (wordElt M q qi (toWord q qi β))
    set S := chiSym M q hM (wordElt M q qi (toWord q qi β))
    have hA : chiAlt M q hM (wordElt M q qi (toWord q qi (x :: β))) =
        (-qi + offset q qi x.2) * A := by
      simp only [A, toWord, wordElt, List.map_cons, List.prod_cons, map_mul, map_add,
        AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply, chiAlt_sig]
    have hS : chiSym M q hM (wordElt M q qi (toWord q qi (x :: β))) =
        (q + offset q qi x.2) * S := by
      simp only [S, toWord, wordElt, List.map_cons, List.prod_cons, map_mul, map_add,
        AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply, chiSym_sig q qi hq]
    rw [hA, hS]
    cases h : x.2
    · -- negative letter: `−qi − (q − qi) = −q` and `q − (q − qi) = qi`
      have hp : nPos (x :: β) = nPos β := by simp [nPos, h]
      have hn : nNeg (x :: β) = nNeg β + 1 := by simp [nNeg, h]
      rw [hp, hn, offset]
      simp only [Bool.false_eq_true, ↓reduceIte]
      linear_combination (-1 : R) * q * ih +
        (-1) ^ (nPos β + nNeg β) * S * q ^ (2 * nNeg β) * q * hq
    · -- positive letter: `−qi + 0 = −qi` and `q + 0 = q`
      have hp : nPos (x :: β) = nPos β + 1 := by simp [nPos, h]
      have hn : nNeg (x :: β) = nNeg β := by simp [nNeg, h]
      rw [hp, hn, offset]
      simp only [↓reduceIte, add_zero]
      linear_combination (-1 : R) * q * ih +
        (-1 : R) * A * q ^ (2 * nPos β) * q * hq

/-- **Consequence: the ratio is not a closure invariant.** Appending one positive letter
(a Markov stabilisation on a new strand) multiplies the alternating character by `−qi` and the
symmetric one by `q`. -/
theorem append_pos (q qi : R) (hq : q * qi = 1) (hM : ∀ i j, M i j = M j i)
    (β : List (B × Bool)) (j : B) :
    chiAlt M q hM (wordElt M q qi (toWord q qi (β ++ [(j, true)]))) =
        chiAlt M q hM (wordElt M q qi (toWord q qi β)) * -qi ∧
      chiSym M q hM (wordElt M q qi (toWord q qi (β ++ [(j, true)]))) =
        chiSym M q hM (wordElt M q qi (toWord q qi β)) * q := by
  simp [toWord, wordElt, List.map_append, List.prod_append, map_mul, offset,
    chiAlt_sig, chiSym_sig q qi hq]

/-- **Bundled `prop:cp-character-ratio-writhe`:** packages the length decomposition
`P + N = ℓ` (`nPos_add_nNeg`), the division-free writhe ratio
`χ_alt(β) q^(2P) = (-1)^ℓ χ_sym(β) q^(2N)` (`alt_mul_pow_pos`), the positive Markov
stabilisation shifts (`append_pos`), and the cleared `-q⁻²` ratio-multiplier identity
`χ_alt(β σ_j) χ_sym(β) q² = -(χ_alt(β) χ_sym(β σ_j))` proving non-closure-invariance. -/
theorem cp_character_ratio_writhe_bundle (q qi : R) (hq : q * qi = 1)
    (hM : ∀ i j, M i j = M j i) (β : List (B × Bool)) :
    nPos β + nNeg β = β.length ∧
      chiAlt M q hM (wordElt M q qi (toWord q qi β)) * q ^ (2 * nPos β) =
        (-1) ^ (nPos β + nNeg β) * chiSym M q hM (wordElt M q qi (toWord q qi β)) *
          q ^ (2 * nNeg β) ∧
      (∀ j : B,
        chiAlt M q hM (wordElt M q qi (toWord q qi (β ++ [(j, true)]))) =
          chiAlt M q hM (wordElt M q qi (toWord q qi β)) * -qi ∧
        chiSym M q hM (wordElt M q qi (toWord q qi (β ++ [(j, true)]))) =
          chiSym M q hM (wordElt M q qi (toWord q qi β)) * q ∧
        chiAlt M q hM (wordElt M q qi (toWord q qi (β ++ [(j, true)]))) *
            chiSym M q hM (wordElt M q qi (toWord q qi β)) * q ^ 2 =
          -(chiAlt M q hM (wordElt M q qi (toWord q qi β)) *
            chiSym M q hM (wordElt M q qi (toWord q qi (β ++ [(j, true)]))))) := by
  refine ⟨nPos_add_nNeg β, alt_mul_pow_pos q qi hq hM β, fun j => ?_⟩
  obtain ⟨hA, hS⟩ := append_pos q qi hq hM β j
  refine ⟨hA, hS, ?_⟩
  rw [hA, hS]
  linear_combination
    -(chiAlt M q hM (wordElt M q qi (toWord q qi β)) *
      chiSym M q hM (wordElt M q qi (toWord q qi β)) * q) * hq

end QOU.Observations.CPWritheRatio
