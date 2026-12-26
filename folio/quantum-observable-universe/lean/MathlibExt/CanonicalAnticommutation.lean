import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Abel

/-!
# Canonical anticommutation relations and their exterior-algebra model

`CAR a c` says that `a i` and `c i`, in any ring, satisfy the canonical anticommutation relations.
`CAR.bilinear` is the commutator of two bilinears `c i * a j`.

Over any commutative ring the exterior algebra of the free module on `ι` is a model: `create i` is
exterior multiplication by the basis vector `i`, `annih i` is contraction with the coordinate `i`
(`fockCAR`), and `vac` is the projection onto the scalars, with `annih i * vac = 0`,
`vac * create i = 0`, `vac * vac = vac` and `vac ≠ 0`.
-/

/-- Canonical anticommutation relations for annihilators `a` and creators `c`. -/
structure CAR {ι E : Type*} [DecidableEq ι] [Ring E] (a c : ι → E) : Prop where
  aa : ∀ i j, a i * a j = -(a j * a i)
  cc : ∀ i j, c i * c j = -(c j * c i)
  ac : ∀ i j, a i * c j = (if i = j then 1 else 0) - c j * a i

namespace CAR

/-- The commutator of two bilinears. -/
theorem bilinear {ι E : Type*} [Ring E] [DecidableEq ι] {a c : ι → E} (h : CAR a c) (i j k l : ι) :
    c i * a j * (c k * a l) - c k * a l * (c i * a j)
      = (if j = k then c i * a l else 0) - (if l = i then c k * a j else 0) := by
  have e1 : c i * a j * (c k * a l)
      = (if j = k then c i * a l else 0) - c i * c k * (a j * a l) := by
    rw [show c i * a j * (c k * a l) = c i * (a j * c k) * a l by noncomm_ring, h.ac j k]
    split_ifs <;> noncomm_ring
  have e2 : c k * a l * (c i * a j)
      = (if l = i then c k * a j else 0) - c i * c k * (a j * a l) := by
    rw [show c k * a l * (c i * a j) = c k * (a l * c i) * a j by noncomm_ring, h.ac l i,
      h.aa j l, h.cc i k]
    split_ifs <;> noncomm_ring
  rw [e1, e2]; abel

end CAR

namespace ExteriorAlgebra

variable {R ι : Type*} [CommRing R] [DecidableEq ι]

/-- Endomorphisms of the exterior algebra on the free module with basis `ι`. -/
abbrev FockEnd (R ι : Type*) [CommRing R] : Type _ :=
  Module.End R (ExteriorAlgebra R (ι →₀ R))

/-- Creation: exterior multiplication by the basis vector `i`. -/
noncomputable def create (i : ι) : FockEnd R ι :=
  LinearMap.mulLeft R (ExteriorAlgebra.ι R (Finsupp.single i 1))

/-- Annihilation: contraction with the coordinate `i`. -/
noncomputable def annih (i : ι) : FockEnd R ι :=
  CliffordAlgebra.contractLeft (Q := (0 : QuadraticForm R (ι →₀ R))) (Finsupp.lapply i)

theorem fockCAR : CAR (annih (R := R) (ι := ι)) create where
  aa i j := LinearMap.ext fun w => by
    simpa [annih] using CliffordAlgebra.contractLeft_comm
      (Q := (0 : QuadraticForm R (ι →₀ R))) (d := Finsupp.lapply i) (d' := Finsupp.lapply j) w
  cc i j := LinearMap.ext fun w => by
    have := ExteriorAlgebra.ι_add_mul_swap (R := R)
      (Finsupp.single i (1 : R)) (Finsupp.single j 1)
    simp only [create, Module.End.mul_apply, LinearMap.neg_apply, LinearMap.mulLeft_apply,
      ← mul_assoc]
    rw [eq_neg_of_add_eq_zero_left this]
    exact neg_mul _ _
  ac i j := LinearMap.ext fun w => by
    have := CliffordAlgebra.contractLeft_ι_mul (Q := (0 : QuadraticForm R (ι →₀ R)))
      (d := Finsupp.lapply i) (Finsupp.single j 1) w
    simp only [create, annih, Module.End.mul_apply, LinearMap.sub_apply,
      LinearMap.mulLeft_apply]
    refine Eq.trans this ?_
    simp only [Finsupp.lapply_apply, Finsupp.single_apply, @eq_comm _ j i]
    split_ifs <;> simp

omit [DecidableEq ι] in
theorem annih_one (i : ι) : annih (R := R) i 1 = 0 :=
  CliffordAlgebra.contractLeft_one (Q := (0 : QuadraticForm R (ι →₀ R))) (Finsupp.lapply i)

/-- The projection onto the scalars. -/
noncomputable def vac : FockEnd R ι :=
  (Algebra.linearMap R (ExteriorAlgebra R (ι →₀ R))).comp
    (ExteriorAlgebra.algebraMapInv (R := R) (M := ι →₀ R)).toLinearMap

omit [DecidableEq ι] in
theorem annih_mul_vac (i : ι) : annih (R := R) i * vac = 0 := LinearMap.ext fun w => by
  simp only [vac, Module.End.mul_apply, LinearMap.comp_apply, Algebra.linearMap_apply,
    Algebra.algebraMap_eq_smul_one, map_smul, annih_one, smul_zero, LinearMap.zero_apply]

omit [DecidableEq ι] in
theorem vac_mul_create (i : ι) : vac * create (R := R) i = 0 := LinearMap.ext fun w => by
  simp [vac, create, ExteriorAlgebra.algebraMapInv]

omit [DecidableEq ι] in
theorem vac_mul_vac : (vac : FockEnd R ι) * vac = vac := LinearMap.ext fun w => by
  simp only [vac, Module.End.mul_apply, LinearMap.comp_apply, Algebra.linearMap_apply,
    AlgHom.toLinearMap_apply, ExteriorAlgebra.algebraMap_leftInverse _ _]

omit [DecidableEq ι] in
theorem vac_ne_zero [Nontrivial R] : (vac : FockEnd R ι) ≠ 0 := fun h => by
  have := congrArg (fun f : FockEnd R ι => ExteriorAlgebra.algebraMapInv (f 1)) h
  simp [vac] at this

end ExteriorAlgebra
