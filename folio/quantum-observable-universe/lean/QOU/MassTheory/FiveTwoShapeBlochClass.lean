import QOU.MassTheory.TriangulationBlochClass

/-!
# The `5₂` shape class in the Bloch group, before any regulator

`VOL_5_2` is `3·D(y)`, three ideal tetrahedra of the shape `y`, a root of
`y³ − 2y² + 3y − 1`. This file proves, over every commutative ring and with no analysis,
that the class `3[y]` of that shape family lies in the Bloch group `B(F)`, and finds it
as the class of a single unit.

## The unit `ε`

Put `ε = y² − y + 1`. Modulo the cubic, `ε³ = y` and `ε² = 1 − y`, and `ε` is a root of
`w³ + w² − 1` (`eps_cubic`, `eps_cube`, `eps_sq`). So the shape and its complement are
both powers of one unit:

  `y = ε³`,  `1 − y = ε²`,  hence  `δ[y] = ε³ ∧ ε² = 6 (ε ∧ ε) = 0`.

The same happens at `ε` itself, `1 − ε = ε⁵`. This is the `5₂` counterpart of the
figure-eight case `1 − ζ = ζ⁻¹` (`PreArchimedeanBloch.gen_mem_blochGroup_of_phi6`), and
`cls_mem_blochGroup_of_pow` states the common pattern: if `z = U^m` and `1 − z = U^n` for
one unit `U`, then `[z] ∈ B(F)`, exactly, in `Λ²_ℤ F^×`, with no `⊗ ℚ`.

## One five-term relation: `[ε³] = 2[ε]`

At the admissible pair `(ε, ε²)` the five arguments of Suslin's relation are
`ε, ε², ε, ε³, ε²`, so the relation reads `2[ε] − [ε³] = 0`
(`cls_eps_cube_eq_two_smul`). Hence

  `3[y] = 6[ε]`  in  `P(F)`  (`fiveTwoClass_eq_six_smul`).

## The gluing rows put the class in the kernel

The layered triangulation of `S³ ∖ 5₂` read off the Farey word `RL`
(`FiveTwoGluingFromFareyWord`) has shapes `z, z, w, w` with `z = θ`, `w = θ² − 1`,
`θ³ − θ + 1 = 0`. Two of its rows, the meridian row `w (1 − z)² (1 − w) = 1` and the
square of edge row `r₃`, `(1 − z)² w⁴ = z²`, already force `2[z] + 2[w] ∈ B(F)` for any
shapes that satisfy them (`shapeClass_mem_blochGroup_of_rows`): this is the
Neumann–Zagier mechanism of `NeumannZagierBloch`, worked by hand for these rows, and no
factor `det B` is left. In terms of `ε`, `θ = −(ε + ε²) = −ε⁻¹` and `θ² − 1 = ε`; these
shapes solve the two rows (`layered_rows`), so `2[θ] + 2[ε] ∈ B(F)`
(`layeredClass_mem_blochGroup_of_gluing`; directly, `layeredClass_mem_blochGroup`).

## Scope

Pre-Archimedean: no `ℝ`, `ℂ`, limit or regulator. The regulator is applied in
`QOU.Transcendental.MassTheory.FiveTwoShapeRegulator`, as the last step. That the three
tetrahedra of shape `y` and the layered four form ideal triangulations of `S³ ∖ 5₂` is
cited (Thurston; the probe behind `FiveTwoGluingFromFareyWord`), not formalised.
How `2[θ] + 2[ε]` and `3[y]` compare in `P(F)` (both are Bloch classes of `S³ ∖ 5₂`) is not
decided here.

-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-- Ref: [zagier-dilogarithm] Zagier, The dilogarithm function, in Frontiers in Number Theory, Physics and Geometry II (2007), §II.
-- Ref: [thurston1978] Thurston, The Geometry and Topology of Three-Manifolds, ch. 4.
-/

namespace QOU.Archimedean.FiveTwoShapeBloch

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass


set_option linter.unusedSectionVars false

noncomputable section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

/-! ## Powers of one unit -/

/-- `u` of a unit is its `ofMul`, written for a coerced unit expression. -/
theorem u_coe (V : Fˣ) : u (V : F) = Additive.ofMul V := u_units V

/-- `2 • (a ∧ b) = 0` when `2 • a = 0`. -/
theorem two_smul_wedge_of_left {a : Additive Fˣ} (ha : (2 : ℕ) • a = 0) (b : Additive Fˣ) :
    (2 : ℕ) • wedge F a b = 0 := by
  rw [← AddMonoidHom.nsmul_apply, ← map_nsmul, ha, map_zero, AddMonoidHom.zero_apply]

/-- `2 • (a ∧ b) = 0` when `2 • b = 0`. -/
theorem two_smul_wedge_of_right (a : Additive Fˣ) {b : Additive Fˣ} (hb : (2 : ℕ) • b = 0) :
    (2 : ℕ) • wedge F a b = 0 := by
  rw [wedge_antisymm, smul_neg, two_smul_wedge_of_left hb, neg_zero]

/-- `δ[z]` for `z = S·U^m`, `1 − z = T·U^n`. -/
theorem deltaP_cls_of_pow {z : F} (S T U : Fˣ) (m n : ℤ) (hz : z = ((S * U ^ m : Fˣ) : F))
    (h1 : 1 - z = ((T * U ^ n : Fˣ) : F)) :
    deltaP (wedge F) wedge_antisymm (cls z) =
      wedge F (Additive.ofMul S + m • Additive.ofMul U)
        (Additive.ofMul T + n • Additive.ofMul U) := by
  have h0 : IsUnit z := hz ▸ Units.isUnit _
  have h1' : IsUnit (1 - z) := h1 ▸ Units.isUnit _
  rw [cls, deltaP_mk, delta_gen _ h0 h1', h1, hz, u_coe, u_coe, ofMul_mul, ofMul_mul,
    ofMul_zpow, ofMul_zpow]

/-- **A shape that is a power of a unit, with complement a power of the same unit, is a
Bloch class**: if `z = U^m` and `1 − z = U^n`, then `[z] ∈ B(F)`, because
`δ[z] = mn (U ∧ U) = 0`. -/
theorem cls_mem_blochGroup_of_pow {z : F} (U : Fˣ) (m n : ℤ) (hz : z = ((U ^ m : Fˣ) : F))
    (h1 : 1 - z = ((U ^ n : Fˣ) : F)) : cls z ∈ BlochGroup F := by
  have hz' : z = ((1 * U ^ m : Fˣ) : F) := by rw [one_mul]; exact hz
  have h1' : 1 - z = ((1 * U ^ n : Fˣ) : F) := by rw [one_mul]; exact h1
  simp only [BlochGroup, AddMonoidHom.mem_ker]
  rw [deltaP_cls_of_pow 1 1 U m n hz' h1', ofMul_one, zero_add, zero_add]
  simp [map_zsmul]

/-- **Up to signs.** If `z = S·U^m` and `1 − z = T·U^n` with `S² = T² = 1`, then
`2[z] ∈ B(F)`. -/
theorem two_smul_cls_mem_blochGroup_of_pow {z : F} (S T U : Fˣ) (m n : ℤ)
    (hS : S ^ 2 = 1) (hT : T ^ 2 = 1) (hz : z = ((S * U ^ m : Fˣ) : F))
    (h1 : 1 - z = ((T * U ^ n : Fˣ) : F)) : (2 : ℕ) • cls z ∈ BlochGroup F := by
  have hS' : (2 : ℕ) • Additive.ofMul S = 0 := by rw [← ofMul_pow, hS, ofMul_one]
  have hT' : (2 : ℕ) • Additive.ofMul T = 0 := by rw [← ofMul_pow, hT, ofMul_one]
  simp only [BlochGroup, AddMonoidHom.mem_ker, map_nsmul]
  rw [deltaP_cls_of_pow S T U m n hz h1]
  simp only [map_add, map_zsmul, AddMonoidHom.add_apply, AddMonoidHom.zsmul_apply, wedge_self,
    smul_zero, add_zero, smul_add]
  rw [smul_comm (2 : ℕ) n, smul_comm (2 : ℕ) m, two_smul_wedge_of_left hS',
    two_smul_wedge_of_left hS', two_smul_wedge_of_right _ hT']
  simp

