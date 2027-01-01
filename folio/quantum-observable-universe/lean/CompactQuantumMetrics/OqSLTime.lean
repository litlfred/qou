import CompactQuantumMetrics.OqSLTwist
import CompactQuantumMetrics.UniverseModels
import MathlibExt.DualQuasiBialgebra.BalancingAntipode

/-!
# The time of the comodules of quantum `SU(k)`

`q` and `r` are units of a commutative ring with `r ^ k * q = 1`. The twist of `OqSLTwist` is the time operator: it is
natural, invertible and obeys the rule `T_{X ⊗ Y} = M_{X,Y} (T_X ⊗ T_Y)`, which are the fields of `BalancedCategory`.

* `slBalancing_antipode`: the functional of the twist is invariant under the antipode, for every `k`.
* `sl_time_moves`: time can be moved across every pairing of comodules, `e(T x, y) = e(x, T y)`.
* `sl_dualsKeepTime`: an antiparticle keeps the time of its particle, `T_{X^∨} = (T_X)^∨`.

No condition on `q` and `r` is added to `r ^ k * q = 1`.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra MathlibExt MathlibExt.CriticalPoint Module KoszulPair

namespace QOU.AlgebraicSubstrate.OqMat

open DualQuasiBialgebra.CharacterBalancing

universe u
variable {R : Type u} [CommRing R] (q r : Rˣ) {n : ℕ}

/-- `∑_{p<a≤p+m} q^(2a) (q - q⁻¹) = q^(2(p+m)+1) - q^(2p+1)`. -/
theorem sum_turn_above (p m : ℕ) : ∑ a ∈ Finset.range (p + m + 1), (if p < a then (q : R) ^ (2 * a) * ((q : R) - (q⁻¹ : Rˣ)) else 0) =
    (q : R) ^ (2 * (p + m) + 1) - (q : R) ^ (2 * p + 1) := by
  have h : (q : R) * (q⁻¹ : Rˣ) = 1 := Units.mul_inv q
  induction m with
  | zero =>
    rw [add_zero, sub_self]
    refine Finset.sum_eq_zero fun a ha => ite_eq_right ?_
    have := Finset.mem_range.1 ha
    omega
  | succ m ih =>
    rw [← add_assoc, Finset.sum_range_succ, ih, ite_eq_left (by omega)]
    linear_combination (-(q : R) ^ (2 * (p + m) + 1)) * h

variable (hr : (r : R) ^ n * q = 1)

