/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.BrionVertexCones

/-!
# The integer-point transform of a rational cone

Let `g₁, …, g_m` be lattice vectors and `K` the cone they span. The product `∏ₖ (1 - z^gₖ)` applied
to the indicator function of the lattice points of `K` is finitely supported (`exists_numerator`).
So the integer-point transform of `K` is a rational function with this denominator, also when the
cone is not simplicial and when it is not pointed. The lattice may be placed by an affine map `p`,
so the same holds for a cone with a rational apex.

In a half-open simplicial cone each factor cuts one coordinate down to an interval of length one.
-/

set_option autoImplicit false

namespace MathlibExt.ConeTransform

open Finset LexMinimalCone GenericConeDecomposition ConeHalfOpenCover LatticeFunctionTorsion
  BrionVertexCones

variable {m : ℕ} {W : Type*} [AddCommGroup W] [Module ℚ W] {A : Type*} [AddCommGroup A]

/-- Coordinates satisfy all inequalities, and those in `J` violate them once lowered by one. -/
def Box (w : Fin m → W) (e : Fin m → ℚ) (F J : Finset (Fin m)) (y : W) : Prop :=
  ∃ a, SuppIn F a ∧ comb w a = y ∧ (∀ k ∈ F, Kept (e k) (a k)) ∧ ∀ k ∈ J, ¬ Kept (e k) (a k - 1)

theorem kept_of_sub_one {γ α : ℚ} (h : Kept γ (α - 1)) : Kept γ α := by
  have : 1 ≤ α := by linarith [h.1]
  exact ⟨by linarith, fun h0 => absurd h0 (by linarith)⟩

theorem le_one_of_not_kept {γ α : ℚ} (h : ¬ Kept γ (α - 1)) : α ≤ 1 := by
  by_contra h1
  have h1 := not_le.1 h1
  exact h ⟨by linarith, fun h0 => absurd h0 (by linarith)⟩

theorem comb_sub_single (w : Fin m → W) (a : Fin m → ℚ) (j : Fin m) :
    comb w (a - Pi.single j 1) = comb w a - w j := by
  rw [comb_sub]; simp [comb, Pi.single_apply]

/-- One factor cuts one coordinate. -/
theorem box_step {w : Fin m → W} {e : Fin m → ℚ} {F J : Finset (Fin m)} (hF : Good w F)
    {j : Fin m} (hj : j ∈ F) (hjJ : j ∉ J) (y : W) :
    ind (Box w e F J) y - ind (Box w e F J) (y - w j) = ind (Box w e F (insert j J)) y := by
  by_cases h1 : Box w e F (insert j J) y
  · obtain ⟨a, ha, rfl, h, h'⟩ := h1
    have h2 : Box w e F (insert j J) (comb w a) := ⟨a, ha, rfl, h, h'⟩
    have h3 : Box w e F J (comb w a) := ⟨a, ha, rfl, h, fun k hk => h' k (mem_insert_of_mem hk)⟩
    rw [ind_of h2, ind_of h3, ind_of_not, sub_zero]
    rintro ⟨b, hb, hby, hbk, -⟩
    have he : SuppIn F (Pi.single j (1 : ℚ)) := fun k hk => by
      rw [Pi.single_eq_of_ne]; rintro rfl; exact hk hj
    obtain rfl := coords_unique hF hb (ha.sub he) (by rw [hby, comb_sub_single])
    exact h' j (mem_insert_self _ _) (by simpa using hbk j hj)
  · rw [ind_of_not h1, sub_eq_zero]
    refine ind_congr ⟨?_, ?_⟩
    · rintro ⟨a, ha, rfl, h, h'⟩
      have hkept : Kept (e j) (a j - 1) := by
        by_contra hk
        refine h1 ⟨a, ha, rfl, h, fun k hkJ => ?_⟩
        rcases mem_insert.1 hkJ with rfl | hkJ
        · exact hk
        · exact h' k hkJ
      refine ⟨a - Pi.single j 1, fun k hk => ?_, comb_sub_single w a j, fun k hkF => ?_,
        fun k hkJ => ?_⟩
      · have : k ≠ j := by rintro rfl; exact hk hj
        simp [ha k hk, this]
      · by_cases hkj : k = j
        · subst hkj; simpa using hkept
        · simpa [hkj] using h k hkF
      · have : k ≠ j := by rintro rfl; exact hjJ hkJ
        simpa [this] using h' k hkJ
    · rintro ⟨a, ha, hay, h, h'⟩
      refine ⟨a + Pi.single j 1, fun k hk => ?_, ?_, fun k hkF => ?_, fun k hkJ => ?_⟩
      · have : k ≠ j := by rintro rfl; exact hk hj
        simp [ha k hk, this]
      · rw [comb_add, hay]; simp [comb, Pi.single_apply]
      · by_cases hkj : k = j
        · subst hkj; exact kept_of_sub_one (by simpa using h k hkF)
        · simpa [hkj] using h k hkF
      · have : k ≠ j := by rintro rfl; exact hjJ hkJ
        simpa [this] using h' k hkJ

