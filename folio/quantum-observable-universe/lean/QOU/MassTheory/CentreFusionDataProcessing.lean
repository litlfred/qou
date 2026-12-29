import Mathlib.Tactic

/-!
# QOU.MassTheory.CentreFusionDataProcessing

**Why the centre chart charges every assembly a fusion cost** (mass-tower sibling M1, 2026-12-04).

The production chart since 2026-12-04 18:09Z is the centre projection `E_Z`
(`QOU.MassTheory.CentreAveraging`): at colour `k` a word `W` on `n` strands has channel traces
`t_J` on the multiplicity spaces `M_J` (dimension `d_J`), and

  `x^Z = J² / ([k+1]ⁿ · Σ_J [J+1] t_J² / d_J)`, with `J = Σ_J [J+1] t_J`.

Write `r_J = t_J / d_J` (the coefficient of `E_Z(W)` on block `J`) and `μ_J = [J+1] d_J`
(unnormalised Plancherel weight, positive at real `q > 0`; `Σ_J μ_J = [k+1]ⁿ`). Then
`J = Σ μ r` and `Σ [J+1] t²/d = Σ μ r²` (`channel_form`), so

  `x^Z = (Σ μ r)² / ((Σ μ)(Σ μ r²))`:

**the centre chart is the weighted Cauchy–Schwarz ratio of `r` under Plancherel** (equivalently
`1 / (1 + χ²(π ‖ μ))` with `π = μ r / Σ μ r`), and `x^Z ≤ 1` is `wcs` below.

Fusing with more strands (an idle spectator, or another piece in a tensor product) pushes both
`μ` and `μ r` through the same fusion kernel `K(J → J') = N_{J,k}^{J'} [J'+1] / ([J+1][k+1])`,
which is a Markov kernel (non-negative, rows sum to one) at real `q > 0`. The data-processing
inequality for the second moment (`chiSum_push_le`) then gives:

* a spectator strand never lowers the chart, `x^Z(1 ⊗ W) ≥ x^Z(W)` (`chart_le_of_moment_le`);
* the chart is super-multiplicative on tensor products, `x^Z(Y₁ ⊗ Y₂) ≥ x^Z(Y₁) x^Z(Y₂)`
  (`chiSum_fused_le_mul`), whereas the Markov trace chart (`herm`) is exactly multiplicative.

So a bond term `b(Y) = M(Y) − M(bond·(1 ⊗ Y))` that reads the nucleon on fewer strands than the
bond splits as `b = L − D`, with `D = Σ_k τ_k [f(x(1 ⊗ Y)) − f(x(Y))] ≥ 0` for any monotone slot
`f` (`dilution_nonneg`): the strand count alone anti-binds. This is the P-cell anti-binding flagged
when `E_Z` was adopted.

Everything is proved over an ordered commutative ring `R`, with no division: where a quotient
appears in the chart, the statement carries the product form (the pushed ratio `r'` is any element
with `μ' r' = (K(μ r))`, i.e. a unit where one divided). No reals, no limits. The fusion kernel's
shape (its entries and row sums) enters as hypotheses; the probe checks that the engine's channel
distributions satisfy `π(1 ⊗ Y) = K π(Y)` exactly.

Probes: `computations/probes/mtower/m1_centre_chart_fusion_loss_probe.py`,
`computations/probes/mtower/m1_closed_web_ambient_reference_probe.py`.
Audit: `docs/audits/2026-12-04-m1-centre-chart-fusion-loss.md`.

-- Ref: [csiszar1967] I. Csiszár, Information-type measures of difference of probability
--   distributions and indirect observations, Studia Sci. Math. Hungar. 2 (1967) 299–318.
-- Ref: [pimsner-popa-1986] M. Pimsner, S. Popa, Entropy and index for subfactors,
--   Ann. Sci. ÉNS 19 (1986) 57–106.
-/

namespace QOU.MassTheory.CentreFusionDataProcessing

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The second moment `S(μ, r) = Σ μ r²` of the ratio `r` under the weights `μ`. For normalised
weights it is `(Σ μ r)² · (1 + χ²(π ‖ μ))`; the centre chart is `(Σ μ r)² / ((Σ μ) S)`. -/
def chiSum {ι : Type*} (s : Finset ι) (μ r : ι → R) : R := ∑ i ∈ s, μ i * r i ^ 2

