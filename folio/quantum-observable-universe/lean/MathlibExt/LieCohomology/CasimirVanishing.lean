import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import MathlibExt.LieCohomology.Casimir
import Mathlib.Tactic.Linarith

/-!
# Equivariant forms killed by the Casimir operator, in low degree

Let `R` be an ordered commutative ring, `L` a Lie algebra over `R` with a Casimir family whose index
sets are split over a finite set of places `v`, and `W` an `L`-module with a positive definite form
for which `L` acts by skew operators. Let `θ` be a `K`-equivariant `n`-form on `P` whose values are
killed by the Casimir operator. Then `L` kills the values of `θ`, if for every place `v`

* the elements `[e_a, e_b]` satisfy `∑ [e_a, e_b] ⊗ [e_a, e_b] ≥ c_v ∑ y_a ⊗ y_a` up to elements of
  `K` that centralise `P` (`BracketBound`);
* the curvature operator with coefficients `B([[e_a, e_b], e_c], e_d)` is at least `-2`
  (`CurvatureBound`);
* `4 n < c_v`.

This is `lie_eq_zero_of_casimir`. It is a form of an argument of Matsushima that uses the Casimir
operator and the equivariance only.

Reference: Y. Matsushima, *On Betti numbers of compact, locally symmetric Riemannian manifolds*,
Osaka Math. J. 14 (1962), 1–20.
-/

set_option autoImplicit false

namespace LieCohomology

open Finset Function

variable {R L W ι : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]
variable [AddCommGroup W] [Module R W] {α β γ δ : Type*}

section Bounds

variable [LinearOrder R] [Fintype γ] [Fintype δ] [Fintype β]

/-- `c ∑ y ⊗ y ≤ ∑ [e, e] ⊗ [e, e]`, on bilinear forms that vanish on the centraliser of `P` in
`K`. -/
def BracketBound (K : LieSubalgebra R L) (P : Submodule R L) (c : R) (y : γ → L) (e : δ → L) :
    Prop :=
  ∀ f : L →ₗ[R] L →ₗ[R] R, (∀ u, 0 ≤ f u u) →
    (∀ z ∈ K, (∀ x ∈ P, ⁅z, x⁆ = 0) → ∀ u, f z u = 0 ∧ f u z = 0) →
      c * ∑ a, f (y a) (y a) ≤ ∑ a, ∑ b, f ⁅e a, e b⁆ ⁅e a, e b⁆

