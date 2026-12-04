import Mathlib.Tactic

/-!
# QOU.MassTheory.CentreFusionDataProcessing

**Why the centre chart charges every assembly a fusion cost** (mass-tower sibling M1, 2026-12-04).

The production chart since 2026-12-04 18:09Z is the centre projection `E_Z`
(`QOU.MassTheory.CentreAveraging`): at colour `k` a word `W` on `n` strands has channel traces
`t_J` on the multiplicity spaces `M_J` (dimension `d_J`), and

  `x^Z = J² / ([k+1]ⁿ · Σ_J [J+1] t_J² / d_J)`, with `J = Σ_J [J+1] t_J`.

Put `π_J = [J+1] t_J / J` (the word's channel distribution; it sums to one, entries may be
negative) and `μ_J = [J+1] d_J / [k+1]ⁿ` (Plancherel; positive at real `q > 0`). Then
`1 / x^Z = Σ_J π_J² / μ_J = 1 + χ²(π ‖ μ)` (`chiSum_channel`): **the centre chart is the inverse of
one plus the chi-square distance of the word's channel distribution from Plancherel.**

Fusing with more strands (an idle spectator, or another piece in a tensor product) pushes both
`π` and `μ` through the same fusion kernel `K(J → J') = N_{J,k}^{J'} [J'+1] / ([J+1][k+1])`,
which is a Markov kernel (non-negative, rows sum to one) at real `q > 0`. The data-processing
inequality for the chi-square sum (`chiSum_push_le`) then gives:

* a spectator strand never lowers the chart, `x^Z(1 ⊗ W) ≥ x^Z(W)` (`inv_chiSum_le_inv_push`);
* the chart is super-multiplicative on tensor products, `x^Z(Y₁ ⊗ Y₂) ≥ x^Z(Y₁) x^Z(Y₂)`
  (`chiSum_fused_le_mul`), whereas the Markov trace chart (`herm`) is exactly multiplicative.

So a bond term `b(Y) = M(Y) − M(bond·(1 ⊗ Y))` that reads the nucleon on fewer strands than the
bond splits as `b = L − D`, with `D = Σ_k τ_k [f(x(1 ⊗ Y)) − f(x(Y))] ≥ 0` for any monotone slot
`f` (`dilution_nonneg`): the strand count alone anti-binds. This is the P-cell anti-binding flagged
when `E_Z` was adopted.

Everything is proved over an ordered field: no reals, no limits. The fusion kernel's shape (its
entries and row sums, i.e. the q-Clebsch–Gordan dimension count) enters as hypotheses; the probe
checks that the engine's channel distributions satisfy `π(1 ⊗ Y) = K π(Y)` exactly.

Probes: `computations/probes/mtower/m1_centre_chart_fusion_loss_probe.py`,
`computations/probes/mtower/m1_closed_web_ambient_reference_probe.py`.
Audit: `docs/audits/2026-12-04-m1-centre-chart-fusion-loss.md`.

-- Ref: [csiszar1967] I. Csiszár, Information-type measures of difference of probability
--   distributions and indirect observations, Studia Sci. Math. Hungar. 2 (1967) 299–318.
-- Ref: [pimsnerpopa1986] M. Pimsner, S. Popa, Entropy and index for subfactors,
--   Ann. Sci. ÉNS 19 (1986) 57–106.
-/

namespace QOU.MassTheory.CentreFusionDataProcessing

open Finset

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

/-- The chi-square sum `S(π ‖ μ) = Σ π² / μ`; for normalised `π, μ` it is `1 + χ²(π ‖ μ)`. -/
def chiSum {ι : Type*} (s : Finset ι) (π μ : ι → F) : F := ∑ i ∈ s, π i ^ 2 / μ i

/-- Push a (signed) distribution through a kernel: `(K π)_j = Σ_i K i j π_i`. -/
def push {ι κ : Type*} (s : Finset ι) (K : ι → κ → F) (π : ι → F) (j : κ) : F :=
  ∑ i ∈ s, K i j * π i

