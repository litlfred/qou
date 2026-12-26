import QOU.Transcendental.Confinement.HeatBathState

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A change far away has little effect

The set of links may be infinite. The weight of a finite set `Λ` of plaquettes is
`W = ∏ p ∈ Λ, f (hol p U)`, with `f > 0` on a compact group and `r f a ≤ f b`. A plaquette has at
most `s + 1` links and a link lies in at most `m` plaquettes. Put `α = m s (1 - r) / (1 + r)`.

Let `F` depend only on a finite set `S₀` of links, and by at most `D` on each. Multiply the weight
by a positive factor `H` that ignores all links within `n` steps of `S₀`. Then

  `|⟨F⟩_W - ⟨F⟩_(W H)| ≤ #S₀ D α ^ n / (1 - α)`   (`tilt_decay`).

The bound does not depend on `Λ` or `H`. The mean `⟨·⟩_(W H)` is a state (`tilted`). The heat bath of
`W` at a link that `H` ignores keeps it, because `H` comes out of the integral over the link. So
`HeatBathState.state_decay` applies.

With `H` the weight of more plaquettes this gives the infinite-volume limit (`HeatBathLimit`), and
with `H` a second observable the decay of correlations (`HeatBathClustering`).

Archimedean step: T3 `tilt_decay`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open Finset LocalWeightRatio InfluenceComparison
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E P G : Type*} [DecidableEq E] [DecidableEq P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G]

/-- The mean with weight `W H`, as a state. It is balanced for `W` at every link that `H` ignores. -/
noncomputable def tilted (M : LinkAverage E G) (W H : C(E → G, ℝ)) (hW : ∀ U, 0 < W U)
    (hH : ∀ U, 0 < H U) :
    {ν : State E G // (∀ F, ν.φ F = M.I.mean (W * H * F) / M.I.mean (W * H)) ∧
      ∀ l, (∀ U U', (∀ j, j ≠ l → U j = U' j) → H U = H U') → ν.Balanced M W l} :=
  have hX : ∀ U, 0 < (W * H) U := fun U => mul_pos (hW U) (hH U)
  ⟨{ φ := (AddMonoidHom.mulRight (M.I.mean (W * H))⁻¹).comp
        (M.I.mean.comp (AddMonoidHom.mulLeft (W * H)))
     nonneg := fun f hf => mul_nonneg (M.I.nonneg _ fun U => mul_nonneg (hX U).le (hf U))
       (inv_nonneg.2 (M.I_pos _ hX).le)
     smul := fun k f => by
       change M.I.mean (W * H * (algebraMap ℝ C(E → G, ℝ) k * f)) * _ = k * (M.I.mean _ * _)
       rw [mul_left_comm, M.I.smul, mul_assoc]; rfl
     one := by
       change M.I.mean (W * H * 1) * (M.I.mean (W * H))⁻¹ = 1
       rw [mul_one, mul_inv_cancel₀ (M.I_pos _ hX).ne'] },
   fun F => (div_eq_mul_inv _ _).symm, fun l hl K K' hK => by
    have hw : ∀ U, 0 < M.m (slice l U W) := fun U => M.m_pos _ fun g => hW _
    have ign : ∀ (X : C(E → G, ℝ)) U U', (∀ j, j ≠ l → U j = U' j) →
        M.m (slice l U X) = M.m (slice l U' X) := fun X U U' h => by
      rw [← M.A_apply, ← M.A_apply, M.indep l X U U' h]
    have hK' : ∀ U U', (∀ j, j ≠ l → U j = U' j) → K' U = K' U' := fun U U' h => by
      have h1 := hK U
      rw [ign W U U' h, ign (W * K) U U' h, ← hK U'] at h1
      exact mul_right_cancel₀ (hw U').ne' h1
    have pull : ∀ (X Y : C(E → G, ℝ)), (∀ U U', (∀ j, j ≠ l → U j = U' j) → X U = X U') → ∀ U,
        M.A l (X * Y) U = X U * M.m (slice l U Y) := fun X Y h U => by
      rw [M.A_apply, ← M.m_smul]
      congr 1
      ext g
      change X (upd l g U) * Y (upd l g U) = X U * Y (upd l g U)
      rw [h _ U fun j hj => upd_ne hj g U]
    change M.I.mean (W * H * K') * _ = M.I.mean (W * H * K) * _
    congr 1
    rw [← M.I_A l (W * H * K'), ← M.I_A l (W * H * K), show W * H * K' = H * K' * W by ring,
      show W * H * K = H * (W * K) by ring]
    congr 1
    ext U
    rw [pull _ _ (fun U U' h => by
      change H U * K' U = H U' * K' U'
      rw [hl U U' h, hK' U U' h]), pull _ _ hl, ← hK U]
    exact mul_assoc _ _ _⟩

/-- **The effect of a far factor decays geometrically, uniformly in the volume.** -/
theorem tilt_decay (M : LinkAverage E G) {edges : P → Finset E} {star : E → Finset P}
    (hstar : ∀ k p, k ∈ edges p → p ∈ star k) {m s : ℕ} (hm : ∀ k, (star k).card ≤ m)
    (hs : ∀ p, (edges p).card ≤ s + 1) {hol : P → (E → G) → G}
    (hhol : ∀ p U U', (∀ j ∈ edges p, U j = U' j) → hol p U = hol p U') {f : G → ℝ} {r : ℝ}
    (hf : ∀ a, 0 < f a) (hr0 : 0 < r) (hr1 : r ≤ 1) (hr : ∀ a b, r * f a ≤ f b)
    (hα : (1 - r) / (1 + r) * (m * s) < 1) {w : P → C(E → G, ℝ)}
    (hw : ∀ p U, w p U = f (hol p U)) {F : C(E → G, ℝ)} {S₀ : Finset E} {D : ℝ} (hD : 0 ≤ D)
    (hF0 : ∀ U U', (∀ j ∈ S₀, U j = U' j) → F U = F U')
    (hF : ∀ k U U', (∀ j, j ≠ k → U j = U' j) → |F U - F U'| ≤ D) (n : ℕ) (Λ : Finset P)
    {H : C(E → G, ℝ)} (hHpos : ∀ U, 0 < H U)
    (hH : ∀ l ∈ grow star edges S₀ n, ∀ U U', (∀ j, j ≠ l → U j = U' j) → H U = H U') :
    |M.I.mean ((∏ p ∈ Λ, w p) * F) / M.I.mean (∏ p ∈ Λ, w p) -
        M.I.mean ((∏ p ∈ Λ, w p) * H * F) / M.I.mean ((∏ p ∈ Λ, w p) * H)| ≤
      S₀.card * D * (((1 - r) / (1 + r) * (m * s)) ^ n / (1 - (1 - r) / (1 + r) * (m * s))) := by
  have hWpos : ∀ U, 0 < (∏ p ∈ Λ, w p) U := fun U => by
    rw [ContinuousMap.coe_prod, Finset.prod_apply]
    exact prod_pos fun p _ => by rw [hw]; exact hf _
  obtain ⟨ν, h1, h2⟩ := tilted M _ H hWpos hHpos
  rw [← h1]
  exact state_decay M hstar hm hs hhol hf hr0 hr1 hr hα hw hD hF0 hF n Λ ν
    fun l hl => h2 l (hH l hl)

end QOU.Transcendental.Confinement.HeatBath
