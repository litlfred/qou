import Mathlib.LinearAlgebra.TensorProduct.Basis
import MathlibExt.QuantumSL2.NaturalEnd

/-!
# Linear maps that commute with a coaction of quantum `SL₂`

Let `V` be free with a finite basis `b` and let `H` be an algebra with elements `T i j`. The map `coact b T` sends `b j` to
`∑ i, b i ⊗ T i j`. A linear map `f` commutes with it if and only if its coefficients satisfy linear equations over `H`
(`commutes_coact_iff`). For `V` with two basis vectors the file defines `braidingEnd b q` and `cupCapEnd b q` on `V ⊗ V` by
their values on the basis, and translates the coefficient statements of `SquareEnd` and `NaturalEnd` to them.
-/

set_option autoImplicit false

open TensorProduct

namespace MathlibExt.QuantumSL2

section Coaction

variable {ι R V H : Type*} [Fintype ι] [CommRing R] [AddCommGroup V] [Module R V] [Ring H] [Algebra R H]

/-- The map `b j ↦ ∑ i, b i ⊗ T i j`. -/
noncomputable def coact (b : Module.Basis ι R V) (T : ι → ι → H) : V →ₗ[R] V ⊗[R] H :=
  b.constr R fun j => ∑ i, b i ⊗ₜ[R] T i j

@[simp] theorem coact_basis (b : Module.Basis ι R V) (T : ι → ι → H) (j : ι) :
    coact b T (b j) = ∑ i, b i ⊗ₜ[R] T i j := b.constr_basis R _ j

/-- The map `b k ⊗ b l ↦ ∑ i j, b i ⊗ b j ⊗ T i k * T j l`. -/
noncomputable def coact₂ (b : Module.Basis ι R V) (T : ι → ι → H) : V ⊗[R] V →ₗ[R] (V ⊗[R] V) ⊗[R] H :=
  coact (b.tensorProduct b) fun x y => T x.1 y.1 * T x.2 y.2

