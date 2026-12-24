import Mathlib.Tactic

/-!
# Cited PBW-crystal results: Salisbury–Schultze–Tingley bracketing rules in rank 2

Results of Salisbury, Schultze and Tingley, *Combinatorial descriptions of the crystal structure
on certain PBW bases* (arXiv:1606.01978, library `arxiv-1606.01978v2`), stated and proved where
they are statements about integers.

Lusztig data are tuples of natural numbers indexed by the positive roots in the convex order of a
reduced word for `w₀`.  This file does not use the quantum group `U_q(𝔤)`, the crystal `B(∞)` or PBW
bases; they are in `MathlibExt/PBWCrystal/`.  The parts of the paper that speak about
them are recorded here only through their integer shadows: the rank-2 transition maps and the rank-2 bracketing rules.  Those are exactly the
inputs that SST's Theorem 4.5 glues together, and they are what `computations/pbw_crystal_bracketing.py`
runs.

## Cited results and their status here

| claim node | statement | status |
|---|---|---|
| `arxiv-1606.01978v2#lemma:2.16` (Lusztig), type `A₂` | the transition map between the two `A₂` words is `(a,b,c) ↦ (b+c−m, m, a+b−m)`, `m = min(a,c)` | **proved in rank two**, for `sl₂ × sl₂` and `sl₃` (`QuantumWeight.PBWCrystal.lemma_2_16_1`, `lemma_2_16_2` in `MathlibExt/PBWCrystal/RankTwo.lean`); a braid move inside a longer word: `PBWCrystal/BraidMove.lean`, for any algebra with Lusztig's automorphisms, and `PBWCrystal/LusztigAction.lean`, which constructs these in types A to F (`move_two`, `move_three`, `move_four`). That the classes of the PBW monomials are `B(∞)`, and so the full lemma for a reduced word of the longest element, is proved in types A to F (`lemma_2_16_two`, `lemma_2_16_three` in `PBWCrystal/Saito.lean`). Here: involution (`moveA2_involutive`), weight (`moveA2_weight`) |
| `arxiv-1606.01978v2#lemma:2.17` (Berenstein–Zelevinsky), type `B₂` | the transition map between the two `B₂` words | **proved in rank two** (`QuantumWeight.PBWCrystal.lemma_2_17`, same file); a braid move inside a longer word: `PBWCrystal/BraidMove.lean`, for any algebra with Lusztig's automorphisms, and `PBWCrystal/LusztigAction.lean`, which constructs these in types A to F (`move_two`, `move_three`, `move_four`). The full lemma for a reduced word of the longest element is proved in types B, C and F (`lemma_2_17_four` in `PBWCrystal/Saito.lean`). Here: weight (`moveB2_weight`) |
| `arxiv-1606.01978v2#lemma:4.19` | `A₂`, word `(1,2,1)`: `f₂` by the bracketing `)^{c₁₂} (^{c₁} )^{c₂}` | **proved** (`lemma_4_19`) |
| `arxiv-1606.01978v2#lemma:4.20` | `B₂`, word `(1,2,1,2)`, `α₂` short: `f₂` by the bracketing `)^{c₁₂} (^{2c₁} )^{2c₁₂₂} (^{c₁₂} )^{c₂}` | **proved** (`lemma_4_20`) |
| `arxiv-1606.01978v2#theorem:4.5` | simply braided words: `fᵢ` is a bracketing rule glued from rank-2 pieces | **proved in types A to F** (`QuantumWeight.PBWCrystal.Bracketing.theorem_4_5` in `MathlibExt/PBWCrystal/SimplyBraided.lean`; rank 2 in `PBWCrystal/Bracketing.lean`), on top of Saito's theorem. Also checked exactly by computation (types `A₂–A₄`, `B₂–B₄`). Not proved: `G₂`; there the operator `f̃₂` has a closed rule on the word `(1,2,1,2,1,2)` (`G2.f1_lead` in `PBWCrystal/TypeG2Left.lean`) |
| `arxiv-1606.01978v2#theorem:2.12` (Saito) | `B_i + qL(∞) = B(∞)` | **proved in types A to F** (`QuantumWeight.PBWCrystal.Lusztig.saito` in `MathlibExt/PBWCrystal/Saito.lean`; `saito_typeA`, `saito_typeD`, `saito_typeE` in `PBWCrystal/SaitoADE.lean`; `saito_typeB`, `saito_typeC`, `saito_typeF` in `PBWCrystal/SaitoBCF.lean`), over a commutative ring, and for the rank-two types `A₁ × A₁`, `A₂`, `B₂` (`PBWCrystal/RankTwo.lean`). **Also proved in type `G₂`**, for both reduced words of the longest element (`QuantumWeight.PBWCrystal.G2.saito` in `PBWCrystal/TypeG2Star.lean`), with the hypothesis that `q − q⁻¹` is a unit. The two words have the same classes through an involution of the labels, for which no closed formula is given. The `A₂` instance is also computed exactly in `computations/pbw_a2_transition_q0.py` |
| `arxiv-1606.01978v2#theorem:2.5` (Papi) | reduced words of `w₀` ↔ convex orders on `Φ⁺` | **proved** for every finite reduced crystallographic root system (`MathlibExt.RootSystem.Papi.papi` in `MathlibExt/RootSystem/Papi.lean`). The root sequences used here are also recomputed and checked in the Python module |

