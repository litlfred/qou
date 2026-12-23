import QOU.Observations.CoulombContact

/-!
# QOU.Observations.CoulombFineStructure — the fine-structure terms on the hydrogen states

The first-order fine-structure shift is the average of three terms on the Coulomb state: the
quartic kinetic term, the spin–orbit term and the contact (Darwin) term. In units `m = c = 1`, with
`b` the coupling, `−p²/2` the level and `N = n + ℓ + 1`, eight times the shift is

  `−(4b²⟨1/r²⟩ − 4p²b⟨1/r⟩ + p⁴⟨1⟩) + 2 b s ⟨1/r³⟩ + b P(0)²`   (`shift8`),

where `s = 2 L·S` is `ℓ` for `j = ℓ + ½` and `−(ℓ + 1)` for `j = ℓ − ½`, and the last term is present
only for `ℓ = 0`. The kinetic term is `−½⟨(b/r − p²/2)²⟩`, from the radial equation. Proved:

* `shift_upper` (`j + ½ = ℓ + 1`), `shift_lower` (`j + ½ = ℓ`), `shift_S` (`ℓ = 0`, `j + ½ = 1`):
  in all three cases `(j + ½) · shift8 = (3 (j + ½) − 4N) p⁴ ⟨1⟩`;
* `degenerate`: so the levels `(ℓ, j = ℓ + ½)` and `(ℓ + 1, j = ℓ + ½)` with one `N` shift equally.

The shift depends on `N` and `j` alone, as in the exact Dirac levels
(`DiracCoulombStates.dirac_level`). The averages are over a commutative ring, by integration by
parts (`CoulombRadialIntegral`, `CoulombContact`). The three operators are the input: they come from
the reduction of the Dirac operator. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombRadialLadder

open Polynomial Finset

variable {R : Type*} [CommRing R]

/-- Eight times the first-order shift, from the averages `A₀ = ⟨1⟩`, `A₁ = ⟨1/r⟩`, `A₂ = ⟨1/r²⟩`,
`A₃ = ⟨1/r³⟩`, the spin–orbit number `s` and the density term `D = P(0)²`. -/
def shift8 (b p s A₀ A₁ A₂ A₃ D : R) : R :=
  -(4 * b ^ 2 * A₂ - 4 * p ^ 2 * b * A₁ + p ^ 4 * A₀) + 2 * b * s * A₃ + b * D

/-- A radial integral of weight `a` read on `X · Q` has weight `a + 1`. -/
theorem IsRadialIntegral.comp_X {a c : R} {K : R[X] →+ R} (hK : IsRadialIntegral a c K) :
    IsRadialIntegral (a + 1) c (K.comp (AddMonoidHom.mulLeft X)) := by
  refine ⟨fun s Q => ?_, fun Q => ?_⟩
  · rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft, ← hK.map_C_mul]
    congr 1; ring
  have e : X * (X * derivative Q + (C (a + 1 + 1) - C c * X) * Q)
      = X * derivative (X * Q) + (C (a + 1) - C c * X) * (X * Q) := by
    simp only [derivative_mul, derivative_X, C_add, C_1]; ring
  rw [AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft, e, hK.rule]

section Orbital

variable {p : R} (n ℓ : ℕ) {K : R[X] →+ R}

