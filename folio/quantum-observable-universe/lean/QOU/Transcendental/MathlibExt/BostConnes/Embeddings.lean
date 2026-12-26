import QOU.Transcendental.MathlibExt.BostConnes.Extreme
import QOU.Transcendental.MathlibExt.BostConnes.Roots

/-!
# Multiplicative unit states are the embeddings of `ℚ^cycl`

An embedding `ρ : ℚ^cycl → ℂ` carries `exp(2πi/N)` to a power `exp(2πi u_N/N)` with `u_N` prime to `N`. The
functional `unitPt ρ` evaluates a function of period `N` at `u_N`. It is a multiplicative unit state with
`unitPt ρ (wave γ) = ρ (exp 2πiγ)`, and every multiplicative unit state is one of these
(`exists_eq_unitPt`).

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Per
open scoped ComplexOrder

/-- The integers with `(exp 2πi/N)^u = (exp 2πi/N)^v` agree modulo `N`. -/
theorem modEq_of_rt_zpow_eq {N : ℕ} (hN : 0 < N) {u v : ℤ}
    (h : rt (unitFrac N) ^ u = rt (unitFrac N) ^ v) : (N : ℤ) ∣ u - v := by
  rw [← (isPrimitiveRoot_rt hN).zpow_eq_one_iff_dvd, zpow_sub₀ (rt_ne_zero _), h,
    div_self (zpow_ne_zero _ (rt_ne_zero _))]

theorem periodic_apply_eq {h : Per} {N : ℕ} (hh : Function.Periodic h (N : ℤ)) {u v : ℤ}
    (huv : (N : ℤ) ∣ u - v) : h u = h v := by
  obtain ⟨k, hk⟩ := huv
  have := hh.int_mul k v
  rw [show u = v + k * N by linarith]
  exact this

theorem isPrimitiveRoot_zeta {N : ℕ} (hN : 0 < N) : IsPrimitiveRoot (zeta (unitFrac N)) N :=
  IsPrimitiveRoot.of_map_of_injective (f := Qcyc.val) (isPrimitiveRoot_rt hN) Qcyc.val.injective

theorem exists_exponent (ρ : Qcyc →ₐ[ℚ] ℂ) (N : ℕ) : ∃ u : ℕ, 0 < N → Nat.Coprime u N ∧
    ρ (zeta (unitFrac N)) = rt (unitFrac N) ^ u := by
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · exact ⟨0, fun h => absurd h (lt_irrefl 0)⟩
  haveI : NeZero N := ⟨hN.ne'⟩
  obtain ⟨u, -, hu, e⟩ := ((isPrimitiveRoot_rt hN).isPrimitiveRoot_iff).1
    ((isPrimitiveRoot_zeta hN).map_of_injective ρ.injective)
  exact ⟨u, fun _ => ⟨hu, e.symm⟩⟩

/-- The exponent `u_N` with `ρ (exp 2πi/N) = exp (2πi u_N/N)`. -/
noncomputable def expo (ρ : Qcyc →ₐ[ℚ] ℂ) (N : ℕ) : ℕ := (exists_exponent ρ N).choose

theorem expo_coprime (ρ : Qcyc →ₐ[ℚ] ℂ) {N : ℕ} (hN : 0 < N) : Nat.Coprime (expo ρ N) N :=
  ((exists_exponent ρ N).choose_spec hN).1

theorem apply_zeta_unitFrac (ρ : Qcyc →ₐ[ℚ] ℂ) {N : ℕ} (hN : 0 < N) :
    ρ (zeta (unitFrac N)) = rt (unitFrac N) ^ expo ρ N := ((exists_exponent ρ N).choose_spec hN).2

theorem zeta_nsmul (n : ℕ) (γ : QmodZ) : zeta (n • γ) = zeta γ ^ n := Subtype.ext (rt_nsmul n γ)

/-- The exponents are compatible. -/
theorem expo_mul (ρ : Qcyc →ₐ[ℚ] ℂ) {N M : ℕ} (hN : 0 < N) (hM : 0 < M) :
    (N : ℤ) ∣ (expo ρ (N * M) : ℤ) - expo ρ N := by
  refine modEq_of_rt_zpow_eq hN ?_
  rw [zpow_natCast, zpow_natCast, ← apply_zeta_unitFrac ρ hN, unitFrac_mul N hM, zeta_nsmul, map_pow,
    apply_zeta_unitFrac ρ (Nat.mul_pos hN hM), rt_nsmul, ← pow_mul, ← pow_mul,
    mul_comm M]

/-- The value at `u_N` does not depend on the period `N`. -/
theorem apply_expo_eq (ρ : Qcyc →ₐ[ℚ] ℂ) {h : Per} {N M : ℕ} (hN : 0 < N) (hM : 0 < M)
    (h1 : Function.Periodic h (N : ℤ)) (h2 : Function.Periodic h (M : ℤ)) :
    h (expo ρ N) = h (expo ρ M) := by
  rw [← periodic_apply_eq h1 (expo_mul ρ hN hM), mul_comm N M]
  exact periodic_apply_eq h2 (expo_mul ρ hM hN)

