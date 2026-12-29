import QOU.MathlibExt.FunctionFieldGenus.Valuations
import Mathlib.RingTheory.Derivation.Basic

/-!
# Derivations at a place with residue field `k`

Let `ν` be a normalised discrete valuation of a field `K ⊇ k`, trivial on `k`, whose residue
field is `k`, and let `D` be a nonzero `k`-derivation of `K` with `ν (D w) ≥ -B` for every `w` of
non-negative value. Let `π` be a uniformizer.

* `exists_expand`: for every `N`, `D u = q · D π + π ^ N · D w` with `q, w` integral, whenever
  `u` is integral: expand `u` in powers of `π`.
* `deriv_unif_ne_zero`: `D π ≠ 0`.
* `div_deriv_unif_mem`: **`D u / D π` is integral whenever `u` is.**
* `ord_deriv`: in characteristic `0`, if `ν t ≠ 0` then `D t ≠ 0` and
  `ν (D t) = ν t - 1 + ν (D π)`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace RiemannRoch

namespace IsNormVal

variable {k K : Type*} [Field k] [Field K] [Algebra k K] {ν : K → ℤ} (h : IsNormVal ν)

/-- `ν` is trivial on the constants. -/
def TrivialOn (ν : K → ℤ) (k : Type*) [CommRing k] [IsDomain k] [Algebra k K] : Prop :=
  ∀ c : k, c ≠ 0 → ν (algebraMap k K c) = 0

/-- The residue field of `ν` is `k`. -/
def ResidueIs (ν : K → ℤ) (k : Type*) [CommRing k] [IsDomain k] [Algebra k K] : Prop :=
  ∀ u : K, (u = 0 ∨ 0 ≤ ν u) → ∃ c : k, u - algebraMap k K c = 0 ∨ 1 ≤ ν (u - algebraMap k K c)

/-- `D` lowers the value of integral elements by at most `B`. -/
def BoundedBelow (ν : K → ℤ) (D : Derivation k K K) : Prop :=
  ∃ B : ℤ, ∀ w : K, (w = 0 ∨ 0 ≤ ν w) → D w = 0 ∨ -B ≤ ν (D w)

include h

theorem mem_of_nonneg {x : K} (hx : x = 0 ∨ 0 ≤ ν x) : x ∈ h.valRing := (h.mem_valRing).2 hx

theorem nonneg_of_mem {x : K} (hx : x ∈ h.valRing) : x = 0 ∨ 0 ≤ ν x := (h.mem_valRing).1 hx

theorem ne_zero_of_ord {x : K} {n : ℤ} (hx : ν x = n) (hn : n ≠ ν 0) : x ≠ 0 := by
  rintro rfl; exact hn hx.symm

variable {D : Derivation k K K} {π : K} (hπ : ν π = 1) (hπ0 : π ≠ 0)

include hπ hπ0

/-- The integral elements are `c + π w`. -/
theorem exists_residue (hres : ResidueIs ν k) {w : K} (hw : w ∈ h.valRing) :
    ∃ c : k, ∃ w' ∈ h.valRing, w = algebraMap k K c + π * w' := by
  obtain ⟨c, hc⟩ := hres w (h.nonneg_of_mem hw)
  refine ⟨c, π⁻¹ * (w - algebraMap k K c), h.mem_of_nonneg ?_, by
    linear_combination (-(w - algebraMap k K c)) * mul_inv_cancel₀ hπ0⟩
  rcases hc with hc | hc
  · left; rw [hc, mul_zero]
  · by_cases h0 : w - algebraMap k K c = 0
    · left; rw [h0, mul_zero]
    · right; rw [h.mul _ _ (inv_ne_zero hπ0) h0, h.inv hπ0, hπ]; omega

/-- **Expansion in powers of `π`.** -/
theorem exists_expand (hres : ResidueIs ν k) (N : ℕ) {u : K} (hu : u ∈ h.valRing) :
    ∃ q ∈ h.valRing, ∃ w ∈ h.valRing, D u = q * D π + π ^ N * D w := by
  induction N with
  | zero => exact ⟨0, h.valRing.zero_mem, u, hu, by ring⟩
  | succ N ih =>
    obtain ⟨q, hq, w, hw, e⟩ := ih
    obtain ⟨c, w', hw', rfl⟩ := h.exists_residue hπ hπ0 hres hw
    have hπm : π ∈ h.valRing := h.mem_of_nonneg (Or.inr (by rw [hπ]; omega))
    refine ⟨q + π ^ N * w', add_mem hq (mul_mem (pow_mem hπm _) hw'),
      w', hw', ?_⟩
    rw [e, D.map_add, D.map_algebraMap, zero_add, D.leibniz, smul_eq_mul, smul_eq_mul]
    ring

