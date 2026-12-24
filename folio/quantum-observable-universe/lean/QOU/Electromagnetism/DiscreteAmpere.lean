import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Discrete Ampère and Biot–Savart laws on a finite oriented 2-complex

A *straight wire* crossing an oriented surface is read cellularly. The surface is a finite
2-complex with vertices `V`, edges `E` and faces `F`, coboundaries `d₀ : C⁰ → C¹` and
`d₁ : C¹ → C²` with `d₁ ∘ d₀ = 0`, written as matrices over a field `K`.

* the **current** `I : F → K` is a 2-cochain: the current through each face (the wires cross
  the surface through faces);
* the **field** `B : E → K` is a 1-cochain: its value on an oriented edge is the circulation of
  the field along that edge;
* **Ampère's law** is `d₁ B = I`: the circulation around the boundary of every face equals the
  current through it. Summed over a region of faces it is the integral form `∮_{∂D} B = I_enc`;
* **Gauss's law for the field** is `d₀ᵀ B = 0`: the field is co-closed (no sources in the
  surface);
* the **Biot–Savart law** is `B = d₁ᵀ G I`, where `G` is a Green function of the face Laplacian
  `Δ₂ = d₁ d₁ᵀ`. The 2-cochain `G I` plays the part of the vector potential along the wire;
* the **right-hand rule** is the orientation: reversing the orientation of every face replaces
  `d₁` by `−d₁` and reverses the field.

No physical constant enters. In SI units the continuum law `B = μ₀ I / (2π r)` carries the
factor `μ₀` only as the conversion between the unit of current and the unit of field; here
both are elements of the same field `K`. The `1/r` falloff is a statement about the flat
plane and is *not* asserted here; see the Bring-map file `QOU.BringsSurface.BringAmpereWire`
for exact values on one finite complex.

## Results

* `ampere_total_current`: if every edge lies on two faces with opposite orientations
  (`∑_f d₁ f e = 0`, a closed oriented surface), Ampère's law forces `∑_f I f = 0`. A closed
  surface admits no net current: every wire that enters returns.
* `biotSavart_ampere`, `biotSavart_gauss`: for `∑ I = 0` and `Δ₂ G = 1 − c J`
  (`J` the all-ones matrix), `B = d₁ᵀ G I` satisfies Ampère and Gauss.
* `ampere_gauss_unique_mod_harmonic`: two solutions of Ampère + Gauss differ by a harmonic
  1-cochain (`d₁ h = 0`, `d₀ᵀ h = 0`).
