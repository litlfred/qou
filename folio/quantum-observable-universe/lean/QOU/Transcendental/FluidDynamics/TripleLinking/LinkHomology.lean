import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals
import QOU.Transcendental.FluidDynamics.TripleLinking.RingKnot
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve

/-!
# Additive functions of loops in the complement of a two-component link

Every additive function of the loops in the complement of two disjoint knots `X`, `Y` in the 3-sphere is a combination of the linking numbers with `X`
and `Y` (`exists_coeff`): the first homology of the complement is `ℤ²`.

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- Two disjoint knots. -/
structure KnotPair (X Y : ℝ → S3) : Prop where
  hX : Knot X
  hY : Knot Y
  disj : ∀ s t, X s ≠ Y t

lemma KnotPair.curves {X Y : ℝ → S3} (h : KnotPair X Y) : CurvePair X Y := ⟨h.hX.smooth, h.hY.smooth, h.hX.periodic, h.hY.periodic, h.disj⟩

lemma KnotPair.symm {X Y : ℝ → S3} (h : KnotPair X Y) : KnotPair Y X := ⟨h.hY, h.hX, fun s t => (h.disj t s).symm⟩

lemma eq_fract {A : Type*} {c : ℝ → A} (hp : ∀ s, c (s + 1) = c s) (s : ℝ) : c s = c (Int.fract s) := by
  have : Function.Periodic c 1 := hp
  rw [Int.fract]; simpa using (this.sub_int_mul_eq ⌊s⌋ (x := s)).symm

lemma fract_mem (s : ℝ) : Int.fract s ∈ Icc (0 : ℝ) 1 := ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩

lemma ring3_add_one (x₀ N M : E3) (ρ s : ℝ) : ring3 x₀ N M ρ (s + 1) = ring3 x₀ N M ρ s := by
  have e : π + 2 * π * (s + 1) = π + 2 * π * s + 2 * π := by ring
  simp only [ring3, e, cos_add_two_pi, sin_add_two_pi]