/-- A period of a periodic function. -/
noncomputable def per (h : Per) : ℕ := h.2.choose
theorem per_pos (h : Per) : 0 < per h := h.2.choose_spec.1
theorem per_spec (h : Per) : Function.Periodic h (per h : ℤ) := h.2.choose_spec.2

theorem periodic_mul_right {h : Per} {N : ℕ} (H : Function.Periodic h (N : ℤ)) (M : ℕ) :
    Function.Periodic h ((N * M : ℕ) : ℤ) := by
  have := H.int_mul M
  rwa [Int.cast_id, mul_comm, ← Nat.cast_mul] at this

/-- Two periodic functions have a common period. -/
theorem exists_common_period (h k : Per) : ∃ N : ℕ, 0 < N ∧ Function.Periodic h (N : ℤ) ∧
    Function.Periodic k (N : ℤ) :=
  ⟨per h * per k, Nat.mul_pos (per_pos h) (per_pos k), periodic_mul_right (per_spec h) _, by
    rw [mul_comm]; exact periodic_mul_right (per_spec k) _⟩

/-- **The unit state of an embedding**: evaluation of a function of period `N` at `u_N`. -/
noncomputable def unitPt (ρ : Qcyc →ₐ[ℚ] ℂ) : Per →ₗ[ℂ] ℂ where
  toFun h := h (expo ρ (per h))
  map_add' h k := by
    obtain ⟨N, hN, h1, h2⟩ := exists_common_period h k
    rw [apply_expo_eq ρ (per_pos (h + k)) hN (per_spec _) (h1.add h2),
      apply_expo_eq ρ (per_pos h) hN (per_spec _) h1, apply_expo_eq ρ (per_pos k) hN (per_spec _) h2]
    first | rw [PerR.add_apply] | rw [_root_.add_apply] | rfl
  map_smul' c h := by
    rw [apply_expo_eq ρ (per_pos (c • h)) (per_pos h) (per_spec _) fun x => by
      rw [PerR.smul_apply, PerR.smul_apply, per_spec h x]]
    rfl

theorem unitPt_apply (ρ : Qcyc →ₐ[ℚ] ℂ) {h : Per} {N : ℕ} (hN : 0 < N)
    (hh : Function.Periodic h (N : ℤ)) : unitPt ρ h = h (expo ρ N) :=
  apply_expo_eq ρ (per_pos h) hN (per_spec h) hh

theorem unitPt_mul (ρ : Qcyc →ₐ[ℚ] ℂ) (h k : Per) : unitPt ρ (h * k) = unitPt ρ h * unitPt ρ k := by
  obtain ⟨N, hN, h1, h2⟩ := exists_common_period h k
  rw [unitPt_apply ρ hN (h1.mul h2), unitPt_apply ρ hN h1, unitPt_apply ρ hN h2, mul_apply]

theorem isUnitState_unitPt (ρ : Qcyc →ₐ[ℚ] ℂ) : IsUnitState (unitPt ρ) where
  one := rfl
  nonneg h hh := hh _
  mult_eq_zero p hp h := by
    have h1 : Function.Periodic (mult p) (p : ℤ) := fun x => by
      rw [mult_apply hp.pos, mult_apply hp.pos]
      simp
    rw [unitPt_mul, unitPt_apply ρ hp.pos h1, mult_apply hp.pos, if_neg, zero_mul]
    intro hd
    have := (expo_coprime ρ hp.pos).symm
    exact (hp.coprime_iff_not_dvd.1 this) (by exact_mod_cast hd)

theorem periodic_wave_unitFrac (N : ℕ) (hN : 0 < N) (j : ℕ) :
    Function.Periodic (wave (j • unitFrac N)) (N : ℤ) := fun x => by
  have h1 : rt (j • unitFrac N) ^ N = 1 := by
    rw [rt_nsmul, ← pow_mul, mul_comm, pow_mul, (isPrimitiveRoot_rt hN).pow_eq_one, one_pow]
  rw [wave_apply, wave_apply, zpow_add₀ (rt_ne_zero _), zpow_natCast, h1, mul_one]

theorem unitPt_wave (ρ : Qcyc →ₐ[ℚ] ℂ) (γ : QmodZ) : unitPt ρ (wave γ) = ρ (zeta γ) := by
  obtain ⟨N, hN, j, rfl⟩ := exists_unitFrac γ
  rw [unitPt_apply ρ hN (periodic_wave_unitFrac N hN j), wave_apply, zpow_natCast, zeta_nsmul, map_pow,
    apply_zeta_unitFrac ρ hN, rt_nsmul, ← pow_mul, ← pow_mul, mul_comm]

theorem unitPt_injective : Function.Injective unitPt := fun ρ ρ' h =>
  embedding_ext fun γ => by rw [← unitPt_wave, h, unitPt_wave]

