import QOU.Transcendental.BraidsAndKnots.Flat2D.EqOfHasDerivAtZeroIoo

/-!
# Flat transport in two real variables

A two-variable linear system `∂_a S = Ωa S`, `∂_b S = Ωb S` on a subset of `ℝ × ℝ`
(`IsSol2`).  Three facts used for the KZ pentagon:

* `exists_eq_mul_of_isSol2` — on an open rectangle two solutions, one pointwise invertible,
  differ by a constant on the right;
* `exists_reference2` — a flat connection `fa da + fb db` on an open star-shaped domain has an
  invertible fundamental solution normalised at the centre (radial transport);
* `isSol2_comp` — pulling such a solution back along a map `ψ` gives a solution of the
  pulled-back system (chain rule).

-- Ref: [leitner2026] docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md §2 Step 1

The earlier steps of this file are a chain of modules under `Flat2D/`, one
archimedean step each (issue #12834).

Archimedean step: T1 exists_eq_mul_of_isSol2
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- **Uniqueness.** On an open rectangle, a solution `S` of the two-variable system is a
constant right multiple of a pointwise invertible solution `N`. -/
theorem exists_eq_mul_of_isSol2 {Ωa Ωb S N : ℝ × ℝ → R} {a b c d : ℝ}
    (hS : IsSol2 Ωa Ωb S (Set.Ioo a b ×ˢ Set.Ioo c d))
    (hN : IsSol2 Ωa Ωb N (Set.Ioo a b ×ˢ Set.Ioo c d))
    (hu : ∀ p ∈ Set.Ioo a b ×ˢ Set.Ioo c d, IsUnit (N p)) :
    ∃ α : R, ∀ p ∈ Set.Ioo a b ×ˢ Set.Ioo c d, S p = N p * α := by
  by_cases hne : (Set.Ioo a b ×ˢ Set.Ioo c d).Nonempty
  · obtain ⟨p0, hp0⟩ := hne
    set g : ℝ × ℝ → R := fun p => Ring.inverse (N p) * S p with hg
    refine ⟨g p0, fun p hp => ?_⟩
    have hv : g p = g (p.1, p0.2) :=
      eq_of_hasDerivAt_zero_Ioo (h := fun y => g (p.1, y))
        (fun y hy => hasDerivAt_inverse_mul (hN (p.1, y) ⟨hp.1, hy⟩).2
          (hS (p.1, y) ⟨hp.1, hy⟩).2 (hu _ ⟨hp.1, hy⟩)) hp.2 hp0.2
    have hh : g (p.1, p0.2) = g p0 :=
      eq_of_hasDerivAt_zero_Ioo (h := fun x => g (x, p0.2))
        (fun x hx => hasDerivAt_inverse_mul (hN (x, p0.2) ⟨hx, hp0.2⟩).1
          (hS (x, p0.2) ⟨hx, hp0.2⟩).1 (hu _ ⟨hx, hp0.2⟩)) hp.1 hp0.1
    rw [← hh, ← hv, hg, ← mul_assoc, Ring.mul_inverse_cancel _ (hu p hp), one_mul]
  · exact ⟨0, fun p hp => (hne ⟨p, hp⟩).elim⟩

end QOU.KZ.Flat2D
