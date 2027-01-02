import MathlibExt.RigidDual.DualDimension
import MathlibExt.RigidDual.LineRigid
import MathlibExt.RigidDual.ReesDual

/-!
# When the dual over a line is a rigid dualizing complex

`L` is an algebra over `R[t]`, finite and projective as a module, over any commutative ring `R`.

* `injectiveDimension_line_iff`: an `R[t]`-module has finite injective dimension if and only if it does over `R`.
* `line_isRigidDualizing_iff`: the dual `Omega R[t] L` in degree `-1` is a rigid dualizing complex of the `R`-algebra `L`
  if and only if it has finite injective dimension as an `R`-module.
* `IsDualFibre.injectiveDimension`: the finite injective dimension over `R` passes from the dual of a Rees algebra to the
  duals of its fibres.
-/

set_option autoImplicit false

open TensorProduct MulOpposite Polynomial CategoryTheory Abelian MathlibExt.QuantumKoszul

noncomputable section

namespace MathlibExt.RigidDual

universe u w w₁ w₂

attribute [local instance] groundModule ground_tower_left ground_tower_right

variable {R : Type u} [CommRing R]

theorem line_exact (M : Type u) [AddCommGroup M] [Module R M] [Module R[X] M] [IsScalarTower R R[X] M] :
    Function.Exact (lineDiff R M) (lineEval R M) := fun z =>
  ⟨fun hz => ⟨lineDiv R M z, by rw [lineDiff_lineDiv, hz, tmul_zero, sub_zero]⟩,
    fun ⟨y, hy⟩ => hy ▸ lineEval_lineDiff y⟩

/-- **A module over `R[t]` has finite injective dimension if and only if it does over `R`.** -/
theorem injectiveDimension_line_iff (W : Type u) [AddCommGroup W] [Module R W] [Module R[X] W] [IsScalarTower R R[X] W] :
    (∃ n, HasInjectiveDimensionLT (ModuleCat.of R[X] W) n) ↔ ∃ n, HasInjectiveDimensionLT (ModuleCat.of R W) n := by
  refine ⟨injectiveDimension_ground W, fun ⟨n, hn⟩ => ?_⟩
  letI := HasExt.standard (ModuleCat.{u} R[X])
  letI := HasExt.standard (ModuleCat.{u} R)
  refine ⟨n + 2, HasInjectiveDimensionLT.mk (X := ModuleCat.of R[X] W) (n := n + 2) fun i hi Y x => ?_⟩
  obtain ⟨i, rfl⟩ : ∃ j, i = n + j + 1 + 1 := ⟨i - (n + 2), by omega⟩
  letI : Module R Y := Module.compHom Y (algebraMap R R[X])
  haveI : IsScalarTower R R[X] Y := ⟨fun r b m => by rw [Algebra.smul_def, mul_smul]; rfl⟩
  have hV : ∀ (i : ℕ) (x : Ext (ModuleCat.of R[X] (R[X] ⊗[R] Y)) (ModuleCat.of R[X] W) (n + i + 1)), x = 0 := fun i =>
    (ext_induced_eq_zero_iff (L := R[X]) W (n + i) Y).2 fun x => x.eq_zero_of_hasInjectiveDimensionLT n (by omega)
  have s := shortExact_of_exact (lineDiff R Y) (lineEval R Y) (line_exact Y)
    (Function.LeftInverse.injective (g := lineDiv R Y) lineDiv_lineDiff)
    fun y => ⟨1 ⊗ₜ y, by rw [lineEval_tmul, one_smul]⟩
  exact ext_quotient_eq_zero s (hV i) (hV (i + 1)) x

section Line

variable {L : Type u} [Ring L] [Algebra R[X] L] [Algebra R L] [IsScalarTower R R[X] L]

omit [Algebra R L] [IsScalarTower R R[X] L] in
/-- The action of `R` on the dual through `R[t]`. -/
theorem ground_line_tower : IsScalarTower R R[X] (Omega R[X] L) := ⟨fun r p f => Omega.ext fun b =>
  (smul_mul_assoc r p (f b)).trans (ground_smul r (p • f) b).symm⟩

