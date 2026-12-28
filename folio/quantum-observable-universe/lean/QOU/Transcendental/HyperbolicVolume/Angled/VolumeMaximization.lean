import QOU.Core.AngledGluingPenner
import QOU.Transcendental.HyperbolicVolume.Angled.Critical
import QOU.Transcendental.HyperbolicVolume.Angled.Holonomy
import QOU.Transcendental.HyperbolicVolume.Angled.LinkOfGluing
import QOU.Transcendental.HyperbolicVolume.Angled.Rotation

/-!
# Proof of Futer–Guéritaud, Theorem 1.2

An angle structure is a critical point of the volume exactly when the shapes with these angles
solve the gluing equations around the edges and at the cusps.

* The leading–trailing deformation along a closed curve is tangent, so at a critical point its
  pairing with `log sin` vanishes. That pairing is the real part of the holonomy of the curve, so
  the triangles in the vertex links fit together after scaling. The edge equations follow, and
  `rotation_trivial` gives the imaginary part of the holonomy.
* Conversely, if the holonomy has modulus `1`, the triangles fit together, and `sum_mul_eq_zero`
  shows that `log sin` is orthogonal to all tangent directions.

The source proves the second direction and the equations along a basis of the homology of each
cusp torus by a computation of dimensions ([futer-gueritaud-angled], §§3–5). Here the critical
points are treated directly, without a choice of basis.

Archimedean step: T3 volumeMaximization

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Theorem 1.2.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

/-- **Futer–Guéritaud, Theorem 1.2**, with the metric replaced by the gluing equations.
Cited result: angled-survey#theorem:1.2 (part; missing: that the solutions of the gluing equations
are the complete metrics; the whole theorem is `isCritical_iff_exists_cover`) -/
theorem volumeMaximization : VolumeMaximization := by
  intro n G h _ p hp
  rw [isCritical_iff hp]
  constructor
  · intro hw
    have h0 : ∀ d : Side n, d.2.1 ≠ d.2.2 → ∀ (b : ℕ → Bool) (N : ℕ), walk (step G) d b N = d →
        ∑ j ∈ Finset.range N, (logSin p (sideKey (exitSide (b j) (walk (step G) d b j))) -
          logSin p (sideKey (walk (step G) d b j))) = 0 := by
      intro d hd b N hc
      rcases Nat.eq_zero_or_pos N with rfl | hN
      · simp
      obtain ⟨s, hs, hj⟩ := exists_curve h hd hN hc
      have := hw _ (isTangent_leadingTrailing (R := ℝ) h hs)
      rw [← neg_eq_zero, ← this, ← Finset.sum_neg_distrib]
      simp only [leadingTrailing, Finset.sum_apply, Int.cast_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun j hj' => ?_
      rw [hj j (Finset.mem_range.1 hj'), segOf_leading, segOf_trailing]
      simp [Pi.single_apply, sub_mul, Finset.sum_sub_distrib, logSin]
    obtain ⟨m, h1, h2⟩ := exists_scaling h (logSin p) h0
    refine ⟨fun φ hφ => ?_, fun s N hs => ?_⟩
    · obtain ⟨e, rfl⟩ : ∃ e : ProperSide n, cornerFlag e.1 = φ := by
        have : ∀ k l : Fin 4, k ≠ l → ∃ v w, v ≠ w ∧ rotFace v w = k ∧
          rotFace v (rotFace v w) = l := by decide
        obtain ⟨i, k, l⟩ := φ
        obtain ⟨v, w, hvw, rfl, rfl⟩ := this k l hφ
        exact ⟨⟨(i, v, w), hvw⟩, rfl⟩
      have ha := hp.edge _ hφ
      rw [edgeSum_cornerFlag h] at ha ⊢
      simp only [log_shape hp]
      rw [Finset.sum_add_distrib, ← Finset.sum_mul, ← Complex.ofReal_sum, ← Complex.ofReal_sum, ha]
      let u : ProperSide n → ℝ := fun e =>
        m (rot (rot e.1)) + logSin p (sideKey (rot (rot e.1)))
      have t : ∀ e : ProperSide n, logSin p ((sideKey e.1).1, (sideKey e.1).2 + 1) -
          logSin p ((sideKey e.1).1, (sideKey e.1).2 + 2) = u e - u (aroundSide h e) := by
        intro e
        have := h2 (rot e.1) (rot_ne e.2)
        simp only [u, aroundSide, rot_rot_rot, this, h1, sideKey_rot e.2, sideKey_rot_rot e.2]
        ring
      simp only [t, ← Function.iterate_succ_apply' (aroundSide h)]
      rw [Finset.sum_range_sub' fun j => u ((aroundSide h)^[j] e), Function.iterate_minimalPeriod]
      simp
    · obtain ⟨d, hd, b, hc, hj⟩ := exists_walk h hs
      rw [holonomy_eq h hp hd fun j _ => hj j, h0 d hd b N hc, Complex.ofReal_zero, zero_add]
      let F := linkOfGluing h hp m h1 h2
      have hw : ∀ j, (walk F.move ⟨d, hd⟩ b j).1 = walk (step G) d b j := by
        intro j
        induction j with
        | zero => rfl
        | succ j ih =>
          rw [walk, walk, ← ih]
          cases b j <;> rfl
      have := F.rotation_trivial (d := ⟨d, hd⟩) (b := b) (N := N) (Subtype.ext ((hw N).trans hc))
      rw [← this]
      congr 3
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [← hw]
      cases b j <;> rfl
  · rintro ⟨-, hH⟩ w hw
    obtain ⟨m, h1, h2⟩ := exists_scaling h (logSin p) fun d hd b N hc => by
      rcases Nat.eq_zero_or_pos N with rfl | hN
      · simp
      obtain ⟨s, hs, hj⟩ := exists_curve h hd hN hc
      have := congrArg norm (hH s N hs)
      rw [holonomy_eq h hp hd hj, Complex.norm_exp, norm_one, Real.exp_eq_one_iff] at this
      simpa only [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero,
        add_zero] using this
    exact sum_mul_eq_zero h h1 h2 hw

end QOU.HyperbolicVolume.Angled
