import MathlibExt.TwistedGroupAlgebra.Involution
import Mathlib.Algebra.Module.ZMod
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.FieldTheory.Finite.Basic

/-!
# A finite group carrying a strong diagonal involution is `(ℤ/2)ⁿ`

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, Proposition 3.5 (i)
(arXiv:math/9802116).
-/

set_option autoImplicit false

namespace TwistedGroupAlgebra

/-- A finite commutative group in which every element has square `1` is `(ℤ/2)ⁿ`. -/
theorem exists_mulEquiv_zmod_two {G : Type*} [CommGroup G] [Finite G] (h : ∀ x : G, x * x = 1) :
    ∃ n : ℕ, Nonempty (G ≃* Multiplicative (Fin n → ZMod 2)) := by
  letI := AddCommGroup.zmodModule (n := 2) (G := Additive G) fun x => by
    rw [two_nsmul]; exact h x.toMul
  let b := Module.finBasis (ZMod 2) (Additive G)
  exact ⟨_, ⟨AddEquiv.toMultiplicativeRight b.equivFun.toAddEquiv⟩⟩

/-- **Albuquerque–Majid, Proposition 3.5 (i).** If `R_F[G]` has a strong diagonal involution and `G`
is finite, then `G` is `(ℤ/2)ⁿ` for some `n`.

Cited result: arxiv-math-9802116v1#proposition:3.5 -/
theorem exists_mulEquiv_of_isStrongInvolution {G R : Type*} [CommRing R] [Nontrivial R]
    [CommGroup G] [Finite G] {F : UnitCochain G R} (s : G → R)
    (h : IsStrongInvolution (diag F s)) :
    ∃ n : ℕ, Nonempty (G ≃* Multiplicative (Fin n → ZMod 2)) :=
  exists_mulEquiv_zmod_two ((isStrongInvolution_diag_iff s).1 h).1

end TwistedGroupAlgebra
