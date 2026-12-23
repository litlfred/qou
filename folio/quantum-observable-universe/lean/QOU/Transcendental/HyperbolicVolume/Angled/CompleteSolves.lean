import QOU.Core.AngledGluingCorner
import QOU.Transcendental.HyperbolicVolume.Angled.VertexBracket

/-!
# A complete metric solves the completeness equations

One half of Futer–Guéritaud, Proposition 2.5. Let the tetrahedra be placed in `ℍ³` so that the
hypotheses of Poincaré's theorem hold. For a side of a vertex link, with ideal vertices `v` of the
link and `a, b` of the side, let `ω = [a, b] ψ v / ([v, a] [v, b])`, where `ψ v` is the size of the
horosphere at `v`. The two copies of a side have opposite values of `ω`, and the ratios of `ω` in a
triangle are the shape parameters. So the shape parameters along a closed curve multiply to `1`.

Archimedean step: T3 completenessEquations_of_conditions

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Core.MobiusDivisionRing

/-- **The shapes of a complete metric solve the completeness equations.**
Cited result: angled-survey#proposition:2.5 (part; missing: that solutions of the equations give a
complete metric, which is the other direction of `GluingEquations`) -/
theorem completenessEquations_of_conditions {n : ℕ} [NeZero n] (D : PlacedIdealGluing n)
    (hC : D.Conditions) : CompletenessEquations D.toGluing (shape D.angleOf) := by
  intro s N hs
  have h := hC.wellFormed
  obtain ⟨ψ, ψ0, hψ⟩ := hC.cusp
  have ha : ∀ i c, 0 < D.angleOf (i, c) := fun i c => by
    fin_cases c
    · exact hC.α_pos i
    · exact hC.β_pos i
    · exact hC.γ_pos i
  have hB := fun i => shape_bracket (p := D.angleOf) (i := i) (ha i) (hC.angle_sum i)
    (D.g i) (D.t i)
  choose κ κ0 hκ using hC.vertex_spec
  let W : Fin n → Fin 4 → Fin 4 → ℂ := fun i m m' => bracket (D.V i m) (D.V i m')
  have hW : ∀ i m m', W i m m' =
      κ i m * κ i m' * bracket (D.stdVertex i m) (D.stdVertex i m') := fun i m m' => by
    simp only [W, hκ, bracket, Pi.smul_apply, smul_eq_mul]
    ring
  have W0 : ∀ i m m', m ≠ m' → W i m m' ≠ 0 := fun i m m' hm => by
    rw [hW]
    exact mul_ne_zero (mul_ne_zero (κ0 _ _) (κ0 _ _)) ((hB i).1 m m' hm)
  have hz : ∀ i v k, v ≠ k → shape D.angleOf (i, edgeLabel v (rotFace v (rotFace v k))) *
      (W i (rotFace v k) (rotFace v (rotFace v k)) * W i v k) =
        -(W i (rotFace v (rotFace v k)) k * W i v (rotFace v k)) := fun i v k hk => by
    have := (hB i).2 v k hk
    change _ * (bracket (D.stdVertex i _) (D.stdVertex i _) * bracket (D.stdVertex i _)
      (D.stdVertex i _)) = -(bracket (D.stdVertex i _) (D.stdVertex i _) *
        bracket (D.stdVertex i _) (D.stdVertex i _)) at this
    simp only [hW]
    linear_combination κ i v * κ i k * κ i (rotFace v k) * κ i (rotFace v (rotFace v k)) * this
  have hsym : ∀ i m m', W i m' m = -W i m m' := fun i m m' => by
    simp only [W, bracket]
    ring
  choose c hc using hC.pair_vertex
  have hWp : ∀ i k m m' (hm : m ≠ k) (hm' : m' ≠ k), W i m m' = c i k m hm * c i k m' hm' *
      W (D.partner i k).1 (D.perm i k m) (D.perm i k m') := fun i k m m' hm hm' => by
    have d := sl_det (D.pair i k)
    have e0 := congrFun (hc i k m hm) 0
    have e1 := congrFun (hc i k m hm) 1
    have f0 := congrFun (hc i k m' hm') 0
    have f1 := congrFun (hc i k m' hm') 1
    rw [sl_mulVec_zero, Pi.smul_apply, smul_eq_mul] at e0 f0
    rw [sl_mulVec_one, Pi.smul_apply, smul_eq_mul] at e1 f1
    simp only [W, bracket]
    linear_combination (-(D.V i m 0 * D.V i m' 1 - D.V i m 1 * D.V i m' 0)) * d +
      (D.pair i k 1 0 * D.V i m' 0 + D.pair i k 1 1 * D.V i m' 1) * e0 +
      c i k m hm * D.V (D.partner i k).1 (D.perm i k m) 0 * f1 -
      (D.pair i k 0 0 * D.V i m' 0 + D.pair i k 0 1 * D.V i m' 1) * e1 -
      c i k m hm * D.V (D.partner i k).1 (D.perm i k m) 1 * f0
  have r1 : ∀ v k, v ≠ k → v ≠ rotFace v k ∧ v ≠ rotFace v (rotFace v k) ∧ rotFace v k ≠ k ∧
      rotFace v (rotFace v k) ≠ k ∧ rotFace v k ≠ rotFace v (rotFace v k) := by decide
  let ω₀ : Side n → ℂ := fun d => W d.1 (rotFace d.2.1 d.2.2)
    (rotFace d.2.1 (rotFace d.2.1 d.2.2)) * ψ d.1 d.2.1 / (W d.1 d.2.1 (rotFace d.2.1 d.2.2) *
      W d.1 d.2.1 (rotFace d.2.1 (rotFace d.2.1 d.2.2)))
  let ω : ProperSide n → ℂˣ := fun d => Units.mk0 (ω₀ d.1) (by
    obtain ⟨p1, p2, -, -, p5⟩ := r1 _ _ d.2
    exact div_ne_zero (mul_ne_zero (W0 _ _ _ p5) (ψ0 _ _))
      (mul_ne_zero (W0 _ _ _ p1) (W0 _ _ _ p2)))
  have z0 : ∀ e : ProperSide n, shape D.angleOf (sideKey e.1) ≠ 0 := fun ⟨⟨i, v, k⟩, hk⟩ e => by
    obtain ⟨p1, p2, p3, p4, p5⟩ := r1 v k hk
    have := hz i v (rotFace v k) p1
    simp only [rotFace_rotFace_rotFace] at this
    rw [show edgeLabel v k = (sideKey ((i, v, k) : Side n)).2 from rfl] at this
    change shape D.angleOf (i, edgeLabel v k) = 0 at e
    change shape D.angleOf (i, edgeLabel v k) * _ = _ at this
    rw [e, zero_mul, eq_comm, neg_eq_zero] at this
    exact mul_ne_zero (W0 _ _ _ p3.symm) (W0 _ _ _ p2) this
  let z : ProperSide n → ℂˣ := fun d => Units.mk0 (shape D.angleOf (sideKey d.1)) (z0 d)
  have h1 : ∀ d, ω ((linkSides h).cross d) = -ω d := fun ⟨⟨i, v, k⟩, hk⟩ => Units.ext (by
    obtain ⟨p1, p2, p3, p4, p5⟩ := r1 v k hk
    have hv := hψ i k v (c i k v hk) hk (hc i k v hk)
    have c0 : ∀ m (hm : m ≠ k), c i k m hm ≠ 0 := fun m hm e => ψ0 i m (by
      rw [← hψ i k m (c i k m hm) hm (hc i k m hm), e]
      ring)
    have q1 := rotFace_perm h i k v k hk
    have q2 := rotFace_perm h i k v _ p2
    rw [rotFace_rotFace_rotFace] at q2
    have a1 := hWp i k _ _ p3 p4
    have a2 := hWp i k _ _ hk p3
    have a3 := hWp i k _ _ hk p4
    have b1 := hsym (D.partner i k).1 (D.perm i k (rotFace v k))
      (D.perm i k (rotFace v (rotFace v k)))
    have n2 := W0 i _ _ p1
    have n3 := W0 i _ _ p2
    change ω₀ (cross D.toGluing (i, v, k)) = -ω₀ (i, v, k)
    simp only [ω₀, cross]
    rw [q1, q2, b1, ← hv, a1, a2, a3]
    rw [a2] at n2
    rw [a3] at n3
    have m2 := right_ne_zero_of_mul n2
    have m3 := right_ne_zero_of_mul n3
    have := c0 v hk
    have := c0 _ p3
    have := c0 _ p4
    field_simp)
  have h2 : ∀ d, z ((linkSides h).rot ((linkSides h).rot d)) * ω d =
      -ω ((linkSides h).rot d) := fun ⟨⟨i, v, k⟩, hk⟩ => Units.ext (by
    obtain ⟨p1, p2, p3, p4, p5⟩ := r1 v k hk
    have := hz i v k hk
    have n1 := W0 i _ _ p1
    have n2 := W0 i _ _ p2
    have n3 := W0 i _ _ hk
    change shape D.angleOf (i, edgeLabel v (rotFace v (rotFace v k))) * ω₀ (i, v, k) =
      -ω₀ (rot (i, v, k))
    simp only [ω₀, rot, rotFace_rotFace_rotFace]
    field_simp
    linear_combination ψ i v * this)
  obtain ⟨d, hd, b, hc', hj⟩ := exists_walk h hs
  have hw : ∀ j, (walk (linkSides h).move ⟨d, hd⟩ b j).1 = walk (step D.toGluing) d b j := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [walk, walk, ← ih]
      cases b j <;> rfl
  have k := (linkSides h).prod_turn h1 h2 ⟨d, hd⟩ b N
  rw [show walk (linkSides h).move ⟨d, hd⟩ b N = ⟨d, hd⟩ from Subtype.ext ((hw N).trans hc')] at k
  have k' := congrArg Units.val (mul_eq_right.1 k)
  rw [Units.coe_prod, Units.val_one] at k'
  rw [← k', holonomy, Complex.exp_sum]
  refine Finset.prod_congr rfl fun j _ => ?_
  have e1 : (z ((linkSides h).exit (!b j) (walk (linkSides h).move ⟨d, hd⟩ b j)) : ℂ) =
      shape D.angleOf (sideKey (exitSide (!b j) (walk (step D.toGluing) d b j))) := by
    rw [← hw]
    cases b j <;> rfl
  have e2 : shape D.angleOf (sideKey (exitSide (!b j) (walk (step D.toGluing) d b j))) ≠ 0 := by
    rw [← e1]
    exact Units.ne_zero _
  rw [hj j, segOf_turn, segOf_corner, Units.val_zpow_eq_zpow_val, e1, zsmul_eq_mul,
    Complex.exp_int_mul, Complex.exp_log e2]

end QOU.HyperbolicVolume.Angled
