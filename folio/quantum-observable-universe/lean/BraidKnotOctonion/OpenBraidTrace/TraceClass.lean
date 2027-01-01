import BraidKnotOctonion.OpenBraidTrace.Curve
import BraidKnotOctonion.OpenBraidTrace.Fan

/-!
# The class of the open trace is the class of the bundle

At a saddle point of the open trace of `σ₀ⁿ σ₁⁻¹`, the four terms of the trace add up to half the sum over the `n + 1`
tetrahedra of the punctured-torus bundle `RⁿL`, for every `n ≥ 1`. The saddle equations are hypotheses here.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

variable {F G : Type*} [Field F] [AddCommGroup G] {L : F → G}

/-- **The saddle points lie on one curve**, whatever `n` is. The coordinates are the quotients of the four shapes. Only
the equations of the summation colour and of the colour `f` are used. -/
theorem saddle_coords {E A Z : F} (hE : E ≠ 0) (hA : A ≠ 0) (hZ : Z ≠ 0)
    (hz1 : 1 - Z / E ≠ 0) (hz2 : 1 - Z / A ≠ 0) (hz3 : 1 - Z / (E * A) ≠ 0)
    (ez : (1 - Z) * (1 - Z / (E * A)) = -((1 - Z / E) * (1 - Z / A)))
    (ea : (1 - Z / A) ^ 4 = -A * E ^ 2 * (1 - Z / (E * A)) ^ 4)
    (hS : (1 - Z / A) ^ 2 ≠ E * (1 - Z / (E * A)) ^ 2) {g : F}
    (hg : g * (E * (1 - Z / E) * (1 - Z / (E * A))) = (1 - Z / A) ^ 2) :
    ∃ c t u S : F, c = 1 - Z / (E * A) ∧ u * c = 1 - Z / E ∧ t * c = 1 - Z / A ∧ t ≠ 0 ∧ u ≠ 0 ∧ S ≠ 0 ∧ S ≠ 1 ∧
      1 - c ≠ 0 ∧ 1 - Z = -(u * t * c) ∧ S * E = t ^ 2 ∧ A = -S ^ 2 ∧ g * u = S ∧ 1 - t * c = E * (1 - c) ∧
      S = -(t * g + t + 1) ∧ g * (1 - t) * (t * g + t + 1) = 1 + t ∧ E * (g * (g + 1)) = 1 - g ∧
      Z * (S + t) = t * (1 + t) := by
  -- the four shapes in terms of `c = 1 - Z / (E A)`, `u` and `t`
  obtain ⟨c, hc⟩ : ∃ c, c = 1 - Z / (E * A) := ⟨_, rfl⟩
  obtain ⟨t, htc⟩ : ∃ t, t * c = 1 - Z / A := ⟨(1 - Z / A) / c, div_mul_cancel₀ _ (hc ▸ hz3)⟩
  obtain ⟨u, huc⟩ : ∃ u, u * c = 1 - Z / E := ⟨(1 - Z / E) / c, div_mul_cancel₀ _ (hc ▸ hz3)⟩
  rw [← hc] at hz3 ez ea hS hg
  rw [← htc] at hz2 ez ea hS hg
  rw [← huc] at hz1 ez hg
  have ht : t ≠ 0 := left_ne_zero_of_mul hz2
  have hu : u ≠ 0 := left_ne_zero_of_mul hz1
  have hP : 1 - Z = -(u * t * c) := by
    apply mul_right_cancel₀ hz3; rw [ez]; ring
  have hA2 : A * E ^ 2 = -t ^ 4 := by
    apply mul_right_cancel₀ (pow_ne_zero 4 hz3); linear_combination ea
  obtain ⟨S, hSd⟩ : ∃ S, S * E = t ^ 2 := ⟨t ^ 2 / E, by field_simp⟩
  have hS0 : S ≠ 0 := by rintro rfl; rw [zero_mul] at hSd; exact pow_ne_zero 2 ht hSd.symm
  have hAS : A = -S ^ 2 := by
    apply mul_right_cancel₀ (pow_ne_zero 2 hE); rw [hA2]; linear_combination (S * E + t ^ 2) * hSd
  have hS1 : S ≠ 1 := by rintro rfl; apply hS; rw [mul_pow, ← hSd]; ring
  have hgS : g * u = S := by
    apply mul_right_cancel₀ (mul_ne_zero hE (pow_ne_zero 2 hz3))
    linear_combination hg - c ^ 2 * hSd
  have hZc : Z = E * A * (1 - c) := by rw [hc]; field_simp; ring
  have h1 : 1 - u * c = A * (1 - c) := by rw [huc, hc]; field_simp; ring
  have h2 : 1 - t * c = E * (1 - c) := by rw [htc, hc]; field_simp; ring
  have h3 : 1 - c ≠ 0 := by rintro h; rw [h, mul_zero] at hZc; exact hZ hZc
  have h4 : 1 - E * A * (1 - c) = -(u * t * c) := by rw [← hZc, hP]
  -- clear `E` and `A`
  have e2 : S - t ^ 2 + c * (t ^ 2 - S * t) = 0 := by linear_combination S * h2 + (1 - c) * hSd
  have e1 : 1 - u * c + S ^ 2 * (1 - c) = 0 := by rw [h1, hAS]; ring
  have e4 : 1 + t ^ 2 * S * (1 - c) + u * t * c = 0 := by
    linear_combination h4 + (1 - c) * (E * hAS - S * hSd)
  have hd : t ^ 2 - S * t ≠ 0 := by
    intro h
    rw [h, mul_zero, add_zero] at e2
    have : t * (t - S) = 0 := by linear_combination h
    rcases mul_eq_zero.1 this with h' | h'
    · exact ht h'
    · have h'' : S * (S - 1) = 0 := by rw [sub_eq_zero.1 h'] at e2; linear_combination -e2
      rcases mul_eq_zero.1 h'' with h5 | h5
      · exact hS0 h5
      · exact hS1 (sub_eq_zero.1 h5)
  have C : S ^ 2 * t - S ^ 2 + S * t ^ 2 - S + t ^ 2 + t = 0 := by
    apply (mul_eq_zero.1 (_ : t * (S - 1) * (S ^ 2 * t - S ^ 2 + S * t ^ 2 - S + t ^ 2 + t) = 0)).resolve_left
    · exact mul_ne_zero ht (sub_ne_zero.2 hS1)
    · linear_combination -(S * t * (S + t)) * e2 - (t ^ 2 - S * t) * (t * e1 + e4)
  have hU : u = S - S * t - t := by
    apply mul_right_cancel₀ hz3; apply mul_right_cancel₀ hd
    linear_combination -(t ^ 2 - S * t) * e1 - (S ^ 2 + (S - S * t - t)) * e2 + (t - S) * C
  have hgS' : S = -(t * g + t + 1) := by
    apply mul_right_cancel₀ hu; linear_combination t * hgS + (t + 1 + S) * hU - C
  have hK : g * (1 - t) * (t * g + t + 1) = 1 + t := by
    apply mul_right_cancel₀ hu
    linear_combination (g * (1 - t) * u) * hgS' - (1 - t) * S * hgS - (1 + t) * hU + C
  have hEg : E * (g * (g + 1)) = 1 - g := by
    apply mul_right_cancel₀ (mul_ne_zero hS0 (pow_ne_zero 2 hu))
    linear_combination u ^ 2 * g * (g + 1) * hSd + (t ^ 2 * (g * u + S + u) + S * u) * hgS +
      S * (t ^ 2 - (u + (S - S * t - t)) + S) * hU - S * t * C
  have hkZ : Z * (S + t) = t * (1 + t) := by
    apply mul_right_cancel₀ hd
    linear_combination (S + t) * (t ^ 2 - S * t) * (hZc + (1 - c) * E * hAS - (1 - c) * S * hSd) +
      t ^ 2 * (S - 1) * C + t ^ 2 * S * (S + t) * e2
  exact ⟨c, t, u, S, hc, huc, htc, ht, hu, hS0, hS1, h3, hP, hSd, hAS, hgS, h2, hgS', hK, hEg, hkZ⟩

/-- **On the curve, the equation of the colour `e` says `(-E)ⁿ = g⁴`.** -/
theorem saddle_pow {n : ℕ} {E A Z g c u S : F} (hz3 : c ≠ 0) (hu : u ≠ 0) (hc : c = 1 - Z / (E * A))
    (huc : u * c = 1 - Z / E) (hAS : A = -S ^ 2) (hgS : g * u = S)
    (ee : (-E) ^ n * (1 - Z / E) ^ 4 = A ^ 2 * (1 - Z / (E * A)) ^ 4) : (-E) ^ n = g ^ 4 := by
  rw [← hc, ← huc] at ee
  apply mul_right_cancel₀ (pow_ne_zero 4 (mul_ne_zero hu hz3))
  rw [ee, hAS, mul_pow u c, ← hgS]; ring

/-- **The class of the saddle of the open trace of `σ₀ⁿ σ₁⁻¹` is the class of the bundle `RⁿL`.** -/
theorem trace_eq_bundle (hL : IsDilog L) {n : ℕ} (hn : 1 ≤ n) {E A Z : F} (hE : E ≠ 0) (hA : A ≠ 0) (hZ : Z ≠ 0)
    (hz0 : 1 - Z ≠ 0) (hz1 : 1 - Z / E ≠ 0) (hz2 : 1 - Z / A ≠ 0) (hz3 : 1 - Z / (E * A) ≠ 0)
    (hE1 : E ≠ 1)
    (ez : (1 - Z) * (1 - Z / (E * A)) = -((1 - Z / E) * (1 - Z / A)))
    (ee : (-E) ^ n * (1 - Z / E) ^ 4 = A ^ 2 * (1 - Z / (E * A)) ^ 4)
    (ea : (1 - Z / A) ^ 4 = -A * E ^ 2 * (1 - Z / (E * A)) ^ 4)
    (hS : (1 - Z / A) ^ 2 ≠ E * (1 - Z / (E * A)) ^ 2) {g : F}
    (hg : g * (E * (1 - Z / E) * (1 - Z / (E * A))) = (1 - Z / A) ^ 2)
    (hT1 : -E ≠ 1) (hg1 : g ^ 2 ≠ 1) (hfan : ∀ i ≤ n, (-E) ^ i ≠ -g ^ 2) :
    ∑ i ∈ Finset.range (n - 1), L (fanShape (-E) ((-E) ^ i * (E / g ^ 2))) + (2 : ℤ) • L ((g ^ 2 - 1) / (g ^ 2 + g - 1)) =
      (2 : ℤ) • (L Z - L (Z / E) - L (Z / A) + L (Z / (E * A))) := by
  obtain ⟨c, t, u, S, hc, huc, htc, ht, hu, hS0, hS1, h3, hP, hSd, hAS, hgS, h2, hgS', hK, hEg, hkZ⟩ :=
    saddle_coords hE hA hZ hz1 hz2 hz3 ez ea hS hg
  rw [← hc] at hz3
  rw [← htc] at hz2
  rw [← huc] at hz1
  have hk : S + t ≠ 0 := by
    intro h; rw [h, mul_zero] at hkZ
    have h5 := (mul_eq_zero.1 hkZ.symm).resolve_left ht
    exact hS1 (by linear_combination h - h5)
  have hn0 : 1 + t ≠ 0 := by
    intro h; rw [h, mul_zero] at hkZ
    have h5 := (mul_eq_zero.1 hkZ).resolve_right hk
    exact hZ h5
  have ht1 : 1 - t ≠ 0 := by
    intro h
    have h5 : (1 - c) * (1 - E) = 0 := by linear_combination h2 - c * h
    exact (mul_ne_zero h3 (sub_ne_zero.2 hE1.symm)) h5
  have hg0 : g ≠ 0 := by rintro rfl; rw [zero_mul] at hgS; exact hS0 hgS.symm
  have hm : g - 1 ≠ 0 := by
    intro h; apply hg1; rw [sub_eq_zero.1 h]; ring
  have hp1 : g + 1 ≠ 0 := by
    intro h; apply hg1; linear_combination (g - 1) * h
  have hG1 : g ^ 2 + 1 ≠ 0 := by
    intro h; apply hfan 0 (by omega); rw [pow_zero]; linear_combination h
  have hEG : g ^ 2 - E ≠ 0 := by
    intro h; apply hfan 1 hn; rw [pow_one]; linear_combination h
  have hE' : E = (1 - g) / (g * (g + 1)) := by rw [← hEg]; field_simp
  have hq : g ^ 2 + g - 1 ≠ 0 := by
    intro h; apply hEG
    apply mul_right_cancel₀ (mul_ne_zero hg0 hp1)
    linear_combination (g ^ 2 + 1) * h - hEg
  have hT1' : 1 + E ≠ 0 := by intro h; apply hT1; linear_combination -h
  have main := curve hL (t := t) (g := g) (S := S) (p := Z) (P := 1 - Z) (t1 := 1 - t) (q := g ^ 2 + g - 1)
    (m := g - 1) (k := t * g + 1) (n := 1 + t) ht hg0 hS0 hz0 ht1 hq hm
    (by intro h; apply hk; linear_combination hgS' - h) hn0 hgS' rfl rfl rfl rfl rfl
    (by rw [← neg_div, eq_div_iff (by intro h; apply hk; linear_combination hgS' - h)]
        linear_combination -hkZ + Z * hgS') rfl hK
  have lZ : L (1 - Z) = -L Z := orb_co hL rfl hZ hz0 rfl
  have hc1 : Z / (E * A) = 1 - c := by rw [hc]; ring
  have lE : L (-(t / (1 - Z))) = L (Z / E) :=
    orb_coinv hL huc.symm (div_ne_zero hZ hE) hz1 (by rw [hP]; field_simp)
  have lA : L (-((g * (1 - Z)) / S)) = -L (Z / A) :=
    orb_co hL htc.symm (div_ne_zero hZ hA) hz2 (by rw [hP, ← hgS]; field_simp)
  have hEA : E * A = -(S * t ^ 2) := by linear_combination E * hAS - S * hSd
  have lC : L (-((g * t * (1 - Z)) / Z)) = L (Z / (E * A)) :=
    orb_q hL (w := c) (by rw [hc]) (div_ne_zero hZ (mul_ne_zero hE hA)) hz3
      (by rw [hP, hEA, ← hgS]; field_simp)
  have hm' : 1 - g ≠ 0 := fun h => hm (by linear_combination -h)
  have hSE : S = t ^ 2 / E := by rw [← hSd]; field_simp
  have r1 : 1 - 1 / ((g ^ 2 + g - 1) / (g - 1)) = g ^ 2 / (g ^ 2 + g - 1) := by
    rw [one_div_div, eq_div_iff hq, sub_mul, div_mul_cancel₀ _ hq]; ring
  have v2 : -(S / (t ^ 2 * ((g ^ 2 + g - 1) / (g - 1)))) = g * (g + 1) / (g ^ 2 + g - 1) := by
    rw [hSE, hE']; field_simp; ring
  have r2 : 1 - g * (g + 1) / (g ^ 2 + g - 1) = -1 / (g ^ 2 + g - 1) := by
    rw [eq_div_iff hq, sub_mul, div_mul_cancel₀ _ hq]; ring
  have v3 : -(S / (t ^ 2 * (g / (g ^ 2 + g - 1)) * ((g ^ 2 + g - 1) / (g - 1)) ^ 2)) =
      (g ^ 2 - 1) / (g ^ 2 + g - 1) := by rw [hSE, hE']; field_simp; ring
  rw [v2, v3, lZ, lE, lA, lC] at main
  have hTn : (-E) ^ n = g ^ 4 := saddle_pow hz3 hu hc huc hAS hgS ee
  have hX1 : (-E) ^ (n - 1) * (E / g ^ 2) = -g ^ 2 := by
    obtain ⟨j, rfl⟩ : ∃ j, n = j + 1 := ⟨n - 1, by omega⟩
    rw [Nat.add_sub_cancel, ← mul_div_assoc, div_eq_iff (pow_ne_zero 2 hg0)]
    rw [pow_succ] at hTn; linear_combination -hTn
  have hE0 : -E ≠ 0 := neg_ne_zero.2 hE
  have hX0 : E / g ^ 2 ≠ 0 := div_ne_zero hE (pow_ne_zero 2 hg0)
  have fan := fan_sum hL hE0 hT1 hX0
    (by intro h; apply hfan 0 (by omega); rw [pow_zero]
        apply mul_left_cancel₀ hE; field_simp at h; linear_combination -h) (n - 1)
    (fun i hi h => hfan (i + 1) (by omega) (by
      rw [pow_succ]; field_simp at h; linear_combination h))
  rw [fan, hX1]
  have k1 : 1 - E / g ^ 2 = (g ^ 2 + 1) * (g ^ 2 + g - 1) / (g ^ 3 * (g + 1)) := by
    rw [hE', eq_div_iff (by simp [*])]; field_simp; ring
  have k2 : -E - E / g ^ 2 = (g ^ 2 + 1) * (g - 1) / (g ^ 3 * (g + 1)) := by
    rw [hE', eq_div_iff (by simp [*])]; field_simp; ring
  have k3 : E / g ^ 2 / -E - E / g ^ 2 = -(g ^ 2 + 1) / (g ^ 3 * (g + 1)) := by
    have : E / g ^ 2 / -E = -1 / g ^ 2 := by field_simp
    rw [this, hE', eq_div_iff (by simp [*])]; field_simp; ring
  have k4 : -E - -g ^ 2 = (g ^ 2 + 1) * (g ^ 2 + g - 1) / (g * (g + 1)) := by
    rw [hE', eq_div_iff (by simp [*])]; field_simp; ring
  have k5 : -g ^ 2 / -E - -g ^ 2 = g ^ 2 * (g ^ 2 + 1) / (1 - g) := by
    have : -g ^ 2 / -E = g ^ 2 * (g * (g + 1)) / (1 - g) := by
      rw [neg_div_neg_eq, hE', div_div_eq_mul_div]
    rw [this, eq_div_iff hm', sub_mul, div_mul_cancel₀ _ hm']; ring
  have a1 : L ((1 - E / g ^ 2) / (-E - E / g ^ 2)) = -L (1 / ((g ^ 2 + g - 1) / (g - 1))) :=
    orb_inv hL r1 (by simp [*]) (by simp [*]) (by rw [k1, k2]; field_simp)
  have a2 : L ((1 - E / g ^ 2) / (E / g ^ 2 / -E - E / g ^ 2)) = L (g * (g + 1) / (g ^ 2 + g - 1)) :=
    orb_coinv hL r2 (by simp [*]) (by simp [*]) (by
      have hq' : g * (g + 1) - 1 ≠ 0 := by intro h; apply hq; linear_combination h
      rw [k1, k3]; field_simp)
  have b1 : (1 - -g ^ 2) / (-E - -g ^ 2) = g * (g + 1) / (g ^ 2 + g - 1) := by
    rw [k4, sub_neg_eq_add, add_comm]; field_simp
  have b2 : L ((1 - -g ^ 2) / (-g ^ 2 / -E - -g ^ 2)) = -L (1 / ((g ^ 2 + g - 1) / (g - 1))) :=
    orb_qinv hL r1 (by simp [*]) (by simp [*]) (by
      rw [k5, sub_neg_eq_add, add_comm, show (1 : F) - g = -(g - 1) by ring]
      have hq' : g * (g + 1) - 1 ≠ 0 := by intro h; apply hq; linear_combination h
      field_simp)
  rw [edge, edge, a1, a2, b1, b2]
  linear_combination (norm := module) (-1 : ℤ) • main

end BraidKnotOctonion.OpenBraidTrace
