import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Tactic.Ring

/-!
# `QOU.BringsSurface.BringA4ChevalleySlice` — Bring's curve as a slice of the `W(A₄)` quotient

Thread "Explain Bring–SU(2) deformation via W(G2)" (2026-12-04). Audit:
`docs/audits/2026-12-04-bring-su2-weyl-deformation-duality.md`.

Bring's curve is `{p₁ = p₂ = p₃ = 0} ⊂ ℙ⁴`, with `S₅` permuting coordinates. Read through
`S₅ = W(A₄)` acting on the Cartan `𝔥 = {p₁ = 0}`, it is the projectivised preimage, under the
Chevalley quotient `𝔥 → 𝔥/W(A₄)`, of the weighted plane `{e₂ = e₃ = 0}`: the Bring–Jerrard slice
`t⁵ + e₄ t − e₅`. The `S₅`-quotient is then the weighted projective line `ℙ(4,5)` with coordinates
`(e₄ : e₅)`. The Newton/Vieta half of this is already in
`BringNewtonIdealAndConductor50Arithmetic.lean` (`bring_jerrard_quintic_reduction`).

## Proved here (generic commutative ring, no division)

1. **Weights.** Under `x ↦ c • x`, `pₖ` scales by `cᵏ`, `e₄` by `c⁴` and `e₅` by `c⁵`
   (`powerSum_smul`, `e4_smul`, `e5_smul`). So `(e₄ : e₅)` is a point of `ℙ(4,5)`, and the two
   remaining invariant degrees `4, 5` of `W(A₄)` (degrees `2,3,4,5`, with `2,3` cut away) are the
   isotropy orders at `(1 : 0)` and `(0 : 1)`.
2. **The order-4 point.** If `ι² = −1`, then `x = (0, 1, ι, −1, −ι)` lies on Bring, has
   `e₄ = −1`, `e₅ = 0` (Bring–Jerrard `t⁵ − t`), and `ι • x = x ∘ σ₄` with `σ₄` a 4-cycle
   (`orderFour_*`).
3. **The order-5 point.** If `1 + ζ + ζ² + ζ³ + ζ⁴ = 0`, then `x = (1, ζ, ζ², ζ³, ζ⁴)` lies on
   Bring, has `e₄ = 0`, `e₅ = 1` (Bring–Jerrard `t⁵ − 1`, the Milnor fibre of the `A₄` singularity),
   and `ζ • x = x ∘ σ₅` with `σ₅` a 5-cycle, the Coxeter element of `W(A₄)` (`orderFive_*`).
4. **Parity on the pentad.** Conjugation by `τ ∈ S₅` sends `σ₅ ↦ σ₅⁻¹` only for even `τ`, and
   `σ₅ ↦ σ₅²` only for odd `τ`; both occur (`inversion_is_even`, `squaring_is_odd`). So complex
   conjugation `ζ ↦ ζ̄` of the pentad is an even symmetry and the parity is the `√5` swap.

## Not proved here

* That the `S₅`-orbit space of Bring *is* `ℙ(4,5)` with one further cone point of order 2 at the
  discriminant `256 e₄⁵ + 3125 e₅⁴ = 0` (sign conventions aside). This is Chevalley's theorem for
  `W(A₄)` plus the discriminant of `t⁵ + a t + b`; cited, not formalised. The cone orders
  `(2,4,5)` themselves are derived independently in `BringOrbifoldSignatures.lean`.
* Brieskorn's theorem that `𝔥/W(A₄)` is the base of the semi-universal deformation of the
  `A₄` singularity `x² + y² + z⁵ = 0 = ℂ²/(ℤ/5)`, and that its monodromy is the Coxeter element.
  Cited: [brieskorn1970] / [slodowy1980].

No `sorry`, no axiom, no `native_decide`.

Ref: [brieskorn1970] Brieskorn, *Singular elements of semi-simple algebraic groups*, ICM 1970;
[slodowy1980] Slodowy, *Simple singularities and simple algebraic groups*, LNM 815;
[braden-disney-hogg-2022] arXiv:2208.13692 §2; [shcherbak1988] (folding `I₂(5) ⊂ A₄`, `H₄ ⊂ E₈`).
-/

set_option autoImplicit false

namespace QOU.BringsSurface.BringA4ChevalleySlice

variable {R : Type*} [CommRing R]

/-- Power sum `pₖ(x) = Σ xᵢᵏ` on five coordinates. -/
def powerSum (k : ℕ) (x : Fin 5 → R) : R := ∑ i, x i ^ k

/-- Fourth elementary symmetric function of five variables (sum of the five 4-fold products). -/
def e4 (x : Fin 5 → R) : R :=
  x 1 * x 2 * x 3 * x 4 + x 0 * x 2 * x 3 * x 4 + x 0 * x 1 * x 3 * x 4 +
    x 0 * x 1 * x 2 * x 4 + x 0 * x 1 * x 2 * x 3

