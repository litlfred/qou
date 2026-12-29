import HeckeTemperleyLieb.TLRectGenerators
import HeckeTemperleyLieb.TLRectCategory
import HeckeTemperleyLieb.TemperleyLiebNormalFormSpanning
import Mathlib.RingTheory.FiniteType

/-!
# `TL_{n+1}(δ) ≅ End_{TLCat}(n + 1)` over every commutative ring (milestone M4c)

`TLRectCategory.lean` builds the algebra map `toEnd : TL_{n+1}(δ) →ₐ[K] End(n + 1)`, `eᵢ ↦ Uᵢ`,
from the abstract Temperley–Lieb algebra (generators and relations) to the endomorphisms of the
object `n + 1` of the rectangular Temperley–Lieb category (the `K`-span of planar matchings).
This file proves that it is bijective.

## Main statements

* `dg_mem_range`: every planar matching `n + 1 → n + 1` is, as a basis morphism, `toEnd x` for
  some `x`: it is a loop-free product of generators (`TLRectGenerators.lean`).
* `toEnd_surjective`, `toEnd_injective`, and
  `toEndEquiv δ n : TLFin K δ n ≃ₐ[K] End (obj δ (n + 1))`.
* Injectivity comes from counting, with no representation and no field: the Jones normal forms
  span `TL_{n+1}(δ)` (`span_range_elt_eq_top`) and there are `catalan (n + 1)` of them
  (`card_normalIdx`), as there are planar matchings (`RTL.card_general`). So `toEnd` composed
  with the normal forms is a surjection `K^{catalan} → K^{catalan}`, hence injective (Orzech).
* Corollaries that close gaps the corpus recorded about itself: `linearIndependent_elt` (the
  Jones normal forms are linearly independent over every commutative ring), `normalBasis` (they
  are a basis), and `finrank_eq_catalan`: `dim TL_{n+1}(δ) = catalan (n + 1)` over every
  nontrivial commutative ring, for every `δ`.

No hypothesis on `δ` is needed anywhere in this file. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRect

open CategoryTheory RTL RTL.Assoc
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebNormalForm

universe u

variable {K : Type u} [CommRing K] (δ : K)

/-- A stacking with no closed loop is a plain composite of basis morphisms. -/
theorem dg_comp0 {a b c : ℕ} {d1 : TLDiagram a b} {d2 : TLDiagram b c} {e : TLDiagram a c}
    (h : d1.comp d2 = some (e, 0)) : dg (δ := δ) d1 ≫ dg d2 = dg e := by
  rw [dg_comp h, pow_zero, one_smul]

/-- Each generator diagram is in the image of the bridge: it is `toEnd eᵢ`. -/
theorem Uh_mem (n i : ℕ) (h : i + 1 < n + 1) :
    End.of (Uh (δ := δ) (n + 1) i h) ∈ (toEnd δ n).range :=
  ⟨e K δ adjFin ⟨i, by omega⟩, toEnd_e δ n ⟨i, by omega⟩⟩

/-- The image of the bridge is closed under composition (`f ≫ g = g * f` in `End`). -/
theorem comp_mem {n : ℕ} {f g : obj δ (n + 1) ⟶ obj δ (n + 1)} (hf : End.of f ∈ (toEnd δ n).range)
    (hg : End.of g ∈ (toEnd δ n).range) : End.of (f ≫ g) ∈ (toEnd δ n).range :=
  (toEnd δ n).range.mul_mem hg hf

/-- Two diagrams whose bottom points lie on caps at the same places have equal `capCount`. -/
theorem capCount_congr {N : ℕ} {d e : TLDiagram N N}
    (h : ∀ p < N, (partner e.w p < N ↔ partner d.w p < N)) : capCount e = capCount d := by
  unfold capCount
  congr 1
  exact Finset.filter_congr fun p hp => h p (Finset.mem_range.mp hp)

