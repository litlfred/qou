import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Incoherent composition of transmissions and the multi-channel bound

Algebra behind the Landauer–Büttiker reading of a conductor as transmissions in series
(Landauer 1957, 1970; Büttiker 1986; Datta 1995, ch. 2). Everything is stated over a linearly
ordered commutative ring `R`, division-free: each quotient is carried by its cleared equation.
No physical constant, material parameter or measured value enters.

The physics premise that is **not** proved here, and that the Kron reduction of
`MathlibExt.Electrical.Kron` does **not** supply, is that incoherent scatterers combine by adding
the reflection ratios `ρ` with `ρ T = 1 - T`. Kron series reduction adds whole resistances `1/c`.
`whole_resistances_not_additive` shows the two disagree: the cleared composite
`T₁₂ (T₁ + T₂ - T₁ T₂) = T₁ T₂` is `1/T₁₂ = 1/T₁ + 1/T₂ - 1`, the unit contact counted once.

* `IsIncoh T₁ T₂ T₁₂`: the cleared incoherent composite.
* `incoh_pos`, `incoh_le_left`, `incoh_le_right`: for `0 < Tᵢ ≤ 1`, `0 < T₁₂ ≤ min T₁ T₂`
  (a Rayleigh-type monotonicity).
* `refl_add`: reflection ratios add.
* `whole_resistances_not_additive`: `T₁₂ (T₁ + T₂) ≠ T₁ T₂`.
* Chains (`(1 + M ρ) T_M = 1`): `chain_tail` (`(M ρ) T_M = 1 - T_M`, the exact form of
  `T(L) = λ/(λ + L)` once `L = M λ` and `ρ = 1` are **chosen**, a choice that defines `λ`),
  `chain_succ_incoh`, `chain_pos`, `chain_le_one`, `chain_antitone`.
* `channel_sum_bounds`: transmissions in `[0, 1]` over `N` channels sum into `[0, N]`.
* `series_le_left`: the two-link Kron series conductance lies in `(0, c₁]`.
* `probe_eq_incoh_half`: a fully coupled zero-current voltage probe between two scatterers
  (Büttiker 1988), Kron-eliminated, gives the series conductance `T₁ T₂/(T₁ + T₂)`. That is
  **not** the incoherent composite of `T₁` and `T₂`: it is the incoherent composite of `T₁`,
  an extra scatterer of transmission `1/2`, and `T₂`. The probe adds one contact resistance.
* `kron_three`, `probe_kron`: the probe value is derived as Kron elimination of the
  zero-current probe node; `probe_lt_incoh`: it is strictly below the incoherent composite.
* `incoh_of_series_network`: reflection-ratio addition is Kron elimination of the internal
  nodes of one Sharvin contact in series with the four-terminal resistances `(1 - Tᵢ)/Tᵢ`
  (Büttiker 1986). Full dephasing with absorbing probes gives `1/T₁ + 1/T₂` instead
  (Büttiker, PRB 33, 3020 (1986); Bandopadhyay et al., arXiv:0712.3922).
-/

namespace MathlibExt.Electrical.Transmission

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `T₁₂` is the incoherent series composite of `T₁` and `T₂` (cleared form of
`T₁₂ = T₁ T₂ / (T₁ + T₂ - T₁ T₂)`). -/
def IsIncoh (T₁ T₂ T₁₂ : R) : Prop := T₁₂ * (T₁ + T₂ - T₁ * T₂) = T₁ * T₂

