import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Abel


/-!
# QOU.HopfSymmetric.hopf_symmetric_decomposition

The Hopf link `𝓛_H = T_{2,2} = closure(σ₁²)` of the 2-strand inter-molecular
Hecke algebra `H_2(q)` decomposes over the two Wedderburn blocks. Writing the
(unnormalised) block projectors `E₊ = σ + q⁻¹` (symmetric / trivial rep,
`σ ↦ q`) and `E₋ = q − σ` (antisymmetric / sign rep, `σ ↦ −q⁻¹`), the Hopf
element weights them by the squared block eigenvalues `q²` and `q⁻²`:

  `[2]_q · σ² = q²·(σ + q⁻¹) + q⁻²·(q − σ)`,   `[2]_q = q + q⁻¹`,

cleared of the `[2]_q` denominator.

Equivalently `σ² = q²·e₊ + q⁻²·e₋` with the normalised idempotents
`e± = E±/[2]_q`. The symmetric (Hopf/[2]_q) block is the **van der Waals**
channel ([`def:van-der-waals-hopf-channel`](van-der-waals-hopf-channel.md)).

LaTeX label: `prop:hopf-link-symmetric-decomposition`.

**Ground ring** (AGENTS.md §7c): `ℤ[q, q⁻¹]`, i.e. a generic
`{R : Type*} [CommRing R]` with the modulus carried as a **unit** `q : Rˣ`,
so every `q⁻¹` is a `Units` coercion `↑q⁻¹` and no ring inverse, division or
field appears. The identity is purely algebraic in `σ` modulo the Hecke
relation: after substituting it, the whole content is the single unit
relation `q·q⁻¹ = 1`, which is what the `linear_combination` certificate
below records. (Previously stated over a field with `q ≠ 0` and discharged
by `field_simp`; the field was only clearing the `[2]_q` denominator that
the statement has already cleared by hand.)
-/

namespace QOU.HopfSymmetric

variable {R : Type*} [CommRing R]

/-- **Hopf-link symmetric/antisymmetric decomposition.**

    Given the 2-strand Hecke relation `σ² = (q − q⁻¹)·σ + 1`, the Hopf element
    `σ²` decomposes over the two block projectors `(σ + q⁻¹)` and `(q − σ)`
    with weights `q²` and `q⁻²` (the squared block eigenvalues), after clearing
    the `[2]_q = q + q⁻¹` denominator. Sorry-free. -/
-- Ref: [leitner2026] information-theory/hopf-link-symmetric-decomposition
theorem hopf_symmetric_decomposition (q : Rˣ) (σ : R)
    (hHecke : σ ^ 2 = ((q : R) - (↑q⁻¹ : R)) * σ + 1) :
    ((q : R) + (↑q⁻¹ : R)) * σ ^ 2
      = (q : R) ^ 2 * (σ + (↑q⁻¹ : R))
        + (↑q⁻¹ : R) ^ 2 * ((q : R) - σ) := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := q.mul_inv
  rw [hHecke]
  linear_combination (-((q : R) + (↑q⁻¹ : R))) * hq