/-- Drinfeld's functional on the generators of the dual. -/
theorem ups_antipode_slx (i j : Fin n) :
    ups (crossUnit q r hr) (fun a b => HopfAlgebra.antipode R (slx R q n b a)) i j =
      if i = j then (r * (q : R) ^ (2 * (n - 1 - i) + 1) : R) else 0 := by
  have h : ∀ a : Fin n, form (crossUnit q r hr) (HopfAlgebra.antipode R (HopfAlgebra.antipode R
      (HopfAlgebra.antipode R (slx R q n a i)))) (HopfAlgebra.antipode R (slx R q n j a)) =
        (q : R) ^ (2 * (a : ℕ)) * ((q⁻¹ : Rˣ) : R) ^ (2 * (i : ℕ)) * crossing q r i a j a := fun a => by
    refine (r_antipode_antipode (crossUnit q r hr) (crossUnit_left q r hr) (fun a b c => crossForm_right q r hr a b c)
      (isAntipode_sl q) (isCorep_antipode₂ (isAntipode_sl q) (corep_slx q)) (corep_slx q) a i j a).trans ?_
    rw [antipode_sq_slx, map_smul, LinearMap.smul_apply, smul_eq_mul, ← inv_pow, Units.val_mul,
      Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
    exact congrArg _ (crossForm_slx q r hr _ _ _ _)
  have hP : (q : R) ^ (2 * (i : ℕ)) * ((q⁻¹ : Rˣ) : R) ^ (2 * (i : ℕ)) = 1 := by
    rw [← mul_pow, Units.mul_inv, one_pow]
  simp only [ups, h, crossing]
  by_cases hij : i = j
  · subst hij
    have h1 : ∀ a : Fin n, (q : R) ^ (2 * (a : ℕ)) * ((q⁻¹ : Rˣ) : R) ^ (2 * (i : ℕ)) *
        ((if i = a ∧ a = i then (if i = a then (r * q : R) else r) else 0) +
          if i = i ∧ True ∧ i < a then (r * (q - (q⁻¹ : Rˣ)) : R) else 0) =
        (if i = a then (r * q : R) else 0) + ((q⁻¹ : Rˣ) : R) ^ (2 * (i : ℕ)) * r *
          if (i : ℕ) < a then (q : R) ^ (2 * (a : ℕ)) * (q - (q⁻¹ : Rˣ)) else 0 := fun a => by
      by_cases ha : i = a
      · subst ha; simp [hP]
      · by_cases hl : i < a
        · simp [ha, hl]; ring
        · simp [ha, hl]
    have hn : n = i + (n - 1 - i) + 1 := by have := i.2; omega
    have h2 : ∑ a : Fin n, (if (i : ℕ) < a then (q : R) ^ (2 * (a : ℕ)) * ((q : R) - (q⁻¹ : Rˣ)) else 0) =
        (q : R) ^ (2 * (i + (n - 1 - i)) + 1) - (q : R) ^ (2 * (i : ℕ) + 1) := by
      rw [Fin.sum_univ_eq_sum_range (fun a => if (i : ℕ) < a then (q : R) ^ (2 * a) * ((q : R) - (q⁻¹ : Rˣ)) else 0),
        ← sum_turn_above, ← hn]
    rw [Finset.sum_congr rfl fun a _ => h1 a, Finset.sum_add_distrib, Finset.sum_ite_eq, ← Finset.mul_sum, h2,
      ite_eq_left (Finset.mem_univ i), ite_eq_left rfl]
    linear_combination (r * (q : R) ^ (2 * (n - 1 - i) + 1) - r * q) * hP
  · rw [ite_eq_right hij]
    refine Finset.sum_eq_zero fun a _ => ?_
    rw [ite_eq_right (fun h => hij (h.2.symm.trans h.1.symm)), ite_eq_right (fun h => hij h.1.symm), add_zero, mul_zero]

theorem weightHom_antipode_sq (i j : Fin n) :
    weightHom q n (HopfAlgebra.antipode R (HopfAlgebra.antipode R (slx R q n j i))) =
      if i = j then (weight q n i : R) else 0 := by
  rw [antipode_sq_slx, map_smul, weightHom_slx]
  by_cases h : i = j
  · subst h
    rw [ite_eq_left rfl, mul_inv_cancel, Units.val_one, one_smul]
  · rw [ite_eq_right h, ite_eq_right (Ne.symm h), smul_zero]

/-- The functional of the twist on the generators of the dual is the same number `r q^n`. -/
theorem slBalancing_antipode_slx (i j : Fin n) :
    (slBalancing q r hr).θ.1 (HopfAlgebra.antipode R (slx R q n j i)) = if i = j then (r * (q : R) ^ n : R) else 0 := by
  refine (balancing_θ_corep _ _ _ _ _ _ _ _ (isCorep_antipode (isAntipode_sl q) (corep_slx q)) i j).trans
    ((Finset.sum_congr rfl fun p _ => congrArg₂ (· * ·) (weightHom_antipode_sq q i p)
      (ups_antipode_slx q r hr p j)).trans ?_)
  simp only [mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true, ite_mul, zero_mul]
  split_ifs with hij
  · have h3 : weight q n i * q ^ (2 * (n - 1 - i) + 1) = q ^ n := by
      have h4 : q ^ (2 * (i : ℕ)) * q ^ (2 * (n - 1 - i) + 1) = q ^ n * q ^ (n - 1) := by
        rw [← pow_add, ← pow_add]; congr 1; have := i.2; omega
      rw [weight, mul_right_comm, h4, mul_inv_cancel_right]
    have h4 := congrArg Units.val h3
    rw [Units.val_mul, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val] at h4
    rw [← h4, ← hij]; ring
  · rfl

/-- **The functional of the twist is invariant under the antipode.** -/
theorem slBalancing_antipode (a : OqSL R q n) :
    (slBalancing q r hr).θ.1 (HopfAlgebra.antipode R a) = (slBalancing q r hr).θ.1 a :=
  balancing_antipode (crossUnit q r hr) (crossUnit_left q r hr) (fun a b c => crossForm_right q r hr a b c)
    (slQuasitriangular q r hr).quasi_comm (isAntipode_sl q) (slBalancing q r hr) (corep_slx q) (adjoin_slx R q n)
    (fun i j => (slBalancing_antipode_slx q r hr j i).trans
      ((slBalancing_slx q r hr i j).trans (by simp only [eq_comm])).symm) a

/-- **Time can be moved across every pairing** of comodules of quantum `SU(k)`, for every `k`. -/
theorem sl_time_moves :
    letI := slBraided q r hr
    letI := slBalanced q r hr
    QOU.Core.FunctorialModels.TimeMoves (SLCat R q n) :=
  fun e => twist_moves (slBalancing q r hr) (slBalancing_antipode q r hr) e

/-- **An antiparticle keeps the time of its particle**, for every `k`. -/
theorem sl_dualsKeepTime :
    letI := slBraided q r hr
    letI := slBalanced q r hr
    QOU.Core.FunctorialModels.DualsKeepTime (SLCat R q n) :=
  fun X Y _ => twist_moves (slBalancing q r hr) (slBalancing_antipode q r hr) (ε_ X Y)

end QOU.AlgebraicSubstrate.OqMat
