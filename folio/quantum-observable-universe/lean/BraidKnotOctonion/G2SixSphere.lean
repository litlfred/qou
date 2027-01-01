import BraidKnotOctonion.ButruilleHomogeneousNearlyKahler
import MathlibExt.CrossSevenAutomorphism

/-!
# BraidKnotOctonion.G2SixSphere — `G₂` acts transitively on the six-sphere

`G₂` is the stabiliser of the 3-form `φ₀` in the linear automorphisms of `ℝ⁷`. It preserves the
scalar product (`G2.dot_act`) and the cross product (`G2.cross_act`), it acts transitively on the
unit vectors (`G2.exists_act`), and the stabiliser of `e₁` is `SU(3)` (`G2.act_e1`).

The transitivity is explicit. For unit vectors `p`, `q` with `1 + 2 (p · q) ≥ 0` the octonion
conjugation of `MathlibExt.CrossSeven.exists_turn7` moves `p` to `q`; for any two unit vectors, two
such steps through a unit vector orthogonal to `p` are sufficient.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.
-/

namespace QOU.Eightfold.ButruilleNK

open MathlibExt.CrossSeven

theorem phi0_eq (u v w : V7 ℝ) : phi0 u v w = cross7 u v ⬝ᵥ w := by
  simp only [phi0, e3, dot7, cross7_0, cross7_1, cross7_2, cross7_3, cross7_4, cross7_5, cross7_6]
  ring

namespace G2

/-- The linear map of an element of `G₂`. -/
def lin (g : ButruilleNK.G2) : V7 ℝ →ₗ[ℝ] V7 ℝ := (g : GL (Fin 7) ℝ).1.mulVecLin

theorem form_lin (g : ButruilleNK.G2) (u v w : V7 ℝ) :
    cross7 (lin g u) (lin g v) ⬝ᵥ lin g w = cross7 u v ⬝ᵥ w := by
  rw [← phi0_eq, ← phi0_eq]; exact g.2 u v w

theorem dot_lin (g : ButruilleNK.G2) (v w : V7 ℝ) : lin g v ⬝ᵥ lin g w = v ⬝ᵥ w :=
  dot_map (form_lin g) v w

theorem cross_lin (g : ButruilleNK.G2) (v w : V7 ℝ) :
    cross7 (lin g v) (lin g w) = lin g (cross7 v w) := cross7_map (form_lin g) v w

theorem lin_one : lin 1 = LinearMap.id := by
  refine LinearMap.ext fun v => ?_
  simp [lin]

theorem lin_mul (g h : ButruilleNK.G2) (v : V7 ℝ) : lin (g * h) v = lin g (lin h v) := by
  simp [lin]

/-- A linear map that preserves the 3-form is an element of `G₂`. -/
theorem exists_lin {A : V7 ℝ →ₗ[ℝ] V7 ℝ}
    (hA : ∀ u v w, cross7 (A u) (A v) ⬝ᵥ A w = cross7 u v ⬝ᵥ w) :
    ∃ g : ButruilleNK.G2, lin g = A := by
  obtain ⟨g, hg⟩ := exists_generalLinear hA
  refine ⟨⟨g, fun u v w => ?_⟩, LinearMap.ext hg⟩
  rw [hg, hg, hg, phi0_eq, phi0_eq, hA]

/-- One step of the transitivity. -/
theorem exists_lin_step {p q : V7 ℝ} (hp : p ⬝ᵥ p = 1) (hq : q ⬝ᵥ q = 1)
    (h : 0 ≤ 1 + 2 * (p ⬝ᵥ q)) : ∃ g : ButruilleNK.G2, lin g p = q := by
  obtain ⟨s, hs⟩ := Real.isSquare_iff.mpr h
  obtain ⟨h1, h2⟩ := exists_turn7 hp hq hs.symm
  have hr : 0 < 1 + p ⬝ᵥ q := by linarith
  set r := 1 + p ⬝ᵥ q
  set a := s • (p + q) + cross7 p q
  have hc : 2 * (r * r) ≠ 0 := by positivity
  obtain ⟨g, hg⟩ := exists_lin (A := (2 * (r * r))⁻¹ • turn7 r a) fun u v w => by
    simp only [LinearMap.smul_apply, map_smul, smul_dotProduct, dotProduct_smul, form7_turn7 h1,
      smul_eq_mul]
    set c := 2 * (r * r)
    linear_combination (cross7 u v ⬝ᵥ w) * ((c⁻¹ * c) ^ 2 + c⁻¹ * c + 1) * inv_mul_cancel₀ hc
  refine ⟨g, ?_⟩
  rw [hg, LinearMap.smul_apply, h2, smul_smul, inv_mul_cancel₀ hc, one_smul]

/-- **`G₂` acts transitively on the unit vectors of `ℝ⁷`.** -/
theorem exists_lin_eq {q : V7 ℝ} (hq : q ⬝ᵥ q = 1) : ∃ g : ButruilleNK.G2, lin g e1 = q := by
  have h1 : e1 ⬝ᵥ e1 = 1 := by simp [e1]
  obtain ⟨w, h2, h3, h4⟩ : ∃ w : V7 ℝ, w ⬝ᵥ w = 1 ∧ e1 ⬝ᵥ w = 0 ∧ 0 ≤ w ⬝ᵥ q := by
    rcases le_total 0 (q 1) with h | h
    · exact ⟨Pi.single 1 1, by simp, by simp [e1], by simpa using h⟩
    · exact ⟨-Pi.single 1 1, by simp, by simp [e1], by simpa using h⟩
  obtain ⟨g, hg⟩ := exists_lin_step h1 h2 (by rw [h3]; norm_num)
  obtain ⟨g', hg'⟩ := exists_lin_step h2 hq (by linarith)
  exact ⟨g' * g, by rw [lin_mul, hg, hg']⟩

/-- The stabiliser of `e₁` is `SU(3)`. -/
theorem lin_e1 (g : ButruilleNK.G2) : lin g e1 = e1 ↔ g ∈ SU3inG2 := Iff.rfl

end G2

end QOU.Eightfold.ButruilleNK
