import QOU.Transcendental.MathlibExt.BostConnes.Ample
import QOU.Transcendental.MathlibExt.BostConnes.Galois
import QOU.Transcendental.MathlibExt.BostConnes.Evolution
import QOU.Transcendental.MathlibExt.BostConnes.Waves

/-!
# The representation of the Hecke algebra on `ℓ²(ℕ*)`

For an embedding `ρ : ℚ^cycl → ℂ` the operators `μ_n δ_m = δ_{nm}` and `e(γ) δ_m = ρ(ζ_γ)^m δ_m` of `ℓ²(ℕ*)`
satisfy the relations of the Hecke algebra (`fock_relations`), and only scalars commute with all of them
(`fock_irreducible`).

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open scoped ENNReal ComplexConjugate

/-- `ℓ²(ℕ*)`. -/
abbrev Fock : Type := lp (fun _ : ℕ+ => ℂ) 2

/-- The basis vector `δ_m`. -/
noncomputable def dl (m : ℕ+) : Fock := lp.single 2 m 1

theorem dl_apply (m k : ℕ+) : dl m k = if k = m then 1 else 0 := by
  show (lp.single (E := fun _ : ℕ+ => ℂ) 2 m 1 : ℕ+ → ℂ) k = _
  rw [lp.coeFn_single, Pi.single_apply]

theorem inner_dl (m : ℕ+) (f : Fock) : inner ℂ (dl m) f = f m := by
  rw [dl, lp.inner_single_left]; simp

theorem ext_dl {F : Type*} [NormedAddCommGroup F] [NormedSpace ℂ F] {S T : Fock →L[ℂ] F}
    (h : ∀ m, S (dl m) = T (dl m)) : S = T := by
  refine lp.ext_continuousLinearMap (by norm_num) fun m => ContinuousLinearMap.ext_ring ?_
  exact h m

