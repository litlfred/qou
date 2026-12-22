import QOU.StandardModel.VacuumMagneticVertex

/-!
# Muon g−2: the cup-weighted line counts letters (word artefacts), and braid representations
give no electron anomaly at any order

Ring-first (`[CommRing R]`, `[Ring A]`, traces `A →+ R`), building on
`VacuumMagneticVertex` (scheme W: `σ^{±1} = α^{±1} + ε β_± e`, first order `TLW.F`).

* `trace_F_letters` : for every word `X`, `t(first X) = Z X · (n₊ β α' + n₋ β' α)·tₑ` (each letter contributes once,
  `α α' = 1`). So the first-order coefficient counts letters: a balanced vertex with `n` letter
  pairs gives `n·(αβ' + βα')·tₑ`, which is `−n` under the Markov value (`cupCoeff_V`). It is a
  function of the word, not of the braid: the conjugate `σ₀ V σ₀⁻¹` gives twice `V`'s value.
* `first_sigma_inv` : on the cup-weighted line, `σ σ⁻¹` has first-order part
  `(αβ' + βα')·e`, which is `−d·e ≠ 0`: the line is not a group representation at first order.
* (cited, `LeptonGFactorTree.electron_magnetic_response_eq_trace`) for any ring `A` (dual numbers, power series in a coupling, …) and
  any `σ₀`, unit `σ₁` obeying the braid relation, `tr(eV) = tr e`. Every braid-preserving
  deformation therefore gives `g_e = 2` to all orders: Schwinger's term cannot come from the
  trace-ratio readout of any braid-group representation.
-/

namespace QOU.StandardModel.CupLineWordArtefacts

open QOU.StandardModel.VacuumMagneticVertex

variable {R : Type*} [CommRing R] {A : Type*} [Ring A]

/-- Per-letter first-order weight `β·α'` (positive) or `β'·α` (negative). -/
def lw (T : TLW R A) : Letter → R
  | (_, true) => T.β * T.α'
  | (_, false) => T.β' * T.α

/-- Sum of per-letter weights of a word. -/
def LW (T : TLW R A) : List Letter → R
  | [] => 0
  | l :: u => lw T l + LW T u

/-- **The first-order trace counts letters.** If both cups have trace `tₑ` and `α α' = 1`, then
`t(first X) = Z X · W X · tₑ`, with `W X` the sum of per-letter weights. -/
theorem trace_F_letters (T : TLW R A) (hα : T.α * T.α' = 1)
    (t : A →+ R) (ht : ∀ r x, t (T.ι r * x) = r * t x)
    (htr : ∀ r x, t (x * T.ι r) = r * t x)
    (tₑ : R) (h0 : t T.e₀ = tₑ) (h1 : t T.e₁ = tₑ) (X : List Letter) :
    t (T.F X) = T.Z X * LW T X * tₑ := by
  induction X with
  | nil => simp [TLW.F, TLW.Z, LW]
  | cons l u ih =>
    obtain ⟨i, s⟩ := l
    have hcup : t (T.cup i) = tₑ := by cases i <;> simp [TLW.cup, h0, h1]
    cases s
    · simp only [TLW.F, TLW.Z, LW, lw, TLW.z, TLW.f1, map_add, ht, htr, ih, hcup,
        mul_assoc]
      linear_combination (-(T.β' * T.Z u * tₑ)) * hα
    · simp only [TLW.F, TLW.Z, LW, lw, TLW.z, TLW.f1, map_add, ht, htr, ih, hcup,
        mul_assoc]
      linear_combination (-(T.β * T.Z u * tₑ)) * hα

/-- `σ₀ V σ₀⁻¹` as a word. -/
def Vconj : List Letter := [(false, true), (false, true), (true, false), (false, false)]

/-- **Representative dependence.** The conjugate `σ₀ V σ₀⁻¹` has twice `V`'s first-order trace. -/
theorem trace_F_Vconj (T : TLW R A) (hα : T.α * T.α' = 1)
    (t : A →+ R) (ht : ∀ r x, t (T.ι r * x) = r * t x)
    (htr : ∀ r x, t (x * T.ι r) = r * t x)
    (tₑ : R) (h0 : t T.e₀ = tₑ) (h1 : t T.e₁ = tₑ) :
    t (T.F Vconj) = 2 * t (T.F V) := by
  rw [trace_F_letters T hα t ht htr tₑ h0 h1, trace_F_letters T hα t ht htr tₑ h0 h1]
  simp only [Vconj, V, TLW.Z, LW, lw, TLW.z]
  linear_combination (2 * (T.β * T.α' + T.β' * T.α) * tₑ * (T.α * T.α')) * hα

/-- **`σσ⁻¹ ≠ 1` at first order** on the cup-weighted line: its first-order part is
`(β α' + α β')·e` (here for `σ₀σ₀⁻¹`), which is `−d·e` under the braid relation. -/
theorem first_sigma_inv (T : TLW R A) :
    T.F [(false, true), (false, false)] = T.ι (T.β * T.α' + T.α * T.β') * T.e₀ := by
  have hc : T.ι T.β * T.e₀ * T.ι T.α' = T.ι (T.β * T.α') * T.e₀ := by
    rw [mul_assoc, ← T.central, ← mul_assoc, ← map_mul]
  simp only [TLW.F, TLW.z, TLW.f1, TLW.Z, TLW.cup, Bool.false_eq_true, ↓reduceIte, mul_zero,
    zero_add, mul_one, map_one, map_add, add_mul]
  rw [hc, ← mul_assoc, ← map_mul]
  abel

end QOU.StandardModel.CupLineWordArtefacts
