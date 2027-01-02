/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Separator
import Mathlib.Topology.MetricSpace.Contracting

set_option autoImplicit false

/-!
# Small moves of all vertices of a complex

`exists_vector_move`: let simplices in space meet properly, with vertices `p v`. For all small `t ≥ 0` a
piecewise-linear homeomorphism of space carries the simplices to those with vertices `p v + t • d v`, and it
is affine on each of them. The directions `d v` are arbitrary.

The affine extension of `d` over the simplices is the restriction of a map `G` of space whose coordinates are
minima of maxima of affine functions. Then `x ↦ x + t • G x` is the homeomorphism: for small `t` the
map `t • G` shortens distances, so this is a bijection, and so is each of its affine pieces.
-/

namespace QOU.MathlibExt.PL

open Finset

/-- The identity plus a map that shortens distances is a bijection. -/
lemma bijective_add {G : (Fin 3 → ℝ) → Fin 3 → ℝ} {c : ℝ} (hc : 0 ≤ c) (hc1 : c < 1)
    (h : ∀ x y, ‖G x - G y‖ ≤ c * ‖x - y‖) : Function.Bijective fun x => x + G x := by
  constructor
  · intro x y e
    have e1 : x - y = G y - G x := by
      have : x + G x = y + G y := e
      rw [sub_eq_sub_iff_add_eq_add, this, add_comm]
    have h1 := h y x
    rw [← e1, ← neg_sub x y, norm_neg] at h1
    have h2 : ‖x - y‖ = 0 := by nlinarith [norm_nonneg (x - y)]
    exact sub_eq_zero.1 (norm_eq_zero.1 h2)
  · intro y
    have hk : ContractingWith ⟨c, hc⟩ fun x => y - G x :=
      ⟨hc1, LipschitzWith.of_dist_le_mul fun a b => by
        rw [dist_eq_norm, dist_eq_norm, sub_sub_sub_cancel_left, norm_sub_rev]; exact h a b⟩
    refine ⟨hk.fixedPoint, ?_⟩
    have := hk.fixedPoint_isFixedPt
    change y - G _ = _ at this
    exact (sub_eq_iff_eq_add.1 this).symm

/-- The slope of an affine function. -/
def slope (g : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) : ℝ := ∑ a, |g.linear (Pi.single a 1)|

lemma slope_nonneg (g : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) : 0 ≤ slope g := sum_nonneg fun _ _ => abs_nonneg _

