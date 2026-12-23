import Mathlib.LinearAlgebra.Span.Basic
import QOU.StandardModel.Photon

/-!
# QOU.Photon: the volume of closures is not linear

The six words `1, s, t, st, ts, sts` span `H_3(q)`. A linear map that agrees with `Vol` vanishes on the first five, because
their closures are unlinks. The words `sts` and `s²t` are conjugate, so they have the same closure, and the quadratic
relation puts `s²t` into the span of `st` and `t`. So the map vanishes on `sts` too, and it is zero
(`eq_zero_of_conj_invariant`). The figure-eight braid has nonzero volume, so there is no such map.

**Photon.** The photon is `def:photon`, `QOU.Photon.photon`, `γ(φ) = 𝟙 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`.
`photon_mem_span_support` places it in the span of its four support words, and `linearVol_photon_eq_zero` shows that "the
volume of the photon by linearity" is zero for all colour weights, so it carries no information.

Not here: the figure-eight knot complement is hyperbolic [thurston1978].

Base ring: every commutative ring. Nothing archimedean is used.

LaTeX label: `lem:hyperbolic-volume-not-linear`

## References

- [thurston1978] https://library.slmath.org/books/gt3m/
-/

namespace QOU.Photon

/-- **A linear functional vanishing on a set vanishes on its span.**

    Applied with `M = H_n(q)`, `S` the positive permutation braids and
    `vol` any linear candidate for the hyperbolic volume, this shows the
    candidate is identically zero on `H_n(q)`; it therefore cannot equal
    `Vol` on a hyperbolic closure such as `4₁`. -/
-- Ref: [leitner2026] lem:hyperbolic-volume-not-linear
theorem linearVol_eq_zero_of_mem_span {R M : Type*} [CommRing R]
    [AddCommGroup M] [Module R M] (vol : M →ₗ[R] R) (S : Set M)
    (h : ∀ s ∈ S, vol s = 0) {x : M} (hx : x ∈ Submodule.span R S) :
    vol x = 0 :=
  LinearMap.mem_ker.mp
    ((Submodule.span_le (p := LinearMap.ker vol)).mpr
      (fun s hs => LinearMap.mem_ker.mpr (h s hs)) hx)

/-- **No linear volume.**  If `S` spans `M`, a linear functional that
    vanishes on `S` cannot take a nonzero value anywhere.  This is the
    contrapositive form used in the narrative: since the figure-eight
    element has nonzero volume, `Vol` is not linear on `H_3(q)`. -/
theorem no_linear_vol_of_span_top {R M : Type*} [CommRing R]
    [AddCommGroup M] [Module R M] (vol : M →ₗ[R] R) (S : Set M)
    (hS : Submodule.span R S = ⊤) (h : ∀ s ∈ S, vol s = 0) (x : M) :
    vol x = 0 :=
  linearVol_eq_zero_of_mem_span vol S h (hS ▸ Submodule.mem_top)

/-- **A linear map on the three-strand Hecke algebra that takes the same value on `sts` and `s²t`, and vanishes on the five
shorter words, is zero.** The quadratic relation is `s² = a s + b`, with any coefficients. -/
-- Ref: [leitner2026] lem:hyperbolic-volume-not-linear
theorem eq_zero_of_conj_invariant {R A M : Type*} [CommRing R] [Ring A] [Algebra R A] [AddCommGroup M] [Module R M]
    (f : A →ₗ[R] M) (s t : A) (a b : R) (hs : s * s = a • s + b • 1)
    (hspan : Submodule.span R ({1, s, t, s * t, t * s, s * t * s} : Set A) = ⊤)
    (h : ∀ x ∈ ({1, s, t, s * t, t * s} : Set A), f x = 0) (hconj : f (s * t * s) = f (s * s * t)) : f = 0 := by
  refine LinearMap.ext_on hspan fun x hx => ?_
  have h1 : f (s * t * s) = 0 := by
    rw [hconj, hs, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, map_add, map_smul, map_smul, h (s * t) (by simp),
      h t (by simp), smul_zero, smul_zero, add_zero]
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
  · exact h _ (by simp)
  · exact h _ (by simp)
  · exact h _ (by simp)
  · exact h _ (by simp)
  · exact h _ (by simp)
  · exact h1

open QOU.Photon in
/-- The photon lies in the `R`-span of its four support words
    `𝟙, σ₀, σ₁, σ₀σ₁⁻¹`. -/
theorem photon_mem_span_support {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (σ₀ : A) (σ₁ : Aˣ) (c : Colour R) :
    photon σ₀ σ₁ c ∈ Submodule.span R ({1, σ₀, (σ₁ : A), vertex σ₀ σ₁} : Set A) := by
  unfold photon
  refine Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _ ?_ ?_) ?_) ?_
  · exact Submodule.subset_span (by simp)
  · exact Submodule.smul_mem _ _ (Submodule.subset_span (by simp))
  · exact Submodule.smul_mem _ _ (Submodule.subset_span (by simp))
  · exact Submodule.smul_mem _ _ (Submodule.subset_span (by simp))

open QOU.Photon in
/-- A linear functional vanishing on the four support words vanishes on every
    photon: a "volume of the photon by linearity" would be zero whatever the
    colour weights, so it carries no information (cf. `no_linear_vol_of_span_top`). -/
-- Ref: [leitner2026] lem:hyperbolic-volume-not-linear; def:photon
theorem linearVol_photon_eq_zero {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (vol : A →ₗ[R] R) (σ₀ : A) (σ₁ : Aˣ)
    (h : ∀ s ∈ ({1, σ₀, (σ₁ : A), vertex σ₀ σ₁} : Set A), vol s = 0) (c : Colour R) :
    vol (photon σ₀ σ₁ c) = 0 :=
  linearVol_eq_zero_of_mem_span vol _ h (photon_mem_span_support σ₀ σ₁ c)

end QOU.Photon
