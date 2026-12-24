/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkOrient
import QOU.Core.CuspWalkHolonomy
import QOU.Core.CuspLinkTriangle

/-!
# QOU.Core.CuspLinkCuspGroup — the cusp group translates the developed cusp link

Let the vertex vectors `W` carry a cusp weight `ψ` (`d² ψ(partner) = ψ`, the completeness
condition at the cusp), and let `g₀` put the cusp vertex `W c₀` at `∞`, `g₀ W c₀ = (μ₀, 0)`.

* `link_cusp_inf`: the cusp vertex of every developed tile is at `∞`.
* `cusp_conj`: for a closed walk `t` at `c₀`, `g₀ t g₀⁻¹ = [[ε, b], [0, ε]]` with `ε² = 1`:
  the walk fixes the cusp line with multiplier `ε`, and the weight forces `ε² = 1`.
  So `g₀ t g₀⁻¹` acts on the link plane as the translation by `cuspShift g₀ t = ε b`
  (`conj_smul_eq`).
* `linkVertex_snd_ne`: when the four vertex lines of each tetrahedron are distinct, every
  other vertex of a developed tile is finite.
* `linkVertex_smul_add`, `mem_linkTile_smul`, `linkCross_smul`, `linkRel_smul`: the closed
  walks move tiles, faces and gluings by that translation.
* `linkVertex_mem_linkTile`: the corners of a positively oriented tile lie in it.

Ring arithmetic and the combinatorics of the gluing.

-- Ref: [thurston1978] Ch. 4 (the cusp group acts on the link plane by translations)
-/

namespace QOU.Core.CuspLinkCuspGroup

open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTiles
open QOU.Core.CuspLinkAction QOU.Core.CuspLinkOrient QOU.Core.CuspWalkHolonomy
open QOU.Core.CuspLinkTriangle QOU.Core.PlaneTriangle

variable {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
  (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C)

/-- The translation of the link plane made by the closed walk `t`. -/
def cuspShift (t : SL2C) : ℂ := (g₀ * t * g₀⁻¹) 0 0 * (g₀ * t * g₀⁻¹) 0 1

/-- The corners of a positively oriented tile lie in it. -/
theorem linkVertex_mem_linkTile {j : LinkIdx G pair c₀} (ho : LinkOriented W g₀ j) (k : Fin 4)
    (hk : k ≠ j.1.1.2) : linkVertex W g₀ j k ∈ linkTile W g₀ j := by
  rw [linkTile_eq_edge W g₀ j k hk]
  have h := linkOriented_edge W g₀ ho k hk
  refine ⟨h.le, le_of_eq ?_, le_of_eq ?_⟩ <;> simp only [cross, Complex.sub_re, Complex.sub_im] <;> ring

/-- The cross-section of `linkIdxSMul` and a face crossing commute. -/
theorem linkCross_smul {t : SL2C} (ht : CuspReach G pair c₀ c₀ t) (j : LinkIdx G pair c₀)
    (f : Fin 4) (hf : f ≠ j.1.1.2) :
    linkIdxSMul ht (linkCross j f hf) = linkCross (linkIdxSMul ht j) f hf := by
  apply Subtype.ext
  simp [linkIdxSMul, linkCross, mul_assoc]

/-- **The cusp vertex of every developed tile is at `∞`.** -/
theorem link_cusp_inf
    (hpv : ∀ i k m, m ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, m)) =
      d • W ((G.partner i k).1, G.perm i k m))
    {μ₀ : ℂ} (hμ₀ : μ₀ ≠ 0) (hg₀ : linSL g₀ (W c₀) = (μ₀, 0)) (k : LinkIdx G pair c₀) :
    ∃ μ : ℂ, μ ≠ 0 ∧ linSL (g₀ * k.1.2) (W (k.1.1.1, k.1.1.2)) = (μ, 0) := by
  obtain ⟨κ, hκ0, hκ⟩ := cuspReach_vertex_ne W hpv k.2
  refine ⟨κ * μ₀, mul_ne_zero hκ0 hμ₀, ?_⟩
  change linSL (g₀ * k.1.2) (W k.1.1) = _
  rw [linSL_mul, hκ, linSL_smul, hg₀]
  simp

