import Mathlib.RingTheory.AlgebraicIndependent.Transcendental
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic

/-!
# Refutations found by the conjecture audit, chunk C (2026-11-28)

Each theorem is a counterexample to a conjecture as written, stated with
explicit data so that its human reading is the one given in its docstring.

* `not_algebraicIndependent_of_surjective`, `truncatedHabiro_not_algebraicIndependent`:
  `prop:truncated-invariants-not-independent` (algebraic independence
  modulo `(q;q)_{N+1}` over `ℚ[q^{±1}]` is false for every `N`: in a quotient
  of the coefficient ring every element is the image of a coefficient, so no
  family of elements is algebraically independent.
* `trefoil_phase_law_fails`, `trefoil_deltaCP_at_real_q`:
  `conj:complex-chirality-rotation` claims `E(T; |q|e^{iθ}) = E(T; |q|) e^{i n_c θ}`
  and `δ_CP = O(θ²)`.  With `def:crossing-energy` (each positive crossing
  contributes `q`, each negative one `-q⁻¹`) the trefoil word `σ³` has energy
  `3q`; at `q = 2i` that is `6i`, while the claimed law gives `6·e^{3iπ/2} = -6i`.
  At real `q = 2` (`θ = 0`) the mirror `σ⁻³` has energy `-3/2`, so the claimed
  discriminant `(|E| - |E^σ|)/(|E| + |E^σ|)` is `3/5`, not `0`.
* `unknot_braid_deltaCP`: `conj:cp-violation-spectral-form` says amphicheiral
  configurations have `δ_CP = 0`.  The unknot is amphicheiral and is the closure
  of `σ₁ ∈ B₂`; there `χ_(1²)(σ₁)/χ_(2)(σ₁) = (-q⁻¹)/q`, whose imaginary part at
  `q = 1 + i` (`|q| = √2 > 1`) is `1/2`.  The ratio is not a Markov invariant.
* `shellClosure_contradicts_table`: the `ShellClosureNFTermCount` field (term
  count constant between consecutive magic numbers) contradicts the block's own
  table `n(4) = 6`, `n(5) = 24` (`Z = 4, 5` are both non-magic).
-/

namespace QOU.Audit.ChunkC

/-! ## Algebraic independence in a quotient of the coefficient ring -/

/-- If `algebraMap R A` is surjective (and `R` is nontrivial), no nonempty family
    in `A` is algebraically independent over `R`. -/
theorem not_algebraicIndependent_of_surjective
    {R A ι : Type*} [CommRing R] [Nontrivial R] [CommRing A] [Algebra R A]
    (hs : Function.Surjective (algebraMap R A)) (x : ι → A) (i : ι) :
    ¬ AlgebraicIndependent R x := by
  intro hx
  obtain ⟨r, hr⟩ := hs (x i)
  exact hx.transcendental i (hr ▸ isAlgebraic_algebraMap r)

open LaurentPolynomial in
/-- The truncated cyclotomic Pochhammer `(q;q)_{N+1} = ∏_{k=1}^{N+1} (1 - q^k)`
    in `ℚ[q, q⁻¹]`. -/
noncomputable def qPochhammer (N : ℕ) : LaurentPolynomial ℚ :=
  ∏ k ∈ Finset.Icc 1 (N + 1), (1 - T (k : ℤ))

/-- **Truncated knot invariants are never algebraically independent**
    (`prop:truncated-invariants-not-independent`).
    For every `N` and every three elements `x` of `ℚ[q^{±1}] / ((q;q)_{N+1})`
    (in particular the truncated Habiro expansions of `J_{4₁}, J_{5₂}, J_{𝓑₃}`),
    `x` is not algebraically independent over `ℚ[q^{±1}]`. -/
theorem truncatedHabiro_not_algebraicIndependent (N : ℕ)
    (x : Fin 3 → LaurentPolynomial ℚ ⧸ Ideal.span {qPochhammer N}) :
    ¬ AlgebraicIndependent (LaurentPolynomial ℚ) x :=
  not_algebraicIndependent_of_surjective
    (by rw [Ideal.Quotient.algebraMap_eq]; exact Ideal.Quotient.mk_surjective) x 0

/-! ## Crossing energy of the trefoil word at complex `q` -/

open Complex

/-- Crossing energy (`def:crossing-energy`) of `σ^k`, `k` positive crossings. -/
def crossingEnergyPos (k : ℕ) (q : ℂ) : ℂ := k * q

/-- Crossing energy of `σ^{-k}`, `k` negative crossings. -/
noncomputable def crossingEnergyNeg (k : ℕ) (q : ℂ) : ℂ := k * (-q⁻¹)

/-- The phase law `E(σ³; |q|e^{iθ}) = E(σ³; |q|)·e^{3iθ}` fails at `|q| = 2`,
    `θ = π/2` (where `e^{3iθ} = I^3`). -/
theorem trefoil_phase_law_fails :
    crossingEnergyPos 3 (2 * I) ≠ crossingEnergyPos 3 2 * I ^ 3 := by
  simp only [crossingEnergyPos]
  intro h
  have := congrArg Complex.im h
  simp [pow_succ, Complex.mul_im, Complex.mul_re] at this
  norm_num at this

/-- At real `q = 2` (`θ = 0`) the claimed CP discriminant of the trefoil is `3/5`. -/
theorem trefoil_deltaCP_at_real_q :
    (‖crossingEnergyPos 3 2‖ - ‖crossingEnergyNeg 3 2‖) /
      (‖crossingEnergyPos 3 2‖ + ‖crossingEnergyNeg 3 2‖) = 3 / 5 := by
  have h1 : crossingEnergyPos 3 2 = ((6 : ℝ) : ℂ) := by
    simp [crossingEnergyPos]; norm_num
  have h2 : crossingEnergyNeg 3 2 = ((-3 / 2 : ℝ) : ℂ) := by
    simp [crossingEnergyNeg]; norm_num
  rw [h1, h2, Complex.norm_real, Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs]
  norm_num [abs_of_pos, abs_of_neg]

/-- Unknot as the closure of `σ₁ ∈ B₂`: alternating over symmetric character
    ratio `(-q⁻¹)/q` has imaginary part `1/2` at `q = 1 + i`. -/
theorem unknot_braid_deltaCP :
    ((-(1 + I)⁻¹) / (1 + I)).im = 1 / 2 := by
  have h : (1 + I) * (1 + I) = 2 * I := by
    ring_nf; simp
  have : (-(1 + I)⁻¹) / (1 + I) = -((1 + I) * (1 + I))⁻¹ := by
    rw [div_eq_mul_inv, mul_inv]; ring
  rw [this, h]
  simp [Complex.inv_im, Complex.normSq]

/-! ## Shell-closure term count against its own table -/

/-- The magic numbers `{2, 8, 20, 28, 50, 82, 126}`. -/
def magicNumbers : Finset ℕ := {2, 8, 20, 28, 50, 82, 126}

/-- No term-count function with `n(4) = 6` and `n(5) = 24` (the block's table)
    is constant between consecutive magic numbers. -/
theorem shellClosure_contradicts_table (n : ℕ → ℕ) (h4 : n 4 = 6) (h5 : n 5 = 24) :
    ¬ (∀ Z : ℕ, (Z + 1 ∉ magicNumbers ∧ Z ∉ magicNumbers) → n (Z + 1) = n Z) := by
  intro h
  have := h 4 ⟨by decide, by decide⟩
  rw [h4, h5] at this
  omega

end QOU.Audit.ChunkC
