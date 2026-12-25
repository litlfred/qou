import BraidKnotOctonion.MatrixDegrees
import BraidKnotOctonion.RowsBaseChange
import BraidKnotOctonion.MatrixForm

/-!
# Weight projections and the degrees of the columns

The weight of a monomial in the entries of a matrix is a function of the degrees of its columns.

* `commute_dgT_all`: an operator that commutes with the degree at every factor commutes with every function of the degrees.
* `colL_colDeg`: columns as tensor factors carry a function of the column degrees to the function of the degrees at the factors.
* `rows_wtP_comm`: the weight projections of `rows ν` commute with the diagonal operators `x_aa`.
* `mapEnd_wtE`: the weight projections of `rows ν` have integer matrices, the same over every ring.
* `form_wtP`: the weight projections are self-adjoint for the form with the monomials as orthogonal basis.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QuantumWeight QuantumWeight.QWt QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteEmbedding
  QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.PolyR QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.PolyBraid QOU.SchurWeyl.CasimirSites

variable {R : Type*} [CommRing R] {m n N D : ℕ}

theorem degs_le (mon : Num n N D) (w : Fin (m + 1) → Fin D) (a : Fin (m + 1)) : degs mon w a ≤ N := (mon (w a)).2

/-- An operator that commutes with the functions of each degree commutes with every function of all degrees. -/
theorem commute_dgT_all (mon : Num n N D) {X : Module.End R (Tensor R D (m + 1))} (h : ∀ a g, Commute X (degS mon a g)) (g : (Fin (m + 1) → ℕ) → R) :
    Commute X (dgT mon g) := by
  have h1 : dgT mon g = ∑ e : Fin (m + 1) → Fin (N + 1), g (fun a => e a) • (dgT mon fun d => ∏ a, if d a = e a then (1 : R) else 0) := by
    refine LinearMap.ext fun ψ => funext fun w => ?_
    rw [LinearMap.sum_apply, Finset.sum_apply, dgT_apply]
    let e₀ : Fin (m + 1) → Fin (N + 1) := fun a => ⟨degs mon w a, Nat.lt_succ_of_le (degs_le mon w a)⟩
    rw [Finset.sum_eq_single e₀ (fun e _ he => ?_) fun h => absurd (Finset.mem_univ _) h]
    · change _ = g (degs mon w) * ((∏ a, if degs mon w a = degs mon w a then (1 : R) else 0) * ψ w)
      rw [Finset.prod_eq_one fun a _ => if_pos rfl, one_mul]
    · obtain ⟨a, ha⟩ := Function.ne_iff.1 he
      change g _ * ((∏ a, if degs mon w a = e a then (1 : R) else 0) * ψ w) = 0
      rw [Finset.prod_eq_zero (Finset.mem_univ a) (if_neg fun h => ha (Fin.ext h.symm)), zero_mul, mul_zero]
  rw [h1]
  exact Commute.sum_right _ _ _ fun e _ => (commute_dgT mon h fun a d => if d = e a then (1 : R) else 0).smul_right _

/-- Functions of the column degrees, on polynomials and on tensors. -/
theorem colL_colDeg (mon : Num n N D) (g : (Fin (m + 1) → ℕ) → R) :
    colL R m mon ∘ₗ mop id (fun M => g (cdeg M)) = dgT mon g ∘ₗ colL R m mon := ext_M fun M => funext fun w => by
  rw [LinearMap.comp_apply, LinearMap.comp_apply, mop_mon, map_smul, dgT_apply, Pi.smul_apply, smul_eq_mul, id]
  change _ * (Finsupp.single M (1 : R) : MFock R m n) (fun a => (mon (w a)).1) = _ * (Finsupp.single M (1 : R) : MFock R m n) (fun a => (mon (w a)).1)
  by_cases h : M = fun a => (mon (w a)).1
  · rw [h]; rfl
  · rw [Finsupp.single_eq_of_ne (Ne.symm h), mul_zero, mul_zero]

theorem wtP_mE_self (μ : Fin m → ℤ) (a : Fin (m + 1)) : Commute (wtP R m n μ) (mE R m n a a) := ext_M fun M => by
  rw [Module.End.mul_apply, Module.End.mul_apply, mE_self, map_smul, wtP_mon]
  split_ifs
  · rw [mE_self]
  · rw [smul_zero, map_zero]

/-- The weight projections of `rows ν` commute with the operators `x_aa`. -/
theorem rows_wtP_comm (ν : Fin (n + 1) → ℕ) (μ : Fin m → ℤ) (a : Fin (m + 1)) : Commute ((rowsClassical R m ν).P μ) (rE R m ν a a) :=
  LinearMap.ext fun f => Subtype.ext (LinearMap.congr_fun (wtP_mE_self (R := R) (n := n) μ a).eq f.1)

/-- The weight projections are self-adjoint. -/
theorem form_wtP (μ : Fin m → ℤ) (f g : MFock R m n) : form R m n (wtP R m n μ f) g = form R m n f (wtP R m n μ g) := by
  suffices h : form R m n ∘ₗ wtP R m n μ = (LinearMap.lcomp R R (wtP R m n μ)) ∘ₗ form R m n from LinearMap.congr_fun (LinearMap.congr_fun h f) g
  refine ext_M fun M => ext_M fun M' => ?_
  change form R m n (wtP R m n μ (Finsupp.single M 1)) (Finsupp.single M' 1) = form R m n (Finsupp.single M 1) (wtP R m n μ (Finsupp.single M' 1))
  rw [wtP_mon, wtP_mon]
  by_cases h : M = M'
  · subst h; split_ifs
    · rfl
    · rw [map_zero, map_zero]; rfl
  · have h0 : (Finsupp.single M' (1 : R) : MFock R m n) M = 0 := Finsupp.single_eq_of_ne h
    split_ifs <;> simp [form_mon, h0]

/-- The weight projection of `rows ν` in the basis of monomials. -/
noncomputable def wtE (A : Type*) [CommRing A] (m : ℕ) (ν : Fin (n + 1) → ℕ) (μ : Fin m → ℤ) : Module.End A (rowSet m ν → A) :=
  coordE A m ν ((rowsClassical A m ν).P μ)

/-- The weight projections, over two rings. -/
theorem mapEnd_wtE {B : Type*} [CommRing B] (φ : R →+* B) (ν : Fin (n + 1) → ℕ) (μ : Fin m → ℤ) :
    GenericSolution.mapEnd φ (wtE R m ν μ) = wtE B m ν μ := by
  rw [wtE, wtE, ← coordE_rowsMap]; exact congrArg _ (rowsMap_restrict (compat_wtP φ μ) (wtP_stable μ ν) (wtP_stable μ ν))

end QOU.SchurWeyl.MatrixFock
