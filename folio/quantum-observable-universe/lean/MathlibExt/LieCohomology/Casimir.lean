import Mathlib.LinearAlgebra.Alternating.Uncurry.Fin
import MathlibExt.LieCohomology.PairCount

/-!
# The Casimir operator and equivariant forms

Let `L` be a Lie algebra over a commutative ring `R`, with an invariant symmetric form `B`, a
subalgebra `K` and a submodule `P` with `[K, P] ⊆ P` and `[P, P] ⊆ K`. Let `e` and `y` be finite
families in `P` and `K` that are dual bases of `P` for `B` and of `K` for `-B` (`IsCasimirFamily`).
The Casimir operator of an `L`-module `W` is `C = ∑ e_b² - ∑ y_a²` (`casimir`).

A form `θ` on `P` with values in `W` is `K`-equivariant (`IsEquivariant`) if
`y θ(x₁, …, xₙ) = ∑ᵢ θ(x₁, …, [y, xᵢ], …, xₙ)` for `y ∈ K`. For such forms `formD` and `formDelta`
are the differential and the codifferential, and `d δ + δ d = -C`:
`IsCasimirFamily.formD_formDelta` (Kuga's lemma).

Reference: Y. Matsushima and S. Murakami, *On vector bundle valued harmonic forms and automorphic
forms on symmetric riemannian manifolds*, Ann. of Math. 78 (1963), 365–416.
-/

set_option autoImplicit false

namespace LieCohomology

open Finset Function

variable {R L W : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [AddCommGroup W] [Module R W]
variable [LieRingModule L W] [LieModule R L W] {α β : Type*} [Fintype α] [Fintype β]

/-- Dual bases of `P` for `B` and of `K` for `-B`, for an invariant symmetric form `B`. -/
structure IsCasimirFamily (B : LinearMap.BilinForm R L) (K : LieSubalgebra R L) (P : Submodule R L)
    (y : α → L) (e : β → L) : Prop where
  symm : ∀ u v, B u v = B v u
  invariant : ∀ u v w, B ⁅u, v⁆ w = B u ⁅v, w⁆
  lie_KP : ∀ u ∈ K, ∀ v ∈ P, ⁅u, v⁆ ∈ P
  lie_PP : ∀ u ∈ P, ∀ v ∈ P, ⁅u, v⁆ ∈ K
  mem_K : ∀ a, y a ∈ K
  mem_P : ∀ b, e b ∈ P
  sum_P : ∀ v ∈ P, ∑ b, B v (e b) • e b = v
  sum_K : ∀ u ∈ K, ∑ a, B u (y a) • y a = -u

variable (W) in
/-- The Casimir operator. -/
def casimir (y : α → L) (e : β → L) : Module.End R W :=
  ∑ b, LieModule.toEnd R L W (e b) ^ 2 - ∑ a, LieModule.toEnd R L W (y a) ^ 2

theorem casimir_apply (y : α → L) (e : β → L) (w : W) :
    casimir W (R := R) y e w = ∑ b, ⁅e b, ⁅e b, w⁆⁆ - ∑ a, ⁅y a, ⁅y a, w⁆⁆ := by
  simp only [casimir, LinearMap.sub_apply, LinearMap.sum_apply, pow_two, Module.End.mul_apply,
    LieModule.toEnd_apply_apply]

/-- `K`-equivariant forms on `P`. The brackets `[x, vᵢ]` are given as elements of `P`. -/
def IsEquivariant (K : LieSubalgebra R L) {P : Submodule R L} {n : ℕ}
    (θ : P [⋀^Fin n]→ₗ[R] W) : Prop :=
  ∀ x ∈ K, ∀ v u : Fin n → P, (∀ i, (u i : L) = ⁅x, (v i : L)⁆) →
    ⁅x, θ v⁆ = ∑ i, θ (update v i (u i))

variable {P : Submodule R L} {n : ℕ}

/-- The action of `P` on forms, on the values. -/
def valueLie (θ : P [⋀^Fin n]→ₗ[R] W) : P →ₗ[R] P [⋀^Fin n]→ₗ[R] W where
  toFun x := (LieModule.toEnd R L W x).compAlternatingMap θ
  map_add' x y := AlternatingMap.ext fun v => add_lie (x : L) y (θ v)
  map_smul' r x := AlternatingMap.ext fun v => smul_lie r (x : L) (θ v)

/-- `dθ(x₀, …, xₙ) = ∑ᵢ (-1)ⁱ xᵢ θ(x₀, …, x̂ᵢ, …, xₙ)`. -/
def formD (θ : P [⋀^Fin n]→ₗ[R] W) : P [⋀^Fin (n + 1)]→ₗ[R] W :=
  AlternatingMap.alternatizeUncurryFin (valueLie θ)

theorem formD_apply (θ : P [⋀^Fin n]→ₗ[R] W) (v : Fin (n + 1) → P) :
    formD θ v = ∑ i : Fin (n + 1), (-1 : ℤ) ^ (i : ℕ) • ⁅(v i : L), θ (i.removeNth v)⁆ :=
  AlternatingMap.alternatizeUncurryFin_apply _ v

/-- `δθ(x₂, …, xₙ) = -∑_b e_b θ(e_b, x₂, …, xₙ)`. -/
def formDelta (e : β → P) (θ : P [⋀^Fin (n + 1)]→ₗ[R] W) : P [⋀^Fin n]→ₗ[R] W :=
  -∑ b, (LieModule.toEnd R L W (e b : L)).compAlternatingMap (θ.curryLeft (e b))

theorem formDelta_apply (e : β → P) (θ : P [⋀^Fin (n + 1)]→ₗ[R] W) (v : Fin n → P) :
    formDelta e θ v = -∑ b, ⁅(e b : L), θ (Fin.cons (e b) v)⁆ := by
  have : ∀ (s : Finset β) (g : β → P [⋀^Fin n]→ₗ[R] W), (∑ b ∈ s, g b) v = ∑ b ∈ s, g b v :=
    fun s g => map_sum (⟨⟨fun f : P [⋀^Fin n]→ₗ[R] W => f v, rfl⟩, fun _ _ => rfl⟩ :
      (P [⋀^Fin n]→ₗ[R] W) →+ W) g s
  rw [formDelta, AlternatingMap.neg_apply, this]
  rfl

/-- Two families that are dual to each other in the sense that `∑ B(p, p'_b) p'_b = c p` and
`∑ B(p', p_a) p_a = c p'`, with `c² = 1`, have the same sum of squares. -/
theorem sum_lie_lie_eq_of_dual {γ δ : Type*} [Fintype γ] [Fintype δ] {B : LinearMap.BilinForm R L}
    (hB : ∀ u v, B u v = B v u) {p : γ → L} {p' : δ → L} {c : R} (hc : c * c = 1)
    (hp : ∀ a, ∑ b, B (p a) (p' b) • p' b = c • p a)
    (hp' : ∀ b, ∑ a, B (p' b) (p a) • p a = c • p' b) (w : W) :
    ∑ a, ⁅p a, ⁅p a, w⁆⁆ = ∑ b, ⁅p' b, ⁅p' b, w⁆⁆ := by
  have e₁ : ∀ a, ⁅p a, ⁅p a, w⁆⁆ = ∑ b, (c * B (p a) (p' b)) • ⁅p' b, ⁅p a, w⁆⁆ := fun a => by
    have := congrArg (fun x => c • ⁅x, ⁅p a, w⁆⁆) (hp a)
    simp only [sum_lie, smul_lie, smul_sum, smul_smul, hc, one_smul] at this
    exact this.symm
  have e₂ : ∀ b, ⁅p' b, ⁅p' b, w⁆⁆ = ∑ a, (c * B (p' b) (p a)) • ⁅p' b, ⁅p a, w⁆⁆ := fun b => by
    have := congrArg (fun x => c • ⁅p' b, ⁅x, w⁆⁆) (hp' b)
    simp only [sum_lie, smul_lie, lie_sum, lie_smul, smul_sum, smul_smul, hc, one_smul] at this
    exact this.symm
  rw [sum_congr rfl fun a _ => e₁ a, sum_congr rfl fun b _ => e₂ b, sum_comm]
  exact sum_congr rfl fun b _ => sum_congr rfl fun a _ => by rw [hB]

namespace IsCasimirFamily

variable {B : LinearMap.BilinForm R L} {K : LieSubalgebra R L} {y : α → L} {e : β → L}
  (h : IsCasimirFamily B K P y e)
include h

/-- The Casimir operator does not depend on the family. -/
theorem casimir_eq {α' β' : Type*} [Fintype α'] [Fintype β'] {y' : α' → L} {e' : β' → L}
    (h' : IsCasimirFamily B K P y' e') : casimir W (R := R) y e = casimir W y' e' := by
  refine LinearMap.ext fun w => ?_
  rw [casimir_apply, casimir_apply]
  refine congrArg₂ _ (sum_lie_lie_eq_of_dual h.symm (one_mul 1) ?_ ?_ w)
    (sum_lie_lie_eq_of_dual h.symm (c := -1) (by ring) ?_ ?_ w)
  · exact fun a => (h'.sum_P _ (h.mem_P a)).trans (one_smul ..).symm
  · exact fun b => (h.sum_P _ (h'.mem_P b)).trans (one_smul ..).symm
  · exact fun a => (h'.sum_K _ (h.mem_K a)).trans (neg_one_smul ..).symm
  · exact fun b => (h.sum_K _ (h'.mem_K b)).trans (neg_one_smul ..).symm

/-- The action of `∑ y_a²` on the values of an equivariant form. -/
theorem sum_lie_lie {θ : P [⋀^Fin n]→ₗ[R] W} (hθ : IsEquivariant K θ) (v : Fin n → P) :
    ∑ a, ⁅y a, ⁅y a, θ v⁆⁆ =
      ∑ b, ∑ i, ⁅⁅e b, (v i : L)⁆, θ (update v i ⟨e b, h.mem_P b⟩)⁆ := by
  have h₁ : ∀ a, ⁅y a, ⁅y a, θ v⁆⁆ = ∑ i, ∑ b,
      ⁅B (y a) ⁅(v i : L), e b⁆ • y a, θ (update v i ⟨e b, h.mem_P b⟩)⁆ := fun a => by
    rw [hθ (y a) (h.mem_K a) v (fun i => ⟨_, h.lie_KP _ (h.mem_K a) _ (v i).2⟩) fun _ => rfl,
      lie_sum]
    refine sum_congr rfl fun i _ => ?_
    have h₂ : (⟨⁅y a, (v i : L)⁆, h.lie_KP _ (h.mem_K a) _ (v i).2⟩ : P) =
        ∑ b, B (y a) ⁅(v i : L), e b⁆ • ⟨e b, h.mem_P b⟩ := Subtype.ext <| by
      rw [AddSubmonoidClass.coe_finset_sum]
      refine (h.sum_P _ (h.lie_KP _ (h.mem_K a) _ (v i).2)).symm.trans (sum_congr rfl fun b _ => ?_)
      rw [h.invariant]; rfl
    rw [h₂, AlternatingMap.map_update_sum, lie_sum]
    refine sum_congr rfl fun b _ => ?_
    rw [AlternatingMap.map_update_smul, lie_smul, smul_lie]
  simp only [h₁]
  rw [sum_comm, sum_congr rfl fun i _ => sum_comm, sum_comm]
  refine sum_congr rfl fun b _ => sum_congr rfl fun i _ => ?_
  rw [← sum_lie]
  congr 1
  have := h.sum_K _ (h.lie_PP _ (v i).2 _ (h.mem_P b))
  rw [lie_skew] at this
  rw [← this]
  exact sum_congr rfl fun a _ => by rw [h.symm]

/-- **Kuga's lemma**: `d δ + δ d = -C` on equivariant forms of positive degree. -/
theorem formD_formDelta {θ : P [⋀^Fin (n + 1)]→ₗ[R] W} (hθ : IsEquivariant K θ) :
    formD (formDelta (fun b => ⟨e b, h.mem_P b⟩) θ) + formDelta (fun b => ⟨e b, h.mem_P b⟩) (formD θ) =
      -(casimir W (R := R) y e).compAlternatingMap θ := by
  ext v
  let e' : β → P := fun b => ⟨e b, h.mem_P b⟩
  -- moving the first argument to position `i`
  have hm : ∀ b (i : Fin (n + 1)), (-1 : ℤ) ^ (i : ℕ) • θ (Fin.cons (e' b) (i.removeNth v)) =
      θ (update v i (e' b)) := fun b i => by
    rw [← Fin.insertNth_removeNth, AlternatingMap.map_insertNth]; rfl
  have h₁ : formD (formDelta e' θ) v =
      -∑ b, ∑ i, ⁅(v i : L), ⁅e b, θ (update v i (e' b))⁆⁆ := by
    rw [formD_apply, sum_comm, ← sum_neg_distrib]
    refine sum_congr rfl fun i _ => ?_
    rw [formDelta_apply, lie_neg, smul_neg, lie_sum, smul_sum]
    refine congrArg _ (sum_congr rfl fun b _ => ?_)
    rw [← hm, lie_zsmul, lie_zsmul]
  have h₂ : formDelta e' (formD θ) v = -∑ b, ⁅e b, ⁅e b, θ v⁆⁆ +
      ∑ b, ∑ i, ⁅e b, ⁅(v i : L), θ (update v i (e' b))⁆⁆ := by
    rw [formDelta_apply, ← sum_neg_distrib, ← sum_neg_distrib, ← sum_add_distrib]
    refine sum_congr rfl fun b _ => ?_
    rw [formD_apply, Fin.sum_univ_succ, lie_add, neg_add]
    refine congrArg₂ _ ?_ ?_
    · rw [Fin.val_zero, pow_zero, one_smul]; rfl
    · rw [lie_sum, ← sum_neg_distrib]
      refine sum_congr rfl fun i _ => ?_
      have : (Fin.succ i).removeNth (Fin.cons (e' b) v : Fin (n + 2) → P) =
          Fin.cons (e' b) (i.removeNth v) := by
        funext j
        induction j using Fin.cases with
        | zero => simp [Fin.removeNth]
        | succ j => simp [Fin.removeNth]
      rw [this, ← hm, Fin.cons_succ, Fin.val_succ, pow_succ, mul_neg_one, neg_smul, lie_neg,
        neg_neg, lie_zsmul, lie_zsmul, lie_zsmul]
  have h₃ : ∑ b, ∑ i, ⁅e b, ⁅(v i : L), θ (update v i (e' b))⁆⁆ -
      ∑ b, ∑ i, ⁅(v i : L), ⁅e b, θ (update v i (e' b))⁆⁆ = ∑ a, ⁅y a, ⁅y a, θ v⁆⁆ := by
    rw [h.sum_lie_lie hθ, ← sum_sub_distrib]
    refine sum_congr rfl fun b _ => ?_
    rw [← sum_sub_distrib]
    exact sum_congr rfl fun i _ => (lie_lie ..).symm
  change formD (formDelta e' θ) v + formDelta e' (formD θ) v = -casimir W (R := R) y e (θ v)
  rw [h₁, h₂, casimir_apply, ← h₃]
  abel

/-- **Kuga's lemma in degree `0`**. -/
theorem formDelta_formD_zero {θ : P [⋀^Fin 0]→ₗ[R] W} (hθ : IsEquivariant K θ) :
    formDelta (fun b => ⟨e b, h.mem_P b⟩) (formD θ) =
      -(casimir W (R := R) y e).compAlternatingMap θ := by
  ext v
  change formDelta (fun b => (⟨e b, h.mem_P b⟩ : P)) (formD θ) v = -casimir W (R := R) y e (θ v)
  have h₁ : ∑ a, ⁅y a, ⁅y a, θ v⁆⁆ = 0 := by rw [h.sum_lie_lie hθ]; simp
  rw [casimir_apply, h₁, sub_zero, formDelta_apply]
  refine congrArg _ (sum_congr rfl fun b _ => ?_)
  rw [formD_apply, Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero, Fin.val_zero, pow_zero, one_smul]
  exact congrArg (fun w => ⁅e b, ⁅e b, θ w⁆⁆) (Subsingleton.elim _ _)

end IsCasimirFamily

end LieCohomology
