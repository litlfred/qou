import MathlibExt.ClosingForms.SklyaninStrand
import MathlibExt.KoszulPair.QuantumStrand
/-!
# The cyclic form on three letters satisfies N0 and N2 over every ring

`cyclic_eq_quantumForm`: the form `xyz + yzx + zxy - p (xzy + zyx + yxz)` is the volume form of a quantum affine
space whose three weights are `p` around the cycle. So `noetherAxioms_of_quantumForm` applies: over every commutative
ring and for every unit `p`, a strand with this coform and without a pairing with itself satisfies N0 and N2
(`noetherAxioms_cyclic`). The antisymmetric form is the case `p = 1`.
-/

set_option autoImplicit false
namespace MathlibExt.ClosingForms
open CategoryTheory MonoidalCategory Module RegularRank Noether CriticalPoint

/-- The weight `p` for the pairs `01`, `12` and `p⁻¹` for the pair `02`. -/
def cyclicWeight {R : Type*} [CommRing R] (p : Rˣ) (i j : Fin 3) : Rˣ := if i = 0 ∧ j = 2 then p⁻¹ else p

theorem cyclic_eq_quantumForm {R : Type*} [CommRing R] (p : Rˣ) (i j k : Fin 3) :
    quantumForm (cyclicWeight p) [i, j, k] = sklyanin 1 (-(p : R)) 0 i j k := by
  have h := partialForm_ofFn (cyclicWeight p) ![i, j, k] Finset.univ
  simp only [List.ofFn_succ, List.ofFn_zero, Matrix.cons_val_zero, Matrix.cons_val_succ] at h
  rw [quantumForm]
  refine h.trans ?_
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [Fin.prod_univ_three, cyclicWeight, sklyanin, Function.Injective, Fin.forall_fin_succ, Finset.ext_iff]

universe w v u
variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  (F : C ⥤ ModuleCat.{w} R) [F.Monoidal] {Y : C}

/-- **N0 and N2 for the cyclic form**, over every commutative ring and for every unit `p`. -/
theorem noetherAxioms_cyclic (x : Basis (Fin 3) R (F.obj Y)) (S : VolumeForm Y) (hk : S.degree = 3) (p : Rˣ)
    (h : ∀ w, coeffRev F Y x.coord _ w.reverse (transcribed F Y S.coform) = quantumForm (cyclicWeight p) w)
    (hp : ∀ (e : Y ⊗ Y ⟶ 𝟙_ C) (c : 𝟙_ C ⟶ Y ⊗ Y), ¬ Snakes e c) : NoetherAxioms F S :=
  noetherAxioms_of_quantumForm F x S hk h hp
end MathlibExt.ClosingForms
