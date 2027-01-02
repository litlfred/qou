import HeckeTemperleyLieb.JonesClosedBraidDerivative
import HeckeTemperleyLieb.SeifertDeterminant
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Algebra.Polynomial.Laurent

/-!
# The Conway polynomial to first order, and the reduced Alexander polynomial of a link with two components

`D` is the Conway-normalised Alexander polynomial of closed braids, at `t = s²` and `z = s - s⁻¹`.

* `linking_even`: the signed number of crossings between different components is even. Half of it is the total linking number `lk`.
* `IsConway.first_order`: modulo `z²`, the value `D(c)` is `1` for a knot, `lk(c) z` for a link with two components, and
  `0` for a link with
  three or more components.
* `threading_link_alexander_every_item`: for a link with two components `D = z D'` with exactly one `D'`, and `D'(1) = lk`. For the torus
  link `T(2, 2m)` this is `D' = [m]_t`.

*Proof.* The function on the right side of the second item has the skein relation modulo `z²`. Reversal of a crossing
changes `lk` by one if
the two strands lie in different components and by zero otherwise, and the smoothing joins two components in the first case and splits one
in the second case. A function with the skein relation is determined by its values on trivial links. ∎

-- Ref: [lickorish1997] Ch. 8.
-/

set_option autoImplicit false

namespace QOU.LinkCarrier

open LaurentPolynomial

theorem linking_unknot' : linking QOU.LinkCarrier.unknot = 0 := linking_unknot

theorem components_unknot : components QOU.LinkCarrier.unknot = 1 := by
  have h1 := components_pos QOU.LinkCarrier.unknot
  have h2 : components QOU.LinkCarrier.unknot ≤ Fintype.card (Fin 1) := Equiv.Perm.cycleCount_le _
  simp only [Fintype.card_fin] at h2
  omega

theorem Increasing.linking {m k : ℕ} {w : Braid m} (h : Increasing m k w) : linking (close ⟨m, w⟩) = 0 := by
  induction h with
  | one => exact linking_unknot
  | stab _ ih => rw [linking_stab, ih]
  | @top m k w _ ih =>
    rw [show close ⟨m + 1, QOU.LinkCarrier.stab m w * σlast m⟩ = close ⟨m, w⟩ from Quot.sound (MarkovStep.stabPos m w), ih]

/-- **The signed number of crossings between different components is even.** -/
theorem linking_even (c : BraidClosure) : ∃ l : ℤ, linking c = 2 * l := by
  induction c using Quot.ind with
  | mk p =>
    obtain ⟨m, b⟩ := p
    have h : ((linking (close ⟨m, b⟩) : ℤ) : ZMod 2) = 0 := by
      refine BraidSkein.eq_zero_of_increasing (s := (1 : (ZMod 2)ˣ)) (g := fun b => ((linking (close ⟨m, b⟩) : ℤ) : ZMod 2)) ?_ ?_ ?_ b
      · intro β γ i
        have h := linking_cross β γ i
        beta_reduce
        rw [inv_one, Units.val_one, sub_self, zero_mul, ← Int.cast_sub, h]
        split_ifs
        · rfl
        · decide
      · intro i _ y
        simp only [close_mul_comm _ y]
      · intro k w hw
        beta_reduce
        rw [hw.linking, Int.cast_zero]
    obtain ⟨l, hl⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).1 h
    exact ⟨l, by exact_mod_cast hl⟩

/-- The total linking number of a closed braid: half of the signed number of crossings between different components. -/
noncomputable def totalLk (c : BraidClosure) : ℤ := linking c / 2

theorem linking_eq (c : BraidClosure) : linking c = 2 * totalLk c := by
  obtain ⟨l, hl⟩ := linking_even c
  rw [totalLk, hl]; omega

section

variable {R : Type*} [CommRing R]

/-- The first two terms of the Conway polynomial. -/
noncomputable def lowTerms (z : R) (c : BraidClosure) : R :=
    if components c = 1 then 1 else if components c = 2 then (totalLk c : R) * z else 0

