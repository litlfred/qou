import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave
import QOU.Core.AngledGluingTangent
import QOU.Transcendental.HyperbolicVolume.Angled.Statement

/-!
# A critical angle structure is the strict maximum of the volume

The volume is strictly concave on the angle structures of a gluing, so it has at most one critical
point, and there every other angle structure has smaller volume. With `isCritical_iff_complete` this
is the uniqueness half of the Casson–Rivin programme.

Archimedean step: T3 volume_lt_of_isCritical

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Lemma 5.3 and Theorem 1.2.
-- Ref: [rivin1994] Ann. of Math. 139 (1994) 553–580.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.IdealGluingCycles
open QOU.Archimedean QOU.Knot.MultiTetVolumeConcave

/-- **At a critical point the volume is larger than at every other angle structure.** -/
theorem volume_lt_of_isCritical {n : ℕ} {G : Gluing n} {p q : Fin n × Fin 3 → ℝ}
    (hp : IsAngled G Real.pi p) (hc : IsCritical G p) (hq : IsAngled G Real.pi q) (hne : q ≠ p) :
    volume q < volume p := by
  -- the first two angles of every tetrahedron determine the third
  let c : (Fin n × Fin 3 → ℝ) → Fin n → ℝ × ℝ := fun x i => (x (i, 0), x (i, 1))
  have hvol : ∀ x : Fin n × Fin 3 → ℝ, (∀ i, ∑ j, x (i, j) = Real.pi) →
      volume x = totalVol (c x) := by
    intro x hx
    unfold volume totalVol
    rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun i _ => ?_
    have := hx i
    rw [Fin.sum_univ_three] at this ⊢
    simp only [tetVol, c]
    rw [show Real.pi - x (i, 0) - x (i, 1) = x (i, 2) by linarith]
  let K : Set (Fin n → ℝ × ℝ) := Set.univ.pi fun _ => tetSimplex
  have hK : StrictConcaveOn ℝ K totalVol :=
    totalVol_strictConcaveOn (convex_pi fun _ _ => tetVol_strictConcaveOn.1)
      fun x hx i => hx i trivial
  have hmem : ∀ {x : Fin n × Fin 3 → ℝ}, IsAngled G Real.pi x → c x ∈ K := by
    intro x hx i _
    have := hx.tet i
    rw [Fin.sum_univ_three] at this
    exact ⟨hx.pos i 0, hx.pos i 1, by linarith [hx.pos i 2]⟩
  have hcne : c p ≠ c q := by
    intro h
    refine hne (funext fun x => ?_)
    obtain ⟨i, j⟩ := x
    have hi := congrFun h i
    have h0 : p (i, 0) = q (i, 0) := congrArg Prod.fst hi
    have h1 : p (i, 1) = q (i, 1) := congrArg Prod.snd hi
    have sp := hp.tet i
    have sq := hq.tet i
    rw [Fin.sum_univ_three] at sp sq
    fin_cases j
    · exact h0.symm
    · exact h1.symm
    · change q (i, 2) = p (i, 2)
      linarith
  have hw : IsTangent G (q - p) := by
    refine ⟨fun i => ?_, fun φ hφ => ?_⟩
    · simp only [Pi.sub_apply, Finset.sum_sub_distrib, hq.tet, hp.tet, sub_self]
    · have e1 := hq.edge φ hφ
      have e2 := hp.edge φ hφ
      unfold edgeSum at e1 e2 ⊢
      rw [cycleSum_eq_sum_range] at e1 e2 ⊢
      simp only [Pi.sub_apply, Finset.sum_sub_distrib, e1, e2, sub_self]
  by_contra! hle
  -- the volume along the segment from `p` to `q`
  let g : ℝ → ℝ := fun t => volume (p + t • (q - p))
  have hg : ∀ t, g t = totalVol ((1 - t) • c p + t • c q) := by
    intro t
    refine (hvol _ fun i => ?_).trans (congrArg totalVol ?_)
    · have a := hp.tet i
      have b := hw.tet i
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
        ← Finset.mul_sum, a, b, mul_zero, add_zero]
    · funext i
      refine Prod.ext ?_ ?_ <;>
      · simp only [c, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Prod.fst_add,
          Prod.snd_add, Prod.smul_fst, Prod.smul_snd]
        ring
  have hconc : StrictConcaveOn ℝ (Set.Icc (0 : ℝ) 1) g := by
    refine ⟨convex_Icc 0 1, ?_⟩
    intro s hs t ht hst a b ha hb hab
    have m : ∀ r ∈ Set.Icc (0 : ℝ) 1, (1 - r) • c p + r • c q ∈ K := fun r hr =>
      hK.1 (hmem hp) (hmem hq) (by linarith [hr.2]) hr.1 (by ring)
    have hd : (1 - s) • c p + s • c q ≠ (1 - t) • c p + t • c q := by
      intro h
      have h' : (s - t) • (c q - c p) = 0 := by
        have := sub_eq_zero.2 h
        rw [← this]
        module
      rcases smul_eq_zero.1 h' with h' | h'
      · exact hst (sub_eq_zero.1 h')
      · exact hcne (sub_eq_zero.1 h').symm
    have := hK.2 (m s hs) (m t ht) hd ha hb hab
    simp only [hg]
    refine this.trans_eq (congrArg totalVol ?_)
    have hb' : b = 1 - a := by linarith
    subst hb'
    simp only [smul_eq_mul]
    module
  have h0 : g 0 = volume p := by simp [g]
  have h1 : g 1 = volume q := by simp [g]
  -- a strictly concave function with derivative `0` at the start of the segment decreases
  have hslope := hconc.slope_lt_of_hasDerivAt (Set.left_mem_Icc.2 zero_le_one)
    (Set.right_mem_Icc.2 zero_le_one) zero_lt_one (hc _ hw)
  rw [slope_def_field, h0, h1, sub_zero, div_one] at hslope
  linarith

end QOU.HyperbolicVolume.Angled
