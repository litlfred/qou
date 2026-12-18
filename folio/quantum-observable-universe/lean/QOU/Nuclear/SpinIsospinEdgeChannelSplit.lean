import Mathlib.Algebra.Algebra.Defs
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

/-!
# `QOU.Nuclear.SpinIsospinEdgeChannelSplit` — the like and pn edge classes split by spin–isospin channel

Bean `qou-8d6i`.  Owner card 2026-12-11 (verbatim): *"Derive spin–isospin channel split in Lean
(Recommended)"*.  Restated without `Matrix` per owner card 2026-12-11 (verbatim): *"Restate, no
Matrix (Recommended)"*.

## Setting

A nucleon pair carries a spin pair (`Fin 2 × Fin 2`) and an isospin pair.  Write `s` for the spin
exchange and `t` for the isospin exchange.  At contact the pair is in a spatially even state, so Pauli
antisymmetry puts it on the `st = −1` sector.  The two even channels are `(S, T) = (1, 0)` (`s = +1`,
`t = −1`) and `(0, 1)` (`s = −1`, `t = +1`), with strengths `V₁₀` and `V₀₁`.  Cleared of the `1/4` in
the projectors, the contact force is

    force4 = V₁₀ (1 + s)(1 − t) + V₀₁ (1 − s)(1 + t)          (four times the force).

## Traces as fixed-point counts

Both exchanges permute the spin × isospin basis, so they are permutation operators.  The trace of a
permutation operator is the number of basis states it fixes (`fixCount`), the product of two
operators is the composite permutation (`s * t ↦ s ∘ t`), and the trace is linear.  So no matrix is
needed: every trace below is a fixed-point count, cast into the coefficient ring.  On a product basis
an exchange acting factorwise (`Prod.map f g`) fixes `(x, y)` iff `f` fixes `x` and `g` fixes `y`, so
its count is the product of the factor counts (`fixCount_prodMap`) — the trace multiplies on a tensor
product.

## What is proved (commutative ring, no division)

* `force4_eq_su4_plus_split` (any `R`-algebra): `force4 = Σ·(1 − st) + Δ·(s − t)` with
  `Σ = V₁₀ + V₀₁` and `Δ = V₁₀ − V₀₁`.  The `Σ` part is the spin–isospin exchange `st`, whose pair sum
  gives the SU(4) Casimir (Wigner 1937).  The `Δ` part is spin exchange minus isospin exchange, whose
  pair sums give `S(S+1) − T(T+1)`.
* Edge classes, as explicit basis permutations.  A **pn** edge has isospin space `{pn, np}` with `t`
  the swap.  A **like** edge (`pp` or `nn`) has a one-dimensional isospin space with `t = 1`.
  - `trace_force4_pn = 12 V₁₀ + 4 V₀₁` and `trace_phys_pn = 8`: four physical states, three triplet-even
    and one singlet-even;
  - `trace_force4_like = 4 V₀₁` and `trace_phys_like = 2`: one physical state, singlet-even.
* `channel_split`: if each edge weight is the mean of the force over its physical states, in cleared
  form `2 · tr(1 − st) · w = tr(force4)`, then
  `4 V₀₁ = 4 w_like`, `12 V₁₀ = 16 w_pn − 4 w_like`, and
  `12 Σ = 16 w_pn + 8 w_like` and `12 Δ = 16 (w_pn − w_like)`.

So the two edge classes determine both channel strengths, and with them the SU(4) coefficient `Σ`
and the spin–isospin split `Δ`.

## Readings (stated, not proved)

The edge weight is read as the **unpolarised mean over the physical contact states** of the edge
class.  The like class is read as pure isospin-symmetric (`t = 1`).  These are the readings under
which the bond network's two weights are pair potentials.  No measured value enters.

Refs: [wigner1937].
-/

namespace QOU.Nuclear.SpinIsospinEdgeChannelSplit

section Algebra

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- Four times the even-channel contact force: `V₁₀ (1 + s)(1 − t) + V₀₁ (1 − s)(1 + t)`. -/
def force4 (V10 V01 : R) (s t : A) : A :=
  V10 • ((1 + s) * (1 - t)) + V01 • ((1 - s) * (1 + t))

