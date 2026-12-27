import QOU.Transcendental.MathlibExt.Polylog.Sign.RamakrishnanLConj

/-!
# `Sign`, step 8 of 23: `blochRamakrishnan_conj`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 blochRamakrishnan_conj
-/

namespace Polylog
open Complex

/-- Even weight single-valued polylogarithm, continued by `D(1/z) = -D(z)`. -/
noncomputable def blochRamakrishnan (m : ℕ) (z : ℂ) : ℝ :=
  if ‖z‖ ≤ 1 then (ramakrishnanL m z).im else -(ramakrishnanL m z⁻¹).im

/-- `D_m` changes sign under complex conjugation. -/
theorem blochRamakrishnan_conj (m : ℕ) (z : ℂ) :
    blochRamakrishnan m (starRingEnd ℂ z) = -blochRamakrishnan m z := by
  simp only [blochRamakrishnan, RCLike.norm_conj, ← map_inv₀, ramakrishnanL_conj, conj_im]
  split_ifs <;> rfl

end Polylog
