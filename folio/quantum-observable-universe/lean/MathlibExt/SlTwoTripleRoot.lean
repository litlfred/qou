import MathlibExt.SlTwoTripleMorozov
import Mathlib.Algebra.Lie.Weights.Chain
import Mathlib.Algebra.Lie.Weights.Linear
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# Roots that do not vanish on their coroots

Let `L` be a complex Lie algebra of finite dimension that is spanned by its brackets, and let `H` be
a Cartan subalgebra. If `L ≠ 0`, there is a root `β` and there are `y ∈ L_β` and `z ∈ L_{-β}` with
`β([y, z]) ≠ 0` (`exists_root`). Otherwise every weight would vanish on every coroot. The coroots
span `H`, since `L` is spanned by its brackets, so `L = H` would be nilpotent, which is impossible.

The file also proves that a commutative and associative product on a space of finite dimension has a
unit as soon as one multiplication is injective (`exists_unit_of_injective`).

## References

* J. E. Humphreys, *Introduction to Lie Algebras and Representation Theory*, §§4, 7, 8, 15.
-/

namespace MathlibExt.ThreeSymmetric

open LieAlgebra LieModule Module

/-- A finite-dimensional commutative and associative algebra with an injective multiplication has
a unit. -/
theorem exists_unit_of_injective {V : Type*} [AddCommGroup V] [Module ℂ V] [Module.Finite ℂ V]
    {p : V →ₗ[ℂ] V →ₗ[ℂ] V} (hc : ∀ x y, p x y = p y x)
    (ha : ∀ x y z, p x (p y z) = p y (p x z)) {a : V} (hi : Function.Injective (p a)) :
    ∃ u, p a u = a ∧ ∀ x, p u x = x := by
  obtain ⟨u, hu⟩ := LinearMap.surjective_of_injective hi a
  refine ⟨u, hu, fun x => hi ?_⟩
  rw [ha, hc a x, ha, hc u a, hu]

variable {L : Type*} [LieRing L] [LieAlgebra ℂ L] [Module.Finite ℂ L]
  {H : LieSubalgebra ℂ L} [H.IsCartanSubalgebra]