## How `lemma_4_19` and `lemma_4_20` are stated

SST Prop. 2.14(i): on the word whose first root is `αᵢ`, `fᵢ` adds `1` to the first coordinate.
So on the other word, `fᵢ(c) = M⁻¹(M(c) + e₁)` where `M` is the transition map.  Since `M` is a
bijection, this is the same as `M(fᵢ(c)) = M(c) + e₁`, which is the form proved below: the
bracketing rule, followed by the transition map, adds one to the first coordinate.
-/

namespace MathlibExt.CitedPBWCrystal

/-! ## Type `A₂` -/

/-- SST Lemma 2.16(ii), positional form.  Word `(i,j,i)` with roots `(α, α+α', α')` and Lusztig
datum `(a,b,c)` goes to word `(j,i,j)` with roots `(α', α+α', α)`.
Ref: [salisbury-schultze-tingley2017] Lemma 2.16. Cited result: arxiv-1606.01978v2#lemma:2.16 -/
def moveA2 (x : ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ :=
  (x.2.1 + x.2.2 - min x.1 x.2.2, min x.1 x.2.2, x.1 + x.2.1 - min x.1 x.2.2)

/-- The `A₂` transition map is an involution (the two words play symmetric roles).
Cited result: arxiv-1606.01978v2#lemma:2.16 (part; missing:
that the map relates the Lusztig data of the two words) -/
theorem moveA2_involutive (x : ℕ × ℕ × ℕ) : moveA2 (moveA2 x) = x := by
  obtain ⟨a, b, c⟩ := x
  simp only [moveA2, Prod.mk.injEq]
  rcases le_total a c with h | h
  · simp only [min_eq_left h]
    have : min (b + c - a) (a + b - a) = b := by omega
    rw [this]; omega
  · simp only [min_eq_right h]
    have : min (b + c - c) (a + b - c) = b := by omega
    rw [this]; omega

/-- The transition map preserves the weight: the `α`-content `a + b` and the `α'`-content `b + c`.
Cited result: arxiv-1606.01978v2#lemma:2.16 (part; missing:
that the map relates the Lusztig data of the two words) -/
theorem moveA2_weight (a b c : ℕ) :
    let y := moveA2 (a, b, c)
    y.2.1 + y.2.2 = a + b ∧ y.1 + y.2.1 = b + c := by
  simp only [moveA2]
  constructor <;> omega

