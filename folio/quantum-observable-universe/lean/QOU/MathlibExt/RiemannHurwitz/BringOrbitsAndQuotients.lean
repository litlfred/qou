/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.RiemannHurwitz.BringOrbits
import QOU.MathlibExt.RiemannHurwitz.BringQuotients

set_option autoImplicit false

/-!
# The orbits and quotients of Bring's curve, for a field with homogeneous coordinates

`IsBring.orbits` and `IsBring.quotient_table` need a chosen coordinate of the function field. Here the statement has none, so that it
can be used for the field of meromorphic functions on a Riemann surface.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Propositions 3.1 and 4.1.
-/

open RiemannRoch MulAction Equiv

namespace RiemannRoch

section instances

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E] {z : Fin 5 → E}

/-- `IsBring.orbits` and `IsBring.quotient_table` with no choice of a coordinate in the statement. -/
theorem IsBring.orbits_and_quotients (hz : IsBring k z) :
    (Nat.card (E ≃ₐ[k] E) = 120 ∧
      (∀ ν : curvePoints k E, (orbit (E ≃ₐ[k] E) ν).ncard ∈ ({24, 30, 60, 120} : Finset ℕ)) ∧
        ∀ n ∈ ({24, 30, 60} : Finset ℕ), ∃ ν : curvePoints k E, (orbit (E ≃ₐ[k] E) ν).ncard = n ∧
          ∀ ν' : curvePoints k E, (orbit (E ≃ₐ[k] E) ν').ncard = n → ν' ∈ orbit (E ≃ₐ[k] E) ν) ∧
    ∃ φ : Perm (Fin 5) ≃* (E ≃ₐ[k] E), (∀ π i j, φ π (z i / z j) = z (π i) / z (π j)) ∧
      ∀ π, ∀ r ∈ ([({2}, 6, 1), ({3}, 0, 2), ({2, 2}, 2, 2), ({4}, 2, 1), ({3, 2}, 0, 1),
          ({5}, 4, 0)] : List (Multiset ℕ × ℕ × ℕ)), π.cycleType = r.1 →
        fixCount (φ π) = r.2.1 ∧ IsQuotientGenus k (Subgroup.zpowers (φ π)) 4 r.2.2 := by
  have h2 : (2 : k) ≠ 0 := two_ne_zero
  have h5 : (5 : k) ≠ 0 := by norm_num
  haveI : NeZero ((5 : ℕ) : k) := ⟨by exact_mod_cast h5⟩
  obtain ⟨ζ, hζ⟩ : ∃ ζ : k, IsPrimitiveRoot ζ 5 := by
    obtain ⟨ζ, hr⟩ := IsAlgClosed.exists_root (Polynomial.cyclotomic 5 k) (by rw [Polynomial.degree_cyclotomic]; decide)
    exact ⟨ζ, Polynomial.isRoot_cyclotomic_iff.1 hr⟩
  obtain ⟨x, t, hm, -⟩ := hz.exists_model hζ h2 h5
  obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ h2 h5
  refine ⟨hz.orbits, ?_⟩
  have := hz.quotient_table
  rwa [hg] at this

end instances

end RiemannRoch
