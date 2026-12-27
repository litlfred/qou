import QOU.Transcendental.HyperbolicVolume.Angled.Metric.IsometryLinear

/-!
# Isometries of `ℍ³` that agree on an open set

Two isometries of `ℍ³` that agree on a nonempty open set are equal. Both come from linear maps of
Hermitian matrices, and the points of an open set span the Hermitian matrices.

Archimedean step: T3 isometry_eq_of_isOpen
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.HyperbolicVolume QOU.FluidDynamics Filter Topology

/-- **Isometries that agree on a nonempty open set are equal.** -/
theorem isometry_eq_of_isOpen {g g' : H3 → H3} (hg : Isometry g) (hg' : Isometry g') {W : Set H3}
    (hW : IsOpen W) {w : H3} (hw : w ∈ W) (h : ∀ y ∈ W, g y = g' y) : g = g' := by
  obtain ⟨A, hA, hAl⟩ := exists_linear_of_isometry hg
  obtain ⟨A', hA', hAl'⟩ := exists_linear_of_isometry hg'
  have hQ : ∀ p : H3, 0 < Bf (liftH p) (liftH p) := fun p => by
    have := p.pos
    have e : Bf (liftH p) (liftH p) = p.t ^ 2 := by
      simp only [Bf, liftH, Complex.sq_norm, Complex.normSq_apply]
      simp
    rw [e]; positivity
  have Bs : ∀ (r : ℝ) X, Bf (r • X) (r • X) = r ^ 2 * Bf X X := fun r X => by
    simp only [Bf, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    simp
    ring
  -- the two linear maps agree over `W`
  have h1 : ∀ y ∈ W, (A - A') (liftH y) = 0 := fun y hy => by
    obtain ⟨r, hr, e⟩ := hAl y
    obtain ⟨s, hs, e'⟩ := hAl' y
    rw [← h y hy] at e'
    have e1 := hA (liftH y) (liftH y)
    have e2 := hA' (liftH y) (liftH y)
    rw [e, Bs] at e1
    rw [e', Bs] at e2
    have e3 : r = s := (pow_left_inj₀ hr.le hs.le two_ne_zero).1
      (mul_right_cancel₀ (hQ (g y)).ne' (e1.trans e2.symm))
    rw [LinearMap.sub_apply, e, e', e3, sub_self]
  -- so they are equal
  obtain ⟨z, t, ht⟩ := w
  have near : ∀ (γ : ℝ → ℂ × ℝ), Continuous γ → γ 0 = (z, t) → ∀ᶠ ε in 𝓝 (0 : ℝ),
      ∃ hp : 0 < (γ ε).2, (⟨(γ ε).1, (γ ε).2, hp⟩ : H3) ∈ W := fun γ hγ h0 => by
    have hO := H3.isOpenEmbedding_coords.isOpenMap W hW
    have h2 : γ 0 ∈ H3.coords '' W := ⟨_, hw, h0.symm⟩
    filter_upwards [hγ.continuousAt.eventually (hO.mem_nhds h2)] with ε ⟨p, hp, e⟩
    rw [← e]
    exact ⟨p.pos, hp⟩
  obtain ⟨ε, ⟨⟨a0, a1⟩, ⟨b0, b1⟩, ⟨c0, c1⟩⟩, hε⟩ :=
    (((near (fun ε => (z, t + ε)) (by fun_prop) (by simp)).and
      ((near (fun ε => (z + ε, t)) (by fun_prop) (by simp)).and
        (near (fun ε => (z + ε * Complex.I, t)) (by fun_prop) (by simp)))).filter_mono
          nhdsWithin_le_nhds |>.and (self_mem_nhdsWithin (s := Set.Ioi (0 : ℝ)))).exists
  have hε : 0 < ε := hε
  set B := A - A'
  have k0 := h1 _ hw
  have ka := h1 _ a1
  have kb := h1 _ b1
  have kc := h1 _ c1
  have B1 : B (1, 0, 0) = 0 := by
    have e : ((t + ε) ^ 2 - t ^ 2) • ((1 : ℝ), (0 : ℂ), (0 : ℝ)) =
        liftH ⟨z, t + ε, a0⟩ - liftH ⟨z, t, ht⟩ := by simp [liftH]
    have := congrArg B e
    rw [map_smul, map_sub, k0, ka, sub_zero] at this
    exact (smul_eq_zero.1 this).resolve_left (by nlinarith)
  have hx : ∀ x : ℝ, B (x, 0, 0) = 0 := fun x => by
    rw [show ((x, 0, 0) : ℝ × ℂ × ℝ) = x • (1, 0, 0) by simp, map_smul, B1, smul_zero]
  have B2 : ∀ (u : ℂ) (hp : 0 < t), B (liftH ⟨z + ε * u, t, hp⟩) = 0 → B (0, u, 0) = 0 := by
    intro u hp hu
    have e : ε • ((0 : ℝ), u, (0 : ℝ)) = liftH ⟨z + ε * u, t, hp⟩ - liftH ⟨z, t, ht⟩ -
        (‖z + ε * u‖ ^ 2 - ‖z‖ ^ 2, 0, 0) := by simp [liftH]
    have := congrArg B e
    rw [map_smul, map_sub, map_sub, hu, k0, hx, sub_zero, sub_zero] at this
    exact (smul_eq_zero.1 this).resolve_left hε.ne'
  have B3 := B2 1 b0 (by simpa only [mul_one] using kb)
  have B4 := B2 Complex.I c0 kc
  have hB : ∀ X, B X = 0 := by
    have hz : ∀ u : ℂ, B (0, u, 0) = 0 := fun u => by
      have e : ((0 : ℝ), u, (0 : ℝ)) = u.re • (0, 1, 0) + u.im • (0, Complex.I, 0) := by
        simp [Complex.re_add_im]
      rw [e, map_add, map_smul, map_smul, B3, B4, smul_zero, smul_zero, add_zero]
    have h0 : B (0, 0, 1) = 0 := by
      have e : ((0 : ℝ), (0 : ℂ), (1 : ℝ)) =
          liftH ⟨z, t, ht⟩ - (‖z‖ ^ 2 + t ^ 2, 0, 0) - (0, z, 0) := by simp [liftH]
      rw [e, map_sub, map_sub, k0, hx, hz, sub_zero, sub_zero]
    rintro ⟨x, u, y⟩
    have e : (x, u, y) = (x, 0, 0) + (0, u, 0) + y • ((0 : ℝ), (0 : ℂ), (1 : ℝ)) := by simp
    rw [e, map_add, map_add, map_smul, hx, hz, h0, smul_zero, add_zero, add_zero]
  -- and so are the isometries
  funext p
  obtain ⟨r, hr, e⟩ := hAl p
  obtain ⟨s, hs, e'⟩ := hAl' p
  have e1 : r • liftH (g p) = s • liftH (g' p) := by
    rw [← e, ← e']; exact sub_eq_zero.1 (hB (liftH p))
  have e2 : r = s := by simpa [liftH] using congrArg (fun X : ℝ × ℂ × ℝ => X.2.2) e1
  rw [e2] at e1
  have e3 := smul_right_injective _ hs.ne' e1
  have hz : (g p).z = (g' p).z := congrArg (fun X : ℝ × ℂ × ℝ => X.2.1) e3
  have ht : ‖(g p).z‖ ^ 2 + (g p).t ^ 2 = ‖(g' p).z‖ ^ 2 + (g' p).t ^ 2 :=
    congrArg (fun X : ℝ × ℂ × ℝ => X.1) e3
  rw [hz] at ht
  exact H3.ext hz ((pow_left_inj₀ (g p).pos.le (g' p).pos.le two_ne_zero).1 (add_left_cancel ht))

end QOU.HyperbolicVolume.Angled
