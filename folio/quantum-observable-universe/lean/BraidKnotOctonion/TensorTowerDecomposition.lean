import BraidKnotOctonion.HeckeSemisimpleGeneral
import BraidKnotOctonion.HeckeSimpleModules
import BraidKnotOctonion.JimboKernelGeneric
import BraidKnotOctonion.QuantumGLHighestWeight

/-!
# The tensor tower of `V = K²`, for every number of factors

`K` is a field of characteristic `0`, `q ≠ 0` is not a root of unity, `n = m + 1`.
`tensor_tower_decomposition` collects the statement of `prop:knot-eigenbasis-complete`:

1. `H_n(q)` is a semisimple ring;
2. it acts on `V^{⊗n}` through the Temperley–Lieb quotient, and `TL_n` is isomorphic to the
   algebra of operators commuting with `U_q(sl₂)`;
3. `V^{⊗n} ≅ ⊕_λ V_λ ⊗ S_λ`, where `H_n(q)` acts on the `S_λ` factor by the seminormal matrices,
   and `V_λ = 0` exactly when `λ` has more than two rows;
4. each nonzero `V_λ` is a simple `U_q(sl₂)`-module, and different `λ` give different modules;
5. `V_λ` has a highest-weight vector of spin `(λ₁ − λ₂)/2`;
6. the `S_λ` are simple `H_n(q)`-modules, pairwise non-isomorphic.

New here is part 2 in this form (`rho_eq_tlEnd_comp`, `tlEquivCentralizer`): the map
`H_n(q) → TL_n`, `σ_i ↦ q − e_i`, is onto with the same kernel as the action on `V^{⊗n}`, and the
image of the action is the commutant of `U_q(sl₂)` by Schur–Weyl duality. The other parts are
`isSemisimpleRing_hecke_generic`, `quantum_schur_weyl_duality_sl2`, `rho_isotypicDecomp`,
`mult_spin`, `isSimpleModule_seminormal` and `seminormal_not_iso`.

## Base ring (§7c)

A field of characteristic `0`, inherited from the parts.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988) 349–383

LaTeX label: `prop:knot-eigenbasis-complete`
-/

namespace QOU.SchurWeyl.QuantumGL

open QOU.SchurWeyl.JimboGL QOU.Mathlib
open QOU.SchurWeyl.QuantumGLRing (sl2GensEnd)
open QOU.SchurWeyl.JimboKernelGeneric (heckeToTLGeneric heckeToTLGeneric_σ jimbo_eq_comp
  tlRep_injective)
open QOU.MathlibExt.TemperleyLieb

variable {K : Type*} [Field K] [CharZero K] (q : K) (hq : q ≠ 0)
  (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ)

omit [CharZero K] in
/-- The two spellings of the Jimbo action for `V = K²` agree. -/
theorem jimbo_two_eq (x : Hecke K q q⁻¹ m) :
    JimboGL.jimbo 2 q hq m x = JimboActionKernel.jimbo q hq m x := by
  have h : JimboGL.jimbo 2 q hq m = JimboActionKernel.jimbo q hq m := by
    apply Hecke.hom_ext
    intro i
    rw [JimboGL.jimbo_σ, JimboActionKernel.jimbo_σ]
    rfl
  rw [h]

include hq2 in
/-- The map `σ_i ↦ q − e_i` from `H_n(q)` to the Temperley–Lieb algebra is onto. -/
theorem heckeToTLGeneric_surjective :
    Function.Surjective (heckeToTLGeneric hq hq2 m) :=
  (JimboKernelGeneric.traceQuotTLEquiv hq hq2 m).surjective.comp
    (JimboKernelGeneric.proj_surjective hq hq2 m)

