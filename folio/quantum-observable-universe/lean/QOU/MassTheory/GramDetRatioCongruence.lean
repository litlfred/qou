/-
# A Gram determinant RATIO is congruence-invariant

`prop:em-coupling-chern-simons` predicts `1/α_EM` using

    κ = det G_CS^cl / det G_CS^q

and lists **two** ambiguities as reasons the value is not pinned down:

> "The Gram matrix is dimensionally ambiguous. The choice of basis for the
>  rank-2 sublattice and the explicit form of `s_i, ℓ, c_i` in the
>  q-deformed setting are not fixed."

The first of those is not an ambiguity.  A Gram matrix transforms by
congruence, `G ↦ Bᵀ * G * B`, and `det` picks up `(det B)^2` — the *same*
factor on the classical and the q-deformed side — so it cancels in the
ratio.  `κ` is therefore independent of the basis, for **any** invertible
`B`: unimodular, non-unimodular (a finite-index sublattice), or with
irrational entries.

Two things this does and does not say:

* It applies when **one** basis is chosen and both forms are expressed in
  it.  Choosing genuinely different bases for the two sides is not a
  change of basis for the pairing; it is a different pair of matrices, and
  nothing here constrains it.
* It says nothing about whether `κ ≈ 1.7216` is the *right* value.  It
  removes one named source of freedom, leaving the other — the q-reading
  of `s_i, ℓ, c_i` — as the whole of the block's stated ambiguity.  That
  remaining family is finite and is enumerated in
  `computations/alpha/alpha_em_kappa_qdeformation_family_probe.py`.

This is the determinant analogue of `gauge_ratio_invariant` in
`QOU/Archimedean/GaugeGroupThreeScale.lean`, which states the same
degree-0 principle for a ratio of Schur scalars.  That file's warning
carries over verbatim: a gauge law constrains *conventions*; it does not
supply a value.

Base ring: generic `[CommRing R]` on a free finite `R`-module `V` (`Module.End R V`,
AGENTS.md §7c). Both the congruence scaling and the ratio invariance (with unit
determinants `Rˣ`) hold over any commutative ring with zero archimedean input.

-- Ref: [serre1977] https://doi.org/10.1007/978-1-4684-9458-7
-/
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Tactic.Ring

namespace QOU.Archimedean

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]
  [Module.Free R V] [Module.Finite R V]

omit [Module.Free R V] [Module.Finite R V] in
/-- Congruence scales an endomorphism determinant by `(det B)^2`.

Over any commutative ring, if `Bt` has the same determinant as `B` (e.g. its adjoint
with respect to a self-dual basis): `det (Bt * G * B) = (det B)^2 * det G`. -/
theorem det_congr_eq (B Bt G : Module.End R V)
    (hBt : LinearMap.det Bt = LinearMap.det B) :
    LinearMap.det (Bt * G * B) = LinearMap.det B ^ 2 * LinearMap.det G := by
  rw [map_mul, map_mul, hBt]
  ring

/-- Unit determinant `(det B)^2 * det Gq` of a congruent operator `Bt * Gq * B`. -/
def congrDetUnit (dB dGq : Rˣ) : Rˣ := dB ^ 2 * dGq

omit [Module.Free R V] [Module.Finite R V] in
theorem congrDetUnit_val (B Bt Gq : Module.End R V)
    (hBt : LinearMap.det Bt = LinearMap.det B)
    (dB dGq : Rˣ) (hdB : (dB : R) = LinearMap.det B)
    (hdGq : (dGq : R) = LinearMap.det Gq) :
    ((congrDetUnit dB dGq : Rˣ) : R) = LinearMap.det (Bt * Gq * B) := by
  unfold congrDetUnit
  rw [Units.val_mul, Units.val_pow_eq_pow_val, hdB, hdGq, det_congr_eq B Bt Gq hBt]

omit [Module.Free R V] [Module.Finite R V] in
/-- **The ratio of two Gram determinants is congruence-invariant.**

If both operators are transported by the *same* `(B, Bt)` with unit `det B`, the
`(det B)^2` factor cancels over `[CommRing R]` and the ratio is unchanged. -/
theorem gramDetRatio_congr_invariant (B Bt Gcl : Module.End R V)
    (hBt : LinearMap.det Bt = LinearMap.det B)
    (dB dGq : Rˣ) (hdB : (dB : R) = LinearMap.det B) :
    LinearMap.det (Bt * Gcl * B) * (↑(congrDetUnit dB dGq)⁻¹ : R) =
      LinearMap.det Gcl * (↑dGq⁻¹ : R) := by
  rw [det_congr_eq B Bt Gcl hBt, ← hdB]
  unfold congrDetUnit
  rw [mul_inv_rev, Units.val_mul]
  calc ((dB : R) ^ 2 * LinearMap.det Gcl) * ((↑dGq⁻¹ : R) * (↑((dB ^ 2 : Rˣ)⁻¹) : R))
      = (((dB ^ 2 : Rˣ) : R) * (↑((dB ^ 2 : Rˣ)⁻¹) : R)) *
          (LinearMap.det Gcl * (↑dGq⁻¹ : R)) := by
        rw [Units.val_pow_eq_pow_val]
        ring
    _ = LinearMap.det Gcl * (↑dGq⁻¹ : R) := by
        rw [Units.mul_inv, one_mul]

omit [Module.Free R V] [Module.Finite R V] in
/-- The ratio is the *same* for any two admissible basis transports `(B, Bt)` and
`(B', B't)`: it is a function of the pair `(Gcl, Gq)` alone. -/
theorem gramDetRatio_indep_of_basis (B Bt B' B't Gcl : Module.End R V)
    (hBt : LinearMap.det Bt = LinearMap.det B)
    (hB't : LinearMap.det B't = LinearMap.det B')
    (dB dB' dGq : Rˣ)
    (hdB : (dB : R) = LinearMap.det B)
    (hdB' : (dB' : R) = LinearMap.det B') :
    LinearMap.det (Bt * Gcl * B) * (↑(congrDetUnit dB dGq)⁻¹ : R) =
      LinearMap.det (B't * Gcl * B') * (↑(congrDetUnit dB' dGq)⁻¹ : R) := by
  rw [gramDetRatio_congr_invariant B Bt Gcl hBt dB dGq hdB,
    gramDetRatio_congr_invariant B' B't Gcl hB't dB' dGq hdB']

end QOU.Archimedean