/-- `Ring.inverse` of `a` is `b` when `a * b = 1`. -/
theorem inverse_eq_of_mul_eq_one {a b : F} (hab : a * b = 1) : Ring.inverse a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b hab
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [hab, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel _ ha, one_mul]

/-! ## The unit `ε`, a root of `w³ + w² − 1` -/

section Eps

variable {ε : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0)
include h

/-- `ε` as a unit, with inverse `ε + ε²`. -/
def epsUnit : Fˣ where
  val := ε
  inv := ε + ε ^ 2
  val_inv := by linear_combination h
  inv_val := by linear_combination h

@[simp] theorem epsUnit_val : (epsUnit h : F) = ε := rfl

theorem one_sub_eps : 1 - ε = ε ^ 5 := by
  linear_combination (-1 + ε - ε ^ 2) * h

theorem one_sub_eps_cube : 1 - ε ^ 3 = ε ^ 2 := by
  linear_combination (-1 : F) * h

/-- **`[ε] ∈ B(F)`**: `1 − ε = ε⁵`. -/
theorem cls_eps_mem_blochGroup : cls ε ∈ BlochGroup F :=
  cls_mem_blochGroup_of_pow (epsUnit h) 1 5 (by simp) (by
    rw [one_sub_eps h, zpow_ofNat, Units.val_pow_eq_pow_val, epsUnit_val])

/-- **`[ε³] ∈ B(F)`**: `1 − ε³ = ε²`. -/
theorem cls_eps_cube_mem_blochGroup : cls (ε ^ 3) ∈ BlochGroup F :=
  cls_mem_blochGroup_of_pow (epsUnit h) 3 2
    (by rw [zpow_ofNat, Units.val_pow_eq_pow_val, epsUnit_val])
    (by rw [one_sub_eps_cube h, zpow_ofNat, Units.val_pow_eq_pow_val, epsUnit_val])

/-- The pair `(ε, ε²)` is admissible. -/
theorem admissible_eps_sq : Admissible ε (ε ^ 2) := by
  have hu : ∀ k : ℕ, IsUnit (ε ^ k) := fun k => (Units.isUnit (epsUnit h)).pow k
  refine ⟨(Units.isUnit (epsUnit h)), ?_, hu 2, ?_, ?_⟩
  · rw [one_sub_eps h]; exact hu 5
  · rw [show (1 : F) - ε ^ 2 = ε ^ 3 by linear_combination (-1 : F) * h]; exact hu 3
  · rw [show ε - ε ^ 2 = ε ^ 6 by linear_combination (-ε + ε ^ 2 - ε ^ 3) * h]; exact hu 6

