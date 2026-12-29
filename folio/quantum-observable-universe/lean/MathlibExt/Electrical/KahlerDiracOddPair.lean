import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.LinearAlgebra.Pi
import MathlibExt.CategoryTheory.OddDirac
import MathlibExt.Electrical.KahlerDiracLattice

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Kähler–Dirac lattice operator is an odd Dirac operator

On the even/odd grade split of the eight cochain components (`parityBicone`), the
Kähler–Dirac operator `d + δ` is `MathlibExt.OddDirac.oddDirac` of its off-diagonal blocks
(`kd_eq_oddDirac`), and it anticommutes with the grade sign (`kd_anticomm_grade`).

Owner card 2026-12-19, audit `docs/audits/2026-12-19-dirac-operator-usage-audit.md` §6 D2.
Generic commutative ring; no measured value.

## References

- [connes1994] Noncommutative Geometry
-/

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits

namespace MathlibExt.Electrical.KahlerDirac

section Kahler
universe w
variable {A : Type w} [CommRing A] {M : Type w} [AddCommGroup M] [Module A M]

/-- `(-1)^{popcount t}`: the grade parity of the face type `t ⊆ {0,1,2}`. -/
def gsign : Fin 8 → ℤ := ![1, -1, -1, 1, -1, 1, 1, -1]
def evenIx : Fin 4 → Fin 8 := ![0, 3, 5, 6]
def oddIx : Fin 4 → Fin 8 := ![1, 2, 4, 7]
def slot : Fin 8 → Fin 4 := ![0, 0, 1, 1, 2, 2, 3, 3]

/-- Even/odd split of the eight cochain components as a biproduct presentation. -/
noncomputable def parityBicone :
    BinaryBicone (ModuleCat.of A (Fin 4 → M)) (ModuleCat.of A (Fin 4 → M)) where
  pt := ModuleCat.of A (Fin 8 → M)
  fst := ModuleCat.ofHom (LinearMap.funLeft A M evenIx)
  snd := ModuleCat.ofHom (LinearMap.funLeft A M oddIx)
  inl := ModuleCat.ofHom (LinearMap.pi fun t =>
    if gsign t = 1 then LinearMap.proj (slot t) else 0)
  inr := ModuleCat.ofHom (LinearMap.pi fun t =>
    if gsign t = 1 then 0 else LinearMap.proj (slot t))
  inl_fst := by
    apply ModuleCat.hom_ext; apply LinearMap.ext; intro e; funext k
    fin_cases k <;> simp [gsign, slot, evenIx]
  inl_snd := by
    apply ModuleCat.hom_ext; apply LinearMap.ext; intro e; funext k
    fin_cases k <;> simp [gsign, slot, oddIx] <;> rfl
  inr_fst := by
    apply ModuleCat.hom_ext; apply LinearMap.ext; intro e; funext k
    fin_cases k <;> simp [gsign, slot, evenIx] <;> rfl
  inr_snd := by
    apply ModuleCat.hom_ext; apply LinearMap.ext; intro e; funext k
    fin_cases k <;> simp [gsign, slot, oddIx]

theorem parityBicone_total :
    parityBicone.fst ≫ parityBicone.inl + parityBicone.snd ≫ parityBicone.inr =
      𝟙 (parityBicone (A := A) (M := M)).pt := by
  apply ModuleCat.hom_ext; apply LinearMap.ext; intro c; funext t
  fin_cases t <;> simp [parityBicone, gsign, slot, evenIx, oddIx]


/-- The Kähler–Dirac operator `d + δ` as an `A`-linear map. -/
def kdLinear (a b : Fin 3 → A) : (Fin 8 → M) →ₗ[A] (Fin 8 → M) where
  toFun := kd a b
  map_add' c c' := by
    funext t
    simp only [kd, dOp, δOp, Pi.add_apply, smul_add, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    split_ifs <;> abel
  map_smul' r c := by
    funext t
    simp only [kd, dOp, δOp, Pi.smul_apply, RingHom.id_apply, smul_add, Finset.smul_sum]
    congr 1 <;> refine Finset.sum_congr rfl fun i _ => ?_ <;> split_ifs <;>
      simp [smul_comm r]


theorem kd_even_even (a b : Fin 3 → A) :
    parityBicone.inl ≫ ModuleCat.ofHom (kdLinear (M := M) a b) ≫ parityBicone.fst = 0 := by
  apply ModuleCat.hom_ext; apply LinearMap.ext; intro e; funext k
  fin_cases k <;>
    simp [parityBicone, kdLinear, kd, dOp, δOp, Fin.sum_univ_three, gsign, slot, evenIx,
      fl, σL] <;> rfl



theorem kd_odd_odd (a b : Fin 3 → A) :
    parityBicone.inr ≫ ModuleCat.ofHom (kdLinear (M := M) a b) ≫ parityBicone.snd = 0 := by
  apply ModuleCat.hom_ext; apply LinearMap.ext; intro e; funext k
  fin_cases k <;>
    simp [parityBicone, kdLinear, kd, dOp, δOp, Fin.sum_univ_three, gsign, slot, oddIx,
      fl, σL] <;> rfl

/-- **The Kähler–Dirac operator is an odd Dirac operator** for the even/odd grade split:
`d + δ = oddDirac (even → odd block) (odd → even block)`. -/
theorem kd_eq_oddDirac (a b : Fin 3 → A) :
    ModuleCat.ofHom (kdLinear (M := M) a b) =
      MathlibExt.OddDirac.oddDirac parityBicone
        (parityBicone.inl ≫ ModuleCat.ofHom (kdLinear a b) ≫ parityBicone.snd)
        (parityBicone.inr ≫ ModuleCat.ofHom (kdLinear a b) ≫ parityBicone.fst) :=
  MathlibExt.OddDirac.eq_oddDirac_of_offDiagonal parityBicone parityBicone_total _
    (kd_even_even a b)
    (kd_odd_odd a b)

/-- Grade sign on cochains, `(-1)^{|S|}` on the component of face type `S`. -/
def gradeOp (c : Fin 8 → M) : Fin 8 → M := fun t => gsign t • c t

theorem gsign_fl (i : Fin 3) (t : Fin 8) :
    gsign (fl i t) = -gsign t := by
  revert i t; decide


/-- **Oddness.** The Kähler–Dirac operator anticommutes with the grade sign. -/
theorem kd_anticomm_grade (a b : Fin 3 → A) (c : Fin 8 → M) :
    kd a b (gradeOp c) = -gradeOp (kd a b c) := by
  funext t
  simp only [kd, dOp, δOp, gradeOp, gsign_fl, Pi.neg_apply, Finset.smul_sum, smul_add,
    neg_add, ← Finset.sum_neg_distrib]
  congr 1 <;> refine Finset.sum_congr rfl fun i _ => ?_ <;> split_ifs <;>
    simp [smul_comm (σL i (fl i t)) (gsign t), smul_comm (a i) (gsign t),
      smul_comm (b i) (gsign t), neg_smul, smul_neg]

end Kahler

end MathlibExt.Electrical.KahlerDirac
