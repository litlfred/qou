import QOU.Transcendental.BringsSurface.TriangleSurface.Courant
import QOU.Transcendental.MathlibExt.HyperbolicReflection.EvenPart.ExistsCompact
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Touch.JoinedInOfTouch
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Vertices.ExistsIsTriangle
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleArea.HypAreaTriangleLe
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Rotation.RotationEq
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Components.ComponentEq
import MathlibExt.CoxeterChamber.TwoInvolutions
import QOU.Transcendental.BringsSurface.TriangleSurface.FromCourant.IsTriangleGroupAngleSum

/-!
# Fortier Bourque–Petri, Lemma 9.2, from Courant's theorem

Archimedean step: T3 `area_le_of_courant`
-/

set_option autoImplicit false

namespace QOU.BringsSurface.TriangleSurface

open UpperHalfPlane MathlibExt.UpperHalfPlaneWall MathlibExt.CoxeterChamber
open scoped MatrixGroups

/-- **The area bound.** Assume Courant's nodal domain theorem for the first eigenvalue. If a
one-dimensional real representation of the group of orientation-preserving isometries occurs in the
first eigenspace of a `(p, q, r)`-triangle surface, `p ≤ q ≤ r`, then the area of the surface is at
most `4πr(1 - 1/p - 1/q - 1/r)`. -/
theorem area_le_of_courant (hC : CourantTwoDomains) {p q r : ℕ} (hp : 2 ≤ p) (hpq : p ≤ q)
    (hqr : q ≤ r) {Λ : Subgroup SL(2, ℝ)} (hΛ : IsTriangleSurface p q r Λ) {D : Set ℍ}
    (hD : IsFundamentalSet Λ D) {l : ℝ} (hl : IsFirstEigenvalue Λ l) {f : ℍ → ℝ}
    (hf : IsEigenfunction Λ l f)
    (hchar : ∀ g ∈ Subgroup.normalizer (Λ : Set SL(2, ℝ)), ∃ c : ℝ, ∀ z, f (g • z) = c * f z) :
    area D ≤ ENNReal.ofReal (4 * Real.pi * r * (1 - 1 / p - 1 / q - 1 / r)) := by
  obtain ⟨hneg, hfree, Γ, hΓ, hle, hnormal, hfin⟩ := hΛ
  obtain ⟨hf0, hfinv, hfe⟩ := hf
  have hq : 2 ≤ q := hp.trans hpq
  have hr : 2 ≤ r := hq.trans hqr
  obtain ⟨P, n, hT, h, hE⟩ := hΓ.exists_system hp hq hr
  letI := h.action
  have hA := h.isReflectionAction
  obtain ⟨o, ε, hε, hball⟩ := hT.exists_ball
  have ho := hball (Metric.mem_ball_self hε)
  have hnorm : Γ ≤ Subgroup.normalizer (Λ : Set SL(2, ℝ)) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hle).1 hnormal
  have hcΓ : ∀ g ∈ Γ, ∃ c : ℝ, ∀ z, f (g • z) = c * f z := fun g hg => hchar g (hnorm hg)
  obtain ⟨F, hF0, hFe, hFinv, hFW⟩ := hE.exists_symmetric hf0 hfe hcΓ hle hfinv
  have hact : ∀ g ∈ Λ, ∃ w : (triangleMatrix p q r hp hq hr).Group, ∀ z : ℍ, w • z = g • z := by
    intro g hg
    obtain ⟨c, -, -, -, hw⟩ := (hE.exists_char hf0 hcΓ).2 g (hle hg)
    exact hw
  -- `Λ` is the group of a closed surface
  have hsurf : IsSurfaceGroup Λ := by
    refine ⟨hneg, hfree, ?_, hE.exists_compact ho hT.isCompact hfin⟩
    intro K hK
    obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall o
    choose! φ hφ using hact
    refine Set.Finite.of_finite_fibers φ ((hA.finite_dist_le ho o (R + R)).subset ?_) ?_
    · rintro _ ⟨g, ⟨hg, z, hz, hgz⟩, rfl⟩
      have h1 := dist_triangle (φ g • o) (φ g • z) o
      rw [hA.isometry, hφ g hg z] at h1
      have h2 := hR hz
      have h3 := hR hgz
      rw [Metric.mem_closedBall] at h2 h3
      rw [dist_comm o z] at h1
      exact h1.trans (add_le_add h2 h3)
    · rintro _ ⟨g, ⟨hg, -⟩, rfl⟩
      refine (Set.toFinite {g, -g}).subset ?_
      rintro k ⟨⟨hk, -⟩, hk'⟩
      have h1 : (g⁻¹ * k) • o = o := by
        rw [mul_smul, ← hφ k hk, show φ k = φ g from hk', hφ g hg, inv_smul_smul]
      rcases hfree _ (mul_mem (inv_mem hg) hk) o h1 with h2 | h2
      · left; exact (inv_mul_eq_one.1 h2).symm
      · right; rw [Set.mem_singleton_iff, ← mul_neg_one, ← h2, mul_inv_cancel_left]
  obtain ⟨a, b, ha, hb, hab, hcover⟩ := hC Λ hsurf l hl F ⟨hF0, hFinv, hFe⟩
  set Ω : Set ℍ := {x | F x ≠ 0} with hΩdef
  have hΩ : IsOpen Ω := isOpen_ne_fun (IsEigen.continuous hFe) continuous_const
  have hloc := fun t ht => exists_joinedIn n hΩ (t := t) ht
  by_cases hcase : ∀ x ∈ Ω ∩ chamber (fun i => wall (n i)), ∀ i,
      ∃ t, JoinedIn (Ω ∩ chamber fun i => wall (n i)) x t ∧ wall (n i) t = 0
  · -- the set where `F` does not vanish is connected
    have hjoin := fun x hx y hy =>
      hT.joinedIn_of_touch Set.inter_subset_right hcase (x := x) (y := y) hx hy
    obtain ⟨w, hw⟩ := hA.exists_smul_mem ho a
    have hwa : w • a ∈ Ω ∩ chamber fun i => wall (n i) := ⟨(hFW w a).2 ha, hw⟩
    refine absurd ?_ (hab 1 (one_mem _))
    rw [one_smul]
    refine hA.component_eq ho hFW hjoin (fun i => ?_) ha hb
    obtain ⟨t, h1, h2⟩ := hcase _ hwa i
    exact ⟨t, h1.target_mem, h2⟩
  · push_neg at hcase
    obtain ⟨x₀, hx₀, i₀, hi₀⟩ := hcase
    -- the group `W` is covered by few cosets of `Λ`
    let W := (triangleMatrix p q r hp hq hr).Group
    let L : Subgroup W :=
      { carrier := {w | ∃ g ∈ Λ, ∀ z : ℍ, w • z = g • z}
        one_mem' := ⟨1, one_mem _, fun z => by rw [one_smul, one_smul]⟩
        mul_mem' := by
          rintro u v ⟨g, hg, h1⟩ ⟨k, hk, h2⟩
          exact ⟨g * k, mul_mem hg hk, fun z => by
            rw [mul_smul, mul_smul, h2, h1]⟩
        inv_mem' := by
          rintro u ⟨g, hg, h1⟩
          exact ⟨g⁻¹, inv_mem hg, fun z => by rw [inv_smul_eq_iff, h1, smul_inv_smul]⟩ }
    let s := (triangleMatrix p q r hp hq hr).toCoxeterSystem.simple
    let H : Subgroup W := Subgroup.closure {s (i₀ + 1), s (i₀ + 2)}
    have hH : ∀ i t, JoinedIn (Ω ∩ chamber fun i => wall (n i)) x₀ t → wall (n i) t = 0 →
        s i ∈ H := by
      intro i t h1 h2
      have h3 : i ≠ i₀ := by rintro rfl; exact hi₀ t h1 h2
      have h4 : i = i₀ + 1 ∨ i = i₀ + 2 := by
        have : ∀ i i₀ : Fin 3, i ≠ i₀ → i = i₀ + 1 ∨ i = i₀ + 2 := by decide
        exact this i i₀ h3
      rcases h4 with rfl | rfl
      · exact Subgroup.subset_closure (Set.mem_insert _ _)
      · exact Subgroup.subset_closure (Set.mem_insert_of_mem _ rfl)
    obtain ⟨w₁, w₂, hW⟩ := hA.exists_cover ho hΩ hFW hloc (L := L) hx₀ hH (a := a) (b := b) (by
      intro x hx
      obtain ⟨g, hg, h1⟩ := hcover x hx
      obtain ⟨w, hw⟩ := hact g hg
      refine ⟨w, ⟨g, hg, hw⟩, ?_⟩
      rw [hw]; exact h1)
    set m := (triangleMatrix p q r hp hq hr) (i₀ + 1) (i₀ + 2) with hmdef
    have hm : m ≠ 0 := hA.ne_zero _ _
    have hmr : m ≤ r := by
      rw [hmdef]
      fin_cases i₀
      · exact hpq.trans hqr
      · exact hqr
      · exact le_rfl
    obtain ⟨u, hu⟩ := MathlibExt.TwoInvolutions.exists_range
      ((triangleMatrix p q r hp hq hr).toCoxeterSystem.simple_mul_simple_self (i₀ + 1))
      ((triangleMatrix p q r hp hq hr).toCoxeterSystem.simple_mul_simple_self (i₀ + 2)) hm
      ((triangleMatrix p q r hp hq hr).toCoxeterSystem.simple_mul_simple_pow _ _)
    let u' : Bool × Bool × Fin m → W := fun k => (if k.1 then w₁ else w₂) * u k.2
    have hu' : ∀ w : W, ∃ g ∈ L, ∃ k, w = g * u' k := by
      intro w
      obtain ⟨g, hg, v, hv, h1 | h1⟩ := hW w
      · obtain ⟨k, rfl⟩ := hu v hv
        exact ⟨g, hg, (true, k), h1⟩
      · obtain ⟨k, rfl⟩ := hu v hv
        exact ⟨g, hg, (false, k), h1⟩
    have hcard : Fintype.card (Bool × Bool × Fin m) ≤ 4 * r := by
      simp only [Fintype.card_prod, Fintype.card_bool, Fintype.card_fin]; omega
    have hfaith : ∀ w : W, w • o = o → w = 1 := by
      intro w hw
      obtain ⟨ε, hε, h1⟩ := hA.exists_sep ho
      exact h1 w 1 (by rw [hw, one_smul, dist_self]; exact hε)
    have hDarea := h.hypArea_le ho u' hu' hD.1 (by
      rintro w ⟨g, hg, h1⟩ z hz hwz
      obtain ⟨v, -, h2⟩ := hD.2 z
      have h3 := h2 z ⟨hz, 1, one_mem _, one_smul _ _⟩
      have h4 := h2 (w • z) ⟨hwz, g, hg, (h1 z).symm⟩
      have h5 : g • z = z := by rw [← h1, h4, h3]
      refine hfaith w ?_
      rw [h1]
      rcases hfree g hg z h5 with rfl | rfl
      · exact one_smul _ _
      · refine UpperHalfPlane.ext ?_
        rw [coe_specialLinearGroup_apply]; simp)
    -- the area of the triangle
    have ang : ∀ {m : ℕ}, 2 ≤ m → 0 < Real.pi / m ∧ Real.pi / m ≤ Real.pi / 2 := by
      intro m hm
      refine ⟨(angle_bounds hm).1, ?_⟩
      have : (2 : ℝ) ≤ m := by exact_mod_cast hm
      have := Real.pi_pos
      gcongr
    have hTarea := hypArea_triangle_le (ang hr).1 (ang hr).2 (ang hq).1 (ang hq).2 (ang hp).1
      (ang hp).2 (h.self 0) (h.self 1) (h.self 2) (h.angle 0 1 (by decide))
      (h.angle 0 2 (by decide)) (h.angle 1 2 (by decide)) (hT.pos 0)
      (hT.zero 1 0 (by decide)) (hT.zero 2 0 (by decide))
    have hTeq : {z | 0 ≤ wall (n 0) z ∧ 0 ≤ wall (n 1) z ∧ 0 ≤ wall (n 2) z} =
        chamber fun i => wall (n i) := by
      ext z
      simp only [chamber, Set.mem_setOf_eq, Fin.forall_fin_succ]
      simp
    rw [hTeq] at hTarea
    have hr0 : (0 : ℝ) < r := by positivity
    have e1 : 4 * Real.pi * r * (1 - 1 / p - 1 / q - 1 / r) =
        4 * r * (Real.pi - Real.pi / r - Real.pi / q - Real.pi / p) := by ring
    calc area D ≤ Fintype.card (Bool × Bool × Fin m) * hypArea (chamber fun i => wall (n i)) :=
          hDarea
      _ ≤ ((4 * r : ℕ) : ENNReal) *
          ENNReal.ofReal (Real.pi - Real.pi / r - Real.pi / q - Real.pi / p) := by gcongr
      _ = _ := by
        rw [e1, ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_natCast]; push_cast; rfl

end QOU.BringsSurface.TriangleSurface