/-- The averages of `lag (ℓ + 1) p n`, from one functional `K` of weight `2ν − 3`. -/
theorem averages (hp : 2 * p ∈ nonZeroDivisors R)
    (hK : IsRadialIntegral (2 * ((ℓ : R) + 1) - 3) (2 * p) K) :
    (p * (n + (ℓ + 1)) * K (X * (X * lag ((ℓ : R) + 1) p n ^ 2))
        = p ^ 2 * K (X * (X ^ 2 * lag ((ℓ : R) + 1) p n ^ 2)))
    ∧ ((2 * ((ℓ : R) + 1) - 1) * (n + (ℓ + 1)) * K (X * lag ((ℓ : R) + 1) p n ^ 2)
        = 2 * p ^ 2 * K (X * (X ^ 2 * lag ((ℓ : R) + 1) p n ^ 2)))
    ∧ (2 * (((ℓ : R) + 1) * ℓ * K (lag ((ℓ : R) + 1) p n ^ 2))
        = 2 * (p * (n + (ℓ + 1)) * K (X * lag ((ℓ : R) + 1) p n ^ 2))) := by
  have hJ : IsRadialIntegral (2 * ((ℓ : R) + 1) - 2) (2 * p) (K.comp (AddMonoidHom.mulLeft X)) := by
    convert hK.comp_X using 1; ring
  have hv := virial (radialCoulomb_lag ((ℓ : R) + 1) p n) hJ
  have hs := inverse_square_value n hp hJ
  have hc := inverse_cube (radialCoulomb_lag ((ℓ : R) + 1) p n) hK
  simp only [AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft] at hv hs
  refine ⟨?_, hs, by linear_combination hc⟩
  have h2 : (2 : R) ∈ nonZeroDivisors R := (mul_mem_nonZeroDivisors.1 hp).1
  exact (mul_cancel_left_mem_nonZeroDivisors h2).1 hv

/-- **`j = ℓ + ½`**: `(j + ½) · 8δE = (3(j + ½) − 4N) p⁴ ⟨1⟩`, `j + ½ = ℓ + 1`. -/
theorem shift_upper (hp : 2 * p ∈ nonZeroDivisors R)
    (hK : IsRadialIntegral (2 * ((ℓ : R) + 1) - 3) (2 * p) K) :
    ((ℓ : R) + 1) * shift8 (p * (n + (ℓ + 1))) p ℓ (K (X * (X ^ 2 * lag ((ℓ : R) + 1) p n ^ 2)))
        (K (X * (X * lag ((ℓ : R) + 1) p n ^ 2))) (K (X * lag ((ℓ : R) + 1) p n ^ 2))
        (K (lag ((ℓ : R) + 1) p n ^ 2)) 0
      = (3 * ((ℓ : R) + 1) - 4 * (n + (ℓ + 1))) * p ^ 4
        * K (X * (X ^ 2 * lag ((ℓ : R) + 1) p n ^ 2)) := by
  obtain ⟨h1, h2, h3⟩ := averages n ℓ hp hK
  rw [shift8]
  linear_combination 4 * ((ℓ : R) + 1) * p ^ 2 * h1 - 2 * p ^ 2 * (n + (ℓ + 1)) * h2
    + p * (n + (ℓ + 1)) * h3

/-- **`j = ℓ − ½`**: the same formula with `j + ½ = ℓ`. -/
theorem shift_lower (hp : 2 * p ∈ nonZeroDivisors R)
    (hK : IsRadialIntegral (2 * ((ℓ : R) + 1) - 3) (2 * p) K) :
    (ℓ : R) * shift8 (p * (n + (ℓ + 1))) p (-(ℓ + 1))
        (K (X * (X ^ 2 * lag ((ℓ : R) + 1) p n ^ 2)))
        (K (X * (X * lag ((ℓ : R) + 1) p n ^ 2))) (K (X * lag ((ℓ : R) + 1) p n ^ 2))
        (K (lag ((ℓ : R) + 1) p n ^ 2)) 0
      = (3 * (ℓ : R) - 4 * (n + (ℓ + 1))) * p ^ 4
        * K (X * (X ^ 2 * lag ((ℓ : R) + 1) p n ^ 2)) := by
  obtain ⟨h1, h2, h3⟩ := averages n ℓ hp hK
  rw [shift8]
  linear_combination 4 * (ℓ : R) * p ^ 2 * h1 - 2 * p ^ 2 * (n + (ℓ + 1)) * h2
    - p * (n + (ℓ + 1)) * h3

