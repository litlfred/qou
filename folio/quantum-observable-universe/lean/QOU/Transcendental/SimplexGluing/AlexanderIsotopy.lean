import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.MetricSpace.Bounded

/-!
# SimplexGluing: the Alexander trick

* `exists_alexander_isotopy`: let `h` be a homeomorphism of a normed space that is the identity off a bounded set
  `K`, star-shaped about `0`. Then `h` is isotopic to the identity, through homeomorphisms that are the identity off
  `K`. At the time `t > 0` the homeomorphism is `x ↦ t • h (t⁻¹ • x)`.

Archimedean step: T3 `exists_alexander_isotopy`
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.Core.SimplexGluing

/-- **The Alexander trick.** -/
theorem exists_alexander_isotopy {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {K : Set E}
    (hb : Bornology.IsBounded K) (hK : ∀ x ∈ K, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → t • x ∈ K) (h : E ≃ E) (ch : Continuous h)
    (ch' : Continuous h.symm) (hid : ∀ x, x ∉ K → h x = x) :
    ∃ H : ℝ → E ≃ E, ContinuousOn (fun p : ℝ × E => H p.1 p.2) {p | 0 ≤ p.1} ∧
      ContinuousOn (fun p : ℝ × E => (H p.1).symm p.2) {p | 0 ≤ p.1} ∧ (∀ x, H 0 x = x) ∧ (∀ x, H 1 x = h x) ∧
      ∀ t, 0 ≤ t → t ≤ 1 → ∀ x, x ∉ K → H t x = x := by
  have hid' : ∀ x, x ∉ K → h.symm x = x := fun x hx => by
    rw [Equiv.symm_apply_eq, hid x hx]
  have hm : ∀ x ∈ K, h x ∈ K := fun x hx => by
    by_contra hn
    exact hn (by rwa [h.injective (hid _ hn)])
  have hm' : ∀ x ∈ K, h.symm x ∈ K := fun x hx => by
    by_contra hn
    have := hid _ hn
    rw [h.apply_symm_apply] at this
    exact hn (this ▸ hx)
  -- The formula, for one map.
  let F : (E → E) → ℝ → E → E := fun g t x => if t = 0 then x else t • g (t⁻¹ • x)
  have F0 : ∀ g x, F g 0 x = x := fun g x => if_pos rfl
  have F1 : ∀ g {t : ℝ} x, t ≠ 0 → F g t x = t • g (t⁻¹ • x) := fun g t x ht => if_neg ht
  have key : ∀ g : E → E, Continuous g → (∀ x, x ∉ K → g x = x) → (∀ x ∈ K, g x ∈ K) →
      ContinuousOn (fun p : ℝ × E => F g p.1 p.2) {p | 0 ≤ p.1} := by
    intro g cg hg hgK
    -- `g` moves points by a bounded amount.
    obtain ⟨C, hC⟩ : ∃ C : ℝ, ∀ x, ‖g x - x‖ ≤ C := by
      obtain ⟨R, hR⟩ := hb.exists_norm_le
      refine ⟨max 0 (R + R), fun x => ?_⟩
      by_cases hx : x ∈ K
      · exact ((norm_sub_le _ _).trans (add_le_add (hR _ (hgK x hx)) (hR x hx))).trans (le_max_right _ _)
      · rw [hg x hx, sub_self, norm_zero]; exact le_max_left _ _
    rintro ⟨t, x⟩ ht
    have ht' : (0 : ℝ) ≤ t := ht
    rcases eq_or_lt_of_le ht' with rfl | ht
    · have b : ∀ p : ℝ × E, 0 ≤ p.1 → ‖F g p.1 p.2 - p.2‖ ≤ p.1 * C := fun p hp => by
        rcases eq_or_lt_of_le hp with h0 | h0
        · rw [← h0, F0, sub_self, norm_zero, zero_mul]
        · have : F g p.1 p.2 - p.2 = p.1 • (g (p.1⁻¹ • p.2) - p.1⁻¹ • p.2) := by
            rw [F1 g _ h0.ne', smul_sub, smul_smul, mul_inv_cancel₀ h0.ne', one_smul]
          rw [this, norm_smul, Real.norm_of_nonneg hp]
          exact mul_le_mul_of_nonneg_left (hC _) hp
      have l : Tendsto (fun p : ℝ × E => p.1 * C) (𝓝[{p | 0 ≤ p.1}] ((0 : ℝ), x)) (𝓝 0) := by
        have : Tendsto (fun p : ℝ × E => p.1 * C) (𝓝 ((0 : ℝ), x)) (𝓝 (0 * C)) :=
          (continuous_fst.mul continuous_const).tendsto _
        rw [zero_mul] at this
        exact this.mono_left nhdsWithin_le_nhds
      have d : Tendsto (fun p : ℝ × E => F g p.1 p.2 - p.2) (𝓝[{p | 0 ≤ p.1}] ((0 : ℝ), x)) (𝓝 0) :=
        squeeze_zero_norm' (eventually_nhdsWithin_of_forall b) l
      have e := d.add ((continuous_snd.tendsto ((0 : ℝ), x)).mono_left
        (nhdsWithin_le_nhds (s := {p : ℝ × E | 0 ≤ p.1})))
      change Tendsto _ _ (𝓝 (F g 0 x))
      rw [F0]
      simpa only [sub_add_cancel, zero_add] using e
    · have o : {p : ℝ × E | p.1 ≠ 0} ∈ 𝓝 (t, x) := (isOpen_ne_fun continuous_fst continuous_const).mem_nhds ht.ne'
      have c : ContinuousOn (fun p : ℝ × E => p.1 • g (p.1⁻¹ • p.2)) {p | p.1 ≠ 0} := by
        have i : ContinuousOn (fun p : ℝ × E => p.1⁻¹) {p | p.1 ≠ 0} := continuousOn_fst.inv₀ fun _ h => h
        exact continuousOn_fst.smul (cg.comp_continuousOn (i.smul continuousOn_snd))
      exact ((c.congr fun p hp => F1 g p.2 hp).continuousAt o).continuousWithinAt
  have inv : ∀ g k : E → E, (∀ x, k (g x) = x) → ∀ t x, F k t (F g t x) = x := fun g k hk t x => by
    by_cases ht : t = 0
    · rw [ht, F0, F0]
    · rw [F1 g x ht, F1 k _ ht, smul_smul, inv_mul_cancel₀ ht, one_smul, hk, smul_smul, mul_inv_cancel₀ ht, one_smul]
  refine ⟨fun t => ⟨F h t, F h.symm t, inv _ _ h.symm_apply_apply t, inv _ _ h.apply_symm_apply t⟩,
    key h ch hid hm, key h.symm ch' hid' hm', F0 h, fun x => ?_, fun t t0 t1 x hx => ?_⟩
  · change F h 1 x = _
    rw [F1 _ _ one_ne_zero, inv_one, one_smul, one_smul]
  · change F h t x = x
    by_cases ht : t = 0
    · rw [ht, F0]
    · rw [F1 _ _ ht, hid, smul_smul, mul_inv_cancel₀ ht, one_smul]
      intro hK'
      refine hx ?_
      have := hK _ hK' t t0 t1
      rwa [smul_smul, mul_inv_cancel₀ ht, one_smul] at this

end QOU.Core.SimplexGluing
