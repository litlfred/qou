import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.LogConjA

/-!
# `FiveTwoComplexPentagon`, step 40 of 43: `three_log_A3`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T1 three_log_A3
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)

/-- `3·log A₃ + log a = log t + iπ` — Route 61's angle identity, instantiated. -/
theorem three_log_A3 : 3 * Complex.log S.A3 + Complex.log S.a
    = ((Real.log S.t : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I := by
  have h := saddle_clog_cube_of_roots (a := S.a) (b := (starRingEnd ℂ) S.a) (t := S.t)
    S.ht0 S.hsum S.hprod S.cubic_t S.ne_zero
    (by rw [S.den_comm]; exact S.den_ne_zero)
    (fun hc => S.one_sub_ne_zero (by linear_combination -hc))
    (by rw [S.A3_alt]; exact ne_zero_of_mem_rogersDomain S.mem_A3)
    (by
      have e1 : (1 : ℂ) - (S.t : ℂ) * ((starRingEnd ℂ) S.a)
          = 1 - ((starRingEnd ℂ) S.a) * (S.t : ℂ) := by ring
      rw [e1, ← S.B3_eq, S.A3_alt]
      rfl)
    (by rw [S.A3_alt]; exact S.A3_im_pos.le) S.him.le
  rwa [S.A3_alt] at h

end SaddleRoots
end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon
