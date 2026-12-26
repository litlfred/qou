import Mathlib.Topology.Algebra.Ring.Basic
import MathlibExt.Electrical.ElectricalCellRegular

/-!
# Regular functions are continuous

A function that is obtained from given functions by additions, multiplications and inversions of
invertible values (`MathlibExt.Electrical.Cells.IsRegular`) is continuous where those functions are, in a
topological commutative ring with continuous inversion.

Archimedean step: T3 `MathlibExt.Electrical.Cells.IsRegular.tendsto`, the passage from the algebraic
formula for the parameters to a limit.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Proposition 4.2. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.Cells

open Filter Topology

/-- If the given functions converge along a filter, so does a regular function of them. -/
theorem IsRegular.tendsto {K X ι : Type*} [CommRing K] [TopologicalSpace K] [IsTopologicalRing K]
    (hinv : ∀ u : Kˣ, ContinuousAt Ring.inverse (u : K)) {S : Set X} {F : Set (X → K)} {f : X → K}
    (h : IsRegular S F f) {L : Filter ι} {x : ι → X} {x₀ : X} (h₀ : x₀ ∈ S)
    (hF : ∀ g ∈ F, Tendsto (fun n => g (x n)) L (𝓝 (g x₀))) :
    Tendsto (fun n => f (x n)) L (𝓝 (f x₀)) := by
  induction h with
  | const c => exact tendsto_const_nhds
  | mem h => exact hF _ h
  | add _ _ h1 h2 => exact h1.add h2
  | mul _ _ h1 h2 => exact h1.mul h2
  | inv _ hu h =>
    obtain ⟨u, h1⟩ := hu _ h₀
    have h2 := hinv u
    rw [h1] at h2
    exact h2.tendsto.comp h

end MathlibExt.Electrical.Cells
