import HeckeTemperleyLieb.FusionGraphOfFunctor
import MathlibExt.CategoryTheory.Monoidal.SeparableAlgebra
import MathlibExt.CategoryTheory.Linear.RegularOfSplit
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

/-!
# The list of Kirillov and Ostrik at every level

`kirillovOstrik_list`: a separable algebra `A` with `dim Hom(1, A) = 1` in a category with the
fusion rules of quantum `SU(2)` at level `k ≥ 1`, in which only labels of integer conformal weight occur,
has the multiplicities of type `A`, `D_{even}` (`4 ∣ k`), `E₆` (`k = 10`) or `E₈` (`k = 28`).
`kirillovOstrik_list_of_twist` derives the condition on the weights from a trivial twist on `A`.
Commutativity of `A` is not used.

-- Ref: [kirillov-ostrik2002] Theorem 6.1.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Module MonObj HeckeTemperleyLieb.FusionGraph
open CategoryTheory.RegularLinear CategoryTheory.SeparableAlgebra

namespace HeckeTemperleyLieb.KirillovOstrik

universe v u v₁ u₁

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]

/-- The fusion rules of quantum `SU(2)` at level `k`: self-dual objects `L 0 = 1, L 1, …, L k` with
`L j ⊗ L 1 = L (j + 1) ⊕ L (j - 1)`, where `L (k + 1) = 0`. -/
structure LevelRules (L : ℕ → C) (k : ℕ) where
  /-- `L 0` is the unit. -/
  unit : L 0 ≅ 𝟙_ C
  /-- Each `L j` is its own dual. -/
  dual : ∀ j ≤ k, ExactPairing (L j) (L j)
  step : ∀ j < k, IsSum (L (j + 1) ⊗ L 1) fun b : Bool => cond b (L (j + 2)) (L j)
  top : 𝟙 (L (k + 1)) = 0

variable [MonoidalPreadditive C] {K : Type*} [Field K] [IsAlgClosed K] [Linear K C]
  [MonoidalLinear K C] [∀ X Y : C, FiniteDimensional K (X ⟶ Y)] [IsIdempotentComplete C]

/-- **The list of Kirillov and Ostrik**, for every level `k ≥ 1`. Let `C` be a linear monoidal
category over an algebraically closed field in which idempotents split and every morphism has a
generalised inverse, with objects `L 0, …, L k` that follow the fusion rules of quantum `SU(2)` at
level `k`. Let `A` be a separable algebra with `dim Hom(1, A) = 1`, and suppose that `L j` occurs in
`A` only when its conformal weight `j (j + 2) / (4 (k + 2))` is an integer. Then the multiplicities
of the `L j` in `A` are those of type `A`, `D_{even}`, `E₆` or `E₈`. -/
theorem kirillovOstrik_list {L : ℕ → C} {k : ℕ} (hk : 1 ≤ k) (hL : LevelRules L k)
    (hC : Regular C) (A : C) [MonObj A] (hA : Separable A) (h1 : finrank K (𝟙_ C ⟶ A) = 1)
    (twist : ∀ j ≤ k, finrank K (L j ⟶ A) ≠ 0 → 4 * (k + 2) ∣ j * (j + 2)) :
    (∀ j ≤ k, finrank K (L j ⟶ A) = if j = 0 then 1 else 0) ∨
    (4 ∣ k ∧ ∀ j ≤ k, finrank K (L j ⟶ A) = if j = 0 ∨ j = k then 1 else 0) ∨
    (k = 10 ∧ ∀ j ≤ k, finrank K (L j ⟶ A) = if j = 0 ∨ j = 6 then 1 else 0) ∨
    (k = 28 ∧ ∀ j ≤ k,
      finrank K (L j ⟶ A) = if j = 0 ∨ j = 10 ∨ j = 18 ∨ j = 28 then 1 else 0) := by
  -- morphisms between free modules count the occurrences of `L j`
  have hF : ∀ j ≤ k, finrank K ((free A).obj (L 0) ⟶ (free A).obj (L j)) =
      finrank K (L j ⟶ A) := by
    intro j hj
    letI := hL.dual j hj
    rw [finrank_free K, finrank_congr_left K hL.unit]
    change finrank K (𝟙_ C ⟶ A ⊗ L j) = _
    have := finrank_adj K (tensorRightAdjunction (L j) (L j)) (𝟙_ C) A
    exact this.symm.trans (finrank_congr_left K (λ_ (L j)))
  letI := hL.dual 1 hk
  have hR : ∀ (M : Mod_ C A) (X : C), finrank K (M ⟶ (right A (L 1)).obj ((free A).obj X)) =
      finrank K (M ⟶ (free A).obj (X ⊗ L 1)) := fun M X =>
    finrank_congr_right K (rightFree A (L 1) X)
  obtain ⟨n, X, o, hlev, hmult⟩ := (hA.regular hC).exists_level (K := K) (right A (L 1))
    (rightAdj A (L 1)) k (fun j => (free A).obj (L j))
    (by rw [hF 0 (by omega), finrank_congr_left K hL.unit, h1])
    (fun M => by
      rw [hR]
      exact finrank_congr_right K ((free A).mapIso (whiskerRightIso hL.unit (L 1) ≪≫ λ_ (L 1))))
    (fun M j hj => by
      rw [hR, ((hL.step j (by omega)).map (free A)).finrank_to K]
      simp)
    (fun M => by
      have : Subsingleton (M ⟶ (free A).obj (L (k + 1))) := subsingleton_of_forall_eq 0 fun f => by
        rw [← Category.comp_id f, ← (free A).map_id, hL.top, (free A).map_zero, Limits.comp_zero]
      exact finrank_zero_of_subsingleton)
  have hm : ∀ j ≤ k, cheb X o j o = finrank K (L j ⟶ A) := fun j hj => by
    rw [hmult j (by omega), hF j hj]
  have key := multiplicities (by omega) hlev fun j hj h0 => by
    rw [hm j (by omega)] at h0
    exact twist j (by omega) (by exact_mod_cast h0)
  rcases key with h | ⟨h2, h⟩ | ⟨h2, h⟩ | ⟨h2, h⟩
  · left; intro j hj
    have := h j (by omega); rw [hm j hj] at this; exact_mod_cast this
  · right; left; refine ⟨by omega, fun j hj => ?_⟩
    have := h j (by omega); rw [hm j hj, Nat.add_sub_cancel] at this; exact_mod_cast this
  · right; right; left; refine ⟨by omega, fun j hj => ?_⟩
    have := h j (by omega); rw [hm j hj] at this; exact_mod_cast this
  · right; right; right; refine ⟨by omega, fun j hj => ?_⟩
    have := h j (by omega); rw [hm j hj] at this; exact_mod_cast this

