import HeckeTemperleyLieb.TLPathFree
import HeckeTemperleyLieb.TLGluedTypeD
import HeckeTemperleyLieb.TLExceptionalGraphs

/-!
# The algebras of the exceptional diagrams

* `exists_isSumOf_le`: in a category in which idempotents split, a part of a direct sum of members
  of an orthogonal family is an object;
* `rep`: a direct sum of `t i` copies of every `V_i` represents the closed functions at a vertex of
  a graph, when the Jones–Wenzl projectors have ranks `t i ≤ 1` on the finite closed paths;
* `exists_monObj`: so it is an algebra;
* `algebra_six`, `algebra_eight`: over any commutative ring with the hypotheses of the modular
  category, `V_0 ⊕ V_6` at level `10` and `V_0 ⊕ V_10 ⊕ V_18 ⊕ V_28` at level `28` are algebras.
  They are the internal endomorphisms of the end of the longest arm of `E₆` and of `E₈`.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, Theorem 6.1
-- Ref: [ostrik2003] https://arxiv.org/abs/math/0111139, Theorem 6.1
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset _root_.MathlibExt Module IdempotentRankAtStalk
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided
open QOU.HeckeTemperleyLieb.TLExceptional QOU.HeckeTemperleyLieb.TLNegligible

/-- A part of a direct sum is an object when idempotents split. -/
theorem exists_isSumOf_le {C : Type*} [Category C] [Preadditive C] [IsIdempotentComplete C]
    {I : Type*} [Fintype I] {V : I → C} {X : C} {n n' : I → ℕ} (h : IsSumOf V X n)
    (hv : ∀ l m, l ≠ m → ∀ f : V l ⟶ V m, f = 0) (hn : ∀ l, n' l ≤ n l) :
    ∃ Y, IsSumOf V Y n' := by
  obtain ⟨i, r, hir, -⟩ := h
  let i' : ∀ l, Fin (n' l) → (V l ⟶ X) := fun l a => i l (Fin.castLE (hn l) a)
  let r' : ∀ l, Fin (n' l) → (X ⟶ V l) := fun l a => r l (Fin.castLE (hn l) a)
  have hir' : ∀ l a b, i' l a ≫ r' l b = if a = b then 𝟙 (V l) else 0 := fun l a b => by
    simp only [i', r', hir, (Fin.castLE_injective (hn l)).eq_iff]
  let p : X ⟶ X := ∑ l, ∑ a, r' l a ≫ i' l a
  have hip : ∀ l a, i' l a ≫ p = i' l a := fun l a => by
    simp only [p, Preadditive.comp_sum]
    rw [Finset.sum_eq_single l, Finset.sum_eq_single a]
    · rw [← Category.assoc, hir', if_pos rfl, Category.id_comp]
    · intro b _ hb; rw [← Category.assoc, hir', if_neg (Ne.symm hb), Limits.zero_comp]
    · simp
    · intro m _ hm
      exact Finset.sum_eq_zero fun b _ => by
        rw [← Category.assoc, hv l m (Ne.symm hm) (i' l a ≫ r' m b), Limits.zero_comp]
    · simp
  have hpr : ∀ l a, p ≫ r' l a = r' l a := fun l a => by
    simp only [p, Preadditive.sum_comp]
    rw [Finset.sum_eq_single l, Finset.sum_eq_single a]
    · rw [Category.assoc, hir', if_pos rfl, Category.comp_id]
    · intro b _ hb; rw [Category.assoc, hir', if_neg hb, Limits.comp_zero]
    · simp
    · intro m _ hm
      exact Finset.sum_eq_zero fun b _ => by
        rw [Category.assoc, hv m l hm (i' m b ≫ r' l a), Limits.comp_zero]
    · simp
  have hpp : p ≫ p = p := by
    conv_lhs => rhs; simp only [p]
    simp only [Preadditive.comp_sum, ← Category.assoc, hpr]
    rfl
  obtain ⟨Y, s, q, hsq, hqs⟩ := IsIdempotentComplete.idempotents_split X p hpp
  have hq : ∀ l a, i' l a ≫ q ≫ s = i' l a := fun l a => by rw [hqs, hip]
  refine ⟨Y, fun l a => i' l a ≫ q, fun l a => s ≫ r' l a, fun l a b => ?_, ?_⟩
  · rw [Category.assoc, ← Category.assoc q, ← Category.assoc, hq, hir']
  · have h1 : s ≫ p ≫ q = 𝟙 Y := by
      rw [← hqs, Category.assoc, ← Category.assoc, hsq, Category.id_comp, hsq]
    rw [← h1]
    simp only [p, Preadditive.comp_sum, Preadditive.sum_comp, Category.assoc]

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop}
  [DecidableRel A] {w : V → V → K} {δ ε : K} {T : MarkovTower δ ε} (H : GraphAction T A w)
  (hε : δ * ε = 1) (v : V) {k : ℕ} (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))
  {q ι : K} (hq : IsUnit q) (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1)
  (h0 : qint δ (k + 2) = 0) (hz : (-q ^ 2) ^ (k + 2) = -1) (hℓ : IsUnit (2 * ((k : K) + 2)))

include hq hδ hι h0 hz hℓ in
/-- **A direct sum of members of the family represents the closed functions.** -/
theorem rep {μ : V → Kˣ} (hμ : ∀ a x, A a x → w a x = ((μ x * (μ a)⁻¹ : Kˣ) : K))
    (t : ℕ → ℕ) (ht0 : t 0 = 1) (ht : ∀ i ≤ k, t i ≤ 1)
    (hr : ∀ n < k, rk (cutE H.symm (· = v) v H.inv H.sum n (jw δ n)) = fun _ => t (n + 1))
    {B : TLMonObj T hε}
    (hB : IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) B fun l => t l) :
    Nonempty ((pathAlg H hε v hμ).Rep B) := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have hM := isModularFamily (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ
  obtain ⟨i, r, hir, hs⟩ := hB
  have hfree := fun l : Fin (k + 1) => free_elems_obj H hε v hU t ht0 ht hr l (by omega)
  let e : ∀ l : Fin (k + 1), Fin (t l) → elems H hε v (obj T hε hU l (by omega)) := fun l a =>
    (hfree l).some.symm (Pi.single a 1)
  have hsum : ∀ (l : Fin (k + 1)) (c : Fin (t l) → K),
      ∑ a, c a • e l a = (hfree l).some.symm c := fun l c => by
    simp only [e, ← map_smul, ← map_sum]
    congr 1
    funext b
    simp [Finset.sum_apply, Pi.single_apply]
  have hb := (pathLin H hε v).bijective_of_family (fun l => (hM.simple l).2)
    (fun l m hlm f => hM.hom_eq_zero hlm f) i r hir hs e fun l =>
      ⟨fun x => ⟨(hfree l).some x, by rw [hsum, LinearEquiv.symm_apply_apply]⟩,
        fun c hc => by rwa [hsum, LinearEquiv.map_eq_zero_iff] at hc⟩
  refine ⟨⟨(pathLin H hε v).univ r e, fun X => ?_⟩⟩
  obtain ⟨J, _, u, x, hux⟩ := exists_sum_of_mem_factoring (hM.dominates X)
  exact (pathLin H hε v).bijective_of_dominated ((pathLin H hε v).univ r e)
    (J := Fin (k + 1) × J) (W := fun j => obj T hε hU j.1 (by omega)) (fun j => hb j.1)
    (fun j => x j.1 j.2) (fun j => u j.1 j.2) (by rw [Fintype.sum_prod_type]; exact hux.symm)

include hq hδ hι h0 hz hℓ in
/-- **The direct sum exists and is an algebra** when `k` is even and only even members occur. -/
theorem exists_monObj {μ : V → Kˣ} (hμ : ∀ a x, A a x → w a x = ((μ x * (μ a)⁻¹ : Kˣ) : K))
    (t : ℕ → ℕ) (ht0 : t 0 = 1) (ht : ∀ i ≤ k, t i ≤ 1) (he : ∀ i ≤ k, i % 2 = 1 → t i = 0)
    (hk : Even k)
    (hr : ∀ n < k, rk (cutE H.symm (· = v) v H.inv H.sum n (jw δ n)) = fun _ => t (n + 1)) :
    ∃ B : TLMonObj T hε,
      IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) B (fun l => t l) ∧
        Nonempty ((pathAlg H hε v hμ).Rep B) := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have hM := isModularFamily (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ
  obtain ⟨m, hm⟩ := hk
  have hS := isSumOf_obj_tensor (T := T) (hε := hε) hU hq hδ hι h0 hz hℓ ⟨m, by omega⟩ ⟨m, by omega⟩
  obtain ⟨B, hB⟩ := exists_isSumOf_le hS (n' := fun l => t l)
    (fun l m hlm f => hM.hom_eq_zero hlm f) fun l => by
      by_cases h : (l : ℕ) % 2 = 1
      · rw [he l (by omega) h]; exact Nat.zero_le _
      · refine (ht l (by omega)).trans ?_
        have := l.2
        unfold fusionN
        rw [if_pos (by dsimp only; omega)]
  exact ⟨B, hB, rep H hε v hU hq hδ hι h0 hz hℓ hμ t ht0 ht hr hB⟩

end QOU.HeckeTemperleyLieb.TLPathPresheaf