/-- The Temperley–Lieb algebra acting on `V^{⊗(m+1)}`. -/
noncomputable def tlEnd : TLFin K (q + q⁻¹) m →ₐ[K] Module.End K (TensorSpace K 2 m) :=
  (Matrix.toLinAlgEquiv' (R := K) (n := Fin (m + 1) → Fin 2)).toAlgHom.comp
    (QOU.MathlibExt.TemperleyLiebDimCatalan.tlRep (R := K) q q⁻¹ m (mul_inv_cancel₀ hq))

/-- **The Hecke action factors through the Temperley–Lieb quotient.** -/
theorem rho_eq_tlEnd_comp : rho 2 q hq m = (tlEnd q hq m).comp (heckeToTLGeneric hq hq2 m) := by
  refine AlgHom.ext fun x => ?_
  rw [rho_apply_eq, jimbo_two_eq, jimbo_eq_comp hq hq2 m]
  rfl

include hq2 in
/-- The Temperley–Lieb algebra acts faithfully on `V^{⊗(m+1)}`. -/
theorem tlEnd_injective : Function.Injective (tlEnd q hq m) :=
  (Matrix.toLinAlgEquiv' (R := K) (n := Fin (m + 1) → Fin 2)).injective.comp
    (tlRep_injective hq hq2 m)

include hq2 in
/-- The Temperley–Lieb algebra has the same image as the Hecke algebra: the commutant of
`U_q(sl₂)`. -/
theorem range_tlEnd : (tlEnd q hq m).range = Subalgebra.centralizer K
    (Algebra.adjoin K (sl2GensEnd q q⁻¹ m) : Set (Module.End K (TensorSpace K 2 m))) := by
  rw [← (quantum_schur_weyl_duality_sl2 q hq hq2 m).1.2, rho_eq_tlEnd_comp q hq hq2 m,
    AlgHom.range_comp,
    (AlgHom.range_eq_top _).mpr (heckeToTLGeneric_surjective q hq hq2 m), Algebra.map_top]

/-- **`TL_n(q) ≅ End_{U_q(sl₂)}(V^{⊗n})`**, `n = m + 1`. -/
noncomputable def tlEquivCentralizer :
    TLFin K (q + q⁻¹) m ≃ₐ[K] Subalgebra.centralizer K
      (Algebra.adjoin K (sl2GensEnd q q⁻¹ m) : Set (Module.End K (TensorSpace K 2 m))) :=
  (AlgEquiv.ofInjective (tlEnd q hq m) (tlEnd_injective q hq hq2 m)).trans
    (Subalgebra.equivOfEq _ _ (range_tlEnd q hq hq2 m))

/-- Under `tlEquivCentralizer`, the image of `x ∈ H_n(q)` in `TL_n` is the operator by which `x`
acts on `V^{⊗n}`. -/
theorem tlEquivCentralizer_heckeToTL (x : Hecke K q q⁻¹ m) :
    (tlEquivCentralizer q hq hq2 m (heckeToTLGeneric hq hq2 m x) :
      Module.End K (TensorSpace K 2 m)) = rho 2 q hq m x := by
  rw [rho_eq_tlEnd_comp q hq hq2 m]
  rfl

open scoped Classical in
/-- **The tensor tower decomposes completely** (`n = m + 1`, `V = K²`, `q` not a root of unity).
-/
-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988) 349–383
theorem tensor_tower_decomposition :
    -- `H_n(q)` is semisimple
    IsSemisimpleRing (Hecke K q q⁻¹ m) ∧
    -- the action factors through the quotient `TL_n`, which is the commutant of `U_q(sl₂)`
    (Function.Surjective (heckeToTLGeneric hq hq2 m) ∧
      ∃ φ : TLFin K (q + q⁻¹) m ≃ₐ[K] Subalgebra.centralizer K
          (Algebra.adjoin K (sl2GensEnd q q⁻¹ m) : Set (Module.End K (TensorSpace K 2 m))),
        ∀ x, (φ (heckeToTLGeneric hq hq2 m x) : Module.End K (TensorSpace K 2 m))
          = rho 2 q hq m x) ∧
    -- `V^{⊗n} ≅ ⊕_λ V_λ ⊗ S_λ`, over the `λ` with at most two rows
    (∃ Φ : (Π lam : Nat.Partition (m + 1), StandardYoungTableau (partitionShape lam) →
          mult 2 q hq hq2 m lam) ≃ₗ[K] TensorSpace K 2 m,
        ∀ (x : Hecke K q q⁻¹ m) f, rho 2 q hq m x (Φ f) = Φ (fun lam k =>
          ∑ l, SeminormalRep.seminormalRep q hq hq2 m (partitionShape_card_succ lam) x k l
            • f lam l)) ∧
    (∀ lam, mult 2 q hq hq2 m lam = ⊥ ↔ 2 < (partitionShape lam).colLen 0) ∧
    -- the nonzero `V_λ` are simple and pairwise non-isomorphic over `U_q(sl₂)`
    (∀ lam (x y : mult 2 q hq hq2 m lam), x ≠ 0 →
      ∃ u ∈ Algebra.adjoin K (sl2GensEnd q q⁻¹ m), u x = y ∧
        ∀ mu, mu ≠ lam → ∀ z ∈ mult 2 q hq hq2 m mu, u z = 0) ∧
    -- `V_λ` has spin `(λ₁ − λ₂)/2`
    (∀ lam : Nat.Partition (m + 1), (partitionShape lam).colLen 0 ≤ 2 →
      ∃ v ∈ mult 2 q hq hq2 m lam, v ≠ 0 ∧ QuantumGLRing.raiseEnd q q⁻¹ (m + 1) 0 1 v = 0 ∧
        QuantumGLRing.cartanEnd (QuantumGLRing.kSl2 q⁻¹ q) v
          = q ^ ((partitionShape lam).rowLen 0 - (partitionShape lam).rowLen 1) • v) ∧
    -- the `S_λ` are simple and pairwise non-isomorphic over `H_n(q)`
    (∀ lam, IsSimpleModule (Hecke K q q⁻¹ m)
      (HeckeSimpleModules.SeminormalModule q hq hq2 m lam)) ∧
    ∀ lam mu, lam ≠ mu → IsEmpty (HeckeSimpleModules.SeminormalModule q hq hq2 m lam
      ≃ₗ[Hecke K q q⁻¹ m] HeckeSimpleModules.SeminormalModule q hq hq2 m mu) := by
  obtain ⟨-, h0, h1⟩ := quantum_schur_weyl_duality_sl2 q hq hq2 m
  exact ⟨isSemisimpleRing_hecke_generic q hq hq2 m,
    ⟨heckeToTLGeneric_surjective q hq hq2 m, tlEquivCentralizer q hq hq2 m,
      tlEquivCentralizer_heckeToTL q hq hq2 m⟩,
    ⟨isotypicDecomp 2 q hq hq2 m, rho_isotypicDecomp 2 q hq hq2 m⟩, h0, h1,
    fun lam h => mult_spin q hq hq2 m lam h,
    fun lam => HeckeSimpleModules.isSimpleModule_seminormal q hq hq2 m lam,
    fun _ _ h => HeckeSimpleModules.seminormal_not_iso q hq hq2 m h⟩

end QOU.SchurWeyl.QuantumGL