/-- **One column of the data-processing inequality** (weighted Cauchy–Schwarz, Sedrakyan form):
for non-negative weights `c` and positive `μ`, `(Σ c π)² / (Σ c μ) ≤ Σ c π² / μ`.
Signed `π` is allowed. -/
theorem col_le {ι : Type*} (s : Finset ι) (c π μ : ι → F) (hc : ∀ i ∈ s, 0 ≤ c i)
    (hμ : ∀ i ∈ s, 0 < μ i) :
    (∑ i ∈ s, c i * π i) ^ 2 / (∑ i ∈ s, c i * μ i) ≤ ∑ i ∈ s, c i * (π i ^ 2 / μ i) := by
  have hS : 0 ≤ ∑ i ∈ s, c i * μ i := sum_nonneg fun i hi => mul_nonneg (hc i hi) (hμ i hi).le
  have hR : 0 ≤ ∑ i ∈ s, c i * (π i ^ 2 / μ i) :=
    sum_nonneg fun i hi => mul_nonneg (hc i hi) (div_nonneg (sq_nonneg _) (hμ i hi).le)
  rcases hS.eq_or_lt with h0 | hpos
  · rw [← h0, div_zero]; exact hR
  · set T := ∑ i ∈ s, c i * π i with hT
    set S := ∑ i ∈ s, c i * μ i with hSdef
    set a := T / S with ha
    have key : ∀ i ∈ s, 2 * a * (c i * π i) - a ^ 2 * (c i * μ i) ≤ c i * (π i ^ 2 / μ i) := by
      intro i hi
      have hm := hμ i hi
      have e : c i * (π i ^ 2 / μ i) - (2 * a * (c i * π i) - a ^ 2 * (c i * μ i))
          = c i * ((π i - a * μ i) ^ 2 / μ i) := by
        field_simp
        ring
      have : 0 ≤ c i * ((π i - a * μ i) ^ 2 / μ i) :=
        mul_nonneg (hc i hi) (div_nonneg (sq_nonneg _) hm.le)
      linarith
    have hsum := sum_le_sum key
    rw [sum_sub_distrib, ← mul_sum, ← mul_sum] at hsum
    have e2 : 2 * a * T - a ^ 2 * S = T ^ 2 / S := by
      rw [ha]
      field_simp
      ring
    linarith

/-- With `c ≡ 1`: a normalised signed distribution against a normalised positive one has
`S(π ‖ μ) ≥ 1`, i.e. `x^Z ≤ 1` (the ordered-field form of `CentreAveraging.channel_cauchy_schwarz`). -/
theorem one_le_chiSum {ι : Type*} (s : Finset ι) (π μ : ι → F) (hμ : ∀ i ∈ s, 0 < μ i)
    (hπ : ∑ i ∈ s, π i = 1) (hμ1 : ∑ i ∈ s, μ i = 1) : 1 ≤ chiSum s π μ := by
  have h := col_le s (fun _ => (1 : F)) π μ (fun _ _ => zero_le_one) hμ
  simp only [one_mul] at h
  rw [hπ, hμ1] at h
  simpa [chiSum] using h

omit [LinearOrder F] [IsStrictOrderedRing F] in
/-- **The centre chart is a chi-square distance from Plancherel.** With channel weights `w`
(the quantum dimensions `[J+1]`), multiplicity dimensions `d`, channel traces `t`,
`J = Σ w t ≠ 0` and `D = Σ w d ≠ 0` (`= [k+1]ⁿ`):
`S(w t / J ‖ w d / D) = D · Σ w t² / d / J²`, which is `1 / x^Z`. -/
theorem chiSum_channel {ι : Type*} (s : Finset ι) (w d t : ι → F) (J D : F)
    (hw : ∀ i ∈ s, w i ≠ 0) (hd : ∀ i ∈ s, d i ≠ 0) (hJ : J ≠ 0) (hD : D ≠ 0) :
    chiSum s (fun i => w i * t i / J) (fun i => w i * d i / D)
      = D * (∑ i ∈ s, w i * t i ^ 2 / d i) / J ^ 2 := by
  unfold chiSum
  rw [mul_sum, sum_div]
  refine sum_congr rfl fun i hi => ?_
  have := hw i hi; have := hd i hi
  field_simp

/-- **Data-processing inequality** for the chi-square sum: pushing a signed distribution and a
positive one through the same Markov kernel (non-negative entries, rows summing to one) cannot
raise `S`. -/
theorem chiSum_push_le {ι κ : Type*} (s : Finset ι) (t : Finset κ) (K : ι → κ → F) (π μ : ι → F)
    (hK : ∀ i ∈ s, ∀ j ∈ t, 0 ≤ K i j) (hrow : ∀ i ∈ s, ∑ j ∈ t, K i j = 1)
    (hμ : ∀ i ∈ s, 0 < μ i) :
    chiSum t (push s K π) (push s K μ) ≤ chiSum s π μ := by
  unfold chiSum push
  calc ∑ j ∈ t, (∑ i ∈ s, K i j * π i) ^ 2 / (∑ i ∈ s, K i j * μ i)
      ≤ ∑ j ∈ t, ∑ i ∈ s, K i j * (π i ^ 2 / μ i) :=
        sum_le_sum fun j hj => col_le s (fun i => K i j) π μ (fun i hi => hK i hi j hj) hμ
    _ = ∑ i ∈ s, (∑ j ∈ t, K i j) * (π i ^ 2 / μ i) := by
        rw [sum_comm]
        exact sum_congr rfl fun i _ => (sum_mul _ _ _).symm
    _ = ∑ i ∈ s, π i ^ 2 / μ i := sum_congr rfl fun i hi => by rw [hrow i hi, one_mul]