/-- **One five-term relation gives `[ε³] = 2[ε]`.** At `(x, y) = (ε, ε²)` the five
arguments are `ε, ε², ε, ε³, ε²`. -/
theorem cls_eps_cube_eq_two_smul : cls (ε ^ 3) = (2 : ℕ) • cls ε := by
  have h5 := three_eq_two (admissible_eps_sq h)
  have i1 : Ring.inverse ε = ε + ε ^ 2 := inverse_eq_of_mul_eq_one (by linear_combination h)
  have i2 : Ring.inverse (ε ^ 2) = (ε + ε ^ 2) ^ 2 :=
    inverse_eq_of_mul_eq_one (by linear_combination (1 + ε ^ 2 + ε ^ 3) * h)
  have i3 : Ring.inverse (1 - (ε + ε ^ 2) ^ 2) = -(ε + ε ^ 2) :=
    inverse_eq_of_mul_eq_one (by linear_combination (1 + ε + 2 * ε ^ 2 + ε ^ 3) * h)
  have i4 : Ring.inverse (1 - ε ^ 2) = (ε + ε ^ 2) ^ 3 :=
    inverse_eq_of_mul_eq_one (by linear_combination (1 + ε ^ 2 - 2 * ε ^ 4 - ε ^ 5) * h)
  rw [i1, i2, i3, i4] at h5
  have a3 : ε ^ 2 * (ε + ε ^ 2) = ε := by linear_combination ε * h
  have a4 : (1 - (ε + ε ^ 2)) * -(ε + ε ^ 2) = ε ^ 3 := by linear_combination ε * h
  have a5 : (1 - ε) * (ε + ε ^ 2) ^ 3 = ε ^ 2 := by
    linear_combination (ε ^ 2 - ε ^ 3 - ε ^ 4) * h
  rw [a3, a4, a5] at h5
  rw [two_nsmul]
  -- `h5 : [ε] + [ε] + [ε²] = [ε²] + [ε³]`
  have := congrArg (· - cls (ε ^ 2)) h5
  simp only [add_sub_cancel_right, add_sub_cancel_left] at this
  exact this.symm

/-- **The `5₂` class `3[ε³]` is `6[ε]`.** -/
theorem shapeClass_eps_cube_eq : shapeClass ![ε ^ 3, ε ^ 3, ε ^ 3] = (6 : ℕ) • cls ε := by
  have e : shapeClass ![ε ^ 3, ε ^ 3, ε ^ 3] = cls (ε ^ 3) + cls (ε ^ 3) + cls (ε ^ 3) := by
    simp [shapeClass, Fin.sum_univ_three]
  rw [e, cls_eps_cube_eq_two_smul h, ← add_nsmul, ← add_nsmul]

end Eps

/-! ## In the corpus's shape variable `y` -/

section Shape

variable {y : F} (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0)
include hy

/-- `ε = y² − y + 1` is a root of `w³ + w² − 1`. -/
theorem eps_cubic : (y ^ 2 - y + 1) ^ 3 + (y ^ 2 - y + 1) ^ 2 - 1 = 0 := by
  linear_combination (-1 + 2 * y - y ^ 2 + y ^ 3) * hy

/-- `ε³ = y`. -/
theorem eps_cube : (y ^ 2 - y + 1) ^ 3 = y := by
  linear_combination (-1 + y - y ^ 2 + y ^ 3) * hy

/-- `ε² = 1 − y`. -/
theorem eps_sq : (y ^ 2 - y + 1) ^ 2 = 1 - y := by
  linear_combination y * hy

/-- **The `5₂` shape class**: three tetrahedra of shape `y`. -/
def fiveTwoClass (y : F) : PreBloch F := shapeClass ![y, y, y]

/-- **`3[y] = 6[ε]` in `P(F)`**, `ε = y² − y + 1`. -/
theorem fiveTwoClass_eq_six_smul : fiveTwoClass y = (6 : ℕ) • cls (y ^ 2 - y + 1) := by
  rw [fiveTwoClass, ← shapeClass_eps_cube_eq (eps_cubic hy), eps_cube hy]

/-- **`[y] ∈ B(F)`** for the `5₂` shape, exactly. -/
theorem cls_shape_mem_blochGroup : cls y ∈ BlochGroup F := by
  have := cls_eps_cube_mem_blochGroup (eps_cubic hy)
  rwa [eps_cube hy] at this

/-- **The `5₂` shape class `3[y]` lies in `B(F)`**, over every commutative ring. -/
theorem fiveTwoClass_mem_blochGroup : fiveTwoClass y ∈ BlochGroup F := by
  rw [fiveTwoClass_eq_six_smul hy]
  exact AddSubgroup.nsmul_mem _ (cls_eps_mem_blochGroup (eps_cubic hy)) 6

