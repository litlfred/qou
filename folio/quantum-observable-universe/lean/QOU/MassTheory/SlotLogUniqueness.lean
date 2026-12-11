import QOU.LiftingDescent.GmLogUniversal

/-!
# QOU.MassTheory.SlotLogUniqueness

**The logarithm in the slot functional is forced** (named choice N17, M5 2026-12-05).

The slot functional is `f(x) = h Σ_m ln(1 + x q^{−(2m+1)})`: the logarithm of the slot product, one
factor `1 + x q^{−(2m+1)}` per slot site. N17 adopts that the slot free energy is additive over the
slot sites. This file shows the logarithm is then not a choice. Put each site's factor as `1 + t`.
Two independent sites multiply their factors, `(1 + s)(1 + t) = 1 + (s + t + st)`, which is the
multiplicative formal group law `Ĝ_m`. A functional `F(t) ∈ R⟦t⟧` that is additive over independent
sites satisfies `F(s + t + st) = F(s) + F(t)` in `R⟦s, t⟧`. Here:

* `primitive_coeff_zero`: such an `F` has `F(0) = 0`.
* `primitive_coeff_rec`: `(b + 1) F_{b+1} + b F_b = 0` for every `b ≥ 1`.
* `primitive_coeff_cleared`: so `(n + 1) F_{n+1} = (−1)ⁿ F_1` for every `n`. Over a ring where the
  integers are units this is `F = F_1 · log(1 + t)`: **every morphism `Ĝ_m → Ĝ_a` is a scalar
  multiple of the logarithm**, and the scalar is the one free datum (`h`, the slot scale).
  Existence is `QOU.FormalGroups.logOnePlus_subst_mulLaw`.

Over any commutative ring, division-free (base-ring rule §7c). The proof reads the coefficient of
`s¹ tᵇ` through the distribution algebra: `⟨δ₁ * δ_b, F⟩ = (b + 1) F_{b+1} + b F_b`
(`deltaOne_conv_delta`).

Human statement: *if a function of the slot factor is additive whenever two independent slots are
combined, then it is a constant times the logarithm of the factor, and it vanishes on an empty slot.*

What is still chosen: that the slot sites are independent (their factors multiply), and that the
mass of a slot depends on the slot only through its factor. The logarithm itself is derived.

-- Ref: [hazewinkel1978] M. Hazewinkel, Formal Groups and Applications, Academic Press (1978),
--   §1.6 (logarithms; a morphism to the additive law is determined by its linear term over a ℚ-algebra).
-/

namespace QOU.MassTheory.SlotLogUniqueness

open MvPowerSeries QOU.FormalGroups

noncomputable section

variable {R : Type*} [CommRing R]

local notation "S" => MvPowerSeries (Fin 2 × Unit) R

theorem split_D (D : Fin 2 × Unit →₀ ℕ) :
    D = Finsupp.single (0, ()) (D (0, ())) + Finsupp.single (1, ()) (D (1, ())) := by
  ext ⟨i, u⟩
  fin_cases i <;> simp

