import MathlibExt.DGBimodule.Macaulay
import Mathlib.RingTheory.Finiteness.Basic
import Mathlib.RingTheory.Finiteness.Bilinear
import Mathlib.RingTheory.Finiteness.Subalgebra

/-!
# Gelfand–Kirillov dimension and filtrations

* `length_mono`, `length_sup_le`, `length_sup_of_disjoint`, `length_add_le_of_exact`: lengths of submodules.
* `hasGKdim_iff`: the Gelfand–Kirillov dimension is the rate of the lengths of the steps of a suitable filtration.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.DGBimodule

universe u

section Length

variable {R : Type*} {M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

theorem length_mono {P Q : Submodule R M} (h : P ≤ Q) : Module.length R P ≤ Module.length R Q :=
  Module.length_le_of_injective (Submodule.inclusion h) (Submodule.inclusion_injective h)

theorem length_map_le {M' : Type*} [AddCommGroup M'] [Module R M'] (f : M →ₗ[R] M') (P : Submodule R M) :
    Module.length R (P.map f) ≤ Module.length R P :=
  Module.length_le_of_surjective (f.submoduleMap P) (f.submoduleMap_surjective P)

/-- The map `P × Q → P + Q`. -/
def addMap (P Q : Submodule R M) : (P × Q) →ₗ[R] (P ⊔ Q : Submodule R M) :=
  (Submodule.inclusion le_sup_left).coprod (Submodule.inclusion le_sup_right)

theorem addMap_apply (P Q : Submodule R M) (x : P × Q) : (addMap P Q x : M) = x.1 + x.2 := rfl

theorem length_sup_le (P Q : Submodule R M) :
    Module.length R (P ⊔ Q : Submodule R M) ≤ Module.length R P + Module.length R Q := by
  rw [← Module.length_prod]
  refine Module.length_le_of_surjective (addMap P Q) fun x => ?_
  obtain ⟨y, hy, z, hz, e⟩ := Submodule.mem_sup.1 x.2
  exact ⟨(⟨y, hy⟩, ⟨z, hz⟩), Subtype.ext e⟩

theorem le_length_sup {P Q : Submodule R M} (h : P ⊓ Q = ⊥) :
    Module.length R P + Module.length R Q ≤ Module.length R (P ⊔ Q : Submodule R M) := by
  rw [← Module.length_prod]
  refine Module.length_le_of_injective (addMap P Q) ((injective_iff_map_eq_zero _).2 fun x hx => ?_)
  have h1 : (x.1 : M) + x.2 = 0 := congrArg Subtype.val hx
  have h2 : (x.1 : M) ∈ P ⊓ Q := ⟨x.1.2, by rw [eq_neg_of_add_eq_zero_left h1]; exact neg_mem x.2.2⟩
  rw [h, Submodule.mem_bot] at h2
  rw [h2, zero_add] at h1
  exact Prod.ext (Subtype.ext h2) (Subtype.ext h1)

/-- For an injection `f` and a surjection `g` with `g f = 0`. -/
theorem length_add_le {N P : Type*} [AddCommGroup N] [Module R N] [AddCommGroup P] [Module R P] {f : N →ₗ[R] M}
    {g : M →ₗ[R] P} (hf : Function.Injective f) (hg : Function.Surjective g) (h : ∀ x, g (f x) = 0) :
    Module.length R N + Module.length R P ≤ Module.length R M := by
  rw [Module.length_eq_add_of_exact (LinearMap.ker g).subtype g (Submodule.subtype_injective _) hg
    (LinearMap.exact_subtype_ker_map g)]
  exact add_le_add_left (Module.length_le_of_injective (f.codRestrict _ fun x => LinearMap.mem_ker.2 (h x)) fun x y e => hf (congrArg Subtype.val e)) _

end Length

variable {R S M : Type u} [CommRing R] [Ring S] [Algebra R S] [AddCommGroup M] [Module R M] [Module S M]
  [IsScalarTower R S M]

theorem growth_mono {V : Submodule R S} (h1 : 1 ∈ V) (W : Submodule R M) : Monotone (growth V W) := fun _ _ h =>
  length_mono (Submodule.map₂_le_map₂_left (pow_le_pow_right' (Submodule.one_le.2 h1) h))

/-- **The Gelfand–Kirillov dimension of `M` is the rate of the lengths of the steps of a filtration `F`**, if all `V^n W` lie
in steps of `F` of index linear in `n`, and `F n ⊆ V^(n+1) W` for one pair `V`, `W`. -/
theorem hasGKdim_iff {F : ℕ → Submodule R M} (hF : Monotone F)
    (h : ∀ (V : Submodule R S) (W : Submodule R M), V.FG → W.FG → ∃ a b : ℕ, ∀ n, span₂ (V ^ n) W ≤ F (a * n + b))
    {V₀ : Submodule R S} {W₀ : Submodule R M} (h1 : 1 ∈ V₀) (hV : V₀.FG) (hW : W₀.FG)
    (h' : ∀ n, F n ≤ span₂ (V₀ ^ (n + 1)) W₀) (d : ℕ) :
    HasGKdim R S M d ↔ UpperRate (fun n => Module.length R (F n)) d ∧ LowerRate (fun n => Module.length R (F n)) d := by
  have up : ∀ (V : Submodule R S) (W : Submodule R M), V.FG → W.FG →
      ∃ A, 0 < A ∧ ∀ n, 1 ≤ n → growth V W n ≤ Module.length R (F (A * n)) := fun V W hV hW => by
    obtain ⟨a, b, hab⟩ := h V W hV hW
    refine ⟨a + b + 1, by omega, fun n hn => length_mono ((hab n).trans (hF ?_))⟩
    have := Nat.mul_le_mul_left b hn
    rw [add_mul, add_mul]
    omega
  have low : ∀ n, 1 ≤ n → Module.length R (F n) ≤ growth V₀ W₀ (2 * n) := fun n hn =>
    (length_mono (h' n)).trans (growth_mono h1 W₀ (by omega))
  refine ⟨fun ⟨hu, hl⟩ => ⟨?_, fun m => ?_⟩, fun ⟨hu, hl⟩ => ⟨fun V W _ hV hW => ?_, fun m => ?_⟩⟩
  · exact (hu V₀ W₀ h1 hV hW).of_le 0 1 2 (by omega) 1 fun n hn => by
      rw [pow_zero, Nat.cast_one, one_mul, one_mul]; exact low n hn
  · obtain ⟨V, W, -, hV, hW, hm⟩ := hl (2 * m)
    obtain ⟨A, hA, hle⟩ := up V W hV hW
    exact hm.of_le 0 1 A hA 1 fun n hn => by
      rw [pow_zero, Nat.cast_one, one_mul, one_mul]; exact hle n hn
  · obtain ⟨A, hA, hle⟩ := up V W hV hW
    exact hu.of_le 0 1 A hA 1 fun n hn => by
      rw [pow_zero, Nat.cast_one, one_mul, one_mul]; exact hle n hn
  · exact ⟨V₀, W₀, h1, hV, hW, (hl (2 * m)).of_le 0 1 2 (by omega) 1 fun n hn => by
      rw [pow_zero, Nat.cast_one, one_mul, one_mul]; exact low n hn⟩

end MathlibExt.DGBimodule
