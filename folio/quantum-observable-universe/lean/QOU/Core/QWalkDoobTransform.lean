import QOU.Core.QWalkHeatFactor
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.FieldSimp

/-!
# The q-walk heat kernel is the flat walk, Doob-transformed, with mass `[2]_q − 2`

Bean `qou-l4t2`. Carl (2026-12-04 2:30 PM): "try the heat kernel q-walk". Owner card ~19:30Z:
explore both q-deformations, wire nothing.

The q-walk on `ℤ` (rate `q` to the right, `q⁻¹` to the left) has generator

  `(L_q f)(n) = q f(n+1) + q⁻¹ f(n−1) − [2]_q f(n)`.

**Doob transform (`doob_transform`).** For every `g : ℤ → F`,

  `L_q (q^{−n} g)(n) = q^{−n} · ( (Δg)(n) − ([2]_q − 2) g(n) )`,

where `Δg(n) = g(n+1) + g(n−1) − 2g(n)` is the **flat** lattice Laplacian, with step weights
`1, 1` and variance rate `2`. So the q-walk is the flat walk conjugated by the ground state
`q^{−n}`, plus a constant **mass term** `[2]_q − 2 = (q − 1)²/q` (`massTerm_eq`). That mass is
bar-invariant and `0` at `q = 1`. The semigroups follow: `e^{tL_q} = q^{−n} ∘ e^{−([2]_q−2)t} e^{tΔ} ∘ q^{n}`.

**Consequence for the heat coefficients (prose; heat kernel asymptotics are not
formalised here).** On the diagonal, the conjugation by `q^{∓n}` cancels. So the return
kernel is the flat one times `e^{−([2]_q − 2)t}`:

* the **leading coefficient `a₀` is the flat one**: the variance factor stays `2`, and so
  `1/(4π)` on `ℝ²`;
* the deformation sits in the **next coefficient**, as a potential `V = [2]_q − 2` per
  dimension, i.e. `a₁ ∋ −V`.

**Electrical network (`detailed_balance`, `conductance_eq`).** The q-walk is reversible for
`π(n) = q^{2n}`, so it is the network with conductances `c(n, n+1) = q^{2n+1}`. The
symmetrisation by `√π = q^n` turns it into the flat network (unit resistors) plus a **leak to
ground** of conductance `[2]_q − 2` at every node. This is the massive (screened) Laplacian
`Δ − ([2]_q − 2)`, whose Green function decays like `e^{−|n|/ξ}` with `cosh(1/ξ) = [2]_q/2`,
i.e. `ξ = 1/log q = 1/ħ`.

So the exact q-walk does **not** give `a₀ = 1/(2π[2]_q)`. That value came from the CLT
reading "variance rate `[2]_q`", which spreads the drift into the width. In the exact kernel
the drift is a ground-state conjugation, and the remainder is a mass. No `ℝ`, no measured value.
-/

set_option autoImplicit false

namespace QOU.Core.QWalkDoobTransform

variable {F : Type*} [Field F]

/-- `[2]_q = q + q⁻¹`. -/
def qTwo (q : F) : F := q + q⁻¹

/-- The q-walk generator on `ℤ`. -/
def qWalkGen (q : F) (f : ℤ → F) (n : ℤ) : F :=
  q * f (n + 1) + q⁻¹ * f (n - 1) - qTwo q * f n

/-- The flat lattice Laplacian (weights `1, 1`). -/
def flatLap (g : ℤ → F) (n : ℤ) : F := g (n + 1) + g (n - 1) - 2 * g n

/-- The mass term `[2]_q − 2`. -/
def massTerm (q : F) : F := qTwo q - 2

/-- **Doob transform.** `L_q (q^{−n} g) = q^{−n} (Δg − ([2]_q − 2) g)`. -/
theorem doob_transform (q : F) (hq : q ≠ 0) (g : ℤ → F) (n : ℤ) :
    qWalkGen q (fun m => q ^ (-m) * g m) n =
      q ^ (-n) * (flatLap g n - massTerm q * g n) := by
  unfold qWalkGen flatLap massTerm qTwo
  simp only []
  have h1 : q ^ (-(n + 1)) = q ^ (-n) * q⁻¹ := by
    rw [neg_add, zpow_add₀ hq, zpow_neg_one]
  have h2 : q ^ (-(n - 1)) = q ^ (-n) * q := by
    rw [neg_sub, sub_eq_add_neg, add_comm, zpow_add₀ hq, zpow_one]
  rw [h1, h2]
  field_simp
  ring

/-- `[2]_q − 2 = (q − 1)²/q`. -/
theorem massTerm_eq (q : F) (hq : q ≠ 0) : massTerm q = (q - 1) ^ 2 / q := by
  unfold massTerm qTwo; field_simp; ring

/-- The mass vanishes at `q = 1`: there the q-walk is the flat walk. -/
theorem massTerm_one : massTerm (1 : F) = 0 := by
  unfold massTerm qTwo; norm_num

/-- The mass is bar-invariant. -/
theorem massTerm_inv (q : F) : massTerm q⁻¹ = massTerm q := by
  unfold massTerm qTwo; rw [inv_inv, add_comm]

