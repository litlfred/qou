import QOU.Core.AngledGluingCorner
import QOU.Transcendental.HyperbolicVolume.Angled.VertexBracket

/-!
# Ratios of the sides of the vertex links

For a side of a vertex link of a placed gluing, with ideal vertices `v` of the link and `a, b` of
the side, let `ω = [a, b] / ([v, a] [v, b])`. The ratios of `ω` in a triangle are the shape
parameters, and a face pairing that multiplies the vector of `v` by `c` multiplies `ω` by `-c²`.

Archimedean step: T3 exists_sideRatio
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Core.MobiusDivisionRing

/-- **The side ratios.** -/
theorem exists_sideRatio {n : ℕ} (D : PlacedIdealGluing n) (h : D.toGluing.WellFormed)
    (ha : ∀ i c, 0 < D.angleOf (i, c)) (hs : ∀ i, D.α i + D.β i + D.γ i = Real.pi)
    (hV : ∀ i m, ∃ κ : ℂ, κ ≠ 0 ∧ D.V i m = κ • D.stdVertex i m)
    (hP : ∀ i k m, m ≠ k → ∃ c : ℂ, (D.pair i k).1.mulVec (D.V i m) =
      c • D.V (D.partner i k).1 (D.perm i k m)) :
    ∃ ω z : ProperSide n → ℂˣ, (∀ d, (z d : ℂ) = shape D.angleOf (sideKey d.1)) ∧
      (∀ d, z ((linkSides h).rot ((linkSides h).rot d)) * ω d = -ω ((linkSides h).rot d)) ∧
      ∀ (d : ProperSide n) (c : ℂ), (D.pair d.1.1 d.1.2.2).1.mulVec (D.V d.1.1 d.1.2.1) =
        c • D.V (D.partner d.1.1 d.1.2.2).1 (D.perm d.1.1 d.1.2.2 d.1.2.1) →
          c ^ 2 * (ω d : ℂ) = -ω ((linkSides h).cross d) := by
  have hB := fun i => shape_bracket (p := D.angleOf) (i := i) (ha i) (hs i)
    (D.g i) (D.t i)
  choose κ κ0 hκ using hV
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
  have hWp : ∀ i k m m' (c c' : ℂ), (D.pair i k).1.mulVec (D.V i m) =
      c • D.V (D.partner i k).1 (D.perm i k m) → (D.pair i k).1.mulVec (D.V i m') =
      c' • D.V (D.partner i k).1 (D.perm i k m') →
      W i m m' = c * c' * W (D.partner i k).1 (D.perm i k m) (D.perm i k m') := by
    intro i k m m' c c' hc hc'
    have d := sl_det (D.pair i k)
    have e0 := congrFun hc 0
    have e1 := congrFun hc 1
    have f0 := congrFun hc' 0
    have f1 := congrFun hc' 1
    rw [sl_mulVec_zero, Pi.smul_apply, smul_eq_mul] at e0 f0
    rw [sl_mulVec_one, Pi.smul_apply, smul_eq_mul] at e1 f1
    simp only [W, bracket]
    linear_combination (-(D.V i m 0 * D.V i m' 1 - D.V i m 1 * D.V i m' 0)) * d +
      (D.pair i k 1 0 * D.V i m' 0 + D.pair i k 1 1 * D.V i m' 1) * e0 +
      c * D.V (D.partner i k).1 (D.perm i k m) 0 * f1 -
      (D.pair i k 0 0 * D.V i m' 0 + D.pair i k 0 1 * D.V i m' 1) * e1 -
      c * D.V (D.partner i k).1 (D.perm i k m) 1 * f0
  have r1 : ∀ v k, v ≠ k → v ≠ rotFace v k ∧ v ≠ rotFace v (rotFace v k) ∧ rotFace v k ≠ k ∧
      rotFace v (rotFace v k) ≠ k ∧ rotFace v k ≠ rotFace v (rotFace v k) := by decide
  let ω₀ : Side n → ℂ := fun d => W d.1 (rotFace d.2.1 d.2.2)
    (rotFace d.2.1 (rotFace d.2.1 d.2.2)) / (W d.1 d.2.1 (rotFace d.2.1 d.2.2) *
      W d.1 d.2.1 (rotFace d.2.1 (rotFace d.2.1 d.2.2)))
  let ω : ProperSide n → ℂˣ := fun d => Units.mk0 (ω₀ d.1) (by
    obtain ⟨p1, p2, -, -, p5⟩ := r1 _ _ d.2
    exact div_ne_zero (W0 _ _ _ p5)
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
    linear_combination this)
  refine ⟨ω, z, fun _ => rfl, h2, fun ⟨⟨i, v, k⟩, hk⟩ c hv => ?_⟩
  obtain ⟨p1, p2, p3, p4, p5⟩ := r1 v k hk
  obtain ⟨ca, hca⟩ := hP i k _ p3
  obtain ⟨cb, hcb⟩ := hP i k _ p4
  have q1 := rotFace_perm h i k v k hk
  have q2 := rotFace_perm h i k v _ p2
  rw [rotFace_rotFace_rotFace] at q2
  have a1 := hWp i k _ _ _ _ hca hcb
  have a2 := hWp i k _ _ _ _ hv hca
  have a3 := hWp i k _ _ _ _ hv hcb
  have b1 := hsym (D.partner i k).1 (D.perm i k (rotFace v k))
    (D.perm i k (rotFace v (rotFace v k)))
  have n2 := W0 i _ _ p1
  have n3 := W0 i _ _ p2
  change c ^ 2 * ω₀ (i, v, k) = -ω₀ (cross D.toGluing (i, v, k))
  simp only [ω₀, cross]
  rw [q1, q2, b1, a1, a2, a3]
  rw [a2] at n2
  rw [a3] at n3
  have m2 := right_ne_zero_of_mul n2
  have m3 := right_ne_zero_of_mul n3
  have c1 := left_ne_zero_of_mul n2
  have c2 := left_ne_zero_of_mul n3
  have := left_ne_zero_of_mul c1
  have := right_ne_zero_of_mul c1
  have := right_ne_zero_of_mul c2
  field_simp

end QOU.HyperbolicVolume.Angled
