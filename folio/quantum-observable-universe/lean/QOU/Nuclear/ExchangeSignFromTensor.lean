import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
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
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma ringInverse_pos {x : R} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  have e := Ring.mul_inverse_cancel x hu
  by_contra h
  push_neg at h
  have : x * Ring.inverse x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hx.le h
  linarith

/-- Rayleigh numerator of the trial vector `(1, b)` for `[[E, g], [g, ED]]`. -/
def trialNum (E ED g b : R) : R := E + 2 * g * b + ED * b ^ 2

/-- **Derived.** With `b = −g · (ED − E)⁻¹`, the trial numerator is `E (1 + b²) − g² · (ED − E)⁻¹`. -/
theorem trialNum_eq (E ED g : R) (hu : IsUnit (ED - E)) :
    trialNum E ED g (-g * Ring.inverse (ED - E)) =
      E * (1 + (-g * Ring.inverse (ED - E)) ^ 2) - g ^ 2 * Ring.inverse (ED - E) := by
  unfold trialNum
  linear_combination (g ^ 2 * Ring.inverse (ED - E)) * Ring.mul_inverse_cancel (ED - E) hu

/-- **Derived.** For every `g ≠ 0` (either sign) and partner `ED > E` with `ED − E` and
`1 + (−g · (ED − E)⁻¹)²` units, the trial Rayleigh quotient is strictly below `E`. -/
theorem trial_rayleigh_lt (E ED g : R) (hd : E < ED) (hg : g ≠ 0)
    (hu : IsUnit (ED - E)) (hn : IsUnit (1 + (-g * Ring.inverse (ED - E)) ^ 2)) :
    trialNum E ED g (-g * Ring.inverse (ED - E)) *
        Ring.inverse (1 + (-g * Ring.inverse (ED - E)) ^ 2) < E := by
  have hd' : 0 < ED - E := sub_pos.2 hd
  have hdi : 0 < Ring.inverse (ED - E) := ringInverse_pos hd' hu
  have hg2 : 0 < g ^ 2 := lt_of_le_of_ne (sq_nonneg g) (Ne.symm (pow_ne_zero 2 hg))
  have hq : 0 < g ^ 2 * Ring.inverse (ED - E) := mul_pos hg2 hdi
  have hden : 0 < 1 + (-g * Ring.inverse (ED - E)) ^ 2 := by
    have := sq_nonneg (-g * Ring.inverse (ED - E)); linarith
  have hdeni : 0 < Ring.inverse (1 + (-g * Ring.inverse (ED - E)) ^ 2) := ringInverse_pos hden hn
  have hnum : trialNum E ED g (-g * Ring.inverse (ED - E)) <
      E * (1 + (-g * Ring.inverse (ED - E)) ^ 2) := by
    rw [trialNum_eq E ED g hu]; linarith
  calc trialNum E ED g (-g * Ring.inverse (ED - E)) *
        Ring.inverse (1 + (-g * Ring.inverse (ED - E)) ^ 2)
      < E * (1 + (-g * Ring.inverse (ED - E)) ^ 2) *
          Ring.inverse (1 + (-g * Ring.inverse (ED - E)) ^ 2) :=
        mul_lt_mul_of_pos_right hnum hdeni
    _ = E := by rw [mul_assoc, Ring.mul_inverse_cancel _ hn, mul_one]

/-- The lowering of the coupled sector, `E` minus the trial Rayleigh quotient. -/
noncomputable def lowering (E ED g : R) : R :=
  E - trialNum E ED g (-g * Ring.inverse (ED - E)) *
    Ring.inverse (1 + (-g * Ring.inverse (ED - E)) ^ 2)

theorem lowering_pos (E ED g : R) (hd : E < ED) (hg : g ≠ 0)
    (hu : IsUnit (ED - E)) (hn : IsUnit (1 + (-g * Ring.inverse (ED - E)) ^ 2)) :
    0 < lowering E ED g := by
  unfold lowering; linarith [trial_rayleigh_lt E ED g hd hg hu hn]

/-! ## 5. The conjecture class and its consequences -/

