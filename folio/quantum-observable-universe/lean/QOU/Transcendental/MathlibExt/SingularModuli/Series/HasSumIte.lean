import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.Complex.TaylorSeries
import Mathlib.Analysis.Analytic.Constructions

/-!
# Power series with coefficients in a ring: `hasSum_ite`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `hasSum_ite`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

/-- `f` is the sum of a power series with coefficients in `A` on the open unit disc. -/
def IsSer (A : Subring ℂ) (f : ℂ → ℂ) : Prop :=
  ∃ a : ℕ → ℂ, (∀ n, a n ∈ A) ∧ ∀ z : ℂ, ‖z‖ < 1 → HasSum (fun n => a n * z ^ n) (f z)

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem hasSum_ite (k : ℕ) (c z : ℂ) :
    HasSum (fun n => (if n = k then c else 0) * z ^ n) (c * z ^ k) := by
  have h := hasSum_single (f := fun n => (if n = k then c else 0) * z ^ n) k fun n hn => by
    simp only [if_neg hn, zero_mul]
  rwa [if_pos rfl] at h

end

end MathlibExt.SingularModuli
