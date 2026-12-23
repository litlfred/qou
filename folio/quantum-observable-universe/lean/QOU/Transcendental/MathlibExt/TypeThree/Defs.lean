import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Exponential
import QOU.Transcendental.MathlibExt.BostConnes.Strip
import QOU.Transcendental.MathlibExt.TypeThree.Transport

/-!
# The modular flow, its Connes spectrum, and type III₁

Let `M` be a von Neumann algebra on a Hilbert space and `ω` a cyclic and separating vector.

* `IsModularFlow M ω α`: the one-parameter group `α` of `*`-endomorphisms of `M` (so of automorphisms, `α_{-t}` being
  the inverse of `α_t`) is weakly continuous, preserves the functional `x ↦ ⟨ω, x ω⟩`, and satisfies the KMS condition
  of Takesaki: for `x`, `y` in `M` there is a bounded continuous function on the strip `0 ≤ Im z ≤ 1`, holomorphic
  inside, with the values `⟨ω, α_t(x) y ω⟩` at `t` and `⟨ω, y α_t(x) ω⟩` at `t + i`.
* `spectrumOn α S`: the Arveson spectrum of `α` on a set `S`. It is the set of the `s` with `∫ f(t) e^{ist} dt = 0` for
  all integrable `f` with `∫ f(t) α_t(x) dt = 0` for every `x` in `S` (weak integral).
* `connesSpectrum α`: the intersection of the spectra on the corners `e M e`, where `e` runs through the nonzero
  projections with `α_t(e) = e` for all `t`.
* `IsTypeThreeOne M ω`: `M` is a factor, `ω` is nonzero, cyclic and separating, there is a modular flow, and every
  modular flow has the Connes spectrum `ℝ`. This is Connes' definition of type `III₁`, with the invariant `Γ` taken at
  the state of `ω`. (There is only one modular flow, by a theorem of Takesaki, and the Connes spectrum does not depend
  on the state, by a theorem of Connes. Neither fact is used.)

An eigenvector of the flow puts its frequency in the spectrum (`mem_spectrumOn`), and the spectrum is closed
(`mem_spectrumOn_of_approx`).

## References
- [connes1973] A. Connes, Une classification des facteurs de type III, Ann. Sci. ENS 6 (1973) 133–252
-/

set_option autoImplicit false

namespace TypeThree

open Complex Filter Topology MeasureTheory
open scoped InnerProductSpace
open BostConnes (Joins)

variable {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]

/-- The operators of a von Neumann algebra, as a type. -/
abbrev Alg (M : VonNeumannAlgebra K) : Type _ := M.toStarSubalgebra

variable {M : VonNeumannAlgebra K} {ω : K} {α : ℝ → Alg M →⋆ₐ[ℂ] Alg M}

/-- `α` is the modular flow of the functional `x ↦ ⟨ω, x ω⟩` on `M`. -/
structure IsModularFlow (M : VonNeumannAlgebra K) (ω : K) (α : ℝ → Alg M →⋆ₐ[ℂ] Alg M) : Prop where
  zero : ∀ x, α 0 x = x
  add : ∀ s t x, α (s + t) x = α s (α t x)
  cont : ∀ (x : Alg M) (u v : K), Continuous fun t => ⟪u, (α t x : K →L[ℂ] K) v⟫_ℂ
  inv : ∀ t (x : Alg M), ⟪ω, (α t x : K →L[ℂ] K) ω⟫_ℂ = ⟪ω, (x : K →L[ℂ] K) ω⟫_ℂ
  kms : ∀ x y : Alg M, ∃ F, Joins 1 (fun t => ⟪ω, ((α t x * y : Alg M) : K →L[ℂ] K) ω⟫_ℂ)
    (fun t => ⟪ω, ((y * α t x : Alg M) : K →L[ℂ] K) ω⟫_ℂ) F

/-- The Arveson spectrum of the flow `α` on the set `S`. -/
def spectrumOn (α : ℝ → Alg M →⋆ₐ[ℂ] Alg M) (S : Set (Alg M)) : Set ℝ :=
  {s | ∀ f : ℝ → ℂ, Integrable f → (∀ x ∈ S, ∀ u v : K, ∫ t, f t * ⟪u, (α t x : K →L[ℂ] K) v⟫_ℂ = 0) →
    ∫ t, f t * cexp ((s * t : ℝ) * I) = 0}