/-- **Conjecture class (no instance in the corpus).** The model has a nonzero coupling `g` of the
s-wave `S = 1` pair (energy `−E0·w`, the same for both channels: a letter that does not split
them) to a spatial partner state at `ED` above it. No sign is assumed on `g`. The `S = 0` channel has
no partner (`TensorCouplingSinglet.tensorOp_annihilates_singlet`). -/
class SpinSpaceTensorCoupling (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  E0 : R
  w : R
  ED : R
  g : R
  E0_pos : 0 < E0
  E0_unit : IsUnit E0
  partner_above : -E0 * w < ED
  gap_unit : IsUnit (ED - (-E0 * w))
  norm_unit : IsUnit (1 + (-g * Ring.inverse (ED - (-E0 * w))) ^ 2)
  coupling_ne : g ≠ 0

/-- **Conditional on `SpinSpaceTensorCoupling`.** The effective s-wave weights
`wS1 = w + Δ·E0⁻¹ > wS0 = w`, `Δ` the lowering, give the premise of G5. -/
noncomputable def toPShellPair [P : SpinSpaceTensorCoupling R] : SpinReadingPShellPair R where
  E0 := P.E0
  wS1 := P.w + lowering (-P.E0 * P.w) P.ED P.g * Ring.inverse P.E0
  wS0 := P.w
  E0_pos := P.E0_pos
  triplet_heavier := by
    have hlow := lowering_pos _ _ _ P.partner_above P.coupling_ne P.gap_unit P.norm_unit
    have hE0i := ringInverse_pos P.E0_pos P.E0_unit
    have := mul_pos hlow hE0i
    linarith

/-- **Conditional on `SpinSpaceTensorCoupling`.** The `T = 0` channel lies strictly below `T = 1`
on the s-wave `T_z = 0` pair (G5's conclusion), whatever the sign of the coupling. -/
theorem groundIsospin_of_tensor [P : SpinSpaceTensorCoupling R] :
    -P.E0 * (P.w + lowering (-P.E0 * P.w) P.ED P.g * Ring.inverse P.E0) < -P.E0 * P.w :=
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

/-! ## 6. The four-strand tensor element: its q-coefficients

On two nucleon strands and two auxiliary strands (READING: their spin 1 stands for a spatial
direction), the tensor element is `X_q = Σ_J c_J Π_J P` in `H₄(q)`. The exact computation
(`four_strand_tensor.py`) gives the sector data below; these lemmas certify that the coefficients
satisfy the two defining quantum-trace conditions (no rank-0 and no rank-1 part) and reduce to the
classical rank-2 coupling `(10, −5, 1) ∝ (2, −1, 1/5)` at `q = 1`. -/

section FourStrand
variable {K : Type*} [CommRing K]

local notation "inv" => Ring.inverse

/-- `[5]_q · q⁴`, written without division by `q − q⁻¹`. -/
def five (q : K) : K := q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1

/-- Quantum dimensions `[1], [3], [5]` of the `J = 0, 1, 2` sectors (`inv` = `Ring.inverse`). -/
noncomputable def qdim (q : K) : Fin 3 → K := ![1, q ^ 2 + 1 + inv q ^ 2, five q * inv q ^ 4]

/-- Eigenvalue of `P s₂ P` on the `J` line of `P V⊗⁴` (exact computation). -/
noncomputable def mu (q : K) : Fin 3 → K :=
  ![-inv q * inv (q ^ 2 + 1), (q ^ 2 - 1) * inv q * inv (q ^ 2 + 1), q]

/-- Tensor coefficients `c_J = ([4][5]/[2], −[5], 1)`. -/
noncomputable def tensorCoef (q : K) : Fin 3 → K :=
  ![(q ^ 4 + 1) * five q * inv q ^ 6, -(five q * inv q ^ 4), 1]

/-- **Derived.** No rank-0 part: `Σ_J [2J+1] c_J = 0`. -/
theorem tensorCoef_rank0 (q : K) (hq : IsUnit q) :
    ∑ J, qdim q J * tensorCoef q J = 0 := by
  simp only [Fin.sum_univ_three, qdim, tensorCoef, five, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  have e := Ring.mul_inverse_cancel _ hq
  · linear_combination (q^2*Ring.inverse q^4*(q*Ring.inverse q + 1)*(q^4 - q^3 + q^2 - q
      + 1)*(q^4 + q^3 + q^2 + q + 1)) * e

/-- **Derived.** No rank-1 part: `Σ_J [2J+1] c_J μ_J = 0`. -/
theorem tensorCoef_rank1 (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ∑ J, qdim q J * tensorCoef q J * mu q J = 0 := by
  simp only [Fin.sum_univ_three, qdim, tensorCoef, mu, five, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  have e := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  · linear_combination (Ring.inverse q^4*(q^4 - q^3 + q^2 - q + 1)*(q^4 + q^3 + q^2 + q
      + 1)*(q^9*Ring.inverse q^6*Ring.inverse (q ^ 2 + 1)
      + q^8*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1) + q^7*Ring.inverse q^6*Ring.inverse (q ^ 2
      + 1) - q^7*Ring.inverse q^6 + q^7*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)
      + q^6*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1) - q^6*Ring.inverse q^5
      + q^6*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1) + q^5*Ring.inverse q^4*Ring.inverse (q ^ 2
      + 1) - q^5*Ring.inverse q^4 + q^5*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)
      + q^4*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1) - q^4*Ring.inverse q^3
      + q^4*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) - q^3*Ring.inverse q^2 - q^2*Ring.inverse q - q*Ring.inverse q^2*Ring.inverse (q ^ 2
      + 1) - q - Ring.inverse q*Ring.inverse (q ^ 2 + 1))) * e
      + (-q^8*Ring.inverse q^11*(q^4 - q^3 + q^2 - q + 1)*(q^4 + q^3 + q^2 + q + 1)) * e2

/-- **Derived.** At `q = 1` the coefficients are `(10, −5, 1)`, the classical rank-2 coupling. -/
theorem tensorCoef_classical : tensorCoef (1 : ℚ) = ![10, -5, 1] := by
  funext J; fin_cases J <;> norm_num [tensorCoef, five, Ring.inverse_one]

end FourStrand

end QOU.Nuclear.ExchangeSignFromTensor
