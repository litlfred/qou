import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.LocalAtTarget
import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.BorromeanComplement.Chart
import QOU.Core.BorromeanComplement.Solve
import QOU.Transcendental.BorromeanComplement.OctantContinuous

/-!
# The point of the cube depends continuously on the point of the bipyramid

The cube is compact, so its map to the bipyramid is closed. Off the arcs and the vertices of the equator the map is a bijection, and it
is still closed there. So its inverse is continuous. The map is surjective by the intermediate value theorem: a point of the bipyramid with the height `δ` and
the coordinates `c` comes from the root `μ` of `3 μ (3 μ + |δ|) = ∏ (c i - 2 μ)` (`exists_of_root`).

Archimedean step: T3 `exists_inverse`
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open Topology

instance : CompactSpace Cube := by
  have : {p : Fin 3 → ℝ | InCube p} = Set.univ.pi fun _ => Set.Icc (0 : ℝ) 1 := by
    ext p
    exact ⟨fun h i _ => h i, fun h i => h i (Set.mem_univ i)⟩
  refine (isCompact_iff_compactSpace (s := {p : Fin 3 → ℝ | InCube p})).1 ?_
  rw [this]
  exact isCompact_univ_pi fun _ => isCompact_Icc

noncomputable scoped instance : Invertible (6 : ℝ) := invertibleOfNonzero (by norm_num)

/-- The bipyramid without the vertices of the equator: the height and the three coordinates on the axes. -/
def bipyramid : Set (ℝ × (Fin 3 → ℝ)) := {b | (∀ i, 0 ≤ b.2 i) ∧ (∀ i, b.2 i ≠ 1) ∧ |b.1| + (b.2 0 + b.2 1 + b.2 2) = 1}