/-- **The list for algebras with trivial twist.** The condition on the weights in
`kirillovOstrik_list` holds when the category has a twist `θ`, a natural transformation of the
identity functor that acts on `L j` by `ζ ^ (j (j + 2))` for a primitive root of unity `ζ` of order
`4 (k + 2)`, and `θ` is the identity on `A`. -/
theorem kirillovOstrik_list_of_twist {L : ℕ → C} {k : ℕ} (hk : 1 ≤ k) (hL : LevelRules L k)
    (hC : Regular C) (θ : 𝟭 C ⟶ 𝟭 C) {ζ : K} (hζ : IsPrimitiveRoot ζ (4 * (k + 2)))
    (hθ : ∀ j ≤ k, θ.app (L j) = ζ ^ (j * (j + 2)) • 𝟙 (L j)) (A : C) [MonObj A]
    (hA : Separable A) (h1 : finrank K (𝟙_ C ⟶ A) = 1) (hθA : θ.app A = 𝟙 A) :
    (∀ j ≤ k, finrank K (L j ⟶ A) = if j = 0 then 1 else 0) ∨
    (4 ∣ k ∧ ∀ j ≤ k, finrank K (L j ⟶ A) = if j = 0 ∨ j = k then 1 else 0) ∨
    (k = 10 ∧ ∀ j ≤ k, finrank K (L j ⟶ A) = if j = 0 ∨ j = 6 then 1 else 0) ∨
    (k = 28 ∧ ∀ j ≤ k,
      finrank K (L j ⟶ A) = if j = 0 ∨ j = 10 ∨ j = 18 ∨ j = 28 then 1 else 0) := by
  refine kirillovOstrik_list hk hL hC A hA h1 fun j hj h0 => ?_
  obtain ⟨f, hf⟩ : ∃ f : L j ⟶ A, f ≠ 0 := by
    by_contra hc
    push_neg at hc
    have : Subsingleton (L j ⟶ A) := subsingleton_of_forall_eq 0 hc
    exact h0 finrank_zero_of_subsingleton
  have e1 : f ≫ θ.app A = θ.app (L j) ≫ f := θ.naturality f
  rw [hθA, hθ j hj, Category.comp_id, Linear.smul_comp] at e1
  replace e1 : f = ζ ^ (j * (j + 2)) • f := e1.trans (congrArg _ (Category.id_comp f))
  have e2 : (ζ ^ (j * (j + 2)) - 1) • f = 0 := by rw [sub_smul, one_smul, ← e1, sub_self]
  exact hζ.dvd_of_pow_eq_one _ (sub_eq_zero.mp ((smul_eq_zero.mp e2).resolve_right hf))

