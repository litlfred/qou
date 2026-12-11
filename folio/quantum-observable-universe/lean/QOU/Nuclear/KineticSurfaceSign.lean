import Mathlib.Tactic

/-!
# The Thomas–Fermi part of the kinetic surface energy is non-positive

At fixed particle number, the Thomas–Fermi kinetic energy density `C ρ^{5/3}` compared with the
bulk rate `C ρ₀^{2/3} ρ` (energy per particle `(3/5) ε_F` times density) is never larger
wherever `0 ≤ ρ ≤ ρ₀`. Writing `t = ρ/ρ₀ ∈ [0, 1]` and `s = t^{5/3}` (so `s³ = t⁵`, `s ≥ 0`),
the pointwise statement is `s ≤ t`. Integrated over any diffuse surface profile this makes the
Thomas–Fermi surface term `∫ (C ρ^{5/3} − (3/5) ε_F ρ) dz ≤ 0`; only the gradient
(Weizsäcker) term is positive. Hence a positive kinetic surface energy needs the gradient term to
dominate, i.e. a thin surface. Stated over an ordered commutative ring, with no real powers.
Numbers for the corpus surface (D12, 2.31 fm) are in
`/mnt/project-files/binding-unit-m4-2026-12-05/note.md` §11; they are comparison only.
-/

namespace QOU.Nuclear.KineticSurfaceSign

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Pointwise Thomas–Fermi bound.** If `0 ≤ t ≤ 1`, `0 ≤ s` and `s³ = t⁵`, then `s ≤ t`. -/
theorem tf_density_le {s t : R} (hs : 0 ≤ s) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (h : s ^ 3 = t ^ 5) : s ≤ t := by
  by_contra hlt
  push_neg at hlt
  have h3 : t ^ 3 < s ^ 3 := by
    have := pow_lt_pow_left₀ hlt ht0 (by norm_num : (3 : ℕ) ≠ 0)
    exact this
  have h5 : t ^ 5 ≤ t ^ 3 := by
    have ht2 : t ^ 2 ≤ 1 := by nlinarith
    have : t ^ 5 = t ^ 3 * t ^ 2 := by ring
    rw [this]
    exact mul_le_of_le_one_right (pow_nonneg ht0 3) ht2
  rw [h] at h3
  exact absurd h3 (not_lt.mpr h5)

/-- **Surface excess sign.** The Thomas–Fermi excess `ρ₀ (s − t)` per point is `≤ 0`. -/
theorem tf_excess_nonpos {s t ρ₀ : R} (hρ : 0 ≤ ρ₀) (hs : 0 ≤ s) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (h : s ^ 3 = t ^ 5) : ρ₀ * (s - t) ≤ 0 :=
  mul_nonpos_of_nonneg_of_nonpos hρ (sub_nonpos.mpr (tf_density_le hs ht0 ht1 h))

end QOU.Nuclear.KineticSurfaceSign
