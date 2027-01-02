import MathlibExt.AlternatingFiveTerm
import QOU.Transcendental.QCalculus.ExtendedBloch.DefectOfMem
import QOU.Transcendental.QCalculus.ExtendedBloch.RogersTransfer

/-!
# The extended Dehn invariant, step 2 of 2: `PreBloch.dehn_of`

Let `B` be an alternating biadditive form on the additive group `ℂ`. The map
`[z; p, q] ↦ B(log z + pπi, −log(1−z) + qπi)` is well defined on the extended pre-Bloch group. For
`B(u, v) = u ∧ v`, with values in the second exterior power of `ℂ` over the integers, its kernel is the
**extended Bloch group** `extendedBloch`.

* step 1, `defect_of_mem`: the logarithmic coordinates of a lifted five-term configuration satisfy five
  linear relations;
* the five-term relation then holds for every alternating form (`AddMonoidHom.alternating_fiveTerm`),
  and the transfer relation holds because `B(πi, πi) = 0`.

Archimedean step: T3 ExtendedBloch.PreBloch.dehn_of

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex

variable {A : Type*} [AddCommGroup A]

/-- **The extended Dehn invariant** for an alternating form `B`. -/
noncomputable def PreBloch.dehn (B : ℂ →+ ℂ →+ A) (hB : ∀ v, B v v = 0) : PreBloch →+ A :=
  QuotientAddGroup.lift _ (FreeAbelianGroup.lift fun c : Cover => B c.dev.2.1 c.dev.2.2) <| by
    refine (AddSubgroup.closure_le _).mpr ?_
    rintro g (⟨X, hX, rfl⟩ | ⟨w, p, q, p', q', rfl⟩)
    · change FreeAbelianGroup.lift _ _ = 0
      rw [map_sum]
      simp only [map_zsmul, FreeAbelianGroup.lift_apply_of]
      have h := defect_of_mem hX
      have h0 := sub_eq_zero.1 (congrFun h 0)
      have h1 := sub_eq_zero.1 (congrFun h 1)
      have h2 := sub_eq_zero.1 (congrFun h 2)
      have h3 := sub_eq_zero.1 (congrFun h 3)
      have h4 := sub_eq_zero.1 (congrFun h 4)
      exact B.alternating_fiveTerm hB (a := fun i => (X i).dev.2.1) (b := fun i => (X i).dev.2.2)
        h0 h1 h2 h3 h4
    · change FreeAbelianGroup.lift _ _ = 0
      simp only [map_sub, map_add, FreeAbelianGroup.lift_apply_of, Cover.dev_mk, coords,
        ← zsmul_eq_mul, map_zsmul, AddMonoidHom.add_apply, AddMonoidHom.zsmul_apply, hB, smul_zero]
      abel

/-- **The value on a symbol** `[z; p, q]`. -/
theorem PreBloch.dehn_of (B : ℂ →+ ℂ →+ A) (hB : ∀ v, B v v = 0) (w : SplitPlane) (p q : ℤ) :
    PreBloch.dehn B hB (PreBloch.of (Cover.mk w p q)) =
      B (w.logz + p * (Real.pi * I)) (-w.log1z + q * (Real.pi * I)) :=
  FreeAbelianGroup.lift_apply_of _ _

/-- **The extended Bloch group**: the kernel of the extended Dehn invariant with values in the second
exterior power of `ℂ` over the integers. -/
noncomputable def extendedBloch : AddSubgroup PreBloch :=
  (PreBloch.dehn exteriorPower.wedge exteriorPower.wedge_self).ker

end ExtendedBloch
