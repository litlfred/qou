import QOU.MassTheory.EmPerLoopMeasureConditional
import QOU.MassTheory.EmTwoLoopMeasureConnected
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Regular.Pow

/-!
# Form C, H-fact-1 under the Hodge reading: bi-quadratic two-loop weights factorise

Owner card 2026-12-18 14:33Z (Carl): *"Read the two-loop channels as Hodge H¹⁰/H⁰¹ and open a
Lean PR for it"*. Audit: `docs/audits/2026-12-18-formc-hfact1-hodge-channels.md`; background
`docs/audits/2026-12-04-formc-hfact.md` and `QOU.MassTheory.FormCTwoLoopChannelShare`
(`diagonal_not_enough`).

## Setting (ring-first, no fractions)

The one-loop space is `V = W ⊕ W`, written in coordinates `Fin 2 × n → A` (`(0, k)` is the
`x`-block, `(1, k)` the `y`-block), with complex structure `J (x, y) = (y, −x)` (`complexStructure`).
The base is any commutative ring `A` with an element `ι` and the hypothesis `ι * ι = -1`.
No `√2` and no `1/2` appear: `hodgeVec ι s k` is **`√2` times** the unit vector
`(e_k, ±ι e_k)/√2` of the Hodge line, so `hodgeTrace2` is **twice** the trace of the Hermitian
extension of a form over the channel, and `hodgeWeight4` is **four times** the two-loop channel
weight. The channel `s = true` is `H^{1,0}` (`J = +ι`), `s = false` is `H^{0,1}` (`J = −ι`);
complex conjugation flips `s` (`hodgeVec ι (!s) k` is the conjugate vector).

## Results

* `complexStructure_hodgeVec`: the vectors are `J`-eigenvectors with eigenvalue `sgn s · ι`.
* `hodgeTrace2_eq`: twice the channel trace is `tr B_xx + tr B_yy + sgn s · ι · (tr B_xy − tr B_yx)`.
* `hodgeTrace2_of_symm`, `hodge_trace_eq`: for a symmetric form the two Hodge traces agree.
* `hodgeWeight4_biq`: a bi-quadratic weight's channel weight is the sum of products of
  one-loop Hodge traces.
* `hodge_factorises_of_biquadratic`, `hodge_quarter_of_biquadratic`: for a bi-quadratic weight
  with symmetric one-loop factors all four channel pairs weigh the same, so the selected pair
  is a quarter of the total, with **no symmetry assumption** on the weight.
* `hodge_connected_of_biquadratic`, `hodge_factorizes_of_biquadratic`: with the Φ share
  `channelCount · μ₁ = a₀` and total `a₀²`, the selected channel is `μ₁²`, i.e. `Factorizes`.
* `omega_sq_not_factorised`: the symmetry of the one-loop factors is needed; `ω ⊗ ω` (the
  symplectic form once per loop) shifts the pure channel against the mixed one by `8 N²`.

## The modelling input (the only one)