/-- In a Lie algebra that is not zero and is spanned by its brackets, some root `β` does not vanish
on the brackets of the root spaces of `β` and `-β`. -/
theorem exists_root [Nontrivial L]
    (hL : Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤) :
    ∃ (β : H → ℂ) (y z : L) (h : H), y ∈ rootSpace H β ∧ z ∈ rootSpace H (-β) ∧
      ⁅y, z⁆ = (h : L) ∧ y ≠ 0 ∧ β h ≠ 0 := by
  by_contra! hc
  have h1 : ∀ β : H → ℂ, ∀ (χ : Weight ℂ H L) (y z : L) (h : H), β ≠ 0 → y ∈ rootSpace H β →
      z ∈ rootSpace H (-β) → ⁅y, z⁆ = (h : L) → χ h = 0 := fun β χ y z h b0 hy hz e => by
    by_cases y0 : y = 0
    · rw [y0, zero_lie] at e
      rw [show h = 0 from Subtype.ext e.symm, map_zero]
    obtain ⟨a, b, hb, H1⟩ := exists_forall_mem_corootSpace_smul_add_eq_zero L β χ b0
      χ.genWeightSpace_ne_bot
    have := H1 h ((mem_corootSpace β).2 (Submodule.subset_span ⟨y, hy, z, hz, e⟩))
    rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply, hc β y z h hy hz e y0, smul_zero, zero_add,
      smul_eq_zero] at this
    exact this.resolve_left hb.ne'
  let N : Submodule ℂ L :=
    { carrier := {x | ∃ h : H, (h : L) = x ∧ ∀ χ : Weight ℂ H L, χ h = 0}
      add_mem' := by
        rintro _ _ ⟨h, rfl, h2⟩ ⟨k, rfl, k2⟩
        exact ⟨h + k, rfl, fun χ => by rw [map_add, h2, k2, add_zero]⟩
      zero_mem' := ⟨0, rfl, fun χ => map_zero χ⟩
      smul_mem' := by
        rintro c _ ⟨h, rfl, h2⟩
        exact ⟨c • h, rfl, fun χ => by rw [map_smul, h2, smul_zero]⟩ }
  let U : Submodule ℂ L := ⨆ χ : {χ : H → ℂ // χ ≠ 0}, (rootSpace H χ.1).toSubmodule
  have top : ∀ x : L, x ∈ ⨆ χ : H → ℂ, (rootSpace H χ).toSubmodule := fun x => by
    rw [LieSubmodule.iSup_toSubmodule_eq_top.2 (iSup_genWeightSpace_eq_top ℂ H L)]; trivial
  have h2 : ∀ x y : L, ⁅x, y⁆ ∈ U ⊔ N := fun x y => by
    induction top x using Submodule.iSup_induction' with
    | zero => rw [zero_lie]; exact zero_mem _
    | add x x' _ _ h h' => rw [add_lie]; exact add_mem h h'
    | mem χ x hx =>
      induction top y using Submodule.iSup_induction' with
      | zero => rw [lie_zero]; exact zero_mem _
      | add x x' _ _ h h' => rw [lie_add]; exact add_mem h h'
      | mem ψ y hy =>
        have m := lie_mem_genWeightSpace_of_mem_genWeightSpace hx hy
        by_cases k : χ + ψ = 0
        · refine Submodule.mem_sup_right ?_
          rw [k] at m
          have m : ⁅x, y⁆ ∈ rootSpace H (0 : H → ℂ) := m
          have m' : ⁅x, y⁆ ∈ H := by rwa [rootSpace_zero_eq] at m
          refine ⟨⟨_, m'⟩, rfl, fun θ => ?_⟩
          by_cases c0 : χ = 0
          · have p0 : ψ = 0 := by rwa [c0, zero_add] at k
            subst c0 p0
            have hx' : x ∈ H := by
              have hx : x ∈ rootSpace H (0 : H → ℂ) := hx
              rwa [rootSpace_zero_eq] at hx
            have hy' : y ∈ H := by
              have hy : y ∈ rootSpace H (0 : H → ℂ) := hy
              rwa [rootSpace_zero_eq] at hy
            exact θ.apply_lie (⟨x, hx'⟩ : H) ⟨y, hy'⟩
          · exact h1 χ θ x y _ c0 hx (by rwa [← eq_neg_of_add_eq_zero_right k]) rfl
        · exact Submodule.mem_sup_left (Submodule.mem_iSup_of_mem ⟨_, k⟩ m)
  have h3 : ∀ x : L, x ∈ U ⊔ N := fun x => by
    have : x ∈ Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} := by rw [hL]; trivial
    exact Submodule.span_le.2 (by rintro _ ⟨x, y, rfl⟩; exact h2 x y) this
  have ind := (LieSubmodule.iSupIndep_toSubmodule.2 (iSupIndep_genWeightSpace ℂ H L)) 0
  have h4 : ∀ (h : H) (χ : Weight ℂ H L), χ h = 0 := fun h χ => by
    obtain ⟨u, hu, n, ⟨k, rfl, hk⟩, e⟩ := Submodule.mem_sup.1 (h3 h)
    have m0 : ∀ t : H, (t : L) ∈ rootSpace H (0 : H → ℂ) := fun t => by
      rw [rootSpace_zero_eq]; exact t.2
    have u0 : u ∈ rootSpace H (0 : H → ℂ) := by
      have : u = (h - k : H) := by
        change u = (h : L) - (k : L)
        rw [← e, add_sub_cancel_right]
      rw [this]; exact m0 _
    have : u = 0 := (Submodule.disjoint_def.1 ind) u u0
      (by simpa only [U, iSup_subtype] using hu)
    rw [this, zero_add] at e
    rw [← Subtype.ext e]; exact hk χ
  -- so `L = H` is nilpotent, which is a contradiction
  have h5 : ∀ x : L, x ∈ H := fun x => by
    induction top x using Submodule.iSup_induction' with
    | zero => exact zero_mem _
    | add x x' _ _ h h' => exact add_mem h h'
    | mem χ x hx =>
      by_cases x0 : x = 0
      · rw [x0]; exact zero_mem _
      · have c0 : rootSpace H χ ≠ ⊥ := fun k => x0 (by
          have hx : x ∈ rootSpace H χ := hx
          rwa [k, LieSubmodule.mem_bot] at hx)
        have : χ = 0 := funext fun h => h4 h ⟨χ, c0⟩
        have hx : x ∈ rootSpace H χ := hx
        rwa [this, rootSpace_zero_eq] at hx
  have e : H = ⊤ := by ext x; simp [h5 x]
  subst e
  have sol : LieAlgebra.IsSolvable (⊤ : LieSubalgebra ℂ L) := inferInstance
  have sol' : LieAlgebra.IsSolvable L :=
    (LieAlgebra.solvable_iff_equiv_solvable (LieSubalgebra.topEquiv (R := ℂ) (L := L))).1 sol
  obtain ⟨k, hk⟩ := (LieAlgebra.isSolvable_iff ℂ L).1 sol'
  have t : ∀ k, LieAlgebra.derivedSeries ℂ L k = ⊤ := fun k => by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [LieAlgebra.derivedSeries_def, LieAlgebra.derivedSeriesOfIdeal_succ,
        ← LieAlgebra.derivedSeries_def, ih, ← LieSubmodule.toSubmodule_inj,
        LieSubmodule.lieIdeal_oper_eq_linear_span', LieSubmodule.top_toSubmodule, ← hL]
      congr 1
      ext z
      simp
  rw [t k] at hk
  obtain ⟨x, hx⟩ := exists_ne (0 : L)
  exact hx ((LieSubmodule.mem_bot x).1 (hk ▸ LieSubmodule.mem_top x))

end MathlibExt.ThreeSymmetric