/-- Every other vertex of a developed tile is finite. -/
theorem linkVertex_snd_ne
    (hpv : ∀ i k m, m ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, m)) =
      d • W ((G.partner i k).1, G.perm i k m))
    {μ₀ : ℂ} (hμ₀ : μ₀ ≠ 0) (hg₀ : linSL g₀ (W c₀) = (μ₀, 0))
    (hdet : ∀ i a b, a ≠ b → vdet (W (i, a)) (W (i, b)) ≠ 0)
    (j : LinkIdx G pair c₀) (k : Fin 4) (hk : k ≠ j.1.1.2) :
    (linSL (g₀ * j.1.2) (W (j.1.1.1, k))).2 ≠ 0 := by
  obtain ⟨μ, hμ, hm⟩ := link_cusp_inf W g₀ hpv hμ₀ hg₀ j
  intro h0
  apply hdet j.1.1.1 j.1.1.2 k (Ne.symm hk)
  rw [← vdet_linSL (g₀ * j.1.2), hm]
  simp [vdet, h0]

section cusp

variable (ψ : Fin n × Fin 4 → ℂ) (hψ : ∀ c, ψ c ≠ 0)
  (hpv : ∀ i k m, m ≠ k → ∃ d : ℂ, linSL (pair i k) (W (i, m)) =
    d • W ((G.partner i k).1, G.perm i k m) ∧
      d ^ 2 * ψ ((G.partner i k).1, G.perm i k m) = ψ (i, m))
  {μ₀ : ℂ} (hμ₀ : μ₀ ≠ 0) (hg₀ : linSL g₀ (W c₀) = (μ₀, 0))

include hψ hpv hμ₀ hg₀ in
/-- **A closed walk is a translation seen from the cusp**: `g₀ t g₀⁻¹ = [[ε, b], [0, ε]]`
with `ε² = 1`. -/
theorem cusp_conj {t : SL2C} (ht : CuspReach G pair c₀ c₀ t) :
    ∃ ε : ℂ, ε ^ 2 = 1 ∧ (g₀ * t * g₀⁻¹) 1 0 = 0 ∧ (g₀ * t * g₀⁻¹) 0 0 = ε ∧
      (g₀ * t * g₀⁻¹) 1 1 = ε := by
  obtain ⟨κ, hκ, hψκ⟩ := cuspReach_vertex W ψ hψ hpv ht
  have hκ2 : κ ^ 2 = 1 := by
    have h : 1 * ψ c₀ = κ ^ 2 * ψ c₀ := by rw [one_mul]; exact hψκ
    exact (mul_right_cancel₀ (hψ c₀) h).symm
  have hκ0 : κ ≠ 0 := by rintro rfl; simp at hκ2
  set u := g₀ * t * g₀⁻¹ with hu
  have hW : linSL g₀⁻¹ (μ₀, 0) = W c₀ := by rw [← hg₀, linSL_inv_linSL]
  have e1 : linSL u (μ₀, 0) = (κ * μ₀, 0) := by
    rw [hu, linSL_mul, linSL_mul, hW, hκ, linSL_smul, hg₀]
    simp
  have e2 : linSL u (μ₀, 0) = (μ₀ * u 0 0, μ₀ * u 1 0) := by
    have : ((μ₀, 0) : ℂ × ℂ) = μ₀ • ((1 : ℂ), (0 : ℂ)) := by simp
    rw [this, linSL_smul, linSL_one_zero]
    simp
  rw [e1] at e2
  have h10 : u 1 0 = 0 := by
    have := congrArg Prod.snd e2
    simp only at this
    exact (mul_eq_zero.mp this.symm).resolve_left hμ₀
  have h00 : u 0 0 = κ := by
    have := congrArg Prod.fst e2
    simp only at this
    exact (mul_left_cancel₀ hμ₀ (by rw [← this, mul_comm])).symm
  have hd := linSL_det u
  rw [h10, mul_zero, sub_zero, h00] at hd
  have h11 : u 1 1 = κ := by
    have : κ * u 1 1 = κ * κ := by rw [hd, ← pow_two, hκ2]
    exact mul_left_cancel₀ hκ0 this
  exact ⟨κ, hκ2, h10, h00, h11⟩

