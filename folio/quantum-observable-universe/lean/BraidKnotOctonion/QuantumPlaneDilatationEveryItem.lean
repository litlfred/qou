import BraidKnotOctonion.QuantumPlaneWZCalculusEnd

/-!
# The square of the covariant `q`-Laplacian and the dilatation: every item in one theorem

`casimir_dilatation_every_item` states `prop:q-casimir-from-dilatation` on the quantum plane `O_q` over
any commutative ring in which `q` is a unit: the Wess–Zumino datum `Λ` is the grading automorphism, it acts
on degree `k` as `q^{2k}`, and `Δ_q² = q² Λ + q⁻² Λ⁻¹ + 2`.

-- Ref: [wess-zumino1991] Wess & Zumino, *Covariant differential calculus on the quantum hyperplane*
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.QuantumPlaneWZ

open QOU.QuantumGroup.QuantumPlaneFrobenius QOU.QuantumGroup.CovariantQLaplacian
open QOU.QuantumGroup.QuantumPlaneCovariant

variable {R : Type*} [CommRing R] {q qi : R}

local notation "P" => QPlane R q

/-- Gradings compose: `u ↦ t u` after `u ↦ s u` is `u ↦ (s t) u`. -/
theorem grade_grade (s t : R) (x : P) : grade (q := q) t (grade (q := q) s x) = grade (q := q) (s * t) x := by
  have hx : x ∈ monos (q := q) := by rw [monomial_span]; trivial
  refine Submodule.span_induction (fun z hz => ?_) (by simp)
    (fun z w _ _ hz hw => by simp only [map_add, hz, hw])
    (fun r z _ hz => by simp only [map_smul, hz]) hx
  obtain ⟨p, rfl⟩ := hz
  simp only [grade_mono, map_smul, smul_smul, mul_pow]

/-- **Every item of the proposition on the dilatation.** `Λ = 1 + (q² − 1)(u ∂_u + v ∂_v)` is the algebra
automorphism `u ↦ q² u, v ↦ q² v` of the quantum plane; it acts on `v^a u^b` as `q^{2(a+b)}`; its
two-sided inverse is the grading automorphism `u ↦ q⁻² u, v ↦ q⁻² v`; and
`Δ_q² = q² Λ + q⁻² Λ⁻¹ + 2`. -/
theorem casimir_dilatation_every_item (hqi : q * qi = 1) :
    (∀ x : P, dilat q x = x + (q ^ 2 - 1) • (u * du q x + v * dv q x)) ∧
    (∀ x : P, dilat q x = grade (q ^ 2) x) ∧
    (dilat q (u : P) = q ^ 2 • u ∧ dilat q (v : P) = q ^ 2 • v) ∧
    (∀ x y : P, dilat q (x * y) = dilat q x * dilat q y) ∧
    (∀ a b : ℕ, dilat q ((v : P) ^ a * u ^ b) = q ^ (2 * (a + b)) • ((v : P) ^ a * u ^ b)) ∧
    (grade (q := q) (qi ^ 2) (u : P) = qi ^ 2 • u ∧ grade (q := q) (qi ^ 2) (v : P) = qi ^ 2 • v) ∧
    (∀ x : P, grade (q := q) (qi ^ 2) (dilat q x) = x ∧ dilat q (grade (q := q) (qi ^ 2) x) = x) ∧
    ∀ x : P, casimir (planeRep hqi) (casimir (planeRep hqi) x) =
      q ^ 2 • dilat q x + qi ^ 2 • grade (q := q) (qi ^ 2) x + (2 : R) • x := by
  have g1 : ∀ x : P, grade (q := q) 1 x = x := fun x => by
    have hx : x ∈ monos (q := q) := by rw [monomial_span]; trivial
    refine Submodule.span_induction (fun z hz => ?_) (by simp)
      (fun z w _ _ hz hw => by simp only [map_add, hz, hw])
      (fun r z _ hz => by simp only [map_smul, hz]) hx
    obtain ⟨p, rfl⟩ := hz
    simp only [grade_mono, one_pow, one_smul]
  have h2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hqi, one_pow]
  refine ⟨fun x => dilat_apply x, dilat_eq, ⟨?_, ?_⟩, fun x y => ?_, fun a b => ?_, ⟨?_, ?_⟩,
    fun x => ⟨?_, ?_⟩, casimir_sq hqi⟩
  · rw [dilat_eq, grade, liftP_u]
  · rw [dilat_eq, grade, liftP_v]
  · rw [dilat_eq, dilat_eq, dilat_eq, map_mul]
  · rw [dilat_eq, grade_mono, ← pow_mul]
  · rw [grade, liftP_u]
  · rw [grade, liftP_v]
  · rw [dilat_eq, grade_grade, h2, g1]
  · rw [dilat_eq, grade_grade, mul_comm, h2, g1]

end QOU.QuantumGroup.QuantumPlaneWZ
