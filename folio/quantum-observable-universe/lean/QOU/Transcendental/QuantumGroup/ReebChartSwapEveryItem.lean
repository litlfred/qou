import QOU.QuantumGroup.ChartRowWeights
import QOU.Transcendental.QuantumGroup.ReebChartSwapCircle

/-!
# The chart swaps and the Reeb flow of the quantum projective line, every item

The statement of `ReebChartSwapCircle` with the description of the functions on `ℙ(V)`, the chart
coordinate, the left translations, and the case of other base rings.

Archimedean step: T3 `reeb_chart_swap_every_item`.
-/

namespace QOU.Transcendental.QuantumGroup.ReebChartSwapCircle

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.QuantumGroup.PodlesStrongGrading QOU.QuantumGroup.PodlesChartRotation

/-- **Every item of the page on the chart swaps and the Reeb flow.** Let `q` be a unit of `ℂ`, and let
the functions on `ℙ(V)` be the elements of weight `0`, which `αβ, βγ, γδ` generate. The phases `e^{iθ}`
are the numbers of absolute value `1`. There is exactly one algebra endomorphism, `ρ_θ`, that fixes
`βγ` and multiplies `γδ` by `e^{iθ}` and `αβ` by `e^{-iθ}`; it is an automorphism and fixes `αδ`. The
Reeb flow `φ_t` is the left translation by `diag (e^{it/2}, e^{-it/2})`, and `φ_t = ρ_{-t}`. In every
algebra in which `αδ` becomes a unit, `ρ_θ` multiplies the coordinate `Z = (γδ)(αδ)⁻¹` by `e^{iθ}` and
`φ_t` multiplies it by `e^{-it}`; if `α` and `δ` become units, then `Z = γ α⁻¹`. The chart swaps, the
Reeb flow and the torus are the same subgroup. Over any commutative ring, for a subgroup `U` of the
units, the rotations and the translations by elements of `U` agree if and only if every element of `U`
is the square of an element of `U`; over `ℤ` this fails for `U = {1, −1}`. In a
`ℤ`-grading in which the rows `(α, β)` and `(γ, δ)` are homogeneous of weights `m` and `n`, `n = −m`
and `γ α⁻¹` has weight `−2 m`. For real `t`, the left translation by `diag (e^{t/2}, e^{-t/2})` is
`Z ↦ e^{-t} Z`, and it is in the torus only for `t = 0`. -/
theorem reeb_chart_swap_every_item (q : ℂˣ) :
    ((∀ x : OqSU2 ℂ q, x ∈ sphere q ↔ x ∈ F q 0) ∧
      sphere (R := ℂ) q = Algebra.adjoin ℂ {α q * β q, β q * γ q, γ q * δ q}) ∧
    ((∀ z : ℂˣ, z ∈ phase.range ↔ ‖(z : ℂ)‖ = 1) ∧
      ∀ θ : ℝ, (phase (Multiplicative.ofAdd θ) : ℂ) = Complex.exp (θ * Complex.I)) ∧
    (∀ θ : Multiplicative ℝ,
      (∃! f : sphere (R := ℂ) q →ₐ[ℂ] sphere (R := ℂ) q, f (bg q) = bg q ∧
        f (gd q) = (phase θ : ℂ) • gd q ∧ f (ab q) = (((phase θ)⁻¹ : ℂˣ) : ℂ) • ab q) ∧
      chartSwap q phase θ (bg q) = bg q ∧ chartSwap q phase θ (gd q) = (phase θ : ℂ) • gd q ∧
      chartSwap q phase θ (ab q) = (((phase θ)⁻¹ : ℂˣ) : ℂ) • ab q ∧
      chartSwap q phase θ (ad q) = ad q) ∧
    (∀ (t : ℝ) (x : sphere (R := ℂ) q),
      (reebFlow q phase half (Multiplicative.ofAdd t) x : OqSU2 ℂ q) =
        leftTrans q (diagCharAlgHom q (phase (Multiplicative.ofAdd (t / 2)))) x) ∧
    (∀ t : Multiplicative ℝ, reebFlow q phase half t = chartSwap q phase t⁻¹) ∧
    (∀ {B : Type*} [Ring B] [Algebra ℂ B] (ι : sphere (R := ℂ) q →ₐ[ℂ] B) (e : Bˣ), ι (ad q) = e →
      ∀ t : Multiplicative ℝ,
        ι (chartSwap q phase t (gd q)) * ((e⁻¹ : Bˣ) : B)
          = (phase t : ℂ) • (ι (gd q) * ((e⁻¹ : Bˣ) : B)) ∧
        ι (reebFlow q phase half t (gd q)) * ((e⁻¹ : Bˣ) : B)
          = (phase t⁻¹ : ℂ) • (ι (gd q) * ((e⁻¹ : Bˣ) : B))) ∧
    (∀ {B : Type*} [Ring B] [Algebra ℂ B] (ι : OqSU2 ℂ q →ₐ[ℂ] B) (a d : Bˣ), ι (α q) = a →
      ι (δ q) = d → ι (ad (R := ℂ) q) = (a * d : Bˣ) ∧
        ι (gd (R := ℂ) q) * (((a * d)⁻¹ : Bˣ) : B) = ι (γ q) * ((a⁻¹ : Bˣ) : B)) ∧
    ((chartSwap q phase).range = torus q phase ∧ (reebFlow q phase half).range = torus q phase ∧
      (chartSwap q phase).range = (reebFlow q phase half).range) ∧
    (∀ {R : Type*} [CommRing R] (p : Rˣ) (U : Subgroup Rˣ),
      U.map (chartRot (R := R) p) = U.map (leftTorus p) ↔ ∀ u ∈ U, ∃ t ∈ U, t ^ 2 = u) ∧
    (∀ p : ℤˣ, (⊤ : Subgroup ℤˣ).map (chartRot p) ≠ (⊤ : Subgroup ℤˣ).map (leftTorus p)) ∧
    (∀ {R : Type*} [CommRing R] (p : Rˣ) {B σ : Type*} [Ring B] [Nontrivial B] [Algebra R B]
      [SetLike σ B] [AddSubgroupClass σ B] (𝒜 : ℤ → σ) [GradedRing 𝒜],
      algebraMap R B p ∈ 𝒜 0 → ∀ (ι : OqSU2 R p →ₐ[R] B) {m n : ℤ}, ι (α p) ∈ 𝒜 m →
        ι (β p) ∈ 𝒜 m → ι (γ p) ∈ 𝒜 n → ι (δ p) ∈ 𝒜 n →
        n = -m ∧ ∀ a : Bˣ, ι (α p) = a → ι (γ p) * ((a⁻¹ : Bˣ) : B) ∈ 𝒜 (-2 * m)) ∧
    ∀ (t : ℝ) (s : ℂˣ), (s : ℂ) = Real.exp (t / 2) →
      leftTorus q s (gd q) = (Real.exp (-t) : ℂ) • gd (R := ℂ) q ∧
      leftTorus q s (ad q) = ad (R := ℂ) q ∧ (leftTorus q s ∈ torus q phase ↔ t = 0) := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := reeb_circle_eq_chart_circle q
  refine ⟨⟨fun x => mem_sphere_iff q, rfl⟩, ⟨h1, h2⟩, fun θ => ?_, fun t x => ?_, h4,
    fun ι e he t => ?_, fun ι a d ha hd => chart_eq q ι a d ha hd, h5,
    fun p U => map_chartRot_eq_map_leftTorus_iff p U, map_chartRot_ne_int,
    fun p _ _ _ _ _ _ _ 𝒜 _ hρ ι _ _ ha hb hc hd =>
      QOU.QuantumGroup.ChartRowWeights.row_weights p 𝒜 hρ ι ha hb hc hd, fun t s hs => ?_⟩
  · obtain ⟨k1, k2, k3, k4, k5⟩ := h3 θ
    exact ⟨⟨_, ⟨k1, k3, k4⟩, fun f hf => k5 f hf.1 hf.2.1 hf.2.2⟩, k1, k3, k4, k2⟩
  · have e : phase (Multiplicative.ofAdd (t / 2)) =
        phase (AddMonoidHom.toMultiplicative half (Multiplicative.ofAdd t)) := by
      change phase (Multiplicative.ofAdd (t / 2)) = phase (Multiplicative.ofAdd (t * (1 / 2)))
      rw [div_eq_mul_one_div]
    rw [e]
    exact leftTorus_coe q _ x
  · refine ⟨(chartRot_chart q ι _ e he).2, ?_⟩
    rw [h4]; exact (chartRot_chart q ι _ e he).2
  · have hv : (((s⁻¹ ^ 2 : ℂˣ)) : ℂ) = Real.exp (-t) := by
      rw [Units.val_pow_eq_pow_val, Units.val_inv_eq_inv_val, hs, ← Complex.ofReal_inv,
        ← Complex.ofReal_pow, ← Real.exp_neg, ← Real.exp_nat_mul]
      congr 2; push_cast; ring
    refine ⟨?_, ?_, ⟨fun h => ?_, fun h => ?_⟩⟩
    · rw [leftTorus_eq_chartRot, chartRot_gd, hv]
    · rw [leftTorus_eq_chartRot, chartRot_ad]
    · rw [← h5.1] at h
      obtain ⟨θ, e⟩ := h
      have e2 : phase θ = s⁻¹ ^ 2 := chartRot_injective q (e.trans (leftTorus_eq_chartRot q s))
      have e3 := (h1 (s⁻¹ ^ 2)).1 ⟨θ, e2⟩
      rw [hv, Complex.norm_real, Real.norm_of_nonneg (Real.exp_pos _).le, Real.exp_eq_one_iff] at e3
      linarith
    · have : s = 1 := Units.ext (by rw [hs, h]; simp)
      rw [this, map_one]; exact one_mem _

end QOU.Transcendental.QuantumGroup.ReebChartSwapCircle
