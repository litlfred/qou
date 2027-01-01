import QOU.Core.FramingGrading
import MathlibExt.QStep

/-!
# The Kauffman–Lins quantum 6j evaluation is bar-even (generic commutative ring)

Human statement. The Temperley–Lieb tetrahedron `Tet[A B E; C D F]` is evaluated by the
Kauffman–Lins sum
`Tet = (I!/E!) · Σ_{m ≤ s ≤ M} (−1)^s [s+1]! / (∏ᵢ [s−aᵢ]! ∏ⱼ [bⱼ−s]!)`,
`aᵢ` the half face-sums, `bⱼ` the half square-sums, `I! = ∏ [bⱼ−aᵢ]!`, `E! = [A]!…[F]!`.
Every ingredient is a quantum factorial, and `[n]` is bar-even (`qint_bar`).  Hence the whole
evaluation is invariant under `q ↦ q⁻¹` (`tetEval_bar`): **the tetrahedral weight carries no
framing**.  Any odd power `q^a` in a production tetrahedron weight (barycentric `1 : q² : q`,
conductances `1, q, q⁻¹`) is therefore not an output of the 6j evaluation; it is an added chiral
dictionary entry.

Base ring (§7c): a generic commutative ring with `q` a unit.  The quotients of the sum are
written with `Ring.inverse` (the inverse of a unit, `0` otherwise), which is the field division
wherever the denominators are units; no field structure is assumed.

Admissibility is not assumed: the sum is a formal expression, and `tetEval_bar` holds for every
colouring.  (The natural-number halves are exact on admissible colourings.)

-- Ref: [kauffman-lins1994] Kauffman, Lins, Temperley–Lieb recoupling theory (1994)
-/

namespace QOU.Core.QTetBarEven

open QStep (qIntSym)

open QOU.Core.FramingGrading

variable {R : Type*} [CommRing R]

/-- Quantum factorial. -/
def qfact (q : Rˣ) : ℕ → R
  | 0 => 1
  | n + 1 => qfact q n * qIntSym (q : R) ((q⁻¹ : Rˣ) : R) (n + 1)

theorem qfact_bar (q : Rˣ) (n : ℕ) : qfact q⁻¹ n = qfact q n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [qfact, ih, qint_bar]

/-- One summand of the Kauffman–Lins sum. -/
noncomputable def tetTerm (q : Rˣ) (a1 a2 a3 a4 b1 b2 b3 s : ℕ) : R :=
  (-1) ^ s * qfact q (s + 1) * Ring.inverse
    (qfact q (s - a1) * qfact q (s - a2) * qfact q (s - a3) * qfact q (s - a4) *
      qfact q (b1 - s) * qfact q (b2 - s) * qfact q (b3 - s))

/-- The Kauffman–Lins tetrahedron evaluation `Tet[A B E; C D F]`. -/
noncomputable def tetEval (q : Rˣ) (A B C D E F : ℕ) : R :=
  let a1 := (A + D + E) / 2
  let a2 := (B + C + E) / 2
  let a3 := (A + B + F) / 2
  let a4 := (C + D + F) / 2
  let b1 := (B + D + E + F) / 2
  let b2 := (A + C + E + F) / 2
  let b3 := (A + B + C + D) / 2
  let m := max (max a1 a2) (max a3 a4)
  let M := min b1 (min b2 b3)
  let I := ∏ i ∈ [a1, a2, a3, a4].toFinset, ∏ j ∈ [b1, b2, b3].toFinset, qfact q (j - i)
  (I * Ring.inverse (qfact q A * qfact q B * qfact q C * qfact q D * qfact q E * qfact q F)) *
    ∑ s ∈ Finset.Icc m M, tetTerm q a1 a2 a3 a4 b1 b2 b3 s

theorem tetTerm_bar (q : Rˣ) (a1 a2 a3 a4 b1 b2 b3 s : ℕ) :
    tetTerm q⁻¹ a1 a2 a3 a4 b1 b2 b3 s = tetTerm q a1 a2 a3 a4 b1 b2 b3 s := by
  simp only [tetTerm, qfact_bar]

/-- The tetrahedral weight is bar-even: no framing enters the 6j evaluation. -/
theorem tetEval_bar (q : Rˣ) (A B C D E F : ℕ) :
    tetEval q⁻¹ A B C D E F = tetEval q A B C D E F := by
  simp only [tetEval, qfact_bar, tetTerm_bar]

end QOU.Core.QTetBarEven