/-- **SU(4) part plus spin–isospin split.**  `force4 = (V₁₀ + V₀₁)(1 − st) + (V₁₀ − V₀₁)(s − t)`. -/
theorem force4_eq_su4_plus_split (V10 V01 : R) (s t : A) :
    force4 V10 V01 s t = (V10 + V01) • (1 - s * t) + (V10 - V01) • (s - t) := by
  unfold force4
  simp only [mul_add, add_mul, mul_sub, sub_mul, one_mul, mul_one, add_smul, sub_smul,
    smul_add, smul_sub]
  abel

end Algebra

section FixedPoints

/-- The trace of the permutation operator of `f` on the basis `X`: the number of basis states `f`
fixes. -/
def fixCount {X : Type*} [Fintype X] [DecidableEq X] (f : X → X) : ℕ :=
  (Finset.univ.filter fun x => f x = x).card

/-- **The trace multiplies on a product basis.**  `Prod.map f g` fixes `(x, y)` iff `f` fixes `x`
and `g` fixes `y`. -/
theorem fixCount_prodMap {X Y : Type*} [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y]
    (f : X → X) (g : Y → Y) : fixCount (Prod.map f g) = fixCount f * fixCount g := by
  unfold fixCount
  rw [← Finset.card_product, ← Finset.filter_product, Finset.univ_product_univ]
  congr 1
  try (ext ⟨x, y⟩; simp [Prod.ext_iff])

theorem fixCount_id {X : Type*} [Fintype X] [DecidableEq X] :
    fixCount (id : X → X) = Fintype.card X := by
  simp [fixCount, Finset.card_univ]

/-- The trace of `force4 s t` for basis permutations `s`, `t`.  Expanding (no commutation used),
`force4 = V₁₀ (1 + s − t − st) + V₀₁ (1 − s + t − st)`; the trace is linear, the product `st` is the
composite permutation `s ∘ t`, and each permutation operator's trace is its fixed-point count. -/
def trForce4 {B : Type*} [Fintype B] [DecidableEq B] {R : Type*} [CommRing R]
    (V10 V01 : R) (s t : B → B) : R :=
  V10 * ((fixCount (id : B → B) : R) + fixCount s - fixCount t - fixCount (s ∘ t)) +
    V01 * ((fixCount (id : B → B) : R) - fixCount s + fixCount t - fixCount (s ∘ t))

/-- The trace of `1 − st` for basis permutations `s`, `t`: twice the number of physical states. -/
def trPhys {B : Type*} [Fintype B] [DecidableEq B] {R : Type*} [CommRing R]
    (s t : B → B) : R :=
  (fixCount (id : B → B) : R) - fixCount (s ∘ t)

