import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import QOU.Nuclear.SpinReadingSWaveIsospin

/-!
# The s-wave exchange sign for G5: what forces it and what does not

Issue #11216. Preregistration:
`computations/probes/g5_exchange_sign_tensor/preregistration.md` (committed first).

In a relative s-wave, Pauli leaves the pair channels `(S,T) = (1,0)` and `(0,1)`. Gap G5 needs
`(1,0)` lower (`SpinReadingSWaveIsospin.SpinReadingPShellPair`, no instance).

1. `swapInvariant_degenerate` (Derived): an energy invariant under the spin ↔ isospin swap gives the
   two channels the same value. Wigner/Majorana/Serber terms are of this kind.
2. `exchange_split` (Derived): with Wigner, Majorana, Bartlett and Heisenberg terms, the split is
   `2 (cB − cH)`; its sign is a free input (the Bartlett/Heisenberg literature coefficient).
3. `trial_rayleigh_lt` (Derived): a nonzero coupling `g` of a level `E` to a partner level
   `ED > E` lowers the ground energy of that sector strictly, for either sign of `g`. With the
   corpus theorem `TensorCouplingSinglet.tensorOp_annihilates_singlet` (the tensor `S₁₂(n)` kills
   `S = 0` for every unit `n`), only `(1,0)` has a partner: the sign is forced, the size is not.
4. `labelOp_offDiag_zero` (Derived): an operator acting on the strand label only (a word of the bond
   alphabet, tensored with the identity on the spatial state) has zero matrix element between
   orthogonal spatial states. So the present alphabet has no such coupling.
5. `SpinSpaceTensorCoupling` (conjecture class, no instance): the model has a nonzero spin–space
   coupling. Its fields carry no sign. `groundIsospin_of_tensor` derives the G5 conclusion from it
   when the letter itself does not split the channels; `flavourReading_iff` shows that under the
   ruled flavour reading it is a size condition instead.

No measured value enters. Base ring: generic ordered field (§7c).
-/

namespace QOU.Nuclear.ExchangeSignFromTensor

open QOU.Nuclear.SpinReadingSWaveIsospin

/-! ## 1–2. Swap symmetry and exchange operators -/

/-- Spin ↔ isospin swap on a channel label `(S, T)`. -/
def swap (c : Fin 2 × Fin 2) : Fin 2 × Fin 2 := (c.2, c.1)

/-- **Derived.** A swap-invariant channel energy is degenerate on the two s-wave channels. -/
theorem swapInvariant_degenerate {R : Type*} (E : Fin 2 × Fin 2 → R)
    (h : ∀ c, E (swap c) = E c) : E (1, 0) = E (0, 1) :=
  h (0, 1)

/-- Energy of an s-wave channel under `cW + cM·P_M + cB·P_σ + cH·P_τ`, with `P_M = +1` and
`P_τ = −P_σ` (Pauli), `P_σ = +1` on `S = 1` and `−1` on `S = 0`. -/
def swaveEnergy {R : Type*} [CommRing R] (cW cM cB cH pσ : R) : R :=
  cW + cM + cB * pσ + cH * (-pσ)

/-- **Derived.** The split between `(S,T) = (1,0)` and `(0,1)` is `2 (cB − cH)`. Wigner and
Majorana (hence Serber) terms drop out; the sign of `cB − cH` is a free input. -/
theorem exchange_split {R : Type*} [CommRing R] (cW cM cB cH : R) :
    swaveEnergy cW cM cB cH 1 - swaveEnergy cW cM cB cH (-1) = 2 * (cB - cH) := by
  unfold swaveEnergy; ring

/-! ## 3. A coupling to a higher partner lowers the sector, for either sign -/

section Order
variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Rayleigh numerator of the trial vector `(1, b)` for `[[E, g], [g, ED]]`. -/
def trialNum (E ED g b : R) : R := E + 2 * g * b + ED * b ^ 2

/-- **Derived.** With `b = −g/(ED − E)`, the trial numerator is `E (1 + b²) − g²/(ED − E)`. -/
theorem trialNum_eq (E ED g : R) (hd : E < ED) :
    trialNum E ED g (-g / (ED - E)) = E * (1 + (-g / (ED - E)) ^ 2) - g ^ 2 / (ED - E) := by
  have hd' : ED - E ≠ 0 := (sub_pos.2 hd).ne'
  unfold trialNum
  field_simp
  ring

/-- **Derived.** For every `g ≠ 0` (either sign) and partner `ED > E`, the trial Rayleigh quotient
is strictly below `E`. -/
theorem trial_rayleigh_lt (E ED g : R) (hd : E < ED) (hg : g ≠ 0) :
    trialNum E ED g (-g / (ED - E)) / (1 + (-g / (ED - E)) ^ 2) < E := by
  have hd' : 0 < ED - E := sub_pos.2 hd
  have hg2 : 0 < g ^ 2 := lt_of_le_of_ne (sq_nonneg g) (Ne.symm (pow_ne_zero 2 hg))
  have hq : 0 < g ^ 2 / (ED - E) := div_pos hg2 hd'
  have hn : 0 < 1 + (-g / (ED - E)) ^ 2 := by
    have := sq_nonneg (-g / (ED - E)); linarith
  rw [div_lt_iff₀ hn, trialNum_eq E ED g hd]
  linarith