/-- **The inverse of the map from the cube to the bipyramid is continuous.** -/
theorem exists_inverse : ∃ g : bipyramid → Cube, Continuous g ∧
    ∀ b, (∀ i, arc (g b).1 i ≠ 1) ∧ low (g b).1 - high (g b).1 = b.1.1 ∧ axes (g b).1 = b.1.2 := by
  have hc : ∀ i, Continuous fun p : Cube => p.1 i := fun i => (continuous_apply i).comp continuous_subtype_val
  have hl : Continuous fun p : Cube => low p.1 :=
    ((continuous_const.sub (hc 0)).mul (continuous_const.sub (hc 1))).mul (continuous_const.sub (hc 2))
  have hh : Continuous fun p : Cube => high p.1 := ((hc 0).mul (hc 1)).mul (hc 2)
  let f : Cube → ℝ × (Fin 3 → ℝ) := fun p => (low p.1 - high p.1, axes p.1)
  have hf : Continuous f := (hl.sub hh).prodMk (continuous_pi fun i =>
    ((hc i).mul (continuous_const.sub (hc (i + 2)))).add (continuous_const.mul (continuous_const.mul (hl.min hh))))
  have harc : ∀ p : Cube, f p ∈ bipyramid → ∀ i, arc p.1 i ≠ 1 := by
    intro p hp i hi
    refine hp.2.1 i ?_
    have h1 := low_add_high p.1
    have a0 := arc_nonneg p.2 0; have a1 := arc_nonneg p.2 1; have a2 := arc_nonneg p.2 2
    have l := low_nonneg p.2; have h := high_nonneg p.2
    have hm : mid p.1 = 0 := by
      refine le_antisymm (min_le_iff.2 (Or.inl ?_)) (mid_nonneg p.2)
      fin_cases i
      · have hi : arc p.1 0 = 1 := hi
        linarith
      · have hi : arc p.1 1 = 1 := hi
        linarith
      · have hi : arc p.1 2 = 1 := hi
        linarith
    show axes p.1 i = 1
    linarith [three_mul_axes p.1 i]
  let F : f ⁻¹' bipyramid → bipyramid := bipyramid.restrictPreimage f
  have hF : Continuous F := hf.restrictPreimage
  have hcl : IsClosedMap F := hf.isClosedMap.restrictPreimage bipyramid
  have hb : Function.Bijective F := by
    constructor
    · intro p q h
      have h1 : f p.1 = f q.1 := congrArg Subtype.val h
      refine Subtype.ext (Subtype.ext (eq_of_collapse p.1.2 q.1.2 (congrArg Prod.fst h1) (fun i => ?_) (harc p.1 p.2)))
      have h2 : axes p.1.1 i = axes q.1.1 i := congrFun (congrArg Prod.snd h1) i
      linear_combination 3 * h2 - three_mul_axes p.1.1 i + three_mul_axes q.1.1 i
    · rintro ⟨⟨δ, c⟩, hc, h1, hs⟩
      have hs : |δ| + (c 0 + c 1 + c 2) = 1 := hs
      have hlt : ∀ i, c i < 1 := by
        intro i
        refine lt_of_le_of_ne ?_ (h1 i)
        have := abs_nonneg δ
        have h0 := hc 0; have h1 := hc 1; have h2 := hc 2
        fin_cases i
        · show c 0 ≤ 1; linarith
        · show c 1 ≤ 1; linarith
        · show c 2 ≤ 1; linarith
      -- the root, between zero and half of the smallest coordinate
      obtain ⟨j, hj⟩ : ∃ j, ∀ i, c j ≤ c i := by
        obtain ⟨j, -, h⟩ := Finset.exists_min_image Finset.univ c Finset.univ_nonempty
        exact ⟨j, fun i => h i (Finset.mem_univ i)⟩
      let g : ℝ → ℝ := fun μ => 3 * μ * (3 * μ + |δ|) - (c 0 - 2 * μ) * (c 1 - 2 * μ) * (c 2 - 2 * μ)
      have hg : Continuous g := by fun_prop
      have hM : (0 : ℝ) ≤ c j / 2 := div_nonneg (hc j) zero_le_two
      have g0 : g 0 ≤ 0 := by
        have := mul_nonneg (mul_nonneg (hc 0) (hc 1)) (hc 2)
        simp only [g]; linarith
      have gM : 0 ≤ g (c j / 2) := by
        have e : (c 0 - 2 * (c j / 2)) * (c 1 - 2 * (c j / 2)) * (c 2 - 2 * (c j / 2)) = 0 := by
          fin_cases j
          · show (c 0 - 2 * (c 0 / 2)) * _ * _ = 0; ring
          · show _ * (c 1 - 2 * (c 1 / 2)) * _ = 0; ring
          · show _ * _ * (c 2 - 2 * (c 2 / 2)) = 0; ring
        show 0 ≤ _ - _
        rw [e, sub_zero]
        exact mul_nonneg (by linarith) (add_nonneg (by linarith) (abs_nonneg _))
      obtain ⟨μ, ⟨m0, m1⟩, hm⟩ := intermediate_value_Icc hM hg.continuousOn ⟨g0, gM⟩
      have hw1 : ∀ i, 0 < 1 - (c i - 2 * μ) := fun i => by linarith [hlt i]
      obtain ⟨p, hp, -, h2, h3⟩ := exists_of_root m0 (fun i => by linarith [hj i]) (fun i => (inv_pos.2 (hw1 i)).le)
        (fun i => inv_mul_cancel₀ (hw1 i).ne') hs (sub_eq_zero.1 hm)
      have e : f ⟨p, hp⟩ = (δ, c) := Prod.ext h2 (funext fun i => by
        show axes p i = c i
        linear_combination (1 / 3) * h3 i + (1 / 3) * three_mul_axes p i)
      exact ⟨⟨⟨p, hp⟩, by rw [Set.mem_preimage, e]; exact ⟨hc, h1, hs⟩⟩, Subtype.ext e⟩
  let e := (Equiv.ofBijective F hb).toHomeomorphOfContinuousClosed hF hcl
  have he : ∀ b, f (e.symm b).1 = b.1 := fun b => congrArg Subtype.val (e.apply_symm_apply b)
  exact ⟨fun b => (e.symm b).1, continuous_subtype_val.comp e.symm.continuous,
    fun b => ⟨harc _ (e.symm b).2, congrArg Prod.fst (he b), congrArg Prod.snd (he b)⟩⟩

end QOU.Core.BorromeanComplement
