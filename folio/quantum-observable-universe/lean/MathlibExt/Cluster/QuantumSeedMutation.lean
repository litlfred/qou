import MathlibExt.Cluster.QuantumYSystemExtend
import MathlibExt.Cluster.SeedMutation

/-!
# Quantum mutations of seeds, in cluster coordinates

work in progress
-/

set_option autoImplicit false

namespace MathlibExt.Cluster.QuantumSeed

open QuantumMutation QuantumRankTwo QuantumYSystem Seed

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {I : Type*} [DecidableEq I]

/-! ### The factors, written as products -/

section Factor

variable {Q : Rˣ} {x : Aˣ} {u u' : ℤ → Aˣ}

theorem shift_eq_oddFactor (hu : Factors Q (x : A) u) (n : ℕ) :
    ((shift u n : Aˣ) : A) = oddFactor (Q : R) n (x : A) := by
  induction n with
  | zero => simp [oddFactor]
  | succ n ih =>
    rw [Nat.cast_succ, shift_add_one, Units.val_mul, ih, oddFactor, hu]
    congr 3

/-- The factors of `x⁻¹`. -/
theorem exists_inv_factors (hu : Factors Q (x : A) u) :
    Factors Q ((x⁻¹ : Aˣ) : A) fun i => sc A (Q ^ (2 * i + 1)) * x⁻¹ * u (-i - 1) := by
  intro i
  rw [Units.val_mul, Units.val_mul, hu, sc_val, mul_add, mul_one, smul_mul_assoc, mul_smul_comm,
    Units.inv_mul, smul_smul, ← Units.val_mul, ← zpow_add]
  rw [show 2 * i + 1 + (2 * (-i - 1) + 1) = 0 by ring, zpow_zero, Units.val_one, one_smul, add_comm]

theorem Factors.unique (hu : Factors Q (x : A) u) (hu' : Factors Q (x : A) u') : u = u' :=
  funext fun i => Units.ext ((hu i).trans (hu' i).symm)

theorem factor_inv_aux (hu : Factors Q (x : A) u) (hu' : Factors Q ((x⁻¹ : Aˣ) : A) u') (n : ℕ) :
    factor Q x⁻¹ u' (-n) = (factor Q x u n)⁻¹ := by
  obtain rfl := Factors.unique hu' (exists_inv_factors hu)
  rw [factor_of_nonpos (by omega), neg_neg, factor_of_nonneg_aux (by omega)]
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ, shift_add_one, ih]
    have hs := shift_add_one u (-n - 1)
    rw [sub_add_cancel] at hs
    have cu : ∀ k, Commute x (shift u k) := fun k => commute_shift (fun i => hu.self_commute i) k
    have c1 := (cu (-n - 1))
    rw [show -((n : ℤ) + 1) = -n - 1 by ring, hs]
    have cS : ∀ (s : Rˣ) (y : Aˣ), sc A s * y = y * sc A s := fun s y => (sc_commute s y).eq
    have e : sc A (Q ^ (-(((n : ℤ) + 1) * (n + 1))))
        = sc A (Q ^ (-((n : ℤ) * n))) * (sc A (Q ^ (2 * (n : ℤ) + 1)))⁻¹ := by
      rw [← map_inv, ← map_mul, ← zpow_neg, ← zpow_add]; congr 2; ring
    rw [e, zpow_add_one x]
    have c2 : Commute (x ^ (n : ℤ)) (u (-n - 1)) := (hu.self_commute _).zpow_left _
    have c3 : Commute x (u (-n - 1)) := hu.self_commute _
    have c4 : Commute (shift u (-n - 1)) (u (-n - 1)) := by
      have : u (-n - 1) = (shift u (-n - 1))⁻¹ * shift u (-n) := by rw [hs, inv_mul_cancel_left]
      rw [this]
      exact (Commute.refl _).inv_right.mul_right (hu.shift_comm _ _)
    have cX : Commute (x ^ (n : ℤ)) x := (Commute.refl x).zpow_left _
    have cw := cS (Q ^ (-((n : ℤ) * n)))
    generalize sc A (Q ^ (-((n : ℤ) * n))) = w at *
    have cs' := cS (Q ^ (2 * (n : ℤ) + 1))
    generalize sc A (Q ^ (2 * (n : ℤ) + 1)) = v at *
    generalize shift u (-n - 1) = S at *
    generalize u (-n - 1) = g at *
    generalize x ^ (n : ℤ) = X at *
    have cv : ∀ y, Commute v y := cs'
    have cw : ∀ y, Commute w y := cw
    apply inv_injective
    have h1 : Commute g (x * v⁻¹ * S) :=
      (c3.symm.mul_right (cv g).symm.inv_right).mul_right c4.symm
    rw [inv_inv]
    calc _ = g⁻¹ * (x * v⁻¹ * S * g) * (w * X) := by group
      _ = x * v⁻¹ * S * (w * X) := by rw [← h1.eq]; group
      _ = x * (v⁻¹ * S) * w * X := by group
      _ = (x * S) * (v⁻¹ * w) * X := by rw [(cv S).inv_left.eq]; group
      _ = S * (x * (w * v⁻¹)) * X := by rw [c1.eq, (cv w).inv_left.eq]; group
      _ = S * ((w * v⁻¹) * (x * X)) := by
        rw [← ((cw x).mul_left (cv x).inv_left).eq]; group
      _ = _ := by rw [← cX.eq]

end Factor

end MathlibExt.Cluster.QuantumSeed