/-- Fifth elementary symmetric function `x₀x₁x₂x₃x₄`. -/
def e5 (x : Fin 5 → R) : R := x 0 * x 1 * x 2 * x 3 * x 4

/-- Membership in Bring's curve (affine cone): `p₁ = p₂ = p₃ = 0`. -/
def OnBring (x : Fin 5 → R) : Prop :=
  powerSum 1 x = 0 ∧ powerSum 2 x = 0 ∧ powerSum 3 x = 0

/-! ## 1. Weights of the invariants -/

theorem powerSum_smul (k : ℕ) (c : R) (x : Fin 5 → R) :
    powerSum k (fun i => c * x i) = c ^ k * powerSum k x := by
  simp only [powerSum, Fin.sum_univ_five, mul_pow]; ring

theorem e4_smul (c : R) (x : Fin 5 → R) : e4 (fun i => c * x i) = c ^ 4 * e4 x := by
  simp only [e4]; ring

theorem e5_smul (c : R) (x : Fin 5 → R) : e5 (fun i => c * x i) = c ^ 5 * e5 x := by
  simp only [e5]; ring

/-- Scaling preserves Bring's curve (it is a cone). -/
theorem onBring_smul (c : R) (x : Fin 5 → R) (h : OnBring x) :
    OnBring (fun i => c * x i) := by
  obtain ⟨h1, h2, h3⟩ := h
  exact ⟨by rw [powerSum_smul, h1, mul_zero], by rw [powerSum_smul, h2, mul_zero],
    by rw [powerSum_smul, h3, mul_zero]⟩

/-! ## 2. The order-4 point `(e₄ : e₅) = (−1 : 0)` -/

/-- The 4-cycle `1 → 2 → 3 → 4 → 1` fixing `0`. -/
def σ₄ : Equiv.Perm (Fin 5) :=
  ⟨![0, 2, 3, 4, 1], ![0, 4, 1, 2, 3], by decide, by decide⟩

theorem σ₄_pow_four : σ₄ ^ 4 = 1 ∧ σ₄ ^ 2 ≠ 1 := by decide

/-- The point `(0, 1, ι, −1, −ι)`. -/
def x4pt (ι : R) : Fin 5 → R := ![0, 1, ι, -1, -ι]

theorem orderFour_onBring (ι : R) (hι : ι ^ 2 = -1) : OnBring (x4pt ι) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [powerSum, Fin.sum_univ_five, x4pt] <;> simp <;>
    first | done | exact hι | ring1 | linear_combination 2 * hι

theorem orderFour_e4 (ι : R) (hι : ι ^ 2 = -1) : e4 (x4pt ι) = -1 := by
  simp only [e4, x4pt]; simp;
    first | done | exact hι | ring1 | linear_combination hι

theorem orderFour_e5 (ι : R) : e5 (x4pt ι) = 0 := by
  simp [e5, x4pt]

/-- Multiplying the order-4 point by `ι` permutes its coordinates by the 4-cycle `σ₄`. -/
theorem orderFour_scale (ι : R) (hι : ι ^ 2 = -1) (i : Fin 5) :
    ι * x4pt ι i = x4pt ι (σ₄ i) := by
  fin_cases i <;> simp [x4pt, σ₄] <;>
    first | done | exact hι | ring1 | linear_combination hι | linear_combination (-1) * hι

/-! ## 3. The order-5 point `(e₄ : e₅) = (0 : 1)`, the Milnor fibre `t⁵ = 1` -/

/-- The 5-cycle `i ↦ i + 1`, a Coxeter element of `W(A₄) = S₅`. -/
def σ₅ : Equiv.Perm (Fin 5) :=
  ⟨![1, 2, 3, 4, 0], ![4, 0, 1, 2, 3], by decide, by decide⟩

theorem σ₅_pow_five : σ₅ ^ 5 = 1 ∧ σ₅ ≠ 1 := by decide

/-- The point `(1, ζ, ζ², ζ³, ζ⁴)`. -/
def x5pt (ζ : R) : Fin 5 → R := ![1, ζ, ζ ^ 2, ζ ^ 3, ζ ^ 4]

theorem zeta_pow_five (ζ : R) (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) : ζ ^ 5 = 1 := by
  linear_combination (ζ - 1) * hζ

theorem orderFive_onBring (ζ : R) (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) :
    OnBring (x5pt ζ) := by
  have h5 := zeta_pow_five ζ hζ
  refine ⟨?_, ?_, ?_⟩ <;> simp only [powerSum, Fin.sum_univ_five, x5pt] <;> simp
  · linear_combination hζ
  · linear_combination (ζ + ζ ^ 3) * h5 + hζ
  · linear_combination (ζ + ζ ^ 2 + ζ ^ 4 + ζ ^ 7) * h5 + hζ