theorem coeff_subst_X (F : PowerSeries R) (k : Fin 2) (D : Fin 2 × Unit →₀ ℕ) :
    coeff D (PowerSeries.subst (X (k, ()) : S) F) =
      if D = Finsupp.single (k, ()) (D (k, ())) then PowerSeries.coeff (D (k, ())) F else 0 := by
  have hs : PowerSeries.HasSubst (X (k, ()) : S) := PowerSeries.HasSubst.X _
  rw [PowerSeries.coeff_subst hs]
  simp only [X_pow_eq, coeff_monomial, smul_eq_mul, mul_ite, mul_one, mul_zero]
  split_ifs with h
  · rw [finsum_eq_single _ (D (k, ()))]
    · rw [if_pos h]
    · intro j hj; rw [if_neg]; intro h'; apply hj
      have := congrArg (fun d => d (k, ())) h'; simpa using this.symm
  · apply finsum_eq_zero_of_forall_eq_zero
    intro j; rw [if_neg]; intro h'; apply h
    rw [h']; simp

/-- The coefficient of `sᵃ tᵇ` in `F(s + t + st)` is `⟨δ_a * δ_b, F⟩`. -/
theorem coeff_subst_mulLaw (F : PowerSeries R) (a b : ℕ) :
    coeff (Finsupp.single (0, ()) a + Finsupp.single (1, ()) b)
        (PowerSeries.subst (xx + yy + xx * yy : S) F) =
      pair (conv (multiplicative (R := R)) (delta a) (delta b)) F := by
  rw [pair_conv, tensor2, pair_tensor, delta, delta, Finsupp.sum_single_index (by simp),
    Finsupp.sum_single_index (by simp), one_mul, one_mul, Finsupp.mapDomain_single,
    Finsupp.mapDomain_single]
  rfl

/-- `F` is additive over independent slots: `F(s + t + st) = F(s) + F(t)`. -/
def IsPrimitive (F : PowerSeries R) : Prop :=
  PowerSeries.subst (xx + yy + xx * yy : S) F =
    PowerSeries.subst (xx : S) F + PowerSeries.subst (yy : S) F

variable (F : PowerSeries R)

/-- An additive functional vanishes on the empty slot: `F(0) = 0`. -/
theorem primitive_coeff_zero (hF : IsPrimitive F) : PowerSeries.coeff 0 F = 0 := by
  have h := congrArg (fun G : S => coeff
    (Finsupp.single (0, ()) 0 + Finsupp.single (1, ()) 0 : Fin 2 × Unit →₀ ℕ) G) hF
  simp only at h
  rw [coeff_subst_mulLaw, map_add, coeff_subst_X, coeff_subst_X] at h
  rw [show (delta 0 : Dist R Unit) = one by simp [delta, one], one_conv,
    show (one : Dist R Unit) = delta 0 by simp [delta, one], pair_delta] at h
  simp at h
  rw [PowerSeries.coeff_zero_eq_constantCoeff_apply]
  exact h

/-- **Recursion**: `(b + 1) F_{b+1} + b F_b = 0` for `b ≥ 1` (coefficient of `s tᵇ`). -/
theorem primitive_coeff_rec (hF : IsPrimitive F) (b : ℕ) (hb : b ≠ 0) :
    ((b + 1 : ℕ) : R) * PowerSeries.coeff (b + 1) F + (b : R) * PowerSeries.coeff b F = 0 := by
  have h := congrArg (fun G : S => coeff
    (Finsupp.single (0, ()) 1 + Finsupp.single (1, ()) b : Fin 2 × Unit →₀ ℕ) G) hF
  simp only at h
  rw [coeff_subst_mulLaw, map_add, coeff_subst_X, coeff_subst_X] at h
  rw [show (delta 1 : Dist R Unit) = deltaOne by rfl, deltaOne_conv_delta, pair_add, pair_smul,
    pair_smul, pair_delta, pair_delta] at h
  rw [if_neg, if_neg, add_zero] at h
  · exact h
  · intro h'; have := congrArg (fun d => d (0, ())) h'; simp at this
  · intro h'; have := congrArg (fun d => d (1, ())) h'; simp [hb] at this

/-- **Closed form, cleared**: `(n + 1) F_{n+1} = (−1)ⁿ F_1`. With `n + 1` a unit this is
`F_{n+1} = F_1 · (−1)ⁿ/(n + 1)`, the coefficients of `F_1 · log(1 + t)`. -/
theorem primitive_coeff_cleared (hF : IsPrimitive F) (n : ℕ) :
    ((n + 1 : ℕ) : R) * PowerSeries.coeff (n + 1) F = (-1) ^ n * PowerSeries.coeff 1 F := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hr := primitive_coeff_rec F hF (n + 1) (Nat.succ_ne_zero n)
    rw [pow_succ]
    linear_combination hr - ih

end

end QOU.MassTheory.SlotLogUniqueness