* `biotSavart_orthogonal_harmonic`, `ampere_energy_split`: the Biot–Savart field is orthogonal
  to every closed 1-cochain, so any solution `B = d₁ᵀ u + h` with `d₁ h = 0` has energy
  `‖B‖² = ‖d₁ᵀ u‖² + ‖h‖²` (Thomson's principle for Ampère).
* `ampere_energy_min`: over an ordered field, the Biot–Savart field has the least energy
  among all fields of the form `d₁ᵀ u + h` with `d₁ h = 0`.
* `right_hand_rule`: reversing the face orientation reverses the Biot–Savart field.
* `gaugeAction_expand`, `ampere_euler_lagrange`, `ampere_kirchhoff`,
  `gaugeAction_gauge_invariant`: with `A, J` 1-cochains and `d₁ A` the face flux, Ampère
  `d₁ᵀ d₁ A = J` is the Euler–Lagrange equation of `‖d₁ A‖² − 2 ⟨A, J⟩`, it forces
  Kirchhoff's current law, and the action is gauge invariant.
-/

namespace QOU.Electromagnetism.DiscreteAmpere

open Matrix

variable {K : Type*} [CommRing K] {V E F : Type*} [Fintype E] [Fintype F]

/-- **Total current on a closed surface vanishes.** If each column of `d₁` sums to zero (each
edge bounds two faces with opposite orientation), then Ampère's law `d₁ B = I` forces
`∑_f I f = 0`. -/
theorem ampere_total_current (d1 : Matrix F E K) (hcol : ∀ e, ∑ f, d1 f e = 0)
    (B : E → K) (I : F → K) (hA : d1 *ᵥ B = I) : ∑ f, I f = 0 := by
  subst hA
  simp only [mulVec, dotProduct]
  rw [Finset.sum_comm]
  simp [← Finset.sum_mul, hcol]

/-- The all-ones matrix kills a cochain of total zero. -/
theorem ones_mulVec_of_sum_zero (I : F → K) (hI : ∑ f, I f = 0) :
    (Matrix.of fun (_ : F) (_ : F) => (1 : K)) *ᵥ I = 0 := by
  ext f
  simp [mulVec, dotProduct, hI]

/-- **Biot–Savart solves Ampère.** If `Δ₂ G = 1 − c J` and the total current vanishes, the field
`B = d₁ᵀ (G I)` satisfies `d₁ B = I`. -/
theorem biotSavart_ampere [DecidableEq F] (d1 : Matrix F E K) (G : Matrix F F K) (c : K)
    (hG : d1 * d1ᵀ * G = 1 - c • Matrix.of fun (_ : F) (_ : F) => (1 : K))
    (I : F → K) (hI : ∑ f, I f = 0) :
    d1 *ᵥ (d1ᵀ *ᵥ (G *ᵥ I)) = I := by
  rw [mulVec_mulVec, mulVec_mulVec, hG, sub_mulVec, one_mulVec, smul_mulVec,
    ones_mulVec_of_sum_zero I hI, smul_zero, sub_zero]

/-- **Biot–Savart is co-closed (Gauss).** `d₀ᵀ (d₁ᵀ u) = (d₁ d₀)ᵀ u = 0`. -/
theorem biotSavart_gauss (d0 : Matrix E V K) (d1 : Matrix F E K) (h : d1 * d0 = 0)
    (u : F → K) : d0ᵀ *ᵥ (d1ᵀ *ᵥ u) = 0 := by
  rw [mulVec_mulVec, ← transpose_mul, h, transpose_zero, zero_mulVec]

omit [Fintype F] in
/-- **Uniqueness up to harmonic fields.** Two solutions of Ampère and Gauss with the same
current differ by a harmonic 1-cochain. -/
theorem ampere_gauss_unique_mod_harmonic (d0 : Matrix E V K) (d1 : Matrix F E K)
    (I : F → K) (B B' : E → K)
    (hA : d1 *ᵥ B = I) (hA' : d1 *ᵥ B' = I) (hG : d0ᵀ *ᵥ B = 0) (hG' : d0ᵀ *ᵥ B' = 0) :
    d1 *ᵥ (B - B') = 0 ∧ d0ᵀ *ᵥ (B - B') = 0 := by
  refine ⟨?_, ?_⟩
  · rw [mulVec_sub, hA, hA', sub_self]
  · rw [mulVec_sub, hG, hG', sub_self]

/-- **The Biot–Savart field is orthogonal to closed fields.** For `d₁ h = 0`,
`⟨d₁ᵀ u, h⟩ = ⟨u, d₁ h⟩ = 0`. -/
theorem biotSavart_orthogonal_harmonic (d1 : Matrix F E K) (u : F → K) (h : E → K)
    (hh : d1 *ᵥ h = 0) : (d1ᵀ *ᵥ u) ⬝ᵥ h = 0 := by
  rw [mulVec_transpose, ← dotProduct_mulVec, hh, dotProduct_zero]

/-- **Energy split (Pythagoras).** If `B = d₁ᵀ u + h` with `d₁ h = 0`, then
`‖B‖² = ‖d₁ᵀ u‖² + ‖h‖²`. -/
theorem ampere_energy_split (d1 : Matrix F E K) (u : F → K) (h : E → K)
    (hh : d1 *ᵥ h = 0) :
    (d1ᵀ *ᵥ u + h) ⬝ᵥ (d1ᵀ *ᵥ u + h) = (d1ᵀ *ᵥ u) ⬝ᵥ (d1ᵀ *ᵥ u) + h ⬝ᵥ h := by
  have h1 := biotSavart_orthogonal_harmonic d1 u h hh
  have h2 : h ⬝ᵥ (d1ᵀ *ᵥ u) = 0 := by rw [dotProduct_comm]; exact h1
  simp only [add_dotProduct, dotProduct_add, h1, h2]
  ring

/-- **Thomson's principle for Ampère.** Over an ordered field, the Biot–Savart field has the
least energy among all fields `d₁ᵀ u + h` with `d₁ h = 0` (all of which satisfy the same
Ampère law, since `d₁ (d₁ᵀ u + h) = d₁ d₁ᵀ u`). -/
theorem ampere_energy_min {L : Type*} [CommRing L] [LinearOrder L] [IsStrictOrderedRing L]
    (d1 : Matrix F E L) (u : F → L) (h : E → L) (hh : d1 *ᵥ h = 0) :
    (d1ᵀ *ᵥ u) ⬝ᵥ (d1ᵀ *ᵥ u) ≤ (d1ᵀ *ᵥ u + h) ⬝ᵥ (d1ᵀ *ᵥ u + h) := by
  rw [ampere_energy_split d1 u h hh]
  have : 0 ≤ h ⬝ᵥ h := by
    simp only [dotProduct]
    exact Finset.sum_nonneg fun i _ => mul_self_nonneg (h i)
  linarith


/-! ## Ampère as the Euler–Lagrange equation of the abelian gauge action

In the second reading of the same complex, the potential `A` and the current `J` are
1-cochains, the field `d₁ A` is a 2-cochain (the flux through each face), and (twice) the
abelian gauge action is `S(A) = ‖d₁ A‖² − 2 ⟨A, J⟩`. Its Euler–Lagrange equation is
`d₁ᵀ d₁ A = J`, the cellular form of `d ⋆ F = J`, and it forces Kirchhoff's current law
`d₀ᵀ J = 0`. This is the `q = 1`, abelian case of the gauge variational equation. -/

/-- Twice the abelian gauge action, `‖d₁ A‖² − 2 ⟨A, J⟩`. The factor `2` keeps the
statement valid over a field of any characteristic. -/
def gaugeAction (d1 : Matrix F E K) (J A : E → K) : K :=
  (d1 *ᵥ A) ⬝ᵥ (d1 *ᵥ A) - 2 * (A ⬝ᵥ J)

/-- **First variation.** `S(A + t a) = S(A) + 2 t ⟨d₁ᵀ d₁ A − J, a⟩ + t² ‖d₁ a‖²`. -/
theorem gaugeAction_expand (d1 : Matrix F E K) (J A a : E → K) (t : K) :
    gaugeAction d1 J (A + t • a) =
      gaugeAction d1 J A + 2 * t * ((d1ᵀ *ᵥ (d1 *ᵥ A) - J) ⬝ᵥ a)
        + t ^ 2 * ((d1 *ᵥ a) ⬝ᵥ (d1 *ᵥ a)) := by
  have hx : (d1ᵀ *ᵥ (d1 *ᵥ A)) ⬝ᵥ a = (d1 *ᵥ A) ⬝ᵥ (d1 *ᵥ a) := by
    rw [mulVec_transpose, ← dotProduct_mulVec]
  have hy : (d1 *ᵥ a) ⬝ᵥ (d1 *ᵥ A) = (d1 *ᵥ A) ⬝ᵥ (d1 *ᵥ a) := dotProduct_comm _ _
  have hz : a ⬝ᵥ J = J ⬝ᵥ a := dotProduct_comm _ _
  simp only [gaugeAction, mulVec_add, mulVec_smul, add_dotProduct, dotProduct_add,
    smul_dotProduct, dotProduct_smul, sub_dotProduct, smul_eq_mul, hx, hy, hz]
  ring

/-- **Ampère is the Euler–Lagrange equation.** The first variation vanishes in every direction
iff `d₁ᵀ d₁ A = J`. -/
theorem ampere_euler_lagrange [DecidableEq E] (d1 : Matrix F E K) (J A : E → K) :
    (∀ a : E → K, (d1ᵀ *ᵥ (d1 *ᵥ A) - J) ⬝ᵥ a = 0) ↔ d1ᵀ *ᵥ (d1 *ᵥ A) = J := by
  constructor
  · intro h
    ext e
    have := h (Pi.single e 1)
    rw [dotProduct_single, mul_one, Pi.sub_apply, sub_eq_zero] at this
    exact this
  · intro h a
    rw [h, sub_self, zero_dotProduct]

/-- **Charge conservation.** A current that solves Ampère satisfies Kirchhoff's current law
`d₀ᵀ J = 0`. -/
theorem ampere_kirchhoff (d0 : Matrix E V K) (d1 : Matrix F E K) (h : d1 * d0 = 0)
    (J A : E → K) (hA : d1ᵀ *ᵥ (d1 *ᵥ A) = J) : d0ᵀ *ᵥ J = 0 := by
  rw [← hA]; exact biotSavart_gauss d0 d1 h _

/-- **Gauge invariance.** `S(A + d₀ χ) = S(A)` when `d₀ᵀ J = 0`. -/
theorem gaugeAction_gauge_invariant (d0 : Matrix E V K) (d1 : Matrix F E K) (h : d1 * d0 = 0)
    [Fintype V] (J A : E → K) (hJ : d0ᵀ *ᵥ J = 0) (χ : V → K) :
    gaugeAction d1 J (A + d0 *ᵥ χ) = gaugeAction d1 J A := by
  have h1 : d1 *ᵥ (d0 *ᵥ χ) = 0 := by rw [mulVec_mulVec, h, zero_mulVec]
  have h2 : (d0 *ᵥ χ) ⬝ᵥ J = 0 := by
    rw [dotProduct_comm, dotProduct_mulVec, ← mulVec_transpose, hJ, zero_dotProduct]
  simp only [gaugeAction, mulVec_add, h1, add_zero, add_dotProduct, h2]

/-- **Right-hand rule.** Reversing the orientation of every face (`d₁ ↦ −d₁`) leaves the face
Laplacian `d₁ d₁ᵀ` unchanged and reverses the Biot–Savart field. -/
theorem right_hand_rule (d1 : Matrix F E K) (G : Matrix F F K) (I : F → K) :
    (-d1) * (-d1)ᵀ = d1 * d1ᵀ ∧ (-d1)ᵀ *ᵥ (G *ᵥ I) = -(d1ᵀ *ᵥ (G *ᵥ I)) := by
  refine ⟨?_, ?_⟩
  · rw [transpose_neg, Matrix.neg_mul, Matrix.mul_neg, neg_neg]
  · rw [transpose_neg, neg_mulVec]

end QOU.Electromagnetism.DiscreteAmpere
