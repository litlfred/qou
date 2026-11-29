-- TODO upstream: Mathlib.RingTheory.GroebnerShirshov.LiePBW
-- Imports `QOU.GrobnerShirshov.LiePBW` (the splay route, moved to QOU by #10107); unavoidable until
-- the Gröbner–Shirshov machinery itself is upstreamed.
import QOU.GrobnerShirshov.LiePBW

/-!
# Chapter 3 of the 2005 thesis: Proposition 3.2.1 and the PBW corollary

F. C. Leitner, *Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic*,
thesis, U. Arizona 2005, §3.2. The proofs are the Gröbner–Shirshov route now in QOU
(`QOU.GrobnerShirshov.Splay`); this file states the thesis's items under its numbering.

Scope, recorded in the blocks' notes:

* The basis is **finite** (`Fintype G`) and has at least two elements of different rank. The
  thesis allows any well-ordered basis.
* The ordering is `rankDegLex`, the graded lexicographic order of the thesis.
* Proposition 3.2.1 is formalised in the "if" direction only (Jacobi ⇒ Gröbner–Shirshov). The
  thesis's proof of "only if" has a gap (erratum E3.7 in the folio's errata list).
* The quotient `k⟨G⟩ / (x y − y x − [x, y])` is not identified with Mathlib's
  `UniversalEnvelopingAlgebra`; it is the presentation the thesis uses for `U𝔤`.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 3.2.1, Cor. 3.2.2.
-/

namespace GroebnerShirshov

open UGB.GrobnerShirshov QOU.GrobnerShirshov.Splay

universe u v w

variable {G : Type u} [DecidableEq G] [Fintype G] {k : Type v} [CommRing k] [Nontrivial k]

/-- **Proposition 3.2.1, "if" direction.** For a Lie bracket on the free module with basis `G`
(structure constants `L`, which satisfy the Jacobi identity), and the graded lexicographic order
by the rank `rk`, the set `{x_α x_β − x_β x_α − [x_α, x_β] | α > β}` is a Gröbner–Shirshov basis
of the ideal it generates. -/
theorem lie_isGrobnerShirshovBasis (L : LieConstants G k) (rk : G → ℕ) (hrk : Function.Injective rk)
    (hne : ∃ x y : G, rk y < rk x) :
    IsGrobnerShirshovBasis G k (rankDegLex rk hrk)
      (L.splay rk hne (rankDegLex_deg rk hrk) (rankDegLex_gen rk hrk)).sys :=
  (L.splay rk hne (rankDegLex_deg rk hrk) (rankDegLex_gen rk hrk)).isGrobnerShirshovBasis_iff.mpr
    (L.jacobiCondition rk hrk hne (rankDegLex_deg rk hrk) (rankDegLex_gen rk hrk))

/-- The normal-form words of the Lie relations are exactly the words with no adjacent pair
`x y` with `y < x`, i.e. the words `w₁ w₂ ⋯ wₙ` with `wᵢ ≤ wᵢ₊₁` of Corollary 3.2.2. -/
theorem lie_normalForm_iff_sorted (L : LieConstants G k) (rk : G → ℕ)
    (hrk : Function.Injective rk) (hne : ∃ x y : G, rk y < rk x) (m : Monomial G) :
    NormalFormMonomial (rankDegLex rk hrk)
        (L.splay rk hne (rankDegLex_deg rk hrk) (rankDegLex_gen rk hrk)).sys m ↔
      ∀ x y : G, rk y < rk x → ¬ [x, y] <:+: m := by
  rw [SplayData.normalFormMonomial_iff]
  constructor
  · intro h x y hxy
    exact h (x, y) (mem_liePairs.mpr hxy)
  · intro h p hp
    exact h p.1 p.2 (mem_liePairs.mp hp)

/-- **Corollary 3.2.2 (PBW)**, for a finite ordered basis. For a Lie algebra `𝔤` over a
commutative ring with a finite basis `B` ordered by the rank `rk`, the classes of the words
`w₁ ⋯ wₙ` with no adjacent descent (`wᵢ ≤ wᵢ₊₁`) form a `k`-basis of
`U𝔤 = k⟨G⟩ / (x y − y x − [x, y])`. -/
theorem lie_normalFormBasis_sorted [DecidableEq k] {𝔤 : Type w} [LieRing 𝔤] [LieAlgebra k 𝔤]
    (B : Module.Basis G k 𝔤) (rk : G → ℕ) (hrk : Function.Injective rk)
    (hne : ∃ x y : G, rk y < rk x) :
    NormalFormBasis (rankDegLex rk hrk)
      ((LieConstants.ofBasis B).splay rk hne (rankDegLex_deg rk hrk)
        (rankDegLex_gen rk hrk)).sys :=
  lie_pbw B rk hrk hne

end GroebnerShirshov