end Orbital

/-- **`ℓ = 0`, `j = ½`**: the contact term takes the place of the spin–orbit term, and the formula is
the same with `j + ½ = 1`. -/
theorem shift_S {p : R} (n : ℕ) (hp : 2 * p ∈ nonZeroDivisors R) {J : R[X] →+ R}
    (hJ : IsBoundaryIntegral (2 * p) J) (A₃ : R) :
    shift8 (p * (n + 1)) p 0 (J (X ^ 2 * lag 1 p n ^ 2)) (J (X * lag 1 p n ^ 2))
        (J (lag 1 p n ^ 2)) A₃ ((lag 1 p n).coeff 0 ^ 2)
      = (3 - 4 * (n + 1)) * p ^ 4 * J (X ^ 2 * lag 1 p n ^ 2) := by
  have hr : IsRadialIntegral (2 * 1 - 2) (2 * p) J := by
    convert hJ.isRadialIntegral using 1; ring
  have h2 : (2 : R) ∈ nonZeroDivisors R := (mul_mem_nonZeroDivisors.1 hp).1
  have hv := (mul_cancel_left_mem_nonZeroDivisors h2).1 (virial (radialCoulomb_lag 1 p n) hr)
  have hs := inverse_square_value n hp hr
  have hc := contact (radialCoulomb_lag 1 p n) hJ
  rw [shift8]
  linear_combination 4 * p ^ 2 * hv - 2 * p ^ 2 * (n + 1) * hs + p * (n + 1) * hc

/-- **The `j` degeneracy.** The state `(ℓ, j = ℓ + ½)` of radial degree `n + 1` and the state
`(ℓ + 1, j = ℓ + ½)` of radial degree `n` have the same `N = n + ℓ + 2`; when both are normalised
their shifts agree, up to the common factor `j + ½ = ℓ + 1`. -/
theorem degenerate {p : R} (n ℓ : ℕ) (hp : 2 * p ∈ nonZeroDivisors R) {K K' : R[X] →+ R}
    (hK : IsRadialIntegral (2 * ((ℓ : R) + 1) - 3) (2 * p) K)
    (hK' : IsRadialIntegral (2 * (((ℓ + 1 : ℕ) : R) + 1) - 3) (2 * p) K')
    (h : K (X * (X ^ 2 * lag ((ℓ : R) + 1) p (n + 1) ^ 2)) = 1)
    (h' : K' (X * (X ^ 2 * lag (((ℓ + 1 : ℕ) : R) + 1) p n ^ 2)) = 1) :
    ((ℓ : R) + 1) * shift8 (p * ((n + 1 : ℕ) + (ℓ + 1))) p ℓ 1
        (K (X * (X * lag ((ℓ : R) + 1) p (n + 1) ^ 2)))
        (K (X * lag ((ℓ : R) + 1) p (n + 1) ^ 2)) (K (lag ((ℓ : R) + 1) p (n + 1) ^ 2)) 0
      = ((ℓ : R) + 1) * shift8 (p * (n + ((ℓ + 1 : ℕ) + 1))) p (-((ℓ + 1 : ℕ) + 1)) 1
        (K' (X * (X * lag (((ℓ + 1 : ℕ) : R) + 1) p n ^ 2)))
        (K' (X * lag (((ℓ + 1 : ℕ) : R) + 1) p n ^ 2))
        (K' (lag (((ℓ + 1 : ℕ) : R) + 1) p n ^ 2)) 0 := by
  have a := shift_upper (n + 1) ℓ hp hK
  have b := shift_lower n (ℓ + 1) hp hK'
  rw [h] at a
  rw [h'] at b
  rw [a]
  have : ((ℓ + 1 : ℕ) : R) = (ℓ : R) + 1 := by push_cast; ring
  rw [← this, b]; push_cast; ring

end QOU.Observations.CoulombRadialLadder
