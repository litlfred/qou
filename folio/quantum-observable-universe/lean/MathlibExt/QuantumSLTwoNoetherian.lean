/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.QuantumMatrixTwoNoetherian

/-!
# `O_q(SL₂)` is Noetherian

`O_q(SL₂)` is `O_q(M₂)` with the quantum determinant `ad − q bc` set equal to `1`. It is a
quotient of `O_q(M₂)` (`ofM2`, surjective), so it is left and right Noetherian over any
Noetherian commutative ring, for a unit `q` (`isNoetherianRing`, `isNoetherianRing_op`).
The left statement needs no centrality of the determinant: any quotient of a left Noetherian ring
by a surjective ring map is left Noetherian.
-/

set_option autoImplicit false

namespace QuantumSLTwo

open QuantumMatrixTwo

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The relations of `O_q(SL₂)`: those of `O_q(M₂)` and `ad − q bc = 1`. -/
inductive Rel : FreeAlgebra R (Fin 4) → FreeAlgebra R (Fin 4) → Prop
  | of {x y : FreeAlgebra R (Fin 4)} : QuantumMatrixTwo.Rel q x y → Rel x y
  | det : Rel (FreeAlgebra.ι R 0 * FreeAlgebra.ι R 3 -
      (q : R) • (FreeAlgebra.ι R 1 * FreeAlgebra.ι R 2)) 1

/-- **Quantum `SL₂`**: `O_q(SL₂) = O_q(M₂) / (ad − q bc − 1)`. -/
abbrev OqSL2 : Type _ := RingQuot (Rel q)

/-- The quotient map `O_q(M₂) → O_q(SL₂)`. -/
noncomputable def ofM2 : OqM2 q →ₐ[R] OqSL2 q :=
  RingQuot.liftAlgHom R ⟨RingQuot.mkAlgHom R (Rel q), fun _ _ h =>
    RingQuot.mkAlgHom_rel R (Rel.of h)⟩

/-- The quantum determinant is `1` in `O_q(SL₂)`. -/
theorem qdet_eq_one :
    ofM2 q (gen q 0 * gen q 3 - (q : R) • (gen q 1 * gen q 2)) = 1 := by
  simp only [ofM2, gen, ← map_mul, ← map_smul, ← map_sub, RingQuot.liftAlgHom_mkAlgHom_apply]
  rw [RingQuot.mkAlgHom_rel R Rel.det, map_one]

theorem ofM2_surjective : Function.Surjective (ofM2 q) := by
  intro z
  obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel q) z
  exact ⟨RingQuot.mkAlgHom R (QuantumMatrixTwo.Rel q) f,
    RingQuot.liftAlgHom_mkAlgHom_apply R _ _ _⟩

/-- **`O_q(SL₂)` is left Noetherian** over any Noetherian commutative ring, for a unit `q`. -/
theorem isNoetherianRing [IsNoetherianRing R] : IsNoetherianRing (OqSL2 q) := by
  haveI := QuantumMatrixTwo.isNoetherianRing q
  exact isNoetherianRing_of_surjective _ _ (ofM2 q).toRingHom (ofM2_surjective q)

/-- **`O_q(SL₂)` is right Noetherian**: `O_q(SL₂)ᵐᵒᵖ` is (left) Noetherian. -/
theorem isNoetherianRing_op [IsNoetherianRing R] : IsNoetherianRing (OqSL2 q)ᵐᵒᵖ := by
  haveI := QuantumMatrixTwo.isNoetherianRing_op q
  refine isNoetherianRing_of_surjective _ _ (ofM2 q).toRingHom.op fun z => ?_
  obtain ⟨y, hy⟩ := ofM2_surjective q z.unop
  exact ⟨MulOpposite.op y, by simp [hy]⟩

end QuantumSLTwo
