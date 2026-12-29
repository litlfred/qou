import QOU.Transcendental.MathlibExt.IdealLimit.ContinuousVertexValues

/-!
# The volume integral when the vertices go to the boundary

The integral of the volume form over a simplex is a function of the four coordinate vectors of the
vertices. It satisfies the five-term relation, is alternating, does not change when a vertex is scaled, and
converges when the vertices go to four different lines of the plane.

Archimedean step: T3 `MathlibExt.GeneralLinear.tendsto_tetraIntegral`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- **The integrals converge when the vertices go to four different lines.** -/
theorem tendsto_tetraIntegral {a b c e : Fin 2 → ℂ} (a' b' c' e' : Fin 2 → ℂ) (h₁ : area a b ≠ 0) (h₂ : area a c ≠ 0)
    (h₃ : area a e ≠ 0) (h₄ : area b c ≠ 0) (h₅ : area b e ≠ 0) (h₆ : area c e ≠ 0) :
    Tendsto (fun n => tetraIntegral (rankOne a + cornerScale n ^ 2 • rankOne a') (rankOne b + cornerScale n ^ 2 • rankOne b') (rankOne c + cornerScale n ^ 2 • rankOne c')
      (rankOne e + cornerScale n ^ 2 • rankOne e')) atTop (𝓝 (tetraIntegral (rankOne a) (rankOne b) (rankOne c) (rankOne e))) := by
  have l (v v' : Fin 2 → ℂ) : Tendsto (fun n => rankOne v + cornerScale n ^ 2 • rankOne v') atTop (𝓝 (rankOne v)) := by
    simpa using tendsto_const_nhds.add (tendsto_cornerScale.smul_const (rankOne v'))
  have L : Tendsto (fun n => (![rankOne a + cornerScale n ^ 2 • rankOne a', rankOne b + cornerScale n ^ 2 • rankOne b', rankOne c + cornerScale n ^ 2 • rankOne c',
      rankOne e + cornerScale n ^ 2 • rankOne e'] : Fin 4 → Fin 4 → ℝ)) atTop (𝓝 ![rankOne a, rankOne b, rankOne c, rankOne e]) := by
    refine tendsto_pi_nhds.2 fun i => ?_
    fin_cases i
    · exact l a a'
    · exact l b b'
    · exact l c c'
    · exact l e e'
  have M := (continuous_vertexValues.tendsto _).comp L
  have pos {v w : Fin 2 → ℂ} (h : area v w ≠ 0) : 0 < polarForm (rankOne v) (rankOne w) := by rw [polarForm_rankOne]; exact Complex.normSq_pos.2 h
  have hP : ∀ i : Fin 10, 4 ≤ i.1 → 0 < vertexValues ![rankOne a, rankOne b, rankOne c, rankOne e] i := by
    intro i hi
    fin_cases i
    iterate 4 exact absurd hi (by norm_num)
    · exact pos h₁
    · exact pos h₂
    · exact pos h₃
    · exact pos h₄
    · exact pos h₅
    · exact pos h₆
  have q (v v' : Fin 2 → ℂ) (n : ℕ) : 0 ≤ detForm (rankOne v + cornerScale n ^ 2 • rankOne v') := by
    have : detForm (rankOne v + cornerScale n ^ 2 • rankOne v') = cornerScale n ^ 2 * Complex.normSq (area v v') := by
      rw [← polarForm_rankOne, show detForm (rankOne v + cornerScale n ^ 2 • rankOne v') = detForm (rankOne v) + cornerScale n ^ 2 * polarForm (rankOne v) (rankOne v') + (cornerScale n ^ 2) ^ 2 * detForm (rankOne v') by
        simp only [detForm, polarForm, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring, detForm_rankOne, detForm_rankOne]
      ring
    rw [this]
    exact mul_nonneg (sq_nonneg _) (Complex.normSq_nonneg _)
  have hD : vertexValues ![rankOne a, rankOne b, rankOne c, rankOne e] ∈ volDomain := by
    refine ⟨fun i hi => ?_, hP⟩
    fin_cases i
    · exact (detForm_rankOne a).ge
    · exact (detForm_rankOne b).ge
    · exact (detForm_rankOne c).ge
    · exact (detForm_rankOne e).ge
    all_goals exact absurd hi (by norm_num)
  have E : ∀ᶠ n in atTop, (vertexValues ∘ fun n => (![rankOne a + cornerScale n ^ 2 • rankOne a', rankOne b + cornerScale n ^ 2 • rankOne b', rankOne c + cornerScale n ^ 2 • rankOne c',
      rankOne e + cornerScale n ^ 2 • rankOne e'] : Fin 4 → Fin 4 → ℝ)) n ∈ volDomain := by
    have : ∀ᶠ n in atTop, ∀ i : Fin 10, 4 ≤ i.1 → 0 < (vertexValues ∘ fun n => (![rankOne a + cornerScale n ^ 2 • rankOne a', rankOne b + cornerScale n ^ 2 • rankOne b',
        rankOne c + cornerScale n ^ 2 • rankOne c', rankOne e + cornerScale n ^ 2 • rankOne e'] : Fin 4 → Fin 4 → ℝ)) n i := by
      refine eventually_all.2 fun i => ?_
      by_cases hi : 4 ≤ i.1
      · filter_upwards [(tendsto_pi_nhds.1 M i).eventually_const_lt (hP i hi)] with n hn _ using hn
      · exact Eventually.of_forall fun n h => absurd h hi
    filter_upwards [this] with n hn
    refine ⟨fun i hi => ?_, hn⟩
    fin_cases i
    · exact q a a' n
    · exact q b b' n
    · exact q c c' n
    · exact q e e' n
    all_goals exact absurd hi (by norm_num)
  have V := (continuousOn_cubeVolume _ hD).tendsto.comp (tendsto_nhdsWithin_iff.2 ⟨M, E⟩)
  have W : Continuous fun x : Fin 4 → Fin 4 → ℝ => 6 * det4 (x 0) (x 1) (x 2) (x 3) := by
    unfold det4; fun_prop
  exact ((W.tendsto _).comp L).mul V

end MathlibExt.GeneralLinear