lemma le_slope (g : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (x y : Fin 3 → ℝ) : g x ≤ g y + slope g * ‖x - y‖ := by
  have h1 : g x = g y + g.linear (x - y) := by
    rw [affine_apply_eq ℝ g x, affine_apply_eq ℝ g y, map_sub]; ring
  rw [h1, LinearMap.pi_apply_eq_sum_univ g.linear (x - y), slope, sum_mul]
  refine add_le_add le_rfl (sum_le_sum fun a _ => ?_)
  rw [smul_eq_mul]
  have e : (fun j => if a = j then (1 : ℝ) else 0) = Pi.single a 1 := by
    ext j; simp [Pi.single_apply, eq_comm]
  rw [e]
  refine (le_abs_self _).trans ?_
  rw [abs_mul, mul_comm]
  exact mul_le_mul_of_nonneg_left (norm_le_pi_norm (x - y) a) (abs_nonneg _)

variable {ι κ : Type} [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ]

lemma lattice_le_add {b : ι → κ → (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} {x y : Fin 3 → ℝ} {d : ℝ}
    (h : ∀ i j, b i j x ≤ b i j y + d) : lattice b x ≤ lattice b y + d := by
  obtain ⟨-, i, h2⟩ := (lattice_eq_iff b y _).1 rfl
  obtain ⟨h1, -⟩ := (lattice_eq_iff b x _).1 rfl
  obtain ⟨j, hj⟩ := h1 i
  exact hj.trans ((h i j).trans (add_le_add (h2 j) le_rfl))

/-- Some function of the family gives the value. -/
lemma exists_lattice_eq (b : ι → κ → (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (x : Fin 3 → ℝ) :
    ∃ i j, (∀ i', ∃ j', b i j x ≤ b i' j' x) ∧ ∀ j', b i j' x ≤ b i j x := by
  obtain ⟨h1, i, h2⟩ := (lattice_eq_iff b x _).1 rfl
  obtain ⟨j, hj⟩ := h1 i
  have e := le_antisymm (h2 j) hj
  exact ⟨i, j, fun i' => by rw [e]; exact h1 i', fun j' => by rw [e]; exact h2 j'⟩

/-- **A bijection with finitely many affine pieces, each itself a bijection, is a piecewise-linear
homeomorphism.** -/
lemma isPLHomeo_of_pieces {H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} {ι : Type} [Fintype ι] {K : ι → Set (Fin 3 → ℝ)}
    {A : ι → (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ)} (hK : ∀ i, IsPolyhedron ℝ (K i)) (hc : ∀ x, ∃ i, x ∈ K i)
    (hA : ∀ i, ∀ x ∈ K i, H x = A i x) (hb : ∀ i, Function.Bijective (A i)) : IsPLHomeo ℝ H := by
  refine ⟨⟨ι, inferInstance, K, A, hK, Set.eq_univ_of_forall fun x => Set.mem_iUnion.2 (hc x), fun i x hx => hA i x hx⟩,
    ι, inferInstance, fun i => (AffineEquiv.ofBijective (hb i)).symm.toAffineMap ⁻¹' K i,
    fun i => (AffineEquiv.ofBijective (hb i)).symm.toAffineMap, fun i => (hK i).preimage _, ?_, fun i y hy => ?_⟩
  · refine Set.eq_univ_of_forall fun y => ?_
    obtain ⟨i, hi⟩ := hc (H.symm y)
    refine Set.mem_iUnion.2 ⟨i, ?_⟩
    have : y = AffineEquiv.ofBijective (hb i) (H.symm y) := by
      rw [AffineEquiv.ofBijective_apply, ← hA i _ hi, H.apply_symm_apply]
    change (AffineEquiv.ofBijective (hb i)).symm y ∈ K i
    rw [this, AffineEquiv.symm_apply_apply]; exact hi
  · change H.symm y = (AffineEquiv.ofBijective (hb i)).symm y
    rw [Equiv.symm_apply_eq]
    refine Eq.trans ?_ (hA i _ hy).symm
    exact ((AffineEquiv.ofBijective (hb i)).apply_symm_apply y).symm

/-- The map with coordinates `t * g k`. -/
noncomputable def coordMap (g : Fin 3 → (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (t : ℝ) : (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ) :=
  AffineMap.pi fun k => t • g k

variable {V : Type} [Fintype V] [DecidableEq V] {p : V → Fin 3 → ℝ} {s : κ → Finset V}

/-- **Small moves of the vertices of a complex, in any directions, come from piecewise-linear homeomorphisms
of space.** -/
theorem exists_vector_move (h : ∀ i j, MeetsProperly p (s i) (s j)) (d : V → Fin 3 → ℝ) :
    ∃ δ > 0, ∀ t : ℝ, 0 ≤ t → t < δ → ∃ H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ), IsPLHomeo ℝ H ∧
      ∀ k w, IsBaryOn (s k) w → H (realize p w) = realize (fun v => p v + t • d v) w := by
  choose b hb using fun a : Fin 3 => exists_affine_extension h fun v => d v a
  set m := ∑ x : Fin 3 × κ × Option κ, slope (b x.1 x.2.1 x.2.2) with hm
  have hm0 : 0 ≤ m := sum_nonneg fun _ _ => slope_nonneg _
  have hsl : ∀ a i j, slope (b a i j) ≤ m := fun a i j =>
    single_le_sum (f := fun x : Fin 3 × κ × Option κ => slope (b x.1 x.2.1 x.2.2)) (fun _ _ => slope_nonneg _)
      (mem_univ (a, i, j))
  have hle : ∀ a i j x y, b a i j x ≤ b a i j y + m * ‖x - y‖ := fun a i j x y =>
    (le_slope _ x y).trans (add_le_add le_rfl (mul_le_mul_of_nonneg_right (hsl a i j) (norm_nonneg _)))
  refine ⟨(m + 1)⁻¹, by positivity, fun t ht0 ht => ?_⟩
  have hc1 : t * m < 1 := by
    have : t * (m + 1) < 1 := by rw [← lt_div_iff₀ (by positivity), one_div]; exact ht
    nlinarith
  have hc0 : 0 ≤ t * m := mul_nonneg ht0 hm0
  -- maps whose coordinates have small slope
  have hG : ∀ g : Fin 3 → (Fin 3 → ℝ) → ℝ, (∀ a x y, g a x ≤ g a y + m * ‖x - y‖) →
      Function.Bijective fun x => x + fun a => t * g a x := fun g hg =>
    bijective_add hc0 hc1 fun x y => by
      refine (pi_norm_le_iff_of_nonneg (mul_nonneg hc0 (norm_nonneg _))).2 fun a => ?_
      have h1 := hg a x y
      have h2 := hg a y x
      rw [norm_sub_rev] at h2
      rw [Pi.sub_apply, ← mul_sub, Real.norm_eq_abs, abs_mul, abs_of_nonneg ht0, mul_assoc]
      exact mul_le_mul_of_nonneg_left (abs_le.2 ⟨by linarith, by linarith⟩) ht0
  let H := Equiv.ofBijective _ (hG (fun a => lattice (b a)) fun a x y => lattice_le_add fun i j => hle a i j x y)
  refine ⟨H, ?_, fun k w hw => ?_⟩
  · -- on a piece each coordinate is given by one function
    haveI := (Fintype.equivFin κ).decidableEq
    let K : (Fin 3 → κ × Option κ × (κ → Option κ)) → Fin 3 → Set (Fin 3 → ℝ) := fun c a =>
      (⋂ i', {x | b a (c a).1 (c a).2.1 x ≤ b a i' ((c a).2.2 i') x}) ∩
        ⋂ j', {x | b a (c a).1 j' x ≤ b a (c a).1 (c a).2.1 x}
    have hKv : ∀ c a x, x ∈ K c a → lattice (b a) x = b a (c a).1 (c a).2.1 x := fun c a x hx =>
      (lattice_eq_iff _ _ _).2 ⟨fun i' => ⟨_, Set.mem_iInter.1 hx.1 i'⟩, _, fun j' => Set.mem_iInter.1 hx.2 j'⟩
    refine isPLHomeo_of_pieces (ι := Fin 3 → κ × Option κ × (κ → Option κ)) (K := fun c => ⋂ a, K c a)
      (A := fun c => AffineMap.id ℝ _ + coordMap (fun a => b a (c a).1 (c a).2.1) t)
      (fun c => .iInter fun a => .inter (.iInter fun i' => .affine_le _ _)
        (.iInter fun j' => .affine_le _ _)) (fun x => ?_) (fun c x hx => ?_) fun c => ?_
    · choose i j h1 h2 using fun a => exists_lattice_eq (b a) x
      choose σ hσ using h1
      exact ⟨fun a => (i a, j a, σ a), Set.mem_iInter.2 fun a => ⟨Set.mem_iInter.2 (hσ a), Set.mem_iInter.2 (h2 a)⟩⟩
    · change x + (fun a => t * lattice (b a) x) = x + fun a => t * b a (c a).1 (c a).2.1 x
      congr 1
      ext a
      rw [hKv c a x (Set.mem_iInter.1 hx a)]
    · exact hG (fun a => b a (c a).1 (c a).2.1) fun a x y => hle a _ _ x y
  · change realize p w + (fun a => t * lattice (b a) (realize p w)) = _
    ext a
    rw [Pi.add_apply, hb a k w hw]
    simp only [realize, Finset.sum_apply, Pi.smul_apply, Pi.add_apply, smul_eq_mul, mul_add, sum_add_distrib, mul_sum]
    congr 1
    exact sum_congr rfl fun v _ => by ring

end QOU.MathlibExt.PL
