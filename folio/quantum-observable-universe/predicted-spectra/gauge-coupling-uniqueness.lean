import QOU.MassTheory.EmSpectralCompleteness

/-!
# QOU.Archimedean.gauge_coupling_uniqueness

Up to the global normalisation `lam ∈ R`, there is exactly one
non-trivial scalar coupling `A ⊗ A → 𝟙` on the two-strand sector
of `C`.

LaTeX label: `cor:gauge-coupling-uniqueness`

## Repair note (2026-08-22, bean `qou-lsib`)

This file did not compile, and the triage sweep counted it as a
one-error file. It took **three** sequential repairs to reach the real
defect, because Lean halts at the first parse error and never reports
what is behind it:

1. an unterminated docstring at line 20 swallowed the declaration
   (`unterminated comment`);
2. behind it, `∃ λ : S.R` — `λ` is reserved in Lean 4 and cannot be a
   binder name (the corpus spells this `lam`, `l` or `c`);
3. behind *that*, `GaugeCouplingUniquenessData` was **undefined**. It
   appears nowhere in the corpus — not in this file, not in the imported
   `EmSpectralCompleteness`, not anywhere under `content/`. With
   `autoImplicit` on it was silently auto-bound as a metavariable.

**And the shape it was reaching for was a self-assuming projection.** The
declaration read `d.exists_lambda` — the "corollary" was to be the
projection of a field of its own hypothesis structure, which under
§3b-cond item 5 derives nothing. Restoring the missing structure with an
`exists_lambda` field would have made the file compile while proving
nothing, so it is not what is done below.

## What is proved

The `.md` states: *any `R`-linear, braid-invariant, scalar coupling
`A ⊗ A → 𝟙` is a multiple of `tr_τ(e₋)·e₋`*. The linear-algebra content
of that is one-dimensionality of `Hom_R(R, R)`: an `R`-linear map out of
the free rank-one module is determined by its value at `1`, so any two
of them are proportional as soon as the reference map is a unit at `1`.

That is what `gauge_coupling_uniqueness` derives below — from linearity
and the unit hypothesis, not from a field asserting the conclusion. The
identification of the two-strand coupling space with `Hom_R(R, R)` (via
the `e₋` idempotent of `em_spectral_completeness`) is the categorical
step and is **not** formalised here; it remains the block's open content.
-/

set_option autoImplicit false

namespace QOU.Archimedean

/-- Data for the uniqueness statement: two scalar couplings on the
    two-strand sector, presented as maps of the base ring, together with
    the hypotheses the `.md` states — `R`-linearity of each, and
    non-degeneracy of the reference coupling `psi`.

    Every field is a **hypothesis**. None of them is the conclusion. -/
structure GaugeCouplingUniquenessData (S : SpectralRing) where
  /-- The coupling under consideration. -/
  phi : S.R → S.R
  /-- The reference coupling `tr_τ(e₋)·e₋`. -/
  psi : S.R → S.R
  /-- `phi` is `R`-linear: multiplicative against ring scalars. -/
  phi_linear : ∀ r : S.R, phi r = r * phi 1
  /-- `psi` is `R`-linear. -/
  psi_linear : ∀ r : S.R, psi r = r * psi 1
  /-- The reference coupling is non-degenerate — `psi 1` is a unit.
      This is what makes `psi` a basis of the coupling space rather than
      merely an element of it. -/
  psi_one_unit : IsUnit (psi 1)

/-- **Corollary (gauge coupling uniqueness)** — a genuine corollary of
    `em_spectral_completeness` at the categorical level, and, at the
    level formalised here, of one-dimensionality of `Hom_R(R, R)`.

    Any `R`-linear scalar coupling is a global-normalisation multiple of
    the non-degenerate reference coupling. The witness is
    `lam = phi 1 · (psi 1)⁻¹`, derived from the hypotheses. -/
theorem gauge_coupling_uniqueness (S : SpectralRing)
    (d : GaugeCouplingUniquenessData S) :
    ∃ lam : S.R, ∀ r : S.R, d.phi r = lam * d.psi r := by
  obtain ⟨u, hu⟩ := d.psi_one_unit
  refine ⟨d.phi 1 * (↑u⁻¹ : S.R), fun r => ?_⟩
  rw [d.phi_linear r, d.psi_linear r]
  have hone : (↑u⁻¹ : S.R) * d.psi 1 = 1 := by
    rw [← hu]; exact u.inv_mul
  calc r * d.phi 1
      = d.phi 1 * ((↑u⁻¹ : S.R) * d.psi 1) * r := by rw [hone]; ring
    _ = d.phi 1 * (↑u⁻¹ : S.R) * (r * d.psi 1) := by ring

end QOU.Archimedean

namespace QOU.Archimedean

/-! ### The two-strand coupling space

By `thm:em-spectral-completeness` the two-strand algebra `E` is free of rank two over `R`
on the central idempotents `e₊, e₋`; write `x = x₊ e₊ + x₋ e₋` as the pair `(x₊, x₋)`.
A scalar coupling is an `R`-linear map `φ : E → R`. The reference coupling is
`ψ(x) = tr_τ(e₋) · x₋`, i.e. `tr_τ(e₋) · e₋` read as a functional. -/

/-- **Corollary (gauge coupling uniqueness), on the coupling space.** If `φ : R × R →ₗ R`
vanishes on the symmetric summand (`φ(e₊) = 0`) and `t = tr_τ(e₋)` is a unit, then
`φ = λ · ψ` with `ψ(x) = t · x₋` and `λ = φ(e₋) · t⁻¹`; and `λ` is the only such scalar. -/
theorem gauge_coupling_uniqueness_two_strand {R : Type*} [CommRing R]
    (φ : (R × R) →ₗ[R] R) (hsym : φ (1, 0) = 0) (t : Rˣ) :
    (∀ x : R × R, φ x = (φ (0, 1) * ↑t⁻¹) * ((t : R) * x.2)) ∧
    ∀ lam : R, (∀ x : R × R, φ x = lam * ((t : R) * x.2)) → lam = φ (0, 1) * ↑t⁻¹ := by
  have hx : ∀ x : R × R, φ x = x.2 * φ (0, 1) := by
    intro x
    have hdec : x = x.1 • ((1 : R), (0 : R)) + x.2 • ((0 : R), (1 : R)) := by
      ext <;> simp
    rw [hdec, map_add, map_smul, map_smul, hsym, smul_zero, zero_add, smul_eq_mul]
    simp
  have htt : (↑t⁻¹ : R) * (t : R) = 1 := t.inv_mul
  refine ⟨fun x => ?_, fun lam h => ?_⟩
  · rw [hx x]
    calc x.2 * φ (0, 1) = φ (0, 1) * ((↑t⁻¹ : R) * (t : R)) * x.2 := by rw [htt]; ring
      _ = _ := by ring
  · have h1 := h (0, 1)
    simp only [mul_one] at h1
    calc lam = lam * ((t : R) * ↑t⁻¹) := by rw [t.mul_inv, mul_one]
      _ = φ (0, 1) * ↑t⁻¹ := by rw [h1]; ring

end QOU.Archimedean