variable {g : Fin m → A} (p : A → W)

/-- The product over a good set cuts the cone down to a box. -/
theorem act_prod_box {w : Fin m → W} (hg : ∀ x k, p (x - g k) = p x - w k) {e : Fin m → ℚ}
    {F : Finset (Fin m)} (hF : Good w F) (J : Finset (Fin m)) (hJ : J ⊆ F) :
    act (∏ k ∈ J, (1 - mon (g k))) (fun x => ind (Box w e F ∅) (p x)) =
      fun x => ind (Box w e F J) (p x) := by
  induction J using Finset.induction_on with
  | empty => rw [prod_empty, map_one]; rfl
  | insert j J hj ih =>
    rw [prod_insert hj, act_mul, ih ((subset_insert _ _).trans hJ)]
    funext x
    rw [act_one_sub_mon, hg]
    exact box_step hF (hJ (mem_insert_self _ _)) hj _

omit [AddCommGroup A] in
/-- A function with finite support, as an element of the group ring. -/
theorem exists_coe_of_finite {f : A → ℤ} (h : {x | f x ≠ 0}.Finite) :
    ∃ N : AddMonoidAlgebra ℤ A, f = fun x => N.coeff x :=
  ⟨AddMonoidAlgebra.ofCoeff (Finsupp.ofSupportFinite f h), rfl⟩

/-- Lattice points of the zonotope `Σₖ [0, 1] wₖ` over `J`. -/
def InZonotope (w : Fin m → W) (J : Finset (Fin m)) (y : W) : Prop :=
  ∃ a : Fin m → ℚ, SuppIn J a ∧ (∀ k, 0 ≤ a k ∧ a k ≤ 1) ∧ comb w a = y

/-- Each further factor enlarges the support by one segment. -/
theorem inZonotope_of_act {w : Fin m → W} (hg : ∀ x k, p (x - g k) = p x - w k) {F : Finset (Fin m)}
    {f : A → ℤ} (hf : ∀ x, f x ≠ 0 → InZonotope w F (p x)) (J : Finset (Fin m))
    (hJ : Disjoint J F) (x : A) (hx : act (∏ k ∈ J, (1 - mon (g k))) f x ≠ 0) :
    InZonotope w (J ∪ F) (p x) := by
  induction J using Finset.induction_on generalizing x with
  | empty =>
    rw [prod_empty, map_one] at hx
    simpa using hf x hx
  | insert j J hj ih =>
    have hJ' : Disjoint J F := hJ.mono_left (subset_insert _ _)
    have hjF : j ∉ J ∪ F := fun h => (mem_union.1 h).elim hj
      (disjoint_left.1 hJ (mem_insert_self _ _))
    rw [prod_insert hj, act_mul, act_one_sub_mon] at hx
    rw [insert_union]
    by_cases h0 : act (∏ k ∈ J, (1 - mon (g k))) f x = 0
    · rw [h0, zero_sub, neg_ne_zero] at hx
      obtain ⟨a, ha, ha1, hax⟩ := ih hJ' _ hx
      refine ⟨a + Pi.single j 1, fun k hk => ?_, fun k => ?_, ?_⟩
      · obtain ⟨h1, h2⟩ := not_or.1 (mt mem_insert.2 hk)
        simp [ha k h2, h1]
      · by_cases hkj : k = j
        · subst hkj; simp [ha k hjF]
        · simpa [hkj] using ha1 k
      · rw [comb_add, hax, hg]; simp [comb, Pi.single_apply]
    · obtain ⟨a, ha, h⟩ := ih hJ' x h0
      exact ⟨a, fun k hk => ha k fun h => hk (mem_insert_of_mem h), h⟩

