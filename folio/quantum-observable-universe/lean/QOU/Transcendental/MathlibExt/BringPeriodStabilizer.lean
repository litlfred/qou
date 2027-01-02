import MathlibExt.BringLineStabilizer
import QOU.Transcendental.MathlibExt.SingularModuli.Quadratic.NoQuadratic

/-!
# A matrix that maps the period matrix of Bring's curve into the half-plane stabilizes it

The last sentence of Theorem 1 of Riera and Rodríguez: if `τ₀P` is the period matrix of Bring's
curve and `M ∈ Sp(8, ℤ)` maps it to a point of Bring's half-plane, then `M` stabilizes the
half-plane.

The source uses Torelli's theorem and the automorphism group of the curve. Here only the value
`j(τ₀) = -5 · 29³ / 2⁵` is used. (Theorem 2 of the source prints the values of `j(τ₀)` and
`j(5 τ₀)` in the wrong order; see H. W. Braden and T. P. Northover, *Bring's curve: its period
matrix and the vector of Riemann constants*, §4.2.) A point `τ₀` with this value satisfies no
quadratic equation over `ℤ` (`SingularModuli.no_quadratic`), because `j` is an algebraic integer at
each quadratic point. For such a point the statement is `BringLineStabilizer.mem_of_act_point`.

Archimedean step: T3 `mem_of_act_period`
-/

set_option autoImplicit false
open Complex (I)
open scoped ComplexOrder
open MathlibExt.SingularModuli SiegelUpperHalfSpace BringPolarizationForm BringSiegelFixedLine
  BringLineStabilizer

namespace MathlibExt.BringPeriodStabilizer

/-- **Riera–Rodríguez, Theorem 1, last sentence.** Let `τ₀P` be a point of Bring's half-plane with
`j(τ₀) = -5 · 29³ / 2⁵`. An integral symplectic matrix that maps `τ₀P` into the half-plane lies in
`S₅ · Γ₀(5)`, and it maps the whole half-plane to itself. -/
theorem mem_of_act_period {τ₀ : ℂ} (hτ : τ₀ • polEnd ∈ halfPlane I)
    (hj : jInv τ₀ = -5 * 29 ^ 3 / 2 ^ 5) {M : Blocks E} (hM : IsSymplecticFor stdS M)
    (h : act (bc M) (τ₀ • polEnd) ∈ halfPlane I) :
    (∃ (σ : Equiv.Perm (Fin 5)) (a b c d : ℤ), a * d - 5 * b * c = 1 ∧ M = sE σ * gE a b c d) ∧
      ∀ Z ∈ halfPlane I, act (bc M) Z ∈ halfPlane I := by
  have him : 0 < τ₀.im := by
    have h1 := (smul_polEnd_mem_siegelSet_iff I τ₀).1 hτ.1 eOne fun e => by
      have := congrFun e 0
      simp [eOne] at this
    have h2 : stdH (eOne : Fin 4 → ℂ) (polEnd eOne) = 4 := by
      simp [stdH, dot4, polEnd, polC, eOne]; norm_num
    rw [h2, Complex.lt_def] at h1
    have h3 := h1.1
    simp at h3
    linarith
  have hr (k : ℤ) : (k : ℚ) ≠ -5 * 29 ^ 3 / 2 ^ 5 := fun e => by
    have h1 : (32 * k : ℚ) = -121945 := by rw [e]; norm_num
    have h2 : (32 * k : ℤ) = -121945 := by exact_mod_cast h1
    omega
  have key := mem_of_act_point hτ.1
    (fun x y z => no_quadratic him hr (hj.trans (by push_cast; rfl)) x y z) hM h
  exact ⟨key, ((stabilizer_iff ⟨_, hτ⟩ M).2 key).2⟩

end MathlibExt.BringPeriodStabilizer
