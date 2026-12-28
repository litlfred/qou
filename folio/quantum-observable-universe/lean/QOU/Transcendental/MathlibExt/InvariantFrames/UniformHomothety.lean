import QOU.Transcendental.MathlibExt.InvariantFrames.Transition
import QOU.Transcendental.MathlibExt.InvariantFrames.UniformBaseMap
import QOU.Transcendental.MathlibExt.LocalIsometryJetForm

/-!
# Germs of homotheties to a homogeneous geometry extend to a uniform domain

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`. Let `q` be a family of frames
over a second geometry `(g', J')` in which the tensors `g'` and `J'` are the constant tensors `g₀`
and `J₀`. Let `Θ` be a form with values in the algebra of the frame `(x₀, 1)` of `(g, J)` that
corresponds to `q` by a linear homothety `U`. Then there is a homothety from a domain `V` to `T`, and
each germ of a homothety at a point of `V` with the value `x₀` extends to `V`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.exists_uniform_homothety`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology LocalAction
open scoped ContDiff

variable {E W : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup W]
  [NormedSpace ℝ W]
  {T : Set E} {g g' : E → E →L[ℝ] E →L[ℝ] ℝ} {J J' : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- A family of frames, with a section of its projection to the base, in which the tensors `g'` and
`J'` are constant. -/
structure IsFrameFamily (g' : E → E →L[ℝ] E →L[ℝ] ℝ) (J' : E → E →L[ℝ] E) (y₀ : E)
    (g₀ : E → E → ℝ) (J₀ : E → E) (q : W → E × (E →L[ℝ] E)) (s : E → W) : Prop where
  zero : s y₀ = 0
  diff : ∀ᶠ a in 𝓝 0, DifferentiableAt ℝ q a
  sect : ∀ᶠ y in 𝓝 y₀, ContDiffAt ℝ ∞ s y ∧ (q (s y)).1 = y
  inv : ∀ᶠ a in 𝓝 0, (q a).2.IsInvertible
  metric : ∀ᶠ a in 𝓝 0, ∀ v w, g' (q a).1 ((q a).2 v) ((q a).2 w) = g₀ v w
  endo : ∀ᶠ a in 𝓝 0, ∀ v, J' (q a).1 ((q a).2 v) = (q a).2 (J₀ v)

/-- **Germs of homotheties to a homogeneous geometry extend to a uniform domain.** -/
theorem Geometry.exists_uniform_homothety [FiniteDimensional ℝ E] (G : Geometry T g J Γ)
    (hom : ∀ y ∈ T, ∀ y' ∈ T, ∃ σ, IsLocalAut T g J σ y ∧ σ y = y') {x₀ : E} (hx₀ : x₀ ∈ T)
    {y₀ : E} (smN : ∀ᶠ y in 𝓝 y₀, ContDiffAt ℝ 2 g' y) (symmN : ∀ y v w, g' y v w = g' y w v)
    (posN : ∀ᶠ y in 𝓝 y₀, ∀ v, v ≠ 0 → 0 < g' y v v)
    {g₀ : E → E → ℝ} {J₀ : E → E} {q : W → E × (E →L[ℝ] E)} {s : E → W}
    (hq : IsFrameFamily g' J' y₀ g₀ J₀ q s)
    {Θ : W → W →L[ℝ] E × (E →L[ℝ] E)} (hΘ : ∀ᶠ a in 𝓝 0, ContDiffAt ℝ ∞ Θ a)
    (hΘL : ∀ᶠ a in 𝓝 0, ∀ h, Θ a h ∈
      stab (frameField Γ) (invariants T g J) (x₀, ContinuousLinearMap.id ℝ E))
    (mc : ∀ᶠ a in 𝓝 0, ∀ h k, fderiv ℝ Θ a h k - fderiv ℝ Θ a k h =
      -structureFn (frameField Γ) (x₀, ContinuousLinearMap.id ℝ E) (Θ a h) (Θ a k))
    {U : E →L[ℝ] E} (hU : ∀ᶠ a in 𝓝 0, ∀ h v, (fderiv ℝ q a h).1 = (q a).2 v → (Θ a h).1 = U v)
    {c r : ℝ} (hc : 0 < c) (hr : r ≠ 0) (hUg : ∀ v w, g x₀ (U v) (U w) = c * g₀ v w)
    (hUJ : ∀ v, U (J₀ v) = r • J x₀ (U v)) :
    ∃ V, IsOpen V ∧ y₀ ∈ V ∧ (∃ f, ∀ y ∈ V, IsHomothetyAt g' J' T g J c r f y) ∧
      ∀ y₁ ∈ V, ∀ f, IsHomothetyAt g' J' T g J c r f y₁ → f y₁ = x₀ →
        ∃ f', (∀ y ∈ V, IsHomothetyAt g' J' T g J c r f' y) ∧ f' =ᶠ[𝓝 y₁] f := by
  have idi : (ContinuousLinearMap.id ℝ E).IsInvertible := ⟨ContinuousLinearEquiv.refl ℝ E, rfl⟩
  have h₀ : ((x₀, ContinuousLinearMap.id ℝ E) : E × (E →L[ℝ] E)) ∈ frames T := ⟨hx₀, idi⟩
  obtain ⟨V₀, hV₀, H⟩ := G.exists_uniform_base_map hom h₀ hq.diff hq.zero hq.sect hΘ hΘL mc hU
  -- the tensors in a frame are invariant
  have met (v w : E) : (fun u : E × (E →L[ℝ] E) => g u.1 (u.2 v) (u.2 w)) ∈ invariants T g J := by
    refine ⟨fun u hu => ?_, fun σ u hσ _ => hσ.self_of_nhds.2.2.2.1 _ _⟩
    have h1 : ContDiffAt ℝ ∞ (fun u : E × (E →L[ℝ] E) => g u.1) u :=
      (G.metric.contDiffAt (G.isOpen.mem_nhds hu.1)).comp u contDiffAt_fst
    exact ((h1.clm_apply (contDiffAt_snd.clm_apply contDiffAt_const)).clm_apply
      (contDiffAt_snd.clm_apply contDiffAt_const)).contDiffWithinAt
  have cpx (v w : E) : (fun u : E × (E →L[ℝ] E) => g u.1 (J u.1 (u.2 v)) (u.2 w)) ∈
      invariants T g J := by
    refine ⟨fun u hu => ?_, fun σ u hσ _ => ?_⟩
    · have h1 : ContDiffAt ℝ ∞ (fun u : E × (E →L[ℝ] E) => g u.1) u :=
        (G.metric.contDiffAt (G.isOpen.mem_nhds hu.1)).comp u contDiffAt_fst
      have h2 : ContDiffAt ℝ ∞ (fun u : E × (E →L[ℝ] E) => J u.1) u :=
        (G.endo.contDiffAt (G.isOpen.mem_nhds hu.1)).comp u contDiffAt_fst
      exact ((h1.clm_apply (h2.clm_apply (contDiffAt_snd.clm_apply contDiffAt_const))).clm_apply
        (contDiffAt_snd.clm_apply contDiffAt_const)).contDiffWithinAt
    · obtain ⟨-, -, -, h1, h2⟩ := hσ.self_of_nhds
      change g (σ u.1) (J (σ u.1) (fderiv ℝ σ u.1 (u.2 v))) (fderiv ℝ σ u.1 (u.2 w)) = _
      rw [← h2, h1]
  have cs : Tendsto s (𝓝 y₀) (𝓝 0) := by
    have := hq.sect.self_of_nhds.1.continuousAt.tendsto
    rwa [hq.zero] at this
  obtain ⟨V, hV, hVo, hyV⟩ := mem_nhds_iff.mp (inter_mem hV₀ (inter_mem (inter_mem smN posN)
    ((hq.sect.mono fun _ h => h.2).and ((cs.eventually hq.inv).and
      ((cs.eventually hq.metric).and (cs.eventually hq.endo))))))
  -- the maps of the base are homotheties
  have good {F : E → E × (E →L[ℝ] E)} (hF : ∀ y ∈ V₀, F y ∈ frames T ∧
      (∀ φ ∈ invariants T g J, φ (F y) = φ (x₀, ContinuousLinearMap.id ℝ E)) ∧
      ContDiffAt ℝ ∞ (fun y => (F y).1) y ∧
      ∀ v, fderiv ℝ (fun y => (F y).1) y ((q (s y)).2 v) = (F y).2 (U v)) :
      ∀ y ∈ V, IsHomothetyAt g' J' T g J c r (fun y => (F y).1) y := by
    intro y hy
    filter_upwards [hVo.mem_nhds hy] with z hz
    obtain ⟨z1, -, z2, ⟨e, z3⟩, z4, z5⟩ := hV hz
    obtain ⟨k1, k2, k3, k4⟩ := hF z z1
    have sur (v : E) : ∃ w, (q (s z)).2 w = v :=
      ⟨e.symm v, by rw [← z3]; exact e.apply_symm_apply v⟩
    simp only [z2] at z4 z5
    refine ⟨k1.1, k3, fun v w => ?_, fun v => ?_⟩
    · obtain ⟨v, rfl⟩ := sur v
      obtain ⟨w, rfl⟩ := sur w
      rw [k4, k4, z4, ← hUg]
      exact k2 _ (met (U v) (U w))
    · obtain ⟨v, rfl⟩ := sur v
      rw [z5, k4, k4, hUJ, map_smul]
      congr 1
      by_contra hne
      have h1 := G.pos _ k1.1 _ (sub_ne_zero.mpr hne)
      obtain ⟨e', he'⟩ := k1.2
      obtain ⟨w, hw⟩ : ∃ w, (F z).2 w = (F z).2 (J x₀ (U v)) - J (F z).1 ((F z).2 (U v)) :=
        ⟨e'.symm _, by rw [← he']; exact e'.apply_symm_apply _⟩
      have h2 : g (F z).1 ((F z).2 (J x₀ (U v)) - J (F z).1 ((F z).2 (U v))) ((F z).2 w) = 0 := by
        have h3 := k2 _ (met (J x₀ (U v)) w)
        have h4 := k2 _ (cpx (U v) w)
        rw [map_sub, ContinuousLinearMap.sub_apply, h3, h4]
        exact sub_self _
      rw [hw] at h2
      exact h1.ne' h2
  obtain ⟨F₀, hF₀, hF₀'⟩ := H y₀ (hV hyV).1 _ idi fun _ _ => rfl
  have hf₀ := good hF₀'
  refine ⟨V, hVo, hyV, ⟨_, hf₀⟩, fun y₁ hy₁ f hf h1 => ?_⟩
  obtain ⟨z1, ⟨z6, z7⟩, z2, ⟨e, z3⟩, -⟩ := hV hy₁
  obtain ⟨k1, k2, k3, k4⟩ := hF₀' y₁ z1
  obtain ⟨σ, l1, l2, l3⟩ := hf.transition hc hr z7 (hf₀ y₁ hy₁)
  obtain ⟨m1, -⟩ := l1.lift G k1.2
  have m2 : lift σ (F₀ y₁) = (x₀, (fderiv ℝ σ (F₀ y₁).1).comp (F₀ y₁).2) :=
    Prod.ext (l2.trans h1) rfl
  rw [m2] at m1
  obtain ⟨F, n1, n2⟩ := H y₁ z1 _ m1.2 fun φ hφ => by
    rw [← m2, hφ.2 σ _ l1 k1.2]; exact k2 φ hφ
  have n3 := good n2 y₁ hy₁
  refine ⟨_, good n2, homothety_eq_of_jet_form hc z6 symmN z7
    (n3.self_of_nhds.2.1.of_le two_le_infty)
    (hf.self_of_nhds.2.1.of_le two_le_infty) (n3.mono fun u h => h.2.2.1)
    (hf.mono fun u h => h.2.2.1) ?_ ?_⟩
  · change (F y₁).1 = f y₁
    rw [n1, h1]
  · ext1 v
    obtain ⟨v, rfl⟩ : ∃ w, (q (s y₁)).2 w = v :=
      ⟨e.symm v, by rw [← z3]; exact e.apply_symm_apply v⟩
    rw [(n2 y₁ z1).2.2.2, n1, ← l3, k4]
    rfl

end MathlibExt.InvariantFrames