/-- **The transform of a rational cone.** The product `∏ₖ (1 - z^gₖ)` makes the indicator function
of the lattice points of the cone finitely supported, with support in the zonotope of the `gₖ`. -/
theorem exists_numerator {w : Fin m → W} (hg : ∀ x k, p (x - g k) = p x - w k)
    (hfin : {x | InZonotope w univ (p x)}.Finite) :
    ∃ N : AddMonoidAlgebra ℤ A,
      act (∏ k, (1 - mon (g k))) (fun x => ind (InCone w) (p x)) = (fun x => N.coeff x) ∧
        ∀ x, N.coeff x ≠ 0 → InZonotope w univ (p x) := by
  obtain ⟨c, G, -, hG, hcov⟩ := exists_cover w
  choose! e he using fun F hF => (hG F hF).2
  have hsum : (fun x => ind (InCone w) (p x)) =
      ∑ F ∈ G, fun x => ind (HalfOpenAt w F (comb w c)) (p x) := by
    funext x
    rw [Finset.sum_apply]
    by_cases hx : InCone w (p x)
    · obtain ⟨F, hF, hFx⟩ := (hcov _).1 hx
      rw [sum_eq_single_of_mem F hF fun F' hF' hne => ind_of_not fun h =>
        hne (halfOpenAt_unique (hG F' hF').1 (hG F hF).1 h hFx), ind_of hx, ind_of hFx]
    · rw [ind_of_not hx,
        sum_eq_zero fun F hF => ind_of_not fun h => hx ((hcov _).2 ⟨F, hF, h⟩)]
  have hone : ∀ F ∈ G, ∀ x, act (∏ k, (1 - mon (g k)))
      (fun x => ind (HalfOpenAt w F (comb w c)) (p x)) x ≠ 0 → InZonotope w univ (p x) := by
    intro F hF x hx
    have h1 : (fun x => ind (HalfOpenAt w F (comb w c)) (p x)) =
        fun x => ind (Box w (e F) F ∅) (p x) := funext fun x => by
      refine ind_congr ?_
      rw [← (he F hF).2, halfOpenAt_iff_part (hG F hF).1 (he F hF).1]
      exact exists_congr fun a => by simp
    rw [h1, ← prod_sdiff (subset_univ F), act_mul,
      act_prod_box p hg (hG F hF).1 F subset_rfl] at hx
    have hbox : ∀ x, ind (Box w (e F) F F) (p x) ≠ 0 → InZonotope w F (p x) := fun x hx => by
      obtain ⟨a, ha, hax, h, h'⟩ : Box w (e F) F F (p x) := by
        by_contra hcon; exact hx (ind_of_not hcon)
      refine ⟨a, ha, fun k => ?_, hax⟩
      by_cases hk : k ∈ F
      · exact ⟨(h k hk).1, le_one_of_not_kept (h' k hk)⟩
      · simp [ha k hk]
    have h2 := inZonotope_of_act p hg hbox (univ \ F) sdiff_disjoint x hx
    rwa [sdiff_union_of_subset (subset_univ F)] at h2
  have hsupp : ∀ x, act (∏ k, (1 - mon (g k))) (fun x => ind (InCone w) (p x)) x ≠ 0 →
      InZonotope w univ (p x) := fun x hx => by
    rw [hsum, map_sum, Finset.sum_apply] at hx
    obtain ⟨F, hF, h⟩ := exists_ne_zero_of_sum_ne_zero hx
    exact hone F hF x h
  obtain ⟨N, hN⟩ := exists_coe_of_finite (hfin.subset hsupp)
  exact ⟨N, hN, fun x hx => hsupp x (by rw [hN]; exact hx)⟩

end MathlibExt.ConeTransform
