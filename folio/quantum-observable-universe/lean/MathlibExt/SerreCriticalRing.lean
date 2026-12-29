import MathlibExt.UqMinusA2Noetherian
import MathlibExt.VolumeFormRing

/-!
# On two letters the critical points of a form of degree four can be Noetherian

The first derivatives of the form `serreForm v` of degree four on two letters are the two quantum
Serre relations `F₁²F₂ − [2] F₁F₂F₁ + F₂F₁² = 0` and `F₂²F₁ − [2] F₂F₁F₂ + F₁F₂² = 0`. So its ring
of critical points is a quotient of `U_v^-(sl₃)`, which is Noetherian. The bound "degree at most
three" of `MathlibExt.VolumeFormRing` therefore needs three letters, or letters that do not repeat.
-/

set_option autoImplicit false

namespace MathlibExt.VolumeFormRing

open QuantumWeight QuantumWeight.A2

variable {R : Type*} [CommRing R]

/-- The form of degree four on two letters whose derivatives are the quantum Serre relations. -/
def serreForm (v : Rˣ) (x : Fin (1 + 3) → Fin 2) : R :=
  if x 0 = x 1 ∧ x 2 = x 3 ∧ x 0 ≠ x 2 then 1
  else if x 1 = x 2 ∧ x 0 = x 3 ∧ x 0 ≠ x 1 then 1
  else if x 0 = x 2 ∧ x 1 = x 3 ∧ x 0 ≠ x 1 then -((v : R) + ((v⁻¹ : Rˣ) : R))
  else 0

theorem univ_words : (Finset.univ : Finset (Fin 3 → Fin 2)) =
    {![0, 0, 0], ![0, 0, 1], ![0, 1, 0], ![0, 1, 1], ![1, 0, 0], ![1, 0, 1], ![1, 1, 0],
      ![1, 1, 1]} := by decide

theorem relator_serreForm (v : Rˣ) (i j : Fin 2) (h : i ≠ j) :
    relator (j := 1) (m := 3) (serreForm v) (fun _ => i) =
      FreeAlgebra.ι R i * FreeAlgebra.ι R j * FreeAlgebra.ι R j
        - ((v : R) + ((v⁻¹ : Rˣ) : R)) • (FreeAlgebra.ι R j * FreeAlgebra.ι R i * FreeAlgebra.ι R j)
        + FreeAlgebra.ι R j * FreeAlgebra.ι R j * FreeAlgebra.ι R i := by
  have e : ∀ x : Fin 3 → Fin 2, Fin.append (fun _ : Fin 1 => i) x = ![i, x 0, x 1, x 2] := by
    intro x; ext t; fin_cases t <;> rfl
  rw [relator, univ_words]
  simp only [e]
  repeat rw [Finset.sum_insert (by decide)]
  rw [Finset.sum_singleton]
  fin_cases i <;> fin_cases j <;> simp at h <;>
    simp [serreForm, mono, List.ofFn_succ, mul_assoc] <;> module

/-- **A Noetherian ring from a form of degree four on two letters.** -/
theorem isNoetherianRing_serreForm [IsNoetherianRing R] (v : Rˣ) :
    IsNoetherianRing (DerivRing (j := 1) (m := 3) (serreForm v)) := by
  let g : FreeAlgebra R (Fin 2) →ₐ[R] DerivRing (j := 1) (m := 3) (serreForm v) :=
    RingQuot.mkAlgHom R (DerivRel (serreForm v))
  have rel : ∀ i j : Fin 2, i ≠ j →
      serreElt cartan v i j (g (FreeAlgebra.ι R i)) (g (FreeAlgebra.ι R j)) = 0 := by
    intro i j h
    have r := RingQuot.mkAlgHom_rel R (DerivRel.mk (j := 1) (m := 3) (w := serreForm v) fun _ => j)
    rw [relator_serreForm v j i h.symm, map_zero] at r
    rw [serreElt, serreLen_cartan h, serre_two]
    simp only [cartan, pow_one]
    simp only [map_add, map_sub, map_smul, map_mul] at r
    rw [← mul_assoc, ← r]
    simp only [g]
    abel
  let f : UqMinus cartan v →ₐ[R] DerivRing (j := 1) (m := 3) (serreForm v) :=
    UqMinus.lift cartan v (fun i => g (FreeAlgebra.ι R i)) rel
  have hf : Function.Surjective f := by
    intro x
    obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective R _ x
    have e : f.comp (UqMinus.mk cartan v) = g := by
      apply FreeAlgebra.hom_ext
      funext i
      exact UqMinus.lift_F cartan v _ rel i
    exact ⟨UqMinus.mk cartan v y, DFunLike.congr_fun e y⟩
  have := QuantumWeight.A2.isNoetherianRing (R := R) v
  exact isNoetherianRing_of_surjective _ _ f.toRingHom hf

end MathlibExt.VolumeFormRing