theorem deriv_eq_zero_of_mem (hres : ResidueIs ν k) (hB : BoundedBelow ν D) (hD : D π = 0)
    {u : K} (hu : u ∈ h.valRing) : D u = 0 := by
  obtain ⟨B, hB⟩ := hB
  by_contra hne
  obtain ⟨q, -, w, hw, e⟩ := h.exists_expand hπ hπ0 (D := D) hres (ν (D u) + B + 1).toNat hu
  rw [hD, mul_zero, zero_add] at e
  have hw0 : D w ≠ 0 := by rintro h0; rw [h0, mul_zero] at e; exact hne e
  have h1 := h.mul _ _ (pow_ne_zero (ν (D u) + B + 1).toNat hπ0) hw0
  rw [← e, h.pow hπ0, hπ] at h1
  have h2 := (hB w (h.nonneg_of_mem hw)).resolve_left hw0
  omega

/-- **`D π ≠ 0`.** -/
theorem deriv_unif_ne_zero (hres : ResidueIs ν k) (hB : BoundedBelow ν D) (hDne : ∃ y, D y ≠ 0) :
    D π ≠ 0 := by
  intro hD
  obtain ⟨y, hy⟩ := hDne
  rcases h.valRing.mem_or_inv_mem y with hm | hm
  · exact hy (h.deriv_eq_zero_of_mem hπ hπ0 hres hB hD hm)
  · have := h.deriv_eq_zero_of_mem hπ hπ0 hres hB hD hm
    rw [Derivation.leibniz_inv, smul_eq_mul] at this
    have hy0 : y ≠ 0 := by rintro rfl; exact hy (by simp)
    exact hy ((mul_eq_zero.1 this).resolve_left (neg_ne_zero.2 (pow_ne_zero _ (inv_ne_zero hy0))))

