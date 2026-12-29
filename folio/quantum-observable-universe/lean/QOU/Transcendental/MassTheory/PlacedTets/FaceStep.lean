/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.PlacedTets.FaceConditions
import QOU.Core.PlacedTetSides
import QOU.Core.GluingPermSign
import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron
import QOU.Transcendental.MassTheory.IdealPoincareFaceStep.ChimneyOrientation

/-!
# The face step of Poincaré's polyhedron theorem for a placed ideal gluing

For a placed family of ideal tetrahedra satisfying the hypotheses
`PlacedIdealGluing.Conditions` of `IdealPoincarePolyhedron`, the face-pairing element
`pair i k` carries the outer side of face `k` of tetrahedron `i` onto the inner side of the
partner face: for every `p ∈ H³`,

  `pair i k · p` is on the inner side of face `(partner i k)` of its tetrahedron
  ⟺ `p` is on the outer side of face `k` of tetrahedron `i`.

So the two tetrahedra glued along a face lie on opposite sides of it, which is milestone P1
of `docs/audits/2026-12-14-hyperbolic-3-space-library-plan.md`. The face of tetrahedron `j`
opposite its vertex `f` is the zero set of the geodesic-plane form
`(g_j⁻¹)* (tetForms … f) g_j⁻¹` whose positive side contains the tetrahedron
(`PlacedIdealTetHalfSpaces.placedIdealTet_eq_halfSpaces`); the vertices
`p = e^{iθ}` are written through `Complex.exp`, as in `stdVertexOf`.

The proof is the ring algebra of `QOU.Core.PlacedTetSides.faceStep` (the face form of three
ideal vertices is alternating and `SL(2)`-invariant; an odd relabelling flips the side), fed
with the one archimedean input that each chimney is positively oriented,
`orient = 8 sin α sin β sin γ · i` (`orient4_stdV_exp`), and `|e^{iθ}| = 1`.

Archimedean (ℝ): `exp`, `sin`, `π` — §7c.

Archimedean step: T3 faceStep_of_faces