/-- The first two terms satisfy the skein relation if `z² = 0`. -/
theorem isConway_lowTerms (s : Rˣ) (hz : ((s : R) - ↑s⁻¹) * ((s : R) - ↑s⁻¹) = 0) : IsConway s (lowTerms ((s : R) - ↑s⁻¹)) where
  skein m β γ i := by
    set z : R := (s : R) - ↑s⁻¹
    have h1 := components_cross_inv β γ i
    have h2 := components_smooth β γ i
    have h3 := linking_cross β γ i
    rw [linking_eq, linking_eq] at h3
    have p0 := components_pos (close ⟨m, β * γ⟩)
    have p1 := components_pos (close ⟨m, β * σ i * γ⟩)
    simp only [lowTerms, h1]
    set c := components (close ⟨m, β * σ i * γ⟩)
    set c0 := components (close ⟨m, β * γ⟩)
    by_cases hs : SameComponent i (γ * β)
    · rw [if_pos hs] at h2 h3
      have h4 : totalLk (close ⟨m, β * σ i * γ⟩) = totalLk (close ⟨m, β * (σ i)⁻¹ * γ⟩) := by omega
      rw [h4, sub_self, h2]
      split_ifs <;> first | omega | (linear_combination -(totalLk (close ⟨m, β * γ⟩) : R) * hz) | simp
    · rw [if_neg hs] at h2 h3
      have h4 : totalLk (close ⟨m, β * σ i * γ⟩) = totalLk (close ⟨m, β * (σ i)⁻¹ * γ⟩) + 1 := by omega
      rw [h4, ← h2]
      split_ifs <;> first | omega | (push_cast; ring1) | (linear_combination -(totalLk (close ⟨m, β * γ⟩) : R) * hz)
  unknot := by rw [lowTerms, if_pos components_unknot]
  stab m b := by
    have p0 := components_pos (close ⟨m, b⟩)
    rw [lowTerms, components_stab, if_neg (by omega)]
    split_ifs with h
    · have h1 : components (close ⟨m, b⟩) = 1 := by omega
      have h2 := linking_eq (close ⟨m + 1, QOU.LinkCarrier.stab m b⟩)
      rw [linking_stab, linking_eq_zero h1] at h2
      rw [show totalLk (close ⟨m + 1, QOU.LinkCarrier.stab m b⟩) = 0 by omega, Int.cast_zero, zero_mul]
    · rfl

/-- **The Conway polynomial to first order**: `D(c)` is `1`, `lk(c) z` or `0` modulo `z²`, for one, two or more components. -/
theorem IsConway.first_order {s : Rˣ} {D : BraidClosure → R} (hD : IsConway s D) (c : BraidClosure) :
    ((s : R) - ↑s⁻¹) ^ 2 ∣ D c - lowTerms ((s : R) - ↑s⁻¹) c := by
  set z : R := (s : R) - ↑s⁻¹ with hz
  let φ := Ideal.Quotient.mk (Ideal.span {z ^ 2})
  have h1 := hD.map φ
  have e : ((Units.map φ.toMonoidHom s : (R ⧸ Ideal.span {z ^ 2})ˣ) : R ⧸ Ideal.span {z ^ 2}) - ↑(Units.map φ.toMonoidHom s)⁻¹ = φ z := by
    rw [← _root_.map_inv]; exact (map_sub φ _ _).symm
  have h2 := isConway_lowTerms (Units.map φ.toMonoidHom s) (by
    rw [e, ← _root_.map_mul, ← pow_two]
    exact Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.mem_span_singleton_self _))
  have h3 := congrFun (h1.unique h2) c
  rw [e] at h3
  have h4 : φ (lowTerms z c) = lowTerms (φ z) c := by
    simp only [lowTerms]; split_ifs <;> simp
  rw [← h4] at h3
  exact Ideal.mem_span_singleton.1 (Ideal.Quotient.eq.1 h3)

/-! ### The torus links `T(2, N)` -/

/-- The braid `σᴺ` on two strands. -/
def twoBraid (N : ℕ) : Braid 1 := σ 0 ^ N

/-- `[m]_t = t^{m-1} + t^{m-3} + ⋯ + t^{1-m}` for a unit `t`. -/
def qnum (t : Rˣ) (m : ℕ) : R := ∑ i ∈ Finset.range m, ((t ^ ((m : ℤ) - 1 - 2 * i) : Rˣ) : R)