omit [Algebra R L] [IsScalarTower R R[X] L] in
/-- The dual over a line has finite injective dimension over the algebra if and only if it does over `R`. -/
theorem line_injectiveDimension_iff [Module.Projective R[X] L] :
    (∃ n, HasInjectiveDimensionLT (ModuleCat.of L (Omega R[X] L)) n) ↔
      ∃ n, HasInjectiveDimensionLT (ModuleCat.of R (Omega R[X] L)) n :=
  injectiveDimension_omega_iff.trans (@injectiveDimension_line_iff R _ (Omega R[X] L) _ _ _ ground_line_tower)

/-- **The dual over a line, in degree `-1`, is a rigid dualizing complex over the ground ring if and only if it has finite
injective dimension over that ring.** -/
theorem line_isRigidDualizing_iff [Module.Finite R[X] L] [Module.Projective R[X] L]
    [HasExt.{w} (ModuleCat.{u} (L ⊗[R] Lᵐᵒᵖ))] [HasExt.{w₁} (ModuleCat.{u} L)] [HasExt.{w₂} (ModuleCat.{u} Lᵐᵒᵖ)] :
    IsRigidDualizing R L (Omega R[X] L) 1 ↔ ∃ n, HasInjectiveDimensionLT (ModuleCat.of R (Omega R[X] L)) n := by
  refine ⟨fun h => line_injectiveDimension_iff.1 h.injective_left, fun h => ?_⟩
  haveI : Module.Projective R[X] Lᵐᵒᵖ := Module.Projective.of_equiv (opLinearEquiv R[X] (M := L))
  let e : Omega R[X] Lᵐᵒᵖ ≃ₗ[R] Omega R[X] L := { omegaOp R[X] L with map_smul' := fun _ _ => rfl }
  exact line_isRigidDualizing_of_injectiveDimension (line_injectiveDimension_iff.2 h)
    (injectiveDimension_of_iso (omegaOp R[X] L).toModuleIso
      (line_injectiveDimension_iff.2 (injectiveDimension_of_iso e.symm.toModuleIso h)))

end Line

section Fibre

variable {A : Type u} [Ring A] [Algebra R A] {Φ : RingFiltration R A}

/-- **The dual of a fibre of the Rees algebra has finite injective dimension over `R`** if the dual of the Rees algebra
does: it is the quotient of that dual by the injective map `t - s`. -/
theorem RingFiltration.IsDualFibre.injectiveDimension {s : R} {B : Type u} [Ring B] [Algebra R B] {π : Φ.Rees →ₐ[R] B}
    {β : Omega R[X] Φ.Rees →+ Omega R B} (hβ : RingFiltration.IsDualFibre s π β) (hπ : Function.Surjective π)
    (h : ∃ n, HasInjectiveDimensionLT (ModuleCat.of R (Omega R[X] Φ.Rees)) n) :
    ∃ n, HasInjectiveDimensionLT (ModuleCat.of R (Omega R B)) n := by
  haveI := ground_line_tower (R := R) (L := Φ.Rees)
  let β' : Omega R[X] Φ.Rees →ₗ[R] Omega R B :=
    { β with
      map_smul' := fun r f => Omega.ext fun b => by
        obtain ⟨x, rfl⟩ := hπ b
        change β (r • f) (π x) = (r • β f) (π x)
        rw [hβ.apply, ground_smul]
        change eval s (r • f x) = r • β f (π x)
        rw [hβ.apply, smul_eq_C_mul, eval_mul, eval_C]; rfl }
  let d : Omega R[X] Φ.Rees →ₗ[R] Omega R[X] Φ.Rees := Algebra.lsmul R R _ (X - C s : R[X])
  have hd : Function.Injective d := (injective_iff_map_eq_zero d).2 fun f hf => Omega.ext fun b => by
    have h1 : (X - C s) * f b = 0 := congrArg (fun g : Omega R[X] Φ.Rees => g b) hf
    exact (monic_X_sub_C s).mul_right_eq_zero_iff.1 h1
  have ex : Function.Exact d β' := fun f => (hβ.ker f).trans
    ⟨fun ⟨g, hg⟩ => ⟨g, hg.symm⟩, fun ⟨g, hg⟩ => ⟨g, hg.symm⟩⟩
  obtain ⟨n, hn⟩ := h
  haveI : HasInjectiveDimensionLT (seq d β' ex.apply_apply_eq_zero).X₁ n := hn
  exact ⟨n, (shortExact_of_exact d β' ex hd hβ.surjective).hasInjectiveDimensionLT_X₃ n hn
    (hasInjectiveDimensionLT_of_ge _ n _ (Nat.le_succ n))⟩

end Fibre

end MathlibExt.RigidDual
