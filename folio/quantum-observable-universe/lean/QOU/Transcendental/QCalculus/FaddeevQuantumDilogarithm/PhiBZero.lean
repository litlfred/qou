import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic

/-!
# `FaddeevQuantumDilogarithm`, step 1 of 4: `phi_b_zero`

Split from `QOU.Transcendental.QCalculus.FaddeevQuantumDilogarithm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevQuantumDilogarithm.lean`.

Archimedean step: T1 phi_b_zero
-/

namespace QOU.MathlibExt.FaddeevQuantumDilogarithm

open Complex

/-- **Faddeev `Φ_b`: the two shift equations.** `Φ : ℂ → ℂ` satisfies the two
modular-double `q`-difference equations of the non-compact quantum dilogarithm
at modular parameter `b > 0`:
$$\Phi_b(z - \tfrac{ib}{2}) = \bigl(1 + e^{2\pi b z}\bigr)\,\Phi_b(z + \tfrac{ib}{2}),
\qquad
\Phi_b(z - \tfrac{i}{2b}) = \bigl(1 + e^{2\pi z/b}\bigr)\,\Phi_b(z + \tfrac{i}{2b}).$$
The two relations are exchanged by `b ↔ 1/b` (with `Re (1/b) > 0` following
from `Re b > 0`), encoding the **self-duality** `Φ_b = Φ_{1/b}` — the
structural feature the compact `Φ_q` (single relation) lacks.

**Total-function encoding caveat (why `shift_binv` carries a guard).** The
true `Φ_b` is meromorphic with *poles* on the `1/b`-side (dual) lattice.  At a
dual-lattice point (`e^{2πz/b} = −1`) an unguarded relation would force
`Φ(z − i/(2b)) = 0 · Φ(z + i/(2b)) = 0` for ANY total `Φ`, while the intended
object's value there is finite and non-zero — the meromorphic identity holds as
`0 · ∞` (measured at the proton-anchor substrate `b` via the validated
evaluator `computations/qbeta/phi_b_evaluator.py`:
`|Φ_b(z − i/(2b))| ≈ 1.11e−6 ≠ 0` while the `k = 0` dual product factor at
`z + i/(2b)` vanishes to `3e−34`).  An unguarded `∀ z` axiom is therefore
unsatisfiable by any total-function encoding of `Φ_b`; the guard excludes
exactly the dual pole lattice.  `shift_b` carries no guard, so it fixes the value
of the total function `Φ` to be `0` wherever its prefactor vanishes, and on the
`b`-lattice below. A total function with these values exists for every `b` with
`Re b > 0` (`Complex.Faddeev.fibrePhi_faddeevPhi`). For real `b` whose square is a
ratio of two odd positive integers the origin is one of these points, and there the
class misses the value `Φ_b(0) ≠ 0`.

The consequences below hold for *any* `Φ` in this class. On the `Im b² > 0` branch
the modular-double product is an instance (`QOU.MathlibExt.PhiBProd`); on the `|q| = 1`
fibre regime, real `b > 0`, the continued Faddeev integral is one
(`Complex.Faddeev.fibrePhi_faddeevPhi`). -/
class FaddeevPhi (b : ℂ) (Φ : ℂ → ℂ) : Prop where
  /-- `Re b > 0` (covers real `b > 0` — the `|q| = 1` fibre regime — and the
  product-supported substrate branch `arg b = π/4`). -/
  hb : 0 < b.re
  /-- `b`-shift relation (the "compact half", same shape as `Φ_q`'s
  `q`-difference equation).  Unguarded: its prefactor zeros are genuine zeros. -/
  shift_b : ∀ z : ℂ,
    Φ (z - I * (b / 2)) = (1 + Complex.exp (2 * (Real.pi : ℂ) * b * z)) * Φ (z + I * (b / 2))
  /-- `1/b`-shift relation (the **modular-dual** half, absent from compact
  `Φ_q`), guarded away from the dual pole lattice (see class docstring). -/
  shift_binv : ∀ z : ℂ,
    1 + Complex.exp (2 * (Real.pi : ℂ) * z / b) ≠ 0 →
      Φ (z - I / (2 * b)) = (1 + Complex.exp (2 * (Real.pi : ℂ) * z / b)) * Φ (z + I / (2 * b))

variable {b : ℂ} {Φ : ℂ → ℂ}

/-- **Derived zero locus (`b`-lattice).** From the `b`-shift axiom alone: wherever
the prefactor `1 + e^{2π b z}` vanishes, `Φ_b` has a zero.  This is the top edge
of `Φ_b`'s `b`-lattice of zeros — a genuine consequence of the functional
equation, not an assumption. -/
theorem phi_b_zero [h : FaddeevPhi b Φ] {z : ℂ}
    (hz : Complex.exp (2 * (Real.pi : ℂ) * b * z) = -1) :
    Φ (z - I * (b / 2)) = 0 := by
  rw [h.shift_b z, hz]; simp

end QOU.MathlibExt.FaddeevQuantumDilogarithm
