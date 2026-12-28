import Mathlib.Algebra.Field.ZMod
import Mathlib.FieldTheory.Finite.Basic
import QOU.LiftingDescent.UqSl2Bialgebra
import QOU.LiftingDescent.UqSl2Casimir

/-!
# The Casimir element on a highest-weight vector

`R` is a commutative ring, `q` a unit and `c (q - q⁻¹) = 1`. No condition on roots of unity is needed for the eigenvalue, but one is
needed for the description of the centre.
-/

namespace QOU.BraidKnot.CasimirHighestWeight

open QOU.UqSl2

variable {R : Type*} [CommRing R] {q : Rˣ} {c : R}

/-- The scalar of the Casimir element at the value `u` of `K`. -/
def scalar (q : Rˣ) (c : R) (u : Rˣ) : R := c ^ 2 * (q * u + ((q⁻¹ : Rˣ) : R) * ((u⁻¹ : Rˣ) : R) - (q + ((q⁻¹ : Rˣ) : R)))

section Module

variable {M : Type*} [AddCommGroup M] [Module R M] (ρ : Uq q c →ₐ[R] Module.End R M)

theorem kinv_weight {v : M} {u : Rˣ} (hK : ρ (K q c) v = (u : R) • v) : ρ (Kinv q c) v = ((u⁻¹ : Rˣ) : R) • v := by
  have h : ρ (Kinv q c) (ρ (K q c) v) = v := by
    rw [← Module.End.mul_apply, ← map_mul, Kinv_K, map_one, Module.End.one_apply]
  rw [hK, map_smul] at h
  exact (by rw [smul_smul, u.inv_mul, one_smul] : ((u⁻¹ : Rˣ) : R) • (u : R) • ρ (Kinv q c) v = ρ (Kinv q c) v).symm.trans (by rw [h])

/-- The Casimir element on a weight vector. -/
theorem casimir_apply {v : M} {u : Rˣ} (hK : ρ (K q c) v = (u : R) • v) :
    ρ (qCasimir q c) v = ρ (F q c * E q c) v + scalar q c u • v := by
  rw [qCasimir, casimirOf, map_sub, map_add, map_smul, map_add, map_smul, map_smul, AlgHom.commutes, LinearMap.sub_apply,
    LinearMap.add_apply, LinearMap.smul_apply, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply, hK, kinv_weight ρ hK,
    Module.algebraMap_end_apply, scalar]
  module

theorem casimir_highest (hc : c * (q - ((q⁻¹ : Rˣ) : R)) = 1) {v : M} {u : Rˣ} (hE : ρ (E q c) v = 0)
    (hK : ρ (K q c) v = (u : R) • v) (x : Uq q c) : ρ (qCasimir q c) (ρ x v) = scalar q c u • ρ x v := by
  have h := Subalgebra.mem_center_iff.1 (qCasimir_mem_center q hc) x
  rw [← Module.End.mul_apply, ← map_mul, ← h, map_mul, Module.End.mul_apply, casimir_apply ρ hK, map_mul, Module.End.mul_apply, hE,
    map_zero, zero_add, map_smul]

end Module

