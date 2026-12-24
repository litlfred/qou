import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

set_option autoImplicit false

namespace QOU.TwoPhotonExponent

variable {R : Type*} [CommRing R]

/-- The vertex in the faithful representation on `Fin 3 → R`: trivial summand `1` on coordinate `0`
plus the 2-dim block on coordinates `1, 2` where `V` has characteristic polynomial `x² + s x + 1`. -/
def Vmodel (s : R) : Module.End R (Fin 3 → R) where
  toFun v
    | 0 => v 0
    | 1 => -v 2
    | 2 => v 1 - s * v 2
  map_add' u v := by ext i; fin_cases i <;> (simp; try ring)
  map_smul' c v := by ext i; fin_cases i <;> (simp; try ring)

/-- Three-element power family `(1, x, x²)` indexed by `Fin 3`, without coordinate-vector notation. -/
def powFam {M : Type*} [Monoid M] (x : M) : Fin 3 → M
  | 0 => 1
  | 1 => x
  | 2 => x ^ 2

/-- Standard basis vectors of `Fin 3 → R`. -/
def basis3 : Fin 3 → (Fin 3 → R)
  | 0 => fun | 0 => 1 | 1 => 0 | 2 => 0
  | 1 => fun | 0 => 0 | 1 => 1 | 2 => 0
  | 2 => fun | 0 => 0 | 1 => 0 | 2 => 1

theorem vmodel_li [IsDomain R] (s : R) (hs : (2 : R) + s ≠ 0) :
    LinearIndependent R (powFam (Vmodel s)) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  simp only [Fin.sum_univ_three, powFam, pow_two] at hg
  have e00 : (g 0 • (1 : Module.End R (Fin 3 → R)) + g 1 • Vmodel s +
      g 2 • (Vmodel s * Vmodel s)) (basis3 0) 0 = 0 := by rw [hg]; rfl
  have e11 : (g 0 • (1 : Module.End R (Fin 3 → R)) + g 1 • Vmodel s +
      g 2 • (Vmodel s * Vmodel s)) (basis3 1) 1 = 0 := by rw [hg]; rfl
  have e21 : (g 0 • (1 : Module.End R (Fin 3 → R)) + g 1 • Vmodel s +
      g 2 • (Vmodel s * Vmodel s)) (basis3 1) 2 = 0 := by rw [hg]; rfl
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply,
    Module.End.mul_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Vmodel, basis3,
    LinearMap.coe_mk, AddHom.coe_mk] at e00 e11 e21
  have hc : g 2 * (2 + s) = 0 := by linear_combination e00 - e11 - e21
  have h2 : g 2 = 0 := (mul_eq_zero.mp hc).resolve_right hs
  have h0 : g 0 = 0 := by rw [h2] at e11; linear_combination e11
  have h1 : g 1 = 0 := by rw [h2] at e21; linear_combination e21
  intro i; fin_cases i <;> assumption

/-- Linear independence of `1, V, V²` from a representation in which `V` maps to the model:
the pullback of a linearly independent family along an algebra map. -/
theorem li_of_rep {A : Type*} [Ring A] [Algebra R A] [IsDomain R] {V : A} (s : R)
    (hs : (2 : R) + s ≠ 0)
    (φ : A →ₐ[R] Module.End R (Fin 3 → R)) (hφ : φ V = Vmodel s) :
    LinearIndependent R (powFam V) := by
  have h := vmodel_li s hs
  refine LinearIndependent.of_comp φ.toLinearMap ?_
  have hcomp : φ.toLinearMap ∘ powFam V = powFam (Vmodel s) := by
    ext i : 1
    fin_cases i <;> simp [powFam, hφ]
  rw [hcomp]
  exact h

end QOU.TwoPhotonExponent