**The two-loop channel weight is bi-quadratic**: `T(v₁, v₂, v₁', v₂') = Σ_j B¹_j(v₁, v₁') ·
B²_j(v₂, v₂')` with each `B¹_j`, `B²_j` a symmetric bilinear form on one loop ("quadratic in
each loop"). It enters only as the explicit hypotheses `h₁`, `h₂` and the shape `biq B₁ B₂`;
no class, no instance. Whether the corpus's two-loop weight has this shape is open (audit §5).
No measured value appears.
-/

set_option autoImplicit false

namespace QOU.MassTheory
namespace FormCTwoLoopHodgeChannels

open QOU.MassTheory.EmPerLoopMeasureConditional (channelCount channelCount_eq_two)
open QOU.MassTheory.EmTwoLoopMeasureConnected (LoopMeasure Factorizes connected)

variable {A : Type*} [CommRing A] {n : Type*} [Fintype n] [DecidableEq n]

/-! ## One loop: the Hodge lines of `J (x, y) = (y, −x)` -/

/-- The sign of a Hodge channel: `true ↦ 1` (`H^{1,0}`), `false ↦ −1` (`H^{0,1}`). -/
def sgn (s : Bool) : A := if s then 1 else -1

theorem sgn_mul_self (s : Bool) : (sgn s : A) * sgn s = 1 := by
  cases s <;> simp [sgn]

theorem sgn_not (s : Bool) : (sgn (!s) : A) = -sgn s := by
  cases s <;> simp [sgn]

/-- The complex structure `J (x, y) = (y, −x)` on `V = W ⊕ W`. -/
def complexStructure (v : Fin 2 × n → A) : Fin 2 × n → A :=
  fun p => if p.1 = 0 then v (1, p.2) else -v (0, p.2)

/-- `√2` times the `k`-th unit vector `(e_k, sgn s · ι · e_k)/√2` of the Hodge channel `s`. -/
def hodgeVec (ι : A) (s : Bool) (k : n) : Fin 2 × n → A :=
  fun p => (if p.2 = k then 1 else 0) * (if p.1 = 0 then 1 else sgn s * ι)

omit [Fintype n] in
/-- **The Hodge vectors are `J`-eigenvectors**, with eigenvalue `+ι` on `H^{1,0}` and `−ι` on
`H^{0,1}`. -/
theorem complexStructure_hodgeVec (ι : A) (hι : ι * ι = -1) (s : Bool) (k : n) :
    complexStructure (hodgeVec ι s k) = fun p => sgn s * ι * hodgeVec ι s k p := by
  funext p
  obtain ⟨a, j⟩ := p
  fin_cases a
  · simp [complexStructure, hodgeVec]
  · have h := sgn_mul_self (A := A) s
    simp [complexStructure, hodgeVec]
    split_ifs
    · linear_combination (-(ι * ι)) * h - hι
    · ring

/-- The bilinear extension of a form `B` on `V`. -/
def bil (B : Fin 2 × n → Fin 2 × n → A) (v w : Fin 2 × n → A) : A :=
  ∑ p, ∑ q, v p * B p q * w q

/-- **Twice the trace** of the Hermitian extension of `B` over the Hodge channel `s`:
`Σ_k B(ū_k, u_k)` with `ū_k` the conjugate vector, each vector scaled by `√2`. -/
def hodgeTrace2 (ι : A) (B : Fin 2 × n → Fin 2 × n → A) (s : Bool) : A :=
  ∑ k, bil B (hodgeVec ι (!s) k) (hodgeVec ι s k)

theorem bil_hodgeVec (ι : A) (hι : ι * ι = -1) (B : Fin 2 × n → Fin 2 × n → A)
    (s : Bool) (k : n) :
    bil B (hodgeVec ι (!s) k) (hodgeVec ι s k) =
      B (0, k) (0, k) + B (1, k) (1, k) + sgn s * ι * (B (0, k) (1, k) - B (1, k) (0, k)) := by
  simp only [bil, hodgeVec, Fintype.sum_prod_type, Fin.sum_univ_two, Fin.isValue,
    ite_mul, one_mul, zero_mul, mul_ite, mul_one, mul_zero, if_true,
    Finset.sum_add_distrib]
  simp [Finset.sum_ite_eq', sgn_not]
  have h := sgn_mul_self (A := A) s
  linear_combination (-(B (1, k) (1, k)) * (ι * ι)) * h - B (1, k) (1, k) * hι

/-- **The channel trace in coordinates.** Twice the Hodge trace of `B` over channel `s` is
`tr B_xx + tr B_yy + sgn s · ι · (tr B_xy − tr B_yx)`. -/
theorem hodgeTrace2_eq (ι : A) (hι : ι * ι = -1) (B : Fin 2 × n → Fin 2 × n → A)
    (s : Bool) :
    hodgeTrace2 ι B s = ∑ k, (B (0, k) (0, k) + B (1, k) (1, k)) +
      sgn s * ι * ∑ k, (B (0, k) (1, k) - B (1, k) (0, k)) := by
  rw [hodgeTrace2, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl (fun k _ => bil_hodgeVec ι hι B s k)

/-- For a **symmetric** form the imaginary part vanishes: twice either Hodge trace is
`tr B_xx + tr B_yy`. -/
theorem hodgeTrace2_of_symm (ι : A) (hι : ι * ι = -1) (B : Fin 2 × n → Fin 2 × n → A)
    (hB : ∀ p q, B p q = B q p) (s : Bool) :
    hodgeTrace2 ι B s = ∑ k, (B (0, k) (0, k) + B (1, k) (1, k)) := by
  rw [hodgeTrace2_eq ι hι B s]
  have h0 : ∑ k, (B (0, k) (1, k) - B (1, k) (0, k)) = 0 :=
    Finset.sum_eq_zero (fun k _ => by rw [hB (0, k) (1, k), sub_self])
  rw [h0, mul_zero, add_zero]

/-- **The two Hodge traces agree** for a symmetric form: `tr_{H^{1,0}} B = tr_{H^{0,1}} B`. -/
theorem hodge_trace_eq (ι : A) (hι : ι * ι = -1) (B : Fin 2 × n → Fin 2 × n → A)
    (hB : ∀ p q, B p q = B q p) :
    hodgeTrace2 ι B true = hodgeTrace2 ι B false := by
  rw [hodgeTrace2_of_symm ι hι B hB, hodgeTrace2_of_symm ι hι B hB]

/-! ## Two loops: bi-quadratic weights -/

/-- The multilinear extension of a two-loop form `T` in slots `(v₁, v₂, v₁', v₂')`. -/
def bil2 (T : (Fin 2 × n) → (Fin 2 × n) → (Fin 2 × n) → (Fin 2 × n) → A)
    (v₁ v₂ w₁ w₂ : Fin 2 × n → A) : A :=
  ∑ p, ∑ q, ∑ p', ∑ q', v₁ p * v₂ q * T p q p' q' * w₁ p' * w₂ q'

/-- **Four times the two-loop channel weight** of `T` on the channel pair `(s₁, s₂)`: the trace
of the Hermitian extension over `H^{s₁} ⊗ H^{s₂}`. -/
def hodgeWeight4 (ι : A) (T : (Fin 2 × n) → (Fin 2 × n) → (Fin 2 × n) → (Fin 2 × n) → A)
    (s₁ s₂ : Bool) : A :=
  ∑ k, ∑ l, bil2 T (hodgeVec ι (!s₁) k) (hodgeVec ι (!s₂) l) (hodgeVec ι s₁ k)
    (hodgeVec ι s₂ l)

/-- A **bi-quadratic** two-loop form: a finite sum `Σ_j B¹_j ⊗ B²_j` of products of one-loop
forms, one factor per loop. -/
def biq {m : Type*} [Fintype m] (B₁ B₂ : m → Fin 2 × n → Fin 2 × n → A) :
    (Fin 2 × n) → (Fin 2 × n) → (Fin 2 × n) → (Fin 2 × n) → A :=
  fun p q p' q' => ∑ j, B₁ j p p' * B₂ j q q'

omit [DecidableEq n] in
theorem bil2_biq {m : Type*} [Fintype m] (B₁ B₂ : m → Fin 2 × n → Fin 2 × n → A)
    (v₁ v₂ w₁ w₂ : Fin 2 × n → A) :
    bil2 (biq B₁ B₂) v₁ v₂ w₁ w₂ = ∑ j, bil (B₁ j) v₁ w₁ * bil (B₂ j) v₂ w₂ := by
  have hR : ∀ j, bil (B₁ j) v₁ w₁ * bil (B₂ j) v₂ w₂ = ∑ p, ∑ q, ∑ p', ∑ q',
      v₁ p * v₂ q * (B₁ j p p' * B₂ j q q') * w₁ p' * w₂ q' := by
    intro j
    simp only [bil, Finset.sum_mul_sum]
    exact Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ =>
      Finset.sum_congr rfl fun p' _ => Finset.sum_congr rfl fun q' _ => by ring
  rw [Finset.sum_congr rfl fun j _ => hR j]
  simp only [bil2, biq, Finset.mul_sum, Finset.sum_mul]
  conv_rhs => rw [Finset.sum_comm]
  conv_rhs => enter [2, p]; rw [Finset.sum_comm]
  conv_rhs => enter [2, p, 2, q]; rw [Finset.sum_comm]
  conv_rhs => enter [2, p, 2, q, 2, p']; rw [Finset.sum_comm]

/-- **The channel weight of a bi-quadratic form** is the sum of products of one-loop Hodge
traces. -/
theorem hodgeWeight4_biq {m : Type*} [Fintype m] (ι : A)
    (B₁ B₂ : m → Fin 2 × n → Fin 2 × n → A) (s₁ s₂ : Bool) :
    hodgeWeight4 ι (biq B₁ B₂) s₁ s₂ =
      ∑ j, hodgeTrace2 ι (B₁ j) s₁ * hodgeTrace2 ι (B₂ j) s₂ := by
  simp only [hodgeWeight4, hodgeTrace2, bil2_biq, Finset.sum_mul_sum]
  refine (Finset.sum_congr rfl fun k _ => Finset.sum_comm).trans ?_
  exact Finset.sum_comm

/-- **Bi-quadratic weights factorise on the Hodge channels.** If the two-loop weight is
`Σ_j B¹_j ⊗ B²_j` with every one-loop factor symmetric, the four channel pairs
`(H^{1,0}|H^{0,1}) ⊗ (H^{1,0}|H^{0,1})` all carry the same weight. No symmetry of the weight
(no `S₅`, no `J`-invariance, no `ρ`) is assumed. -/
theorem hodge_factorises_of_biquadratic {m : Type*} [Fintype m] (ι : A) (hι : ι * ι = -1)
    (B₁ B₂ : m → Fin 2 × n → Fin 2 × n → A)
    (h₁ : ∀ j p q, B₁ j p q = B₁ j q p) (h₂ : ∀ j p q, B₂ j p q = B₂ j q p) (s₁ s₂ : Bool) :
    hodgeWeight4 ι (biq B₁ B₂) s₁ s₂ = hodgeWeight4 ι (biq B₁ B₂) true true := by
  simp only [hodgeWeight4_biq, hodgeTrace2_of_symm ι hι _ (h₁ _),
    hodgeTrace2_of_symm ι hι _ (h₂ _)]

/-- **The selected channel is a quarter of the total** (stated without division): four times the
`H^{1,0} ⊗ H^{1,0}` weight is the sum of the four channel weights. -/
theorem hodge_quarter_of_biquadratic {m : Type*} [Fintype m] (ι : A) (hι : ι * ι = -1)
    (B₁ B₂ : m → Fin 2 × n → Fin 2 × n → A)
    (h₁ : ∀ j p q, B₁ j p q = B₁ j q p) (h₂ : ∀ j p q, B₂ j p q = B₂ j q p) :
    4 * hodgeWeight4 ι (biq B₁ B₂) true true =
      ∑ s₁ : Bool, ∑ s₂ : Bool, hodgeWeight4 ι (biq B₁ B₂) s₁ s₂ := by
  simp only [hodge_factorises_of_biquadratic ι hι B₁ B₂ h₁ h₂, Finset.sum_const,
    Finset.card_univ, Fintype.card_bool, nsmul_eq_mul]
  norm_num
  ring

/-- **The connected two-loop part vanishes (ring form).** Let `μ₂` be the selected channel's
weight (`4 · μ₂` is `hodgeWeight4`, the `4` from the `√2`-scaled Hodge vectors), let the four
channel weights sum to `4 · a₀²` (total `a₀²`), and let the Φ share `channelCount · μ₁ = a₀`
hold (a hypothesis, as in `twoLoop_share_eq_mu1_sq`). Then `16 · κ₂ = 0`. -/
theorem hodge_connected_of_biquadratic {m : Type*} [Fintype m] (ι : A) (hι : ι * ι = -1)
    (B₁ B₂ : m → Fin 2 × n → Fin 2 × n → A)
    (h₁ : ∀ j p q, B₁ j p q = B₁ j q p) (h₂ : ∀ j p q, B₂ j p q = B₂ j q p)
    (μ₁ μ₂ a₀ : A) (hΦ : (channelCount : A) * μ₁ = a₀)
    (hsel : 4 * μ₂ = hodgeWeight4 ι (biq B₁ B₂) true true)
    (htot : ∑ s₁ : Bool, ∑ s₂ : Bool, hodgeWeight4 ι (biq B₁ B₂) s₁ s₂ = 4 * a₀ ^ 2) :
    16 * connected (LoopMeasure.mk μ₁ μ₂) = 0 := by
  have hq := hodge_quarter_of_biquadratic ι hι B₁ B₂ h₁ h₂
  rw [channelCount_eq_two] at hΦ
  simp only [connected]
  rw [← hΦ] at htot
  linear_combination 4 * hsel + hq + htot

/-- **Factorisation under the Hodge reading.** Where `2` is cancellable (any ring of
characteristic `≠ 2` without zero divisors, e.g. `ℤ[ι]`, `ℂ`), the measure factorises:
`μ₂ = μ₁²`, i.e. `κ₂ = 0`. -/
theorem hodge_factorizes_of_biquadratic {m : Type*} [Fintype m] (ι : A) (hι : ι * ι = -1)
    (B₁ B₂ : m → Fin 2 × n → Fin 2 × n → A)
    (h₁ : ∀ j p q, B₁ j p q = B₁ j q p) (h₂ : ∀ j p q, B₂ j p q = B₂ j q p)
    (h2 : IsLeftRegular (2 : A))
    (μ₁ μ₂ a₀ : A) (hΦ : (channelCount : A) * μ₁ = a₀)
    (hsel : 4 * μ₂ = hodgeWeight4 ι (biq B₁ B₂) true true)
    (htot : ∑ s₁ : Bool, ∑ s₂ : Bool, hodgeWeight4 ι (biq B₁ B₂) s₁ s₂ = 4 * a₀ ^ 2) :
    Factorizes (LoopMeasure.mk μ₁ μ₂) := by
  have h := hodge_connected_of_biquadratic ι hι B₁ B₂ h₁ h₂ μ₁ μ₂ a₀ hΦ hsel htot
  have h16 : IsLeftRegular ((2 : A) ^ 4) := h2.pow 4
  rw [EmTwoLoopMeasureConnected.factorizes_iff_connected_eq_zero]
  apply h16
  simp only [mul_zero]
  rw [← h]
  norm_num

/-! ## The symmetry of the one-loop factors is needed -/

/-- The symplectic form `ω((x, y), (x', y')) = ⟨x, y'⟩ − ⟨y, x'⟩` of `J`, antisymmetric. -/
def omega : Fin 2 × n → Fin 2 × n → A := fun p q =>
  if p.2 = q.2 then (if p.1 = 0 ∧ q.1 = 1 then 1 else if p.1 = 1 ∧ q.1 = 0 then -1 else 0)
  else 0

theorem hodgeTrace2_omega (ι : A) (hι : ι * ι = -1) (s : Bool) :
    hodgeTrace2 ι (omega (n := n)) s = sgn s * ι * (2 * (Fintype.card n : A)) := by
  rw [hodgeTrace2_eq ι hι]
  simp [omega, Finset.sum_const, Finset.card_univ]
  ring

/-- **`ω ⊗ ω` does not factorise.** The product of the symplectic form, once per loop, is a
product of one-loop forms but its factors are antisymmetric; its pure channel weighs `8 N²`
(`N = dim W`) less than the mixed one, so the hypothesis that the one-loop factors are symmetric
cannot be dropped from `hodge_factorises_of_biquadratic`. -/
theorem omega_sq_not_factorised (ι : A) (hι : ι * ι = -1) :
    hodgeWeight4 ι (biq (fun _ : Unit => omega (n := n)) (fun _ : Unit => omega)) true true +
        8 * (Fintype.card n : A) ^ 2 =
      hodgeWeight4 ι (biq (fun _ : Unit => omega (n := n)) (fun _ : Unit => omega)) true false := by
  simp only [hodgeWeight4_biq, hodgeTrace2_omega ι hι, Finset.univ_unique, Finset.sum_singleton,
    sgn]
  simp only [if_true, Bool.false_eq_true, if_false]
  linear_combination (8 : A) * (Fintype.card n : A) ^ 2 * hι

end FormCTwoLoopHodgeChannels
end QOU.MassTheory

