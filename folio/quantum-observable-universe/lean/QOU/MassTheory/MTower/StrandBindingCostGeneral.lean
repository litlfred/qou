import QOU.MassTheory.MTower.StrandBindingCost
import Mathlib.Algebra.Ring.Opposite

/-!
# The binding cost of a word on any object

**Human statement.** Let `A` be the endomorphism ring of `X^{⊗n}` for an object `X` of a quantum
observable universe, and `τ` its quantum trace. The *centre average* of a word `w` is the central
`e` with `τ (z w) = τ (z e)` for every central `z`. The chart of `w` is the `x` with
`x · τ 1 · τ (e²) = τ (e)²`. No splitting into shapes and no basis enters, so the chart is defined
for a strand, for a product of strands, and for a line.

* `IsCentreAverage.unique`: `e` is unique when the trace form is nondegenerate on the centre.
* `isCentreChart_iff_isChart`: on a sum of blocks this is the chart `IsChart` of the channels.
  `channel_isCentreAverage`: the element built from the channels is the centre average.
  `product_channel_trace`: channel traces multiply for a product word.
* `variance`, `chart_eq_one_iff_variance`: `x = 1` exactly when `τ ((τ 1 · e − τ e)²) = 0`.
  `chart_eq_one_iff_scalar`: if only `0` has zero square trace on the centre, this says that `e` is
  a scalar. Without that hypothesis only one direction holds.
* `smul_word`, `conj_word`, `map_word`, `op_word`: scaling, conjugation, trace-preserving
  isomorphisms, and passing to the dual object.
* `line_chart`: when every endomorphism is a scalar, as on a line, `x = 1`. The cost is zero.
* `isChart_mul`: for independent strand types the charts multiply.
  `isChart_scalar_sector`: on a sector where the other strand acts by a scalar its factor drops out.
* `cost_spectator`: summing also over the colours of an idle strand multiplies the cost by the total
  weight of that strand. `line_total_weight`: for a line that weight is the number of colours, so it
  has no finite limit, and a line must not be summed over.
* `slotCut_add`, `slotCut_shift`, `slot_unique`: the slot cut after `k` levels, its remainder, and
  the equation that fixes the full slot from the crossing alone.
* `average_factorwise`: averaging each factor of a product crossing, one of them a scalar.

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-! ### The centre average and the chart -/

/-- `τ` is a trace: additive, `R`-linear, and symmetric. -/
structure IsTrace (τ : A →+ R) : Prop where
  smul : ∀ (c : R) (a : A), τ (c • a) = c * τ a
  comm : ∀ a b : A, τ (a * b) = τ (b * a)

/-- `e` is the centre average of `w`. -/
structure IsCentreAverage (τ : A →+ R) (w e : A) : Prop where
  central : ∀ a : A, a * e = e * a
  pair : ∀ z : A, (∀ a, a * z = z * a) → τ (z * w) = τ (z * e)

/-- `x` is the chart of a word with centre average `e`. -/
def IsCentreChart (τ : A →+ R) (e : A) (x : R) : Prop := x * (τ 1 * τ (e * e)) = τ e ^ 2

variable {τ : A →+ R} {w e : A} {x : R}

theorem IsCentreAverage.trace_eq (h : IsCentreAverage τ w e) : τ e = τ w := by
  simpa using (h.pair 1 fun a => by simp).symm

theorem IsCentreAverage.trace_sq (h : IsCentreAverage τ w e) : τ (e * e) = τ (e * w) :=
  (h.pair e h.central).symm

