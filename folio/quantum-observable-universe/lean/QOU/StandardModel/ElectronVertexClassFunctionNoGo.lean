import Mathlib.Tactic

/-!
# Muon g−2: no class-function readout gives the electron an anomaly

In any group `G` with `σ₀σ₁σ₀ = σ₁σ₀σ₁` (so in `B₃` and in every image of it), the electron
`e = σ₀σ₁σ₀` times the magnetic vertex `V = σ₀σ₁⁻¹` is conjugate to `e`:
`σ₁⁻¹ (e V) σ₁ = e` (`electron_vertex_conj`). Hence every class function `f` on `G` has
`f (e V) = f e` (`classFunction_electron_vertex`).

So the electron's magnetic response is trivial, at every order, for any readout that is a class
function of the braid: every trace of every representation, every braid-invariant coefficient of
any deformation, every invariant of the closure. A nonzero electron anomaly needs a readout that is
not a class function of the braid (it must see more than the closed braid), or a photon that does
not act by multiplication in `B₃`.

Group-level; no ring structure is needed. Compare `LeptonGFactorTree` (the same identity inside a
ring, for traces).
-/

namespace QOU.StandardModel.ElectronVertexClassFunctionNoGo

variable {G : Type*} [Group G]

/-- `σ₁⁻¹ (e V) σ₁ = e` for `e = σ₀σ₁σ₀`, `V = σ₀σ₁⁻¹`, from the braid relation alone. -/
theorem electron_vertex_conj (s0 s1 : G) (braid : s0 * s1 * s0 = s1 * s0 * s1) :
    s1⁻¹ * ((s0 * s1 * s0) * (s0 * s1⁻¹)) * s1 = s0 * s1 * s0 := by
  have h : s1⁻¹ * (s0 * s1 * s0) = s0 * s1 := by
    rw [braid]; group
  calc s1⁻¹ * ((s0 * s1 * s0) * (s0 * s1⁻¹)) * s1
      = (s1⁻¹ * (s0 * s1 * s0)) * s0 := by group
    _ = s0 * s1 * s0 := by rw [h]

/-- **Class-function no-go.** Every conjugation-invariant `f` takes the same value on `e V` and `e`. -/
theorem classFunction_electron_vertex {X : Type*} (f : G → X)
    (hf : ∀ g x : G, f (g⁻¹ * x * g) = f x) (s0 s1 : G) (braid : s0 * s1 * s0 = s1 * s0 * s1) :
    f ((s0 * s1 * s0) * (s0 * s1⁻¹)) = f (s0 * s1 * s0) := by
  rw [← hf s1, electron_vertex_conj s0 s1 braid]

end QOU.StandardModel.ElectronVertexClassFunctionNoGo