/-- Push weights through a kernel: `(K μ)_j = Σ_i K i j μ_i`. -/
def push {ι κ : Type*} (s : Finset ι) (K : ι → κ → R) (μ : ι → R) (j : κ) : R :=
  ∑ i ∈ s, K i j * μ i

/-- **Weighted Cauchy–Schwarz without division**: for non-negative weights `w`,
`(Σ w x)² ≤ (Σ w)(Σ w x²)`. Proof: `Σᵢ Σⱼ wᵢ wⱼ (xᵢ − xⱼ)² ≥ 0` expands to twice the gap. -/
theorem wcs {ι : Type*} (s : Finset ι) (w x : ι → R) (hw : ∀ i ∈ s, 0 ≤ w i) :
    (∑ i ∈ s, w i * x i) ^ 2 ≤ (∑ i ∈ s, w i) * (∑ i ∈ s, w i * x i ^ 2) := by
  have hpos : 0 ≤ ∑ i ∈ s, ∑ j ∈ s, w i * w j * (x i - x j) ^ 2 :=
    sum_nonneg fun i hi => sum_nonneg fun j hj =>
      mul_nonneg (mul_nonneg (hw i hi) (hw j hj)) (sq_nonneg _)
  have expand : ∑ i ∈ s, ∑ j ∈ s, w i * w j * (x i - x j) ^ 2
      = 2 * ((∑ i ∈ s, w i) * (∑ i ∈ s, w i * x i ^ 2) - (∑ i ∈ s, w i * x i) ^ 2) := by
    have h1 : ∀ i j, w i * w j * (x i - x j) ^ 2
        = w j * (w i * x i ^ 2) + w i * (w j * x j ^ 2) - 2 * ((w i * x i) * (w j * x j)) := by
      intro i j; ring
    have hA : ∑ i ∈ s, ∑ j ∈ s, w j * (w i * x i ^ 2)
        = (∑ i ∈ s, w i) * (∑ i ∈ s, w i * x i ^ 2) := by
      rw [mul_comm, sum_mul_sum]; exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
    have hB : ∑ i ∈ s, ∑ j ∈ s, w i * (w j * x j ^ 2)
        = (∑ i ∈ s, w i) * (∑ i ∈ s, w i * x i ^ 2) := by
      rw [sum_mul_sum]
    have hC : ∑ i ∈ s, ∑ j ∈ s, 2 * ((w i * x i) * (w j * x j))
        = 2 * (∑ i ∈ s, w i * x i) ^ 2 := by
      rw [sq, sum_mul_sum, mul_sum]; exact sum_congr rfl fun i _ => by rw [mul_sum]
    simp_rw [h1, sum_sub_distrib, sum_add_distrib]
    rw [hA, hB, hC]
    ring
  rw [expand] at hpos
  nlinarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **The centre chart in ratio form.** With `d_J r_J = t_J` (the `E_Z` block coefficient) and
`μ_J = w_J d_J`: `Σ w t = Σ μ r` and `Σ w t r = Σ μ r²`, i.e. `Σ [J+1] t²/d = Σ μ r²`. -/
theorem channel_form {ι : Type*} (s : Finset ι) (w d t r : ι → R) (h : ∀ i ∈ s, d i * r i = t i) :
    (∑ i ∈ s, w i * t i = ∑ i ∈ s, (w i * d i) * r i) ∧
      (∑ i ∈ s, w i * t i * r i = chiSum s (fun i => w i * d i) r) := by
  constructor
  · exact sum_congr rfl fun i hi => by rw [← h i hi]; ring
  · unfold chiSum
    exact sum_congr rfl fun i hi => by rw [← h i hi]; ring

/-- The chart is at most one: `(Σ μ r)² ≤ (Σ μ) · S(μ, r)` (ring form of
`CentreAveraging.channel_cauchy_schwarz`). -/
theorem chart_le_one {ι : Type*} (s : Finset ι) (μ r : ι → R) (hμ : ∀ i ∈ s, 0 ≤ μ i) :
    (∑ i ∈ s, μ i * r i) ^ 2 ≤ (∑ i ∈ s, μ i) * chiSum s μ r :=
  wcs s μ r hμ

