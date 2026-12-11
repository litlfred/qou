import QOU.Transcendental.QCalculus.CyclicDilogPentagon.PhiBinvQuasiperiod

/-!
# `CyclicDilogPentagon`, step 3 of 4: `ratio_ibinv_periodic`

Split from `QOU.Transcendental.QCalculus.CyclicDilogPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CyclicDilogPentagon.lean`.

Archimedean step: T1 ratio_ibinv_periodic
-/

namespace QOU.QBeta.CyclicDilogPentagon
open scoped BigOperators
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm

/-- **Dual ratio `i/b`-periodicity** (modular-dual companion of
`ratio_ib_periodic`). For two `FaddeevPhi` solutions at the same `b`, the ratio
`Φ₁/Φ₂` is invariant under the full `i/b`-shift wherever the shared dual
quasi-period prefactor is nonzero.

Together with `ratio_ib_periodic` (invariance under `ib`) this proves the
inter-solution ambiguity `Φ₁/Φ₂` is **doubly periodic** for the lattice
`⟨ib, i/b⟩` — the exact structural input the Faddeev–Volkov (Liouville) step
consumes to force `uniqueUpToScalar`. This sharpens `PentagonRigidity`'s open
field: the remaining gap is *precisely* "doubly-periodic ⇒ constant", which
additionally needs holomorphicity/continuity of the ratio (NOT carried by the
`FaddeevPhi` conjecture-class, which axiomatizes only the difference equations)
and Mathlib's absent elliptic-function boundedness — see §4. Nothing here
closes that gap; this only makes the double-periodicity explicit and proved. -/
theorem ratio_ibinv_periodic {b : ℂ} {Φ₁ Φ₂ : ℂ → ℂ}
    [FaddeevPhi b Φ₁] [FaddeevPhi b Φ₂] (z : ℂ)
    (hpre : (1 : ℂ) + Complex.exp (2 * (Real.pi : ℂ) * (z + I / (2 * b)) / b) ≠ 0) :
    Φ₁ z / Φ₂ z = Φ₁ (z + I / b) / Φ₂ (z + I / b) := by
  rw [phi_binv_quasiperiod (b := b) (Φ := Φ₁) z hpre,
    phi_binv_quasiperiod (b := b) (Φ := Φ₂) z hpre,
    mul_div_mul_left _ _ hpre]

end QOU.QBeta.CyclicDilogPentagon
