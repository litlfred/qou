import Mathlib.Tactic

/-!
# The ζ₄ bar-parity swap: translating bar-even ↔ bar-odd

The **explicit translator** between the mass (bar-even, `cosh`-like) and the
decay/binding (bar-odd, `sinh`-like) faces.  Complements the σ-parity *split*
(`QOU.QBeta.EkParitySplit`, which projects onto the two faces) and the ζ₄
f-map constraints — this file states the **swap map** they both use implicitly.

For any `x` in a commutative ring, put the two bar-parity shapes
$$\mathrm{barEven}(x) = x + x^{-1}\ (\cosh\text{-like}),\qquad
  \mathrm{barOdd}(x) = x - x^{-1}\ (\sinh\text{-like}),$$
symmetric / antisymmetric under the bar involution `x ↦ x⁻¹`.  A **quarter-turn
`x ↦ ζx`** by a primitive fourth root of unity (`ζ² = -1`) exchanges them:
$$\mathrm{barEven}(\zeta x) = \zeta\,\mathrm{barOdd}(x),\qquad
  \mathrm{barOdd}(\zeta x) = \zeta\,\mathrm{barEven}(x).$$

This is the algebraic `cosh ↔ sinh` realization `cosh(t) = -i\,\sinh(t+i\pi/2)`
(`x = eᵗ`, `ζ = e^{iπ/2} = i`): even ↔ odd is `Re ↔ Im` of the complex volume
`CVol = Vol + i·CS` (mass = `Re`/bar-even, decay=binding = `Im`/bar-odd), and the
translator is multiplication by `ζ₄ = i`.

**The swap is an algebraic / geometric-side operation, not an off-axis
continuation of the evaluation.**  Here `ζ` multiplies the (already complex)
*shape / coefficient* variable `x` — the geometric tetrahedron shape
(`z = e^{iπ/3}` for `4₁`) or the cyclotomic/Habiro coefficient — **not** the real
substrate evaluation point `q₀`.  So the bar-odd (decay/binding) object is
obtained by ζ₄-transporting the *solved* bar-even (geometric) object
**algebraically**, and then evaluating at the **same real `q₀`**.  No analytic
continuation of the `q₀` evaluation off the real axis is needed: the `ζ = i`
lives in the fibre/coefficient (where `c_k` legitimately live), while the
archimedean constraint `Im q₀ = 0` binds only the evaluation point.  This is why
the c₃ bar-odd `S` is "complex" (a `ζ₄` coefficient factor) yet observed at real
`q₀` — the transport happens on the algebraic/geometric side, the evaluation
stays real.

**Not a ζ₄-residue claim (coordination, §8 flip-flop guard).** This is a
functional-argument **swap** `x ↦ ζx`, orthogonal to the *residue* question
already settled by `QOU.QBeta.Zeta4Residue` (`QBetaZeta4ResidueRefutation`):
there `Φ₄ = q²+1` is proved **not** to divide the odd carrier, so the odd channel
has **no ζ₄-residue / no pole at `q = i`**.  Nothing here reopens that — the swap
`barEven(ζx) = ζ·barOdd(x)` is a parity-grading identity in the *argument*, not a
pole/divisibility statement in `q`, and it wires no `c_k`.

Any commutative ring, no archimedean structure (§7c). No `c_k` wired.

-- Ref: [leitner2026] docs/audits/2026-07-11-qbeta-c3-barodd-nz-deformation-gap.md
-- Ref: [leitner2026] docs/audits/2026-07-04-zeta4-fibre-cyclotomic-refutation.md
-/

namespace BarParityZeta4Swap

variable {R : Type*} [CommRing R]

/-- Bar-even (`cosh`-like) shape: `x + x⁻¹`, fixed by the bar involution. -/
noncomputable def barEven (x : R) : R := x + Ring.inverse x

/-- Bar-odd (`sinh`-like) shape: `x − x⁻¹`, negated by the bar involution. -/
noncomputable def barOdd (x : R) : R := x - Ring.inverse x