theorem scalar_zpow (n : ℤ) : scalar q c (q ^ n) =
    c ^ 2 * (((q ^ (n + 1) : Rˣ) : R) + ((q ^ (-n - 1) : Rˣ) : R) - q - ((q⁻¹ : Rˣ) : R)) := by
  have e1 : ((q ^ (n + 1) : Rˣ) : R) = q * ((q ^ n : Rˣ) : R) := by rw [zpow_add, zpow_one, mul_comm, Units.val_mul]
  have e2 : ((q ^ (-n - 1) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) * (((q ^ n)⁻¹ : Rˣ) : R) := by
    rw [zpow_sub, zpow_one, zpow_neg, mul_comm, Units.val_mul]
  rw [scalar, e1, e2]; ring

/-- `[j] [j+1]` for an even weight. -/
theorem scalar_even (j : ℤ) : scalar q c (q ^ (2 * j)) = qint q c j * qint q c (j + 1) := by
  have m : ∀ a b : ℤ, ((q ^ a : Rˣ) : R) * ((q ^ b : Rˣ) : R) = ((q ^ (a + b) : Rˣ) : R) := fun a b => by rw [zpow_add, Units.val_mul]
  have e1 := m j (j + 1); have e2 := m (-j) (-(j + 1)); have e3 := m j (-(j + 1)); have e4 := m (-j) (j + 1)
  rw [show j + (j + 1) = 2 * j + 1 by ring] at e1
  rw [show -j + -(j + 1) = -(2 * j) - 1 by ring] at e2
  rw [show j + -(j + 1) = -1 by ring, zpow_neg_one] at e3
  rw [show -j + (j + 1) = 1 by ring, zpow_one] at e4
  rw [scalar_zpow, qint, qint, qz, qz, qz, qz]
  linear_combination (-c ^ 2) * (e1 + e2 - e3 - e4)

/-- The module of highest weight `n`, free of rank `n + 1`. -/
noncomputable def simpleRep (hc : c * (qz q 1 - qz q (-1)) = 1) (n : ℕ) : Uq q c →ₐ[R] Module.End R (Fin (n + 1) → R) :=
  lift q c (Eend q c n) (Fend q c n) (Kend q n) (Kinvend q n) (rel_K_Kinv q n) (rel_Kinv_K q n) (rel_K_E q c n) (rel_K_F q c n)
    (rel_E_F q c n hc)

theorem simpleRep_casimir (hc : c * (qz q 1 - qz q (-1)) = 1) (n : ℕ) (x : Fin (n + 1) → R) :
    simpleRep hc n (qCasimir q c) x = scalar q c (q ^ (n : ℤ)) • x := by
  have h : simpleRep hc n (qCasimir q c) = scalar q c (q ^ (n : ℤ)) • (1 : Module.End R (Fin (n + 1) → R)) := end_ext n fun p _ => by
    have hK : simpleRep hc n (K q c) (vec n p) = ((q ^ wt n p : Rˣ) : R) • vec n p := by rw [simpleRep, lift_K, Kend_vec]
    rw [casimir_apply _ hK, LinearMap.smul_apply, Module.End.one_apply, map_mul, Module.End.mul_apply]
    have hFE : simpleRep hc n (F q c) (simpleRep hc n (E q c) (vec n p)) = (qint q c p * qint q c ((n : ℤ) + 1 - p)) • vec n p := by
      rw [simpleRep, lift_E, lift_F]
      rcases p with _ | p
      · rw [Eend_vec_zero, map_zero, Nat.cast_zero, qint_zero, zero_mul, zero_smul]
      · rw [Eend_vec_succ, map_smul, Fend_vec, smul_smul]
        congr 1
        push_cast
        rw [mul_comm]; congr 2; ring
    rw [hFE, ← add_smul]
    congr 1
    have m : ∀ a b : ℤ, ((q ^ a : Rˣ) : R) * ((q ^ b : Rˣ) : R) = ((q ^ (a + b) : Rˣ) : R) := fun a b => by rw [zpow_add, Units.val_mul]
    have e1 := m p (n + 1 - p); have e2 := m (-p) (-(n + 1 - p)); have e3 := m p (-(n + 1 - p)); have e4 := m (-p) (n + 1 - p)
    rw [show (p : ℤ) + (n + 1 - p) = n + 1 by ring] at e1
    rw [show -(p : ℤ) + -(n + 1 - p) = -n - 1 by ring] at e2
    rw [show (p : ℤ) + -(n + 1 - p) = -wt n p - 1 by rw [wt]; ring] at e3
    rw [show -(p : ℤ) + (n + 1 - p) = wt n p + 1 by rw [wt]; ring] at e4
    rw [scalar_zpow, scalar_zpow, qint, qint, qz, qz, qz, qz]
    linear_combination c ^ 2 * (e1 + e2 - e3 - e4)
  rw [h, LinearMap.smul_apply, Module.End.one_apply]

/-- **Every item of the page.** `c = (q - q⁻¹)⁻¹`, and the value of `K` on a vector of weight `n = 2j` is `qⁿ`.

1. If `E v = 0` and `K v = qⁿ v`, then `F E v = 0`, and the Casimir element acts on `v` and on every vector of the module generated by
   `v` by `(q^(n+1) + q^(-n-1) - q - q⁻¹) / (q - q⁻¹)²`, which is `[j] [j+1]` for `n = 2j` with an integer `j`.
2. The module of highest weight `n` is free of rank `n + 1`, its first basis vector is such a `v`, and the Casimir element acts on all
   of it by this scalar.
3. Over a field, `q - q⁻¹` is a unit when `q² ≠ 1`.
4. Over the field of `p` elements every unit `q` has `q^(p-1) = 1`, and the centre is not the algebra generated by the Casimir element. -/
theorem casimir_eigenvalue_every_item :
    (∀ {R : Type*} [CommRing R] (q : Rˣ) (c : R), c * (q - ((q⁻¹ : Rˣ) : R)) = 1 →
      (∀ {M : Type*} [AddCommGroup M] [Module R M] (ρ : Uq q c →ₐ[R] Module.End R M) (v : M) (n : ℤ), ρ (E q c) v = 0 →
        ρ (K q c) v = ((q ^ n : Rˣ) : R) • v → ρ (F q c * E q c) v = 0 ∧
        ∀ x : Uq q c, ρ (qCasimir q c) (ρ x v) =
          (c ^ 2 * (((q ^ (n + 1) : Rˣ) : R) + ((q ^ (-n - 1) : Rˣ) : R) - q - ((q⁻¹ : Rˣ) : R))) • ρ x v) ∧
      (∀ j : ℤ, c ^ 2 * (((q ^ (2 * j + 1) : Rˣ) : R) + ((q ^ (-(2 * j) - 1) : Rˣ) : R) - q - ((q⁻¹ : Rˣ) : R)) =
        c * (((q ^ j : Rˣ) : R) - ((q ^ (-j) : Rˣ) : R)) * (c * (((q ^ (j + 1) : Rˣ) : R) - ((q ^ (-(j + 1)) : Rˣ) : R)))) ∧
      ∀ n : ℕ, ∃ ρ : Uq q c →ₐ[R] Module.End R (Fin (n + 1) → R),
        ρ (E q c) (vec n 0) = 0 ∧ ρ (K q c) (vec n 0) = ((q ^ (n : ℤ) : Rˣ) : R) • vec n 0 ∧ (vec n 0 : Fin (n + 1) → R) = Pi.single 0 1 ∧
        ∀ x, ρ (qCasimir q c) x =
          (c ^ 2 * (((q ^ ((n : ℤ) + 1) : Rˣ) : R) + ((q ^ (-(n : ℤ) - 1) : Rˣ) : R) - q - ((q⁻¹ : Rˣ) : R))) • x) ∧
    (∀ {R : Type*} [CommRing R], IsField R → ∀ q : Rˣ, (q : R) ^ 2 ≠ 1 → IsUnit ((q : R) - ((q⁻¹ : Rˣ) : R))) ∧
    ∀ (p : ℕ) [Fact p.Prime] (q : (ZMod p)ˣ) (c : ZMod p), c * (q - ((q⁻¹ : (ZMod p)ˣ) : ZMod p)) = 1 → q ^ (p - 1) = 1 ∧
      Subalgebra.center (ZMod p) (Uq q c) ≠ (Polynomial.aeval (R := ZMod p) (qCasimir q c)).range := by
  refine ⟨@fun R _ q c hc => ⟨fun ρ v n hE hK => ⟨?_, fun x => ?_⟩, fun j => ?_, fun n => ?_⟩, @fun R _ hR q h => ?_,
    fun p _ q c hc => ⟨?_, ?_⟩⟩
  · rw [map_mul, Module.End.mul_apply, hE, map_zero]
  · rw [casimir_highest ρ hc hE hK, scalar_zpow]
  · rw [← scalar_zpow, scalar_even]; rfl
  · have hc' : c * (qz q 1 - qz q (-1)) = 1 := by simpa [qz] using hc
    refine ⟨simpleRep hc' n, ?_, ?_, by simp [vec], fun x => ?_⟩
    · rw [simpleRep, lift_E, Eend_vec_zero]
    · rw [simpleRep, lift_K, Kend_vec]; simp [wt, qz]
    · rw [simpleRep_casimir, scalar_zpow]
  · have h0 : (q : R) - ((q⁻¹ : Rˣ) : R) ≠ 0 := fun e => h (by linear_combination (q : R) * e + q.mul_inv)
    obtain ⟨d, hd⟩ := hR.mul_inv_cancel h0
    exact isUnit_iff_exists_inv.2 ⟨d, hd⟩
  · exact ZMod.units_pow_card_sub_one_eq_one p q
  · intro h
    have nt := (center_eq_qCasimir_iff hc).1 h
    have hp := (Fact.out : p.Prime)
    have e : (q : ZMod p) ^ (2 * (p - 1)) = 1 := by
      rw [mul_comm, pow_mul, ← Units.val_pow_eq_pow_val, ZMod.units_pow_card_sub_one_eq_one, Units.val_one, one_pow]
    exact one_ne_zero (nt (p - 1) (by have := hp.two_le; omega) 1 (by rw [e, sub_self, mul_zero]))

end QOU.BraidKnot.CasimirHighestWeight