/-! ## Electrical-network reading

A reversible walk is an electrical network: the edge `{n, n+1}` has conductance
`c = π(n)·(rate n → n+1)`, where `π` is the reversing measure. -/

/-- The reversing measure `π(n) = q^{2n}`. -/
def revMeasure (q : F) (n : ℤ) : F := q ^ (2 * n)

/-- **Detailed balance.** `π(n)·q = π(n+1)·q⁻¹`: the q-walk is reversible. -/
theorem detailed_balance (q : F) (hq : q ≠ 0) (n : ℤ) :
    revMeasure q n * q = revMeasure q (n + 1) * q⁻¹ := by
  unfold revMeasure
  rw [show 2 * (n + 1) = 2 * n + 2 by ring, zpow_add₀ hq]
  field_simp

/-- The conductance of the edge `{n, n+1}`: `c(n) = q^{2n+1}`, a geometric ladder. -/
def conductance (q : F) (n : ℤ) : F := revMeasure q n * q

theorem conductance_eq (q : F) (hq : q ≠ 0) (n : ℤ) : conductance q n = q ^ (2 * n + 1) := by
  unfold conductance revMeasure; rw [zpow_add₀ hq, zpow_one]

/-- The ground state of the Doob transform is `√π`: `(q^n)² = π(n)`. -/
theorem groundState_sq (q : F) (n : ℤ) : (q ^ n) ^ 2 = revMeasure q n := by
  unfold revMeasure; rw [← zpow_natCast, ← zpow_mul]; ring_nf

/-! ## Comparison with the corpus q-Laplacian's three coefficients

The corpus `Δ_q = q⁻²Δ + q⁻¹(1−q⁻¹)·[cross] + (1−q⁻¹)²Δ_ξ`. Run the q-walk on the clock
`q⁻² t` so that its diffusion term is `q⁻²Δ`. Its drift and mass coefficients are then: -/

/-- Drift on the `q⁻²` clock: `q⁻²(q − q⁻¹) = q⁻¹(1 − q⁻¹)·(1 + q⁻¹)`. -/
theorem drift_on_corpus_clock (q : F) (hq : q ≠ 0) :
    q⁻¹ ^ 2 * (q - q⁻¹) = q⁻¹ * (1 - q⁻¹) * (1 + q⁻¹) := by
  field_simp; ring

/-- Mass on the `q⁻²` clock: `q⁻²·massTerm = q⁻¹(1 − q⁻¹)²`. -/
theorem mass_on_corpus_clock (q : F) (hq : q ≠ 0) :
    q⁻¹ ^ 2 * massTerm q = q⁻¹ * (1 - q⁻¹) ^ 2 := by
  rw [massTerm_eq q hq]; field_simp

/-! ## The corpus Reeb-holonomy Laplacian is the q-walk symbol

`information-theory/q-heat-kernel-peter-weyl`: the Reeb-holonomy Laplacian is
`Δ_ξ^{(q)} = (q − q⁻¹)⁻² Σ_k (q H_k + q⁻¹ H_k⁻¹ − (q + q⁻¹))`, with `H_k` the Jucys–Murphy
elements. Each summand is the **q-walk generator with the step operator replaced by `H_k`**.
On a JM weight vector `H_k` acts by `z = q^{2c}`, and the walk symbol there is the corpus
content factor. -/

/-- The symbol of the q-walk generator: `q z + q⁻¹ z⁻¹ − [2]_q`. -/
def walkSymbol (q z : F) : F := q * z + q⁻¹ * z⁻¹ - qTwo q

/-- The symbol is the generator on the character `n ↦ zⁿ`. -/
theorem qWalkGen_character (q z : F) (hz : z ≠ 0) (n : ℤ) :
    qWalkGen q (fun m => z ^ m) n = walkSymbol q z * z ^ n := by
  unfold qWalkGen walkSymbol
  simp only []
  rw [zpow_add₀ hz, zpow_sub₀ hz, zpow_one]
  field_simp

/-- **Walk symbol at a JM eigenvalue = corpus content factor.**
`walkSymbol q (q^{2c}) = (q^c − q^{−c})(q^{c+1} − q^{−c−1})`. -/
theorem walkSymbol_jm (q : F) (hq : q ≠ 0) (c : ℤ) :
    walkSymbol q (q ^ (2 * c)) = (q ^ c - q ^ (-c)) * (q ^ (c + 1) - q ^ (-(c + 1))) := by
  unfold walkSymbol qTwo
  have e1 : q ^ (2 * c) = q ^ c * q ^ c := by rw [two_mul, zpow_add₀ hq]
  have e2 : q ^ (c + 1) = q ^ c * q := by rw [zpow_add₀ hq, zpow_one]
  have e3 : q ^ (-c) = (q ^ c)⁻¹ := zpow_neg q c
  have e4 : q ^ (-(c + 1)) = (q ^ c)⁻¹ * q⁻¹ := by
    rw [zpow_neg, e2, mul_inv]
  have hc : q ^ c ≠ 0 := zpow_ne_zero c hq
  rw [e1, e2, e3, e4]
  field_simp
  ring

end QOU.Core.QWalkDoobTransform
