import QOU.Core.QWalkHeatFactor
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Group

/-!
# The q-walk heat kernel is the flat walk, Doob-transformed, with mass `[2]_q − 2`

Bean `qou-l4t2`. Carl (2026-12-04 2:30 PM): "try the heat kernel q-walk". Owner card ~19:30Z:
explore both q-deformations, wire nothing.

The q-walk on `ℤ` (rate `q` to the right, `q⁻¹` to the left) has generator

  `(L_q f)(n) = q f(n+1) + q⁻¹ f(n−1) − [2]_q f(n)`.

Everything is stated over a commutative ring `R` with `q` a unit (`q : Rˣ`), so `q⁻¹` and
`q^{−n}` are the unit inverse and powers (base-ring rule §7c): no field is needed.

**Doob transform (`doob_transform`).** For every `g : ℤ → R`,

  `L_q (q^{−n} g)(n) = q^{−n} · ( (Δg)(n) − ([2]_q − 2) g(n) )`,

where `Δg(n) = g(n+1) + g(n−1) − 2g(n)` is the **flat** lattice Laplacian, with step weights
`1, 1` and variance rate `2`. So the q-walk is the flat walk conjugated by the ground state
`q^{−n}`, plus a constant **mass term** `[2]_q − 2 = (q − 1)²·q⁻¹` (`massTerm_eq`). That mass is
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

variable {R : Type*} [CommRing R]

/-- `[2]_q = q + q⁻¹`. -/
def qTwo (q : Rˣ) : R := (q : R) + ((q⁻¹ : Rˣ) : R)

/-- The q-walk generator on `ℤ`. -/
def qWalkGen (q : Rˣ) (f : ℤ → R) (n : ℤ) : R :=
  (q : R) * f (n + 1) + ((q⁻¹ : Rˣ) : R) * f (n - 1) - qTwo q * f n

/-- The flat lattice Laplacian (weights `1, 1`). -/
def flatLap (g : ℤ → R) (n : ℤ) : R := g (n + 1) + g (n - 1) - 2 * g n

/-- The mass term `[2]_q − 2`. -/
def massTerm (q : Rˣ) : R := qTwo q - 2

/-- `q · q⁻¹ = 1` in `R`. -/
theorem val_mul_val_inv (q : Rˣ) : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv

/-- **Doob transform.** `L_q (q^{−n} g) = q^{−n} (Δg − ([2]_q − 2) g)`. -/
theorem doob_transform (q : Rˣ) (g : ℤ → R) (n : ℤ) :
    qWalkGen q (fun m => ((q ^ (-m) : Rˣ) : R) * g m) n =
      ((q ^ (-n) : Rˣ) : R) * (flatLap g n - massTerm q * g n) := by
  unfold qWalkGen flatLap massTerm qTwo
  dsimp only
  have h1 : q ^ (-(n + 1)) = q ^ (-n) * q⁻¹ := by
    rw [neg_add, zpow_add, zpow_neg_one]
  have h2 : q ^ (-(n - 1)) = q ^ (-n) * q := by
    rw [neg_sub, sub_eq_add_neg, add_comm, zpow_add, zpow_one]
  rw [h1, h2, Units.val_mul, Units.val_mul]
  linear_combination
    (((q ^ (-n) : Rˣ) : R) * g (n + 1) + ((q ^ (-n) : Rˣ) : R) * g (n - 1)) * val_mul_val_inv q

/-- `[2]_q − 2 = (q − 1)²·q⁻¹`. -/
theorem massTerm_eq (q : Rˣ) : massTerm q = ((q : R) - 1) ^ 2 * ((q⁻¹ : Rˣ) : R) := by
  unfold massTerm qTwo
  linear_combination (2 - (q : R)) * val_mul_val_inv q

/-- The mass vanishes at `q = 1`: there the q-walk is the flat walk. -/
theorem massTerm_one : massTerm (1 : Rˣ) = 0 := by
  unfold massTerm qTwo; norm_num

/-- The mass is bar-invariant. -/
theorem massTerm_inv (q : Rˣ) : massTerm q⁻¹ = massTerm q := by
  unfold massTerm qTwo; rw [inv_inv, add_comm]

/-! ## Electrical-network reading

A reversible walk is an electrical network: the edge `{n, n+1}` has conductance
`c = π(n)·(rate n → n+1)`, where `π` is the reversing measure. -/

/-- The reversing measure `π(n) = q^{2n}`. -/
def revMeasure (q : Rˣ) (n : ℤ) : R := ((q ^ (2 * n) : Rˣ) : R)

/-- **Detailed balance.** `π(n)·q = π(n+1)·q⁻¹`: the q-walk is reversible. -/
theorem detailed_balance (q : Rˣ) (n : ℤ) :
    revMeasure q n * q = revMeasure q (n + 1) * ((q⁻¹ : Rˣ) : R) := by
  unfold revMeasure
  rw [← Units.val_mul, ← Units.val_mul]
  congr 1
  rw [show 2 * (n + 1) = 2 * n + 1 + 1 by ring, zpow_add_one, zpow_add_one]
  group

/-- The conductance of the edge `{n, n+1}`: `c(n) = q^{2n+1}`, a geometric ladder. -/
def conductance (q : Rˣ) (n : ℤ) : R := revMeasure q n * q

