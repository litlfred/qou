import QOU.Transcendental.MathlibExt.BostConnes.KMS
import QOU.Transcendental.MathlibExt.BostConnes.Embeddings

/-!
# KMS states are scaling states

A KMS state `φ` of the rational Hecke algebra gives a scaling state `toPer e φ` on the periodic functions
(`isState_toPer`, `scales_toPer`), and it is determined by it (`toHecke_toPer`). With `isKMS_toHecke` this is
a bijection that preserves convex combinations, so the extreme points correspond
(`image_toHecke_extremePoints`).

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Per
open scoped ComplexOrder ComplexConjugate

variable {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H] [StarModule ℚ H] {μ : ℕ → H} {e : QmodZ → H}
variable {β : ℝ}

section toPer

variable {φ : H →ₗ[ℚ] ℂ} (B : HeckeBasis μ e)
include B

/-- Positivity on the squares `k̄ k`. -/
theorem toPer_sq_nonneg (hφ : ∀ (n : ℕ) (c : Fin n → ℂ) (x : Fin n → H),
    0 ≤ ∑ i, ∑ j, conj (c i) * c j * φ (star (x i) * x j)) (k : Per) : 0 ≤ toPer e φ (cj' k * k) := by
  set s := (waveBasis.repr k).support
  let en := s.equivFin
  let γ : Fin s.card → QmodZ := fun i => en.symm i
  let c : Fin s.card → ℂ := fun i => waveBasis.repr k (γ i)
  have hk : k = ∑ i, c i • wave (γ i) := by
    have h1 := waveBasis.linearCombination_repr k
    rw [Finsupp.linearCombination_apply, Finsupp.sum, ← Finset.sum_coe_sort] at h1
    rw [← h1]
    refine (Equiv.sum_comp en.symm fun x : s => waveBasis.repr k x • waveBasis (x : QmodZ)).symm.trans ?_
    exact Finset.sum_congr rfl fun i _ => by rw [waveBasis_apply]
  have h2 := positive_aux (toPer e φ) {(⟨(1, 1), one_pos, one_pos, rfl⟩ : RedPair)} (fun _ => 1)
    (fun i _ => wave (γ i)) c (fun i j => φ (star (e (γ i)) * e (γ j))) (fun i j => by
      rw [Finset.sum_singleton, one_mul, cj'_wave, ← wave_add, toPer_wave]
      beta_reduce
      rw [B.rel.e_star, ← B.rel.e_add])
  rw [Finset.sum_singleton, one_mul, ← hk] at h2
  rw [← h2]
  exact hφ _ c fun i => e (γ i)

/-- A state of the Hecke algebra restricts to a state on the periodic functions. -/
theorem isState_toPer' (h1 : φ 1 = 1) (hφ : ∀ (n : ℕ) (c : Fin n → ℂ) (x : Fin n → H),
    0 ≤ ∑ i, ∑ j, conj (c i) * c j * φ (star (x i) * x j)) : IsState (toPer e φ) where
  one := by rw [← wave_zero, toPer_wave, B.rel.e_zero, h1]
  nonneg h hh := by
    have h1 : h = cj' (comp (fun z => ((Real.sqrt z.re : ℝ) : ℂ)) h) *
        comp (fun z => ((Real.sqrt z.re : ℝ) : ℂ)) h := by
      ext x
      obtain ⟨h2, h3⟩ := Complex.nonneg_iff.1 (hh x)
      rw [mul_apply, cj', comp_apply, comp_apply, Complex.conj_ofReal, ← Complex.ofReal_mul,
        Real.mul_self_sqrt h2]
      exact Complex.ext rfl h3.symm
    rw [h1]
    exact toPer_sq_nonneg B hφ _

theorem isState_toPer (hφ : IsKMS μ e β φ) : IsState (toPer e φ) := isState_toPer' B hφ.one hφ.nonneg

theorem scales_toPer (hφ : IsKMS μ e β φ) : Scales β (toPer e φ) := by
  intro n hn h
  have h1 : ∀ γ, toPer e φ (shift n hn (wave γ)) = ((n : ℝ) ^ (-β) : ℝ) * toPer e φ (wave γ) := by
    intro γ
    have h2 : mon μ e n n γ = (n : ℚ)⁻¹ • ∑ δ ∈ divs n hn γ, mon μ e 1 1 δ := by
      have hX := B.rel.mon_reduce hn one_pos one_pos γ (finite_division n hn γ)
      rw [one_mul] at hX
      exact hX
    have h3 : mon μ e n 1 0 = μ n := by
      rw [mon, B.rel.mu_one, star_one, mul_one, B.rel.e_zero, mul_one]
    have h4 := hφ.kms n 1 hn one_pos 0 (e γ * star (μ n))
    rw [h3, mul_assoc, B.rel.isometry n hn, mul_one, Nat.cast_one, div_one, ← mul_assoc] at h4
    change φ (mon μ e n n γ) = _ at h4
    rw [toPer_wave, ← h4, h2, map_smul, map_sum, shift_wave, map_smul, map_sum, Rat.smul_def,
      smul_eq_mul]
    simp only [toPer_wave, mon_one_one B]
    push_cast
    rfl
  have h5 : (toPer e φ).comp (shift n hn) = (((n : ℝ) ^ (-β) : ℝ) : ℂ) • toPer e φ :=
    waveBasis.ext fun γ => by
      rw [waveBasis_apply]
      exact h1 γ
  exact LinearMap.congr_fun h5 h

/-- **A KMS state is determined by its values on `e(γ)`.** -/
theorem toHecke_toPer (hβ : 0 < β) (hφ : IsKMS μ e β φ) : toHecke B (toPer e φ) = φ := by
  refine B.basis.ext fun i => ?_
  rw [toHecke, Module.Basis.constr_basis, B.basis_apply, redMon]
  obtain ⟨⟨⟨a, b⟩, ha, hb, hab⟩, γ⟩ := i
  simp only at ha hb hab ⊢
  split_ifs with h
  · subst h
    have h1 : a = 1 := by simpa using hab
    subst h1
    rw [toPer_wave, mon_one_one B]
  · have h1 := hφ.kms a b ha hb γ 1
    rw [mul_one, one_mul] at h1
    have h2 : ((a : ℝ) / b) ^ (-β) ≠ 1 := by
      have hb0 : (0 : ℝ) < b := by exact_mod_cast hb
      have ha0 : (0 : ℝ) < a := by exact_mod_cast ha
      intro h3
      have h4 := Real.log_rpow (div_pos ha0 hb0) (-β)
      rw [h3, Real.log_one] at h4
      have h5 := (mul_eq_zero.1 h4.symm).resolve_left (neg_ne_zero.2 hβ.ne')
      rw [Real.log_div ha0.ne' hb0.ne', sub_eq_zero] at h5
      exact h (by exact_mod_cast Real.log_injOn_pos ha0 hb0 h5)
    have h3 : (1 - ((((a : ℝ) / b) ^ (-β) : ℝ) : ℂ)) * φ (mon μ e a b γ) = 0 := by
      rw [sub_mul, one_mul, ← h1, sub_self]
    exact ((mul_eq_zero.1 h3).resolve_left (sub_ne_zero.2 fun h4 => h2 (by exact_mod_cast h4.symm))).symm

theorem toPer_toHecke (F : Per →ₗ[ℂ] ℂ) : toPer e (toHecke B F) = F := by
  refine waveBasis.ext fun γ => ?_
  rw [waveBasis_apply, toPer_wave]
  have h1 := B.basis.constr_basis ℚ (fun i => if i.1.1.1 = i.1.1.2 then F (wave i.2) else 0)
    (⟨(1, 1), one_pos, one_pos, rfl⟩, γ)
  rw [B.basis_apply, redMon] at h1
  simp only at h1
  rw [mon_one_one B] at h1
  exact h1

/-! ### Extreme points -/

theorem toHecke_combination (a b : ℝ) (F G : Per →ₗ[ℂ] ℂ) :
    toHecke B (a • F + b • G) = a • toHecke B F + b • toHecke B G := by
  refine B.basis.ext fun i => ?_
  rw [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply]
  simp only [toHecke, Module.Basis.constr_basis]
  split_ifs <;> simp

omit B [StarRing H] [StarModule ℚ H] in
theorem toPer_combination (a b : ℝ) (φ ψ : H →ₗ[ℚ] ℂ) :
    toPer e (a • φ + b • ψ) = a • toPer e φ + b • toPer e ψ := by
  refine waveBasis.ext fun γ => ?_
  rw [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply, waveBasis_apply]
  simp only [toPer_wave, LinearMap.add_apply, LinearMap.smul_apply]

omit B in
/-- The set of KMS states. -/
def kmsStates (μ : ℕ → H) (e : QmodZ → H) (β : ℝ) : Set (H →ₗ[ℚ] ℂ) := {φ | IsKMS μ e β φ}

theorem toHecke_mem_extremePoints (hβ : 0 < β) {F : Per →ₗ[ℂ] ℂ}
    (hF : F ∈ (scalingStates β).extremePoints ℝ) :
    toHecke B F ∈ (kmsStates μ e β).extremePoints ℝ := by
  obtain ⟨h1, h2⟩ := mem_extremePoints_iff_left.1 hF
  refine mem_extremePoints_iff_left.2 ⟨isKMS_toHecke B h1.1 h1.2, fun φ hφ ψ hψ h => ?_⟩
  obtain ⟨a, b, ha, hb, hab, h3⟩ := h
  have h4 := h2 _ ⟨isState_toPer B hφ, scales_toPer B hφ⟩ _ ⟨isState_toPer B hψ, scales_toPer B hψ⟩
    ⟨a, b, ha, hb, hab, by rw [← toPer_combination, h3, toPer_toHecke]⟩
  rw [← h4, toHecke_toPer B hβ hφ]

theorem toPer_mem_extremePoints (hβ : 0 < β) {φ : H →ₗ[ℚ] ℂ}
    (h : φ ∈ (kmsStates μ e β).extremePoints ℝ) :
    toPer e φ ∈ (scalingStates β).extremePoints ℝ := by
  obtain ⟨h1, h2⟩ := mem_extremePoints_iff_left.1 h
  refine mem_extremePoints_iff_left.2 ⟨⟨isState_toPer B h1, scales_toPer B h1⟩, fun F hF G hG h => ?_⟩
  obtain ⟨a, b, ha, hb, hab, h3⟩ := h
  have h4 := h2 _ (isKMS_toHecke B hF.1 hF.2) _ (isKMS_toHecke B hG.1 hG.2)
    ⟨a, b, ha, hb, hab, by rw [← toHecke_combination, h3, toHecke_toPer B hβ h1]⟩
  rw [← h4, toPer_toHecke]

/-- **The extreme KMS states for `β > 1`** are the ones of the embeddings. -/
theorem range_toHecke_gibbsPt (hβ : 1 < β) :
    Set.range (fun ρ => toHecke B (gibbsPt hβ ρ)) = (kmsStates μ e β).extremePoints ℝ := by
  have hβ0 : 0 < β := one_pos.trans hβ
  refine Set.Subset.antisymm ?_ fun φ hφ => ?_
  · rintro _ ⟨ρ, rfl⟩
    exact toHecke_mem_extremePoints B hβ0 (range_gibbsPt hβ ▸ Set.mem_range_self ρ)
  · have h1 := toPer_mem_extremePoints B hβ0 hφ
    rw [← range_gibbsPt hβ] at h1
    obtain ⟨ρ, h2⟩ := h1
    exact ⟨ρ, by simp only [h2]; exact toHecke_toPer B hβ0 (mem_extremePoints_iff_left.1 hφ).1⟩

theorem toHecke_e (F : Per →ₗ[ℂ] ℂ) (γ : QmodZ) : toHecke B F (e γ) = F (wave γ) := by
  rw [← toPer_wave, toPer_toHecke]

end toPer

end BostConnes