theorem denom_pos {T₁ T₂ : R} (h₁ : 0 < T₁) (h₂ : 0 < T₂) (h₂' : T₂ ≤ 1) :
    0 < T₁ + T₂ - T₁ * T₂ := by
  have : 0 ≤ T₁ * (1 - T₂) := mul_nonneg h₁.le (by linarith)
  nlinarith

theorem incoh_pos {T₁ T₂ T₁₂ : R} (h₁ : 0 < T₁) (h₂ : 0 < T₂) (h₂' : T₂ ≤ 1)
    (h : IsIncoh T₁ T₂ T₁₂) : 0 < T₁₂ := by
  have hd := denom_pos h₁ h₂ h₂'
  have hp : 0 < T₁₂ * (T₁ + T₂ - T₁ * T₂) := by rw [h]; exact mul_pos h₁ h₂
  exact pos_of_mul_pos_left hp hd.le

/-- The composite never exceeds the first factor. -/
theorem incoh_le_left {T₁ T₂ T₁₂ : R} (h₁ : 0 < T₁) (h₂ : 0 < T₂) (h₂' : T₂ ≤ 1)
    (h : IsIncoh T₁ T₂ T₁₂) : T₁₂ ≤ T₁ := by
  have hd := denom_pos h₁ h₂ h₂'
  by_contra hc
  push_neg at hc
  -- T₁₂ > T₁ gives T₁ T₂ = T₁₂ D > T₁ D ≥ T₁ T₂, since D - T₂ = T₁ (1 - T₂) ≥ 0
  have h1 : T₁ * (T₁ + T₂ - T₁ * T₂) < T₁₂ * (T₁ + T₂ - T₁ * T₂) :=
    mul_lt_mul_of_pos_right hc hd
  have h2 : T₁ * T₂ ≤ T₁ * (T₁ + T₂ - T₁ * T₂) := by
    apply mul_le_mul_of_nonneg_left _ h₁.le
    nlinarith
  unfold IsIncoh at h
  linarith

/-- The composite never exceeds the second factor. -/
theorem incoh_le_right {T₁ T₂ T₁₂ : R} (h₁ : 0 < T₁) (h₁' : T₁ ≤ 1) (h₂ : 0 < T₂)
    (h : IsIncoh T₁ T₂ T₁₂) : T₁₂ ≤ T₂ := by
  have h' : IsIncoh T₂ T₁ T₁₂ := by unfold IsIncoh at *; linear_combination h
  exact incoh_le_left h₂ h₁ h₁' h'

/-- Reflection ratios (`ρ T = 1 - T`) add under incoherent composition. -/
theorem refl_add {T₁ T₂ T₁₂ ρ₁ ρ₂ : R} (h₁ : 0 < T₁) (h₂ : 0 < T₂) (h₂' : T₂ ≤ 1)
    (h : IsIncoh T₁ T₂ T₁₂) (hρ₁ : ρ₁ * T₁ = 1 - T₁) (hρ₂ : ρ₂ * T₂ = 1 - T₂) :
    (ρ₁ + ρ₂) * T₁₂ = 1 - T₁₂ := by
  have hd := (denom_pos h₁ h₂ h₂').ne'
  have key : (T₁ + T₂ - T₁ * T₂) * ((ρ₁ + ρ₂) * T₁₂ - (1 - T₁₂)) = 0 := by
    unfold IsIncoh at h
    linear_combination (ρ₁ + ρ₂ + 1) * h + T₂ * hρ₁ + T₁ * hρ₂
  have := (mul_eq_zero.mp key).resolve_left hd
  linarith

/-- Whole resistances do **not** add: the cleared composite is not the cleared sum
`1/T₁₂ = 1/T₁ + 1/T₂`. -/
theorem whole_resistances_not_additive {T₁ T₂ T₁₂ : R} (h₁ : 0 < T₁) (h₂ : 0 < T₂)
    (h₂' : T₂ ≤ 1) (h : IsIncoh T₁ T₂ T₁₂) : T₁₂ * (T₁ + T₂) ≠ T₁ * T₂ := by
  intro hsum
  have hp := incoh_pos h₁ h₂ h₂' h
  unfold IsIncoh at h
  have : T₁₂ * (T₁ * T₂) = 0 := by linear_combination hsum - h
  rcases mul_eq_zero.mp this with h0 | h0
  · exact hp.ne' h0
  · exact (mul_pos h₁ h₂).ne' h0

/-! ### Uniform chains: `(1 + M ρ) T_M = 1` -/

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem chain_tail {ρ T : R} {M : ℕ} (hT : (1 + (M : R) * ρ) * T = 1) :
    ((M : R) * ρ) * T = 1 - T := by
  linear_combination hT

theorem chain_pos {ρ T : R} {M : ℕ} (hρ : 0 ≤ ρ) (hT : (1 + (M : R) * ρ) * T = 1) : 0 < T := by
  have hA : 0 < 1 + (M : R) * ρ := by
    have : 0 ≤ (M : R) * ρ := mul_nonneg (Nat.cast_nonneg M) hρ
    linarith
  have hp : 0 < (1 + (M : R) * ρ) * T := by rw [hT]; exact one_pos
  exact pos_of_mul_pos_right hp hA.le

theorem chain_le_one {ρ T : R} {M : ℕ} (hρ : 0 ≤ ρ) (hT : (1 + (M : R) * ρ) * T = 1) : T ≤ 1 := by
  have hpos := chain_pos hρ hT
  have : 0 ≤ ((M : R) * ρ) * T := mul_nonneg (mul_nonneg (Nat.cast_nonneg M) hρ) hpos.le
  linarith [chain_tail hT]

/-- The chain of `M + 1` stages is the incoherent composite of `M` stages with one more. -/
theorem chain_succ_incoh {ρ x y t : R} {M : ℕ} (hρ : 0 ≤ ρ)
    (hx : (1 + (M : R) * ρ) * x = 1) (hy : (1 + ρ) * y = 1)
    (ht : (1 + ((M : R) + 1) * ρ) * t = 1) : IsIncoh x y t := by
  have hA : 0 < 1 + (M : R) * ρ := by
    have : 0 ≤ (M : R) * ρ := mul_nonneg (Nat.cast_nonneg M) hρ
    linarith
  have hB : 0 < 1 + ρ := by linarith
  have key : ((1 + (M : R) * ρ) * (1 + ρ)) * (t * (x + y - x * y) - x * y) = 0 := by
    linear_combination ht
      + (t * (1 + ρ) - t - t * ((1 + ρ) * y - 1) - 1 - ((1 + ρ) * y - 1)) * hx
      + (t * (1 + (M : R) * ρ) - t - 1) * hy
  have := (mul_eq_zero.mp key).resolve_left (mul_pos hA hB).ne'
  unfold IsIncoh
  linarith

/-- Each stage only lowers the transmission. -/
theorem chain_antitone {ρ x t : R} {M : ℕ} (hρ : 0 ≤ ρ)
    (hx : (1 + (M : R) * ρ) * x = 1) (ht : (1 + ((M : R) + 1) * ρ) * t = 1) : t ≤ x := by
  have hxp : 0 < x := chain_pos hρ hx
  have htp : 0 < t := by
    have h' : (1 + ((M + 1 : ℕ) : R) * ρ) * t = 1 := by push_cast; exact ht
    exact chain_pos hρ h'
  -- x - t = ρ x t, from the two cleared equations
  have hdiff : x - t = ρ * (x * t) := by
    linear_combination t * hx - x * ht
  have : 0 ≤ ρ * (x * t) := mul_nonneg hρ (mul_pos hxp htp).le
  linarith

/-- **Multi-channel bound.** Transmissions in `[0, 1]` on `N` channels sum into `[0, N]`. -/
theorem channel_sum_bounds {ι : Type*} (s : Finset ι) (T : ι → R)
    (h0 : ∀ i ∈ s, 0 ≤ T i) (h1 : ∀ i ∈ s, T i ≤ 1) :
    0 ≤ ∑ i ∈ s, T i ∧ ∑ i ∈ s, T i ≤ s.card := by
  refine ⟨Finset.sum_nonneg h0, ?_⟩
  calc ∑ i ∈ s, T i ≤ ∑ _i ∈ s, (1 : R) := Finset.sum_le_sum h1
    _ = s.card := by simp

/-- Two-link Kron series reduction (cleared: `c₁₂ (c₁ + c₂) = c₁ c₂`) is a Rayleigh bound:
the series conductance lies in `(0, c₁]`. -/
theorem series_le_left {c₁ c₂ c₁₂ : R} (h₁ : 0 < c₁) (h₂ : 0 < c₂)
    (h : c₁₂ * (c₁ + c₂) = c₁ * c₂) : 0 < c₁₂ ∧ c₁₂ ≤ c₁ := by
  have hs : 0 < c₁ + c₂ := by linarith
  have hp : 0 < c₁₂ * (c₁ + c₂) := by rw [h]; exact mul_pos h₁ h₂
  have hc := pos_of_mul_pos_left hp hs.le
  refine ⟨hc, ?_⟩
  by_contra hcon
  push_neg at hcon
  have : c₁ * (c₁ + c₂) < c₁₂ * (c₁ + c₂) := mul_lt_mul_of_pos_right hcon hs
  nlinarith

/-- A fully coupled zero-current probe between two scatterers adds one unit of reflection
ratio. Kron elimination of the probe node gives `Tp (T₁ + T₂) = T₁ T₂`; `U (T₁ + 1) = T₁` is
the cleared incoherent composite of `T₁` with a scatterer of transmission `1/2`
(`IsIncoh T₁ (1/2) U`, multiplied by 2). Then `Tp` is the incoherent composite of `U` and
`T₂`. -/
theorem probe_eq_incoh_half {T₁ T₂ U Tp : R} (h₁ : 0 < T₁)
    (hU : U * (T₁ + 1) = T₁) (hp : Tp * (T₁ + T₂) = T₁ * T₂) : IsIncoh U T₂ Tp := by
  unfold IsIncoh
  have hne : T₁ + 1 ≠ 0 := by positivity
  have key : (T₁ + 1) * (Tp * (U + T₂ - U * T₂) - U * T₂) = 0 := by
    linear_combination (Tp * (1 - T₂) - T₂) * hU + hp
  rcases mul_eq_zero.mp key with h | h
  · exact absurd h hne
  · linear_combination h

/-! ### Probe elimination and the series network (owner review, 2026-12-13, gap C)

Node equations in units of `e²/h`. A node carrying zero net current is eliminated (Kron /
Schur complement of that node). -/

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Three-node Kron elimination. Node 1 draws zero current; edges `a` (0–1), `b` (1–2) and a
direct edge `c` (0–2). The current out of node 0 obeys `I (a + b) = (c (a + b) + a b)(V₀ - V₂)`:
the effective conductance is `c + a b / (a + b)`. -/
theorem kron_three {a b c V₀ V₁ V₂ I : R}
    (h₁ : a * (V₁ - V₀) + b * (V₁ - V₂) = 0) (hI : I = a * (V₀ - V₁) + c * (V₀ - V₂)) :
    I * (a + b) = (c * (a + b) + a * b) * (V₀ - V₂) := by
  subst hI; linear_combination (-a) * h₁

/-- A fully coupled zero-current probe between two scatterers (no direct path), Kron-eliminated:
the two-terminal conductance `Tp` obeys `Tp (T₁ + T₂) = T₁ T₂`. -/
theorem probe_kron {T₁ T₂ Tp V₀ V₁ V₂ : R} (hV : V₀ ≠ V₂)
    (h₁ : T₁ * (V₁ - V₀) + T₂ * (V₁ - V₂) = 0) (hI : Tp * (V₀ - V₂) = T₁ * (V₀ - V₁)) :
    Tp * (T₁ + T₂) = T₁ * T₂ := by
  have k := kron_three (c := 0) h₁ (I := T₁ * (V₀ - V₁)) (by ring)
  have hne : V₀ - V₂ ≠ 0 := sub_ne_zero.mpr hV
  apply mul_right_cancel₀ hne
  linear_combination (T₁ + T₂) * hI + k

/-- The probe value lies strictly below the incoherent composite: a fully coupled probe does
**not** reproduce reflection-ratio addition. -/
theorem probe_lt_incoh {T₁ T₂ Tp T₁₂ : R} (h₁ : 0 < T₁) (h₂ : 0 < T₂) (h₂' : T₂ ≤ 1)
    (hp : Tp * (T₁ + T₂) = T₁ * T₂) (h : IsIncoh T₁ T₂ T₁₂) : Tp < T₁₂ := by
  have hd := denom_pos h₁ h₂ h₂'
  have hs : 0 < T₁ + T₂ := by linarith
  have h12 := incoh_pos h₁ h₂ h₂' h
  unfold IsIncoh at h
  -- `T₁₂ (T₁ + T₂) = T₁ T₂ + T₁₂ T₁ T₂ > T₁ T₂ = Tp (T₁ + T₂)`
  have hm : 0 < T₁₂ * (T₁ * T₂) := mul_pos h12 (mul_pos h₁ h₂)
  have key : Tp * (T₁ + T₂) < T₁₂ * (T₁ + T₂) := by nlinarith
  exact lt_of_mul_lt_mul_right key hs.le

/-- Reflection-ratio addition **is** Kron elimination of the internal zero-current nodes of a
series network: one Sharvin contact (resistance `1`) and each scatterer's four-terminal
resistance `(1 - Tᵢ)/Tᵢ` (Büttiker 1986), carried in cleared form. The same current `I`
crosses every edge because the internal nodes draw none. -/
theorem incoh_of_series_network {T₁ T₂ T I V₀ V₁ V₂ V₃ : R} (hI : I ≠ 0)
    (hc : V₀ - V₁ = I) (hs₁ : T₁ * (V₁ - V₂) = I * (1 - T₁))
    (hs₂ : T₂ * (V₂ - V₃) = I * (1 - T₂)) (hT : T * (V₀ - V₃) = I) : IsIncoh T₁ T₂ T := by
  unfold IsIncoh
  apply mul_right_cancel₀ hI
  linear_combination (-(T * T₂)) * hs₁ + (-(T * T₁)) * hs₂ + (-(T * T₁ * T₂)) * hc
    + (T₁ * T₂) * hT

/-- **Incoherent composition of transmissions** (`prop:incoherent-transmission-composition`):
the six items of the paper proposition, as one statement. Each conjunct is one item, in order. -/
theorem incoherent_transmission_composition :
    -- 1. the denominator is positive; the composite lies in `(0, T₁]`, and below `T₂` when `T₁ ≤ 1`
    (∀ {T₁ T₂ T₁₂ : R}, 0 < T₁ → 0 < T₂ → T₂ ≤ 1 → IsIncoh T₁ T₂ T₁₂ →
        0 < T₁ + T₂ - T₁ * T₂ ∧ 0 < T₁₂ ∧ T₁₂ ≤ T₁ ∧ (T₁ ≤ 1 → T₁₂ ≤ T₂)) ∧
    -- 2. reflection ratios add
    (∀ {T₁ T₂ T₁₂ ρ₁ ρ₂ : R}, 0 < T₁ → 0 < T₂ → T₂ ≤ 1 → IsIncoh T₁ T₂ T₁₂ →
        ρ₁ * T₁ = 1 - T₁ → ρ₂ * T₂ = 1 - T₂ → (ρ₁ + ρ₂) * T₁₂ = 1 - T₁₂) ∧
    -- 3. whole resistances do not add
    (∀ {T₁ T₂ T₁₂ : R}, 0 < T₁ → 0 < T₂ → T₂ ≤ 1 → IsIncoh T₁ T₂ T₁₂ →
        T₁₂ * (T₁ + T₂) ≠ T₁ * T₂) ∧
    -- 4. the Ohmic chain `(1 + M ρ) t_M = 1`
    (∀ {ρ x y t : R} {M : ℕ}, 0 ≤ ρ → (1 + (M : R) * ρ) * x = 1 → (1 + ρ) * y = 1 →
        (1 + ((M : R) + 1) * ρ) * t = 1 →
        (0 < x ∧ x ≤ 1) ∧ t ≤ x ∧ IsIncoh x y t) ∧
    -- 5. channel sums
    (∀ {ι : Type*} (s : Finset ι) (T : ι → R), (∀ i ∈ s, 0 ≤ T i) → (∀ i ∈ s, T i ≤ 1) →
        0 ≤ ∑ i ∈ s, T i ∧ ∑ i ∈ s, T i ≤ s.card) ∧
    -- 6. series conductances
    (∀ {c₁ c₂ c₁₂ : R}, 0 < c₁ → 0 < c₂ → c₁₂ * (c₁ + c₂) = c₁ * c₂ → 0 < c₁₂ ∧ c₁₂ ≤ c₁) :=
  ⟨fun h₁ h₂ h₂' h => ⟨denom_pos h₁ h₂ h₂', incoh_pos h₁ h₂ h₂' h, incoh_le_left h₁ h₂ h₂' h,
      fun h₁' => incoh_le_right h₁ h₁' h₂ h⟩,
    fun h₁ h₂ h₂' h hρ₁ hρ₂ => refl_add h₁ h₂ h₂' h hρ₁ hρ₂,
    fun h₁ h₂ h₂' h => whole_resistances_not_additive h₁ h₂ h₂' h,
    fun hρ hx hy ht => ⟨⟨chain_pos hρ hx, chain_le_one hρ hx⟩, chain_antitone hρ hx ht,
      chain_succ_incoh hρ hx hy ht⟩,
    fun s T h0 h1 => channel_sum_bounds s T h0 h1,
    fun h₁ h₂ h => series_le_left h₁ h₂ h⟩

end MathlibExt.Electrical.Transmission
