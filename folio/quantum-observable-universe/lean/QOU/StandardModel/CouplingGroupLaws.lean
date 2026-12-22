import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Couplings as group laws over a commutative ring

Owner 2026-12-13: *"couplings come from braid relations / formal group laws expanded?"*,
*"needs to work over comm Ring R"*. Bean `qou-jpyb`.

What is proved here, over any `CommRing R`, division-free:

1. **One-loop running is a group law.** The one-loop flow of a coupling `a` by a log-step
   `t` with slope `b` is the Möbius action of the unipotent matrix `[[1,0],[b t,1]]`:
   `a ↦ a/(1 + b t a)`. Composition of steps is addition of the steps; in cleared form
   the numerators and denominators compose exactly (`oneLoop_compose`). In the coordinate
   `1/a` it is the additive group `𝔾_a`.
2. **The hyperbolic formal group law is the boost-matrix product.** `[[1,x],[x,1]]` times
   `[[1,y],[y,1]]` is `(1 + x y)` times `[[1,F],[F,1]]` with `F (1 + x y) = x + y`
   (`boost_mul`). So the q-rapidity law of `o` and the running law of a coupling are two
   one-parameter subgroups of `GL₂(R)`.
3. **The formal-group coordinate `o` is braid data.** If `q` is a unit with inverse `qi`,
   the Hecke eigenvalues of a crossing are `q` and `-qi` (they satisfy `x² = h x + 1`,
   `h = q - qi`), and `o` is their sum over their gap: `o · (q + qi) = q - qi`
   (`hecke_roots`, `o_is_trace_over_gap`).

What is NOT proved and cannot be proved here: that any measured coupling (`α`, `m_π/F`, …)
equals one of these expressions. That step is an identification or a conditional premise,
and it is where every numerical claim lives.
-/

namespace QOU.StandardModel.CouplingGroupLaws

variable {R : Type*} [CommRing R]

/-- One-loop step in cleared form: a coupling `n/d` goes to `n/(d + b t n)`. -/
def oneLoopStep (b t : R) (p : R × R) : R × R := (p.1, p.2 + b * t * p.1)

/-- Composing two one-loop steps is one step by the summed log-scale. -/
theorem oneLoop_compose (b s t : R) (p : R × R) :
    oneLoopStep b t (oneLoopStep b s p) = oneLoopStep b (s + t) p := by
  simp only [oneLoopStep, Prod.mk.injEq]
  refine ⟨trivial, ?_⟩
  ring

/-- The inverse coupling `d/n` moves additively: `(d + b t n) = d + (b t) n`. -/
theorem oneLoop_inverse_additive (b t n d : R) :
    (oneLoopStep b t (n, d)).2 = d + b * t * n := rfl

/-- Boost matrices `[[1,x],[x,1]]` as pairs `(diagonal, off-diagonal)`. -/
def boostMul (x y : R × R) : R × R := (x.1 * y.1 + x.2 * y.2, x.1 * y.2 + x.2 * y.1)

/-- `[[1,x],[x,1]]·[[1,y],[y,1]] = [[1+xy, x+y],[x+y, 1+xy]]`: the hyperbolic law
`F = (x + y)/(1 + x y)` in cleared form. -/
theorem boost_mul (x y : R) : boostMul (1, x) (1, y) = (1 + x * y, x + y) := by
  simp only [boostMul, Prod.mk.injEq]
  constructor <;> ring

theorem boostMul_assoc (x y z : R × R) :
    boostMul (boostMul x y) z = boostMul x (boostMul y z) := by
  simp only [boostMul, Prod.mk.injEq]
  constructor <;> ring

/-- The Hecke eigenvalues `q` and `-qi` of a crossing satisfy `x² = h x + 1`. -/
theorem hecke_roots (q qi : R) (hq : q * qi = 1) :
    q ^ 2 = (q - qi) * q + 1 ∧ (-qi) ^ 2 = (q - qi) * (-qi) + 1 := by
  constructor <;> linear_combination hq

/-- `o = (λ₊ + λ₋)/(λ₊ - λ₋)` for the Hecke eigenvalues `λ₊ = q`, `λ₋ = -qi`, in cleared
form: if `o · (q + qi) = q - qi` (the definition `o = h/[2]`), then
`o · (λ₊ - λ₋) = λ₊ + λ₋`. -/
theorem o_is_trace_over_gap (q qi o : R) (ho : o * (q + qi) = q - qi) :
    o * (q - (-qi)) = q + (-qi) := by
  linear_combination ho

/-- The Cayley form of `o` from the braid eigenvalues: `(1 + o) qi = (1 - o) q` whenever
`o (q + qi) = q - qi`, i.e. `(1+o)/(1-o) = q/qi = q²`. -/
theorem o_cayley (q qi o : R) (ho : o * (q + qi) = q - qi) :
    (1 + o) * qi = (1 - o) * q := by
  linear_combination ho

end QOU.StandardModel.CouplingGroupLaws