/-- **Moving a top cup to the right end.** A cup on the top points `i, i+1` is carried to the
last two top points by right multiplications with generators (`top_move`), without changing
which bottom points lie on caps; membership in the image transfers back. -/
theorem step_top (n : ℕ) : ∀ (k : ℕ) (d : TLDiagram (n + 1) (n + 1)) (i : ℕ), i + k + 2 = n + 1 →
    partner d.w (n + 1 + (n + 1) - 1 - i) = n + 1 + (n + 1) - 2 - i →
    ∃ e : TLDiagram (n + 1) (n + 1), partner e.w (n + 2) = n + 1 ∧
      (∀ p < n + 1, (partner e.w p < n + 1 ↔ partner d.w p < n + 1)) ∧
      (End.of (dg (δ := δ) e) ∈ (toEnd δ n).range → End.of (dg (δ := δ) d) ∈ (toEnd δ n).range) := by
  intro k
  induction k with
  | zero =>
    intro d i hi hcup
    refine ⟨d, ?_, fun p _ => Iff.rfl, id⟩
    rw [show n + 2 = n + 1 + (n + 1) - 1 - i by omega, hcup]; omega
  | succ k ih =>
    intro d i hi hcup
    obtain ⟨e1, he1, hc1, hb1⟩ := top_move d (i := i) (by omega) hcup
    obtain ⟨e, he, hb, hm⟩ := ih e1 (i + 1) (by omega) hc1
    refine ⟨e, he, fun p hp => (hb p hp).trans (hb1 p hp), fun h => ?_⟩
    rw [← dg_comp0 δ he1]
    exact comp_mem δ (hm h) (Uh_mem δ n i _)

/-- **Moving a bottom cap to the right end**, keeping the cup on the last two top points
(`bot_move`). -/
theorem step_bot (n : ℕ) : ∀ (k : ℕ) (d : TLDiagram (n + 1) (n + 1)) (a : ℕ), a + k + 2 = n + 1 →
    partner d.w a = a + 1 → partner d.w (n + 2) = n + 1 →
    ∃ (f : TLDiagram (n + 1) (n + 1)) (c : ℕ), c + 2 = n + 1 ∧ partner f.w c = c + 1 ∧
      partner f.w (c + 3) = c + 2 ∧ capCount f = capCount d ∧
      (End.of (dg (δ := δ) f) ∈ (toEnd δ n).range → End.of (dg (δ := δ) d) ∈ (toEnd δ n).range) := by
  intro k
  induction k with
  | zero =>
    intro d a ha hcap hcup
    exact ⟨d, a, by omega, hcap, by rw [show a + 3 = n + 2 by omega, hcup]; omega, rfl, id⟩
  | succ k ih =>
    intro d a ha hcap hcup
    obtain ⟨e1, he1, hc1, ht1, hn1⟩ := bot_move d (a := a) (by omega) hcap
    have hcup1 : partner e1.w (n + 2) = n + 1 := by
      rw [ht1 _ (by omega) (by omega) (by omega), hcup]
    obtain ⟨f, c, hc, hf1, hf2, hfn, hm⟩ := ih e1 (a + 1) (by omega) hc1 hcup1
    refine ⟨f, c, hc, hf1, hf2, hfn.trans hn1, fun h => ?_⟩
    rw [← dg_comp0 δ he1]
    exact comp_mem δ (Uh_mem δ n a _) (hm h)

