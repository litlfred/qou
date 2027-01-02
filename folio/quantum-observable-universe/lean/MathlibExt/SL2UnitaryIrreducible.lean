/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.SL2GroupClebschGordan
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# `V(n)` is irreducible under any group onto the unitary elements of `SL₂(ℂ)`

`SL2.eq_bot_or_top_of_unitary_stable` shows that a subspace of the binary forms `V(n)` that is
stable under the unitary elements of `SL₂(K)` is `0` or everything, once `K` holds a primitive
`(2n + 2)`-th root of unity `ω` with `ω ω̄ = 1`. This file supplies that root in `ℂ` without the
exponential function, and so gives the result for any group mapping onto the unitary elements:

* `Complex.exists_primitiveRoot_mul_star_eq_one`: a root of the `m`-th cyclotomic polynomial is a primitive `m`-th
  root of unity, and `ℂ` has one since it is algebraically closed; `|ω|² ≥ 0` and `(|ω|²)^m = 1`
  force `ω ω̄ = |ω|² = 1`;
* `SL2.eq_bot_or_top_of_unitary_surj`: a subspace of `V(n)` stable under a group `G` with `q : G →* SL₂(ℂ)`
  onto the unitary elements is `0` or everything.

No topology is used. `QOU.SU2.IsSU2.eq_bot_or_top`, for `SU(2)`, reads it off.

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-/

set_option autoImplicit false

namespace Complex

/-- **A unitary primitive root of unity in `ℂ`**: for `m > 0` there is a primitive `m`-th root of
unity `ω` with `ω ω̄ = 1`. A root of the `m`-th cyclotomic polynomial is primitive, and
`|ω|² ≥ 0` with `(|ω|²)^m = 1` forces `|ω|² = 1`. -/
theorem exists_primitiveRoot_mul_star_eq_one {m : ℕ} (hm : 0 < m) :
    ∃ ω : ℂ, ω * star ω = 1 ∧ IsPrimitiveRoot ω m := by
  haveI : NeZero (m : ℂ) := ⟨Nat.cast_ne_zero.2 hm.ne'⟩
  obtain ⟨ω, hω⟩ := IsAlgClosed.exists_root (Polynomial.cyclotomic m ℂ)
    (Polynomial.degree_cyclotomic_pos m ℂ hm).ne'
  have hp : IsPrimitiveRoot ω m := (Polynomial.isRoot_cyclotomic_iff).1 hω
  refine ⟨ω, ?_, hp⟩
  have h1 : Complex.normSq ω ^ m = 1 := by
    rw [← map_pow, hp.pow_eq_one, map_one]
  have h2 : Complex.normSq ω = 1 :=
    (pow_eq_one_iff_of_nonneg (Complex.normSq_nonneg ω) hm.ne').1 h1
  rw [Complex.star_def, Complex.mul_conj, h2, Complex.ofReal_one]

end Complex

namespace SL2

/-- **`V(n)` is irreducible under a group onto the unitary elements**: if `q : G →* SL₂(ℂ)`
reaches every unitary element, a subspace of `V(n)` stable under `G` is `0` or everything. -/
theorem eq_bot_or_top_of_unitary_surj {G : Type*} [Group G] (q : G →* SL2 ℂ)
    (surj : ∀ g ∈ SL2.unitary ℂ, ∃ x, q x = g) {n : ℕ} (p : Submodule ℂ (Fin (n + 1) → ℂ))
    (hp : ∀ x, ∀ v ∈ p, SL2.repV n (q x) v ∈ p) : p = ⊥ ∨ p = ⊤ := by
  obtain ⟨ω, h, hω⟩ := Complex.exists_primitiveRoot_mul_star_eq_one (m := 2 * n + 2) (by omega)
  exact SL2.eq_bot_or_top_of_unitary_stable h hω p fun g hg v hv => by
    obtain ⟨x, rfl⟩ := surj g hg
    exact hp x v hv

end SL2
