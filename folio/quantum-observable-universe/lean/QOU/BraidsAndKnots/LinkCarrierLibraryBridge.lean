import QOU.BraidsAndKnots.LinkCarrier
import HeckeTemperleyLieb.BraidGroup

/-!
# One braid group: `LinkCarrier.Braid m ≃* MathlibExt.Braid.BraidGroup m`

The library `HeckeTemperleyLieb/BraidGroup.lean` (`QOU.MathlibExt.Braid.BraidGroup n`, the Artin presentation on
`Fin n`, with `exponentSum`) predates `QOU.LinkCarrier.Braid m` (#10722), which missed it. Both present the braid
group on `m + 1` strands with generators `Fin m`; the relator sets differ only in how the far commutator is
written (`σᵢσⱼ(σⱼσᵢ)⁻¹` vs `σᵢσⱼσᵢ⁻¹σⱼ⁻¹`) and how the adjacent index is bound.

* `libraryEquiv m : Braid m ≃* BraidGroup m`, `σ i ↦ σ i`, both directions and both inverse identities.
* `exponentSum_libraryEquiv`: the library writhe agrees with `LinkCarrier.writhe`.

So the carriers are one group, and the Markov / Jones layer (`LinkCarrierHecke`, `LinkCarrierJones`) applies to
the library braid group through `libraryEquiv`.
-/

namespace QOU.LinkCarrier

open QOU.MathlibExt.Braid (BraidGroup braidRelators exponentSum)

theorem lib_mk_rel_eq_one {m : ℕ} {r : FreeGroup (Fin m)} (hr : r ∈ braidRelators m) :
    (QuotientGroup.mk r : PresentedGroup (braidRelators m)) = 1 :=
  (QuotientGroup.eq_one_iff r).mpr (Subgroup.subset_normalClosure hr)

theorem lib_σ_braid {m : ℕ} (i j : Fin m) (h : i.val + 1 = j.val) :
    (QOU.MathlibExt.Braid.σ i * QOU.MathlibExt.Braid.σ j * QOU.MathlibExt.Braid.σ i : BraidGroup m) =
      QOU.MathlibExt.Braid.σ j * QOU.MathlibExt.Braid.σ i * QOU.MathlibExt.Braid.σ j := by
  have hi : i.val + 1 < m := by omega
  have hj : j = ⟨i.val + 1, hi⟩ := Fin.ext h.symm
  subst hj
  have := lib_mk_rel_eq_one (m := m) (Or.inr ⟨i, hi, rfl⟩)
  rw [QuotientGroup.mk_mul, QuotientGroup.mk_inv] at this
  exact mul_inv_eq_one.mp this

theorem lib_σ_comm {m : ℕ} (i j : Fin m) (h : i.val + 2 ≤ j.val) :
    (QOU.MathlibExt.Braid.σ i * QOU.MathlibExt.Braid.σ j : BraidGroup m) =
      QOU.MathlibExt.Braid.σ j * QOU.MathlibExt.Braid.σ i := by
  have := lib_mk_rel_eq_one (m := m) (Or.inl ⟨i, j, h, rfl⟩)
  simp only [QuotientGroup.mk_mul, QuotientGroup.mk_inv] at this
  have h2 : (QOU.MathlibExt.Braid.σ i * QOU.MathlibExt.Braid.σ j : BraidGroup m) *
      (QOU.MathlibExt.Braid.σ j * QOU.MathlibExt.Braid.σ i)⁻¹ = 1 := by
    rw [mul_inv_rev, ← mul_assoc]; exact this
  exact mul_inv_eq_one.mp h2

/-- `Braid m →* BraidGroup m`. -/
def toLibrary (m : ℕ) : Braid m →* BraidGroup m :=
  lift (fun i => QOU.MathlibExt.Braid.σ i) (fun i j h => lib_σ_braid i j h) (fun i j h => lib_σ_comm i j h)

/-- `BraidGroup m →* Braid m`. -/
def fromLibrary (m : ℕ) : BraidGroup m →* Braid m :=
  PresentedGroup.toGroup (rels := braidRelators m) (f := fun i => σ i) (by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, hi, rfl⟩)
    · simp only [_root_.map_mul, _root_.map_inv, FreeGroup.lift_apply_of]
      have := σ_comm i j hij
      rw [this, mul_assoc, mul_assoc, mul_inv_cancel_left, mul_inv_cancel]
    · simp only [_root_.map_mul, _root_.map_inv, FreeGroup.lift_apply_of]
      rw [σ_braid i ⟨i.val + 1, hi⟩ rfl, mul_inv_cancel])

@[simp] theorem toLibrary_σ {m : ℕ} (i : Fin m) : toLibrary m (σ i) = QOU.MathlibExt.Braid.σ i :=
  lift_σ _ _ _ _

@[simp] theorem fromLibrary_σ {m : ℕ} (i : Fin m) : fromLibrary m (QOU.MathlibExt.Braid.σ i) = σ i :=
  PresentedGroup.toGroup.of _

/-- **The two carriers are one group.** -/
def libraryEquiv (m : ℕ) : Braid m ≃* BraidGroup m :=
  MonoidHom.toMulEquiv (toLibrary m) (fromLibrary m)
    (hom_ext fun i => by rw [MonoidHom.comp_apply, toLibrary_σ, fromLibrary_σ, MonoidHom.id_apply])
    (PresentedGroup.ext fun i => by
      show toLibrary m (fromLibrary m (QOU.MathlibExt.Braid.σ i)) = QOU.MathlibExt.Braid.σ i
      rw [fromLibrary_σ, toLibrary_σ])

@[simp] theorem libraryEquiv_σ {m : ℕ} (i : Fin m) : libraryEquiv m (σ i) = QOU.MathlibExt.Braid.σ i :=
  toLibrary_σ i

/-- The library writhe is the carrier writhe. -/
theorem exponentSum_libraryEquiv (m : ℕ) (b : Braid m) :
    exponentSum m (libraryEquiv m b) = writhe m b := by
  have : (exponentSum m).comp (toLibrary m) = writhe m :=
    hom_ext fun i => by
      rw [MonoidHom.comp_apply, toLibrary_σ, QOU.MathlibExt.Braid.exponentSum_σ, writhe_σ]
  exact DFunLike.congr_fun this b

end QOU.LinkCarrier