theorem qnum_succ_succ (t : Rˣ)
    (m : ℕ) : qnum t (m + 2) = ((t ^ ((m : ℤ) + 1) : Rˣ) : R) + ((t ^ (-(m : ℤ) - 1) : Rˣ) : R) + qnum t m := by
  rw [qnum, Finset.sum_range_succ, Finset.sum_range_succ', qnum]
  have e : ∀ i : ℕ, (((m + 2 : ℕ) : ℤ) - 1 - 2 * ((i + 1 : ℕ) : ℤ)) = (m : ℤ) - 1 - 2 * i := fun i => by push_cast; ring
  rw [Finset.sum_congr rfl fun i _ => by rw [e i]]
  have e1 : (((m + 2 : ℕ) : ℤ) - 1 - 2 * ((0 : ℕ) : ℤ)) = (m : ℤ) + 1 := by push_cast; ring
  have e2 : (((m + 2 : ℕ) : ℤ) - 1 - 2 * ((m + 1 : ℕ) : ℤ)) = -(m : ℤ) - 1 := by push_cast; ring
  rw [e1, e2]; ring

theorem qnum_mul (t : Rˣ) (m : ℕ) : ((t : R) - ↑t⁻¹) * qnum t m = ((t ^ (m : ℤ) : Rˣ) : R) - ((t ^ (-(m : ℤ)) : Rˣ) : R) := by
  induction m using Nat.twoStepInduction with
  | zero => simp [qnum]
  | one => simp [qnum]
  | more m ih _ =>
    rw [qnum_succ_succ, mul_add, ih]
    have h : ∀ k : ℤ, (t : R) * ((t ^ k : Rˣ) : R) = ((t ^ (k + 1) : Rˣ) : R) := fun k => by
      rw [← Units.val_mul, ← zpow_one_add, add_comm]
    have h' : ∀ k : ℤ, ((t⁻¹ : Rˣ) : R) * ((t ^ k : Rˣ) : R) = ((t ^ (k - 1) : Rˣ) : R) := fun k => by
      rw [← Units.val_mul, ← zpow_neg_one, ← zpow_add]; congr 2; ring
    have k1 := h ((m : ℤ) + 1)
    have k2 := h (-(m : ℤ) - 1)
    have k3 := h' ((m : ℤ) + 1)
    have k4 := h' (-(m : ℤ) - 1)
    rw [show (m : ℤ) + 1 + 1 = ((m + 2 : ℕ) : ℤ) by push_cast; ring] at k1
    rw [show -(m : ℤ) - 1 + 1 = -(m : ℤ) by ring] at k2
    rw [show (m : ℤ) + 1 - 1 = (m : ℤ) by ring] at k3
    rw [show -(m : ℤ) - 1 - 1 = -((m + 2 : ℕ) : ℤ) by push_cast; ring] at k4
    linear_combination k1 + k2 - k3 - k4

theorem qnum_rec (t : Rˣ) (m : ℕ) : qnum t (m + 2) = ((t : R) + ↑t⁻¹) * qnum t (m + 1) - qnum t m := by
  have h : ∀ k : ℤ, (t : R) * ((t ^ k : Rˣ) : R) = ((t ^ (k + 1) : Rˣ) : R) := fun k => by
    rw [← Units.val_mul, ← zpow_one_add, add_comm]
  have h' : ∀ k : ℤ, ((t⁻¹ : Rˣ) : R) * ((t ^ k : Rˣ) : R) = ((t ^ (k - 1) : Rˣ) : R) := fun k => by
    rw [← Units.val_mul, ← zpow_neg_one, ← zpow_add]; congr 2; ring
  induction m using Nat.twoStepInduction with
  | zero => rw [qnum_succ_succ t 0]; simp [qnum]
  | one =>
    have a := h 1
    have d := h' (-1)
    norm_num at a d
    simp only [qnum, Finset.sum_range_succ, Finset.range_one, Finset.sum_singleton]
    norm_num
    linear_combination -a - d - 2 * t.mul_inv
  | more m ih _ =>
    have e1 := qnum_succ_succ t (m + 2)
    have e2 := qnum_succ_succ t (m + 1)
    have e3 := qnum_succ_succ t m
    have k1 := h ((m : ℤ) + 2)
    have k2 := h (-(m : ℤ) - 2)
    have k3 := h' ((m : ℤ) + 2)
    have k4 := h' (-(m : ℤ) - 2)
    rw [show m + 1 + 2 = m + 2 + 1 by ring] at e2
    rw [show ((m + 2 : ℕ) : ℤ) + 1 = (m : ℤ) + 2 + 1 by push_cast; ring,
      show -((m + 2 : ℕ) : ℤ) - 1 = -(m : ℤ) - 2 - 1 by push_cast; ring] at e1
    rw [show ((m + 1 : ℕ) : ℤ) + 1 = (m : ℤ) + 2 by push_cast; ring,
      show -((m + 1 : ℕ) : ℤ) - 1 = -(m : ℤ) - 2 by push_cast; ring] at e2
    rw [show (m : ℤ) + 1 = (m : ℤ) + 2 - 1 by ring, show -(m : ℤ) - 1 = -(m : ℤ) - 2 + 1 by ring] at e3
    linear_combination e1 - ((t : R) + ↑t⁻¹) * e2 + e3 + ih - k1 - k2 - k3 - k4

theorem twoBraid_add_two (N : ℕ) : twoBraid (N + 2) = twoBraid (N + 1) * σ 0 * 1 ∧ twoBraid N = twoBraid (N + 1) * (σ 0)⁻¹ * 1 := by
  constructor
  · rw [mul_one, twoBraid, twoBraid, ← pow_succ]
  · rw [mul_one, twoBraid, twoBraid, pow_succ, mul_inv_cancel_right]

theorem close_twoBraid_zero : close ⟨1, twoBraid 0⟩ = close ⟨0 + 1, QOU.LinkCarrier.stab 0 1⟩ := by
  rw [_root_.map_one]; rfl

theorem close_twoBraid_one : close ⟨1, twoBraid 1⟩ = QOU.LinkCarrier.unknot := by
  have h := Quot.sound (r := MarkovStep) (MarkovStep.stabPos 0 1)
  rw [_root_.map_one, one_mul] at h
  exact h

/-- The closure of `σᴺ` has two components for even `N` and one for odd `N`. -/
theorem components_twoBraid (m : ℕ) : components (close ⟨1, twoBraid (2 * m)⟩) = 2 ∧ components (close ⟨1,
    twoBraid (2 * m + 1)⟩) = 1 := by
  have step : ∀ N, components (close ⟨1, twoBraid (N + 2)⟩) = components (close ⟨1, twoBraid N⟩) := fun N => by
    rw [(twoBraid_add_two N).1]
    conv_rhs => rw [(twoBraid_add_two N).2]
    exact (components_cross_inv _ _ _).symm
  induction m with
  | zero =>
    refine ⟨?_, ?_⟩
    · change components (close ⟨1, twoBraid 0⟩) = 2
      rw [close_twoBraid_zero, components_stab]
      exact congrArg (· + 1) components_unknot
    · change components (close ⟨1, twoBraid 1⟩) = 1
      rw [close_twoBraid_one, components_unknot]
  | succ m ih => exact ⟨(step _).trans ih.1, (step _).trans ih.2⟩

/-- **The two components of `T(2, 2m)` have linking number `m`.** -/
theorem totalLk_twoBraid (m : ℕ) : totalLk (close ⟨1, twoBraid (2 * m)⟩) = m := by
  induction m with
  | zero =>
    change totalLk (close ⟨1, twoBraid 0⟩) = 0
    rw [close_twoBraid_zero, totalLk, linking_stab]
    exact congrArg (· / 2) linking_unknot
  | succ m ih =>
    have h1 := linking_cross (twoBraid (2 * m + 1)) 1 (0 : Fin 1)
    have h2 := components_smooth (twoBraid (2 * m + 1)) 1 (0 : Fin 1)
    rw [← (twoBraid_add_two (2 * m)).1, ← (twoBraid_add_two (2 * m)).2, linking_eq, linking_eq, ih] at h1
    rw [← (twoBraid_add_two (2 * m)).1, mul_one, (components_twoBraid m).2] at h2
    have h3 : components (close ⟨1, twoBraid (2 * m + 2)⟩) = 2 := (components_twoBraid (m + 1)).1
    rw [h3] at h2
    split_ifs at h1 h2 with h
    · omega
    · rw [show 2 * (m + 1) = 2 * m + 2 by ring]; push_cast; omega

/-- **The Conway polynomial of `T(2, 2m)`** is `z [m]_t` with `t = s²`. -/
theorem IsConway.twoBraid {s : Rˣ} {D : BraidClosure → R} (hD : IsConway s D) (m : ℕ) :
    D (close ⟨1, twoBraid (2 * m)⟩) = ((s : R) - ↑s⁻¹) * qnum (s ^ 2) m := by
  have step : ∀ N, D (close ⟨1, LinkCarrier.twoBraid (N + 2)⟩) = D (close ⟨1, LinkCarrier.twoBraid N⟩) +
      ((s : R) - ↑s⁻¹) * D (close ⟨1, LinkCarrier.twoBraid (N + 1)⟩) := fun N => by
    have h := hD.skein 1 (LinkCarrier.twoBraid (N + 1)) 1 0
    rw [← (twoBraid_add_two N).1, ← (twoBraid_add_two N).2, mul_one] at h
    linear_combination h
  have d0 : D (close ⟨1, LinkCarrier.twoBraid 0⟩) = 0 := by rw [close_twoBraid_zero]; exact hD.stab 0 1
  have d1 : D (close ⟨1, LinkCarrier.twoBraid 1⟩) = 1 := by rw [close_twoBraid_one]; exact hD.unknot
  have e : ((s ^ 2 : Rˣ) : R) + ↑(s ^ 2)⁻¹ = ((s : R) - ↑s⁻¹) ^ 2 + 2 := by
    have h : (s : R) * ↑s⁻¹ = 1 := s.mul_inv
    rw [← inv_pow, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
    linear_combination 2 * h
  induction m using Nat.twoStepInduction with
  | zero => simpa [qnum] using d0
  | one =>
    have h := step 0
    rw [zero_add, d0, d1] at h
    simpa [qnum] using h
  | more m h0 h1 =>
    have a := step (2 * m)
    have b := step (2 * m + 1)
    have c := step (2 * m + 2)
    rw [show 2 * (m + 2) = 2 * m + 2 + 2 by ring, qnum_rec, e]
    rw [show 2 * (m + 1) = 2 * m + 2 by ring] at h1
    linear_combination c + ((s : R) - ↑s⁻¹) * b - a + (((s : R) - ↑s⁻¹) ^ 2 + 2) * h1 - h0

end

/-- The value of a Laurent polynomial in `t^{1/2}` at `t^{1/2} = 1`. -/
noncomputable def atOne : ℤ[T;T⁻¹] →+* ℤ := LaurentPolynomial.eval₂ (RingHom.id ℤ) 1

theorem atOne_sqrtT : atOne (sqrtT : ℤ[T;T⁻¹]) = 1 ∧ atOne ((sqrtT⁻¹ : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = 1 := by
  constructor
  · change LaurentPolynomial.eval₂ (RingHom.id ℤ) 1 (T 1) = 1; simp
  · change LaurentPolynomial.eval₂ (RingHom.id ℤ) 1 (T (-1)) = 1; simp

theorem atOne_zpow (k : ℤ) : atOne ((sqrtT ^ k : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = 1 := by
  have h : Units.map atOne.toMonoidHom sqrtT = 1 := Units.ext atOne_sqrtT.1
  have h2 := congrArg (Units.val (α := ℤ)) (map_zpow (Units.map atOne.toMonoidHom) sqrtT k)
  rw [h, one_zpow] at h2
  exact h2

theorem atOne_qnum (m : ℕ) : atOne (qnum (sqrtT ^ 2) m) = m := by
  rw [qnum, map_sum, Finset.sum_congr rfl fun i _ => by rw [← zpow_natCast, ← zpow_mul, atOne_zpow]]
  simp

/-- **The Alexander polynomial of the threading link `T(2, 2m)`, every item.** Here `s = t^{1/2}`. -/
theorem threading_link_alexander_every_item :
    -- there is exactly one Conway-normalised Alexander polynomial of closed braids, for every commutative ring and every unit `s`
    (∀ (R : Type*) [CommRing R] (s : Rˣ), ∃! D : BraidClosure → R, IsConway s D) ∧
    (∀ (R : Type*) [CommRing R] (s : Rˣ) (D : BraidClosure → R), IsConway s D →
      -- `T(2, 2m)` is the closure of `σ²ᵐ`; its polynomial is `(s - s⁻¹) [m]_t` with `(t - t⁻¹) [m]_t = tᵐ - t⁻ᵐ` and `t = s²`
      (∀ m : ℕ, components (close ⟨1, twoBraid (2 * m)⟩) = 2 ∧ totalLk (close ⟨1, twoBraid (2 * m)⟩) = m ∧
        D (close ⟨1, twoBraid (2 * m)⟩) = ((s : R) - ↑s⁻¹) * qnum (s ^ 2) m ∧
        (((s ^ 2 : Rˣ) : R) - ↑(s ^ 2)⁻¹) * qnum (s ^ 2) m = (((s ^ 2) ^ (m : ℤ) : Rˣ) : R) - (((s ^ 2) ^ (-(m : ℤ)) : Rˣ) : R) ∧
        -- it is `(1 - t)(1 + t² + ⋯ + t²ᵐ⁻²)` times `-t^{1/2 - m}`
        D (close ⟨1, twoBraid (2 * m)⟩) =
          (1 - (s : R) ^ 2) * (∑ i ∈ Finset.range m, ((s : R) ^ 2) ^ (2 * i)) * -((s ^ (1 - 2 * (m : ℤ)) : Rˣ) : R)) ∧
      -- for every closed braid: `1`, `lk (s - s⁻¹)` or `0` modulo `(s - s⁻¹)²`, for one, two or more components
      ∀ c, ((s : R) - ↑s⁻¹) ^ 2 ∣ D c -
        if components c = 1 then 1 else if components c = 2 then (totalLk c : R) * ((s : R) - ↑s⁻¹) else 0) ∧
    -- the four values in the table
    (∀ (R : Type*) [CommRing R] (t : Rˣ), qnum t 1 = (1 : R) ∧ qnum t 2 = (t : R) + ((t ^ (-1 : ℤ) : Rˣ) : R) ∧
      qnum t 3 = ((t ^ (2 : ℤ) : Rˣ) : R) + 1 + ((t ^ (-2 : ℤ) : Rˣ) : R) ∧
      qnum t 4 = ((t ^ (3 : ℤ) : Rˣ) : R) + (t : R) + ((t ^ (-1 : ℤ) : Rˣ) : R) + ((t ^ (-3 : ℤ) : Rˣ) : R)) ∧
    -- THE ALEXANDER POLYNOMIAL in `ℤ[t^{1/2}, t^{-1/2}]`, and its values at `t = 1`
    ∀ D : BraidClosure → ℤ[T;T⁻¹], IsConway sqrtT D →
      (∀ c, components c = 1 → atOne (D c) = 1) ∧ (∀ c, components c ≠ 1 → atOne (D c) = 0) ∧
      -- the reduced polynomial of a link with two components has the value `lk` at `t = 1`
      (∀ c, components c = 2 → ∃ D' : ℤ[T;T⁻¹], D c = ((sqrtT : ℤ[T;T⁻¹]) - ↑sqrtT⁻¹) * D' ∧ atOne D' = totalLk c ∧
        ∀ D'', D c = ((sqrtT : ℤ[T;T⁻¹]) - ↑sqrtT⁻¹) * D'' → D'' = D') ∧
      ∀ m : ℕ, atOne (qnum (sqrtT ^ 2) m) = m := by
  have z1 : atOne ((sqrtT : ℤ[T;T⁻¹]) - ↑sqrtT⁻¹) = 0 := by rw [map_sub, atOne_sqrtT.1, atOne_sqrtT.2, sub_self]
  have key : ∀ (D : BraidClosure → ℤ[T;T⁻¹]), IsConway sqrtT D → ∀ c, atOne (D c) = if components c = 1 then 1 else 0 := fun D hD c => by
    obtain ⟨y, hy⟩ := hD.first_order c
    have h := congrArg atOne hy
    rw [_root_.map_mul, map_pow, z1, zero_pow two_ne_zero, zero_mul, map_sub, sub_eq_zero] at h
    rw [h, lowTerms]
    split_ifs
    · exact map_one _
    · rw [_root_.map_mul, z1, mul_zero]
    · exact map_zero _
  refine ⟨fun R _ s => existsUnique_isConway s, fun R _ s D hD => ⟨fun m => ⟨(components_twoBraid m).1, totalLk_twoBraid m, hD.twoBraid m,
    qnum_mul _ m, ?_⟩, hD.first_order⟩, fun R _ t => ⟨by simp [qnum], ?_, ?_, ?_⟩, fun D hD => ⟨fun c hc => by rw [key D hD, if_pos hc],
    fun c hc => by rw [key D hD, if_neg hc], fun c hc => ?_, atOne_qnum⟩⟩
  · rw [hD.twoBraid m, qnum, mul_neg, mul_assoc, Finset.sum_mul, ← mul_neg, ← Finset.sum_neg_distrib, Finset.mul_sum, Finset.mul_sum,
      ← Finset.sum_range_reflect]
    refine Finset.sum_congr rfl fun i hi => ?_
    have hi' : i < m := Finset.mem_range.1 hi
    have e : ∀ a b : ℤ, ((s ^ a : Rˣ) : R) * ((s ^ b : Rˣ) : R) = ((s ^ (a + b) : Rˣ) : R) := fun a b => by
      rw [← Units.val_mul, ← zpow_add]
    have a1 : ((s ^ 2) ^ ((m : ℤ) - 1 - 2 * ((m - 1 - i : ℕ) : ℤ)) : Rˣ) = s ^ (4 * (i : ℤ) + 2 - 2 * m) := by
      rw [← zpow_natCast, ← zpow_mul]; congr 1; push_cast [Nat.sub_sub, Nat.cast_sub (show 1 + i ≤ m by omega)]; ring
    have a2 : ((s : R) ^ 2) ^ (2 * i) = ((s ^ (4 * (i : ℤ)) : Rˣ) : R) := by
      rw [← pow_mul, ← Units.val_pow_eq_pow_val, ← zpow_natCast]; congr 2; push_cast; ring
    have b1 := e 1 (4 * (i : ℤ) + 2 - 2 * m)
    have b2 := e (-1) (4 * (i : ℤ) + 2 - 2 * m)
    have b3 := e (4 * (i : ℤ)) (1 - 2 * m)
    have b4 := e 2 (4 * (i : ℤ) + (1 - 2 * m))
    rw [zpow_one] at b1
    rw [zpow_neg_one] at b2
    have b5 : ((s ^ (2 : ℤ) : Rˣ) : R) = (s : R) ^ 2 := by rw [← Units.val_pow_eq_pow_val]; rfl
    rw [show (1 : ℤ) + (4 * (i : ℤ) + 2 - 2 * m) = 2 + (4 * (i : ℤ) + (1 - 2 * m)) by ring] at b1
    rw [show (-1 : ℤ) + (4 * (i : ℤ) + 2 - 2 * m) = 4 * (i : ℤ) + (1 - 2 * m) by ring] at b2
    rw [b5] at b4
    rw [a1, a2]
    linear_combination b1 - b2 + (1 - (s : R) ^ 2) * b3 - b4
  · simp [qnum, Finset.sum_range_succ]
  · simp [qnum, Finset.sum_range_succ]
  · simp [qnum, Finset.sum_range_succ]
  · obtain ⟨y, hy⟩ := hD.first_order c
    set z : ℤ[T;T⁻¹] := (sqrtT : ℤ[T;T⁻¹]) - ↑sqrtT⁻¹
    rw [lowTerms, if_neg (by omega), if_pos hc] at hy
    have h1 : D c = z * ((totalLk c : ℤ[T;T⁻¹]) + z * y) := by linear_combination hy
    refine ⟨_, h1, ?_, fun D'' h => ?_⟩
    · rw [map_add, _root_.map_mul, z1, zero_mul, add_zero, map_intCast]; rfl
    · exact (mul_cancel_left_mem_nonZeroDivisors sqrtT_sub_inv_mem).1 (h.symm.trans h1)

end QOU.LinkCarrier
