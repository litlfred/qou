/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.VectorMove

set_option autoImplicit false

/-!
# Piecewise-linear movements of space

A **movement** is a family of bijections `F t` of space, `t ∈ ℝ`, that starts at the identity and is piecewise linear in `(t, x)`
together. It fixes a set `U` if no `F t` moves a point of `U`.

* `IsFlow F U` — `F` is a movement that fixes `U`; `IsFlow.trans`, `IsFlow.conj`, `IsFlow.exists_iterate`.
* `IsShift F` — each `F t` is a shift; a shift moves each link to a Δ-equivalent one (`IsShift.deltaEquiv` in `Split.lean`).
* `Tame g` — `g` is a piecewise-linear function that changes by at most a constant times the distance.
* `exists_flow` — a displacement `v` that shortens distances gives a movement from the identity to `x ↦ x + v x`. The map `F t` uses
  the displacement whose coordinates are those of `v`, cut off at height `S * t`. *Why:* the cut-off is a minimum and a maximum, so the
  family is piecewise linear in `(t, x)`, and it still shortens distances, so each `F t` is a bijection.
* `exists_push` — a small ball moves along a segment, and a closed set that misses the segment stays fixed.
-/

namespace QOU.MathlibExt.PL

open Set Topology

section Flow

/-- A **shift**: a bijection of space composed of steps `x ↦ x + v x`, where `v` is piecewise linear and shortens distances, and of such
bijections seen through a piecewise-linear homeomorphism. Such a step moves each point on a straight line, and the maps
`x ↦ x + θ • v x` on the way are bijections too. -/
inductive IsShift : ((Fin 3 → ℝ) ≃ (Fin 3 → ℝ)) → Prop
  | refl : IsShift (Equiv.refl _)
  | step (F : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)) (v : (Fin 3 → ℝ) → Fin 3 → ℝ) (c : ℝ) (hF : ∀ x, F x = x + v x) (hPL : IsPL ℝ F) (hc : 0 ≤ c)
      (hc1 : c < 1) (hv : ∀ x y, ‖v x - v y‖ ≤ c * ‖x - y‖) : IsShift F
  | trans {F G : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} (hF : IsShift F) (hG : IsShift G) : IsShift (F.trans G)
  | conj {F H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} (hF : IsShift F) (hH : IsPLHomeo ℝ H) : IsShift ((H.trans F).trans H.symm)

lemma IsShift.isPL {F : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} (h : IsShift F) : IsPL ℝ F := by
  induction h with
  | refl => exact IsPL.id ℝ
  | step _ _ _ _ h => exact h
  | trans _ _ h1 h2 => exact h2.comp h1
  | conj _ hH h1 => exact hH.isPL_symm.comp (h1.comp hH.isPL)

/-- A **piecewise-linear movement** of space from the identity that fixes `U`. -/
structure IsFlow (F : ℝ → (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)) (U : Set (Fin 3 → ℝ)) : Prop where
  pl : IsPL ℝ fun p : ℝ × (Fin 3 → ℝ) => F p.1 p.2
  zero : ∀ x, F 0 x = x
  fix : ∀ t, ∀ x ∈ U, F t x = x
  shift : ∀ t, IsShift (F t)

