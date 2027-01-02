/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringJacobianLattice
import MathlibExt.BringJacobianProduct
import QOU.Transcendental.BringsSurface.BringForms.NormalizedForms

/-!
# The period lattice from its real functionals

A vector `v` of `ℂ⁴` is in the lattice `ℤ⁴ + τ P ℤ⁴` when the eight real linear functionals that are
the coordinates of the lattice have integral values at `v`.

Archimedean step: T1 `mem_jacLattice_of_functionals`
-/

set_option autoImplicit false

open Finset

open BringPolarizationForm BringJacobianIsogeny BringJacobianProduct

namespace RiemannSurfaceField

/-- The numbers with an integral real part. -/
def reInt : AddSubgroup ℂ where
  carrier := {z | ∃ n : ℤ, z.re = n}
  zero_mem' := ⟨0, by simp⟩
  add_mem' := by
    rintro _ _ ⟨m, h⟩ ⟨n, h'⟩
    exact ⟨m + n, by rw [Complex.add_re, h, h']; push_cast; ring⟩
  neg_mem' := by
    rintro _ ⟨m, h⟩
    exact ⟨-m, by rw [Complex.neg_re, h]; push_cast; ring⟩

theorem mem_jacLattice_of_functionals {τ : ℂ} (hτ : 0 < τ.im) {v : Fin 4 → ℂ}
    (h : ∀ b : Fin 4 → ℂ, (∀ k, b k ∈ reInt) →
      (∀ k, ∑ c, b c * (τ * (polEnd (Pi.single c 1) : Fin 4 → ℂ) k) ∈ reInt) →
      ∑ c, b c * v c ∈ reInt) : v ∈ jacLattice (k := 3) τ bringSigns := by
  have hT := hτ.ne'
  -- the coordinates along `ℤ⁴`
  set s : ℂ := ⟨1, τ.re / τ.im⟩ with hs
  have r1 : (s * τ).re = 0 := by
    rw [hs, Complex.mul_re]; field_simp; ring
  have hm : ∀ k, ∃ m : ℤ, (s * v k).re = m := fun k => by
    have h1 := h (Pi.single k s) (fun j => ?_) fun j => ?_
    · have h2 : s * v k ∈ reInt := by simpa [Pi.single_apply] using h1
      exact h2
    · by_cases e : j = k
      · subst e; exact ⟨1, by simp [hs]⟩
      · exact ⟨0, by simp [e]⟩
    · refine ⟨0, ?_⟩
      rw [sum_eq_single k (fun c _ hc => by rw [Pi.single_eq_of_ne hc, zero_mul]) (by simp),
        Pi.single_eq_same, polEnd_single_int, ← mul_assoc, ← Complex.ofReal_intCast,
            Complex.re_mul_ofReal, r1,
        zero_mul, Int.cast_zero]
  -- the coordinates along `τ P ℤ⁴`
  set w : ℂ := ⟨0, -(1 / τ.im)⟩ with hw
  have r2 : (w * τ).re = 1 := by
    rw [hw, Complex.mul_re]; field_simp; ring
  have hn : ∀ k, ∃ n : ℤ, (∑ c, ((if k = c then 1 else 0) + bringSigns k * bringSigns c : ℤ) *
      (v c).im) / (5 * τ.im) = n := fun k => by
    have h1 := h (fun c =>
        w * ((((if k = c then 1 else 0) + bringSigns k * bringSigns c : ℤ) / 5 : ℝ) : ℂ))
      (fun j => ⟨0, by rw [Complex.re_mul_ofReal, hw]; simp⟩) fun j => ?_
    · obtain ⟨n, e⟩ := h1
      refine ⟨n, ?_⟩
      rw [← e, Complex.re_sum, sum_div]
      refine sum_congr rfl fun c _ => ?_
      rw [mul_right_comm, Complex.re_mul_ofReal, hw, Complex.mul_re]
      field_simp
      ring
    · refine ⟨if k = j then 1 else 0, ?_⟩
      have e : ∑ c, w * ((((if k = c then 1 else 0) + bringSigns k * bringSigns c : ℤ) / 5 : ℝ) :
          ℂ) *
          (τ * (polEnd (Pi.single c 1) : Fin 4 → ℂ) j) =
          w * τ * (((if k = j then 1 else 0 : ℤ) : ℝ) : ℂ) := by
        simp only [polEnd_single_int, Fin.sum_univ_four]
        fin_cases k <;> fin_cases j <;> simp [bringSigns] <;> ring
      rw [e, Complex.re_mul_ofReal, r2, one_mul]
  choose m hm using hm
  choose n hn using hn
  refine ⟨m, n, fun i => ?_⟩
  have e1 : ((pol (k := 3) bringSigns n i : ℤ) : ℝ) = (v i).im / τ.im := by
    rw [pol_apply]
    push_cast
    simp only [← hn, Fin.sum_univ_four]
    fin_cases i <;> simp [bringSigns] <;> field_simp <;> ring
  have e2 : (m i : ℝ) = (v i).re - (v i).im / τ.im * τ.re := by
    rw [← hm, hs, Complex.mul_re]; field_simp
  rw [← Complex.ofReal_intCast, ← Complex.ofReal_intCast, e1, e2]
  refine Complex.ext ?_ ?_
  · rw [Complex.add_re, Complex.re_ofReal_mul, Complex.ofReal_re]; ring
  · rw [Complex.add_im, Complex.im_ofReal_mul, Complex.ofReal_im]; field_simp; ring

end RiemannSurfaceField
