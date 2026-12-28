/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Topology.Path
import QOU.Transcendental.MathlibExt.FormPrimitive.Along

/-!
# The integral of a holomorphic form along a continuous path

`HasIntegral ω γ c` says that `ω` has a primitive `G` along the path `γ` with `G 1 - G 0 = c`. For a
path that is only continuous this is the definition of the integral. The integral over a path that
follows two paths is the sum (`HasIntegral.trans`).

Archimedean step: T2 `HasIntegral.trans`
-/

set_option autoImplicit false

open Filter Topology

open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]
  {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {x y z : X} {c d : ℂ}

theorem IsPrim.add_const {W : X → ℂ} (h : IsPrim ω W x) (c : ℂ) : IsPrim ω (fun x =>
    W x + c) x := by
  filter_upwards [h] with y hy
  have := hy.add (hasMFDerivAt_const (I := 𝓘(ℂ)) (I' := 𝓘(ℂ)) c y)
  rwa [add_zero] at this

open unitInterval

/-- **The integral of `ω` along the path `γ` is `c`.** -/
def HasIntegral (ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (γ : Path x y) (c : ℂ) : Prop :=
  ∃ G : I → ℂ, IsPrimAlong ω γ G ∧ G 1 - G 0 = c

theorem HasIntegral.refl (hω : ∃ W, IsPrim ω W x) : HasIntegral ω (Path.refl x) 0 := by
  obtain ⟨W, hW⟩ := hω
  exact ⟨fun _ => W x, fun _ => ⟨W, hW, Eventually.of_forall fun _ => rfl⟩, sub_self _⟩

theorem HasIntegral.cast {x' y' : X} {γ : Path x y} (h : HasIntegral ω γ c) (hx : x' = x) (hy : y' =
    y) :
    HasIntegral ω (γ.cast hx hy) c := h

theorem HasIntegral.trans [IsManifold 𝓘(ℂ) 1 X] {γ : Path x y} {γ' : Path y z} (h :
    HasIntegral ω γ c)
    (h' : HasIntegral ω γ' d) : HasIntegral ω (γ.trans γ') (c + d) := by
  obtain ⟨G, hG, rfl⟩ := h
  obtain ⟨G', hG', rfl⟩ := h'
  -- the point of parameter `t` on the two paths
  let a : I → I := fun t => Set.projIcc 0 1 zero_le_one (2 * (t : ℝ))
  let b : I → I := fun t => Set.projIcc 0 1 zero_le_one (2 * (t : ℝ) - 1)
  have ha : Continuous a := by fun_prop
  have hb : Continuous b := by fun_prop
  have a1 : ∀ t : I, (1 : ℝ) / 2 ≤ t → a t = 1 := fun t ht =>
    Set.projIcc_of_right_le _ (by linarith)
  have b0 : ∀ t : I, (t : ℝ) ≤ 1 / 2 → b t = 0 := fun t ht =>
    Set.projIcc_of_le_left _ (by linarith)
  have l : ∀ t : I, (t : ℝ) ≤ 1 / 2 → γ.trans γ' t = γ (a t) := fun t ht => by
    rw [Path.trans_apply, dif_pos ht]
    exact congrArg γ (Set.projIcc_of_mem _ ⟨by linarith [t.2.1], by linarith⟩).symm
  have r : ∀ t : I, (1 : ℝ) / 2 ≤ t → γ.trans γ' t = γ' (b t) := fun t ht => by
    rcases ht.eq_or_lt with h | h
    · rw [l t h.ge, a1 t ht, b0 t h.ge, γ.target, γ'.source]
    · rw [Path.trans_apply, dif_neg (not_le.2 h)]
      exact congrArg γ' (Set.projIcc_of_mem _ ⟨by linarith, by linarith [t.2.2]⟩).symm
  have hc : Continuous fun t : I => (t : ℝ) := continuous_subtype_val
  refine ⟨fun t => G (a t) - G 1 + (G' (b t) - G' 0), fun t => ?_, ?_⟩
  · rcases lt_trichotomy (t : ℝ) (1 / 2) with h | h | h
    · obtain ⟨W, hW, e⟩ := hG (a t)
      rw [← l t h.le] at hW
      refine ⟨_, IsPrim.add_const hW (-G 1), ?_⟩
      filter_upwards [ha.continuousAt.eventually e,
          hc.continuousAt.eventually_lt continuousAt_const h]
        with w h1 h2
      rw [h1, b0 w h2.le, l w h2.le]
      ring
    · obtain ⟨W, hW, e⟩ := hG (a t)
      obtain ⟨W', hW', e'⟩ := hG' (b t)
      have h1 : γ' (b t) = γ (a t) := (r t h.ge).symm.trans (l t h.le)
      rw [h1] at hW'
      have k1 := e.self_of_nhds
      have k2 := e'.self_of_nhds
      rw [a1 t h.ge] at k1
      rw [b0 t h.le] at k2
      have h2 := (map_continuous (γ.trans γ')).continuousAt.eventually
        (by rw [l t h.le]; exact hW.eventually_sub_eq hW')
      rw [← l t h.le] at hW
      refine ⟨_, IsPrim.add_const hW (-G 1), ?_⟩
      filter_upwards [ha.continuousAt.eventually e, hb.continuousAt.eventually e',
          h2] with w h3 h4 h5
      rcases le_total (w : ℝ) (1 / 2) with h6 | h6
      · rw [h3, b0 w h6, l w h6]
        ring
      · rw [a1 w h6, h4, k2, k1, r w h6]
        rw [r w h6] at h5
        have h7 : γ' 0 = γ 1 := by rw [γ.target, γ'.source]
        rw [a1 t h.ge] at h5
        rw [h7]
        linear_combination -h5
    · obtain ⟨W, hW, e⟩ := hG' (b t)
      rw [← r t h.le] at hW
      refine ⟨_, IsPrim.add_const hW (-G' 0), ?_⟩
      filter_upwards [hb.continuousAt.eventually e,
          continuousAt_const.eventually_lt hc.continuousAt h]
        with w h1 h2
      rw [h1, a1 w h2.le, r w h2.le]
      ring
  · have e1 : b 1 = 1 := Set.projIcc_of_right_le _ (by norm_num)
    have e2 : a 0 = 0 := Set.projIcc_of_le_left _ (by norm_num)
    have e3 : a 1 = 1 := a1 1 (by norm_num)
    have e4 : b 0 = 0 := b0 0 (by norm_num)
    simp only [e1, e2, e3, e4]
    ring

end MathlibExt.FormPrimitive