/-- The expansion behind `trForce4`, in every `R`-algebra: `force4` is the combination
`V₁₀ (1 + s − t − st) + V₀₁ (1 − s + t − st)` of the four exchange words `1, s, t, st`. -/
theorem force4_expand {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (V10 V01 : R) (s t : A) :
    force4 V10 V01 s t = V10 • (1 + s - t - s * t) + V01 • (1 - s + t - s * t) := by
  unfold force4
  simp only [mul_add, add_mul, mul_sub, sub_mul, one_mul, mul_one]
  congr 1 <;> congr 1 <;> abel

/-- In trace form, item 1: `tr force4 = Σ · tr(1 − st) + Δ · (tr s − tr t)`. -/
theorem trForce4_eq_su4_plus_split {B : Type*} [Fintype B] [DecidableEq B] {R : Type*}
    [CommRing R] (V10 V01 : R) (s t : B → B) :
    trForce4 V10 V01 s t
      = (V10 + V01) * trPhys s t + (V10 - V01) * ((fixCount s : R) - fixCount t) := by
  unfold trForce4 trPhys
  ring

end FixedPoints

section EdgeClasses

variable {R : Type*} [CommRing R]

/-- The pn-edge basis: spin pair × isospin `{pn, np}`. -/
abbrev PnBasis := (Fin 2 × Fin 2) × Fin 2

/-- The like-edge basis: spin pair × one isospin state. -/
abbrev LikeBasis := (Fin 2 × Fin 2) × Unit

/-- The spin exchange on a spin pair: `(a, b) ↦ (b, a)`. -/
def spinSwap : Fin 2 × Fin 2 → Fin 2 × Fin 2 := Prod.swap

/-- The isospin exchange on a pn edge, basis `{pn, np}`: the swap. -/
def isoSwap : Fin 2 → Fin 2 := Fin.rev

/-- `spinSwap` fixes `(0, 0)` and `(1, 1)` and moves the other two. -/
theorem trace_spinSwap : fixCount spinSwap = 2 := by decide

/-- `isoSwap` moves both `pn` and `np`. -/
theorem trace_isoSwap : fixCount isoSwap = 0 := by decide

/-- Spin exchange on a pn edge. -/
def sPn : PnBasis → PnBasis := Prod.map spinSwap id

/-- Isospin exchange on a pn edge. -/
def tPn : PnBasis → PnBasis := Prod.map id isoSwap

/-- Spin exchange on a like edge (one isospin state). -/
def sLike : LikeBasis → LikeBasis := Prod.map spinSwap id

/-- Isospin exchange on a like edge: the identity (`pp` and `nn` are isospin-symmetric). -/
def tLike : LikeBasis → LikeBasis := id

/-- The product `st` on a pn edge acts factorwise: spin swap ⊗ isospin swap. -/
theorem sPn_mul_tPn : sPn ∘ tPn = Prod.map spinSwap isoSwap := rfl

theorem trace_sPn : fixCount sPn = 4 := by
  rw [sPn, fixCount_prodMap, trace_spinSwap, fixCount_id]; rfl

theorem trace_tPn : fixCount tPn = 0 := by
  rw [tPn, fixCount_prodMap, trace_isoSwap, mul_zero]

theorem trace_sPn_tPn : fixCount (sPn ∘ tPn) = 0 := by
  rw [sPn_mul_tPn, fixCount_prodMap, trace_isoSwap, mul_zero]

theorem trace_one_pn : fixCount (id : PnBasis → PnBasis) = 8 := by
  rw [fixCount_id]; rfl

theorem trace_sLike : fixCount sLike = 2 := by
  rw [sLike, fixCount_prodMap, trace_spinSwap, fixCount_id]; rfl

theorem trace_one_like : fixCount (id : LikeBasis → LikeBasis) = 4 := by
  rw [fixCount_id]; rfl

/-- **pn edge, force.**  `tr(force4) = 12 V₁₀ + 4 V₀₁`: the four physical states are three
triplet-even and one singlet-even. -/
theorem trace_force4_pn (V10 V01 : R) : trForce4 V10 V01 sPn tPn = 12 * V10 + 4 * V01 := by
  rw [trForce4, trace_one_pn, trace_sPn, trace_tPn, trace_sPn_tPn]
  push_cast
  ring

/-- **pn edge, physical states.**  `tr(1 − st) = 8`, twice the four physical states. -/
theorem trace_phys_pn : (trPhys sPn tPn : R) = 8 := by
  rw [trPhys, trace_one_pn, trace_sPn_tPn]
  push_cast
  ring

/-- **Like edge, force.**  `tr(force4) = 4 V₀₁`: the one physical state is singlet-even. -/
theorem trace_force4_like (V10 V01 : R) : trForce4 V10 V01 sLike tLike = 4 * V01 := by
  rw [trForce4, tLike, Function.comp_id, trace_one_like, trace_sLike]
  push_cast
  ring

/-- **Like edge, physical states.**  `tr(1 − st) = 2`, twice the one physical state. -/
theorem trace_phys_like : (trPhys sLike tLike : R) = 2 := by
  rw [trPhys, tLike, Function.comp_id, trace_one_like, trace_sLike]
  push_cast
  ring

/-- **The channel split.**  If each edge weight is the mean of the contact force over its physical
states (cleared: `2 · tr(1 − st) · w = tr(force4)`), the like and pn weights determine both channel
strengths, the SU(4) strength `Σ = V₁₀ + V₀₁` and the split `Δ = V₁₀ − V₀₁`. -/
theorem channel_split (V10 V01 wLike wPn : R)
    (hLike : 2 * trPhys sLike tLike * wLike = trForce4 V10 V01 sLike tLike)
    (hPn : 2 * trPhys sPn tPn * wPn = trForce4 V10 V01 sPn tPn) :
    4 * V01 = 4 * wLike ∧
    12 * V10 = 16 * wPn - 4 * wLike ∧
    12 * (V10 + V01) = 16 * wPn + 8 * wLike ∧
    12 * (V10 - V01) = 16 * (wPn - wLike) := by
  rw [trace_phys_like, trace_force4_like] at hLike
  rw [trace_phys_pn, trace_force4_pn] at hPn
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination -hLike
  · linear_combination -hPn + hLike
  · linear_combination -hPn - 2 * hLike
  · linear_combination -hPn + 4 * hLike

end EdgeClasses

end QOU.Nuclear.SpinIsospinEdgeChannelSplit