/-- The lowering of the coupled sector, `E` minus the trial Rayleigh quotient. -/
def lowering (E ED g : R) : R :=
  E - trialNum E ED g (-g / (ED - E)) / (1 + (-g / (ED - E)) ^ 2)

theorem lowering_pos (E ED g : R) (hd : E < ED) (hg : g ≠ 0) : 0 < lowering E ED g := by
  unfold lowering; linarith [trial_rayleigh_lt E ED g hd hg]

/-! ## 5. The conjecture class and its consequences -/

/-- **Conjecture class (no instance in the corpus).** The model has a nonzero coupling `g` of the
s-wave `S = 1` pair (energy `−E0·w`, the same for both channels: a letter that does not split
them) to a spatial partner state at `ED` above it. No sign is assumed on `g`. The `S = 0` channel has
no partner (`TensorCouplingSinglet.tensorOp_annihilates_singlet`). -/
class SpinSpaceTensorCoupling (R : Type*) [Field R] [LinearOrder R] [IsStrictOrderedRing R] where
  E0 : R
  w : R
  ED : R
  g : R
  E0_pos : 0 < E0
  partner_above : -E0 * w < ED
  coupling_ne : g ≠ 0

/-- **Conditional on `SpinSpaceTensorCoupling`.** The effective s-wave weights
`wS1 = w + Δ/E0 > wS0 = w`, `Δ` the lowering, give the premise of G5. -/
def toPShellPair [P : SpinSpaceTensorCoupling R] : SpinReadingPShellPair R where
  E0 := P.E0
  wS1 := P.w + lowering (-P.E0 * P.w) P.ED P.g / P.E0
  wS0 := P.w
  E0_pos := P.E0_pos
  triplet_heavier := by
    have := div_pos (lowering_pos _ _ _ P.partner_above P.coupling_ne) P.E0_pos
    linarith

/-- **Conditional on `SpinSpaceTensorCoupling`.** The `T = 0` channel lies strictly below `T = 1`
on the s-wave `T_z = 0` pair (G5's conclusion), whatever the sign of the coupling. -/
theorem groundIsospin_of_tensor [P : SpinSpaceTensorCoupling R] :
    -P.E0 * (P.w + lowering (-P.E0 * P.w) P.ED P.g / P.E0) < -P.E0 * P.w :=
  (@groundIsospin_eq_abs_Tz R _ _ _ toPShellPair).1

/-- **Derived.** Under the ruled flavour reading the letter puts `a = w(T=0)` on `(1,0)` and
`b = w(T=1)` on `(0,1)`. With an extra lowering `Δ` of `(1,0)`, that channel is lower iff
`E0 (b − a) < Δ`: a size condition, not a sign one. -/
theorem flavourReading_iff (E0 a b Δ : R) :
    -E0 * a - Δ < -E0 * b ↔ E0 * (b - a) < Δ := by
  constructor <;> intro h <;> linarith

end Order

/-! ## 4. A label-only operator does not reach another spatial state -/

/-- The operator `O ⊗ 1` on label × space, as a kernel: `O i j` on the label, `δ_ab` on space. -/
def labelOp {R m n : Type*} [CommRing R] [DecidableEq n] (O : m → m → R) :
    m × n → m × n → R :=
  fun p p' => O p.1 p'.1 * (if p.2 = p'.2 then 1 else 0)

/-- **Derived.** For `O` acting on the label and the identity on the spatial state, the matrix
element between `u ⊗ x` and `v ⊗ y` factorises as `(u·O v)(x·y)`; it vanishes when `x ⊥ y`. -/
theorem labelOp_offDiag_zero {R m n : Type*} [CommRing R] [Fintype m] [Fintype n]
    [DecidableEq n] (O : m → m → R) (u v : m → R) (x y : n → R)
    (hxy : ∑ a, x a * y a = 0) :
    ∑ p : m × n, ∑ p' : m × n,
      u p.1 * x p.2 * labelOp (n := n) O p p' * (v p'.1 * y p'.2) = 0 := by
  have hsplit : ∀ p : m × n, ∑ p' : m × n,
      u p.1 * x p.2 * labelOp (n := n) O p p' * (v p'.1 * y p'.2)
        = u p.1 * (∑ j, O p.1 j * v j) * (x p.2 * y p.2) := by
    rintro ⟨i, a⟩
    rw [Fintype.sum_prod_type]
    simp only [labelOp, mul_ite, mul_one, mul_zero, ite_mul, zero_mul, Finset.sum_ite_eq,
      Finset.mem_univ, if_true]
    rw [Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => ?_
    ring
  simp only [hsplit, Fintype.sum_prod_type]
  have : ∀ i, ∑ a, u i * (∑ j, O i j * v j) * (x a * y a) = 0 := by
    intro i; rw [← Finset.mul_sum, hxy, mul_zero]
  simp only [this, Finset.sum_const_zero]

end QOU.Nuclear.ExchangeSignFromTensor