/-- The curvature operator is at least `-2`, on tensors with values in `W`. The family `e` is the one
of a place, and `e'` that of all places. -/
def CurvatureBound (B : LinearMap.BilinForm R L) (g : LinearMap.BilinForm R W) (P : Submodule R L)
    (e : δ → P) (e' : β → P) : Prop :=
  ∀ D : P →ₗ[R] P →ₗ[R] W, -2 * ∑ b, ∑ z, g (D (e b) (e' z)) (D (e b) (e' z)) ≤
    ∑ a, ∑ b, ∑ z, ∑ c, B ⁅⁅(e a : L), (e b : L)⁆, (e' z : L)⁆ (e' c) *
      g (D (e b) (e' z)) (D (e a) (e' c))

end Bounds

variable [LieRingModule L W] [LieModule R L W]
variable {B : LinearMap.BilinForm R L} {K : LieSubalgebra R L} {P : Submodule R L} {n : ℕ}
variable {g : LinearMap.BilinForm R W}

omit [LieModule R L W] in
/-- An element of `K` that centralises `P` kills the values of equivariant forms. -/
theorem IsEquivariant.lie_eq_zero {θ : P [⋀^Fin n]→ₗ[R] W} (hθ : IsEquivariant K θ) {z : L}
    (hz : z ∈ K) (h : ∀ x ∈ P, ⁅z, x⁆ = 0) (v : Fin n → P) : ⁅z, θ v⁆ = 0 := by
  rw [hθ z hz v (fun _ => 0) fun i => (h _ (v i).2).symm]
  exact sum_eq_zero fun i _ => θ.map_coord_zero i (update_self ..)

/-- The form `(b, z) ↦ b θ(…, z, …)` with `z` at position `i`. -/
def slotForm (θ : P [⋀^Fin n]→ₗ[R] W) (v : Fin n → P) (i : Fin n) : P →ₗ[R] P →ₗ[R] W :=
  LinearMap.mk₂ R (fun b z => ⁅(b : L), θ (update v i z)⁆)
    (fun _ _ _ => add_lie ..) (fun _ _ _ => smul_lie ..)
    (fun _ _ _ => by beta_reduce; rw [AlternatingMap.map_update_add, lie_add])
    (fun _ _ _ => by beta_reduce; rw [AlternatingMap.map_update_smul, lie_smul])

theorem slotForm_apply (θ : P [⋀^Fin n]→ₗ[R] W) (v : Fin n → P) (i : Fin n) (b z : P) :
    slotForm θ v i b z = ⁅(b : L), θ (update v i z)⁆ := rfl

variable [Fintype β]

/-- The norm of `[e_a, e_b] θ` at a tuple, in terms of the curvature. -/
theorem sum_lie_lie_eq [Fintype α] [Fintype δ] {y : α → L} {e' : β → L}
    (h : IsCasimirFamily B K P y e') (hskew : ∀ (x : L) u w, g ⁅x, u⁆ w = -g u ⁅x, w⁆) {θ : P [⋀^Fin n]→ₗ[R] W}
    (hθ : IsEquivariant K θ) (e : δ → P) (v : Fin n → P) :
    ∑ a, ∑ b, g ⁅⁅(e a : L), (e b : L)⁆, θ v⁆ ⁅⁅(e a : L), (e b : L)⁆, θ v⁆ =
      -2 * ∑ i, ∑ a, ∑ b, ∑ c, B ⁅⁅(e a : L), (e b : L)⁆, (v i : L)⁆ (e' c) *
        g ⁅(e b : L), θ v⁆ ⁅(e a : L), θ (update v i ⟨e' c, h.mem_P c⟩)⁆ := by
  have h₁ : ∀ a b, g ⁅(e b : L), θ v⁆ ⁅(e a : L), ⁅⁅(e a : L), (e b : L)⁆, θ v⁆⁆ =
      ∑ i, ∑ c, B ⁅⁅(e a : L), (e b : L)⁆, (v i : L)⁆ (e' c) *
        g ⁅(e b : L), θ v⁆ ⁅(e a : L), θ (update v i ⟨e' c, h.mem_P c⟩)⁆ := fun a b => by
    have hK := h.lie_PP _ (e a).2 _ (e b).2
    rw [hθ _ hK v (fun i => ⟨_, h.lie_KP _ hK _ (v i).2⟩) fun _ => rfl, lie_sum, map_sum]
    refine sum_congr rfl fun i _ => ?_
    have h₂ : (⟨_, h.lie_KP _ hK _ (v i).2⟩ : P) =
        ∑ c, B ⁅⁅(e a : L), (e b : L)⁆, (v i : L)⁆ (e' c) • ⟨e' c, h.mem_P c⟩ := Subtype.ext <| by
      rw [AddSubmonoidClass.coe_finset_sum]
      exact (h.sum_P _ (h.lie_KP _ hK _ (v i).2)).symm
    rw [h₂, AlternatingMap.map_update_sum, lie_sum, map_sum]
    refine sum_congr rfl fun c _ => ?_
    rw [AlternatingMap.map_update_smul, lie_smul, map_smul, smul_eq_mul]
  have h₃ : ∀ a b, g ⁅⁅(e a : L), (e b : L)⁆, θ v⁆ ⁅⁅(e a : L), (e b : L)⁆, θ v⁆ =
      -g ⁅(e b : L), θ v⁆ ⁅(e a : L), ⁅⁅(e a : L), (e b : L)⁆, θ v⁆⁆ +
      -g ⁅(e a : L), θ v⁆ ⁅(e b : L), ⁅⁅(e b : L), (e a : L)⁆, θ v⁆⁆ := fun a b => by
    have : ∀ w, g ⁅⁅(e a : L), (e b : L)⁆, θ v⁆ w =
        -g ⁅(e b : L), θ v⁆ ⁅(e a : L), w⁆ + g ⁅(e a : L), θ v⁆ ⁅(e b : L), w⁆ := fun w => by
      rw [lie_lie, map_sub, LinearMap.sub_apply, hskew _ _ w, hskew _ _ w]
      ring
    rw [this, ← lie_skew (e b : L) (e a : L), neg_lie, lie_neg, map_neg, neg_neg]
  have h₄ : ∑ a, ∑ b, g ⁅(e a : L), θ v⁆ ⁅(e b : L), ⁅⁅(e b : L), (e a : L)⁆, θ v⁆⁆ =
      ∑ a, ∑ b, g ⁅(e b : L), θ v⁆ ⁅(e a : L), ⁅⁅(e a : L), (e b : L)⁆, θ v⁆⁆ := sum_comm
  simp only [h₃, sum_add_distrib, sum_neg_distrib, h₄]
  have h₅ : ∑ a, ∑ b, g ⁅(e b : L), θ v⁆ ⁅(e a : L), ⁅⁅(e a : L), (e b : L)⁆, θ v⁆⁆ =
      ∑ i, ∑ a, ∑ b, ∑ c, B ⁅⁅(e a : L), (e b : L)⁆, (v i : L)⁆ (e' c) *
        g ⁅(e b : L), θ v⁆ ⁅(e a : L), θ (update v i ⟨e' c, h.mem_P c⟩)⁆ := by
    simp only [h₁]
    rw [sum_congr rfl fun a _ => sum_comm, sum_comm]
  rw [h₅]
  ring

/-- A sum over tuples does not change if one entry is summed separately. -/
theorem sum_tuple_slot {M : Type*} [AddCommMonoid M] (i : Fin n)
    (F : (Fin n → β) → M) :
    ∑ t, F t = ∑ s : {j // j ≠ i} → β, ∑ z, F ((Equiv.funSplitAt i β).symm (z, s)) := by
  rw [← (Equiv.funSplitAt i β).symm.sum_comp, Fintype.sum_prod_type, sum_comm]

/-- If `u` kills the values of a form at the tuples of the family, then it kills all values. -/
theorem IsCasimirFamily.lie_eq_zero_of_tuples [Fintype α] {y : α → L} {e : β → L}
    (h : IsCasimirFamily B K P y e) {θ : P [⋀^Fin n]→ₗ[R] W} {u : L}
    (hu : ∀ t : Fin n → β, ⁅u, θ fun j => ⟨e (t j), h.mem_P _⟩⁆ = 0) (v : Fin n → P) :
    ⁅u, θ v⁆ = 0 := by
  have hv : v = fun j => ∑ b, B (v j) (e b) • (⟨e b, h.mem_P b⟩ : P) := by
    funext j
    refine Subtype.ext ?_
    rw [AddSubmonoidClass.coe_finset_sum]
    exact (h.sum_P _ (v j).2).symm
  rw [hv]
  change ⁅u, θ.toMultilinearMap _⁆ = 0
  rw [MultilinearMap.map_sum, lie_sum]
  refine sum_eq_zero fun t _ => ?_
  rw [MultilinearMap.map_smul_univ, lie_smul]
  exact (congrArg _ (hu t)).trans (smul_zero _)

variable [LinearOrder R] [IsStrictOrderedRing R]

omit [LieRingModule L W] [LieModule R L W] [Fintype β] in
theorem eq_zero_of_sum_sum [Fintype γ] [Fintype δ] (hpos : ∀ w, 0 ≤ g w w)
    (hdef : ∀ w, g w w = 0 → w = 0) {f : γ → δ → W} (h : ∑ t, ∑ a, g (f t a) (f t a) = 0)
    (t : γ) (a : δ) : f t a = 0 :=
  hdef _ <| (sum_eq_zero_iff_of_nonneg fun _ _ => hpos _).mp
    ((sum_eq_zero_iff_of_nonneg fun _ _ => sum_nonneg fun _ _ => hpos _).mp h t (mem_univ t)) a
    (mem_univ a)

/-- The estimate at a place: `c ∑ ‖y θ‖² ≤ 4 n ∑ ‖e θ‖²`, summed over tuples. -/
theorem place_bound [Fintype α] [Fintype γ] [Fintype δ] {y : α → L} {e' : β → L}
    (h : IsCasimirFamily B K P y e') (hskew : ∀ (x : L) u w, g ⁅x, u⁆ w = -g u ⁅x, w⁆) (hpos : ∀ w, 0 ≤ g w w)
    {θ : P [⋀^Fin n]→ₗ[R] W} (hθ : IsEquivariant K θ) {c : R} {y₀ : γ → L} {e : δ → P}
    (hB : BracketBound K P c y₀ (fun b => (e b : L)))
    (hC : CurvatureBound B g P e fun b => ⟨e' b, h.mem_P b⟩) :
    c * ∑ t : Fin n → β, ∑ a, g ⁅y₀ a, θ fun j => ⟨e' (t j), h.mem_P _⟩⁆
        ⁅y₀ a, θ fun j => ⟨e' (t j), h.mem_P _⟩⁆ ≤
      4 * n * ∑ t : Fin n → β, ∑ b, g ⁅(e b : L), θ fun j => ⟨e' (t j), h.mem_P _⟩⁆
        ⁅(e b : L), θ fun j => ⟨e' (t j), h.mem_P _⟩⁆ := by
  let p : β → P := fun b => ⟨e' b, h.mem_P b⟩
  let T : (Fin n → β) → Fin n → P := fun t j => p (t j)
  let Q : Fin n → (Fin n → β) → R := fun i t => ∑ a, ∑ b, ∑ c,
    B ⁅⁅(e a : L), (e b : L)⁆, (T t i : L)⁆ (e' c) *
      g ⁅(e b : L), θ (T t)⁆ ⁅(e a : L), θ (update (T t) i (p c))⁆
  let S : R := ∑ t : Fin n → β, ∑ b, g ⁅(e b : L), θ (T t)⁆ ⁅(e b : L), θ (T t)⁆
  change c * ∑ t : Fin n → β, ∑ a, g ⁅y₀ a, θ (T t)⁆ ⁅y₀ a, θ (T t)⁆ ≤ 4 * n * S
  -- the estimate for one slot
  have h₁ : ∀ i, -2 * S ≤ ∑ t, Q i t := fun i => by
    have hs : ∀ (s : {j // j ≠ i} → β) z, T ((Equiv.funSplitAt i β).symm (z, s)) =
        update (fun j => if hj : j ≠ i then p (s ⟨j, hj⟩) else 0) i (p z) := fun s z => by
      funext j
      by_cases hj : j = i
      · subst hj; simp [T, Equiv.funSplitAt]
      · simp [T, Equiv.funSplitAt, hj]
    simp only [S]
    rw [sum_tuple_slot i, sum_tuple_slot i, mul_sum]
    refine sum_le_sum fun s _ => ?_
    have := hC (slotForm θ (fun j => if hj : j ≠ i then p (s ⟨j, hj⟩) else 0) i)
    simp only [slotForm_apply] at this
    simp only [Q, hs, update_self, update_idem]
    refine (le_of_eq ?_).trans (this.trans (le_of_eq ?_))
    · rw [sum_comm]
    · rw [sum_congr rfl fun a _ => sum_comm (s := univ (α := δ)), sum_comm]
  -- the bracket bound at each tuple
  have h₂ : ∀ t, c * ∑ a, g ⁅y₀ a, θ (T t)⁆ ⁅y₀ a, θ (T t)⁆ ≤ -2 * ∑ i, Q i t := fun t => by
    rw [← sum_lie_lie_eq h hskew hθ e (T t)]
    refine hB (LinearMap.mk₂ R (fun u w => g ⁅u, θ (T t)⁆ ⁅w, θ (T t)⁆)
      (fun _ _ _ => by simp) (fun _ _ _ => by simp) (fun _ _ _ => by simp)
      (fun _ _ _ => by simp)) (fun u => hpos _) fun z hz hc u => ?_
    have h0 := hθ.lie_eq_zero hz hc (T t)
    constructor
    · change g ⁅z, θ (T t)⁆ _ = 0
      rw [h0, map_zero, LinearMap.zero_apply]
    · change g _ ⁅z, θ (T t)⁆ = 0
      rw [h0, map_zero]
  calc c * ∑ t, ∑ a, g ⁅y₀ a, θ (T t)⁆ ⁅y₀ a, θ (T t)⁆
      ≤ ∑ t, -2 * ∑ i, Q i t := by rw [mul_sum]; exact sum_le_sum fun t _ => h₂ t
    _ = 2 * ∑ i, -∑ t, Q i t := by rw [← mul_sum, sum_comm, sum_neg_distrib]; ring
    _ ≤ 2 * ∑ _i : Fin n, 2 * S := by
        refine mul_le_mul_of_nonneg_left (sum_le_sum fun i _ => ?_) zero_le_two
        linarith [h₁ i]
    _ = 4 * n * S := by rw [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]; ring

variable [Fintype ι] {κ : ι → Type*} {η : ι → Type*} [∀ v, Fintype (κ v)]
variable [∀ v, Fintype (η v)]

/-- **Equivariant forms of low degree killed by the Casimir operator are invariant.** -/
theorem lie_eq_zero_of_casimir {y : (Σ v, κ v) → L} {e : (Σ v, η v) → L}
    (h : IsCasimirFamily B K P y e) (hskew : ∀ (x : L) u w, g ⁅x, u⁆ w = -g u ⁅x, w⁆)
    (hpos : ∀ w, 0 ≤ g w w) (hdef : ∀ w, g w w = 0 → w = 0) {θ : P [⋀^Fin n]→ₗ[R] W} (hθ : IsEquivariant K θ) {c : ι → R}
    (hB : ∀ v, BracketBound K P (c v) (fun a => y ⟨v, a⟩) (fun b => e ⟨v, b⟩))
    (hC : ∀ v, CurvatureBound B g P (fun b => ⟨e ⟨v, b⟩, h.mem_P _⟩) fun b => ⟨e b, h.mem_P b⟩)
    (hn : ∀ v, 4 * (n : R) < c v) (hcas : ∀ v, casimir W (R := R) y e (θ v) = 0) {x : L}
    (hx : x ∈ K.toSubmodule ⊔ P) (v : Fin n → P) : ⁅x, θ v⁆ = 0 := by
  let T : (Fin n → Σ v, η v) → Fin n → P := fun t j => ⟨e (t j), h.mem_P _⟩
  let SK : ι → R := fun i => ∑ t, ∑ a, g ⁅y ⟨i, a⟩, θ (T t)⁆ ⁅y ⟨i, a⟩, θ (T t)⁆
  let SP : ι → R := fun i => ∑ t, ∑ b, g ⁅e ⟨i, b⟩, θ (T t)⁆ ⁅e ⟨i, b⟩, θ (T t)⁆
  have hSK : ∀ i, 0 ≤ SK i := fun i => sum_nonneg fun t _ => sum_nonneg fun a _ => hpos _
  have hSP : ∀ i, 0 ≤ SP i := fun i => sum_nonneg fun t _ => sum_nonneg fun a _ => hpos _
  have h₁ : ∀ i, c i * SK i ≤ 4 * n * SP i := fun i =>
    place_bound (y₀ := fun a => y ⟨i, a⟩) (e := fun b => ⟨e ⟨i, b⟩, h.mem_P _⟩) h hskew hpos hθ (hB i)
      (hC i)
  have h₂ : ∑ i, SP i = ∑ i, SK i := by
    simp only [SP, SK]
    rw [sum_comm, sum_comm (s := (univ : Finset ι))]
    refine sum_congr rfl fun t _ => ?_
    have := congrArg (g (θ (T t))) (hcas (T t))
    rw [casimir_apply, map_sub, map_zero, map_sum, map_sum, sub_eq_zero, Fintype.sum_sigma,
      Fintype.sum_sigma] at this
    rw [← neg_inj, ← sum_neg_distrib, ← sum_neg_distrib]
    simp only [← sum_neg_distrib, hskew, neg_neg]
    exact this
  have h₃ : ∀ i, SK i = 0 := fun i => by
    have h0 : ∑ i, (c i - 4 * n) * SK i ≤ 0 := by
      have := sum_le_sum fun i (_ : i ∈ univ) => h₁ i
      rw [← mul_sum, h₂, mul_sum, ← sub_nonpos, ← sum_sub_distrib] at this
      simpa only [sub_mul] using this
    have h1 : ∀ i ∈ univ, 0 ≤ (c i - 4 * n) * SK i := fun i _ =>
      mul_nonneg (sub_pos.mpr (hn i)).le (hSK i)
    have := (sum_eq_zero_iff_of_nonneg h1).mp (le_antisymm h0 (sum_nonneg h1)) i (mem_univ i)
    exact (mul_eq_zero.mp this).resolve_left (sub_pos.mpr (hn i)).ne'
  have h₄ : ∀ i, SP i = 0 := fun i => by
    have : ∑ i, SP i = 0 := h₂.trans (sum_eq_zero fun i _ => h₃ i)
    exact (sum_eq_zero_iff_of_nonneg fun i _ => hSP i).mp this i (mem_univ i)
  obtain ⟨k, hk, p, hp, rfl⟩ := Submodule.mem_sup.mp hx
  have hk' : ⁅k, θ v⁆ = 0 := by
    rw [← neg_neg k, ← h.sum_K k hk, neg_lie, sum_lie, neg_eq_zero]
    refine sum_eq_zero fun a _ => ?_
    rw [smul_lie, h.lie_eq_zero_of_tuples (fun t => eq_zero_of_sum_sum hpos hdef (h₃ a.1) t a.2), smul_zero]
  rw [add_lie, hk', zero_add, ← h.sum_P p hp, sum_lie]
  refine sum_eq_zero fun a _ => ?_
  rw [smul_lie, h.lie_eq_zero_of_tuples (fun t => eq_zero_of_sum_sum hpos hdef (h₄ a.1) t a.2), smul_zero]

end LieCohomology