/-- `ε` is `w = 1 − t + t²` of `TwistKnotNahm.fiveTwo_eq_sq` at `t = 1 − y`. -/
theorem eps_eq_twist_sqrt : y ^ 2 - y + 1 = 1 - (1 - y) + (1 - y) ^ 2 := by ring

end Shape

/-! ## The layered triangulation and its gluing rows -/

section Rows

/-- **The layered class** `2[z] + 2[w]`: the shape family `z, z, w, w` of the layered
triangulation, `z = θ`, `w = θ² − 1`. -/
def layeredClass (w : F) : PreBloch F := shapeClass ![-(w + w ^ 2), -(w + w ^ 2), w, w]

theorem layeredClass_eq {w : F} :
    layeredClass w = (2 : ℕ) • cls (-(w + w ^ 2)) + (2 : ℕ) • cls w := by
  simp only [layeredClass, shapeClass, Fin.sum_univ_four, two_nsmul]
  simp
  abel

/-- `u (a ^ n) = n • u a` for a unit `a`. -/
theorem u_pow_of_isUnit {a : F} (ha : IsUnit a) (n : ℕ) : u (a ^ n) = n • u a := by
  obtain ⟨A, rfl⟩ := ha
  rw [← Units.val_pow_eq_pow_val, u_coe, u_coe, ofMul_pow]

theorem u_one' : u (1 : F) = 0 := by
  rw [← Units.val_one, u_coe, ofMul_one]

/-- **Two gluing rows put the layered shape family in `B(F)`.** Let `z, w` be shapes
(`z, 1 − z, w, 1 − w` units) satisfying the meridian row `w (1 − z)² (1 − w) = 1` and the
square of edge row `r₃`, `(1 − z)² w⁴ = z²` (`FiveTwoGluingFromFareyWord.meridian_row`,
`row_three`). Then `2[z] + 2[w] ∈ B(F)`.

