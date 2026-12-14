import QOU.Nuclear.NucleonSplitSingleElement
import Mathlib.LinearAlgebra.Matrix.Kronecker

/-!
# A colour factor on the strand cannot split the nucleons: the colour-tensor single-element theorem

Thread "Split n from p with a coloured invariant" (2026-11-28). Extends
`QOU.QBeta.NucleonSplitSingleElement` from the flavour weight spaces alone to a strand that also
carries a **colour** factor, as in the owner's working assumption of 2026-11-22 ("the three states
of a strand are the three colours") and the colour braiding ruling of the same day (true Hopf
colour by the tensor braiding `Ř_colour ⊗ Ř_flavour`, `QOU/Braiding/HopfColourTensorBraid`).

## Setting

Let `m` be any finite colour index set and `C : Fin 4 → Matrix m m R` **any** four matrices for the
letters `σ₁, σ₂, σ₁⁻¹, σ₂⁻¹` on the colour factor. Nothing is assumed about `C`: not the braid
relations, not invertibility, not a Hecke or cubic relation, not that it is the Jimbo `gl₃`
matrix, and not that the colour space is the whole of `(ℂ³)^{⊗3}` rather than an invariant piece of
it such as the colour singlets. On a flavour weight space each letter acts as `C i ⊗ A i`
(proton, `W_p`) or `C i ⊗ B i` (neutron, `W_n`), so a linear combination `x` of braid words acts by
the algebra maps `rhoAc C q x` and `rhoBc C q x` of the free algebra.

## Results

1. `intertwine_rhoc`: `1 ⊗ P` intertwines the two representations on the whole free algebra.
2. `trace_colour_insert_eq`: for **every** colour matrix `M` (a colour `K`-weight, a projector onto
   colour singlets, a colour charge insertion) and every element `x`,
   `tr((M ⊗ 1)·ρ_n(x)) = tr((M ⊗ 1)·ρ_p(x))`.
3. `tauNc_eq`: with the flavour `K`-weight (`K_p = q`, `K_n = q⁻¹` on the weight spaces) and any
   colour weight `K_c`, `q²·τ_n(x) = τ_p(x)`. The element and the colour enter only through one
   common factor, exactly as without colour.

## Consequence for the n–p split

A colour factor carried on the strand, with any colour braiding and any colour insertion, does not
give an invariant that separates the neutron from the proton beyond the flavour `K`-weight `q^{±1}`.
With the same element for both nucleons, a separating invariant needs one of: different elements
for `n` and `p` (flavour entering the word), different colour objects for the `u` and `d` strands,
or a functional that is not a trace against a weight that is a scalar on each flavour weight space.
No measured value enters; nothing is compared to data.

-- Ref: [leitner2026] docs/audits/2026-11-27-nucleon-split-single-element-theorem.md
-- Ref: [leitner2026] docs/audits/2026-11-28-np-coloured-invariant-survey.md
-/

noncomputable section

namespace QOU.Nuclear.ColourTensorNucleonBlind

open Matrix
open QOU.QBeta.NucleonSplitSingleElement
open QOU.BraidsAndKnots.NucleonWeightSpaceTraces
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
open scoped Kronecker

variable {R : Type*} [CommRing R] {m : Type*} [Fintype m] [DecidableEq m]

/-- Proton: each letter acts as `C i ⊗ A i` on colour ⊗ `W_p`. -/
noncomputable def rhoAc (C : Fin 4 → Matrix m m R) (q : R) :
    FreeAlgebra R (Fin 4) →ₐ[R] Matrix (m × Fin 3) (m × Fin 3) R :=
  FreeAlgebra.lift R (fun i => C i ⊗ₖ genA q i)

/-- Neutron: each letter acts as `C i ⊗ B i` on colour ⊗ `W_n`. -/
noncomputable def rhoBc (C : Fin 4 → Matrix m m R) (q : R) :
    FreeAlgebra R (Fin 4) →ₐ[R] Matrix (m × Fin 3) (m × Fin 3) R :=
  FreeAlgebra.lift R (fun i => C i ⊗ₖ genB q i)

/-- The flavour intertwiner, acting trivially on colour. -/
def Pc (q : R) : Matrix (m × Fin 3) (m × Fin 3) R := (1 : Matrix m m R) ⊗ₖ P q

/-- Its candidate inverse. -/
noncomputable def PcInv (q : R) : Matrix (m × Fin 3) (m × Fin 3) R :=
  (1 : Matrix m m R) ⊗ₖ (P q)⁻¹

theorem intertwine_gen_c (C : Fin 4 → Matrix m m R) (q : R) (hq : IsUnit q) (i : Fin 4) :
    Pc q * (C i ⊗ₖ genA q i) = (C i ⊗ₖ genB q i) * Pc q := by
  unfold Pc
  rw [← mul_kronecker_mul, ← mul_kronecker_mul, one_mul, mul_one, intertwine_gen q hq i]

