import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ImaginarySum.CosFNonpos

/-!
# The sum for imaginary parameters: `sumF_bounds`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `sumF_bounds`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

variable {b y : ℝ}

/-- The sum of the partial products of `cosF b ((j + 1) h)`, with `h = (2π + b)/N`. -/
noncomputable def sumF (b : ℝ) (N : ℕ) : ℝ := ∑ k ∈ Finset.range N, ∏ j ∈ Finset.range k,
  cosF b (((j : ℝ) + 1) * ((2 * Real.pi + b) / N))

/-- The largest partial product. -/
noncomputable def topProd (b y : ℝ) (N : ℕ) : ℝ :=
  ∏ j ∈ Finset.range ⌊y / ((2 * Real.pi + b) / N)⌋₊,
    cosF b (((j : ℝ) + 1) * ((2 * Real.pi + b) / N))

/-- **The sum is as large as its largest partial product.** -/
theorem sumF_bounds (h : TopAngle b y) {N : ℕ} (hN : 20 ≤ N) :
    |topProd b y N| - N ≤ |sumF b N| ∧ |sumF b N| ≤ N * (1 + |topProd b y N|) := by
  obtain ⟨a1, a2, a5, a6, a7, a3, a4⟩ := h.bounds
  norm_num at a1 a2 a3 a4
  have hs := h.small
  have hN' : (20 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) < N := by linarith
  set θ := 2 * Real.pi + b with hθ
  have hθ0 : 0 < θ := by linarith
  set s := θ / N with hsd
  have hs0 : 0 < s := by positivity
  have hs1 : s ≤ 7 / 20 := by rw [hsd]; gcongr; linarith
  have hNs : (N : ℝ) * s = θ := by rw [hsd]; field_simp
  set K := ⌊y / s⌋₊ with hK
  have cK : ∀ j : ℕ, j < K ↔ ((j : ℝ) + 1) * s ≤ y := fun j => by
    rw [← Nat.succ_le_iff, hK, Nat.le_floor_iff (by positivity), le_div_iff₀ hs0]; push_cast; rfl
  have cN : ∀ j : ℕ, j < N → ((j : ℝ) + 1) * s ≤ θ := fun j hj => by
    have : (j : ℝ) + 1 ≤ N := by exact_mod_cast hj
    rw [← hNs]; gcongr
  have p0 : ∀ j : ℕ, 0 ≤ ((j : ℝ) + 1) * s := fun j => by positivity
  have hKN : K < N := by
    by_contra hc
    have h1 := (cK (N - 1)).1 (by omega)
    have h2 : ((N - 1 : ℕ) : ℝ) + 1 = N := by
      rw [Nat.cast_sub (by omega)]; push_cast; ring
    rw [h2, hNs] at h1
    linarith
  constructor
  · set m := ⌈|b| / s⌉₊ - 1 with hm
    have cm : ∀ j : ℕ, j < m ↔ ((j : ℝ) + 1) * s < |b| := fun j => by
      have : j < m ↔ j + 1 < ⌈|b| / s⌉₊ := by omega
      rw [this, Nat.lt_ceil, lt_div_iff₀ hs0]; push_cast; rfl
    set m₂ := ⌊(2 * Real.pi - (|b|)) / s⌋₊ with hm₂
    have cm₂ : ∀ j : ℕ, j < m₂ ↔ ((j : ℝ) + 1) * s ≤ 2 * Real.pi - (|b|) := fun j => by
      rw [← Nat.succ_le_iff, hm₂, Nat.le_floor_iff (div_nonneg (by linarith) hs0.le),
        le_div_iff₀ hs0]
      push_cast; rfl
    have hKle : (K : ℝ) * s ≤ y := by
      rw [← le_div_iff₀ hs0]; exact Nat.floor_le (by positivity)
    have hmK : m ≤ K := by
      by_contra hc
      have h1 := (cm K).1 (by omega)
      have h2 := mt (cK K).2 (lt_irrefl _)
      linarith
    have key := PartialProductSum.prod_sub_le_abs_sum
      (f := fun j : ℕ => cosF b (((j : ℝ) + 1) * s)) (m := m) (m₂ := m₂) (N := N) (K := K)
      (fun j hj => abs_cosF_le_one h (cos_first h (p0 j) (by linarith [(cm j).1 hj])))
      (fun j h1 h2 => cosF_nonneg (not_lt.1 (mt (cm j).2 (not_lt.2 h1))) ((cm₂ j).1 h2))
      (fun j h1 h2 => by
        have h3 := not_le.1 (mt (cm₂ j).2 (not_lt.2 h1))
        exact ⟨(abs_le.1 (abs_cosF_le_one h (cos_last h (by linarith) (cN j h2)))).1,
          cosF_nonpos hs h3.le (cN j h2)⟩)
      ((cm₂ K).2 (by linarith)) hmK hKN
    have : (m : ℝ) ≤ N := by exact_mod_cast hmK.trans hKN.le
    exact (sub_le_sub_left this _).trans key
  · set k₁ := ⌊(2 * Real.pi - y) / s⌋₊ with hk₁
    have c₁ : ∀ j : ℕ, j < k₁ ↔ ((j : ℝ) + 1) * s ≤ 2 * Real.pi - y := fun j => by
      rw [← Nat.succ_le_iff, hk₁, Nat.le_floor_iff (div_nonneg (by linarith) hs0.le),
        le_div_iff₀ hs0]
      push_cast; rfl
    exact PartialProductSum.abs_sum_le
      (f := fun j : ℕ => cosF b (((j : ℝ) + 1) * s)) (k₁ := k₁)
      (fun j hj => abs_cosF_le_one h (cos_first h (p0 j) ((c₁ j).1 hj)))
      (fun j h1 h2 => (one_le_cosF h (not_le.1 (mt (c₁ j).2 (not_lt.2 h1))).le
        ((cK j).1 h2)).trans (le_abs_self _))
      (fun j h1 h2 => abs_cosF_le_one h
        (cos_last h (not_le.1 (mt (cK j).2 (not_lt.2 h1))).le (cN j h2)))

end MathlibExt.MurakamiYokota
