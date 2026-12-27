import QOU.Transcendental.Confinement.HeatBathDecay

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Correlations decay exponentially

In the setting of `HeatBathDecay.tilt_decay`, let `K` be a second observable, with `|K| ≤ b`, that
ignores all links within `n` steps of the links of `F`. Then

  `|⟨F K⟩ - ⟨F⟩ ⟨K⟩| ≤ 3 b #S₀ D α ^ n / (1 - α)`   (`clustering`),

uniformly in the set of plaquettes. The factor `H = K + 2 b` lies between `b` and `3 b`, and
`⟨F K⟩ - ⟨F⟩ ⟨K⟩ = ⟨H⟩ (⟨F⟩_(W H) - ⟨F⟩_W)`.

Archimedean step: T3 `clustering`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open Finset InfluenceComparison
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E P G : Type*} [DecidableEq E] [DecidableEq P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G]

/-- **Exponential decay of correlations, uniformly in the volume.** -/
theorem clustering (M : LinkAverage E G) {edges : P → Finset E} {star : E → Finset P}
    (hstar : ∀ k p, k ∈ edges p → p ∈ star k) {m s : ℕ} (hm : ∀ k, (star k).card ≤ m)
    (hs : ∀ p, (edges p).card ≤ s + 1) {hol : P → (E → G) → G}
    (hhol : ∀ p U U', (∀ j ∈ edges p, U j = U' j) → hol p U = hol p U') {f : G → ℝ} {r : ℝ}
    (hf : ∀ a, 0 < f a) (hr0 : 0 < r) (hr1 : r ≤ 1) (hr : ∀ a b, r * f a ≤ f b)
    (hα : (1 - r) / (1 + r) * (m * s) < 1) {w : P → C(E → G, ℝ)}
    (hw : ∀ p U, w p U = f (hol p U)) {F : C(E → G, ℝ)} {S₀ : Finset E} {D : ℝ} (hD : 0 ≤ D)
    (hF0 : ∀ U U', (∀ j ∈ S₀, U j = U' j) → F U = F U')
    (hF : ∀ k U U', (∀ j, j ≠ k → U j = U' j) → |F U - F U'| ≤ D) (n : ℕ) (Λ : Finset P)
    {K : C(E → G, ℝ)} {b : ℝ} (hb : 0 < b) (hK : ∀ U, |K U| ≤ b)
    (hK0 : ∀ l ∈ grow star edges S₀ n, ∀ U U', (∀ j, j ≠ l → U j = U' j) → K U = K U') :
    |M.I.mean ((∏ p ∈ Λ, w p) * (F * K)) / M.I.mean (∏ p ∈ Λ, w p) -
        M.I.mean ((∏ p ∈ Λ, w p) * F) / M.I.mean (∏ p ∈ Λ, w p) *
          (M.I.mean ((∏ p ∈ Λ, w p) * K) / M.I.mean (∏ p ∈ Λ, w p))| ≤
      3 * b * (S₀.card * D *
        (((1 - r) / (1 + r) * (m * s)) ^ n / (1 - (1 - r) / (1 + r) * (m * s)))) := by
  let H : C(E → G, ℝ) := K + algebraMap ℝ C(E → G, ℝ) (2 * b)
  have hH1 : ∀ U, 0 < H U := fun U => by
    change 0 < K U + 2 * b
    linarith [(abs_le.1 (hK U)).1]
  have h := tilt_decay M hstar hm hs hhol hf hr0 hr1 hr hα hw hD hF0 hF n Λ hH1
    fun l hl U U' hU => by
      change K U + 2 * b = K U' + 2 * b
      rw [hK0 l hl U U' hU]
  set t := (S₀.card : ℝ) * D * (((1 - r) / (1 + r) * (m * s)) ^ n / (1 - (1 - r) / (1 + r) * (m * s)))
  set W : C(E → G, ℝ) := ∏ p ∈ Λ, w p with hWdef
  have hW : ∀ U, 0 < W U := fun U => by
    rw [hWdef, ContinuousMap.coe_prod, Finset.prod_apply]
    exact prod_pos fun p _ => by rw [hw]; exact hf _
  have hZ : 0 < M.I.mean W := M.I_pos W hW
  have hZ' : 0 < M.I.mean (W * H) := M.I_pos _ fun U => mul_pos (hW U) (hH1 U)
  have e1 : M.I.mean (W * H) = M.I.mean (W * K) + 2 * b * M.I.mean W := by
    rw [← M.I.smul, ← map_add]; congr 1; ring
  have e2 : M.I.mean (W * H * F) = M.I.mean (W * (F * K)) + 2 * b * M.I.mean (W * F) := by
    rw [← M.I.smul, ← map_add]; congr 1; ring
  have h3 : M.I.mean (W * H) ≤ 3 * b * M.I.mean W := by
    have := M.I.nonneg (algebraMap ℝ C(E → G, ℝ) (3 * b) * W - W * H) fun U => by
      change 0 ≤ 3 * b * W U - W U * (K U + 2 * b)
      nlinarith [mul_le_mul_of_nonneg_left (abs_le.1 (hK U)).2 (hW U).le]
    rw [map_sub, M.I.smul] at this
    linarith
  have e3 : M.I.mean (W * (F * K)) / M.I.mean W -
      M.I.mean (W * F) / M.I.mean W * (M.I.mean (W * K) / M.I.mean W) =
      M.I.mean (W * H) / M.I.mean W *
        -(M.I.mean (W * F) / M.I.mean W - M.I.mean (W * H * F) / M.I.mean (W * H)) := by
    have h1 := hZ.ne'
    have h2 := hZ'.ne'
    rw [e2]
    field_simp
    rw [e1]
    ring
  rw [e3, abs_mul, abs_neg, abs_of_pos (div_pos hZ' hZ)]
  exact mul_le_mul ((div_le_iff₀ hZ).2 h3) h (abs_nonneg _) (by positivity)

end QOU.Transcendental.Confinement.HeatBath
