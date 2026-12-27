import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealPointSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.NbhdMargin
import QOU.Transcendental.MathlibExt.FlagOrbits

/-!
# The sum over the flags of an ideal triangulation

Archimedean step: T3 sum_ideal_flags
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo MathlibExt.FlagCycle

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X]

/-- **The sum over the flags of an ideal triangulation.** The flags `x` have an ideal vertex `v x` and labelled points `p x` on the edge, the face and in the
tetrahedron. The corrected integrals over the simplices `v x, p x` add up to a sum over the glued pairs of the flags, that only depends on the logarithms
of the points `q x` near the ideal vertices. -/
theorem sum_ideal_flags [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (Q : Labelling F X) (E : F.Form) {κ : (Fin 3 → ℝ) → ℂ}
    (hκ : ∀ p ∈ upperHalfSpace \ S.link, ∀ β, IsLift S.s p β → κ p = density β p - div E.W p)
    (hκ' : ∀ p ∈ F.T, ∀ β, IsLift F.b p β → κ p = density β p + div E.V p) (hc : Continuous (relDensity κ)) {B : ℝ} (hB : ∀ y, ‖relDensity κ y‖ ≤ B)
    (hi : ∀ (γ : Γ) y, relDensity κ (smulH (Q.ψ γ) y) = relDensity κ y) {J : Type} [Finite J] (P : J → IdealPoint Q)
    {V : Type} [MulAction Γ V] {pt : V → Option ℂ} (hpt : ∀ (γ : Γ) c, pt (γ • c) = smulB (Q.ψ γ) (pt c)) {b : J → V} (hb : ∀ j, pt (b j) = some (P j).T.z)
    {o : V → J} {t : V → Γ} (ho : ∀ (g : Γ) c, o (g • c) = o c) (ht : ∀ c, t c • b (o c) = c)
    {Fl : Type} [Fintype Fl] [DecidableEq Fl] {ε : Fl → ℤ} {v : Fl → V} {p q : Fl → Fin 3 → X} (h : Flags Γ ε v p q)
    (hp : ∀ x, Function.Injective (p x)) (hε : ∀ x, ε x = 1 ∨ ε x = -1) {γ : Fl → Γ} (hv : ∀ x, v (h.r 3 x) = γ x • v x)
    (hq : ∀ x j, j ≠ 2 → q (h.r 3 x) j = γ x • q x j)
    (hqN : ∀ x i, coordPt (Q.e ((t (v x))⁻¹ • q x i)) ∈ idealNbhd (P (o (v x))).H (horoTube (4 * (P (o (v x))).k) (4 * (P (o (v x))).s))) :
    ∑ x, ε x • (P (o (v x))).T.cochain κ ((t (v x))⁻¹ • p x) = ∑ x ∈ Finset.univ.filter (ε · = 1),
      cls ((P (o (v x))).m ((t (γ x • v x))⁻¹ * γ x * t (v x)) / 2 *
        ((P (o (v x))).val ((t (v x))⁻¹ • q x 0) - (P (o (v x))).val ((t (v x))⁻¹ • q x 1))) := by
  obtain ⟨Λ, l1, l2, l3⟩ := E.exists_term hD Q.pair hκ hκ'
  obtain ⟨c1, c2, c3⟩ := Q.cochain_props hc hB hi
  letI act : MulAction Γ H3 := MulAction.compHom H3 Q.ψ
  have hact : ∀ (g : Γ) (y : H3), g • y = smulH (Q.ψ g) y := fun g y => rfl
  haveI : IsIsometricSMul Γ H3 := ⟨fun g => Isometry.of_dist_eq fun y y' => dist_smulH (Q.ψ g) y y'⟩
  have hci : Function.Injective coordPt := map_coordPt_vol.1.injective
  have hcs : ∀ (g : Γ) y, coordPt (g • y) = g • coordPt y := fun g y => by
    refine ((mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH (Q.ψ g) y)).symm.trans ?_
    rw [Q.hψ]; rfl
  have hst : ∀ i (g : Γ), g • b i = b i → smulB (Q.ψ g) (some (P i).T.z) = some (P i).T.z := fun i g hg => by rw [← hb, ← hpt, hg]
  -- the neighbourhoods
  let N₀ : J → Set H3 := fun i => {y | coordPt y ∈ idealNbhd (P i).H (horoTube (P i).k (P i).s)}
  let N : J → Set H3 := fun i => {y | coordPt y ∈ idealNbhd (P i).H (horoTube (4 * (P i).k) (4 * (P i).s))}
  let R : Set H3 := {y | ∃ i, ∃ g : Γ, g • y ∈ N₀ i}
  have h4 : ∀ i, 0 ≤ 4 * (P i).k ∧ 0 ≤ 4 * (P i).s := fun i => ⟨mul_nonneg (by norm_num) (P i).hk, mul_nonneg (by norm_num) (P i).hs⟩
  have hR : ∀ y ∈ R, coordPt y ∉ F.T := fun y ⟨i, g, hg⟩ hT => (P i).avoid _ hg (by rw [hcs]; exact F.smul_mem g _ hT)
  have hRg : ∀ (g : Γ), ∀ y ∈ R, smulH (Q.ψ g) y ∈ R := fun g y ⟨i, g', hg⟩ => ⟨i, g' * g⁻¹, by rw [← hact, smul_smul, inv_mul_cancel_right]; exact hg⟩
  choose δ hδ hδN using fun i => (idealNbhd_margin (P i).hk (P i).hs (P i).H).1
  obtain ⟨δ₀, hδ₀, hδi⟩ : ∃ δ₀, 0 < δ₀ ∧ ∀ i, δ₀ ≤ δ i := by
    rcases isEmpty_or_nonempty J with h | h
    · exact ⟨1, one_pos, fun i => h.elim i⟩
    · obtain ⟨i₀, hi₀⟩ := Finite.exists_min δ
      exact ⟨δ i₀, hδ i₀, hi₀⟩
  have hin : ∀ {y r}, 2 * r ≤ δ₀ → ∀ i, (Metric.ball y r ∩ N i).Nonempty → ∀ a, dist (Q.e a) y < r → coordPt (Q.e a) ∈ idealNbhd (P i).H (horoTube (P i).k (P i).s) :=
    fun {y r} hr i ⟨z, h1, h2⟩ a ha => hδN i z _ (by
      have h1' : dist z y < r := h1
      have := dist_triangle_right z (Q.e a) y
      linarith [hδi i]) h2
  have hNR : ∀ {y r} i, (Metric.ball y r ∩ N i).Nonempty → (Metric.ball y r ∩ R).Nonempty := fun {y r} i ⟨z, h1, h2⟩ =>
    ⟨z, h1, i, 1, by rw [one_smul]; exact hδN i z z (by rw [dist_self]; exact hδ i) h2⟩
  let hF : Flags Γ ε v (fun x => Q.e ∘ p x) fun x => Q.e ∘ q x :=
    { r := h.r
      invol := h.invol
      ne := h.ne
      sign := h.sign
      vertex := fun x j => congrArg Q.e (h.vertex x j)
      edge := fun x => ⟨(h.edge x).1, fun j hj => ⟨congrArg Q.e ((h.edge x).2 j hj).1, congrArg Q.e ((h.edge x).2 j hj).2⟩⟩
      face := fun x => ⟨(h.face x).1, fun j hj => ⟨congrArg Q.e ((h.face x).2 j hj).1, congrArg Q.e ((h.face x).2 j hj).2⟩⟩
      cross := fun x => by
        obtain ⟨g, h1, h2⟩ := h.cross x
        exact ⟨g, h1, fun j hj => ⟨(congrArg Q.e (h2 j hj).1).trans (Q.smul g _), (congrArg Q.e (h2 j hj).2).trans (Q.smul g _)⟩⟩ }
  refine (sum_flags_orbits (straightH3 fun g : Γ => ⟨Q.ψ g, fun y => rfl⟩) (fun g y hg => hfree g _ (coordPt_mem y) (by rw [← hcs, hg])) Q.inj Q.smul ho ht hF hp hε hv hq
    (I := Q.cochain κ) (K := fun i => (P i).T.cochain κ) (Λ := Λ) (Λ' := fun i => (P i).term) (Ψ := fun i g a => -cls ((P i).m g / 2 * (P i).val a))
    c3 c2 (fun i u hu => ((P i).T.cochain_props hc hB hi).1 u hu) (fun i g hg w => by
      obtain ⟨⟨e, he, -, hx⟩, -, hm⟩ := (P i).stab g (hst i g hg)
      exact ((P i).T.cochain_props hc hB hi).2 g (hst i g hg) he hx hm w) l1
    (P := fun y r => Q.IsSmall κ Λ R y r ∧ 2 * r ≤ δ₀) (fun y => ?_) (fun g y r hr => ⟨hr.1.smul c2 l1 hRg g, hr.2⟩)
    (fun y r hr => Q.dense (Metric.ball y r) Metric.isOpen_ball ⟨y, Metric.mem_ball_self hr⟩) (N := N) (fun i => ?_) (fun y r hy => hy.1.1)
    (fun y r hy i hne w hw hd => ?_) (fun x u => ?_) fun y r hy i hne g hg w hw hd => ?_).trans ?_
  · obtain ⟨r, hr, hs⟩ := Q.exists_small_ball hD l3 hR y
    have hm : ∀ {z : H3}, dist z y < min r (δ₀ / 2) → dist z y < r := fun h => h.trans_le (min_le_left _ _)
    refine ⟨min r (δ₀ / 2), lt_min hr (by linarith), ⟨fun w hw hd => hs.1 w hw fun j => hm (hd j), fun ⟨z, h1, h2⟩ w hd => hs.2 ⟨z, hm h1, h2⟩ w fun j => hm (hd j)⟩, ?_⟩
    linarith [min_le_right r (δ₀ / 2)]
  · exact (idealNbhd_space (h4 i).1 (h4 i).2 (P i).H).2.1.preimage continuous_coordPt
  · obtain ⟨U, β, hg⟩ := hy.1.2 (hNR i hne) w hd
    exact (P i).local_formula E hκ l2 c1 hw (fun j => hin hy.2 i hne _ (hd j)) hg
  · show coordPt ((t (v x))⁻¹ • straight (Q.e ∘ q x) u) ∈ idealNbhd (P (o (v x))).H (horoTube (4 * (P (o (v x))).k) (4 * (P (o (v x))).s))
    have e : (t (v x))⁻¹ • straight (Q.e ∘ q x) u = straight (fun i => Q.e ((t (v x))⁻¹ • q x i)) u :=
      (((straightH3 fun g : Γ => ⟨Q.ψ g, fun y => rfl⟩).smul 2 (t (v x))⁻¹ (Q.e ∘ q x) u).symm).trans (by
        show straight _ u = straight _ u
        congr 1; funext i; exact (Q.smul _ _).symm)
    rw [e]
    exact (idealNbhd_margin (h4 _).1 (h4 _).2 _).2 _ (hqN x) u
  · obtain ⟨U, β, hgd⟩ := hy.1.2 (hNR i hne) ![w 0, w 1, w 1] fun j => by fin_cases j; exacts [hd 0, hd 1, hd 1]
    show (P i).term (g • w) - (P i).term w = _
    rw [(P i).term_smul (hst i g hg) (fun j => hin hy.2 i hne _ (hd j)) hgd, mul_sub, map_sub]
    exact (neg_sub_neg _ _).symm
  · refine Finset.sum_congr rfl fun x _ => ?_
    rw [mul_sub, map_sub]
    abel

end QOU.HyperbolicVolume.Neumann
