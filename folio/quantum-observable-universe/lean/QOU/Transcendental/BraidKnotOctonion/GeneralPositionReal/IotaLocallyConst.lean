import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal.ExistsGeneralPositionNear
import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal`: `iota_locally_const`. Statement and proof unchanged. -/

namespace QOU.MathlibExt.PL
open Filter Topology MvPolynomial
section LocalConstancy

theorem iota_locally_const {p q a b c : Fin 3 → ℝ}
    (h1 : det4 a b c p ≠ 0) (h2 : det4 a b c q ≠ 0) (h3 : det4 p q a b ≠ 0)
    (h4 : det4 p q b c ≠ 0) (h5 : det4 p q c a ≠ 0) :
    ∃ ε > 0, ∀ p' q' a' b' c' : Fin 3 → ℝ, dist p' p < ε → dist q' q < ε → dist a' a < ε →
      dist b' b < ε → dist c' c < ε → iota p' q' a' b' c' = iota p q a b c := by
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.1 (iota_eventually_eq h1 h2 h3 h4 h5)
  refine ⟨ε, hε, fun p' q' a' b' c' dp dq da db dc => ?_⟩
  refine hball (y := (p', q', a', b', c')) ?_
  simp only [Prod.dist_eq, max_lt_iff]
  exact ⟨dp, dq, da, db, dc⟩

end LocalConstancy
end QOU.MathlibExt.PL
