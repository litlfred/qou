import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import QOU.Transcendental.MathlibExt.PolylogAtRoots.Span

/-!
# One value

If all words of a level and a weight have the same value, the span has dimension at most one.

Archimedean step: T3 `finrank_polylogSpan_le_one`: the values are limits.
-/

set_option autoImplicit false

open Filter Topology

/-- If all words have the value `c`, the span has dimension at most one. -/
theorem finrank_polylogSpan_le_one {w N : ℕ} (c : ℂ)
    (h : ∀ l v, IsPolylogWord N w l → Tendsto (polylogSum l) atTop (𝓝 v) → v = c) :
    (Module.finrank ℚ (polylogSpan w N) : ℤ) ≤ 1 := by
  haveI : FiniteDimensional ℚ (Submodule.span ℚ (Set.range fun _ : Unit => c)) :=
    FiniteDimensional.span_of_finite ℚ (Set.finite_range _)
  have hle : polylogSpan w N ≤ Submodule.span ℚ (Set.range fun _ : Unit => c) :=
    Submodule.span_le.2 fun v ⟨l, hl, hv⟩ => Submodule.subset_span ⟨(), (h l v hl hv).symm⟩
  exact_mod_cast (Submodule.finrank_mono hle).trans (finrank_range_le_card fun _ : Unit => c)