/-- SST Lemma 4.19: `f₂` on `(1,2,1)`-Lusztig data `(c₁, c₁₂, c₂)`.  In the bracket string
`)^{c₁₂} (^{c₁} )^{c₂}` an `(` stays uncanceled exactly when `c₁ > c₂`; then one `α₁` becomes an
`α₁+α₂`, otherwise `c₂` goes up by one.
Cited result: arxiv-1606.01978v2#lemma:4.19 -/
def f2Bracket (x : ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ :=
  if x.2.2 < x.1 then (x.1 - 1, x.2.1 + 1, x.2.2) else (x.1, x.2.1, x.2.2 + 1)

/-- **SST Lemma 4.19.** Bracketing, then the transition map to `(2,1,2)`, adds one to the first
coordinate there (where `f₂` is simple, SST Prop. 2.14(i)).
Cited result: arxiv-1606.01978v2#lemma:4.19 -/
theorem lemma_4_19 (x : ℕ × ℕ × ℕ) :
    moveA2 (f2Bracket x) = ((moveA2 x).1 + 1, (moveA2 x).2.1, (moveA2 x).2.2) := by
  obtain ⟨a, b, c⟩ := x
  simp only [f2Bracket, moveA2]
  split_ifs with h
  · simp only [Prod.mk.injEq]
    rw [min_eq_right (by omega : c ≤ a - 1), min_eq_right (by omega : c ≤ a)]
    omega
  · simp only [Prod.mk.injEq]
    rw [min_eq_left (by omega : a ≤ c + 1), min_eq_left (by omega : a ≤ c)]
    omega

/-- Combined with `moveA2_involutive`: `f₂ = M ∘ (+e₁) ∘ M` on `(1,2,1)` data, which is the
statement of SST Lemma 4.19.
Cited result: arxiv-1606.01978v2#lemma:4.19 -/
theorem lemma_4_19' (x : ℕ × ℕ × ℕ) :
    f2Bracket x = moveA2 ((moveA2 x).1 + 1, (moveA2 x).2.1, (moveA2 x).2.2) := by
  rw [← lemma_4_19, moveA2_involutive]

/-! ## Type `B₂`, `α₁` long, `α₂` short

Integers are used for the piecewise-linear formulas; Lusztig data are the nonnegative points. -/

/-- SST Lemma 2.17 (Berenstein–Zelevinsky Thm 3.1).  Input: data `(c₁, c₁₂, c₁₂₂, c₂)` on the word
`(1,2,1,2)` (roots `α₁, α₁+α₂, α₁+2α₂, α₂`).  Output, positional on `(2,1,2,1)` (roots
`α₂, α₁+2α₂, α₁+α₂, α₁`).
Ref: [salisbury-schultze-tingley2017] Lemma 2.17. Cited result: arxiv-1606.01978v2#lemma:2.17 -/
def moveB2 (c : ℤ × ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ × ℤ :=
  let c1 := c.1; let c12 := c.2.1; let c122 := c.2.2.1; let c2 := c.2.2.2
  let p1 := min (min (c1 + c12) (c1 + c2)) (c122 + c2)
  let p2 := min (min (2 * c1 + c12) (2 * c1 + c2)) (2 * c122 + c2)
  (c12 + 2 * c122 + c2 - p2, p2 - p1, 2 * p1 - p2, c1 + c12 + c122 - p1)

/-- The `B₂` transition map preserves the weight `x α₁ + y α₂`.
Cited result: arxiv-1606.01978v2#lemma:2.17 (part; missing:
that the map relates the Lusztig data of the two words) -/
theorem moveB2_weight (c1 c12 c122 c2 : ℤ) :
    let d := moveB2 (c1, c12, c122, c2)
    d.2.1 + d.2.2.1 + d.2.2.2 = c1 + c12 + c122 ∧
      d.1 + 2 * d.2.1 + d.2.2.1 = c12 + 2 * c122 + c2 := by
  simp only [moveB2]
  constructor <;> ring

/-- SST Lemma 4.20: `f₂` on `(1,2,1,2)` data via `)^{c₁₂} (^{2c₁} )^{2c₁₂₂} (^{c₁₂} )^{c₂}`.
Reading right to left: the `c₁₂` left brackets meet the `c₂` right brackets first, leaving
`u₄ = max(c₁₂ − c₂, 0)` uncanceled and `max(c₂ − c₁₂, 0) + 2c₁₂₂` right brackets that then meet
the `2c₁` left brackets, leaving `u₂ = max(2c₁ − max(c₂ − c₁₂, 0) − 2c₁₂₂, 0)`.
(i) `u₂ > 0`: `α₁ → α₁+α₂`; (ii) else `u₄ > 0`: `α₁+α₂ → α₁+2α₂`; (iii) else `c₂ + 1`.
Cited result: arxiv-1606.01978v2#lemma:4.20 -/
def f2BracketB2 (c : ℤ × ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ × ℤ :=
  let c1 := c.1; let c12 := c.2.1; let c122 := c.2.2.1; let c2 := c.2.2.2
  if 0 < 2 * c1 - max (c2 - c12) 0 - 2 * c122 then (c1 - 1, c12 + 1, c122, c2)
  else if 0 < c12 - c2 then (c1, c12 - 1, c122 + 1, c2)
  else (c1, c12, c122, c2 + 1)

/-- **SST Lemma 4.20.** For all integer data (so in particular for Lusztig data), the bracketing rule followed by the transition map to
`(2,1,2,1)` adds one to the first coordinate there (where `f₂` is simple, SST Prop. 2.14(i)).
Cited result: arxiv-1606.01978v2#lemma:4.20 -/
theorem lemma_4_20 (c1 c12 c122 c2 : ℤ) :
    moveB2 (f2BracketB2 (c1, c12, c122, c2)) =
      ((moveB2 (c1, c12, c122, c2)).1 + 1, (moveB2 (c1, c12, c122, c2)).2.1,
        (moveB2 (c1, c12, c122, c2)).2.2.1, (moveB2 (c1, c12, c122, c2)).2.2.2) := by
  simp only [f2BracketB2, moveB2]
  split_ifs <;> simp only [Prod.mk.injEq] <;> omega

end MathlibExt.CitedPBWCrystal
