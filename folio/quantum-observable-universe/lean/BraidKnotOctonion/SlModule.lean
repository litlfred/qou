import QOU.BraidsAndKnots.CasimirConnectionFlatness
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Lie.Subalgebra
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.LinearAlgebra.Trace

/-!
# Representations of `𝔰𝔩_n` in terms of the elementary operators

`slEnd R ι` is the Lie algebra of the endomorphisms of `R^ι` of trace `0`. If `n = |ι|` is invertible in `R`, it contains the elements
`e_{ij} = E_{ij} − δ_{ij}/n` (`slE`).

**`glRelations_of_rep`**: for every representation `φ` of `slEnd R ι` the operators `x_{ij} = φ(e_{ij})` satisfy
`[x_{ij}, x_{kl}] = δ_{jk} x_{il} − δ_{li} x_{kj}`, and their sum `Σ_i x_{ii}` is `0` (`sum_diag_of_rep`).

Base ring: any nonzero commutative ring in which `n` is invertible.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.CasimirFlatness

variable {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

/-- The Lie algebra `𝔰𝔩_n`: the endomorphisms of `R^ι` of trace `0`. -/
noncomputable def slEnd (R ι : Type*) [CommRing R] [Fintype ι] [DecidableEq ι] : LieSubalgebra R (Module.End R (ι → R)) :=
  { LinearMap.ker (LinearMap.trace R (ι → R)) with lie_mem' := fun {f g} _ _ => LinearMap.trace_lie f g }

/-- The elementary operator `E_{ij}`, which sends the basis vector `j` to the basis vector `i`. -/
def elem (i j : ι) : Module.End R (ι → R) := (LinearMap.single R (fun _ => R) i) ∘ₗ LinearMap.proj j

omit [Fintype ι] in
theorem elem_apply (i j : ι) (v : ι → R) : elem i j v = Pi.single i (v j) := rfl

omit [Fintype ι] in
theorem elem_mul (i j k l : ι) : elem (R := R) i j * elem k l = if j = k then elem i l else 0 := LinearMap.ext fun v => by
  rw [Module.End.mul_apply, elem_apply, elem_apply]
  split_ifs with h
  · rw [h, Pi.single_eq_same]; rfl
  · rw [Pi.single_eq_of_ne h, Pi.single_zero]; rfl

variable [Nontrivial R]

theorem trace_elem (i j : ι) : LinearMap.trace R (ι → R) (elem i j) = if i = j then 1 else 0 := by
  rw [elem, LinearMap.trace_comp_comm']
  have h : (LinearMap.proj j : (ι → R) →ₗ[R] R) ∘ₗ LinearMap.single R (fun _ => R) i = (if i = j then (1 : R) else 0) • LinearMap.id := by
    refine LinearMap.ext_ring ?_
    change (Pi.single i (1 : R) : ι → R) j = _
    rw [Pi.single_apply]
    simp only [LinearMap.smul_apply, LinearMap.id_apply, smul_eq_mul, mul_one, eq_comm]
  rw [h, map_smul, LinearMap.trace_id, Module.finrank_self, Nat.cast_one, smul_eq_mul, mul_one]

variable [Invertible (Fintype.card ι : R)]

/-- `e_{ij} = E_{ij} − δ_{ij}/n`. -/
def slE (i j : ι) : slEnd R ι := ⟨elem i j - (if i = j then ⅟(Fintype.card ι : R) else 0) • 1, by
  change LinearMap.trace R (ι → R) _ = 0
  rw [map_sub, map_smul, trace_elem, LinearMap.trace_one, Module.finrank_fintype_fun_eq_card, smul_eq_mul]
  split_ifs
  · rw [invOf_mul_self, sub_self]
  · rw [zero_mul, sub_self]⟩

theorem slE_lie (i j k l : ι) : ⁅slE (R := R) i j, slE k l⁆ = (if j = k then slE i l else (0 : slEnd R ι)) - (if l = i then slE k j else (0 : slEnd R ι)) := by
  refine Subtype.ext ?_
  have h1 : ∀ (c d : R) (a b : Module.End R (ι → R)), ⁅a - c • 1, b - d • 1⁆ = a * b - b * a := fun c d a b => by
    rw [Ring.lie_def]; simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_sub, smul_smul, mul_comm c d]; abel
  have h2 : ∀ (p : Prop) [Decidable p] (z : slEnd R ι), ((if p then z else 0 : slEnd R ι) : Module.End R (ι → R)) = if p then z.1 else 0 := fun p _ z => by
    split_ifs <;> rfl
  change ⁅(slE i j).1, (slE k l).1⁆ = ((if j = k then slE i l else 0 : slEnd R ι) : Module.End R (ι → R)) - ((if l = i then slE k j else 0 : slEnd R ι) : Module.End R (ι → R))
  rw [h2, h2, slE, slE, h1, elem_mul, elem_mul]
  by_cases hj : j = k <;> by_cases hl : l = i
  · subst hj hl; simp [slE]
  · subst hj; simp [slE, hl, Ne.symm hl]
  · subst hl; simp [slE, hj, Ne.symm hj]
  · simp [hj, hl]

theorem sum_slE : ∑ i, slE (R := R) i i = (0 : slEnd R ι) := by
  refine Subtype.ext ?_
  have h : ((∑ i, slE (R := R) i i : slEnd R ι) : Module.End R (ι → R)) = ∑ i, (slE (R := R) i i).1 := map_sum (slEnd R ι).toSubmodule.subtype _ _
  rw [h]
  simp only [slE, if_true, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul R, smul_smul, mul_invOf_self, one_smul]
  refine sub_eq_zero.2 (LinearMap.ext fun v => ?_)
  rw [LinearMap.sum_apply]
  exact Finset.univ_sum_single v

variable {A : Type*} [Ring A] [Algebra R A]

theorem glRelations_of_rep (φ : slEnd R ι →ₗ⁅R⁆ A) : GLRelations fun i j => φ (slE i j) := fun i j k l => by
  have h := congrArg φ (slE_lie (R := R) i j k l)
  rw [LieHom.map_lie, Ring.lie_def] at h
  refine h.trans ((map_sub φ.toLinearMap _ _).trans (congrArg₂ (· - ·) ?_ ?_)) <;> split_ifs
  · rfl
  · exact map_zero φ.toLinearMap
  · rfl
  · exact map_zero φ.toLinearMap

theorem sum_diag_of_rep (φ : slEnd R ι →ₗ⁅R⁆ A) : ∑ i, φ (slE i i) = 0 :=
  (map_sum φ.toLinearMap (fun i => slE (R := R) i i) Finset.univ).symm.trans ((congrArg φ.toLinearMap sum_slE).trans (map_zero φ.toLinearMap))

end QOU.BraidsAndKnots.CasimirFlatness