/-- `barEven` is invariant under the bar involution `x ↦ x⁻¹` on units. -/
theorem barEven_bar (x : Rˣ) : barEven (↑x⁻¹ : R) = barEven (x : R) := by
  simp only [barEven, Ring.inverse_unit, inv_inv]
  exact add_comm _ _

/-- `barOdd` is negated by the bar involution `x ↦ x⁻¹` on units. -/
theorem barOdd_bar (x : Rˣ) : barOdd (↑x⁻¹ : R) = -barOdd (x : R) := by
  simp only [barOdd, Ring.inverse_unit, inv_inv]
  exact (neg_sub _ _).symm

/-- A right inverse computes `Ring.inverse` in a commutative ring. -/
theorem _root_.Ring.inverse_eq_of_mul_eq_one {A : Type*} [CommMonoidWithZero A] {a b : A}
    (h : a * b = 1) : Ring.inverse a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := _) b h
  rw [← mul_one (Ring.inverse a), ← h, ← mul_assoc, Ring.inverse_mul_cancel _ ha, one_mul]

/-- The inverse of a primitive fourth root of unity is its negative: `ζ⁻¹ = -ζ`. -/
theorem inv_eq_neg_of_sq_eq_neg_one {ζ : R} (hζ : ζ ^ 2 = -1) : Ring.inverse ζ = -ζ :=
  Ring.inverse_eq_of_mul_eq_one (by linear_combination -hζ)

/-- **ζ₄ swap, even → odd.** With `ζ² = -1`, the quarter-turn `x ↦ ζx` carries the
bar-EVEN (mass) shape to `ζ` times the bar-ODD (decay/binding) shape. -/
theorem barEven_zeta_mul {ζ : R} (hζ : ζ ^ 2 = -1) (x : R) :
    barEven (ζ * x) = ζ * barOdd x := by
  have hζinv := inv_eq_neg_of_sq_eq_neg_one hζ
  simp only [barEven, barOdd, Ring.mul_inverse_rev, hζinv]
  ring

/-- **ζ₄ swap, odd → even.** The companion: the quarter-turn carries the bar-ODD
shape to `ζ` times the bar-EVEN shape. -/
theorem barOdd_zeta_mul {ζ : R} (hζ : ζ ^ 2 = -1) (x : R) :
    barOdd (ζ * x) = ζ * barEven x := by
  have hζinv := inv_eq_neg_of_sq_eq_neg_one hζ
  simp only [barEven, barOdd, Ring.mul_inverse_rev, hζinv]
  ring

/-- Two quarter-turns (`ζ²x = -x`) negate the bar-even shape — the `ζ₄` period-4
rotation `even → ζ·odd → -even → -ζ·odd → even`. -/
theorem barEven_zeta_sq_mul {ζ : R} (hζ : ζ ^ 2 = -1) (x : R) :
    barEven (ζ * (ζ * x)) = -barEven x := by
  rw [barEven_zeta_mul hζ, barOdd_zeta_mul hζ, ← mul_assoc, ← pow_two, hζ]
  ring

/-- **Rapidities add (cosh law).** Composing turns multiplies the arguments; the
bar-even (mass / `cosh`) shape obeys the addition formula. Generic bar-involution
multiplicativity — lives with `barEven`/`barOdd` (moved here from the cusp module). -/
theorem barEven_mul (x y : R) :
    2 * barEven (x * y) = barEven x * barEven y + barOdd x * barOdd y := by
  simp only [barEven, barOdd, Ring.mul_inverse_rev]
  ring

/-- **Rapidities add (sinh law).** The bar-odd (decay–binding / `sinh`) companion
of `barEven_mul`. -/
theorem barOdd_mul (x y : R) :
    2 * barOdd (x * y) = barOdd x * barEven y + barEven x * barOdd y := by
  simp only [barEven, barOdd, Ring.mul_inverse_rev]
  ring

/-- **Universal bar-parity hyperbola (`qou-rutm`).**
    For any `x ≠ 0` in `R`, `(barEven x)² − (barOdd x)² = 4`. -/