/-- **`D / D π` keeps the integral elements.** -/
theorem div_deriv_unif_mem (hres : ResidueIs ν k) (hB : BoundedBelow ν D) (hDne : ∃ y, D y ≠ 0)
    {u : K} (hu : u ∈ h.valRing) : D u / D π ∈ h.valRing := by
  have hD := h.deriv_unif_ne_zero hπ hπ0 hres hB hDne
  obtain ⟨B, hB'⟩ := hB
  set N := (B + ν (D π)).toNat
  obtain ⟨q, hq, w, hw, e⟩ := h.exists_expand hπ hπ0 (D := D) hres N hu
  have : D u / D π = q + π ^ N * D w / D π := by
    rw [e]; simp only [div_eq_mul_inv]; linear_combination q * mul_inv_cancel₀ hD
  rw [this]
  refine add_mem hq (h.mem_of_nonneg ?_)
  by_cases hw0 : D w = 0
  · left; rw [hw0, mul_zero, zero_div]
  right
  have hpw : π ^ N * D w ≠ 0 := mul_ne_zero (pow_ne_zero _ hπ0) hw0
  rw [div_eq_mul_inv, h.mul _ _ hpw (inv_ne_zero hD), h.mul _ _ (pow_ne_zero _ hπ0) hw0,
    h.pow hπ0, hπ, h.inv hD]
  have := (hB' w (h.nonneg_of_mem hw)).resolve_left hw0
  omega

theorem ord_natCast (htriv : TrivialOn ν k) [CharZero k] {n : ℕ} (hn : n ≠ 0) :
    ν (n : K) = 0 := by
  have : (n : K) = algebraMap k K (n : k) := by simp
  rw [this]; exact htriv _ (Nat.cast_ne_zero.2 hn)

/-- **The order of a derivative.** -/
theorem ord_deriv_of_pos [CharZero k] (htriv : TrivialOn ν k) (hres : ResidueIs ν k)
    (hB : BoundedBelow ν D) (hDne : ∃ y, D y ≠ 0) {t : K} (ht : t ≠ 0) (hpos : 0 < ν t) :
    D t ≠ 0 ∧ ν (D t) = ν t - 1 + ν (D π) := by
  have hD := h.deriv_unif_ne_zero hπ hπ0 hres hB hDne
  haveI : CharZero K := charZero_of_injective_algebraMap (algebraMap k K).injective
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ν t = n + 1 := ⟨(ν t - 1).toNat, by omega⟩
  set w := t / π ^ (n + 1) with hw_def
  have hpn : π ^ (n + 1) ≠ 0 := pow_ne_zero _ hπ0
  have hw0 : w ≠ 0 := div_ne_zero ht hpn
  have hνw : ν w = 0 := by
    rw [hw_def, div_eq_mul_inv, h.mul _ _ ht (inv_ne_zero hpn), h.inv hpn, h.pow hπ0, hπ, hn]
    push_cast; ring
  have hwm : w ∈ h.valRing := h.mem_of_nonneg (Or.inr hνw.ge)
  have ht' : t = π ^ (n + 1) * w := by
    rw [hw_def, div_eq_mul_inv]; linear_combination (-t) * mul_inv_cancel₀ hpn
  set E := D w / D π
  have hE : E ∈ h.valRing := h.div_deriv_unif_mem hπ hπ0 hres hB hDne hwm
  have key : D t = π ^ n * ((((n + 1 : ℕ) : K) * w + π * E)) * D π := by
    rw [ht', D.leibniz, D.leibniz_pow, nsmul_eq_mul, Nat.add_sub_cancel]
    simp only [E, smul_eq_mul, div_eq_mul_inv]
    linear_combination (-(π ^ (n + 1) * D w)) * mul_inv_cancel₀ hD
  have hc : ν (((n + 1 : ℕ) : K) * w) = 0 := by
    have hn0 : ((n + 1 : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.2 (Nat.succ_ne_zero n)
    rw [h.mul _ _ hn0 hw0, h.ord_natCast hπ hπ0 htriv (Nat.succ_ne_zero n), hνw, add_zero]
  have hc0 : ((n + 1 : ℕ) : K) * w ≠ 0 :=
    mul_ne_zero (Nat.cast_ne_zero.2 (Nat.succ_ne_zero n)) hw0
  have hsum : ((n + 1 : ℕ) : K) * w + π * E ≠ 0 ∧ ν (((n + 1 : ℕ) : K) * w + π * E) = 0 := by
    by_cases hE0 : E = 0
    · rw [hE0, mul_zero, add_zero]; exact ⟨hc0, hc⟩
    have hlt : ν (((n + 1 : ℕ) : K) * w) < ν (π * E) := by
      rw [hc, h.mul _ _ hπ0 hE0, hπ]
      have := (h.nonneg_of_mem hE).resolve_left hE0
      omega
    have := h.add_eq hc0 (mul_ne_zero hπ0 hE0) hlt
    exact ⟨this.1, this.2.trans hc⟩
  have hne : D t ≠ 0 := by
    rw [key]; exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ hπ0) hsum.1) hD
  refine ⟨hne, ?_⟩
  rw [key, h.mul _ _ (mul_ne_zero (pow_ne_zero _ hπ0) hsum.1) hD,
    h.mul _ _ (pow_ne_zero _ hπ0) hsum.1, h.pow hπ0, hπ, hsum.2, hn]
  ring

/-- **The order of a derivative**, for `ν t ≠ 0` of either sign. -/
theorem ord_deriv [CharZero k] (htriv : TrivialOn ν k) (hres : ResidueIs ν k)
    (hB : BoundedBelow ν D) (hDne : ∃ y, D y ≠ 0) {t : K} (ht : t ≠ 0) (hne : ν t ≠ 0) :
    D t ≠ 0 ∧ ν (D t) = ν t - 1 + ν (D π) := by
  rcases lt_or_gt_of_ne hne with hneg | hpos
  · have hti : t⁻¹ ≠ 0 := inv_ne_zero ht
    have hνi : ν t⁻¹ = -ν t := h.inv ht
    obtain ⟨h1, h2⟩ := h.ord_deriv_of_pos hπ hπ0 htriv hres hB hDne hti (by omega)
    rw [Derivation.leibniz_inv, smul_eq_mul] at h1 h2
    have hsq : -t⁻¹ ^ 2 ≠ 0 := neg_ne_zero.2 (pow_ne_zero _ hti)
    have hDt : D t ≠ 0 := fun h0 => h1 (by rw [h0, mul_zero])
    refine ⟨hDt, ?_⟩
    rw [h.mul _ _ hsq hDt, h.neg (pow_ne_zero _ hti), h.pow hti, hνi] at h2
    push_cast at h2
    omega
  · exact h.ord_deriv_of_pos hπ hπ0 htriv hres hB hDne ht hpos

end IsNormVal

end RiemannRoch