/-- **Every item of the list of Kirillov and Ostrik.** For a connected separable algebra `A` in a category
with the fusion rules of quantum `SU(2)` at level `k ≥ 1`: if `L j` occurs in `A` only when
`4 (k + 2) ∣ j (j + 2)`, then every multiplicity is `0` or `1` and the set of labels is one of the four of
the table; and the condition holds when there is a twist that acts on `L j` by `ζ ^ (j (j + 2))`, `ζ` a
primitive root of unity of order `4 (k + 2)`, and is the identity on `A`. In an abelian category in which every
monomorphism splits, every morphism has a generalised inverse. -/
theorem kirillovOstrik_every_item {L : ℕ → C} {k : ℕ} (hk : 1 ≤ k) (hL : LevelRules L k)
    (hC : Regular C) (A : C) [MonObj A] (hA : Separable A) (h1 : finrank K (𝟙_ C ⟶ A) = 1) :
    ((∀ j ≤ k, finrank K (L j ⟶ A) ≠ 0 → 4 * (k + 2) ∣ j * (j + 2)) →
      (∀ j ≤ k, finrank K (L j ⟶ A) = 0 ∨ finrank K (L j ⟶ A) = 1) ∧
      ((∀ j ≤ k, finrank K (L j ⟶ A) = 1 ↔ j = 0) ∨
       (4 ∣ k ∧ ∀ j ≤ k, finrank K (L j ⟶ A) = 1 ↔ j = 0 ∨ j = k) ∨
       (k = 10 ∧ ∀ j ≤ k, finrank K (L j ⟶ A) = 1 ↔ j = 0 ∨ j = 6) ∨
       (k = 28 ∧ ∀ j ≤ k, finrank K (L j ⟶ A) = 1 ↔ j = 0 ∨ j = 10 ∨ j = 18 ∨ j = 28))) ∧
    (∀ (θ : 𝟭 C ⟶ 𝟭 C) (ζ : K), IsPrimitiveRoot ζ (4 * (k + 2)) →
      (∀ j ≤ k, θ.app (L j) = ζ ^ (j * (j + 2)) • 𝟙 (L j)) → θ.app A = 𝟙 A →
      ∀ j ≤ k, finrank K (L j ⟶ A) ≠ 0 → 4 * (k + 2) ∣ j * (j + 2)) ∧
    ∀ (D : Type u₁) [Category.{v₁} D] [Abelian D],
      (∀ {X Y : D} (f : X ⟶ Y) [Mono f], IsSplitMono f) → Regular D := by
  refine ⟨fun tw => ?_, fun θ ζ hζ hθ hθA j hj h0 => ?_, fun D _ _ h => regular_of_split h⟩
  · have cl : ∀ {p : ℕ → Prop} [DecidablePred p],
        (∀ j ≤ k, finrank K (L j ⟶ A) = if p j then 1 else 0) →
        (∀ j ≤ k, finrank K (L j ⟶ A) = 0 ∨ finrank K (L j ⟶ A) = 1) ∧
          ∀ j ≤ k, finrank K (L j ⟶ A) = 1 ↔ p j := fun {p} _ h =>
      ⟨fun j hj => by rw [h j hj]; split_ifs <;> simp, fun j hj => by rw [h j hj]; split_ifs with c <;> simp [c]⟩
    rcases kirillovOstrik_list (K := K) hk hL hC A hA h1 tw with h | ⟨e, h⟩ | ⟨e, h⟩ | ⟨e, h⟩
    · exact ⟨(cl h).1, .inl (cl h).2⟩
    · exact ⟨(cl h).1, .inr (.inl ⟨e, (cl h).2⟩)⟩
    · exact ⟨(cl h).1, .inr (.inr (.inl ⟨e, (cl h).2⟩))⟩
    · exact ⟨(cl h).1, .inr (.inr (.inr ⟨e, (cl h).2⟩))⟩
  · obtain ⟨f, hf⟩ : ∃ f : L j ⟶ A, f ≠ 0 := by
      by_contra hc
      push_neg at hc
      have : Subsingleton (L j ⟶ A) := subsingleton_of_forall_eq 0 hc
      exact h0 finrank_zero_of_subsingleton
    have e1 : f ≫ θ.app A = θ.app (L j) ≫ f := θ.naturality f
    rw [hθA, hθ j hj, Category.comp_id, Linear.smul_comp] at e1
    replace e1 : f = ζ ^ (j * (j + 2)) • f := e1.trans (congrArg _ (Category.id_comp f))
    have e2 : (ζ ^ (j * (j + 2)) - 1) • f = 0 := by rw [sub_smul, one_smul, ← e1, sub_self]
    exact hζ.dvd_of_pow_eq_one _ (sub_eq_zero.mp ((smul_eq_zero.mp e2).resolve_right hf))

end HeckeTemperleyLieb.KirillovOstrik