theorem barEven_sq_sub_barOdd_sq {x : R} (hx : IsUnit x) :
    (barEven x) ^ 2 - (barOdd x) ^ 2 = 4 := by
  unfold barEven barOdd
  linear_combination 4 * Ring.mul_inverse_cancel _ hx

/-- **Sum of squares of bar-parity coordinates (`qou-rutm`).**
    `(barEven x)² + (barOdd x)² = 2 · barEven(x²)`. -/
theorem barEven_sq_add_barOdd_sq (x : R) :
    (barEven x) ^ 2 + (barOdd x) ^ 2 = 2 * barEven (x ^ 2) := by
  unfold barEven barOdd
  rw [← Ring.inverse_pow]
  ring

/-- **Quarter-turn `ζ₄` exchanges `(barEven)²` and `-(barOdd)²` while preserving
    the hyperbola `(barEven)² − (barOdd)²` (`qou-rutm`).** -/
theorem barParity_sq_zeta_swap {ζ x : R} (hζ : ζ ^ 2 = -1) :
    (barEven (ζ * x)) ^ 2 = -(barOdd x) ^ 2 ∧
    (barOdd (ζ * x)) ^ 2 = -(barEven x) ^ 2 ∧
    (barEven (ζ * x)) ^ 2 - (barOdd (ζ * x)) ^ 2 =
      (barEven x) ^ 2 - (barOdd x) ^ 2 := by
  rw [barEven_zeta_mul hζ, barOdd_zeta_mul hζ]
  refine ⟨by linear_combination (barOdd x) ^ 2 * hζ,
          by linear_combination (barEven x) ^ 2 * hζ,
          by linear_combination ((barOdd x) ^ 2 - (barEven x) ^ 2) * hζ⟩

/-! ## GGM eq. (100) mirror-symmetric radical of a 3×3 antisymmetric pairing (`qou-rutm`)

Bean `qou-rutm` proves that any 3×3 antisymmetric matrix
`M(a, b, c) = [[0, c, -b], [-c, 0, a], [b, -a, 0]]` annihilates its axis vector
`(a, b, c)`, and that imposing GGM eq. (100) (`M_{1,3} = -M_{2,3}`, i.e. `-b = -a`
under `φ = (1 2)`) forces `a = b`, making the null direction `(a, a, c)`
fixed by the mirror involution `φ(x, y, z) = (y, x, z)` (instantiated by
eq. (98)'s axis `(-3, -3, 4)`). -/

/-- Action of the 3×3 antisymmetric matrix `M(a, b, c)` on `v ∈ R³`. -/
def antisymCrossApply (a b c : R) (v : R × R × R) : R × R × R :=
  (c * v.2.1 - b * v.2.2, -c * v.1 + a * v.2.2, b * v.1 - a * v.2.1)

/-- The mirror involution `φ = (1 2)` swapping the first two coordinates of `R³`. -/
def mirrorSwap12 (v : R × R × R) : R × R × R :=
  (v.2.1, v.1, v.2.2)

/-- **The axis vector `(a, b, c)` always lies in the kernel of `M(a, b, c)` (`qou-rutm`).** -/
theorem antisymCrossApply_axis_eq_zero (a b c : R) :
    antisymCrossApply a b c (a, b, c) = (0, 0, 0) := by
  change (c * b - b * c, -c * a + a * c, b * a - a * b) = (0, 0, 0)
  ext <;> dsimp <;> ring

/-- **GGM eq. (100) (`-b = -a`) forces the null axis `(a, b, c)` to be fixed by
    `mirrorSwap12` and to annihilate `M(a, b, c)` (`qou-rutm`).** -/
theorem ggm_eq100_axis_mirror_invariant {a b : R} (c : R) (h100 : -b = -a) :
    a = b ∧
    mirrorSwap12 (a, b, c) = (a, b, c) ∧
    antisymCrossApply a b c (a, b, c) = (0, 0, 0) := by
  have hab : a = b := neg_inj.mp h100.symm
  refine ⟨hab, ?_, antisymCrossApply_axis_eq_zero a b c⟩
  subst hab
  rfl

end BarParityZeta4Swap
