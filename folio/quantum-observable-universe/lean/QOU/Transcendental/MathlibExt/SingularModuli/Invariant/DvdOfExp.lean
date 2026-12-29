import QOU.Transcendental.MathlibExt.SingularModuli.Invariant.TendstoPar

/-!
# Invariant functions are polynomials in `j`: `dvd_of_exp`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `dvd_of_exp`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology ModularForm ModularGroup CongruenceSubgroup Polynomial
open scoped Real MatrixGroups Manifold

namespace MathlibExt.SingularModuli

noncomputable section

variable {f g : ℂ → ℂ}

theorem dvd_of_exp {n N : ℕ} (hn : 0 < n) (h : cexp (π * I / n) ^ N = 1) : 2 * n ∣ N := by
  have hn' : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [← Complex.exp_nat_mul, Complex.exp_eq_one_iff] at h
  obtain ⟨m, hm⟩ := h
  have hp : (π * I : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
  have e : (N : ℂ) = (2 * n : ℤ) * m := by
    have h1 : (π * I : ℂ) * (N / n - 2 * m) = 0 := by linear_combination hm
    have h2 := (mul_eq_zero.1 h1).resolve_left hp
    push_cast
    field_simp at h2
    linear_combination h2
  have e' : (N : ℤ) = (2 * n : ℤ) * m := by exact_mod_cast e
  exact_mod_cast (Dvd.intro m e'.symm : ((2 * n : ℤ)) ∣ N)

end

end MathlibExt.SingularModuli