/-- `(W_n f)(m) = f (n m)`. -/
noncomputable def shiftDown (n : ℕ+) : Fock →L[ℂ] Fock :=
  have hi : Function.Injective fun m : ℕ+ => n * m := mul_right_injective n
  LinearMap.mkContinuous
    { toFun := fun f => ⟨fun m => f (n * m), (memℓp_gen_iff two_pos').2
        (((memℓp_gen_iff two_pos').1 (lp.memℓp f)).comp_injective hi)⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl } 1 fun f => by
    rw [one_mul]
    refine lp.norm_le_of_tsum_le two_pos' (norm_nonneg _) ?_
    rw [lp.norm_rpow_eq_tsum two_pos']
    exact tsum_comp_le_tsum_of_inj ((memℓp_gen_iff two_pos').1 (lp.memℓp f))
      (fun _ => by positivity) hi

theorem shiftDown_apply (n : ℕ+) (f : Fock) (m : ℕ+) : shiftDown n f m = f (n * m) := rfl

/-- `μ_n`, the adjoint of `W_n`. -/
noncomputable def shiftUp (n : ℕ+) : Fock →L[ℂ] Fock := star (shiftDown n)

theorem star_shiftUp (n : ℕ+) : star (shiftUp n) = shiftDown n := star_star _

theorem shiftUp_dl (n m : ℕ+) : shiftUp n (dl m) = dl (n * m) := lp.ext (funext fun k => by
  rw [← inner_dl, shiftUp, ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right,
    ← inner_conj_symm, inner_dl, shiftDown_apply, dl_apply, dl_apply, apply_ite conj, map_one, map_zero]
  exact if_congr eq_comm rfl rfl)

theorem shiftDown_dl_mul (n m : ℕ+) : shiftDown n (dl (n * m)) = dl m := lp.ext (funext fun k => by
  rw [shiftDown_apply, dl_apply, dl_apply]; exact if_congr (mul_right_inj n) rfl rfl)

theorem shiftDown_dl_of_not_dvd {n m : ℕ+} (h : ¬ n ∣ m) : shiftDown n (dl m) = 0 := lp.ext (funext fun k => by
  rw [shiftDown_apply, dl_apply, if_neg fun h' => h ⟨k, h'.symm⟩]; rfl)

/-- Multiplication by `u ^ m`, for `|u| = 1`. -/
noncomputable def pow' (u : ℂ) (hu : ‖u‖ = 1) : Fock →L[ℂ] Fock :=
  have h : ∀ (f : Fock) (m : ℕ+), ‖u ^ (m : ℕ) * f m‖ = ‖f m‖ := fun f m => by
    rw [norm_mul, norm_pow, hu, one_pow, one_mul]
  LinearMap.mkContinuous
    { toFun := fun f => ⟨fun m => u ^ (m : ℕ) * f m, (memℓp_gen_iff two_pos').2
        (((memℓp_gen_iff two_pos').1 (lp.memℓp f)).congr fun m => by rw [h])⟩
      map_add' := fun f g => lp.ext (funext fun m => mul_add _ (f m) (g m))
      map_smul' := fun c f => lp.ext (funext fun m => mul_left_comm _ c (f m)) } 1 fun f => by
    rw [one_mul]
    refine lp.norm_le_of_tsum_le two_pos' (norm_nonneg _) ?_
    rw [lp.norm_rpow_eq_tsum two_pos']
    exact (tsum_congr fun m => congrArg (· ^ (2 : ℝ≥0∞).toReal) (h f m)).le

theorem pow'_apply (u : ℂ) (hu : ‖u‖ = 1) (f : Fock) (m : ℕ+) : pow' u hu f m = u ^ (m : ℕ) * f m := rfl

theorem pow'_dl (u : ℂ) (hu : ‖u‖ = 1) (m : ℕ+) : pow' u hu (dl m) = u ^ (m : ℕ) • dl m :=
  lp.ext (funext fun k => by
    show u ^ (k : ℕ) * dl m k = u ^ (m : ℕ) * dl m k
    rw [dl_apply]
    split_ifs with h
    · rw [h]
    · rw [mul_zero, mul_zero])

variable (ρ : Qcyc →ₐ[ℚ] ℂ)

theorem norm_apply_zeta (γ : QmodZ) : ‖ρ (zeta γ)‖ = 1 := by
  obtain ⟨N, hN, j, rfl⟩ := exists_unitFrac γ
  refine Complex.norm_eq_one_of_pow_eq_one (n := N) ?_ hN.ne'
  rw [← map_pow, zeta_nsmul, ← pow_mul, mul_comm, pow_mul, (isPrimitiveRoot_zeta hN).pow_eq_one, one_pow,
    map_one]

/-- `e(γ)` on `ℓ²(ℕ*)`. -/
noncomputable def fockE (γ : QmodZ) : Fock →L[ℂ] Fock := pow' (ρ (zeta γ)) (norm_apply_zeta ρ γ)

theorem fockE_dl (γ : QmodZ) (m : ℕ+) : fockE ρ γ (dl m) = ρ (zeta γ) ^ (m : ℕ) • dl m := pow'_dl _ _ m

/-- `μ_n` on `ℓ²(ℕ*)`, with the value `0` at `n = 0`. -/
noncomputable def fockMu (n : ℕ) : Fock →L[ℂ] Fock := if h : 0 < n then shiftUp ⟨n, h⟩ else 0

theorem fockMu_coe (n : ℕ+) : fockMu n = shiftUp n := dif_pos n.pos

/-- The character sum over the solutions of `n δ = γ`. -/
theorem sum_divs_embedding {n : ℕ} (hn : 0 < n) (γ : QmodZ) (k : ℕ) :
    ∑ δ ∈ divs n hn γ, ρ (zeta δ) ^ k = if n ∣ k then n * ρ (zeta γ) ^ (k / n) else 0 := by
  have h1 : ∑ δ ∈ divs n hn γ, zeta δ ^ k = if n ∣ k then n * zeta γ ^ (k / n) else 0 := by
    refine Subtype.ext ?_
    have h2 := sum_divs_zpow hn γ k
    simp only [zpow_natCast] at h2
    rw [AddSubmonoidClass.coe_finset_sum]
    refine (Finset.sum_congr rfl fun δ _ => ?_).trans (h2.trans ?_)
    · rfl
    · split_ifs with h
      · obtain ⟨l, rfl⟩ := h
        rw [Nat.mul_div_cancel_left _ hn, Nat.cast_mul, Per.shift_mul_apply, wave_apply, zpow_natCast]
        rfl
      · rw [Per.shift_of_not_dvd hn _ (by exact_mod_cast h), mul_zero]; rfl
  have h3 := congrArg ρ h1
  rw [map_sum] at h3
  simp only [map_pow] at h3
  rw [h3]
  split_ifs
  · rw [map_mul, map_natCast, map_pow]
  · exact map_zero ρ

theorem star_fockE (γ : QmodZ) : star (fockE ρ γ) = fockE ρ (-γ) := ext_dl fun m => lp.ext (funext fun k => by
  have h1 : conj (ρ (zeta γ)) = ρ (zeta (-γ)) := by
    have h2 : ρ (zeta γ) * ρ (zeta (-γ)) = 1 := by
      rw [← map_mul, ← zeta_add, add_neg_cancel, zeta_zero, map_one]
    rw [← Complex.inv_eq_conj (norm_apply_zeta ρ γ)]
    exact inv_eq_of_mul_eq_one_right h2
  rw [← inner_dl, ← inner_dl, ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right,
    fockE_dl, fockE_dl, inner_smul_left, inner_smul_right, inner_dl, dl_apply, map_pow, h1]
  split_ifs with h
  · rw [h]
  · rw [mul_zero, mul_zero])

/-- **The relations of the Hecke algebra on `ℓ²(ℕ*)`.** -/
theorem fock_relations :
    letI : Algebra ℚ (Fock →L[ℂ] Fock) := ratAlgebra _
    HeckeRelations (Fock →L[ℂ] Fock) QmodZ fockMu (fockE ρ) :=
  letI : Algebra ℚ (Fock →L[ℂ] Fock) := ratAlgebra _
  { isometry := fun n hn => by
      lift n to ℕ+ using hn
      rw [fockMu_coe, star_shiftUp]
      refine ext_dl fun m => ?_
      show shiftDown n (shiftUp n (dl m)) = dl m
      rw [shiftUp_dl, shiftDown_dl_mul]
    mul := fun n m hn hm => by
      lift n to ℕ+ using hn
      lift m to ℕ+ using hm
      rw [← PNat.mul_coe, fockMu_coe, fockMu_coe, fockMu_coe]
      refine ext_dl fun k => ?_
      show _ = shiftUp n (shiftUp m (dl k))
      rw [shiftUp_dl, shiftUp_dl, shiftUp_dl, mul_assoc]
    commute_coprime := fun n m hn hm h => by
      lift n to ℕ+ using hn
      lift m to ℕ+ using hm
      rw [fockMu_coe, fockMu_coe, star_shiftUp]
      refine ext_dl fun k => ?_
      show shiftUp n (shiftDown m (dl k)) = shiftDown m (shiftUp n (dl k))
      by_cases hk : m ∣ k
      · obtain ⟨l, rfl⟩ := hk
        rw [shiftDown_dl_mul, shiftUp_dl, shiftUp_dl, mul_left_comm, shiftDown_dl_mul]
      · rw [shiftDown_dl_of_not_dvd hk, map_zero, shiftUp_dl, shiftDown_dl_of_not_dvd fun h' => hk ?_]
        rw [PNat.dvd_iff] at h' ⊢
        exact h.symm.dvd_of_dvd_mul_left (by rwa [PNat.mul_coe] at h')
    e_zero := ext_dl fun m => by rw [fockE_dl, zeta_zero, map_one, one_pow, one_smul]; rfl
    e_add := fun γ γ' => ext_dl fun m => by
      show _ = fockE ρ γ (fockE ρ γ' (dl m))
      rw [fockE_dl, fockE_dl, map_smul, fockE_dl, zeta_add, map_mul, mul_pow, smul_smul, mul_comm]
    e_star := star_fockE ρ
    e_mu := fun n γ hn => by
      lift n to ℕ+ using hn
      rw [fockMu_coe]
      refine ext_dl fun m => ?_
      show fockE ρ γ (shiftUp n (dl m)) = shiftUp n (fockE ρ _ (dl m))
      rw [shiftUp_dl, fockE_dl, fockE_dl, map_smul, shiftUp_dl, zeta_nsmul, map_pow, ← pow_mul, PNat.mul_coe]
    average := fun n γ hn => by
      rw [finsum_mem_eq_finite_toFinset_sum _ (finite_division n hn γ)]
      obtain ⟨n, rfl⟩ : ∃ k : ℕ+, (k : ℕ) = n := ⟨⟨n, hn⟩, rfl⟩
      rw [fockMu_coe, star_shiftUp]
      refine ext_dl fun m => ?_
      have h1 : (∑ δ ∈ divs n hn γ, fockE ρ δ) (dl m) = (∑ δ ∈ divs n hn γ, ρ (zeta δ) ^ (m : ℕ)) • dl m := by
        rw [ContinuousLinearMap.sum_apply, Finset.sum_smul]
        exact Finset.sum_congr rfl fun δ _ => fockE_dl ρ δ m
      have hn0 : ((n : ℕ) : ℂ) ≠ 0 := by exact_mod_cast n.ne_zero
      show shiftUp n (fockE ρ γ (shiftDown n (dl m))) =
        ((((n : ℕ) : ℚ)⁻¹ : ℚ) : ℂ) • ((∑ δ ∈ divs n hn γ, fockE ρ δ) (dl m))
      rw [h1, sum_divs_embedding, Rat.cast_inv, Rat.cast_natCast, smul_smul]
      by_cases h : n ∣ m
      · obtain ⟨l, rfl⟩ := h
        rw [shiftDown_dl_mul, fockE_dl, map_smul, shiftUp_dl, PNat.mul_coe, if_pos (dvd_mul_right _ _),
          Nat.mul_div_cancel_left _ n.pos, inv_mul_cancel_left₀ hn0]
      · rw [shiftDown_dl_of_not_dvd h, map_zero, map_zero, if_neg fun h' => h (PNat.dvd_iff.2 h'), mul_zero,
          zero_smul] }

/-- **The representation is irreducible**: only scalars commute with all `μ_n` and `e(γ)`. -/
theorem fock_irreducible (T : Fock →L[ℂ] Fock) (hμ : ∀ n : ℕ+, shiftUp n * T = T * shiftUp n)
    (he : ∀ γ, fockE ρ γ * T = T * fockE ρ γ) : ∃ c : ℂ, T = c • 1 := by
  have h1 : ∀ m : ℕ+, m ≠ 1 → T (dl 1) m = 0 := fun m hm => by
    have h2 := congrArg (fun f : Fock => f m) (DFunLike.congr_fun (he (unitFrac m)) (dl 1))
    have h3 : ρ (zeta (unitFrac m)) ^ (m : ℕ) * T (dl 1) m = ρ (zeta (unitFrac m)) ^ ((1 : ℕ+) : ℕ) * T (dl 1) m := by
      refine h2.trans ?_
      show T (fockE ρ _ (dl 1)) m = _
      rw [fockE_dl, map_smul]; rfl
    have h4 : IsPrimitiveRoot (ρ (zeta (unitFrac m))) m :=
      (isPrimitiveRoot_zeta m.pos).map_of_injective ρ.toRingHom.injective
    rw [h4.pow_eq_one, PNat.one_coe, pow_one, ← sub_eq_zero, ← sub_mul] at h3
    refine (mul_eq_zero.1 h3).resolve_left fun h5 => ?_
    have h6 : (m : ℕ) ∣ 1 := h4.dvd_of_pow_eq_one 1 (by rw [pow_one]; exact (sub_eq_zero.1 h5).symm)
    exact hm (PNat.coe_eq_one_iff.1 (Nat.dvd_one.1 h6))
  refine ⟨T (dl 1) 1, ext_dl fun m => ?_⟩
  have h7 : T (dl 1) = T (dl 1) 1 • dl 1 := lp.ext (funext fun k => by
    show _ = T (dl 1) 1 * dl 1 k
    rw [dl_apply]
    split_ifs with h
    · rw [h, mul_one]
    · rw [h1 k h, mul_zero])
  have h8 := DFunLike.congr_fun (hμ m) (dl 1)
  have h9 : T (shiftUp m (dl 1)) = shiftUp m (T (dl 1)) := h8.symm
  rw [shiftUp_dl, mul_one] at h9
  rw [h9, h7, map_smul, shiftUp_dl, mul_one, ← h7]
  rfl

end BostConnes