include hψ hpv hμ₀ hg₀ in
/-- **The conjugated closed walk acts on the link plane as a translation.** -/
theorem conj_smul_eq {t : SL2C} (ht : CuspReach G pair c₀ c₀ t)
    (hu : g₀ * t * g₀⁻¹ ∈ upperSL) (z : ℂ) :
    (⟨g₀ * t * g₀⁻¹, hu⟩ : upperSL) • z = z + cuspShift g₀ t := by
  obtain ⟨ε, hε, -, h00, h11⟩ := cusp_conj W g₀ ψ hψ hpv hμ₀ hg₀ ht
  rw [upperSL.smul_eq_add _ hε h00 h11, cuspShift, h00]

include hψ hpv hμ₀ hg₀ in
/-- **A closed walk translates the vertices of every tile.** -/
theorem linkVertex_smul_add (hdet : ∀ i a b, a ≠ b → vdet (W (i, a)) (W (i, b)) ≠ 0)
    {t : SL2C} (ht : CuspReach G pair c₀ c₀ t) (j : LinkIdx G pair c₀) (k : Fin 4)
    (hk : k ≠ j.1.1.2) :
    linkVertex W g₀ (linkIdxSMul ht j) k = linkVertex W g₀ j k + cuspShift g₀ t := by
  obtain ⟨ε, -, h10, -, -⟩ := cusp_conj W g₀ ψ hψ hpv hμ₀ hg₀ ht
  have hu : g₀ * t * g₀⁻¹ ∈ upperSL := h10
  have hpv1 : ∀ i k m, m ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, m)) =
      d • W ((G.partner i k).1, G.perm i k m) := fun i k m hm => by
    obtain ⟨d, h1, h2⟩ := hpv i k m hm
    refine ⟨d, ?_, h1⟩
    rintro rfl
    exact hψ (i, m) (by rw [← h2]; ring)
  rw [linkVertex_smul W g₀ ht hu j k (linkVertex_snd_ne W g₀ hpv1 hμ₀ hg₀ hdet j k hk),
    conj_smul_eq W g₀ ψ hψ hpv hμ₀ hg₀ ht hu]

include hψ hpv hμ₀ hg₀ in
/-- **A closed walk translates every tile.** -/
theorem mem_linkTile_smul (hdet : ∀ i a b, a ≠ b → vdet (W (i, a)) (W (i, b)) ≠ 0)
    {t : SL2C} (ht : CuspReach G pair c₀ c₀ t) (j : LinkIdx G pair c₀) (z : ℂ) :
    z + cuspShift g₀ t ∈ linkTile W g₀ (linkIdxSMul ht j) ↔ z ∈ linkTile W g₀ j :=
  mem_linkTile_translate W g₀ j (linkIdxSMul ht j) _ rfl
    (fun k hk => linkVertex_smul_add W g₀ ψ hψ hpv hμ₀ hg₀ hdet ht j k hk) z

include hψ hpv hμ₀ hg₀ in
/-- **A closed walk translates the gluing.** -/
theorem linkRel_smul (hdet : ∀ i a b, a ≠ b → vdet (W (i, a)) (W (i, b)) ≠ 0)
    {t : SL2C} (ht : CuspReach G pair c₀ c₀ t) {y : ℂ} {j k : LinkIdx G pair c₀}
    (h : linkRel W g₀ y j k) :
    linkRel W g₀ (y + cuspShift g₀ t) (linkIdxSMul ht j) (linkIdxSMul ht k) := by
  induction h with
  | rel a b hab =>
    obtain ⟨ha, hb, f, hf, rfl⟩ := hab
    refine .rel _ _ ⟨(mem_linkTile_smul W g₀ ψ hψ hpv hμ₀ hg₀ hdet ht a y).2 ha,
      (mem_linkTile_smul W g₀ ψ hψ hpv hμ₀ hg₀ hdet ht _ y).2 hb, f, hf, ?_⟩
    exact linkCross_smul ht a f hf
  | refl => exact .refl _
  | symm _ _ _ ih => exact .symm _ _ ih
  | trans _ _ _ _ _ ih₁ ih₂ => exact .trans _ _ _ ih₁ ih₂

end cusp

end QOU.Core.CuspLinkCuspGroup
