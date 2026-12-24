/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.EdgeWedge
import QOU.Transcendental.MassTheory.IdealPoincareEdgeStep.SectorTiling

/-!
# The tetrahedra around an edge tile a neighbourhood of it

Normalise an edge of an ideal triangulation to the vertical geodesic over `0`, and take an
interior point `t₀ j` of it. Each of the `N` tetrahedra met going round the edge is cut out by
four geodesic half-spaces (`halfSpaces (H s)`). Two of its faces contain the edge: they are
the vertical half-planes `Im(e^{−iφ_s} z) > 0` and `Im(e^{−iφ_{s+1}} z) < 0`, up to positive
factors (`QOU.Core.EdgeWedge.eval_emb_edgeFace_eq_im`). The other two faces are strictly
positive at `t₀ j` (`QOU.Core.EdgeWedge.farFace_A_pos`, `farFace_D_pos`).

If the directions turn by `φ₀ < φ₁ < ⋯ < φ_N = φ₀ + 2π`, each step less than `π` (the
dihedral angles around the edge sum to `2π`), then

* the open tetrahedra are pairwise disjoint, and
* every point near `t₀ j` lies in one of the closed tetrahedra.

This is the edge step of Poincaré's polyhedron theorem (milestone P2), in the normalised
picture; the far faces only need continuity (`F_H` is a polynomial,
`QOU.Core.EdgeWedge.eval_emb_expand`),
the angular part is `sector_tiling`.

Archimedean (ℝ): `exp`, `π` — §7c.
Archimedean step: T3 local_edge_tiling

-- Ref: [ratcliffe] §11.2 (the cycle condition at an edge); [maskit1971]
-/

namespace QOU.Archimedean.IdealPoincareEdgeStep

open Real Complex QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.QuaternionPoincare QOU.Core.EdgeWedge

