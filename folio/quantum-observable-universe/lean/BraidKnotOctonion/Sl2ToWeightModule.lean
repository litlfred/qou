import MathlibExt.Sl2WeightDecomposition
import BraidKnotOctonion.SymPowerModel

/-!
# A finite-dimensional `𝔰𝔩₂`-module is a weight module

`toQWt ρ` is the weight module (`QWt` at `q = 1`) with the operators `e, f` of a finite-dimensional `𝔰𝔩₂`-module `ρ`
over a field of characteristic zero, and with the projections to the eigenspaces of `h`. No hypothesis on the weights
is needed: `h` is diagonalisable with integer eigenvalues (`Sl2Mod.Rep.iSup_weight_eq_top`).

* `weightProj ρ μ`: the projection to the weight space `h = μ`;
* `ext_weight`: two operators that agree on the weight vectors are equal;
* **`toQWt`**, with `toQWt_E`, `toQWt_F`, `toQWt_P`.

-- Ref: [kassel1995] Ch. V.4.
-/

set_option autoImplicit false

namespace Sl2Mod.Rep

open QuantumWeight QOU.SchurWeyl.SymPowerModel

variable {K : Type*} [Field K] [CharZero K] {W : Type*} [AddCommGroup W] [Module K W] [FiniteDimensional K W]
  (ρ : Rep K W)

/-- The weight space `h = μ`. -/
abbrev wspace (μ : ℤ) : Submodule K W := Module.End.eigenspace ρ.h (μ : K)

theorem isInternal : DirectSum.IsInternal ρ.wspace :=
  DirectSum.isInternal_submodule_of_iSupIndep_of_iSup_eq_top
    (ρ.h.eigenspaces_iSupIndep.comp Int.cast_injective) ρ.iSup_weight_eq_top

omit [CharZero K] [FiniteDimensional K W] in
theorem mem_wspace {x : W} {μ : ℤ} : x ∈ ρ.wspace μ ↔ ρ.h x = (μ : K) • x := Module.End.mem_eigenspace_iff

/-- **The projection to the weight space `h = μ`.** -/
noncomputable def weightProj (μ : ℤ) : Module.End K W :=
  (ρ.wspace μ).subtype ∘ₗ DirectSum.component K ℤ (fun μ => ρ.wspace μ) μ ∘ₗ
    (LinearEquiv.ofBijective (DirectSum.coeLinearMap ρ.wspace) ρ.isInternal).symm.toLinearMap

theorem weightProj_mem (μ : ℤ) (x : W) : ρ.h (ρ.weightProj μ x) = (μ : K) • ρ.weightProj μ x :=
  ρ.mem_wspace.1 (Subtype.property _)

theorem weightProj_apply {x : W} {ν : ℤ} (hx : ρ.h x = (ν : K) • x) (μ : ℤ) :
    ρ.weightProj μ x = if ν = μ then x else 0 := by
  have h : (LinearEquiv.ofBijective (DirectSum.coeLinearMap ρ.wspace) ρ.isInternal).symm x =
      DirectSum.lof K ℤ (fun μ => ρ.wspace μ) ν ⟨x, ρ.mem_wspace.2 hx⟩ := by
    rw [LinearEquiv.symm_apply_eq]
    exact (DirectSum.coeLinearMap_of ρ.wspace ν ⟨x, ρ.mem_wspace.2 hx⟩).symm
  change ((DirectSum.component K ℤ (fun μ => ρ.wspace μ) μ
    ((LinearEquiv.ofBijective (DirectSum.coeLinearMap ρ.wspace) ρ.isInternal).symm x) : ρ.wspace μ) : W) = _
  rw [h]
  by_cases hν : ν = μ
  · subst hν
    rw [if_pos rfl, DirectSum.component.lof_self]
  · rw [if_neg hν, DirectSum.component.of, dif_neg hν]; rfl

theorem ext_weight {V : Type*} [AddCommGroup V] [Module K V] {X Y : W →ₗ[K] V}
    (h : ∀ (ν : ℤ) x, ρ.h x = (ν : K) • x → X x = Y x) : X = Y := LinearMap.ext fun x => by
  have hx : x ∈ ⨆ μ : ℤ, Module.End.eigenspace ρ.h (μ : K) := ρ.iSup_weight_eq_top ▸ Submodule.mem_top
  refine Submodule.iSup_induction (fun μ : ℤ => Module.End.eigenspace ρ.h (μ : K)) (motive := fun x => X x = Y x) hx
    (fun ν x hx => h ν x (ρ.mem_wspace.1 hx)) ((map_zero X).trans (map_zero Y).symm) fun x y hx hy => by
    change X (x + y) = Y (x + y)
    rw [map_add, map_add]; exact congrArg₂ _ hx hy

