/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.TLExceptionalSix
import HeckeTemperleyLieb.TLExceptionalEight
import HeckeTemperleyLieb.TLGluedModularRoot

set_option autoImplicit false

/-!
# The algebras of type `E₆` and `E₈` in one statement

At level `10` the object `V₀ ⊕ V₆`, and at level `28` the object `V₀ ⊕ V₁₀ ⊕ V₁₈ ⊕ V₂₈`, has the
structure of a commutative separable algebra in the Temperley–Lieb category over any commutative
ring in which the quantum integers `[1], …, [k+1]` and `2 (k + 2)` are invertible.

-- Ref: [kirillov-ostrik2002] A. Kirillov Jr. & V. Ostrik, Adv. Math. 171 (2002), 183–227
-/

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset _root_.MathlibExt
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided
open QOU.HeckeTemperleyLieb.TLExceptional IdempotentRankAtStalk

universe u

/-- **The two exceptional algebras.** The hypotheses are those of the text, once at level `10` and
once at level `28`. The last part says that they hold, at every level `k`, when `-q²` is a primitive
root of unity of order `2 (k + 2)` in a domain in which `2 (k + 2)` is invertible. -/
theorem exceptional_algebras {K : Type u} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)
    (hε : δ * ε = 1) {q ι : K} (hq : IsUnit q) (hδ : δ = q ^ 2 + Ring.inverse q ^ 2)
    (hι : ι ^ 2 = -1) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    ((∀ hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1)), qint δ (10 + 2) = 0 → (-q ^ 2) ^ (10 + 2) = -1 →
      IsUnit (2 * (((10 : ℕ) : K) + 2)) →
      ∃ (B : TLMonObj T hε) (_ : MonObj B), IsSumOf (fun l : Fin (10 + 1) =>
        obj T hε hg l (by omega)) B (fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 6 then 1 else 0) ∧
          IsCommMonObj B ∧ SeparableAlgebra.Separable B) ∧
    ∀ hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1)), qint δ (28 + 2) = 0 → (-q ^ 2) ^ (28 + 2) = -1 →
      IsUnit (2 * (((28 : ℕ) : K) + 2)) →
      ∃ (B : TLMonObj T hε) (_ : MonObj B), IsSumOf (fun l : Fin (28 + 1) =>
        obj T hε hg l (by omega)) B
          (fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 10 ∨ (l : ℕ) = 18 ∨ (l : ℕ) = 28 then 1 else 0) ∧
            IsCommMonObj B ∧ SeparableAlgebra.Separable B) ∧
    (IsDomain K → ∀ k : ℕ, IsPrimitiveRoot (-q ^ 2) (2 * (k + 2)) → IsUnit (2 * ((k : K) + 2)) →
      (∀ j ≤ k, IsUnit (qint δ (j + 1))) ∧ qint δ (k + 2) = 0 ∧ (-q ^ 2) ^ (k + 2) = -1) :=
  ⟨⟨fun hg h0 hz hℓ => comm_separable_six T hε hg hq hδ hι h0 hz hℓ,
    fun hg h0 hz hℓ => comm_separable_eight T hε hg hq hδ hι h0 hz hℓ⟩,
    fun _ _ hζ hℓ => hδ ▸ qint_of_isPrimitiveRoot hq hζ hℓ⟩

end QOU.HeckeTemperleyLieb.TLPathPresheaf
