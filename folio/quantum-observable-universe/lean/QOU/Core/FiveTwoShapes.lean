import QOU.Core.RileyIdealTriangulations
import QOU.Core.WhiteheadShapes

/-!
# The shapes of the `5₂` complement

`ftGluing` glues three tetrahedra to the complement of the knot `5₂`. Give each pair of opposite edges of a tetrahedron a unit of a commutative ring `R`, so that the three
units of one tetrahedron are `z`, `1 / (1 - z)` and `1 - 1 / z`. The theorem `complete_iff` says when these units are the shapes of a complete structure: no closed normal
curve in the links of the vertices has holonomy exactly when all three tetrahedra have the same shape `y`, and `y ^ 3 - 2 y ^ 2 + 3 y - 1 = 0`. The equations around the
edges are among these equations (`edgeProd_of_curves`). The cubic has at most one root with positive imaginary part (`root_unique`).

**Why.** Two short curves say that the three shapes are equal. A curve through three corners then says `(1 - 1 / y) ^ 2 = 1 / (1 - y)`, which is `(1 - y) ^ 3 = y ^ 2`, the
cubic. For the other direction, let `ε = y ^ 2 - y + 1`. Then `y = ε ^ 3` and `1 - y = ε ^ 2`, so the three parameters are `ε ^ 3`, `ε ^ (-2)` and `-ε ^ (-1)`. The
function `ftSide` counts the sign and the power of `ε` from a fixed side to every other side, so a closed curve has no holonomy.

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Chapter 4.
-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-/

set_option autoImplicit false

namespace QOU.Core.FiveTwoComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.RileyIdealTriangulations

/-- The sign and the power of `ε` in the three parameters of a tetrahedron. -/
def ftPower : Fin 3 → ZMod 2 × ℤ := ![(0, 3), (0, -2), (1, -1)]

/-- The sign and the power of `ε` at the sides of the triangles at the vertices: `ftSide t v k` is the side in the face `k` of the triangle at the vertex `v` of the
tetrahedron `t`. For `k = v` there is no side, and the value is not used. -/
def ftSide : Fin 3 → Fin 4 → Fin 4 → ZMod 2 × ℤ :=
  ![![![(0, 0), (0, 0), (0, 1), (1, -2)], ![(1, 3), (0, 0), (0, 1), (1, 4)], ![(1, 5), (0, 2), (0, 0), (1, 4)], ![(1, 3), (0, 6), (0, 5), (0, 0)]],
    ![![(0, 0), (1, 2), (1, 3), (0, 0)], ![(0, 5), (0, 0), (1, 3), (0, 6)], ![(0, 3), (1, 0), (0, 0), (0, 2)], ![(0, 3), (1, 6), (1, 5), (0, 0)]],
    ![![(0, 0), (1, 0), (1, 1), (0, -2)], ![(0, 3), (0, 0), (1, 1), (0, 4)], ![(0, 5), (1, 2), (0, 0), (0, 4)], ![(0, 3), (1, 6), (1, 5), (0, 0)]]]

/-- **The next side** of a curve, in signs and powers of `ε`. -/
theorem ftSide_next : ∀ (t : Fin 3) (v a b : Fin 4), a ≠ v → b ≠ v → a ≠ b →
    ftSide (ftGluing.partner t b).1 (ftGluing.perm t b v) (ftGluing.perm t b b) =
      ftSide t v a + (if inversions ![v, a, b, 2 - v - a - b] % 2 = 1 then (1 : ℤ) else -1) • ftPower (edgeLabel a b) := by
  decide +kernel

variable {R : Type*} [CommRing R]

