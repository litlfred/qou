import QOU.Transcendental.MathlibExt.KhesinClosed.DiscExists.RingEqRing

/-!
# Every closed curve bounds a disc: `exists_disc_map`

One step towards `exists_isDisc`; see `DiscExists.lean`.

Archimedean step: T1 exists_disc_map
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

/-- **A contractible closed curve bounds a continuous disc.** -/
theorem exists_disc_map {M : Type*} [TopologicalSpace M] [SimplyConnectedSpace M] {a : ℝ → M}
    (ha : ContinuousOn a (Icc 0 1)) (hac : a 1 = a 0) :
    ∃ G : ℂ → M, ContinuousOn G (Metric.closedBall 0 1) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, G (ring 0 1 s) = a s := by
  obtain ⟨Φ, hΦ, Φa, Φp, Φc⟩ := exists_contraction ha hac
  let S := Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1
  haveI : CompactSpace S := isCompact_iff_compactSpace.1 (isCompact_Icc.prod isCompact_Icc)
  let q : S → Metric.closedBall (0 : ℂ) 1 := fun p => ⟨ring 0 p.1.1 p.1.2, by
    have h1 := norm_ring_sub (z := 0) p.2.1.1 p.1.2
    rw [sub_zero] at h1
    rw [mem_closedBall_zero_iff, h1]; exact p.2.1.2⟩
  have hq : Continuous q := ((continuous_ring 0).comp continuous_subtype_val).subtype_mk _
  have hsurj : Function.Surjective q := by
    rintro ⟨w, hw⟩
    by_cases h0 : w = 0
    · exact ⟨⟨(0, 0), ⟨le_rfl, zero_le_one⟩, ⟨le_rfl, zero_le_one⟩⟩, Subtype.ext (by
        simp [q, ring, h0])⟩
    · have h1 : ‖w‖ ≠ 0 := norm_ne_zero_iff.2 h0
      obtain ⟨s, hs, h2⟩ := exists_ring (w := w / ‖w‖) (by
        rw [norm_div, Complex.norm_real, norm_norm, div_self h1])
      refine ⟨⟨(‖w‖, s), ⟨norm_nonneg _, mem_closedBall_zero_iff.1 hw⟩, hs⟩, Subtype.ext ?_⟩
      change ring 0 ‖w‖ s = w
      have h3 : (‖w‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 h1
      have h4 : ring 0 ‖w‖ s = ‖w‖ * ring 0 1 s := by simp [ring]
      rw [h4, ← h2]; field_simp
  have hquot : IsQuotientMap q := hq.isClosedMap.isQuotientMap hq hsurj
  let Ψ : C(S, M) := ⟨fun p => Φ (1 - p.1.1, p.1.2), by fun_prop⟩
  have hfac : ∀ p p' : S, q p = q p' → Ψ p = Ψ p' := by
    rintro ⟨⟨r, s⟩, hr, hs⟩ ⟨⟨r', s'⟩, hr', hs'⟩ h
    obtain ⟨h1, h2⟩ := ring_eq_ring hr.1 hr'.1 hs hs' (congrArg Subtype.val h)
    change Φ (1 - r, s) = Φ (1 - r', s')
    have h1' : r = r' := h1
    subst h1'
    rcases h2 with h2 | h2 | h2 | h2
    · have h3 : r = 0 := h2
      rw [h3, sub_zero, Φc, Φc]
    · have h3 : s = s' := h2
      rw [h3]
    · have h3 : s = 0 := h2.1
      have h4 : s' = 1 := h2.2
      rw [h3, h4, Φp]
    · have h3 : s = 1 := h2.1
      have h4 : s' = 0 := h2.2
      rw [h3, h4, Φp]
  choose r hr using hsurj
  let G₀ : Metric.closedBall (0 : ℂ) 1 → M := fun w => Ψ (r w)
  have hG₀ : ∀ p, G₀ (q p) = Ψ p := fun p => hfac _ _ (hr (q p))
  have hG₀c : Continuous G₀ := hquot.continuous_iff.2 (Ψ.continuous.congr fun p => (hG₀ p).symm)
  have hex : ∀ w : ℂ, ∃ x : M, ∀ hw : w ∈ Metric.closedBall (0 : ℂ) 1, x = G₀ ⟨w, hw⟩ := fun w => by
    by_cases hw : w ∈ Metric.closedBall (0 : ℂ) 1
    · exact ⟨G₀ ⟨w, hw⟩, fun _ => rfl⟩
    · exact ⟨a 0, fun h => absurd h hw⟩
  choose G hG using hex
  refine ⟨G, continuousOn_iff_continuous_restrict.2 ?_, fun s hs => ?_⟩
  · exact hG₀c.congr fun w => (hG w w.2).symm
  · have h1 := hG₀ ⟨(1, s), ⟨zero_le_one, le_rfl⟩, hs⟩
    have h2 : ring 0 1 s ∈ Metric.closedBall (0 : ℂ) 1 :=
      (q ⟨(1, s), ⟨zero_le_one, le_rfl⟩, hs⟩).2
    rw [hG _ h2]
    refine h1.trans ?_
    change Φ (1 - 1, s) = a s
    rw [sub_self, Φa s hs]

end MathlibExt.KhesinClosed
