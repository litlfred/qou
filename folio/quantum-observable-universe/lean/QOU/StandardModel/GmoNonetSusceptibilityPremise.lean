import QOU.StandardModel.GmoNonetEpsilonSize

/-!
# Size of the GMO deviation: the Witten–Veneziano singlet premise

`QOU.StandardModel.GmoNonet` reduces the size of the Gell-Mann–Okubo deviation to the singlet
amplitude `A` and the ratio `x`, given the strange splitting `δ`. This module records the one missing
input as a named premise with no instance (`selected = "none"`, owner card 2026-12-26): the
singlet trace `A (2 + x²)` equals `2 N_f χ / f²` with `N_f = 3`. Here `χ` is the pure-glue
topological susceptibility and `f²` the squared pion decay constant.

Nothing here supplies `χ` or `f²`, and no measured value enters.
-/

namespace QOU.StandardModel.GmoNonet

variable {R : Type*} [CommRing R]

/-- Zero-instance premise class (`0` global instances, `selected = "none"`). It is the open
Witten–Veneziano identification: the singlet trace of the nonet mass² operator times `f²`
equals `6 χ`, i.e. `f² · A (2 + x²) = 2 N_f χ` with `N_f = 3`. -/
class WittenVenezianoSingletPremise (A x f2 χ : R) : Prop where
  /-- Open identification of the singlet amplitude with the pure-glue susceptibility. -/
  singlet_trace : f2 * (A * (2 + x ^ 2)) = 6 * χ

/-- **Under the premise the GMO sum is fixed by `χ`**:
`f² (G_η + G_η′) = 2 δ f² − 18 χ`. -/
theorem gmo_sum_of_premise (a δ A x f2 χ l₁ l₂ : R)
    [h : WittenVenezianoSingletPremise A x f2 χ] (hs : l₁ + l₂ = tr a δ A x) :
    f2 * (gmo a δ l₁ + gmo a δ l₂) = 2 * δ * f2 - 18 * χ := by
  rw [gmo_nonet_sum a δ A x l₁ l₂ hs]
  linear_combination (-3 : R) * h.singlet_trace

/-- **Under the premise, `u = A/δ` is fixed by `χ`**, stated cleared of denominators:
`f² (2 + x²) · A = 6 χ`, so `f² (2 + x²) δ · u = 6 χ` whenever `A = u δ`. -/
theorem u_of_premise (A x f2 χ δ u : R)
    [h : WittenVenezianoSingletPremise A x f2 χ] (hu : A = u * δ) :
    f2 * (2 + x ^ 2) * δ * u = 6 * χ := by
  rw [← h.singlet_trace, hu]; ring

/-- **The premise is satisfiable and refutable over `ℤ`**: `(A, x, f², χ) = (1, 1, 2, 1)`
satisfies it, and `(1, 1, 2, 0)` does not. -/
theorem wittenVeneziano_premise_satisfiable_refutable :
    Nonempty (WittenVenezianoSingletPremise (1 : ℤ) 1 2 1) ∧
      ¬ Nonempty (WittenVenezianoSingletPremise (1 : ℤ) 1 2 0) := by
  refine ⟨⟨⟨by norm_num⟩⟩, ?_⟩
  rintro ⟨h⟩
  have := h.singlet_trace
  norm_num at this

end QOU.StandardModel.GmoNonet
