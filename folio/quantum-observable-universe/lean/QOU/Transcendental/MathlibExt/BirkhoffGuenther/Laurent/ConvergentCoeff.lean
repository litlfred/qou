import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Convergent
import MathlibExt.BirkhoffGuenther.LaurentShift

/-!
# The ring of convergent Laurent series and its `q`-shift: `convergent_coeff`

A step of `Laurent`.

Archimedean step: T2 convergent_coeff
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {R : Type*} [NormedCommRing R]

theorem convergent_coeff {f : HahnSeries ℤ R} {C r : ℝ} (hr : 0 < r) (h : ∀ n,
    ‖f.coeff n‖ ≤ C * r ^ n) :
    Convergent f.coeff := ⟨exists_lower_bound f, C, r, hr, h⟩

end MathlibExt.BirkhoffGuenther