lemma IsFlow.mono {F : ℝ → (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} {U V : Set (Fin 3 → ℝ)} (h : IsFlow F U) (hV : V ⊆ U) : IsFlow F V :=
  ⟨h.pl, h.zero, fun t x hx => h.fix t x (hV hx), h.shift⟩

lemma isFlow_refl (U : Set (Fin 3 → ℝ)) : IsFlow (fun _ => Equiv.refl _) U := ⟨IsPL.snd ℝ, fun _ => rfl, fun _ _ _ => rfl, fun _ => .refl⟩

/-- Two movements at the same time, the second applied to the result of the first. -/
lemma IsFlow.trans {F G : ℝ → (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} {U : Set (Fin 3 → ℝ)} (hF : IsFlow F U) (hG : IsFlow G U) : IsFlow (fun t => (F t).trans (G t)) U where
  pl := hG.pl.comp ((IsPL.fst ℝ).prodMk hF.pl)
  zero x := by simp [hF.zero, hG.zero]
  fix t x hx := by simp [hF.fix t x hx, hG.fix t x hx]
  shift t := (hF.shift t).trans (hG.shift t)

/-- A movement seen through a piecewise-linear homeomorphism. -/
lemma IsFlow.conj {F : ℝ → (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} {U : Set (Fin 3 → ℝ)} (hF : IsFlow F U) {H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} (hH : IsPLHomeo ℝ H) :
    IsFlow (fun t => (H.trans (F t)).trans H.symm) (H ⁻¹' U) where
  pl := hH.isPL_symm.comp (hF.pl.comp ((IsPL.fst ℝ).prodMk (hH.isPL.comp (IsPL.snd ℝ))))
  zero x := by simp [hF.zero]
  fix t x hx := by simp [hF.fix t _ hx]
  shift t := (hF.shift t).conj hH

lemma IsFlow.exists_iterate {F : ℝ → (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} {U : Set (Fin 3 → ℝ)} (hF : IsFlow F U) (N : ℕ) :
    ∃ G : ℝ → (Fin 3 → ℝ) ≃ (Fin 3 → ℝ), IsFlow G U ∧ ∀ x, G 1 x = (F 1)^[N] x := by
  induction N with
  | zero => exact ⟨_, isFlow_refl U, fun _ => rfl⟩
  | succ N ih =>
    obtain ⟨G, h1, h2⟩ := ih
    exact ⟨_, h1.trans hF, fun x => by rw [Equiv.trans_apply, h2, Function.iterate_succ_apply']⟩

end Flow

/-! ### Tame functions -/

/-- A piecewise-linear function that changes by at most a constant times the distance. -/
def Tame (g : (Fin 3 → ℝ) → ℝ) : Prop := IsPL ℝ g ∧ ∃ L, 0 ≤ L ∧ ∀ x y, |g x - g y| ≤ L * ‖x - y‖

namespace Tame

variable {f g : (Fin 3 → ℝ) → ℝ}

lemma affine (g : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) : Tame g :=
  ⟨IsPL.affine ℝ g, slope g, slope_nonneg g, fun x y => abs_sub_le_iff.2
    ⟨by linarith [le_slope g x y], by rw [norm_sub_rev]; linarith [le_slope g y x]⟩⟩

lemma const (c : ℝ) : Tame fun _ => c := ⟨IsPL.const ℝ c, 0, le_rfl, fun x y => by simp⟩

lemma max (hf : Tame f) (hg : Tame g) : Tame fun x => Max.max (f x) (g x) := by
  obtain ⟨h1, L, hL, h2⟩ := hf
  obtain ⟨h3, M, hM, h4⟩ := hg
  refine ⟨h1.max h3, L + M, by positivity, fun x y => (abs_max_sub_max_le_max _ _ _ _).trans (max_le ?_ ?_)⟩ <;>
    nlinarith [h2 x y, h4 x y, norm_nonneg (x - y)]

lemma min (hf : Tame f) (hg : Tame g) : Tame fun x => Min.min (f x) (g x) := by
  obtain ⟨h1, L, hL, h2⟩ := hf
  obtain ⟨h3, M, hM, h4⟩ := hg
  refine ⟨h1.min h3, L + M, by positivity, fun x y => (abs_min_sub_min_le_max _ _ _ _).trans (max_le ?_ ?_)⟩ <;>
    nlinarith [h2 x y, h4 x y, norm_nonneg (x - y)]

lemma mul_const (hf : Tame f) (c : ℝ) : Tame fun x => f x * c := by
  obtain ⟨h1, L, hL, h2⟩ := hf
  refine ⟨h1.smul_const c, L * |c|, by positivity, fun x y => ?_⟩
  rw [← sub_mul, abs_mul]
  nlinarith [h2 x y, abs_nonneg c]

lemma add_const (hf : Tame f) (c : ℝ) : Tame fun x => f x + c := by
  obtain ⟨h1, L, hL, h2⟩ := hf
  exact ⟨h1.add (IsPL.const ℝ c), L, hL, fun x y => by simpa using h2 x y⟩

lemma fold_min {ι : Type} (s : Finset ι) (c : ℝ) {h : ι → (Fin 3 → ℝ) → ℝ} (hh : ∀ i, Tame (h i)) :
    Tame fun x => s.fold Min.min c fun i => h i x := by
  induction s using Finset.cons_induction with
  | empty => exact const c
  | cons a s ha ih => simpa only [Finset.fold_cons] using (hh a).min ih

/-- Finitely many tame functions have a common constant. -/
lemma exists_common {v : Fin 3 → (Fin 3 → ℝ) → ℝ} (h : ∀ j, Tame (v j)) :
    ∃ L, 0 ≤ L ∧ ∀ j x y, |v j x - v j y| ≤ L * ‖x - y‖ := by
  choose _ L hL h2 using h
  refine ⟨∑ j, L j, Finset.sum_nonneg fun j _ => hL j, fun j x y => (h2 j x y).trans ?_⟩
  exact mul_le_mul_of_nonneg_right (Finset.single_le_sum (fun j _ => hL j) (Finset.mem_univ j)) (norm_nonneg _)

end Tame

/-! ### The movement of a displacement -/

/-- The number `a`, cut off at height `s`. -/
def cut (s a : ℝ) : ℝ := max (-s) (min s a)

lemma cut_eq {s a : ℝ} (h : |a| ≤ s) : cut s a = a := by
  obtain ⟨h1, h2⟩ := abs_le.1 h
  rw [cut, min_eq_right h2, max_eq_right h1]

lemma abs_cut_sub_le (s a b : ℝ) : |cut s a - cut s b| ≤ |a - b| := by
  refine (abs_max_sub_max_le_max _ _ _ _).trans (max_le (by simp) ((abs_min_sub_min_le_max _ _ _ _).trans (max_le (by simp) le_rfl)))

/-- A map to `ℝ³` with piecewise-linear coordinates is piecewise linear. -/
lemma isPL_pi {E : Type} [AddCommGroup E] [Module ℝ E] {f : E → Fin 3 → ℝ} (h : ∀ j, IsPL ℝ fun x => f x j) : IsPL ℝ f := by
  have := (((h 0).smul_const (Pi.single 0 1 : Fin 3 → ℝ)).add ((h 1).smul_const (Pi.single 1 1 : Fin 3 → ℝ))).add
    ((h 2).smul_const (Pi.single 2 1 : Fin 3 → ℝ))
  convert this using 1
  funext x j
  fin_cases j <;> simp

/-- **A displacement that shortens distances gives a movement.** At time `1` it is `x ↦ x + v x` wherever the coordinates of `v` are at
most `S`, and it fixes the points at which `v` vanishes. -/
theorem exists_flow {v : (Fin 3 → ℝ) → Fin 3 → ℝ} (hv : ∀ j, IsPL ℝ fun x => v x j) {c : ℝ} (hc : 0 ≤ c) (hc1 : c < 1)
    (h : ∀ j x y, |v x j - v y j| ≤ c * ‖x - y‖) (S : ℝ) (hS : 0 ≤ S) :
    ∃ F : ℝ → (Fin 3 → ℝ) ≃ (Fin 3 → ℝ), IsFlow F {x | v x = 0} ∧ ∀ x, (∀ j, |v x j| ≤ S) → F 1 x = x + v x := by
  have hl : ∀ (t : ℝ) (x y : Fin 3 → ℝ), ‖(fun j => cut (S * max 0 t) (v x j)) - fun j => cut (S * max 0 t) (v y j)‖ ≤ c * ‖x - y‖ :=
    fun t x y => (pi_norm_le_iff_of_nonneg (by positivity)).2 fun j => by
      rw [Pi.sub_apply, Real.norm_eq_abs]
      exact (abs_cut_sub_le _ _ _).trans (h j x y)
  have hpl : IsPL ℝ fun p : ℝ × (Fin 3 → ℝ) => p.2 + fun j => cut (S * max 0 p.1) (v p.2 j) := by
    refine (IsPL.snd ℝ).add (isPL_pi fun j => ?_)
    have h1 : IsPL ℝ fun p : ℝ × (Fin 3 → ℝ) => S * max 0 p.1 := by
      simpa only [smul_eq_mul, mul_comm] using ((IsPL.const ℝ (0 : ℝ)).max (IsPL.fst ℝ (E := ℝ) (F := Fin 3 → ℝ))).smul_const S
    exact h1.neg.max (h1.min ((hv j).comp (IsPL.snd ℝ)))
  refine ⟨fun t => Equiv.ofBijective _ (bijective_add hc hc1 (hl t)), ⟨hpl, fun x => ?_, fun t x hx => ?_, fun t =>
    .step _ (fun x j => cut (S * max 0 t) (v x j)) c (fun _ => rfl) (hpl.comp ((IsPL.const ℝ t).prodMk (IsPL.id ℝ))) hc hc1 (hl t)⟩,
    fun x hx => ?_⟩
  · funext j
    simp [cut]
  · have hx : v x = 0 := hx
    funext j
    have : cut (S * max 0 t) 0 = 0 := cut_eq (by rw [abs_zero]; positivity)
    simp [hx, this]
  · funext j
    simp [cut_eq (hx j)]

/-! ### Pushing a small ball along a segment -/

/-- A function that is `1` on the cube of radius `1` and `0` outside the cube of radius `2`. -/
def cubeBump (x : Fin 3 → ℝ) : ℝ := Finset.univ.fold min 1 fun j : Fin 3 => max 0 (min (2 - x j) (2 + x j))

lemma tame_bump : Tame cubeBump := by
  refine Tame.fold_min _ _ fun j => (Tame.const 0).max (Tame.min ?_ ?_)
  · have := ((Tame.affine (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) j).toAffineMap).mul_const (-1)).add_const 2
    convert this using 2; simp; ring
  · have := (Tame.affine (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) j).toAffineMap).add_const 2
    convert this using 2; simp; ring

lemma bump_eq_one {x : Fin 3 → ℝ} (h : ‖x‖ ≤ 1) : cubeBump x = 1 := by
  refine le_antisymm (Finset.fold_min_le _ |>.2 (Or.inl le_rfl)) (Finset.le_fold_min _ |>.2 ⟨le_rfl, fun j _ => ?_⟩)
  obtain ⟨h1, h2⟩ := abs_le.1 ((norm_le_pi_norm x j).trans h)
  exact le_max_of_le_right (le_min (by linarith) (by linarith))

lemma bump_eq_zero {x : Fin 3 → ℝ} (h : 2 ≤ ‖x‖) : cubeBump x = 0 := by
  refine le_antisymm ?_ (Finset.le_fold_min _ |>.2 ⟨zero_le_one, fun j _ => le_max_left _ _⟩)
  by_contra hcon
  have h1 : ∀ j, |x j| < 2 := fun j => by
    by_contra h2
    refine hcon (Finset.fold_min_le _ |>.2 (Or.inr ⟨j, Finset.mem_univ j, max_le le_rfl ?_⟩))
    rcases le_abs.1 (not_lt.1 h2) with h3 | h3
    · exact min_le_of_left_le (by linarith)
    · exact min_le_of_right_le (by linarith)
  exact absurd ((pi_norm_lt_iff two_pos).2 h1) (not_lt.2 h)

/-- **A small ball moves along a segment.** A closed set `K` that misses the segment `[p, q]` has a neighbourhood that stays fixed. -/
theorem exists_push {p q : Fin 3 → ℝ} {K : Set (Fin 3 → ℝ)} (hK : IsClosed K) (h : Disjoint (segment ℝ p q) K) :
    ∃ (F : ℝ → (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)) (V : Set (Fin 3 → ℝ)), IsOpen V ∧ K ⊆ V ∧ IsFlow F V ∧
      ∀ᶠ x in 𝓝 p, F 1 x = x + (q - p) := by
  have hs := (Set.toFinite {p, q}).isCompact_convexHull ℝ
  rw [convexHull_pair] at hs
  obtain ⟨δ, hδ, hd⟩ := h.exists_thickenings hs hK
  set V := Metric.thickening δ K with hV
  have far : ∀ x ∈ V, ∀ z ∈ segment ℝ p q, δ ≤ ‖x - z‖ := fun x hx z hz => by
    by_contra hcon
    exact Set.disjoint_left.1 hd (Metric.mem_thickening_iff.2 ⟨z, hz, by rw [dist_eq_norm]; exact not_le.1 hcon⟩) hx
  obtain ⟨-, L, hL, hb⟩ := tame_bump
  set r := δ / 2 with hr
  have hr0 : 0 < r := by positivity
  obtain ⟨N, hN⟩ := exists_nat_gt (L * r⁻¹ * ‖q - p‖)
  have hN0 : (0 : ℝ) < N := lt_of_le_of_lt (by positivity) hN
  set w := (N : ℝ)⁻¹ • (q - p) with hw
  have hwn : (L * r⁻¹ * ‖w‖) < 1 := by
    rw [hw, norm_smul, norm_inv, Real.norm_of_nonneg hN0.le]
    calc _ = (N : ℝ)⁻¹ * (L * r⁻¹ * ‖q - p‖) := by ring
      _ < (N : ℝ)⁻¹ * N := by gcongr
      _ = 1 := inv_mul_cancel₀ hN0.ne'
  -- one step
  have step : ∀ z ∈ segment ℝ p q, ∃ F : ℝ → (Fin 3 → ℝ) ≃ (Fin 3 → ℝ), IsFlow F V ∧ ∀ x, ‖x - z‖ ≤ r → F 1 x = x + w := by
    intro z hz
    have hpl : IsPL ℝ fun x : Fin 3 → ℝ => cubeBump (r⁻¹ • (x - z)) := by
      have h2 : IsPL ℝ fun x : Fin 3 → ℝ => r⁻¹ • (x - z) :=
        ((IsPL.linear ℝ (r⁻¹ • (LinearMap.id : (Fin 3 → ℝ) →ₗ[ℝ] _))).comp ((IsPL.id ℝ).sub (IsPL.const ℝ z)))
      exact tame_bump.1.comp h2
    obtain ⟨F, h1, h2⟩ := exists_flow (v := fun x => cubeBump (r⁻¹ • (x - z)) • w) (fun j => hpl.smul_const (w j)) (by positivity) hwn
      (fun j x y => by
        simp only [Pi.smul_apply, smul_eq_mul]
        rw [← sub_mul, abs_mul]
        have h3 := hb (r⁻¹ • (x - z)) (r⁻¹ • (y - z))
        rw [← smul_sub, sub_sub_sub_cancel_right, norm_smul, norm_inv, Real.norm_of_nonneg hr0.le] at h3
        calc _ ≤ L * (r⁻¹ * ‖x - y‖) * ‖w‖ := mul_le_mul h3 (norm_le_pi_norm w j) (abs_nonneg _) (by positivity)
          _ = _ := by ring) ‖w‖ (norm_nonneg w)
    refine ⟨F, h1.mono fun x hx => ?_, fun x hx => ?_⟩
    · have : cubeBump (r⁻¹ • (x - z)) = 0 := bump_eq_zero (by
        rw [norm_smul, norm_inv, Real.norm_of_nonneg hr0.le, inv_mul_eq_div, le_div_iff₀ hr0]
        linarith [far x hx z hz])
      simp [this]
    · have : cubeBump (r⁻¹ • (x - z)) = 1 := bump_eq_one (by
        rw [norm_smul, norm_inv, Real.norm_of_nonneg hr0.le, inv_mul_eq_div, div_le_one hr0]; exact hx)
      rw [h2 x fun j => by rw [this, one_smul]; exact norm_le_pi_norm w j, this, one_smul]
  -- all steps
  have all : ∀ k : ℕ, k ≤ N → ∃ F : ℝ → (Fin 3 → ℝ) ≃ (Fin 3 → ℝ), IsFlow F V ∧ ∀ x, ‖x - p‖ ≤ r → F 1 x = x + (k : ℝ) • w := by
    intro k
    induction k with
    | zero => exact fun _ => ⟨_, isFlow_refl V, fun x _ => by simp⟩
    | succ k ih =>
      intro hk
      obtain ⟨F, h1, h2⟩ := ih (by omega)
      obtain ⟨G, h3, h4⟩ := step (p + (k : ℝ) • w) (by
        rw [segment_eq_image']
        refine ⟨k * (N : ℝ)⁻¹, ⟨by positivity, ?_⟩, by simp only [hw, smul_smul]⟩
        rw [← div_eq_mul_inv, div_le_one hN0]
        exact_mod_cast (by omega : k ≤ N))
      refine ⟨_, h1.trans h3, fun x hx => ?_⟩
      rw [Equiv.trans_apply, h2 x hx, h4 _ (by rwa [add_sub_add_right_eq_sub]), Nat.cast_succ, add_smul, one_smul, add_assoc]
  obtain ⟨F, h1, h2⟩ := all N le_rfl
  refine ⟨F, V, Metric.isOpen_thickening, Metric.self_subset_thickening hδ K, h1, ?_⟩
  filter_upwards [Metric.closedBall_mem_nhds p hr0] with x hx
  rw [h2 x (by rwa [← dist_eq_norm]), hw, smul_smul, mul_inv_cancel₀ hN0.ne', one_smul]

end QOU.MathlibExt.PL