/-- The integer eigenvalues of `h`. -/
theorem finite_weights : {μ : ℤ | ρ.wspace μ ≠ ⊥}.Finite :=
  Set.Finite.of_finite_image (f := ((↑) : ℤ → K)) (ρ.h.finite_hasEigenvalue.subset (by rintro _ ⟨μ, h, rfl⟩; exact h))
    Int.cast_injective.injOn

theorem fun_eq (μ : Fin 1 → ℤ) : μ = fun _ => μ 0 := funext fun i => by rw [Subsingleton.elim i 0]

theorem fun_eq_iff {μ ν : Fin 1 → ℤ} : μ = ν ↔ μ 0 = ν 0 :=
  ⟨fun h => congrFun h 0, fun h => by rw [fun_eq μ, fun_eq ν, h]⟩

/-- **The weight module of a finite-dimensional `𝔰𝔩₂`-module.** -/
noncomputable def toQWt : QWt (1 : Kˣ) a1 (fun _ => 1) (Module.End K W) where
  E _ := ρ.e
  F _ := ρ.f
  S := ρ.finite_weights.toFinset.image fun μ _ => μ
  P μ := ρ.weightProj (μ 0)
  P_mul μ ν := ρ.ext_weight fun a x hx => by
    rw [Module.End.mul_apply, ρ.weightProj_apply hx]
    by_cases h : μ = ν
    · subst h
      rw [if_pos rfl, ρ.weightProj_apply hx]
      split_ifs with h1
      · rw [ρ.weightProj_apply hx, if_pos h1]
      · rw [map_zero]
    · rw [if_neg h, LinearMap.zero_apply]
      split_ifs with h1
      · rw [ρ.weightProj_apply hx, if_neg fun h2 => h (fun_eq_iff.2 (h2.symm.trans h1))]
      · rw [map_zero]
  P_sum := ρ.ext_weight fun a x hx => by
    rw [Finset.sum_image fun μ _ ν _ h => congrFun h 0, LinearMap.sum_apply, Module.End.one_apply]
    simp only [ρ.weightProj_apply hx]
    rw [Finset.sum_ite_eq]
    split_ifs with h
    · rfl
    · have h1 : ρ.wspace a = ⊥ := by simpa using h
      exact ((Submodule.mem_bot K).1 (h1 ▸ ρ.mem_wspace.2 hx)).symm
  E_P _ μ := ρ.ext_weight fun a x hx => by
    have he : ρ.h (ρ.e x) = ((a + 2 : ℤ) : K) • ρ.e x := by rw [ρ.e_weight hx]; push_cast; rfl
    rw [Module.End.mul_apply, Module.End.mul_apply, ρ.weightProj_apply hx, ρ.weightProj_apply he]
    change ρ.e _ = if a + 2 = μ 0 + 2 then _ else _
    by_cases h : a = μ 0
    · rw [if_pos h, if_pos (by rw [h])]
    · rw [if_neg h, if_neg (by omega), map_zero]
  F_P _ μ := ρ.ext_weight fun a x hx => by
    have hf : ρ.h (ρ.f x) = ((a - 2 : ℤ) : K) • ρ.f x := by rw [ρ.f_weight hx]; push_cast; rfl
    rw [Module.End.mul_apply, Module.End.mul_apply, ρ.weightProj_apply hx, ρ.weightProj_apply hf]
    change ρ.f _ = if a - 2 = μ 0 - 2 then _ else _
    by_cases h : a = μ 0
    · rw [if_pos h, if_pos (by rw [h])]
    · rw [if_neg h, if_neg (by omega), map_zero]
  EF i j μ := ρ.ext_weight fun a x hx => by
    rw [if_pos (Subsingleton.elim i j), one_pow, qIntZ_one, Subsingleton.elim i 0, ρ.ef, Module.End.mul_apply,
      LinearMap.smul_apply, ρ.weightProj_apply hx]
    split_ifs with h
    · rw [hx, h]
    · rw [map_zero, smul_zero]
  serre_E i j h := absurd (Subsingleton.elim i j) h
  serre_F i j h := absurd (Subsingleton.elim i j) h

@[simp] theorem toQWt_E : ρ.toQWt.E 0 = ρ.e := rfl

@[simp] theorem toQWt_F : ρ.toQWt.F 0 = ρ.f := rfl

theorem toQWt_P (μ : Fin 1 → ℤ) : ρ.toQWt.P μ = ρ.weightProj (μ 0) := rfl

end Sl2Mod.Rep
