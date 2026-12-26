import BraidKnotOctonion.BMWPositivity
import Mathlib.Algebra.Star.Basic
import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.QuadraticForm.Basic
import Mathlib.RingTheory.Finiteness.Basic

/-!
# Dual families for the trace on a rational representation closed under adjoints

Let `ρ : F → End E` be a representation of a `ℚ`-algebra with involution on a space with an
orthonormal basis, such that `ρ(x*)` is the adjoint of `ρ(x)`. The trace form `tr(ρ(x*) ρ(y))` is
positive definite on the image of `ρ`. So there are `w_i`, `w'_i` in `F` with
`tr(ρ(w'_i w_j)) = δ_{ij}` such that the `ρ(w_i)` and the `ρ(w'_i)` span the image, and `Σ_i ρ(w_i) ρ(w'_i)` is
invertible (`exists_dual_family`).

This is the rational form of `KohnoBCDDualBasis`: no square roots are taken, and the family is
orthogonal instead of orthonormal.
-/

namespace QOU.KohnoBCD.TraceDual

open LinearMap (BilinForm)

variable {E X F : Type*} [AddCommGroup E] [Module ℚ E] [Fintype X] [Ring F] [Algebra ℚ F]
  [StarRing F]

/-- `tr a = Σ_i (a b_i)_i`. -/
noncomputable def tr {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (b : Module.Basis X R M) : Module.End R M →ₗ[R] R :=
  ∑ i, b.coord i ∘ₗ LinearMap.applyₗ (b i)

lemma tr_apply {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (b : Module.Basis X R M) (a : Module.End R M) : tr b a = ∑ i, b.repr (a (b i)) i := by
  simp only [tr, LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.applyₗ_apply_apply,
    Module.Basis.coord_apply]

variable [DecidableEq X] (b : Module.Basis X ℚ E) (B : BilinForm ℚ E)
  (hb : ∀ i j, B (b i) (b j) = if i = j then 1 else 0)

include hb in
lemma form_basis (u : E) (i : X) : B u (b i) = b.repr u i := by
  conv_lhs => rw [← b.sum_repr u]
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, hb, smul_eq_mul, mul_ite,
    mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]

include hb in
lemma form_eq (u v : E) : B u v = ∑ i, b.repr u i * b.repr v i := by
  conv_lhs => rw [← b.sum_repr v]
  simp only [map_sum, map_smul, form_basis b B hb, smul_eq_mul]
  exact Finset.sum_congr rfl fun i _ => mul_comm _ _

include hb in
lemma eq_zero_of_form {u : E} (h : B u u = 0) : u = 0 := by
  rw [form_eq b B hb, Finset.sum_eq_zero_iff_of_nonneg fun i _ => mul_self_nonneg _] at h
  exact b.repr.map_eq_zero_iff.mp (Finsupp.ext fun i => mul_self_eq_zero.mp (h i (Finset.mem_univ i)))

include hb in
lemma form_nonneg (u : E) : 0 ≤ B u u := by
  rw [form_eq b B hb]; exact Finset.sum_nonneg fun i _ => mul_self_nonneg _

variable (ρ : F →ₐ[ℚ] Module.End ℚ E) (hρ : ∀ x, Adj B (ρ x) (ρ (star x)))

include hb hρ in
lemma tr_star_mul (x y : F) : tr b (ρ (star x * y)) = ∑ i, B (ρ y (b i)) (ρ x (b i)) := by
  rw [tr_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h := hρ (star x) (ρ y (b i)) (b i)
  rw [star_star] at h
  rw [← form_basis b B hb, map_mul, Module.End.mul_apply, h]

include hb hρ in
/-- **Dual families for the trace.** -/
theorem exists_dual_family : ∃ (n : ℕ) (w w' : Fin n → F),
    (∀ i j, tr b (ρ (w' i * w j)) = if i = j then 1 else 0) ∧
    (∀ x, ρ x ∈ Submodule.span ℚ (Set.range fun i => ρ (w i))) ∧
    (∀ x, ρ x ∈ Submodule.span ℚ (Set.range fun i => ρ (w' i))) ∧
    IsUnit (∑ i, ρ (w i) * ρ (w' i)) := by
  haveI : FiniteDimensional ℚ E := Module.Finite.of_basis b
  have hsymm (u v : E) : B u v = B v u := by
    rw [form_eq b B hb, form_eq b B hb]; exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  let R : Submodule ℚ (Module.End ℚ E) := LinearMap.range ρ.toLinearMap
  let G : BilinForm ℚ R := LinearMap.mk₂ ℚ (fun x y => ∑ i, B (x.1 (b i)) (y.1 (b i)))
    (fun x y z => by
      simp only [Submodule.coe_add, LinearMap.add_apply, map_add, Finset.sum_add_distrib])
    (fun c x y => by
      simp only [Submodule.coe_smul, LinearMap.smul_apply, map_smul, smul_eq_mul, Finset.mul_sum])
    (fun x y z => by
      simp only [Submodule.coe_add, LinearMap.add_apply, map_add, Finset.sum_add_distrib])
    (fun c x y => by
      simp only [Submodule.coe_smul, LinearMap.smul_apply, map_smul, smul_eq_mul, Finset.mul_sum])
  have hG (x y : R) : G x y = ∑ i, B (x.1 (b i)) (y.1 (b i)) := rfl
  have hGs : LinearMap.IsSymm G := ⟨fun x y => by
    rw [RingHom.id_apply, hG, hG]; exact Finset.sum_congr rfl fun i _ => hsymm _ _⟩
  have hG0 {x : R} (h : G x x = 0) : x = 0 := by
    rw [hG, Finset.sum_eq_zero_iff_of_nonneg fun i _ => form_nonneg b B hb _] at h
    exact Subtype.ext (b.ext fun i => eq_zero_of_form b B hb (h i (Finset.mem_univ i)))
  haveI : Invertible (2 : ℚ) := invertibleOfNonzero two_ne_zero
  obtain ⟨v, hv⟩ := G.exists_orthogonal_basis hGs
  choose w hw using fun i => (v i).2
  have hw (i) : ρ (w i) = (v i).1 := hw i
  have hn (i) : G (v i) (v i) ≠ 0 := fun h => v.ne_zero i (hG0 h)
  have hc : ∀ x, ρ x ∈ Submodule.span ℚ (Set.range fun i => ρ (w i)) := fun x => by
    have h := congrArg Subtype.val (v.sum_repr ⟨ρ x, x, rfl⟩)
    rw [Submodule.coe_sum] at h
    change _ = ρ x at h
    rw [← h]
    exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, hw i⟩)
  refine ⟨_, w, fun i => (G (v i) (v i))⁻¹ • star (w i), fun i j => ?_, hc, fun x => ?_, ?_⟩
  · rw [smul_mul_assoc, map_smul, map_smul, tr_star_mul b B hb ρ hρ, hw, hw, smul_eq_mul]
    change _ * G (v j) (v i) = _
    split_ifs with h
    · rw [h, inv_mul_cancel₀ (hn j)]
    · rw [show G (v j) (v i) = 0 from hv (Ne.symm h), mul_zero]
  · obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun ℚ).mp (hc (star x))
    have hx : ρ x = ∑ i, (a i * G (v i) (v i)) • ρ ((G (v i) (v i))⁻¹ • star (w i)) := by
      refine LinearMap.ext fun u => sub_eq_zero.mp (eq_zero_of_form b B hb ?_)
      have key (y : E) : B (ρ x u) y =
          B ((∑ i, (a i * G (v i) (v i)) • ρ ((G (v i) (v i))⁻¹ • star (w i))) u) y := by
        rw [hρ, ← ha]
        simp only [LinearMap.sum_apply, map_sum, LinearMap.smul_apply, map_smul, smul_smul]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [mul_assoc, mul_inv_cancel₀ (hn i), mul_one, hρ, star_star]
      rw [LinearMap.map_sub₂, key, sub_self]
    rw [hx]
    exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  · set C := ∑ i, ρ (w i) * ρ ((G (v i) (v i))⁻¹ • star (w i))
    have key (u : E) : B (C u) u =
        ∑ i, (G (v i) (v i))⁻¹ * B (ρ (star (w i)) u) (ρ (star (w i)) u) := by
      simp only [C, LinearMap.sum_apply, map_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Module.End.mul_apply, hρ, map_smul, LinearMap.smul_apply, map_smul, LinearMap.smul_apply,
        smul_eq_mul]
    have hp (i) : 0 < (G (v i) (v i))⁻¹ := inv_pos.mpr (lt_of_le_of_ne
      (by rw [hG]; exact Finset.sum_nonneg fun _ _ => form_nonneg b B hb _) (hn i).symm)
    have hinj : Function.Injective C := (injective_iff_map_eq_zero C).mpr fun u hu => by
      have h0 := key u
      rw [hu, map_zero, LinearMap.zero_apply, eq_comm, Finset.sum_eq_zero_iff_of_nonneg
        fun i _ => mul_nonneg (hp i).le (form_nonneg b B hb _)] at h0
      have h1 (i) : ρ (star (w i)) u = 0 := eq_zero_of_form b B hb
        ((mul_eq_zero.mp (h0 i (Finset.mem_univ i))).resolve_left (hp i).ne')
      have h2 : ∀ a ∈ Submodule.span ℚ (Set.range fun i => ρ (w i)), B (a u) u = 0 := by
        intro a ha
        refine Submodule.span_induction (p := fun a _ => B (a u) u = 0) ?_ (by simp)
          (fun a a' _ _ h h' => by simp [h, h']) (fun c a _ h => by simp [h]) ha
        rintro _ ⟨i, rfl⟩
        change B (ρ (w i) u) u = 0
        rw [hρ, h1, map_zero]
      exact eq_zero_of_form b B hb (by simpa using h2 1 (map_one ρ ▸ hc 1))
    exact LinearMap.isUnit_iff_ker_eq_bot _ |>.mpr (LinearMap.ker_eq_bot.mpr hinj)

end QOU.KohnoBCD.TraceDual