theorem orderFive_e4 (ζ : R) (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) : e4 (x5pt ζ) = 0 := by
  have h5 := zeta_pow_five ζ hζ
  simp only [e4, x5pt]; simp
  linear_combination ζ ^ 6 * hζ

theorem orderFive_e5 (ζ : R) (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) : e5 (x5pt ζ) = 1 := by
  have h5 := zeta_pow_five ζ hζ
  simp only [e5, x5pt]; simp
  linear_combination (ζ ^ 5 + 1) * h5

/-- Multiplying the order-5 point by `ζ` permutes its coordinates by the 5-cycle `σ₅`. -/
theorem orderFive_scale (ζ : R) (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (i : Fin 5) :
    ζ * x5pt ζ i = x5pt ζ (σ₅ i) := by
  have h5 := zeta_pow_five ζ hζ
  fin_cases i <;> simp [x5pt, σ₅] <;> first | done | exact h5 | ring1 | linear_combination h5

/-! ## 4. Parity acts on the pentad by squaring, not by inversion

The normaliser of `⟨σ₅⟩` in `S₅` acts on it through `(ℤ/5)ˣ ≅ ℤ/4`. Inversion `σ₅ ↦ σ₅⁻¹`
(on eigenvalues `ζ ↦ ζ⁻¹ = ζ̄`, complex conjugation) is realised only by **even** permutations,
and squaring `σ₅ ↦ σ₅²` (`ζ ↦ ζ²`, the generator of `Gal(ℚ(ζ₅)/ℚ)` that moves `√5`) only by
**odd** ones. So on the pentad the `S₅` parity is the `√5`-Galois swap, not complex conjugation. -/

set_option maxRecDepth 100000 in
theorem inversion_is_even :
    ∀ τ : Equiv.Perm (Fin 5), τ * σ₅ * τ⁻¹ = σ₅⁻¹ → Equiv.Perm.sign τ = 1 := by decide

set_option maxRecDepth 100000 in
theorem squaring_is_odd :
    ∀ τ : Equiv.Perm (Fin 5), τ * σ₅ * τ⁻¹ = σ₅ ^ 2 → Equiv.Perm.sign τ = -1 := by decide

theorem inversion_realised : ∃ τ : Equiv.Perm (Fin 5), τ * σ₅ * τ⁻¹ = σ₅⁻¹ := by decide

theorem squaring_realised : ∃ τ : Equiv.Perm (Fin 5), τ * σ₅ * τ⁻¹ = σ₅ ^ 2 := by decide

/-! ### The real slice: `S₅` acts on `Σ xᵢ = 0, Σ xᵢ² = 1`

The fibre `Σ xᵢ² = 1` of the hyperplane `Σ xᵢ = 0` is, over `ℝ`, a round `S³`; complexified it is
`SL(2, ℂ)` (audit 2026-12-04, R9). Coordinate permutation preserves every power sum, so `S₅` acts on
that fibre as well as on Bring. The determinant of a permutation matrix is the sign (Mathlib `Matrix.det_permutation`,
not re-proved here), which is why the odd elements reverse orientation (R10). This gives the homomorphism from Bring's `S₅` to the
isometries of an `S³` that bean `qou-b5ic` reports missing. It does not fix how this `S³` is
identified with the model cone's unit quaternions. -/

/-- Power sums are invariant under permuting coordinates. -/
theorem powerSum_perm (σ : Equiv.Perm (Fin 5)) (k : ℕ) (x : Fin 5 → R) :
    powerSum k (fun i => x (σ i)) = powerSum k x :=
  Equiv.sum_comp σ (fun i => x i ^ k)

/-- The fibre `Σ xᵢ = 0, Σ xᵢ² = 1` of the hyperplane. -/
def OnUnitSlice (x : Fin 5 → R) : Prop := powerSum 1 x = 0 ∧ powerSum 2 x = 1

/-- `S₅` acts on the unit fibre. -/
theorem onUnitSlice_perm (σ : Equiv.Perm (Fin 5)) (x : Fin 5 → R) (h : OnUnitSlice x) :
    OnUnitSlice (fun i => x (σ i)) := by
  refine ⟨?_, ?_⟩ <;> simp only [powerSum_perm] <;> [exact h.1; exact h.2]

/-- `S₅` acts on Bring. -/
theorem onBring_perm (σ : Equiv.Perm (Fin 5)) (x : Fin 5 → R) (h : OnBring x) :
    OnBring (fun i => x (σ i)) := by
  obtain ⟨h1, h2, h3⟩ := h
  exact ⟨(powerSum_perm σ 1 x).trans h1, (powerSum_perm σ 2 x).trans h2,
    (powerSum_perm σ 3 x).trans h3⟩

end QOU.BringsSurface.BringA4ChevalleySlice