/-- **Every multiplicative unit state comes from an embedding of `ℚ^cycl`.** -/
theorem exists_eq_unitPt {τ : Per →ₗ[ℂ] ℂ} (hτ : IsUnitState τ) (hm : ∀ h k, τ (h * k) = τ h * τ k) :
    ∃ ρ, τ = unitPt ρ := by
  -- on functions of period `N`, `τ` is evaluation at a number `v N`
  have hev : ∀ N : ℕ, ∃ v : ℕ, 0 < N → ∀ h : Per, Function.Periodic h (N : ℤ) → τ h = h v := by
    intro N
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · exact ⟨0, fun h => absurd h (lt_irrefl 0)⟩
    haveI : NeZero N := ⟨hN.ne'⟩
    obtain ⟨z, hz⟩ := exists_residue hτ.toIsState hm hN
    refine ⟨z.val, fun _ h hh => ?_⟩
    have e : h = ofResidue N hN fun y => h (y.val : ℤ) := by
      ext x
      rw [ofResidue_apply]
      refine periodic_apply_eq hh ?_
      rw [ZMod.val_intCast]
      exact Int.dvd_self_sub_emod
    conv_lhs => rw [e]
    rw [hz]
  choose v hv using hev
  have hcop : ∀ N : ℕ, 0 < N → Nat.Coprime (v N) N := by
    intro N hN
    by_contra hc
    obtain ⟨p, hp, hpv, hpN⟩ := Nat.Prime.not_coprime_iff_dvd.1 hc
    have h1 : Function.Periodic (mult p) (N : ℤ) := fun x => by
      rw [mult_apply hp.pos, mult_apply hp.pos]
      simp only [dvd_add_left (Int.natCast_dvd_natCast.2 hpN)]
    have h2 := hτ.mult_eq_zero p hp 1
    rw [mul_one, hv N hN _ h1, mult_apply hp.pos, if_pos (Int.natCast_dvd_natCast.2 hpv)] at h2
    exact one_ne_zero h2
  have hw : ∀ N : ℕ, 0 < N → τ (wave (unitFrac N)) = rt (unitFrac N) ^ v N := fun N hN => by
    have := periodic_wave_unitFrac N hN 1
    rw [one_nsmul] at this
    rw [hv N hN _ this, wave_apply, zpow_natCast]
  obtain ⟨ρ, hρ⟩ := exists_embedding (ψ := fun γ => τ (wave γ)) (fun γ δ => by
      show τ (wave (γ + δ)) = τ (wave γ) * τ (wave δ)
      rw [wave_add, hm])
    (by show τ (wave 0) = 1; rw [wave_zero, hτ.one]) fun N hN => by
      show IsPrimitiveRoot (τ (wave (unitFrac N))) N
      rw [hw N hN]
      exact (isPrimitiveRoot_rt hN).pow_of_coprime _ (hcop N hN)
  refine ⟨ρ, LinearMap.ext fun h => ?_⟩
  have hN := per_pos h
  rw [hv _ hN h (per_spec h), unitPt_apply ρ hN (per_spec h)]
  refine periodic_apply_eq (per_spec h) (modEq_of_rt_zpow_eq hN ?_)
  rw [zpow_natCast, zpow_natCast, ← hw _ hN, ← apply_zeta_unitFrac ρ hN, hρ]

variable {β : ℝ}

/-- The extreme scaling state of an embedding. -/
noncomputable def gibbsPt (hβ : 1 < β) (ρ : Qcyc →ₐ[ℚ] ℂ) : Per →ₗ[ℂ] ℂ :=
  gibbs hβ (unitPt ρ) (isUnitState_unitPt ρ).toIsState

theorem gibbsPt_wave (hβ : 1 < β) (ρ : Qcyc →ₐ[ℚ] ℂ) (γ : QmodZ) :
    gibbsPt hβ ρ (wave γ) = (partition β : ℂ)⁻¹ * ∑' n : ℕ, (pw β n : ℂ) * ρ (zeta γ) ^ n := by
  rw [gibbsPt, gibbs_apply]
  congr 1
  exact tsum_congr fun n => by rw [dil_wave, unitPt_wave, zeta_nsmul, map_pow]

theorem gibbsPt_injective (hβ : 1 < β) : Function.Injective (gibbsPt hβ) := fun _ _ h =>
  unitPt_injective (gibbs_injective hβ (isUnitState_unitPt _) (isUnitState_unitPt _) h)

/-- **The extreme scaling states for `β > 1`** are the ones of the embeddings. -/
theorem range_gibbsPt (hβ : 1 < β) :
    Set.range (gibbsPt hβ) = (scalingStates β).extremePoints ℝ := by
  refine Set.Subset.antisymm ?_ fun F hF => ?_
  · rintro _ ⟨ρ, rfl⟩
    exact extreme_of_map_mul hβ (isUnitState_unitPt ρ) (unitPt_mul ρ)
  · obtain ⟨h1, h2⟩ := (mem_extremePoints.1 hF).1
    obtain ⟨τ, hτ, rfl⟩ := exists_eq_gibbs hβ h1 h2
    obtain ⟨ρ, rfl⟩ := exists_eq_unitPt hτ (map_mul_of_extreme hβ hτ hF)
    exact ⟨ρ, rfl⟩

end BostConnes
