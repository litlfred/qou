import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.RingTheory.Nilpotent.Basic

/-!
# Rigidity of `H₃(q)`: two Hecke pairs are intertwined by the Casimir of the Hecke algebra

Bean `qou-tnz5` (step C). Let `a, b` and `x, y` be two pairs of elements of a ring `M` over a
commutative ring `K`, each satisfying the Hecke quadratic `g² = z g + 1` for the same central
`z ∈ K` and the braid relation. The Hecke algebra `H₃` is a symmetric algebra with dual bases
`T_w`, `T_{w⁻¹}`, so its Casimir element `Σ_{w ∈ S₃} T_w ⊗ T_{w⁻¹}` gives

  `F = 1 + a x + b y + (a b)(y x) + (b a)(x y) + (a b a)(x y x)`

with `a F = F x` and `b F = F y`. Only the quadratic relations enter for `a`; the braid relations
enter for `b`, to rewrite the last term as `(b a b)(y x y)`. No inverse, no limit, no field.

* `heckeCasimir`: `F`;
* `heckeCasimir_intertwine₁`, `heckeCasimir_intertwine₂`: `a F = F x`, `b F = F y`;
* `isUnit_six_add`: `F ≡ 6` modulo a nilpotent makes `F` a unit, over any commutative ring in
  which `6` is a unit.

Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.HeckeRigidity

variable {K M : Type*} [CommRing K] [Ring M] [Algebra K M]

/-- The Casimir element of `H₃`, evaluated on two Hecke pairs `(a, b)` and `(x, y)`. -/
def heckeCasimir (a b x y : M) : M :=
  1 + a * x + b * y + a * b * (y * x) + b * a * (x * y) + a * b * a * (x * y * x)

set_option maxHeartbeats 2000000 in
/-- The difference `a F − F x` in terms of the two quadratic defects. -/
theorem heckeCasimir_sub₁ (z : K) (a b x y : M) :
    a * heckeCasimir a b x y - heckeCasimir a b x y * x =
      (a * a - z • a - 1) * (x + b * (y * x) + b * a * (x * y * x)) -
        (a + a * b * y + a * b * a * (x * y)) * (x * x - z • x - 1) := by
  simp only [heckeCasimir, mul_add, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm,
    mul_assoc, mul_one, one_mul, smul_add]
  abel

/-- **`a F = F x`.** -/
theorem heckeCasimir_intertwine₁ (z : K) {a b x y : M} (ha : a * a = z • a + 1)
    (hx : x * x = z • x + 1) : a * heckeCasimir a b x y = heckeCasimir a b x y * x := by
  have h := heckeCasimir_sub₁ z a b x y
  rw [ha, hx] at h
  simp only [add_sub_cancel_left, sub_self, zero_mul, mul_zero] at h
  exact sub_eq_zero.1 h

/-- **`b F = F y`**, from the quadratic relations of `b`, `y` and the braid relations. -/
theorem heckeCasimir_intertwine₂ (z : K) {a b x y : M} (hb : b * b = z • b + 1)
    (hy : y * y = z • y + 1) (hab : a * b * a = b * a * b) (hxy : x * y * x = y * x * y) :
    b * heckeCasimir a b x y = heckeCasimir a b x y * y := by
  have e : heckeCasimir a b x y = heckeCasimir b a y x := by
    simp only [heckeCasimir, hab, hxy]; abel
  rw [e]
  exact heckeCasimir_intertwine₁ z hb hy

/-- **Rigidity.** If `F ≡ 6` modulo a nilpotent `c` and `6` is a unit, `F` is a unit. With `F`
the Casimir of `H₃` this makes the intertwiner invertible: over `𝔽₂` or `𝔽₃`, where `6` is not a
unit, the group algebra of `S₃` is not semisimple and two deformations of the same
representation need not be conjugate. -/
theorem isUnit_six_add {N : ℕ} {c : K} (hc : c ^ N = 0) (h6 : IsUnit (6 : K)) {F G : M}
    (h : F = (6 : K) • 1 + c • G) : IsUnit F := by
  obtain ⟨v, hv⟩ := h6
  have hnil : IsNilpotent (((↑v⁻¹ : K) * c) • G) :=
    ⟨N, by rw [smul_pow, mul_pow, hc, mul_zero, zero_smul]⟩
  have e : F = algebraMap K M (6 : K) * (1 + ((↑v⁻¹ : K) * c) • G) := by
    rw [h, ← hv, mul_add, mul_one, ← Algebra.smul_def, smul_smul, ← mul_assoc, Units.mul_inv,
      one_mul, Algebra.smul_def, mul_one]
  rw [e]
  exact (hv ▸ v.isUnit).map (algebraMap K M) |>.mul hnil.isUnit_one_add

end QOU.BraidsAndKnots.HAdicDrinfeld.HeckeRigidity
