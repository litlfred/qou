import HeckeTemperleyLieb.Algebra
import HeckeTemperleyLieb.HeckeInclusion

/-!
# The canonical σ-form is a model of the `HeckeAlgebra` interface class

`QOU.Hecke.HeckeAlgebra R n q A` is an *interface*: it says that an `R`-algebra `A` is generated
by elements `σ_1, …, σ_{n−1}` satisfying `σ_i² = (q − q⁻¹)σ_i + 1`, the braid relation and far
commutation. Until now its only instances were the small models `H2`, `H3A`, `H4A`.

This file gives the instance on the canonical two-parameter σ-form
`QOU.SchurWeyl.Hecke R q q⁻¹ (n − 1)` (presentation C of the 2026-12-07 owner ruling), for every
`n`, over any commutative ring `R` with an `Inv` for which `q · q⁻¹ = 1` (supplied as a `Fact`).
The relations are `Hecke.σ_quadratic_qou`, `Hecke.σ_braid` and `Hecke.σ_commute`; spanning is
`HeckeInclusion.adjoin_range_σ_eq_top`. Step 4 of the migration plan
`docs/plans/2026-12-15-hecke-canonical-presentation-migration.md` (bean `qou-img9`).
-/

namespace QOU.Hecke.InterfaceInstance

open QOU.SchurWeyl

universe u

variable (R : Type u) [CommRing R] [Inv R] (q : R) (n : ℕ)

/-- The generator embedding `Generator n → Hecke R q q⁻¹ (n − 1)`, `σ_{idx+1} ↦ σ_idx`. -/
noncomputable def embed : Generator n → Hecke R q q⁻¹ (n - 1) :=
  fun g => Hecke.σ R q q⁻¹ (n - 1) g.idx

theorem range_embed : Set.range (embed R q n) = Set.range (Hecke.σ R q q⁻¹ (n - 1)) := by
  ext x
  constructor
  · rintro ⟨g, rfl⟩; exact ⟨g.idx, rfl⟩
  · rintro ⟨i, rfl⟩; exact ⟨⟨i⟩, rfl⟩

/-- **The canonical σ-form `H_n(q)` is a `HeckeAlgebra`**, whenever `q · q⁻¹ = 1`. -/
noncomputable instance instHeckeAlgebra [hq : Fact (q * q⁻¹ = 1)] :
    HeckeAlgebra R n q (Hecke R q q⁻¹ (n - 1)) where
  embed := embed R q n
  quadratic := fun g => Hecke.σ_quadratic_qou R q q⁻¹ (n - 1) hq.out g.idx
  braid := by
    rintro ⟨⟨i, hi⟩⟩ ⟨⟨j, hj⟩⟩ (h | h)
    · simp only [embed] at h ⊢
      have := Hecke.σ_braid R q q⁻¹ (n - 1) ⟨i, hi⟩ (by simp; omega)
      convert this using 3 <;> simp [h.symm]
    · simp only [embed] at h ⊢
      have := Hecke.σ_braid R q q⁻¹ (n - 1) ⟨j, hj⟩ (by simp; omega)
      convert this.symm using 3 <;> simp [h.symm]
  farCommute := by
    rintro ⟨⟨i, hi⟩⟩ ⟨⟨j, hj⟩⟩ ⟨hne, hnadj⟩
    simp only [embed]
    simp only [Generator.adjacent, not_or] at hnadj
    have hij : i ≠ j := fun e => hne (by subst e; rfl)
    rcases Nat.lt_or_gt_of_ne hij with h | h
    · exact (Hecke.σ_commute R q q⁻¹ (n - 1) ⟨j, hj⟩ ⟨i, hi⟩ (by simp; omega)).symm
    · exact Hecke.σ_commute R q q⁻¹ (n - 1) ⟨i, hi⟩ ⟨j, hj⟩ (by simp; omega)
  spans := by
    rw [range_embed]
    exact HeckeInclusion.adjoin_range_σ_eq_top R q q⁻¹ (n - 1)

end QOU.Hecke.InterfaceInstance
