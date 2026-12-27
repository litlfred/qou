import QOU.Transcendental.QCalculus.ExtendedBloch.ContinuousDev

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `dev_of_isPoint`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-! ### The lifted five-term relation -/

/-- The inverse image of `FT` in `Ĉ⁵`. -/
def overFT : Set (Fin 5 → Cover) :=
  {X | ∃ x y, Good x y ∧ ∀ i, (X i).proj = five x y i}

/-- `X = ((x₀; p₀, q₀), …, (x₄; p₄, q₄))` with `(x₀, …, x₄)` the configuration of `(x, y)`. -/
def IsPoint (x y : ℂ) (p q : Fin 5 → ℤ) (X : Fin 5 → Cover) : Prop :=
  ∀ i, ∃ w : SplitPlane, w.z = five x y i ∧ X i = Cover.mk w (p i) (q i)

/-- The component of the inverse image of `FT` that contains the points
`((x₀; 0, 0), …, (x₄; 0, 0))` with all `xᵢ` in the upper half plane. -/
def FThat₀ : Set (Fin 5 → Cover) :=
  {X | ∃ x y, FTplus x y ∧ ∃ B, IsPoint x y 0 0 B ∧ X ∈ connectedComponentIn overFT B}

/-- `FThat = FThat₀ + V`. -/
def FThat : Set (Fin 5 → Cover) :=
  {X | ∃ X₀ ∈ FThat₀, ∃ p q, InV p q ∧ X = fun i => (X₀ i).act (p i) (q i)}

theorem dev_of_isPoint {x y : ℂ} (h : FTplus x y) {p q : Fin 5 → ℤ} {X : Fin 5 → Cover}
    (hX : IsPoint x y p q X) : (fun i => (X i).dev) = shift p q (zeroLift x y) := by
  funext i
  obtain ⟨w, hw, hi⟩ := hX i
  have hd : w.z ∈ rogersDomain := by rw [hw]; exact ⟨Or.inr (h.2 i).ne', Or.inl (h.2 i).ne'⟩
  rw [hi, Cover.dev_mk]
  simp only [coords, shift, zeroLift, shiftPt, zeroPt]
  rw [w.logz_eq hd.1, w.log1z_eq hd.2, hw]

end ExtendedBloch