/-- **If all three shapes are `ε ^ 3`, with `ε ^ 3 + ε ^ 2 = 1`, no closed curve has holonomy.** -/
theorem holonomy_ftGluing {x : Fin 3 × Fin 3 → Rˣ} {ε : Rˣ} (h0 : ∀ i, x (i, 0) = ε ^ 3) (h1 : ∀ i, x (i, 1) = (ε ^ 2)⁻¹) (h2 : ∀ i, x (i, 2) = -1 * ε⁻¹)
    {s : ℕ → Seg 3} {N : ℕ} (h : IsClosedCurve ftGluing s N) : holonomy (fun e => Additive.ofMul (x e)) s N = 0 := by
  let F : ZMod 2 × ℤ →+ Additive Rˣ :=
    (ZMod.lift 2 ⟨zmultiplesHom (Additive Rˣ) (Additive.ofMul (-1)), by
      change ((2 : ℕ) : ℤ) • Additive.ofMul (-1 : Rˣ) = 0
      rw [natCast_zsmul, ← ofMul_pow, neg_one_sq]; rfl⟩).coprod (zmultiplesHom (Additive Rˣ) (Additive.ofMul ε))
  have hF : ∀ (a b : ℤ), F ((a : ZMod 2), b) = a • Additive.ofMul (-1) + b • Additive.ofMul ε := fun a b => by
    simp only [F, AddMonoidHom.coprod_apply, ZMod.lift_coe]
    rfl
  have hx : ∀ i c, Additive.ofMul (x (i, c)) = F (ftPower c) := fun i c => by
    fin_cases c
    · exact (congrArg Additive.ofMul (h0 i)).trans (((hF 0 3).trans (by rw [zero_smul, zero_add]; rfl)).symm)
    · exact (congrArg Additive.ofMul (h1 i)).trans (((hF 0 (-2)).trans (by rw [zero_smul, zero_add, neg_smul]; rfl)).symm)
    · exact (congrArg Additive.ofMul (h2 i)).trans (((hF 1 (-1)).trans (by rw [one_smul, neg_smul, one_smul]; rfl)).symm)
  refine holonomy_eq_zero_of_potential (fun t v k => F (ftSide t v k)) (fun t v a b hav hbv hab => ?_) h
  rw [ftSide_next t v a b hav hbv hab, map_add, map_zsmul, hx]

/-- Three curves with their holonomies. -/
theorem curves {x : Fin 3 × Fin 3 → Rˣ} (h : ∀ s N, IsClosedCurve ftGluing s N → holonomy (fun e => Additive.ofMul (x e)) s N = 0) :
    x (0, 0) = x (1, 0) ∧ x (1, 0) = x (2, 0) ∧ x (2, 1) = x (0, 2) * x (1, 2) := by
  have wf := ftGluing_wellFormed
  obtain ⟨s₁, hs₁, e₁⟩ := exists_curve_eval wf (d := (0, 3, 0)) (by decide) (fun j => decide (j = 0)) (N := 2) (by decide) (by decide) ![(0, 0), (1, 0)] (by decide)
  obtain ⟨s₂, hs₂, e₂⟩ := exists_curve_eval wf (d := (1, 1, 2)) (by decide) (fun j => decide (j = 0)) (N := 2) (by decide) (by decide) ![(1, 0), (2, 0)] (by decide)
  obtain ⟨s₃, hs₃, e₃⟩ := exists_curve_eval wf (d := (0, 1, 0)) (by decide) (fun j => decide (j = 1)) (N := 3) (by decide) (by decide) ![(0, 2), (2, 1), (1, 2)]
    (by decide)
  have k₁ := (e₁ _).symm.trans (h s₁ 2 hs₁)
  have k₂ := (e₂ _).symm.trans (h s₂ 2 hs₂)
  have k₃ := (e₃ _).symm.trans (h s₃ 3 hs₃)
  rw [Fin.sum_univ_two] at k₁ k₂
  rw [Fin.sum_univ_three] at k₃
  change (1 : ℤ) • Additive.ofMul (x (0, 0)) + (-1 : ℤ) • Additive.ofMul (x (1, 0)) = 0 at k₁
  change (1 : ℤ) • Additive.ofMul (x (1, 0)) + (-1 : ℤ) • Additive.ofMul (x (2, 0)) = 0 at k₂
  change (-1 : ℤ) • Additive.ofMul (x (0, 2)) + (1 : ℤ) • Additive.ofMul (x (2, 1)) + (-1 : ℤ) • Additive.ofMul (x (1, 2)) = 0 at k₃
  simp only [one_smul, neg_smul] at k₁ k₂ k₃
  refine ⟨Additive.ofMul.injective (add_neg_eq_zero.1 k₁), Additive.ofMul.injective (add_neg_eq_zero.1 k₂), ?_⟩
  change Additive.ofMul (x (2, 1)) = Additive.ofMul (x (0, 2)) + Additive.ofMul (x (1, 2))
  rw [← sub_eq_zero, ← k₃]; abel