/-- In chart form: if the pushed sum is positive (it is `≥ 1` when the pushed distributions are
normalised), the chart can only rise, `x^Z(1 ⊗ W) = 1 / S_push ≥ 1 / S = x^Z(W)`. -/
theorem inv_chiSum_le_inv_push {ι κ : Type*} (s : Finset ι) (t : Finset κ) (K : ι → κ → F)
    (π μ : ι → F) (hK : ∀ i ∈ s, ∀ j ∈ t, 0 ≤ K i j) (hrow : ∀ i ∈ s, ∑ j ∈ t, K i j = 1)
    (hμ : ∀ i ∈ s, 0 < μ i) (hpos : 0 < chiSum t (push s K π) (push s K μ)) :
    1 / chiSum s π μ ≤ 1 / chiSum t (push s K π) (push s K μ) :=
  one_div_le_one_div_of_le hpos (chiSum_push_le s t K π μ hK hrow hμ)

omit [LinearOrder F] [IsStrictOrderedRing F] in
/-- The chi-square sum is multiplicative on product distributions (the `herm` chart's
exact multiplicativity on tensor products, before fusion). -/
theorem chiSum_prod {ι ι' : Type*} (s : Finset ι) (s' : Finset ι') (π₁ μ₁ : ι → F)
    (π₂ μ₂ : ι' → F) (hμ₁ : ∀ i ∈ s, μ₁ i ≠ 0) (hμ₂ : ∀ i ∈ s', μ₂ i ≠ 0) :
    chiSum (s ×ˢ s') (fun p => π₁ p.1 * π₂ p.2) (fun p => μ₁ p.1 * μ₂ p.2)
      = chiSum s π₁ μ₁ * chiSum s' π₂ μ₂ := by
  unfold chiSum
  rw [sum_product, sum_mul_sum]
  refine sum_congr rfl fun i hi => sum_congr rfl fun j hj => ?_
  have := hμ₁ i hi; have := hμ₂ j hj
  field_simp

/-- **Super-multiplicativity of the centre chart on tensor products.** Fusing the channel pair
`(J₁, J₂)` into `J` is a Markov kernel; so `S(fused) ≤ S₁ S₂`, i.e.
`x^Z(Y₁ ⊗ Y₂) ≥ x^Z(Y₁) · x^Z(Y₂)`. The deficit is the information `E_Z` discards when it
forgets which piece a channel came from. -/
theorem chiSum_fused_le_mul {ι ι' κ : Type*} (s : Finset ι) (s' : Finset ι') (t : Finset κ)
    (K : ι × ι' → κ → F) (π₁ μ₁ : ι → F) (π₂ μ₂ : ι' → F)
    (hK : ∀ p ∈ s ×ˢ s', ∀ j ∈ t, 0 ≤ K p j) (hrow : ∀ p ∈ s ×ˢ s', ∑ j ∈ t, K p j = 1)
    (hμ₁ : ∀ i ∈ s, 0 < μ₁ i) (hμ₂ : ∀ i ∈ s', 0 < μ₂ i) :
    chiSum t (push (s ×ˢ s') K fun p => π₁ p.1 * π₂ p.2)
        (push (s ×ˢ s') K fun p => μ₁ p.1 * μ₂ p.2)
      ≤ chiSum s π₁ μ₁ * chiSum s' π₂ μ₂ := by
  rw [← chiSum_prod s s' π₁ μ₁ π₂ μ₂ (fun i hi => (hμ₁ i hi).ne') (fun i hi => (hμ₂ i hi).ne')]
  refine chiSum_push_le _ t K _ _ hK hrow ?_
  intro p hp
  rw [mem_product] at hp
  exact mul_pos (hμ₁ _ hp.1) (hμ₂ _ hp.2)

/-- **Spectator dilution is non-negative.** For any slot function `f` monotone on the chart
values, a colour tower with non-negative weights `τ_k` and charts `x_k ≤ x'_k` (the nucleon on its
own strands, then with a spectator) has `D = Σ τ_k (f(x'_k) − f(x_k)) ≥ 0`. -/
theorem dilution_nonneg {κ : Type*} (t : Finset κ) (τ x x' : κ → F) (f : F → F)
    (hf : Monotone f) (hτ : ∀ k ∈ t, 0 ≤ τ k) (hx : ∀ k ∈ t, x k ≤ x' k) :
    0 ≤ ∑ k ∈ t, τ k * (f (x' k) - f (x k)) :=
  sum_nonneg fun k hk => mul_nonneg (hτ k hk) (sub_nonneg.mpr (hf (hx k hk)))

end QOU.MassTheory.CentreFusionDataProcessing