/-- The centre average is unique when the trace form is nondegenerate on the centre. -/
theorem IsCentreAverage.unique
    (hnd : ∀ y : A, (∀ a, a * y = y * a) → (∀ z, (∀ a, a * z = z * a) → τ (z * y) = 0) → y = 0)
    {e' : A} (h : IsCentreAverage τ w e) (h' : IsCentreAverage τ w e') : e = e' := by
  refine sub_eq_zero.mp (hnd _ (fun a => ?_) fun z hz => ?_)
  · rw [mul_sub, sub_mul, h.central, h'.central]
  · rw [mul_sub, map_sub, ← h.pair z hz, ← h'.pair z hz, sub_self]

/-- A central word is its own average. -/
theorem IsCentreAverage.self (hw : ∀ a : A, a * w = w * a) : IsCentreAverage τ w w :=
  ⟨hw, fun _ _ => rfl⟩

/-- **The channel formula.** Orthogonal central idempotents `p i` with `τ (p i) = D i · d i`, and a
word with mean eigenvalue `t i / d i` on each: the chart is the chart of the channel data. -/
theorem isCentreChart_iff_isChart {ι : Type*} [DecidableEq ι] (s : Finset ι) (hτ : IsTrace τ)
    (p : ι → A) (D d dinv t : ι → R) (hd : ∀ i ∈ s, d i * dinv i = 1)
    (horth : ∀ i ∈ s, ∀ j ∈ s, p i * p j = if i = j then p i else 0)
    (hp : ∀ i ∈ s, τ (p i) = D i * d i) :
    IsCentreChart τ (∑ i ∈ s, (t i * dinv i) • p i) x ↔ IsChart s D dinv t (τ 1) x := by
  have h1 : τ (∑ i ∈ s, (t i * dinv i) • p i) = ∑ i ∈ s, D i * t i := by
    rw [map_sum]
    refine sum_congr rfl fun i hi => ?_
    rw [hτ.smul, hp i hi]
    linear_combination (t i * D i) * hd i hi
  have h2 : τ ((∑ i ∈ s, (t i * dinv i) • p i) * ∑ i ∈ s, (t i * dinv i) • p i) =
      ∑ i ∈ s, D i * t i ^ 2 * dinv i := by
    rw [sum_mul, map_sum]
    refine sum_congr rfl fun i hi => ?_
    have e1 : ((t i * dinv i) • p i) * ∑ j ∈ s, (t j * dinv j) • p j =
        (t i * dinv i * (t i * dinv i)) • p i := by
      rw [mul_sum, sum_eq_single i]
      · rw [smul_mul_smul_comm, horth i hi i hi, if_pos rfl]
      · intro j hj hji
        rw [smul_mul_smul_comm, horth i hi j hj, if_neg (Ne.symm hji), smul_zero]
      · exact fun h => absurd hi h
    rw [e1, hτ.smul, hp i hi]
    linear_combination (t i ^ 2 * dinv i * D i) * hd i hi
  rw [IsCentreChart, IsChart, h1, h2]

/-- **The channels give the centre average.** The `p i` are orthogonal central idempotents that span
the centre, and `τ (p i · w) = D i · t i`. Then `Σ (t i / d i) p i` is the centre average of `w`. In
particular the centre average exists. -/
theorem channel_isCentreAverage {ι : Type*} [DecidableEq ι] (s : Finset ι) (hτ : IsTrace τ)
    (p : ι → A) (D d dinv t : ι → R) (hd : ∀ i ∈ s, d i * dinv i = 1)
    (hc : ∀ i ∈ s, ∀ a : A, a * p i = p i * a)
    (horth : ∀ i ∈ s, ∀ j ∈ s, p i * p j = if i = j then p i else 0)
    (hspan : ∀ z : A, (∀ a, a * z = z * a) → ∃ c : ι → R, z = ∑ i ∈ s, c i • p i)
    (hp : ∀ i ∈ s, τ (p i) = D i * d i) (hw : ∀ i ∈ s, τ (p i * w) = D i * t i) :
    IsCentreAverage τ w (∑ i ∈ s, (t i * dinv i) • p i) := by
  refine ⟨fun a => ?_, fun z hz => ?_⟩
  · rw [mul_sum, sum_mul]
    exact sum_congr rfl fun i hi => by rw [mul_smul_comm, smul_mul_assoc, hc i hi]
  · obtain ⟨c, rfl⟩ := hspan z hz
    rw [sum_mul, sum_mul, map_sum, map_sum]
    refine sum_congr rfl fun i hi => ?_
    have e1 : (c i • p i) * ∑ j ∈ s, (t j * dinv j) • p j = (c i * (t i * dinv i)) • p i := by
      rw [mul_sum, sum_eq_single i]
      · rw [smul_mul_smul_comm, horth i hi i hi, if_pos rfl]
      · intro j hj hji
        rw [smul_mul_smul_comm, horth i hi j hj, if_neg (Ne.symm hji), smul_zero]
      · exact fun h => absurd hi h
    rw [e1, smul_mul_assoc, hτ.smul, hτ.smul, hw i hi, hp i hi]
    linear_combination (-(c i * D i * t i)) * hd i hi

/-- **Channel traces on a product.** `φ` and `ψ` embed the endomorphisms of two independent strands
in those of the product, with commuting images, and the trace multiplies. Then the trace of a product
word on a pair of channels is the product of the two channel traces. This is the input
`t i.1 * t' i.2` of `isChart_mul`. -/
theorem product_channel_trace {B C : Type*} [Ring B] [Ring C] {τ' : B →+ R} {σ : C →+ R}
    (φ : A →+* C) (ψ : B →+* C) (hcomm : ∀ a b, φ a * ψ b = ψ b * φ a)
    (hσ : ∀ a b, σ (φ a * ψ b) = τ a * τ' b) (p w : A) (p' w' : B) :
    σ (φ p * ψ p' * (φ w * ψ w')) = τ (p * w) * τ' (p' * w') := by
  rw [← hσ, map_mul φ, map_mul ψ]
  simp only [mul_assoc]
  rw [← mul_assoc (ψ p'), ← hcomm, mul_assoc]

/-! ### When the chart is one -/

/-- The spread of `e` around its mean. -/
theorem variance (hτ : IsTrace τ) (e : A) :
    τ ((τ 1 • e - τ e • 1) * (τ 1 • e - τ e • 1)) =
      τ 1 * (τ 1 * τ (e * e) - τ e ^ 2) := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, map_sub, hτ.smul]
  ring

theorem chart_eq_one_iff_variance (hτ : IsTrace τ) (h1 : IsUnit (τ 1)) (h2 : IsUnit (τ (e * e)))
    (hx : IsCentreChart τ e x) :
    x = 1 ↔ τ ((τ 1 • e - τ e • 1) * (τ 1 • e - τ e • 1)) = 0 := by
  rw [variance hτ]
  unfold IsCentreChart at hx
  constructor
  · rintro rfl
    linear_combination τ 1 * hx
  · intro h
    have h' := h1.mul_left_cancel (h.trans (mul_zero _).symm)
    refine (h1.mul h2).mul_right_cancel ?_
    linear_combination hx - h'

/-- If `0` is the only central element whose square has trace `0`, then `x = 1` exactly when the
centre average is a scalar. -/
theorem chart_eq_one_iff_scalar (hτ : IsTrace τ) (h1 : IsUnit (τ 1)) (h2 : IsUnit (τ (e * e)))
    (he : ∀ a : A, a * e = e * a)
    (hdef : ∀ y : A, (∀ a, a * y = y * a) → τ (y * y) = 0 → y = 0) (hx : IsCentreChart τ e x) :
    x = 1 ↔ ∃ c : R, e = c • 1 := by
  rw [chart_eq_one_iff_variance hτ h1 h2 hx]
  constructor
  · intro h
    have h0 := hdef _ (fun a => by
      simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, he, mul_one, one_mul]) h
    obtain ⟨u, hu⟩ := h1
    refine ⟨↑u⁻¹ * τ e, ?_⟩
    have h3 : (↑u⁻¹ : R) • (τ 1 • e) = (↑u⁻¹ : R) • (τ e • (1 : A)) := by rw [sub_eq_zero.mp h0]
    rwa [smul_smul, smul_smul, ← hu, Units.inv_mul, one_smul] at h3
  · rintro ⟨c, rfl⟩
    have h3 : τ 1 • c • (1 : A) - τ (c • (1 : A)) • (1 : A) = 0 := by
      rw [hτ.smul, smul_smul, mul_comm, sub_self]
    rw [h3, mul_zero, map_zero]

/-- **A line.** If every endomorphism is a scalar, every word with `τ w` a unit has chart one. -/
theorem line_chart (hτ : IsTrace τ) (hs : ∀ a : A, ∃ c : R, a = c • 1) (h : IsUnit (τ e))
    (hx : IsCentreChart τ e x) : x = 1 := by
  obtain ⟨c, rfl⟩ := hs e
  unfold IsCentreChart at hx
  rw [smul_mul_smul_comm, mul_one, hτ.smul, hτ.smul] at hx
  rw [hτ.smul] at h
  refine (h.pow 2).mul_right_cancel ?_
  linear_combination hx

/-! ### Invariance -/

theorem IsCentreAverage.smul_word (hτ : IsTrace τ) (c : R) (h : IsCentreAverage τ w e) :
    IsCentreAverage τ (c • w) (c • e) where
  central a := by rw [mul_smul_comm, smul_mul_assoc, h.central]
  pair z hz := by rw [mul_smul_comm, mul_smul_comm, hτ.smul, hτ.smul, h.pair z hz]

/-- A unit multiple of the word has the same chart. -/
theorem isCentreChart_smul (hτ : IsTrace τ) {c : R} (hc : IsUnit c) :
    IsCentreChart τ (c • e) x ↔ IsCentreChart τ e x := by
  unfold IsCentreChart
  rw [smul_mul_smul_comm, hτ.smul, hτ.smul]
  constructor
  · intro h
    refine (hc.pow 2).mul_left_cancel ?_
    linear_combination h
  · intro h
    linear_combination c ^ 2 * h

/-- Conjugate words have the same centre average, hence the same chart. -/
theorem IsCentreAverage.conj_word (hτ : IsTrace τ) {u v : A} (hvu : v * u = 1)
    (h : IsCentreAverage τ w e) : IsCentreAverage τ (u * w * v) e where
  central := h.central
  pair z hz := by
    rw [← h.pair z hz, ← mul_assoc, hτ.comm, ← mul_assoc, ← mul_assoc, hz v, mul_assoc z v u, hvu,
      mul_one]

section Transport

variable {B : Type*} [Ring B] [Algebra R B] {σ : B →+ R}

/-- A trace-preserving isomorphism of endomorphism rings carries averages to averages. -/
theorem IsCentreAverage.map_word (φ : A ≃+* B) (hφ : ∀ a, σ (φ a) = τ a)
    (h : IsCentreAverage τ w e) : IsCentreAverage σ (φ w) (φ e) where
  central b := by
    obtain ⟨a, rfl⟩ := φ.surjective b
    rw [← map_mul, ← map_mul, h.central]
  pair z hz := by
    obtain ⟨y, rfl⟩ := φ.surjective z
    rw [← map_mul, ← map_mul, hφ, hφ]
    exact h.pair y fun a => φ.injective (by rw [map_mul, map_mul, hz])

theorem isCentreChart_map (φ : A ≃+* B) (hφ : ∀ a, σ (φ a) = τ a) :
    IsCentreChart σ (φ e) x ↔ IsCentreChart τ e x := by
  unfold IsCentreChart
  rw [← map_mul φ, ← map_one φ, hφ, hφ, hφ]

end Transport

/-- **The dual object.** Transposition reverses products. The average and its two traces are the
same in the opposite ring, so a word and its transpose have the same chart. -/
theorem IsCentreAverage.op_word (hτ : IsTrace τ) {σ : Aᵐᵒᵖ →+ R}
    (hσ : ∀ a, σ (MulOpposite.op a) = τ a) (h : IsCentreAverage τ w e) :
    IsCentreAverage σ (MulOpposite.op w) (MulOpposite.op e) where
  central b := by
    obtain ⟨a, rfl⟩ := MulOpposite.op_surjective b
    rw [← MulOpposite.op_mul, ← MulOpposite.op_mul, h.central]
  pair z hz := by
    obtain ⟨y, rfl⟩ := MulOpposite.op_surjective z
    rw [← MulOpposite.op_mul, ← MulOpposite.op_mul, hσ, hσ, hτ.comm w, hτ.comm e]
    exact h.pair y fun a => MulOpposite.op_injective (hz (MulOpposite.op a)).symm

omit [Algebra R A] in
theorem isCentreChart_op {σ : Aᵐᵒᵖ →+ R} (hσ : ∀ a, σ (MulOpposite.op a) = τ a) :
    IsCentreChart σ (MulOpposite.op e) x ↔ IsCentreChart τ e x := by
  unfold IsCentreChart
  rw [← MulOpposite.op_mul, ← MulOpposite.op_one, hσ, hσ, hσ]

/-! ### Products of strand types -/

/-- **Independent strand types.** The channels of a product are pairs of channels, and dimensions,
multiplicities and traces multiply. Then the product of the charts is a chart. -/
theorem isChart_mul {ι κ : Type*} {s : Finset ι} {s' : Finset κ} {D dinv t : ι → R}
    {D' dinv' t' : κ → R} {N N' x x' : R} (h : IsChart s D dinv t N x)
    (h' : IsChart s' D' dinv' t' N' x') :
    IsChart (s ×ˢ s') (fun i => D i.1 * D' i.2) (fun i => dinv i.1 * dinv' i.2)
      (fun i => t i.1 * t' i.2) (N * N') (x * x') := by
  have h1 : ∑ i ∈ s ×ˢ s', D i.1 * D' i.2 * (t i.1 * t' i.2) =
      (∑ i ∈ s, D i * t i) * ∑ i ∈ s', D' i * t' i := by
    rw [sum_mul_sum, sum_product]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  have h2 : ∑ i ∈ s ×ˢ s', D i.1 * D' i.2 * (t i.1 * t' i.2) ^ 2 * (dinv i.1 * dinv' i.2) =
      (∑ i ∈ s, D i * t i ^ 2 * dinv i) * ∑ i ∈ s', D' i * t' i ^ 2 * dinv' i := by
    rw [sum_mul_sum, sum_product]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  unfold IsChart at *
  rw [h1, h2, mul_pow, ← h, ← h']
  ring

/-- **A sector where one strand type acts by a scalar**, such as quark colour held in the singlet:
one channel, multiplicity one, dimension `δ`, scalar `c`. The chart of the product on that sector
is the chart of the other strand type. -/
theorem isChart_scalar_sector {κ : Type*} {s : Finset κ} {D dinv t : κ → R} {N x c δ : R}
    (hc : IsUnit c) (hδ : IsUnit δ) :
    IsChart s (fun i => δ * D i) dinv (fun i => c * t i) (δ * N) x ↔ IsChart s D dinv t N x := by
  rw [← chart_smul hc (t := t)]
  have h1 : ∑ i ∈ s, δ * D i * (c * t i) = δ * ∑ i ∈ s, D i * (c * t i) := by
    rw [mul_sum]; exact sum_congr rfl fun i _ => by ring
  have h2 : ∑ i ∈ s, δ * D i * (c * t i) ^ 2 * dinv i =
      δ * ∑ i ∈ s, D i * (c * t i) ^ 2 * dinv i := by
    rw [mul_sum]; exact sum_congr rfl fun i _ => by ring
  unfold IsChart
  rw [h1, h2]
  constructor
  · intro h
    refine (hδ.pow 2).mul_left_cancel ?_
    linear_combination h
  · intro h
    linear_combination δ ^ 2 * h

/-- **An idle strand.** If the cost is also summed over the colours of a strand on which the word
does nothing (chart `1`), it is multiplied by the total weight of that strand. -/
theorem cost_spectator (J K : Finset ℕ) (w v : ℕ → R) (f : R → R) (x : ℕ → R) :
    ∑ j ∈ J ×ˢ K, w j.1 * v j.2 * (f (x j.1 * 1) - f 1) =
      (∑ k ∈ K, v k) * strandCost J w f x := by
  rw [sum_product, strandCost, sum_mul_sum, sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by rw [mul_one]; ring

/-- The one-row dimensions of a line are all `1`, so `N` colours have total weight `N`. -/
theorem line_total_weight {q qi : R} (hu : ∀ j, IsUnit (QStep.qIntSym q qi (j + 1))) {S : ℕ → R}
    (hS : IsOneRow q qi 1 S) (N : ℕ) : ∑ j ∈ range N, S j = N := by
  have h : ∀ j, S j = 1 := fun j => by
    induction j with
    | zero => exact hS.1
    | succ j ih =>
      refine (hu j).mul_left_cancel ?_
      rw [hS.2 j, ih, add_comm 1 j]
  simp [h]

/-! ### The slot, cut or full -/

/-- The slot product cut after `k` levels. -/
def slotCut (p y : R) (k : ℕ) : R := ∏ m ∈ range k, (1 + y * p ^ (2 * m + 1))

/-- **What the cut leaves out.** The slot with `k + n` levels is the slot cut at `k` times the slot
with `n` levels at the argument `y p^{2k}`. In the limit of large `n`, `f(y) = f_k(y) + f(y p^{2k})`. -/
theorem slotCut_add (p y : R) (k n : ℕ) :
    slotCut p y (k + n) = slotCut p y k * slotCut p (y * p ^ (2 * k)) n := by
  unfold slotCut
  rw [prod_range_add]
  congr 1
  exact prod_congr rfl fun m _ => by rw [mul_assoc, ← pow_add]; congr 3; ring

/-- The cut slot obeys a shift equation in which the degree appears. -/
theorem slotCut_shift (p y : R) (k : ℕ) :
    slotCut p y k * (1 + y * p ^ (2 * k + 1)) = (1 + y * p) * slotCut p (y * p ^ 2) k := by
  have h1 : slotCut p y (k + 1) = slotCut p y k * (1 + y * p ^ (2 * k + 1)) :=
    prod_range_succ _ _
  rw [← h1, add_comm, slotCut_add]
  simp [slotCut]

/-- **The full slot is fixed by the crossing alone.** The equation `E(y) = (1 + y p) E(y p²)` with
`E(0) = 1`, written on coefficients, has at most one solution, if `1 − p^{2(n+1)}` is a unit for every `n`. This excludes roots of unity.
The degree does not appear. -/
theorem slot_unique {p : R} (hu : ∀ n : ℕ, IsUnit (1 - p ^ (2 * (n + 1)))) {a b : ℕ → R}
    (ha0 : a 0 = 1) (hb0 : b 0 = 1)
    (ha : ∀ n, a (n + 1) = p ^ (2 * (n + 1)) * a (n + 1) + p * (p ^ (2 * n) * a n))
    (hb : ∀ n, b (n + 1) = p ^ (2 * (n + 1)) * b (n + 1) + p * (p ^ (2 * n) * b n)) : a = b := by
  funext n
  induction n with
  | zero => rw [ha0, hb0]
  | succ n ih =>
    refine (hu n).mul_left_cancel ?_
    linear_combination ha n - hb n + p * p ^ (2 * n) * ih

/-! ### Averaged letters on a product -/

/-- **Averaging factor by factor.** The crossing of a product is `c u`, with `c` the scalar of the
held factor and `u` the crossing of the other. The product of the two averages is a multiple of the
average of `u`; the average of the product crossing is `c u + c' u'`, which is not
(`averaged_letter_iff`). -/
theorem average_factorwise (c c' : R) (u u' : A) :
    (c + c') • (u + u') = (c • u + c' • u') + (c • u' + c' • u) := by
  module

end QOU.MTower.StrandBindingCost