/-- **Data-processing inequality** for the second moment: push the weights `μ` and the signed
masses `μ r` through the same Markov kernel (non-negative entries, rows summing to one); if `r'`
is the pushed ratio (`μ' r' = K(μ r)` with `μ' = K μ > 0`), then `S(μ', r') ≤ S(μ, r)`. -/
theorem chiSum_push_le {ι κ : Type*} (s : Finset ι) (t : Finset κ) (K : ι → κ → R)
    (μ r : ι → R) (r' : κ → R)
    (hK : ∀ i ∈ s, ∀ j ∈ t, 0 ≤ K i j) (hrow : ∀ i ∈ s, ∑ j ∈ t, K i j = 1)
    (hμ : ∀ i ∈ s, 0 ≤ μ i) (hμ' : ∀ j ∈ t, 0 < push s K μ j)
    (hr' : ∀ j ∈ t, push s K μ j * r' j = push s K (fun i => μ i * r i) j) :
    chiSum t (push s K μ) r' ≤ chiSum s μ r := by
  unfold chiSum
  have col : ∀ j ∈ t, push s K μ j * r' j ^ 2 ≤ ∑ i ∈ s, K i j * (μ i * r i ^ 2) := by
    intro j hj
    have hc := wcs s (fun i => K i j * μ i) r fun i hi => mul_nonneg (hK i hi j hj) (hμ i hi)
    have hp := hμ' j hj
    have e1 : (∑ i ∈ s, K i j * μ i * r i) = push s K μ j * r' j := by
      rw [hr' j hj]; unfold push; exact sum_congr rfl fun i _ => by ring
    have e2 : (∑ i ∈ s, K i j * μ i * r i ^ 2) = ∑ i ∈ s, K i j * (μ i * r i ^ 2) :=
      sum_congr rfl fun i _ => by ring
    rw [e1, e2] at hc
    change (push s K μ j * r' j) ^ 2 ≤ push s K μ j * _ at hc
    have : push s K μ j * (push s K μ j * r' j ^ 2)
        ≤ push s K μ j * ∑ i ∈ s, K i j * (μ i * r i ^ 2) := by
      calc push s K μ j * (push s K μ j * r' j ^ 2) = (push s K μ j * r' j) ^ 2 := by ring
        _ ≤ _ := hc
    exact le_of_mul_le_mul_left this hp
  calc ∑ j ∈ t, push s K μ j * r' j ^ 2
      ≤ ∑ j ∈ t, ∑ i ∈ s, K i j * (μ i * r i ^ 2) := sum_le_sum col
    _ = ∑ i ∈ s, (∑ j ∈ t, K i j) * (μ i * r i ^ 2) := by
        rw [sum_comm]
        exact sum_congr rfl fun i _ => (sum_mul _ _ _).symm
    _ = ∑ i ∈ s, μ i * r i ^ 2 := sum_congr rfl fun i hi => by rw [hrow i hi, one_mul]

/-- **Chart monotonicity in product form.** Charts `x, x'` with the same numerator `N = (Σ μ r)²`
and total weight `D` (both preserved by a Markov push), `x · D · S = N = x' · D · S'`, and
`S' ≤ S`, `0 ≤ x`, `0 < D S'`: then `x ≤ x'`. This is `x^Z(W) ≤ x^Z(1 ⊗ W)`. -/
theorem chart_le_of_moment_le (x x' D S S' : R) (hx : 0 ≤ x) (hD : 0 ≤ D) (hS : S' ≤ S)
    (hpos : 0 < D * S') (heq : x * (D * S) = x' * (D * S')) : x ≤ x' := by
  have h1 : x * (D * S') ≤ x * (D * S) :=
    mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hS hD) hx
  rw [heq] at h1
  exact le_of_mul_le_mul_right h1 hpos

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The Markov push preserves the total weight and the first moment (so the chart numerator and
`[k+1]ⁿ` are unchanged by fusion). -/
theorem push_sum {ι κ : Type*} (s : Finset ι) (t : Finset κ) (K : ι → κ → R) (μ : ι → R)
    (hrow : ∀ i ∈ s, ∑ j ∈ t, K i j = 1) : ∑ j ∈ t, push s K μ j = ∑ i ∈ s, μ i := by
  unfold push
  rw [sum_comm]
  exact sum_congr rfl fun i hi => by rw [← sum_mul, hrow i hi, one_mul]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The second moment is multiplicative on product weights and product ratios (the `herm`
chart's exact multiplicativity on tensor products, before fusion). -/
theorem chiSum_prod {ι ι' : Type*} (s : Finset ι) (s' : Finset ι') (μ₁ r₁ : ι → R)
    (μ₂ r₂ : ι' → R) :
    chiSum (s ×ˢ s') (fun p => μ₁ p.1 * μ₂ p.2) (fun p => r₁ p.1 * r₂ p.2)
      = chiSum s μ₁ r₁ * chiSum s' μ₂ r₂ := by
  unfold chiSum
  rw [sum_product, sum_mul_sum]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring

/-- **Super-multiplicativity of the centre chart on tensor products.** Fusing the channel pair
`(J₁, J₂)` into `J` is a Markov kernel; so `S(fused) ≤ S₁ S₂`, i.e.
`x^Z(Y₁ ⊗ Y₂) ≥ x^Z(Y₁) · x^Z(Y₂)`. The deficit is the information `E_Z` discards when it
forgets which piece a channel came from. -/
theorem chiSum_fused_le_mul {ι ι' κ : Type*} (s : Finset ι) (s' : Finset ι') (t : Finset κ)
    (K : ι × ι' → κ → R) (μ₁ r₁ : ι → R) (μ₂ r₂ : ι' → R) (r' : κ → R)
    (hK : ∀ p ∈ s ×ˢ s', ∀ j ∈ t, 0 ≤ K p j) (hrow : ∀ p ∈ s ×ˢ s', ∑ j ∈ t, K p j = 1)
    (hμ₁ : ∀ i ∈ s, 0 ≤ μ₁ i) (hμ₂ : ∀ i ∈ s', 0 ≤ μ₂ i)
    (hμ' : ∀ j ∈ t, 0 < push (s ×ˢ s') K (fun p => μ₁ p.1 * μ₂ p.2) j)
    (hr' : ∀ j ∈ t, push (s ×ˢ s') K (fun p => μ₁ p.1 * μ₂ p.2) j * r' j
      = push (s ×ˢ s') K (fun p => μ₁ p.1 * μ₂ p.2 * (r₁ p.1 * r₂ p.2)) j) :
    chiSum t (push (s ×ˢ s') K fun p => μ₁ p.1 * μ₂ p.2) r'
      ≤ chiSum s μ₁ r₁ * chiSum s' μ₂ r₂ := by
  rw [← chiSum_prod s s' μ₁ r₁ μ₂ r₂]
  refine chiSum_push_le _ t K _ _ r' hK hrow ?_ hμ' hr'
  intro p hp
  rw [mem_product] at hp
  exact mul_nonneg (hμ₁ _ hp.1) (hμ₂ _ hp.2)

/-- **Spectator dilution is non-negative.** For any slot function `f` monotone on the chart
values, a colour tower with non-negative weights `τ_k` and charts `x_k ≤ x'_k` (the nucleon on its
own strands, then with a spectator) has `D = Σ τ_k (f(x'_k) − f(x_k)) ≥ 0`. -/
theorem dilution_nonneg {κ : Type*} (t : Finset κ) (τ x x' : κ → R) (f : R → R)
    (hf : Monotone f) (hτ : ∀ k ∈ t, 0 ≤ τ k) (hx : ∀ k ∈ t, x k ≤ x' k) :
    0 ≤ ∑ k ∈ t, τ k * (f (x' k) - f (x k)) :=
  sum_nonneg fun k hk => mul_nonneg (hτ k hk) (sub_nonneg.mpr (hf (hx k hk)))

end QOU.MassTheory.CentreFusionDataProcessing