/-- **Every diagram is a product of generators** (with no loop), so its basis morphism is in the
image of the bridge. Induction on the number of bottom points on caps. The identity is `toEnd 1`.
Any other diagram has a cup on neighbouring top points (`exists_top_cup`) and a cap on
neighbouring bottom points; move the cup to the last two top points (`step_top`), the cap to the
last two bottom points (`step_bot`), and open the pair (`open_step`): the diagram is then
`(products of generators) · X · U_{n−1} · (products of generators)` with `X` having two fewer
bottom points on caps. -/
theorem dg_mem_range (n : ℕ) (d : TLDiagram (n + 1) (n + 1)) :
    End.of (dg (δ := δ) d) ∈ (toEnd δ n).range := by
  induction hc : capCount d using Nat.strong_induction_on generalizing d with
  | _ c ih =>
    by_cases hid : d = TLDiagram.id (n + 1)
    · rw [hid, ← id_eq_dg]; exact (toEnd δ n).range.one_mem
    obtain ⟨i, hi, hcup⟩ := exists_top_cup d hid
    obtain ⟨e, he1, he2, he3⟩ := step_top δ n (n + 1 - 2 - i) d i (by omega) hcup
    have : ∃ p < n + 1, partner d.w p < n + 1 := by
      by_contra hcon
      push_neg at hcon
      exact hid (eq_id_of_bot d hcon)
    obtain ⟨p, hp, hq⟩ := this
    obtain ⟨a, ha, hcap⟩ := exists_bot_cap e hp ((he2 p hp).mpr hq)
    obtain ⟨f, c', hc', hf1, hf2, hf3, hf4⟩ := step_bot δ n (n + 1 - 2 - a) e a (by omega) hcap he1
    obtain ⟨X, hX, hXc⟩ := open_step f hc' hf1 hf2
    have hce : capCount e = capCount d := capCount_congr he2
    have hXm := ih (capCount X) (by omega) X rfl
    refine he3 (hf4 ?_)
    rw [← dg_comp0 δ hX]
    exact comp_mem δ hXm (Uh_mem δ n c' _)


/-- Coefficients of a finite sum of morphisms. -/
theorem hom_sum_apply {X Y : TLCat K δ} {ι : Type*} (s : Finset ι) (f : ι → (X ⟶ Y))
    (d : TLDiagram X.n Y.n) : (∑ j ∈ s, f j) d = ∑ j ∈ s, f j d :=
  Finset.sum_apply d s f

/-- The coefficients of a basis morphism. -/
theorem dg_apply {n m : ℕ} (d e : TLDiagram n m) : dg (δ := δ) d e = if e = d then 1 else 0 := rfl

/-- Every morphism is the combination of its diagram coefficients. -/
theorem eq_sum_dg {n m : ℕ} (f : obj δ n ⟶ obj δ m) : f = ∑ d, f d • dg (δ := δ) d := by
  funext e
  rw [hom_sum_apply]
  simp only [hom_smul_apply, dg_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq,
    Finset.mem_univ, if_true]

/-- **M4c, surjectivity.** Every endomorphism of `n + 1` in `TLCat` is `toEnd x`: it is a
combination of diagrams, and every diagram is a product of generators (`dg_mem_range`). -/
theorem toEnd_surjective (n : ℕ) : Function.Surjective (toEnd δ n) := by
  intro f
  have key : ∀ d : TLDiagram (n + 1) (n + 1),
      (f.asHom d • End.of (dg (δ := δ) d) : End (obj δ (n + 1))) ∈ (toEnd δ n).range := by
    intro d
    exact (toEnd δ n).range.smul_mem (dg_mem_range δ n d) (f.asHom d)
  have hs := Subalgebra.sum_mem (toEnd δ n).range (t := Finset.univ) fun d _ => key d
  have : f ∈ (toEnd δ n).range := by
    convert hs using 1
    ext1
    rw [End.sum_asHom]
    exact eq_sum_dg δ f.asHom
  exact this


section Bijective

variable (n : ℕ)

/-- A diagram as an element of the endomorphism algebra. -/
abbrev dgE (d : TLDiagram (n + 1) (n + 1)) : End (obj δ (n + 1)) := End.of (dg (δ := δ) d)

/-- The two index sets have the same size, `catalan (n + 1)`: Jones normal forms
(`card_normalIdx`) and planar matchings (`RTL.card_general`). -/
theorem card_normalIdx_eq_diagrams :
    Fintype.card (NormalIdx n) = Fintype.card (TLDiagram (n + 1) (n + 1)) := by
  rw [QOU.MathlibExt.TemperleyLiebNormalIdxCatalan.card_normalIdx, card_general,
    if_pos (by omega), show (n + 1 + (n + 1)) / 2 = n + 1 by omega]

/-- The diagrams, indexed by the normal forms through some bijection, as a linear map. -/
noncomputable def diagLin (σ : NormalIdx n ≃ TLDiagram (n + 1) (n + 1)) :
    (NormalIdx n → K) →ₗ[K] End (obj δ (n + 1)) :=
  Fintype.linearCombination K (fun j => dgE δ n (σ j))

/-- `diagLin` reads off coefficients: the coefficient of the diagram `σ j` is `v j`. -/
theorem diagLin_apply_apply (σ : NormalIdx n ≃ TLDiagram (n + 1) (n + 1)) (v : NormalIdx n → K)
    (j : NormalIdx n) : (diagLin δ n σ v).asHom (σ j) = v j := by
  show (∑ i, v i • dgE δ n (σ i) : End (obj δ (n + 1))).asHom (σ j) = v j
  rw [End.sum_asHom, hom_sum_apply]
  simp only [End.smul_asHom, dgE, hom_smul_apply, dg_apply, σ.apply_eq_iff_eq, mul_ite, mul_one, mul_zero,
    Finset.sum_ite_eq, Finset.mem_univ, if_true]

/-- `diagLin` is injective: the diagrams are a basis of `End(n + 1)`. -/
theorem diagLin_injective (σ : NormalIdx n ≃ TLDiagram (n + 1) (n + 1)) :
    Function.Injective (diagLin δ n σ) := by
  intro v w h
  funext j
  rw [← diagLin_apply_apply δ n σ v j, ← diagLin_apply_apply δ n σ w j, h]

/-- The Jones normal forms, as a linear map onto `TL_{n+1}`. -/
noncomputable def nfLin : (NormalIdx n → K) →ₗ[K] TLFin K δ n :=
  Fintype.linearCombination K (NormalIdx.elt (m := n) δ)

/-- The Jones normal forms span `TL_{n+1}(δ)` (`span_range_elt_eq_top`). -/
theorem nfLin_surjective : Function.Surjective (nfLin δ n) := by
  rw [← LinearMap.range_eq_top, nfLin, Fintype.range_linearCombination,
    QOU.MathlibExt.TemperleyLiebNormalFormSpanning.span_range_elt_eq_top]

/-- **The normal forms followed by the bridge are injective.** The map
`(NormalIdx n → K) → End (n + 1)` is surjective (both factors are), `End (n + 1)` is a finite
module, and it receives an injective linear map from the same source (`diagLin`, the diagram
basis re-indexed by an equivalence of the two Catalan-sized index sets). Over a commutative ring,
a surjective linear map from a module that also injects into a finite target is injective
(Orzech's theorem, `OrzechProperty.injective_of_surjective_of_injective`): a surjection between
free modules of equal finite rank is bijective. -/
theorem comp_injective : Function.Injective ((toEnd δ n).toLinearMap ∘ₗ nfLin δ n) := by
  have hs : Function.Surjective ((toEnd δ n).toLinearMap ∘ₗ nfLin δ n) :=
    (toEnd_surjective δ n).comp (nfLin_surjective δ n)
  have : Module.Finite K (End (obj δ (n + 1))) := Module.Finite.of_surjective _ hs
  let σ := Fintype.equivOfCardEq (card_normalIdx_eq_diagrams n)
  exact OrzechProperty.injective_of_surjective_of_injective (diagLin δ n σ) _
    (diagLin_injective δ n σ) hs

/-- The Jones normal forms are independent: `nfLin` is injective, since `toEnd ∘ nfLin` is. -/
theorem nfLin_injective : Function.Injective (nfLin δ n) := fun a b h =>
  comp_injective δ n (by simp only [LinearMap.comp_apply, h])

/-- **M4c, injectivity.** `toEnd x = toEnd y` with `x = nfLin a`, `y = nfLin b` gives
`(toEnd ∘ nfLin) a = (toEnd ∘ nfLin) b`, hence `a = b`. -/
theorem toEnd_injective : Function.Injective (toEnd δ n) := by
  intro x y h
  obtain ⟨a, rfl⟩ := nfLin_surjective δ n x
  obtain ⟨b, rfl⟩ := nfLin_surjective δ n y
  have : a = b := comp_injective δ n (by simpa using h)
  rw [this]

/-- **M4c: the bridge is an isomorphism**, `TL_{n+1}(δ) ≃ₐ[K] End_{TLCat}(n + 1)`, `eᵢ ↦ Uᵢ`,
over every commutative ring. -/
noncomputable def toEndEquiv : TLFin K δ n ≃ₐ[K] End (obj δ (n + 1)) :=
  AlgEquiv.ofBijective (toEnd δ n) ⟨toEnd_injective δ n, toEnd_surjective δ n⟩

/-- The isomorphism is the bridge. -/
@[simp] theorem toEndEquiv_apply (x : TLFin K δ n) : toEndEquiv δ n x = toEnd δ n x := rfl

/-- **The Jones normal forms are linearly independent**, over every commutative ring. -/
theorem linearIndependent_elt : LinearIndependent K (NormalIdx.elt (m := n) (R := K) δ) := by
  rw [linearIndependent_iff_injective_fintypeLinearCombination]
  exact nfLin_injective δ n

/-- **The Jones normal forms are a basis of `TL_{n+1}(δ)`.** -/
noncomputable def normalBasis : Module.Basis (NormalIdx n) K (TLFin K δ n) :=
  Module.Basis.mk (linearIndependent_elt δ n)
    (QOU.MathlibExt.TemperleyLiebNormalFormSpanning.span_range_elt_eq_top (R := K) δ n).ge

/-- **`dim TL_{n+1}(δ) = catalan (n + 1)`** over every nontrivial commutative ring. -/
theorem finrank_eq_catalan [Nontrivial K] : Module.finrank K (TLFin K δ n) = catalan (n + 1) := by
  rw [Module.finrank_eq_card_basis (normalBasis δ n),
    QOU.MathlibExt.TemperleyLiebNormalIdxCatalan.card_normalIdx]

end Bijective

/-! ## Non-vacuity -/

/-- At `δ = 5/2` over `ℚ` the bridge on four strands is an isomorphism (no hypothesis is needed). -/
example : Function.Bijective (toEnd (5 / 2 : ℚ) 3) := (toEndEquiv _ 3).bijective

/-- `dim_ℚ TL₄(5/2) = catalan 4`. -/
example : Module.finrank ℚ (TLFin ℚ (5 / 2) 3) = catalan 4 := finrank_eq_catalan _ 3

end QOU.HeckeTemperleyLieb.TLRect