/-- `f` commutes with `coact b T` if and only if its coefficients `f i j` satisfy `∑ m, f m j • T i m = ∑ m, f i m • T m j`. -/
theorem commutes_coact_iff [DecidableEq ι] (b : Module.Basis ι R V) (T : ι → ι → H) (f : Module.End R V) :
    coact b T ∘ₗ f = f.rTensor H ∘ₗ coact b T ↔
      ∀ i j, ∑ m, b.repr (f (b j)) m • T i m = ∑ m, b.repr (f (b m)) i • T m j := by
  have h1 : ∀ i j, TensorProduct.equivFinsuppOfBasisLeft b (coact b T (f (b j))) i =
      ∑ m, b.repr (f (b j)) m • T i m := fun i j => by
    conv_lhs => rw [← b.sum_repr (f (b j))]
    simp only [map_sum, map_smul, coact_basis, Finsupp.finset_sum_apply, Finsupp.smul_apply,
      TensorProduct.equivFinsuppOfBasisLeft_apply_tmul_apply, Module.Basis.repr_self, Finsupp.single_apply, ite_smul,
      one_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  have h2 : ∀ i j, TensorProduct.equivFinsuppOfBasisLeft b (f.rTensor H (coact b T (b j))) i =
      ∑ m, b.repr (f (b m)) i • T m j := fun i j => by
    simp [map_sum, Finsupp.finset_sum_apply]
  constructor
  · intro h i j
    rw [← h1, ← h2]
    exact congrArg (fun t => TensorProduct.equivFinsuppOfBasisLeft b t i) (LinearMap.congr_fun h (b j))
  · intro h
    refine b.ext fun j => (TensorProduct.equivFinsuppOfBasisLeft b).injective (Finsupp.ext fun i => ?_)
    exact (h1 i j).trans ((h i j).trans (h2 i j).symm)

end Coaction

variable {R V H : Type*} [CommRing R] [AddCommGroup V] [Module R V] [Ring H] [Algebra R H]
  (b : Module.Basis (Fin 2) R V)

/-- The coefficients of a linear endomorphism of `V ⊗ V` in the basis `b i ⊗ b j`. -/
noncomputable def endCoeff (g : Module.End R (V ⊗[R] V)) : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R :=
  fun x y => (b.tensorProduct b).repr (g (b y.1 ⊗ₜ[R] b y.2)) x

theorem endCoeff_injective : Function.Injective (endCoeff b) := fun _ _ h =>
  (b.tensorProduct b).ext fun y => (b.tensorProduct b).repr.injective
    (Finsupp.ext fun x => by rw [Module.Basis.tensorProduct_apply]; exact congrFun (congrFun h x) y)

theorem endCoeff_one : endCoeff b 1 = idEntry := by
  funext x y
  rw [endCoeff, ← Module.Basis.tensorProduct_apply]
  simp [idEntry, Finsupp.single_apply, eq_comm]

theorem endCoeff_add (f g : Module.End R (V ⊗[R] V)) : endCoeff b (f + g) = endCoeff b f + endCoeff b g := by
  funext x y; simp [endCoeff]

theorem endCoeff_smul (r : R) (f : Module.End R (V ⊗[R] V)) : endCoeff b (r • f) = r • endCoeff b f := by
  funext x y; simp [endCoeff]

/-- The vector `b₀ ⊗ b₁ - q b₁ ⊗ b₀`. -/
noncomputable def cup (q : R) : V ⊗[R] V := b 0 ⊗ₜ[R] b 1 - q • b 1 ⊗ₜ[R] b 0

/-- The map that sends `b₀ ⊗ b₁` to `cup b q`, `b₁ ⊗ b₀` to `-q • cup b q`, and `b₀ ⊗ b₀` and `b₁ ⊗ b₁` to `0`. -/
noncomputable def cupCapEnd (q : R) : Module.End R (V ⊗[R] V) :=
  (b.tensorProduct b).constr R fun y => ![![0, cup b q], ![-q • cup b q, 0]] y.1 y.2

/-- The map `bᵢ ⊗ bᵢ ↦ q bᵢ ⊗ bᵢ`, `b₀ ⊗ b₁ ↦ b₁ ⊗ b₀`, `b₁ ⊗ b₀ ↦ b₀ ⊗ b₁ + (q - q⁻¹) b₁ ⊗ b₀`. -/
noncomputable def braidingEnd (q : Rˣ) : Module.End R (V ⊗[R] V) :=
  (b.tensorProduct b).constr R fun y =>
    ![![(q : R) • b 0 ⊗ₜ[R] b 0, b 1 ⊗ₜ[R] b 0],
      ![b 0 ⊗ₜ[R] b 1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • b 1 ⊗ₜ[R] b 0, (q : R) • b 1 ⊗ₜ[R] b 1]] y.1 y.2

theorem endCoeff_constr (g : Fin 2 × Fin 2 → V ⊗[R] V) (x y : Fin 2 × Fin 2) :
    endCoeff b ((b.tensorProduct b).constr R g) x y = (b.tensorProduct b).repr (g y) x := by
  rw [endCoeff, ← Module.Basis.tensorProduct_apply, Module.Basis.constr_basis]

theorem endCoeff_cupCapEnd (q : Rˣ) : endCoeff b (cupCapEnd b (q : R)) = cupCap q := by
  funext ⟨i, j⟩ ⟨k, l⟩
  rw [cupCapEnd, endCoeff_constr]
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [cup, cupCap, vol, Module.Basis.tensorProduct_repr_tmul_apply]

theorem endCoeff_braidingEnd (q : Rˣ) : endCoeff b (braidingEnd b q) = braiding q := by
  funext ⟨i, j⟩ ⟨k, l⟩
  rw [braidingEnd, endCoeff_constr, braiding_apply]
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [Module.Basis.tensorProduct_repr_tmul_apply]

/-- A linear map on `V ⊗ V` is `s • 1 + t • cupCapEnd b q` if and only if its coefficients are. -/
theorem eq_smul_one_add_iff {q : Rˣ} {f : Module.End R (V ⊗[R] V)} {s t : R} :
    f = s • 1 + t • cupCapEnd b (q : R) ↔ endCoeff b f = s • idEntry + t • cupCap q := by
  rw [← (endCoeff_injective b).eq_iff, endCoeff_add, endCoeff_smul, endCoeff_smul, endCoeff_one, endCoeff_cupCapEnd]

/-- A linear map on `V ⊗ V` commutes with the coaction if and only if its coefficients satisfy `IsEnd₂`. -/
theorem commutes_coact₂_iff (T : Fin 2 → Fin 2 → H) (f : Module.End R (V ⊗[R] V)) :
    coact₂ b T ∘ₗ f = f.rTensor H ∘ₗ coact₂ b T ↔ IsEnd₂ T (endCoeff b f) := by
  rw [coact₂, commutes_coact_iff]
  simp only [Fintype.sum_prod_type, Prod.forall, Module.Basis.tensorProduct_apply]
  rfl

/-- If every linear map that commutes with the coaction on `V` is a scalar, so is every solution of `IsEnd`. -/
theorem scalar_of_isEnd {T : Fin 2 → Fin 2 → H}
    (hV : ∀ f : Module.End R V, coact b T ∘ₗ f = f.rTensor H ∘ₗ coact b T → ∃ r : R, f = r • 1)
    (c : Fin 2 → Fin 2 → R) (hc : IsEnd T c) : ∃ r : R, ∀ i j, c i j = if i = j then r else 0 := by
  have h : ∀ i j, b.repr (b.constr R (fun j => ∑ i, c i j • b i) (b j)) i = c i j := fun i j => by
    rw [Module.Basis.constr_basis]
    fin_cases i <;> simp
  obtain ⟨r, hr⟩ := hV (b.constr R fun j => ∑ i, c i j • b i)
    ((commutes_coact_iff b T _).2 fun i j => by simpa only [h] using hc i j)
  refine ⟨r, fun i j => ?_⟩
  rw [← h, hr]
  simp [Finsupp.single_apply, eq_comm]

end MathlibExt.QuantumSL2