/-- The nonzero projections that the flow fixes. -/
structure IsFixedProj (α : ℝ → Alg M →⋆ₐ[ℂ] Alg M) (e : Alg M) : Prop where
  sa : star e = e
  idem : e * e = e
  ne : e ≠ 0
  fix : ∀ t, α t e = e

/-- The Connes spectrum of the flow. -/
def connesSpectrum (α : ℝ → Alg M →⋆ₐ[ℂ] Alg M) : Set ℝ :=
  {s | ∀ e, IsFixedProj α e → s ∈ spectrumOn α {x | e * x * e = x}}

/-- `M` is a factor of type `III₁`, by its state `x ↦ ⟨ω, x ω⟩`. -/
structure IsTypeThreeOne (M : VonNeumannAlgebra K) (ω : K) : Prop where
  ne : ω ≠ 0
  factor : ∀ z ∈ M, z ∈ M.commutant → ∃ c : ℂ, z = c • 1
  cyclic : Dense {v | ∃ x ∈ M, x ω = v}
  separating : ∀ x ∈ M, x ω = 0 → x = 0
  exists_modular : ∃ α, IsModularFlow M ω α
  spectrum : ∀ α, IsModularFlow M ω α → connesSpectrum α = Set.univ

/-- The frequency of an eigenvector is in the spectrum. -/
theorem mem_spectrumOn {S : Set (Alg M)} {x : Alg M} (hx : x ∈ S) (h0 : x ≠ 0) {s : ℝ}
    (h : ∀ t : ℝ, α t x = cexp ((s * t : ℝ) * I) • x) : s ∈ spectrumOn α S := fun f _ hf => by
  have h1 : ∃ v, (x : K →L[ℂ] K) v ≠ 0 := by
    by_contra h2
    push_neg at h2
    exact h0 (Subtype.ext (ContinuousLinearMap.ext h2))
  obtain ⟨v, hv⟩ := h1
  have h3 := hf x hx ((x : K →L[ℂ] K) v) v
  have h4 : ∀ t : ℝ, f t * ⟪(x : K →L[ℂ] K) v, (α t x : K →L[ℂ] K) v⟫_ℂ =
      f t * cexp ((s * t : ℝ) * I) * ⟪(x : K →L[ℂ] K) v, (x : K →L[ℂ] K) v⟫_ℂ := fun t => by
    have h5 : (α t x : K →L[ℂ] K) v = cexp ((s * t : ℝ) * I) • (x : K →L[ℂ] K) v := by rw [h t]; rfl
    rw [h5, inner_smul_right, mul_assoc]
  simp only [h4] at h3
  rw [integral_mul_const] at h3
  exact (mul_eq_zero.1 h3).resolve_right (inner_self_ne_zero.2 hv)

/-- The spectrum is closed. -/
theorem mem_spectrumOn_of_approx {S : Set (Alg M)} {s : ℝ}
    (h : ∀ ε > 0, ∃ s' ∈ spectrumOn α S, |s' - s| < ε) : s ∈ spectrumOn α S := fun f hf hS => by
  have h1 : Continuous fun r : ℝ => ∫ t, f t * cexp ((r * t : ℝ) * I) := by
    refine continuous_of_dominated (bound := fun t => ‖f t‖) (fun r => ?_) (fun r => ?_) hf.norm ?_
    · exact hf.1.mul (by fun_prop : Continuous fun t : ℝ => cexp ((r * t : ℝ) * I)).aestronglyMeasurable
    · exact Eventually.of_forall fun t => by rw [norm_mul, norm_exp_ofReal_mul_I, mul_one]
    · exact Eventually.of_forall fun t => by fun_prop
  have h2 : IsClosed {r : ℝ | ∫ t, f t * cexp ((r * t : ℝ) * I) = 0} := isClosed_eq h1 continuous_const
  have h3 : s ∈ closure {r : ℝ | ∫ t, f t * cexp ((r * t : ℝ) * I) = 0} := Metric.mem_closure_iff.2 fun ε hε => by
    obtain ⟨s', hs', h4⟩ := h ε hε
    exact ⟨s', hs' f hf hS, by rw [dist_comm]; exact h4⟩
  rw [h2.closure_eq] at h3
  exact h3

end TypeThree