/-- **`prop:hopf-link-symmetric-decomposition`, every item**, in any algebra over a commutative ring
that contains an element `σ` with `σ² = (q − q⁻¹) σ + 1`. The cleared form
`[2]_q σ² = q² (σ + q⁻¹) + q⁻² (q − σ)`; and wherever `[2]_q = q + q⁻¹` is invertible, the elements
`e₊ = (σ + q⁻¹)/[2]_q`, `e₋ = (q − σ)/[2]_q` are complementary orthogonal idempotents on which `σ` is
`q` and `−q⁻¹`, and `σ² = q² e₊ + q⁻² e₋`. -/
theorem hopf_symmetric_every_item {K A : Type*} [CommRing K] [Ring A] [Algebra K A] (q : Kˣ) (σ : A)
    (hσ : σ * σ = ((q : K) - (↑q⁻¹ : K)) • σ + 1) :
    ((q : K) + (↑q⁻¹ : K)) • (σ * σ) = (q : K) ^ 2 • (σ + (↑q⁻¹ : K) • (1 : A)) +
      (↑q⁻¹ : K) ^ 2 • ((q : K) • (1 : A) - σ) ∧
    ∀ c : K, c * ((q : K) + (↑q⁻¹ : K)) = 1 →
      let ep := c • (σ + (↑q⁻¹ : K) • (1 : A))
      let em := c • ((q : K) • (1 : A) - σ)
      (ep + em = 1 ∧ ep * ep = ep ∧ em * em = em ∧ ep * em = 0 ∧ em * ep = 0) ∧
      (σ * ep = (q : K) • ep ∧ σ * em = (-(↑q⁻¹ : K)) • em) ∧
      σ * σ = (q : K) ^ 2 • ep + (↑q⁻¹ : K) ^ 2 • em := by
  have hq : (q : K) * (↑q⁻¹ : K) = 1 := q.mul_inv
  generalize (↑q⁻¹ : K) = p at *
  generalize (q : K) = x at *
  have cl : (x + p) • (σ * σ) = x ^ 2 • (σ + p • (1 : A)) + p ^ 2 • (x • (1 : A) - σ) := by
    rw [hσ]
    simp only [smul_add, smul_sub, smul_smul]
    have e1 : (x + p) * (x - p) = x ^ 2 - p ^ 2 := by ring
    have e2 : x ^ 2 * p + p ^ 2 * x = x + p := by linear_combination (x + p) * hq
    rw [e1, ← e2, sub_smul, add_smul]
    abel
  have sp : σ * (σ + p • (1 : A)) = x • (σ + p • (1 : A)) := by
    rw [mul_add, hσ, mul_smul_comm, mul_one, smul_add, smul_smul, hq, one_smul, sub_smul]
    abel
  have sm : σ * (x • (1 : A) - σ) = (-p) • (x • (1 : A) - σ) := by
    rw [mul_sub, hσ, mul_smul_comm, mul_one, smul_sub, smul_smul, neg_mul, mul_comm p x, hq, sub_smul,
      neg_smul, neg_smul, one_smul]
    abel
  refine ⟨cl, fun c hc => ?_⟩
  intro ep em
  have h1 : ep + em = 1 := by
    show c • (σ + p • (1 : A)) + c • (x • (1 : A) - σ) = 1
    rw [← smul_add, show σ + p • (1 : A) + (x • (1 : A) - σ) = (x + p) • (1 : A) by
      rw [add_smul]; abel, smul_smul, hc, one_smul]
  have h2 : σ * ep = x • ep := by
    show σ * (c • _) = x • (c • _)
    rw [mul_smul_comm, sp, smul_comm]
  have h3 : σ * em = (-p) • em := by
    show σ * (c • _) = (-p) • (c • _)
    rw [mul_smul_comm, sm, smul_comm]
  have h4 : ep * em = 0 := by
    show (c • (σ + p • (1 : A))) * em = 0
    rw [smul_mul_assoc, add_mul, h3, smul_mul_assoc, one_mul, neg_smul, neg_add_cancel, smul_zero]
  have h5 : em * ep = 0 := by
    show (c • (x • (1 : A) - σ)) * ep = 0
    rw [smul_mul_assoc, sub_mul, h2, smul_mul_assoc, one_mul, sub_self, smul_zero]
  clear_value ep em
  refine ⟨⟨h1, ?_, ?_, h4, h5⟩, ⟨h2, h3⟩, ?_⟩
  · rw [← add_zero (ep * ep), ← h4, ← mul_add, h1, mul_one]
  · rw [← zero_add (em * em), ← h4, ← add_mul, h1, one_mul]
  · have h6 : σ * σ = σ * (σ * ep + σ * em) := by rw [← mul_add, h1, mul_one]
    rw [h6, h2, h3, mul_add, mul_smul_comm x σ ep, mul_smul_comm (-p) σ em, h2, h3, smul_smul,
      smul_smul, show -p * -p = p ^ 2 by ring, ← sq]

end QOU.HopfSymmetric
