import BraidKnotOctonion.G2SixSphere

/-!
# The Lie algebra of `G₂` on `ℝ⁷`

An infinitesimal symmetry (`IsInfSym`) is a skew linear map of `ℝ⁷` that is a derivation of the
3-form `cross7 u v ⬝ᵥ w`. The entries `a i j` of a skew linear map with this property satisfy seven
linear equations, one for each basis vector `k`: the sum of the entries over the three terms of the
3-form that contain `k` is zero. The solutions are the maps `infG2 v s`: the vector `v` of six
coordinates is the image of `e₁`, which is the tangent vector of the sphere, and the vector `s` of
eight coordinates gives the elements of the isotropy algebra `𝔰𝔲(3)` for `v = 0`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.
-/

namespace QOU.Eightfold.ButruilleNK.G2

open MathlibExt.CrossSeven

/-- An infinitesimal symmetry of the scalar product and the 3-form. -/
structure IsInfSym (a : V7 ℝ →ₗ[ℝ] V7 ℝ) : Prop where
  skew : ∀ u v, a u ⬝ᵥ v + u ⬝ᵥ a v = 0
  form : ∀ u v w, cross7 (a u) v ⬝ᵥ w + cross7 u (a v) ⬝ᵥ w + cross7 u v ⬝ᵥ a w = 0

/-- The infinitesimal symmetry with given coordinates. -/
def infG2 (v : Fin 6 → ℝ) (s : Fin 8 → ℝ) : V7 ℝ →ₗ[ℝ] V7 ℝ where
  toFun x := ![-(v 0 * x 1 + v 1 * x 2 + v 2 * x 3 + v 3 * x 4 + v 4 * x 5 + v 5 * x 6),
    v 0 * x 0 + s 6 * x 2 + (s 4 - v 5) * x 3 + s 5 * x 4 - (s 2 - v 3) * x 5 - s 3 * x 6,
    v 1 * x 0 - s 6 * x 1 - (v 4 + s 5) * x 3 + s 4 * x 4 + (v 2 + s 3) * x 5 - s 2 * x 6,
    v 2 * x 0 - (s 4 - v 5) * x 1 + (v 4 + s 5) * x 2 + s 7 * x 4 + (s 0 - v 1) * x 5 + s 1 * x 6,
    v 3 * x 0 - s 5 * x 1 - s 4 * x 2 - s 7 * x 3 - (v 0 + s 1) * x 5 + s 0 * x 6,
    v 4 * x 0 + (s 2 - v 3) * x 1 - (v 2 + s 3) * x 2 - (s 0 - v 1) * x 3 + (v 0 + s 1) * x 4 -
      (s 6 + s 7) * x 6,
    v 5 * x 0 + s 3 * x 1 + s 2 * x 2 - s 1 * x 3 - s 0 * x 4 + (s 6 + s 7) * x 5]
  map_add' x y := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c x := by ext i; fin_cases i <;> simp <;> ring

theorem infG2_0 (v : Fin 6 → ℝ) (s : Fin 8 → ℝ) (x : V7 ℝ) : infG2 v s x 0 =
    -(v 0 * x 1 + v 1 * x 2 + v 2 * x 3 + v 3 * x 4 + v 4 * x 5 + v 5 * x 6) := rfl

theorem infG2_1 (v : Fin 6 → ℝ) (s : Fin 8 → ℝ) (x : V7 ℝ) : infG2 v s x 1 =
    v 0 * x 0 + s 6 * x 2 + (s 4 - v 5) * x 3 + s 5 * x 4 - (s 2 - v 3) * x 5 - s 3 * x 6 := rfl

theorem infG2_2 (v : Fin 6 → ℝ) (s : Fin 8 → ℝ) (x : V7 ℝ) : infG2 v s x 2 =
    v 1 * x 0 - s 6 * x 1 - (v 4 + s 5) * x 3 + s 4 * x 4 + (v 2 + s 3) * x 5 - s 2 * x 6 := rfl

theorem infG2_3 (v : Fin 6 → ℝ) (s : Fin 8 → ℝ) (x : V7 ℝ) : infG2 v s x 3 =
    v 2 * x 0 - (s 4 - v 5) * x 1 + (v 4 + s 5) * x 2 + s 7 * x 4 + (s 0 - v 1) * x 5 +
      s 1 * x 6 := rfl

theorem infG2_4 (v : Fin 6 → ℝ) (s : Fin 8 → ℝ) (x : V7 ℝ) : infG2 v s x 4 =
    v 3 * x 0 - s 5 * x 1 - s 4 * x 2 - s 7 * x 3 - (v 0 + s 1) * x 5 + s 0 * x 6 := rfl

theorem infG2_5 (v : Fin 6 → ℝ) (s : Fin 8 → ℝ) (x : V7 ℝ) : infG2 v s x 5 =
    v 4 * x 0 + (s 2 - v 3) * x 1 - (v 2 + s 3) * x 2 - (s 0 - v 1) * x 3 + (v 0 +
      s 1) * x 4 - (s 6 + s 7) * x 6 := rfl

theorem infG2_6 (v : Fin 6 → ℝ) (s : Fin 8 → ℝ) (x : V7 ℝ) : infG2 v s x 6 =
    v 5 * x 0 + s 3 * x 1 + s 2 * x 2 - s 1 * x 3 - s 0 * x 4 + (s 6 + s 7) * x 5 := rfl

theorem isInfSym_infG2 (v : Fin 6 → ℝ) (s : Fin 8 → ℝ) : IsInfSym (infG2 v s) where
  skew x y := by
    simp only [dot7, infG2_0, infG2_1, infG2_2, infG2_3, infG2_4, infG2_5,
      infG2_6]
    ring
  form x y z := by
    simp only [dot7, cross7_0, cross7_1, cross7_2, cross7_3, cross7_4, cross7_5,
      cross7_6, infG2_0, infG2_1, infG2_2, infG2_3, infG2_4, infG2_5,
      infG2_6]
    ring

theorem infG2_injective {s : Fin 8 → ℝ} (h : ∀ x, infG2 0 s x = 0) : s = 0 := by
  have k (x : V7 ℝ) (i : Fin 7) : infG2 0 s x i = 0 := congrFun (h x) i
  have a2 := k ![0, 1, 0, 0, 0, 0, 0] 2
  have a3 := k ![0, 1, 0, 0, 0, 0, 0] 3
  have a4 := k ![0, 1, 0, 0, 0, 0, 0] 4
  have a5 := k ![0, 1, 0, 0, 0, 0, 0] 5
  have a6 := k ![0, 1, 0, 0, 0, 0, 0] 6
  have b3 := k ![0, 0, 0, 0, 0, 1, 0] 3
  have b4 := k ![0, 0, 0, 0, 0, 1, 0] 4
  have b6 := k ![0, 0, 0, 0, 0, 1, 0] 6
  rw [infG2_2] at a2
  rw [infG2_3] at a3 b3
  rw [infG2_4] at a4 b4
  rw [infG2_5] at a5
  rw [infG2_6] at a6 b6
  simp at a2 a3 a4 a5 a6 b3 b4 b6
  funext i
  fin_cases i
  exacts [b3, b4, a5, a6, a3, a4, a2, by simpa [a2] using b6]

end QOU.Eightfold.ButruilleNK.G2