/-- **The loops near a knot.** -/
theorem exists_local {X Y : ℝ → S3} (h : KnotPair X Y) {U : Set S3} (hU : U = Off X Y) (s₀ : ℝ) :
    ∃ O ∈ 𝓝 (X s₀), ∀ V ∈ 𝓝 (X s₀), ∃ (a : U) (m : Path a a), (∀ t, (m t : S3) ∈ V) ∧
      (∃ c : ℝ → S3, Knot c ∧ (∀ t : unitInterval, c t = m t) ∧ IsLink c X 1 ∧ IsLink c Y 0) ∧
      ∀ (a' : U) (γ : Path a' a'), (∀ t, (γ t : S3) ∈ O) → ∃ n : ℤ, ∀ {A : Type} [AddCommGroup A] (F : PathHom U A), F.val γ = n • F.val m := by
  subst hU
  have cX := closedCurve_of_smooth h.hX.smooth h.hX.periodic
  have cY := closedCurve_of_smooth h.hY.smooth h.hY.periodic
  obtain ⟨p, p1, p2⟩ := S3.exists_off_curves cX cY
  replace p1 : ∀ s, X s ≠ p := fun s => by rw [eq_fract h.hX.periodic]; exact p1 _ (fract_mem s)
  replace p2 : ∀ s, Y s ≠ p := fun s => by rw [eq_fract h.hY.periodic]; exact p2 _ (fract_mem s)
  let ξ : ℝ → E3 := fun s => stereo p (X s)
  let η : ℝ → E3 := fun s => stereo p (Y s)
  have sξ : ContDiff ℝ 1 ξ := contDiff_iff_contDiffAt.2 fun s => contDiffAt_stereo h.hX.smooth (p1 s)
  have sη : ContDiff ℝ 1 η := contDiff_iff_contDiffAt.2 fun s => contDiffAt_stereo h.hY.smooth (p2 s)
  have pξ : ∀ s, ξ (s + 1) = ξ s := fun s => by simp only [ξ, h.hX.periodic]
  have pη : ∀ s, η (s + 1) = η s := fun s => by simp only [η, h.hY.periodic]
  obtain ⟨t, ρ₁, hρ₁, hr, hg⟩ := exists_tube' sξ pξ (closedCurveE3 sη (by simpa using pη 0)) pη
    (fun s t e => h.disj s t (stereo_inj (p1 s) (p2 t) e)) (fun s hs t ht e => h.hX.simple s hs t ht (stereo_inj (p1 s) (p1 t) e))
    (fun s => deriv_stereo_ne h.hX.smooth (p1 s) (h.hX.regular s)) s₀
  let K := range ξ ∪ range η
  have jm : ∀ y : (Kᶜ : Set E3), unst p y ∈ Off X Y := fun y => ⟨fun s e => y.2 (Or.inl ⟨s, by simp only [ξ, e, stereo_unst]⟩),
    fun s e => y.2 (Or.inr ⟨s, by simp only [η, e, stereo_unst]⟩)⟩
  let j : (Kᶜ : Set E3) → Off X Y := fun y => ⟨unst p y, jm y⟩
  have cj : Continuous j := ((continuous_unst p).comp continuous_subtype_val).subtype_mk _
  have jm' : ∀ z ∈ Off X Y, z ≠ p → stereo p z ∈ Kᶜ := by
    rintro z hz hp (⟨s, e⟩ | ⟨s, e⟩)
    · exact hz.1 s (stereo_inj (p1 s) hp e)
    · exact hz.2 s (stereo_inj (p2 s) hp e)
  obtain ⟨ε, hε, he⟩ := t.exists_multiple
  refine ⟨{z | z ≠ p ∧ stereo p z ∈ Metric.ball (ξ s₀) ε}, ?_, fun V hV => ?_⟩
  · filter_upwards [isOpen_ne.mem_nhds (p1 s₀), (continuousAt_stereo (p1 s₀)).eventually (Metric.ball_mem_nhds _ hε)] with z h1 h2 using ⟨h1, h2⟩
  have hV' : unst p ⁻¹' V ∈ 𝓝 (ξ s₀) := (continuous_unst p).continuousAt.preimage_mem_nhds (by rwa [unst_stereo (p1 s₀)])
  obtain ⟨ε', hε', hb⟩ := Metric.mem_nhds_iff.1 hV'
  let L := ‖t.N‖ + ‖t.M‖ + 1
  have hL : 0 < L := by have := norm_nonneg t.N; have := norm_nonneg t.M; positivity
  obtain ⟨ρ, ρ0, ρ1⟩ := exists_between (lt_min hρ₁ (div_pos hε' hL))
  have r1 : ρ < ρ₁ := ρ1.trans_le (min_le_left _ _)
  have r2 : ρ * (‖t.N‖ + ‖t.M‖) < ε' := by
    have := (lt_div_iff₀ hL).1 (ρ1.trans_le (min_le_right _ _))
    have e : ρ * (‖t.N‖ + ‖t.M‖) = ρ * L - ρ := by simp only [L]; ring
    linarith
  let ρ' : Ioo 0 t.r₀ := ⟨ρ, ρ0, r1.trans_le hr⟩
  have mv : ∀ s, (((t.circle ρ').map cj) s : S3) = unst p (ring3 (ξ s₀) t.N t.M ρ s) := fun s => congrArg (unst p) (t.circle_apply ρ' s)
  refine ⟨_, (t.circle ρ').map cj, fun s => ?_, ⟨fun s => unst p (ring3 (ξ s₀) t.N t.M ρ s), ?_, fun s => (mv s).symm, ?_⟩, fun a' γ hγ => ?_⟩
  · rw [mv]
    exact hb (by rw [Metric.mem_ball, dist_eq_norm]; exact (norm_ring3_sub _ _ _ ρ0.le _).trans_lt r2)
  · exact knot_ring p _ t.det ρ0
  · have cc : S3.ClosedCurve 1 fun s => unst p (ring3 (ξ s₀) t.N t.M ρ s) :=
      closedCurve_of_smooth ((contDiff_unstV p.v).comp ((contDiff_ring3 _ _ _).comp (contDiff_prodMk_right ρ))) fun s => by rw [ring3_add_one]
    have off := fun s => jm ⟨_, t.ring_off ρ0 (r1.trans_le hr) s⟩
    have key : ∀ {Z : ℝ → S3} {n : ℤ}, S3.ClosedCurve 1 Z → (∀ s, Z s ≠ p) → (∀ s u, Z s ≠ unst p (ring3 (ξ s₀) t.N t.M ρ u)) →
        gaussInt 1 1 (fun s => stereo p (Z s)) (ring3 (ξ s₀) t.N t.M ρ) = n → IsLink (fun s => unst p (ring3 (ξ s₀) t.N t.M ρ s)) Z n :=
      fun {Z n} cZ hZ hd hn => isLink_symm fun q q1 q2 => by
        rw [(DeTurckGluck.link_eq_link cZ cc fun s _ u _ => hd s u).2 q p q1 q2 (fun s _ => hZ s) fun s _ => unst_ne _ _, link]
        simp only [stereo_unst]; exact hn
    exact ⟨key cX p1 (fun s u => (off u).1 s) (by rw [(hg ρ ρ0 r1).1]; simp), key cY p2 (fun s u => (off u).2 s) (by rw [(hg ρ ρ0 r1).2]; simp)⟩
  · have hc : Continuous fun s => stereo p (γ s : S3) := continuous_iff_continuousAt.2 fun s =>
      ContinuousAt.comp (g := stereo p) (f := fun s => (γ s : S3)) (continuousAt_stereo (hγ s).1) (continuous_subtype_val.comp γ.continuous).continuousAt
    have a0 : (a' : S3) ≠ p := by simpa using (hγ 0).1
    let γ' : Path (⟨stereo p a', jm' _ a'.2 a0⟩ : (Kᶜ : Set E3)) ⟨stereo p a', jm' _ a'.2 a0⟩ :=
      ⟨⟨fun s => ⟨stereo p (γ s), jm' _ (γ s).2 (hγ s).1⟩, hc.subtype_mk _⟩, Subtype.ext (by simp), Subtype.ext (by simp)⟩
    obtain ⟨n, hn⟩ := he _ γ' fun s => (hγ s).2
    refine ⟨n, fun {A} _ F => ?_⟩
    have e1 : F.val γ = (F.comap cj).val γ' := F.congr fun s => Subtype.ext (unst_stereo (hγ s).1).symm
    rw [e1, hn (F.comap cj) ρ']; rfl

/-- The complement of the two curves in the coordinates from the point `X 0`. -/
def Off0 (X Y : ℝ → S3) : Set E3 := {y | unst (X 0) y ∈ Off X Y}

lemma isOpen_off {X Y : ℝ → S3} (h : CurvePair X Y) : IsOpen (Off X Y) := by
  have cl : ∀ {c : ℝ → S3}, PerCurve c → IsOpen {z | ∀ s, c s ≠ z} := fun {c} hc => by
    have e0 : {z | ∀ s, c s ≠ z} = (c '' Icc (0 : ℝ) 1)ᶜ := by
      ext z; constructor
      · rintro hz ⟨s, -, e⟩; exact hz s e
      · intro hz s e; exact hz ⟨_, fract_mem s, by rw [← eq_fract hc.per]; exact e⟩
    haveI : T2Space S3 := isEmbedding_v.t2Space
    rw [e0]; exact (isCompact_Icc.image hc.cont).isClosed.isOpen_compl
  exact (cl h.curveX).inter (cl h.curveY)

/-- **General position.** -/
lemma generic_off0 {X Y : ℝ → S3} (h : KnotPair X Y) : PathHom.Generic (Off0 X Y) := by
  let k := X 0
  have x0 : ∀ s ∈ Ioo (0 : ℝ) 1, X s ≠ k := fun s hs e => hs.1.ne' (h.hX.simple s ⟨hs.1.le, hs.2⟩ 0 ⟨le_rfl, one_pos⟩ e)
  have y0 : ∀ s, Y s ≠ k := fun s => (h.disj 0 s).symm
  let fX : E3 → ℝ × ℝ → E3 := fun a q => a + q.1 • (stereo k (X q.2) - a)
  let fY : E3 → ℝ × ℝ → E3 := fun a q => a + q.1 • (stereo k (Y q.2) - a)
  have d2 : ∀ {f : ℝ × ℝ → E3} {s : Set (ℝ × ℝ)}, ContDiffOn ℝ 1 f s → Convex ℝ s → dimH (f '' s) ≤ 2 := fun {f s} hf hs => by
    refine (hf.dimH_image_le hs Subset.rfl).trans ((dimH_mono (subset_univ _)).trans ?_)
    rw [Real.dimH_univ_eq_finrank]; simp
  have dX : ∀ a, dimH (fX a '' (univ ×ˢ Ioo 0 1)) ≤ 2 := fun a => d2 (fun q hq => by
    have h1 : ContDiffAt ℝ 1 (fun q : ℝ × ℝ => stereo k (X q.2)) q :=
      ContDiffAt.comp (g := fun s => stereo k (X s)) (f := Prod.snd) q (contDiffAt_stereo h.hX.smooth (x0 _ hq.2)) contDiffAt_snd
    exact (contDiffAt_const.add (contDiffAt_fst.smul (h1.sub contDiffAt_const))).contDiffWithinAt) (convex_univ.prod (convex_Ioo _ _))
  have dY : ∀ a, dimH (fY a '' univ) ≤ 2 := fun a => d2 (fun q _ => by
    have h1 : ContDiffAt ℝ 1 (fun q : ℝ × ℝ => stereo k (Y q.2)) q :=
      ContDiffAt.comp (g := fun s => stereo k (Y s)) (f := Prod.snd) q (contDiffAt_stereo h.hY.smooth (y0 _)) contDiffAt_snd
    exact (contDiffAt_const.add (contDiffAt_fst.smul (h1.sub contDiffAt_const))).contDiffWithinAt) convex_univ
  intro s hs
  have hd : dimH (⋃ a ∈ s, (fX a '' (univ ×ˢ Ioo 0 1) ∪ fY a '' univ)) < Module.finrank ℝ E3 := by
    refine lt_of_le_of_lt (b := 2) ?_ (by simp; norm_num)
    refine (dimH_bUnion s.countable_toSet fun a => (fX a '' (univ ×ˢ Ioo 0 1) ∪ fY a '' univ)).trans_le ?_
    exact iSup₂_le fun a _ => by rw [dimH_union]; exact max_le (dX a) (dY a)
  refine (dense_compl_of_dimH_lt_finrank hd).mono fun m hm a ha z hz => ?_
  have cone : ∀ y, a ≠ y → y ∈ segment ℝ a m → ∃ l : ℝ, m = a + l • (y - a) := fun y hy hz => by
    rw [segment_eq_image_lineMap] at hz
    obtain ⟨u, -, hu⟩ := hz
    rw [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add] at hu
    have u0 : u ≠ 0 := by rintro rfl; exact hy (by rw [← hu]; simp)
    exact ⟨u⁻¹, by rw [← hu, add_sub_cancel_right, smul_smul, inv_mul_cancel₀ u0, one_smul]; abel⟩
  refine ⟨fun u e => ?_, fun u e => ?_⟩
  · have hu : Int.fract u ∈ Ioo (0 : ℝ) 1 := by
      refine ⟨(Int.fract_nonneg u).lt_of_ne' fun e0 => ?_, Int.fract_lt_one u⟩
      rw [eq_fract h.hX.periodic, e0] at e
      exact unst_ne _ _ e.symm
    rw [eq_fract h.hX.periodic] at e
    have ez : stereo k (X (Int.fract u)) = z := by rw [e]; exact stereo_unst _ _
    obtain ⟨l, hl⟩ := cone z (fun e' => (hs ha).1 (Int.fract u) (by rw [e, e'])) hz
    exact hm (mem_iUnion₂.2 ⟨a, ha, Or.inl ⟨(l, Int.fract u), ⟨mem_univ _, hu⟩, by simp only [fX, ez]; exact hl.symm⟩⟩)
  · have ez : stereo k (Y u) = z := by rw [e]; exact stereo_unst _ _
    obtain ⟨l, hl⟩ := cone z (fun e' => (hs ha).2 u (by rw [e, e'])) hz
    exact hm (mem_iUnion₂.2 ⟨a, ha, Or.inr ⟨(l, u), mem_univ _, by simp only [fY, ez]; exact hl.symm⟩⟩)

/-- The coordinates as a continuous map. -/
noncomputable def j0 (X Y : ℝ → S3) (y : Off0 X Y) : Off X Y := ⟨unst (X 0) y, y.2⟩

lemma continuous_j0 (X Y : ℝ → S3) : Continuous (j0 X Y) := ((continuous_unst _).comp continuous_subtype_val).subtype_mk _

lemma stereo_mem_off0 {X Y : ℝ → S3} (z : Off X Y) : stereo (X 0) z ∈ Off0 X Y := by
  show unst (X 0) (stereo (X 0) z) ∈ Off X Y
  rw [unst_stereo (z.2.1 0).symm]; exact z.2

lemma isOpen_off0 {X Y : ℝ → S3} (h : CurvePair X Y) : IsOpen (Off0 X Y) := (isOpen_off h).preimage (continuous_unst _)

/-- **The complement of the two curves is path connected.** -/
theorem pathConnected_off {X Y : ℝ → S3} (h : KnotPair X Y) : PathConnectedSpace (Off X Y) := by
  have gen := generic_off0 h
  have ne : (Off0 X Y).Nonempty := by
    obtain ⟨p, p1, p2⟩ := S3.exists_off_curves (closedCurve_of_smooth h.hX.smooth h.hX.periodic) (closedCurve_of_smooth h.hY.smooth h.hY.periodic)
    exact ⟨_, stereo_mem_off0 ⟨p, fun s => by rw [eq_fract h.hX.periodic]; exact p1 _ (fract_mem s), fun s => by
      rw [eq_fract h.hY.periodic]; exact p2 _ (fract_mem s)⟩⟩
  obtain ⟨y, hy⟩ := ne
  refine ⟨⟨j0 X Y ⟨y, hy⟩⟩, fun a b => ?_⟩
  let a' : Off0 X Y := ⟨_, stereo_mem_off0 a⟩
  let b' : Off0 X Y := ⟨_, stereo_mem_off0 b⟩
  classical
  obtain ⟨m, hm, -⟩ := (gen {(a' : E3), (b' : E3)} (by simp [insert_subset_iff])).exists_dist_lt 0 one_pos
  have h1 := hm a' (by simp)
  have h2 := hm b' (by simp)
  have ea : j0 X Y a' = a := Subtype.ext (unst_stereo (a.2.1 0).symm)
  have eb : j0 X Y b' = b := Subtype.ext (unst_stereo (b.2.1 0).symm)
  let m' : Off0 X Y := ⟨m, h1 (right_mem_segment ℝ _ _)⟩
  have p1 : Path a' m' := PathHom.segP h1
  have p2 : Path b' m' := PathHom.segP h2
  exact ⟨((p1.trans p2.symm).map (continuous_j0 X Y)).cast ea.symm eb.symm⟩

lemma IsLk.of_link {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) {P Q : PathHom (Off X Y) ℤ} (H : IsLk X Y r P Q) {a : Off X Y}
    (γ : Path a a) {c : ℝ → S3} (hc : S3.ClosedCurve 1 c) (e : ∀ t : unitInterval, c t = γ t) {p q : ℤ} (hp : IsLink c Y p) (hq : IsLink c X q) :
    P.val γ = p ∧ Q.val γ = q := by
  have bl := baseLoop_pLoop γ
  obtain ⟨p', q', hd, hl⟩ := exists_hasDegs_charQ h.curves hr bl.per bl.off
  obtain ⟨e1, e2⟩ := (H.degs γ).unique hd
  obtain ⟨l1, l2⟩ := hl c hc fun s hs => by
    rw [pLoop_eq _ hs]; exact (e ⟨s, hs⟩).trans (congrArg Subtype.val (γ.extend_extends' ⟨s, hs⟩).symm)
  exact ⟨e1.trans (l1.unique hc (closedCurve_of_smooth h.hY.smooth h.hY.periodic) hp),
    e2.trans (l2.unique hc (closedCurve_of_smooth h.hX.smooth h.hX.periodic) hq)⟩

/-- **The values near one of the two knots are given by the linking number.** -/
lemma exists_coeff_near {X Y : ℝ → S3} {U : Set S3} (h : KnotPair X Y) (hU : U = Off X Y) {A : Type} [AddCommGroup A] (F : PathHom U A)
    (P Q : PathHom U ℤ) (HL : ∀ (a : U) (γ : Path a a) (c : ℝ → S3), S3.ClosedCurve 1 c → (∀ t : unitInterval, c t = γ t) → IsLink c X 1 → IsLink c Y 0 →
      P.val γ = 0 ∧ Q.val γ = 1) :
    ∃ α : A, ∀ s, ∃ O ∈ 𝓝 (X s), ∀ (a : U) (γ : Path a a), (∀ t, (γ t : S3) ∈ O) → F.val γ = Q.val γ • α ∧ P.val γ = 0 := by
  have H : ∀ s, ∃ (α : A), ∃ O ∈ 𝓝 (X s), (∀ (a : U) (γ : Path a a), (∀ t, (γ t : S3) ∈ O) → F.val γ = Q.val γ • α ∧ P.val γ = 0) ∧
      ∀ V ∈ 𝓝 (X s), ∃ (a : U) (m : Path a a), (∀ t, (m t : S3) ∈ V) ∧ Q.val m = 1 := fun s => by
    obtain ⟨O, hO, hl⟩ := exists_local h hU s
    obtain ⟨a, m, -, ⟨c, c1, c2, c3, c4⟩, hm⟩ := hl univ univ_mem
    obtain ⟨m1, m2⟩ := HL a m c c1.closedCurve c2 c3 c4
    refine ⟨F.val m, O, hO, fun a' γ hγ => ?_, fun V hV => ?_⟩
    · obtain ⟨n, hn⟩ := hm a' γ hγ
      rw [hn F, hn Q, hn P, m1, m2]; simp
    · obtain ⟨a, m, h1, ⟨c, c1, c2, c3, c4⟩, -⟩ := hl V hV
      exact ⟨a, m, h1, (HL a m c c1.closedCurve c2 c3 c4).2⟩
  choose α O hO hα hm using H
  have cX : Continuous X := isEmbedding_v.continuous_iff.2 h.hX.smooth.continuous
  have lc : IsLocallyConstant α := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun s => ?_
    filter_upwards [cX.continuousAt.eventually (eventually_mem_nhds_iff.2 (hO s))] with u hu
    obtain ⟨a, m, h1, h2⟩ := hm u (O s ∩ O u) (Filter.inter_mem hu (hO u))
    have e1 := (hα s a m fun t => (h1 t).1).1
    have e2 := (hα u a m fun t => (h1 t).2).1
    rw [h2, one_smul] at e1 e2
    exact e2.symm.trans e1
  exact ⟨α 0, fun s => ⟨O s, hO s, by rw [← lc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ s) (mem_univ 0)]; exact hα s⟩⟩

/-- **The first homology of the complement of a two-component link.** Every additive function of loops is a combination of the two linking numbers. -/
theorem exists_coeff {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) {P Q : PathHom (Off X Y) ℤ} (H : IsLk X Y r P Q) {A : Type}
    [AddCommGroup A] (F : PathHom (Off X Y) A) : ∃ α β : A, ∀ (a : Off X Y) (γ : Path a a), F.val γ = Q.val γ • α + P.val γ • β := by
  have sw : Off X Y = Off Y X := by ext z; exact and_comm
  obtain ⟨α, hα⟩ := exists_coeff_near h rfl F P Q fun a γ c c1 c2 c3 c4 => H.of_link h hr γ c1 c2 c4 c3
  obtain ⟨β, hβ⟩ := exists_coeff_near h.symm sw F Q P fun a γ c c1 c2 c3 c4 => (H.of_link h hr γ c1 c2 c3 c4).symm
  refine ⟨α, β, fun a γ => ?_⟩
  let G : PathHom (Off X Y) A := ⟨fun γ => F.val γ - (Q.val γ • α + P.val γ • β), fun γ γ' => by
    simp only [F.trans, P.trans, Q.trans]; module, fun h => by simp only [F.htp h, P.htp h, Q.htp h]⟩
  suffices hG : G.val γ = 0 from sub_eq_zero.1 hG
  have cj := continuous_j0 X Y
  have loc : PathHom.LocallyZero (G.comap cj) := fun x => by
    have pull : ∀ {O : Set S3}, O ∈ 𝓝 (unst (X 0) x) → ∃ ε > 0, ∀ y ∈ Metric.ball x ε, unst (X 0) y ∈ O := fun hO => by
      obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 ((continuous_unst (X 0)).continuousAt.preimage_mem_nhds hO)
      exact ⟨ε, hε, hb⟩
    by_cases hx : x ∈ Off0 X Y
    · obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.1 (isOpen_off0 h.curves) x hx
      refine ⟨ε, hε, fun a γ hγ => ?_⟩
      rw [(G.comap cj).eq_of_convex (convex_ball x ε) hb γ (Path.refl a) hγ fun _ => by simpa using hγ 0, PathHom.refl]
    · have hx' : (∃ s, X s = unst (X 0) x) ∨ ∃ s, Y s = unst (X 0) x := by
        by_contra hn
        rw [not_or, not_exists, not_exists] at hn
        exact hx hn
      rcases hx' with ⟨s, hs⟩ | ⟨s, hs⟩
      · obtain ⟨O, hO, h1⟩ := hα s
        obtain ⟨ε, hε, hb⟩ := pull (hs ▸ hO)
        refine ⟨ε, hε, fun a γ hγ => ?_⟩
        obtain ⟨e1, e2⟩ := h1 _ (γ.map cj) fun t => hb _ (hγ t)
        show F.val (γ.map cj) - (Q.val (γ.map cj) • α + P.val (γ.map cj) • β) = 0
        rw [e1, e2]; simp
      · obtain ⟨O, hO, h1⟩ := hβ s
        obtain ⟨ε, hε, hb⟩ := pull (hs ▸ hO)
        refine ⟨ε, hε, fun a γ hγ => ?_⟩
        obtain ⟨e1, e2⟩ := h1 _ (γ.map cj) fun t => hb _ (hγ t)
        show F.val (γ.map cj) - (Q.val (γ.map cj) • α + P.val (γ.map cj) • β) = 0
        rw [e1, e2]; simp
  have hc : Continuous fun s => stereo (X 0) (γ s : S3) := continuous_iff_continuousAt.2 fun s =>
    ContinuousAt.comp (g := stereo (X 0)) (f := fun s => (γ s : S3)) (continuousAt_stereo ((γ s).2.1 0).symm)
      (continuous_subtype_val.comp γ.continuous).continuousAt
  let γ' : Path (⟨_, stereo_mem_off0 a⟩ : Off0 X Y) ⟨_, stereo_mem_off0 a⟩ :=
    ⟨⟨fun s => ⟨_, stereo_mem_off0 (γ s)⟩, hc.subtype_mk _⟩, Subtype.ext (by simp), Subtype.ext (by simp)⟩
  have e1 : G.val γ = (G.comap cj).val γ' := G.congr fun s => Subtype.ext (unst_stereo ((γ s).2.1 0).symm).symm
  rw [e1]
  exact PathHom.eq_zero_of_local (isOpen_off0 h.curves) (generic_off0 h) loc _ γ'

/-- Loops with the linking numbers `(0, 1)` and `(1, 0)`. -/
theorem exists_meridians {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) {P Q : PathHom (Off X Y) ℤ} (H : IsLk X Y r P Q) (b : Off X Y) :
    (∃ c : Path b b, P.val c = 0 ∧ Q.val c = 1) ∧ ∃ c : Path b b, P.val c = 1 ∧ Q.val c = 0 := by
  haveI := pathConnected_off h
  have mv : ∀ {a : Off X Y} (m : Path a a), ∃ c : Path b b, P.val c = P.val m ∧ Q.val c = Q.val m := fun {a} m => by
    let β : Path b a := PathConnectedSpace.somePath b a
    exact ⟨(β.trans m).trans β.symm, by rw [P.trans, P.trans, P.symm]; ring, by rw [Q.trans, Q.trans, Q.symm]; ring⟩
  have sw : Off X Y = Off Y X := by ext z; exact and_comm
  obtain ⟨_, _, h1⟩ := exists_local h rfl 0
  obtain ⟨_, _, h2⟩ := exists_local h.symm sw 0
  obtain ⟨a, m, -, ⟨c, c1, c2, c3, c4⟩, -⟩ := h1 univ univ_mem
  obtain ⟨a', m', -, ⟨c', c1', c2', c3', c4'⟩, -⟩ := h2 univ univ_mem
  obtain ⟨e1, e2⟩ := H.of_link h hr m c1.closedCurve c2 c4 c3
  obtain ⟨e1', e2'⟩ := H.of_link h hr m' c1'.closedCurve c2' c3' c4'
  obtain ⟨d, d1, d2⟩ := mv m
  obtain ⟨d', d1', d2'⟩ := mv m'
  exact ⟨⟨d, d1.trans e1, d2.trans e2⟩, d', d1'.trans e1', d2'.trans e2'⟩

/-- **There is a knot in the complement that links `X` once and does not link `Y`.** -/
theorem exists_ring {X Y : ℝ → S3} (h : KnotPair X Y) : ∃ m : ℝ → S3, Knot m ∧ (∀ s, m s ∈ Off X Y) ∧ IsLink m X 1 ∧ IsLink m Y 0 := by
  obtain ⟨_, _, h1⟩ := exists_local h rfl 0
  obtain ⟨a, m, -, ⟨c, c1, c2, c3, c4⟩, -⟩ := h1 univ univ_mem
  exact ⟨c, c1, fun s => by rw [eq_fract c1.periodic]; exact c2 ⟨_, fract_mem s⟩ ▸ (m _).2, c3, c4⟩

end QOU.TripleLinking