-- Ref: [ratcliffe] §11.2 (Poincaré's fundamental polyhedron theorem: the side pairing
-- condition); [epstein-petronio1994] ; [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.IdealPoincare

open QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing QOU.Core.GeodesicHermitianForm
open QOU.Core.GeodesicHermitianMobius QOU.Core.IdealTetHermitianFaces QOU.Core.IdealFaceForm
open QOU.Core.IdealTetSideForms QOU.Core.PlacedTetSides QOU.Core.IdealGluingCombinatorics
open QOU.Archimedean.IdealPoincareFaceStep Real

namespace PlacedIdealGluing

/-- **The face step.** For a placed ideal gluing satisfying the Poincaré conditions, the face
pairing `pair i k` carries the outer side of face `k` of tetrahedron `i` onto the inner side
of the partner face. -/
theorem faceStep_of_faces {n : ℕ} (D : PlacedIdealGluing n) (hC : D.FaceConditions)
    (i : Fin n) (k : Fin 4) {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    0 < (pullSL (tetForms
        ((Complex.exp (D.t (D.partner i k).1 * Complex.I)).re,
          (Complex.exp (D.t (D.partner i k).1 * Complex.I)).im)
        ((Complex.exp ((D.t (D.partner i k).1 + 2 * D.γ (D.partner i k).1 : ℝ) * Complex.I)).re,
          (Complex.exp ((D.t (D.partner i k).1 + 2 * D.γ (D.partner i k).1 : ℝ) *
            Complex.I)).im)
        ((Complex.exp ((D.t (D.partner i k).1 + 2 * D.γ (D.partner i k).1 +
            2 * D.α (D.partner i k).1 : ℝ) * Complex.I)).re,
          (Complex.exp ((D.t (D.partner i k).1 + 2 * D.γ (D.partner i k).1 +
            2 * D.α (D.partner i k).1 : ℝ) * Complex.I)).im)
        (D.partner i k).2) (D.g (D.partner i k).1)⁻¹).eval
          (emb (poincareExt (D.pair i k) p)) ↔
      (pullSL (tetForms
        ((Complex.exp (D.t i * Complex.I)).re, (Complex.exp (D.t i * Complex.I)).im)
        ((Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I)).re,
          (Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I)).im)
        ((Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)).re,
          (Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)).im)
        k) (D.g i)⁻¹).eval (emb p) < 0 := by
  obtain ⟨hW1, hW2, hW3, hW4, hW5⟩ := hC.wellFormed
  set j := (D.partner i k).1 with hj
  set k' := (D.partner i k).2 with hk'
  -- `|e^{iθ}| = 1`
  have hn : ∀ x : ℝ, Complex.normSq (Complex.exp (x * Complex.I)) = 1 := fun x => by
    rw [Complex.normSq_apply, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
    nlinarith [sin_sq_add_cos_sq x]
  -- each chimney is positively oriented
  have hsinpos : ∀ l, 0 < sin (D.α l) * sin (D.β l) * sin (D.γ l) := fun l => by
    have h1 := hC.α_pos l
    have h2 := hC.β_pos l
    have h3 := hC.γ_pos l
    have hs := hC.angle_sum l
    refine mul_pos (mul_pos ?_ ?_) ?_ <;> apply sin_pos_of_pos_of_lt_pi <;> linarith
  have hor : ∀ l, orient4 (stdV (Complex.exp (D.t l * Complex.I))
      (Complex.exp ((D.t l + 2 * D.γ l : ℝ) * Complex.I))
      (Complex.exp ((D.t l + 2 * D.γ l + 2 * D.α l : ℝ) * Complex.I))) =
      ((8 * sin (D.α l) * sin (D.β l) * sin (D.γ l) : ℝ) : ℂ) * Complex.I :=
    fun l => orient4_stdV_exp (hC.angle_sum l)
  -- the chosen vertex vectors, in `ℂ × ℂ`
  choose κ hκ0 hκ using hC.vertex_spec
  have hVpair : ∀ l m, ((D.V l m 0, D.V l m 1) : ℂ × ℂ) = κ l m • linSL (D.g l)
      (stdV (Complex.exp (D.t l * Complex.I)) (Complex.exp ((D.t l + 2 * D.γ l : ℝ) * Complex.I))
        (Complex.exp ((D.t l + 2 * D.γ l + 2 * D.α l : ℝ) * Complex.I)) m) := by
    intro l m
    rw [hκ l m]
    have hm : m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 := by fin_cases m <;> simp
    rcases hm with rfl | rfl | rfl | rfl <;>
      simp [stdVertex, stdVertexOf, sl_mulVec_zero, sl_mulVec_one, linSL, lin, stdV,
        mul_comm]
  -- the relabelling `perm i k` as an odd permutation
  have hleft : ∀ m, D.perm j k' (D.perm i k m) = m := fun m => hW4 i k m
  have hright : ∀ m, D.perm i k (D.perm j k' m) = m := fun m => by
    have h := hW4 j k' m
    rwa [show D.partner j k' = (i, k) from hW2 i k] at h
  let σ : Equiv.Perm (Fin 4) := ⟨D.perm i k, D.perm j k', hleft, hright⟩
  have hσ : Equiv.Perm.sign σ = -1 :=
    QOU.Core.GluingPermSign.sign_eq_neg_one_of_inversions σ (hW5 i k)
  have hσk : σ k = k' := hW3 i k
  -- the pairing on vertices
  have hpair : ∀ m, m ≠ k → ∃ c : ℂ, linSL (D.pair i k) ((D.V i m 0, D.V i m 1)) =
      c • ((D.V j (σ m) 0, D.V j (σ m) 1) : ℂ × ℂ) := by
    intro m hm
    obtain ⟨c, hc⟩ := hC.pair_vertex i k m hm
    refine ⟨c, ?_⟩
    have h0 := congrFun hc 0
    have h1 := congrFun hc 1
    rw [sl_mulVec_zero] at h0
    rw [sl_mulVec_one] at h1
    simp only [Pi.smul_apply, smul_eq_mul] at h0 h1
    simp only [linSL, lin, Prod.smul_mk, smul_eq_mul, h0, h1]
    rfl
  choose! c hc using hpair
  have hstep := faceStep (D.g i) (D.g j) (D.pair i k) _ _ _ _ _ _ (hn _) (hn _) (hn _) (hn _)
    (hn _) (hn _) (8 * sin (D.α i) * sin (D.β i) * sin (D.γ i))
    (8 * sin (D.α j) * sin (D.β j) * sin (D.γ j))
    (by have h := hsinpos i; nlinarith) (by have h := hsinpos j; nlinarith)
    (hor i) (hor j) (κ i) (κ j) (hκ0 i) (hκ0 j) σ hσ k c
    (fun m hm => by rw [← hVpair i m, ← hVpair j (σ m)]; exact hc m hm) hp
  rw [hσk] at hstep
  exact hstep

end PlacedIdealGluing

end QOU.Archimedean.IdealPoincare