Writing `a, a', b, b'` for `z, 1 − z, w, 1 − w` in `F^×` additively, the rows say
`b' = −b − 2a'` and `2a = 2a' + 4b`, so
`δ = 2(a ∧ a') + 2(b ∧ b') = (2a − 4b) ∧ a' = 2(a' ∧ a') = 0`.
This is the Neumann–Zagier mechanism (`NeumannZagierBloch.det_smul_nzClass_mem_blochGroup`)
for this triangulation, worked by hand: two rows suffice, and no factor `det B` is left. -/
theorem shapeClass_mem_blochGroup_of_rows {z w : F} (hz : IsUnit z) (hz' : IsUnit (1 - z))
    (hw : IsUnit w) (hw' : IsUnit (1 - w)) (hm : w * (1 - z) ^ 2 * (1 - w) = 1)
    (h3 : (1 - z) ^ 2 * w ^ 4 = z ^ 2) : shapeClass ![z, z, w, w] ∈ BlochGroup F := by
  have rm : u w + 2 • u (1 - z) + u (1 - w) = 0 := by
    have := congrArg u hm
    rwa [u_mul ((hw.mul (hz'.pow 2))) hw', u_mul hw (hz'.pow 2), u_pow_of_isUnit hz',
      u_one'] at this
  have r3 : 2 • u (1 - z) + 4 • u w = 2 • u z := by
    have := congrArg u h3
    rwa [u_mul (hz'.pow 2) (hw.pow 4), u_pow_of_isUnit hz', u_pow_of_isUnit hw,
      u_pow_of_isUnit hz] at this
  have hb' : u (1 - w) = -(u w + 2 • u (1 - z)) := eq_neg_of_add_eq_zero_right (by
    rw [← rm])
  have e : shapeClass ![z, z, w, w] = cls z + cls z + cls w + cls w := by
    simp [shapeClass, Fin.sum_univ_four]
  simp only [BlochGroup, AddMonoidHom.mem_ker, e, map_add]
  simp only [cls, deltaP_mk, delta_gen _ hz hz', delta_gen _ hw hw', hb']
  have key : wedge F (2 • u z) (u (1 - z)) = wedge F (2 • u (1 - z) + 4 • u w) (u (1 - z)) := by
    rw [r3]
  simp only [map_add, map_nsmul, map_neg, AddMonoidHom.add_apply, AddMonoidHom.nsmul_apply,
    wedge_self, smul_zero] at key ⊢
  rw [wedge_antisymm (u (1 - z)) (u w)] at key
  set A := wedge F (u z) (u (1 - z))
  set B := wedge F (u w) (u (1 - z))
  calc A + A + -(0 + 2 • B) + -(0 + 2 • B) = 2 • A - 4 • B := by abel
    _ = 0 := by
      rw [key, show B = - wedge F (u (1 - z)) (u w) from wedge_antisymm _ _]
      abel

end Rows

section Layered

variable {ε : F} (h : ε ^ 3 + ε ^ 2 - 1 = 0)
include h

/-- `θ = −(ε + ε²)` is a root of the layered cubic `θ³ − θ + 1`. -/
theorem theta_cubic : (-(ε + ε ^ 2)) ^ 3 - (-(ε + ε ^ 2)) + 1 = 0 := by
  linear_combination (-1 - ε - 2 * ε ^ 2 - ε ^ 3) * h

/-- `θ² − 1 = ε`. -/
theorem theta_sq_sub_one : (-(ε + ε ^ 2)) ^ 2 - 1 = ε := by
  linear_combination (1 + ε) * h

/-- `2[θ] ∈ B(F)`: `θ = (−1)·ε⁻¹` and `1 − θ = ε⁻³`. -/
theorem two_smul_cls_theta_mem_blochGroup : (2 : ℕ) • cls (-(ε + ε ^ 2)) ∈ BlochGroup F := by
  refine two_smul_cls_mem_blochGroup_of_pow (-1) 1 (epsUnit h) (-1) (-3) (by simp) (by simp)
    ?_ ?_
  · simp only [zpow_neg, zpow_one, Units.val_neg, neg_mul, one_mul]
    rw [show ((epsUnit h)⁻¹ : Fˣ) = ⟨ε + ε ^ 2, ε, by linear_combination h,
      by linear_combination h⟩ from rfl]
  · simp only [zpow_neg, one_mul]
    rw [show ((epsUnit h) ^ (3 : ℤ))⁻¹ = ((epsUnit h)⁻¹) ^ 3 by rw [zpow_ofNat, inv_pow],
      Units.val_pow_eq_pow_val,
      show ((epsUnit h)⁻¹ : Fˣ) = ⟨ε + ε ^ 2, ε, by linear_combination h,
        by linear_combination h⟩ from rfl]
    simp only
    linear_combination (-1 - ε - 2 * ε ^ 2 - ε ^ 3) * h

/-- **The layered class is a Bloch class**, exactly. -/
theorem layeredClass_mem_blochGroup : layeredClass ε ∈ BlochGroup F := by
  rw [layeredClass_eq]
  exact add_mem (two_smul_cls_theta_mem_blochGroup h)
    (AddSubgroup.nsmul_mem _ (cls_eps_mem_blochGroup h) 2)

/-- The layered shapes `θ = −(ε + ε²)`, `θ² − 1 = ε` solve the two gluing rows of
`layeredClass_mem_blochGroup_of_rows`. -/
theorem layered_rows :
    ε * (1 - -(ε + ε ^ 2)) ^ 2 * (1 - ε) = 1 ∧
      (1 - -(ε + ε ^ 2)) ^ 2 * ε ^ 4 = (-(ε + ε ^ 2)) ^ 2 :=
  ⟨by linear_combination (1 - ε - ε ^ 3) * h,
    by linear_combination (ε ^ 2 + 2 * ε ^ 3 + ε ^ 4 + ε ^ 5) * h⟩

/-- **The layered class is a Bloch class, from its gluing rows.** -/
theorem layeredClass_mem_blochGroup_of_gluing : layeredClass ε ∈ BlochGroup F := by
  obtain ⟨hm, h3⟩ := layered_rows h
  refine shapeClass_mem_blochGroup_of_rows
    (IsUnit.of_mul_eq_one (-ε) (by linear_combination h))
    (IsUnit.of_mul_eq_one (1 - ε ^ 2) (by linear_combination (-ε) * h))
    (Units.isUnit (epsUnit h))
    (IsUnit.of_mul_eq_one (2 + 2 * ε + ε ^ 2) (by linear_combination (-1 : F) * h)) hm h3

end Layered

/-- **Bundled statement of `prop:pre-archimedean-five-two-bloch-class`.** For a root `y` of
`y³ − 2y² + 3y − 1` in a commutative ring, with `ε = y² − y + 1`:
(1) `ε³ = y`, `ε² = 1 − y`, and `[y] ∈ B(F)`;
(2) `3[y] = 6[ε]` and `3[y] ∈ B(F)`;
(3) any shapes `z, w` solving the meridian row and the square of edge row `r₃` give
`2[z] + 2[w] ∈ B(F)`; `θ = −(ε + ε²)`, `ε` solve them, so the layered class is in `B(F)`. -/
theorem five_two_bloch_class_statement {y : F} (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) :
    ((y ^ 2 - y + 1) ^ 3 = y ∧ (y ^ 2 - y + 1) ^ 2 = 1 - y ∧ cls y ∈ BlochGroup F) ∧
    (fiveTwoClass y = (6 : ℕ) • cls (y ^ 2 - y + 1) ∧ fiveTwoClass y ∈ BlochGroup F) ∧
    ((∀ z w : F, IsUnit z → IsUnit (1 - z) → IsUnit w → IsUnit (1 - w) →
        w * (1 - z) ^ 2 * (1 - w) = 1 → (1 - z) ^ 2 * w ^ 4 = z ^ 2 →
        shapeClass ![z, z, w, w] ∈ BlochGroup F) ∧
      ((y ^ 2 - y + 1) * (1 - -((y ^ 2 - y + 1) + (y ^ 2 - y + 1) ^ 2)) ^ 2 *
          (1 - (y ^ 2 - y + 1)) = 1 ∧
        (1 - -((y ^ 2 - y + 1) + (y ^ 2 - y + 1) ^ 2)) ^ 2 * (y ^ 2 - y + 1) ^ 4 =
          (-((y ^ 2 - y + 1) + (y ^ 2 - y + 1) ^ 2)) ^ 2) ∧
      layeredClass (y ^ 2 - y + 1) ∈ BlochGroup F) :=
  ⟨⟨eps_cube hy, eps_sq hy, cls_shape_mem_blochGroup hy⟩,
    ⟨fiveTwoClass_eq_six_smul hy, fiveTwoClass_mem_blochGroup hy⟩,
    ⟨fun _ _ hz hz' hw hw' hm h3 => shapeClass_mem_blochGroup_of_rows hz hz' hw hw' hm h3,
      layered_rows (eps_cubic hy), layeredClass_mem_blochGroup_of_gluing (eps_cubic hy)⟩⟩

end

end QOU.Archimedean.FiveTwoShapeBloch

#print axioms QOU.Archimedean.FiveTwoShapeBloch.five_two_bloch_class_statement
#print axioms QOU.Archimedean.FiveTwoShapeBloch.fiveTwoClass_mem_blochGroup
#print axioms QOU.Archimedean.FiveTwoShapeBloch.fiveTwoClass_eq_six_smul
#print axioms QOU.Archimedean.FiveTwoShapeBloch.layeredClass_mem_blochGroup
#print axioms QOU.Archimedean.FiveTwoShapeBloch.shapeClass_mem_blochGroup_of_rows
#print axioms QOU.Archimedean.FiveTwoShapeBloch.layeredClass_mem_blochGroup_of_gluing