/-- `1 ⊗ P` intertwines the colour-tensor representations on the whole free algebra. -/
theorem intertwine_rhoc (C : Fin 4 → Matrix m m R) (q : R) (hq : IsUnit q)
    (x : FreeAlgebra R (Fin 4)) :
    Pc q * rhoAc C q x = rhoBc C q x * Pc q := by
  induction x using FreeAlgebra.induction with
  | grade0 r =>
    simp only [AlgHom.commutes]
    exact (Algebra.commutes r (Pc q)).symm
  | grade1 i =>
    simp only [rhoAc, rhoBc, FreeAlgebra.lift_ι_apply]
    exact intertwine_gen_c C q hq i
  | mul a b ha hb =>
    rw [map_mul, map_mul, ← mul_assoc, ha, mul_assoc, hb, mul_assoc]
  | add a b ha hb =>
    rw [map_add, map_add, mul_add, add_mul, ha, hb]

theorem Pc_mul_PcInv (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    Pc (m := m) q * PcInv q = 1 := by
  unfold Pc PcInv
  rw [← mul_kronecker_mul, one_mul, Matrix.mul_nonsing_inv _ (isUnit_det_P q hq hq2),
    one_kronecker_one]

theorem PcInv_mul_Pc (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    PcInv (m := m) q * Pc q = 1 := by
  unfold Pc PcInv
  rw [← mul_kronecker_mul, one_mul, Matrix.nonsing_inv_mul _ (isUnit_det_P q hq hq2),
    one_kronecker_one]

/-- A colour insertion commutes with the flavour intertwiner. -/
theorem colour_comm_Pc (M : Matrix m m R) (q : R) :
    (M ⊗ₖ (1 : Matrix (Fin 3) (Fin 3) R)) * Pc q = Pc q * (M ⊗ₖ 1) := by
  unfold Pc
  rw [← mul_kronecker_mul, ← mul_kronecker_mul, one_mul, mul_one, one_mul, mul_one]

/-- **Every colour insertion, every element: the two nucleons have the same trace.** -/
theorem trace_colour_insert_eq (C : Fin 4 → Matrix m m R) (M : Matrix m m R) (q : R)
    (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (x : FreeAlgebra R (Fin 4)) :
    trace ((M ⊗ₖ (1 : Matrix (Fin 3) (Fin 3) R)) * rhoBc C q x) =
      trace ((M ⊗ₖ (1 : Matrix (Fin 3) (Fin 3) R)) * rhoAc C q x) := by
  have hB : rhoBc C q x = Pc q * rhoAc C q x * PcInv q := by
    rw [intertwine_rhoc C q hq x, mul_assoc, Pc_mul_PcInv q hq hq2, mul_one]
  rw [hB, ← mul_assoc, ← mul_assoc, colour_comm_Pc, Matrix.trace_mul_comm, mul_assoc,
    ← mul_assoc (PcInv q), PcInv_mul_Pc q hq hq2, one_mul]

/-- Weighted trace on colour ⊗ `W_p`, colour weight `Kc`, flavour weight `K_p = q`. -/
noncomputable def tauPc (C : Fin 4 → Matrix m m R) (Kc : Matrix m m R) (q : R)
    (x : FreeAlgebra R (Fin 4)) : R :=
  trace ((Kc ⊗ₖ Kp q) * rhoAc C q x)

/-- Weighted trace on colour ⊗ `W_n`, colour weight `Kc`, flavour weight `K_n = q⁻¹`. -/
noncomputable def tauNc (C : Fin 4 → Matrix m m R) (Kc : Matrix m m R) (q : R)
    (x : FreeAlgebra R (Fin 4)) : R :=
  trace ((Kc ⊗ₖ Kn q) * rhoBc C q x)

omit [Fintype m] [DecidableEq m] in
theorem kron_smul_one (Kc : Matrix m m R) (a : R) :
    Kc ⊗ₖ (a • (1 : Matrix (Fin 3) (Fin 3) R)) = a • (Kc ⊗ₖ (1 : Matrix (Fin 3) (Fin 3) R)) := by
  rw [kronecker_smul]

/-- **The colour-tensor nucleon split is the flavour `K`-weight alone:** `q²·τ_n = τ_p`,
for every colour braiding `C`, every colour weight `Kc` and every element `x`. -/
theorem tauNc_eq (C : Fin 4 → Matrix m m R) (Kc : Matrix m m R) (q : R) (hq : IsUnit q)
    (hq2 : IsUnit (q ^ 2 + 1)) (x : FreeAlgebra R (Fin 4)) :
    q ^ 2 * tauNc C Kc q x = tauPc C Kc q x := by
  have e := Ring.mul_inverse_cancel q hq
  unfold tauNc tauPc Kp Kn
  rw [kron_smul_one, kron_smul_one, Matrix.smul_mul, Matrix.smul_mul, trace_smul, trace_smul,
    trace_colour_insert_eq C Kc q hq hq2 x, smul_eq_mul, smul_eq_mul, ← mul_assoc]
  congr 1
  linear_combination q * e

end QOU.Nuclear.ColourTensorNucleonBlind