/-- **Local edge tiling.** Around an interior point `t₀ j` of an edge, `N` tetrahedra whose
edge faces turn through the directions `φ₀ < ⋯ < φ_N = φ₀ + 2π` (steps `< π`) have pairwise
disjoint interiors, and their closures cover a neighbourhood of `t₀ j`. -/
theorem local_edge_tiling {N : ℕ} (φ : ℕ → ℝ) (hmono : ∀ s < N, φ s < φ (s + 1))
    (hlt : ∀ s < N, φ (s + 1) - φ s < π) (hsum : φ N = φ 0 + 2 * π) (t₀ : ℝ)
    (H : ℕ → Fin 4 → HermForm ℝ) (hβ : ∀ s k, Horiz (H s k).β)
    (hface : ∀ s < N, ∀ k,
      (∃ c c' : ℝ, 0 < c ∧ 0 < c' ∧ ∀ p, c * (H s k).eval (emb p) =
        c' * ((starRingEnd ℂ) (exp (φ s * I)) * (⟨p 0, p 1⟩ : ℂ)).im) ∨
      (∃ c c' : ℝ, 0 < c ∧ 0 < c' ∧ ∀ p, c * (H s k).eval (emb p) =
        -(c' * ((starRingEnd ℂ) (exp (φ (s + 1) * I)) * (⟨p 0, p 1⟩ : ℂ)).im)) ∨
      0 < (H s k).A * t₀ ^ 2 + (H s k).D)
    (hlow : ∀ s < N, ∃ k, ∃ c c' : ℝ, 0 < c ∧ 0 < c' ∧ ∀ p, c * (H s k).eval (emb p) =
        c' * ((starRingEnd ℂ) (exp (φ s * I)) * (⟨p 0, p 1⟩ : ℂ)).im)
    (hup : ∀ s < N, ∃ k, ∃ c c' : ℝ, 0 < c ∧ 0 < c' ∧ ∀ p, c * (H s k).eval (emb p) =
        -(c' * ((starRingEnd ℂ) (exp (φ (s + 1) * I)) * (⟨p 0, p 1⟩ : ℂ)).im)) :
    (∀ s < N, ∀ s' < N, s ≠ s' → Disjoint (halfSpaces (H s)) (halfSpaces (H s'))) ∧
      ∀ᶠ p in nhds (![0, 0, t₀] : Fin 3 → ℝ), ∃ s < N, ∀ k, 0 ≤ (H s k).eval (emb p) := by
  obtain ⟨hdisj, hcover⟩ := sector_tiling φ hmono hlt hsum
  -- an open tetrahedron lies over its open sector
  have hsec : ∀ s < N, ∀ p ∈ halfSpaces (H s), (⟨p 0, p 1⟩ : ℂ) ∈ sector (φ s) (φ (s + 1)) := by
    intro s hs p hp
    obtain ⟨k₁, c₁, d₁, hc₁, hd₁, he₁⟩ := hlow s hs
    obtain ⟨k₂, c₂, d₂, hc₂, hd₂, he₂⟩ := hup s hs
    have h₁ := mul_pos hc₁ (hp.2 k₁)
    have h₂ := mul_pos hc₂ (hp.2 k₂)
    rw [he₁ p] at h₁
    rw [he₂ p] at h₂
    refine ⟨pos_of_mul_pos_right h₁ hd₁.le, ?_⟩
    by_contra hc
    push_neg at hc
    nlinarith [mul_nonneg hd₂.le hc]
  refine ⟨fun s hs s' hs' hne => ?_, ?_⟩
  · rw [Set.disjoint_left]
    intro p hp hp'
    exact Set.disjoint_left.mp (hdisj s hs s' hs' hne) (hsec s hs p hp) (hsec s' hs' p hp')
  -- the far faces stay positive near `t₀ j`
  have hev : ∀ᶠ p in nhds (![0, 0, t₀] : Fin 3 → ℝ), ∀ s ∈ Finset.range N, ∀ k : Fin 4,
      0 < (H s k).A * t₀ ^ 2 + (H s k).D → 0 < (H s k).eval (emb p) := by
    rw [Filter.eventually_all_finset]
    intro s _
    rw [Filter.eventually_all]
    intro k
    by_cases h : 0 < (H s k).A * t₀ ^ 2 + (H s k).D
    · -- `p ↦ F_H(p)` is a polynomial, so it stays positive near `t₀ j`
      have hcont : Continuous fun p : Fin 3 → ℝ => (H s k).eval (emb p) := by
        simp only [eval_emb_expand]
        fun_prop
      have h' : 0 < (H s k).eval (emb ![0, 0, t₀]) := by rw [eval_emb_edge _ (hβ s k)]; exact h
      filter_upwards [hcont.continuousAt.eventually (lt_mem_nhds h')] with p hp _ using hp
    · exact Filter.Eventually.of_forall fun p h' => absurd h' h
  have hN : 0 < N := by
    rcases Nat.eq_zero_or_pos N with rfl | h
    · have := pi_pos; linarith
    · exact h
  filter_upwards [hev] with p hp
  by_cases hz : (⟨p 0, p 1⟩ : ℂ) = 0
  · refine ⟨0, hN, fun k => ?_⟩
    rcases hface 0 hN k with ⟨c, d, hc, hd, he⟩ | ⟨c, d, hc, hd, he⟩ | hf
    · have h := he p
      rw [hz] at h
      simp only [mul_zero, Complex.zero_im] at h
      exact le_of_eq ((mul_eq_zero.mp h).resolve_left hc.ne').symm
    · have h := he p
      rw [hz] at h
      simp only [mul_zero, Complex.zero_im, neg_zero] at h
      exact le_of_eq ((mul_eq_zero.mp h).resolve_left hc.ne').symm
    · exact (hp 0 (Finset.mem_range.2 hN) k hf).le
  · obtain ⟨s, hs, h₁, h₂⟩ := hcover _ hz
    refine ⟨s, hs, fun k => ?_⟩
    rcases hface s hs k with ⟨c, d, hc, hd, he⟩ | ⟨c, d, hc, hd, he⟩ | hf
    · have h := he p
      have : 0 ≤ c * (H s k).eval (emb p) := by rw [h]; exact mul_nonneg hd.le h₁
      exact nonneg_of_mul_nonneg_right (by linarith) hc
    · have h := he p
      have : 0 ≤ c * (H s k).eval (emb p) := by
        rw [h]; exact neg_nonneg.2 (mul_nonpos_of_nonneg_of_nonpos hd.le h₂)
      exact nonneg_of_mul_nonneg_right (by linarith) hc
    · exact (hp s (Finset.mem_range.2 hs) k hf).le

end QOU.Archimedean.IdealPoincareEdgeStep