/-- **The shapes of the complete structure** on the complement of `5₂`, over a commutative ring: no closed normal curve has holonomy exactly when all three tetrahedra
have the same shape `y`, and `y ^ 3 - 2 y ^ 2 + 3 y - 1 = 0`. -/
theorem complete_iff {x : Fin 3 × Fin 3 → Rˣ} (hx : ∀ i c, (1 - (x (i, c) : R)) * x (i, c + 1) = 1) :
    (∀ s N, IsClosedCurve ftGluing s N → holonomy (fun e => Additive.ofMul (x e)) s N = 0) ↔
      (∀ i, x (i, 0) = x (0, 0)) ∧ (x (0, 0) : R) ^ 3 - 2 * (x (0, 0) : R) ^ 2 + 3 * x (0, 0) - 1 = 0 := by
  have h0 : ∀ i, (1 - (x (i, 0) : R)) * x (i, 1) = 1 := fun i => hx i 0
  have h2 : ∀ i, (1 - (x (i, 2) : R)) * x (i, 0) = 1 := fun i => hx i 2
  constructor
  · intro h
    obtain ⟨c1, c2, c3⟩ := curves h
    have c3' := congrArg Units.val c3
    push_cast at c3'
    have a := h0 2
    have b := h2 0
    have c := h2 1
    rw [← c2, ← c1] at a
    rw [← c1] at c
    refine ⟨fun i => ?_, ?_⟩
    · fin_cases i
      exacts [rfl, c1.symm, (c1.trans c2).symm]
    · generalize (x (0, 0) : R) = y at *
      -- `y x₂ = y - 1` twice, so `y ^ 2 x₁ = (y - 1) ^ 2`, and `(1 - y) x₁ = 1`
      linear_combination (-(y ^ 2)) * a + (1 - y) * y ^ 2 * c3' - (1 - y) * y * x (1, 2) * b - (1 - y) * (y - 1) * c
  · rintro ⟨e, q⟩
    have e3 : ((x (0, 0) : R) ^ 2 - x (0, 0) + 1) ^ 3 = x (0, 0) := by
      linear_combination ((x (0, 0) : R) ^ 3 - (x (0, 0) : R) ^ 2 + x (0, 0) - 1) * q
    have e2 : ((x (0, 0) : R) ^ 2 - x (0, 0) + 1) ^ 2 = 1 - x (0, 0) := by linear_combination (x (0, 0) : R) * q
    obtain ⟨ε, hε⟩ : IsUnit ((x (0, 0) : R) ^ 2 - x (0, 0) + 1) := (isUnit_pow_iff three_ne_zero).1 (e3 ▸ (x (0, 0)).isUnit)
    rw [← hε] at e3 e2
    have y3 : x (0, 0) = ε ^ 3 := Units.ext (by push_cast; exact e3.symm)
    refine fun s N => holonomy_ftGluing (fun i => (e i).trans y3) (fun i => ?_) fun i => ?_
    · refine eq_inv_of_mul_eq_one_right (Units.ext ?_)
      push_cast
      rw [e2, ← e i]
      exact h0 i
    · rw [eq_mul_inv_iff_mul_eq]
      refine (ε ^ 2).isUnit.mul_left_cancel ?_ |> Units.ext
      have := h2 i
      rw [e i] at this
      push_cast
      linear_combination (-1 : R) * this + (x (i, 2) : R) * e3 + e2

/-- **The cubic has at most one root in the upper half.** The ring has a conjugation `σ`, and `im` is an additive function with values in an ordered group that changes sign
under `σ` and is `0` at `1`. The three roots are `y`, `σ y` and `2 - y - σ y`. -/
theorem root_unique {K S : Type*} [CommRing K] [NoZeroDivisors K] [AddCommGroup S] [LinearOrder S] [IsOrderedAddMonoid S] (σ : K →+* K) (im : K →+ S)
    (hσ : ∀ x, im (σ x) = -im x) (h1 : im 1 = 0) {y z : K} (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) (hz : z ^ 3 - 2 * z ^ 2 + 3 * z - 1 = 0)
    (iy : 0 < im y) (iz : 0 < im z) : z = y := by
  have hw : (σ y) ^ 3 - 2 * (σ y) ^ 2 + 3 * σ y - 1 = 0 := by
    have := congrArg σ hy
    simpa only [map_sub, map_add, map_mul, map_pow, map_one, map_zero, map_ofNat] using this
  by_contra hne
  have q : ∀ {w : K}, w ≠ y → w ^ 3 - 2 * w ^ 2 + 3 * w - 1 = 0 → w ^ 2 + (y - 2) * w + (y ^ 2 - 2 * y + 3) = 0 := fun hwy h =>
    (mul_eq_zero.1 (show (_ - y) * _ = 0 by linear_combination h - hy)).resolve_left (sub_ne_zero.2 hwy)
  have hcy : σ y ≠ y := fun e => by
    have := hσ y
    rw [e] at this
    exact absurd iy (this.trans_lt (neg_neg_of_pos iy)).not_gt
  have e : (z - σ y) * (z + σ y + y - 2) = 0 := by linear_combination q hne hz - q hcy hw
  rcases mul_eq_zero.1 e with e | e
  · rw [sub_eq_zero.1 e, hσ] at iz
    exact absurd iz (neg_neg_of_pos iy).not_gt
  · have e' : z = (1 - y) + (1 - σ y) := by linear_combination e
    rw [e', map_add, map_sub, map_sub, hσ, h1] at iz
    exact iz.ne' (by abel)

end QOU.Core.FiveTwoComplement