theorem conductance_eq (q : Rˣ) (n : ℤ) : conductance q n = ((q ^ (2 * n + 1) : Rˣ) : R) := by
  unfold conductance revMeasure; rw [← Units.val_mul, zpow_add_one]

/-- The ground state of the Doob transform is `√π`: `(q^n)² = π(n)`. -/
theorem groundState_sq (q : Rˣ) (n : ℤ) : ((q ^ n : Rˣ) : R) ^ 2 = revMeasure q n := by
  unfold revMeasure; rw [← Units.val_pow_eq_pow_val, ← zpow_natCast, ← zpow_mul]; ring_nf

/-! ## Comparison with the corpus q-Laplacian's three coefficients

The corpus `Δ_q = q⁻²Δ + q⁻¹(1−q⁻¹)·[cross] + (1−q⁻¹)²Δ_ξ`. Run the q-walk on the clock
`q⁻² t` so that its diffusion term is `q⁻²Δ`. Its drift and mass coefficients are then: -/

/-- Drift on the `q⁻²` clock: `q⁻²(q − q⁻¹) = q⁻¹(1 − q⁻¹)·(1 + q⁻¹)`. -/
theorem drift_on_corpus_clock (q : Rˣ) :
    ((q⁻¹ : Rˣ) : R) ^ 2 * ((q : R) - ((q⁻¹ : Rˣ) : R)) =
      ((q⁻¹ : Rˣ) : R) * (1 - ((q⁻¹ : Rˣ) : R)) * (1 + ((q⁻¹ : Rˣ) : R)) := by
  linear_combination ((q⁻¹ : Rˣ) : R) * val_mul_val_inv q

/-- Mass on the `q⁻²` clock: `q⁻²·massTerm = q⁻¹(1 − q⁻¹)²`. -/
theorem mass_on_corpus_clock (q : Rˣ) :
    ((q⁻¹ : Rˣ) : R) ^ 2 * massTerm q = ((q⁻¹ : Rˣ) : R) * (1 - ((q⁻¹ : Rˣ) : R)) ^ 2 := by
  rw [massTerm_eq]
  linear_combination
    (((q⁻¹ : Rˣ) : R) + (q : R) * ((q⁻¹ : Rˣ) : R) ^ 2 - 2 * ((q⁻¹ : Rˣ) : R) ^ 2) *
      val_mul_val_inv q

/-! ## The corpus Reeb-holonomy Laplacian is the q-walk symbol

`information-theory/q-heat-kernel-peter-weyl`: the Reeb-holonomy Laplacian is
`Δ_ξ^{(q)} = (q − q⁻¹)⁻² Σ_k (q H_k + q⁻¹ H_k⁻¹ − (q + q⁻¹))`, with `H_k` the Jucys–Murphy
elements. Each summand is the **q-walk generator with the step operator replaced by `H_k`**.
On a JM weight vector `H_k` acts by `z = q^{2c}`, and the walk symbol there is the corpus
content factor. -/

/-- The symbol of the q-walk generator: `q z + q⁻¹ z⁻¹ − [2]_q`. -/
def walkSymbol (q z : Rˣ) : R :=
  (q : R) * z + ((q⁻¹ : Rˣ) : R) * ((z⁻¹ : Rˣ) : R) - qTwo q

/-- The symbol is the generator on the character `n ↦ zⁿ`. -/
theorem qWalkGen_character (q z : Rˣ) (n : ℤ) :
    qWalkGen q (fun m => ((z ^ m : Rˣ) : R)) n = walkSymbol q z * ((z ^ n : Rˣ) : R) := by
  unfold qWalkGen walkSymbol
  dsimp only
  rw [zpow_add_one, zpow_sub_one, Units.val_mul, Units.val_mul]
  ring

/-- **Walk symbol at a JM eigenvalue = corpus content factor.**
`walkSymbol q (q^{2c}) = (q^c − q^{−c})(q^{c+1} − q^{−c−1})`. -/
theorem walkSymbol_jm (q : Rˣ) (c : ℤ) :
    walkSymbol q (q ^ (2 * c)) =
      (((q ^ c : Rˣ) : R) - ((q ^ (-c) : Rˣ) : R)) *
        (((q ^ (c + 1) : Rˣ) : R) - ((q ^ (-(c + 1)) : Rˣ) : R)) := by
  unfold walkSymbol qTwo
  have e : ∀ a b : Rˣ, (a : R) * (b : R) = ((a * b : Rˣ) : R) := fun a b => (Units.val_mul a b).symm
  simp only [sub_mul, mul_sub, e]
  have k1 : q * q ^ (2 * c) = q ^ c * q ^ (c + 1) := by
    rw [← zpow_one_add, ← zpow_add]; congr 1; ring
  have k2 : q⁻¹ * (q ^ (2 * c))⁻¹ = q ^ (-c) * q ^ (-(c + 1)) := by
    rw [← zpow_neg, ← zpow_neg_one, ← zpow_add, ← zpow_add]; congr 1; ring
  have k3 : q ^ c * q ^ (-(c + 1)) = q⁻¹ := by
    rw [← zpow_add, ← zpow_neg_one]; congr 1; ring
  have k4 : q ^ (-c) * q ^ (c + 1) = q := by
    rw [← zpow_add]; rw [show -c + (c + 1) = 1 by ring, zpow_one]
  rw [k1, k2, k3, k4]
  ring

end QOU.Core.QWalkDoobTransform
