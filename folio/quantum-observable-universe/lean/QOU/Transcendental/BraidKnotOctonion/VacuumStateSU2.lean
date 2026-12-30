import QOU.Transcendental.BraidKnotOctonion.HaarMeanSU2
import BraidKnotOctonion.SU2VacuumOperators

/-!
# The vacuum state for `SU(2)`: every item

The algebra is in `MathlibExt/VacuumFunctional.lean`, `BraidKnotOctonion/SL2VacuumFunctional.lean` and
`BraidKnotOctonion/SU2VacuumOperators.lean`. The Haar measure gives the second functional, and the independence of the matrix coefficients.

Archimedean step: T3 `vacuum_state_every_item`
-/

set_option autoImplicit false

open MeasureTheory
open scoped TensorProduct

attribute [local instance 100] LieRing.ofAssociativeRing

namespace QOU.BraidKnot.SU2Vacuum

open SL2Coordinate hiding tower
open SU2PeterWeyl SL2Vacuum SL2BraneTower TangentAlgebra MathlibExt.VacuumFunctional MathlibExt.AffineGroupPoints
  MathlibExt.CosemisimpleIntegral MathlibExt.MatrixCoefficients

universe u

set_option maxHeartbeats 1000000 in
set_option synthInstance.maxHeartbeats 200000 in
/-- **The vacuum state for `SU(2)`, every item.** The levels `Aₙ` are `(tower (hopfO R) n).carrier`, `A₀ = O R`, over every commutative
ring `R`; `S3` is the group of unit quaternions and `quat` its isomorphism with `SU(2)`; `toFun quat f` is the function on `S3` given by
`f ∈ O ℂ`, and `Vs n` is the space of `V(n)`, the representation of spin `n / 2`. -/
theorem vacuum_state_every_item [MeasurableSpace S3] [BorelSpace S3] (μ : Measure S3) [μ.IsHaarMeasure] [IsProbabilityMeasure μ] :
    (∀ (R : Type u) [CommRing R],
      -- THE FUNCTIONAL `φₙ(α) = ε(α(1))`; `desc α = r α ℓ`. It is compatible with descent, and determined by the part at level `0`
      ((∀ n α, phi R (tower (hopfO R) n).carrier α = Coalgebra.counit (R := R) (α 1)) ∧
        (∀ n α, phi R (tower (hopfO R) n).carrier (desc (hopfO R) n α) = phi R (tower (hopfO R) (n + 1)).carrier α) ∧
        (∀ ψ : ∀ n, Module.End R (tower (hopfO R) n).carrier → R, (∀ n α, ψ n (desc (hopfO R) n α) = ψ (n + 1) α) →
          ψ 0 = phi R (tower (hopfO R) 0).carrier → ∀ n α, ψ n α = phi R (tower (hopfO R) n).carrier α) ∧
        -- VALUES: the identity, multiplications, derivations, the enveloping algebra of a Lie algebra of derivations
        (∀ n, phi R (tower (hopfO R) n).carrier LinearMap.id = 1) ∧
        (∀ n f, phi R (tower (hopfO R) n).carrier (LinearMap.mulLeft R f) = Coalgebra.counit (R := R) f) ∧
        (∀ n (D : Derivation R (tower (hopfO R) n).carrier (tower (hopfO R) n).carrier),
          phi R (tower (hopfO R) n).carrier D.toLinearMap = 0) ∧
        (∀ n (g : Type u) [LieRing g] [LieAlgebra R g]
          (ρ : g →ₗ⁅R⁆ Derivation R (tower (hopfO R) n).carrier (tower (hopfO R) n).carrier)
          (ρ' : g →ₗ⁅R⁆ Module.End R (tower (hopfO R) n).carrier), (∀ X, ρ' X = (ρ X).toLinearMap) →
          ∀ w, phi R (tower (hopfO R) n).carrier (UniversalEnvelopingAlgebra.lift R ρ' w) =
            UniversalEnvelopingAlgebra.lift R (0 : g →ₗ⁅R⁆ R) w) ∧
        -- INVARIANCE under conjugation by every point `p` of every level; under translation by `p` only for `p = 1`
        (∀ n (p : Pts R (tower (hopfO R) n).carrier R) α, phi R (tower (hopfO R) n).carrier (adE (cjE p) α) =
          phi R (tower (hopfO R) n).carrier α) ∧
        ∀ n (p : Pts R (tower (hopfO R) n).carrier R),
          ((∀ α, phi R (tower (hopfO R) n).carrier (adE (rtE p) α) = phi R (tower (hopfO R) n).carrier α) ↔ p = 1) ∧
          ((∀ α, phi R (tower (hopfO R) n).carrier (adE (ltE p) α) = phi R (tower (hopfO R) n).carrier α) ↔ p = 1)) ∧
      -- LEVEL 0: values at the identity element; conjugation and translations of functions; the character `χ = a + d`
      ((∀ α, phi R (O R) α = ev (1 : SL2 R) (α 1)) ∧ (∀ f : O R, phi R (O R) (LinearMap.mulLeft R f) = ev (1 : SL2 R) f) ∧
        (∀ (g h : SL2 R) (f : O R), ev h (cj (pts g) f) = ev (g⁻¹ * h * g) f ∧ ev h (rt (pts g) f) = ev (h * g) f ∧
          ev h (lt (pts g) f) = ev (g * h) f) ∧
        phi R (O R) (LinearMap.mulLeft R (chi R)) = 2 ∧
        ∀ p : Pts R (O R) R, adE (cjE p) (LinearMap.mulLeft R (chi R)) = LinearMap.mulLeft R (chi R)) ∧
      -- THE SECOND FUNCTIONAL `hₙ(α) = h(rₙ(α(1)))` of the Haar integral `h`, which exists exactly when the positive integers are units
      (((∃ h : O R →ₗ[R] R, IsIntegral₂ h ∧ h 1 = 1) ↔ ∀ n : ℕ, IsUnit ((n + 1 : ℕ) : R)) ∧
        (∀ h h' : O R →ₗ[R] R, IsIntegral₂ h → IsIntegral₂ h' → h 1 = 1 → h' 1 = 1 → h = h') ∧
        ∀ h : O R →ₗ[R] R, IsIntegral₂ h → h 1 = 1 → ∃ H : ∀ n, Module.End R (tower (hopfO R) n).carrier →ₗ[R] R,
          (∀ α : Module.End R (O R), H 0 α = h (α 1)) ∧ (∀ n, H n LinearMap.id = 1) ∧
          (∀ n α, H n (desc (hopfO R) n α) = H (n + 1) α) ∧
          (∀ n (p : Pts R (O R) R) α, H n (adE (cjE (comap (toZero (hopfO R) n) p)) α) = H n α) ∧
          H 0 (LinearMap.mulLeft R (chi R)) = 0) ∧
      -- OPERATORS THAT COMMUTE WITH BOTH COMULTIPLICATIONS: the scalars on `1` and on `a, b, c, d` are two different functionals
      ((∀ α : Module.End R (O R), MathlibExt.TangentDerivations.LeftInvariant (R := R) α →
          (Coalgebra.comul ∘ₗ α = α.rTensor (O R) ∘ₗ Coalgebra.comul (R := R)) →
          α 1 = phi R (O R) α • 1 ∧ ∀ i, α (x i) = Coalgebra.counit (R := R) (α (x 0)) • x i) ∧
        (MathlibExt.TangentDerivations.LeftInvariant (R := R) (LinearMap.id : Module.End R (O R)) ∧
          phi R (O R) LinearMap.id = 1 ∧ Coalgebra.counit (R := R) ((LinearMap.id : Module.End R (O R)) (x 0)) = 1) ∧
        ∀ h : O R →ₗ[R] R, IsIntegral₂ h → h 1 = 1 → ∃ α : Module.End R (O R), (∀ f, α f = h f • 1) ∧
          MathlibExt.TangentDerivations.LeftInvariant (R := R) α ∧
          (Coalgebra.comul ∘ₗ α = α.rTensor (O R) ∘ₗ Coalgebra.comul (R := R)) ∧ phi R (O R) α = 1 ∧
          Coalgebra.counit (R := R) (α (x 0)) = 0)) ∧
    -- `SU(2)`: `φ(α) = (α(1))(e)`, and the normalised Haar measure is the integral `h` of the second functional
    ((∀ α, phi ℂ (O ℂ) α = toFun quat (α 1) 1) ∧ Function.Injective (toFun quat) ∧
      ∃ h : O ℂ →ₗ[ℂ] ℂ, (∀ f, h f = ∫ p, toFun quat f p ∂μ) ∧ IsIntegral₂ h ∧ h 1 = 1 ∧ h (chi ℂ) = 0) ∧
    -- SCHUR'S LEMMA: the operators that commute with left and right translations are the families of scalars `lₙ` on `V(n) ⊗ V(n)*`,
    -- all families occur, and `φ` is `l ↦ l₀`
    ∃ e : (ℕ → ℂ) →ₐ[ℂ] Module.End ℂ (Subalgebra.toSubmodule (coord quat)), Function.Injective e ∧
      (∀ α, Commutes (Subalgebra.toSubmodule (coord quat)) α ↔ α ∈ e.range) ∧
      (∀ l n (s : Vs n ⊗[ℂ] Module.Dual ℂ (Vs n)) (f : Subalgebra.toSubmodule (coord quat)), f.1 = coeffN quat n s → e l f = l n • f) ∧
      ∀ l, (e l ⟨1, one_mem (coord quat)⟩).1 1 = l 0 := by
  obtain ⟨H, h1, h2, h3, P, hP⟩ := haar_mean μ
  obtain ⟨f1, f2⟩ := fun_items P quat_mem quat_surj hP H
  obtain ⟨p1, p2⟩ := peter_weyl P quat_mem quat_surj hP H
  have m : ∀ f, toFun quat f ∈ coord quat := fun f => f2 ▸ ⟨f, rfl⟩
  let h : O ℂ →ₗ[ℂ] ℂ :=
    { toFun := fun f => ∫ p, toFun quat f p ∂μ
      map_add' := fun f g => by rw [map_add]; exact H.add _ (m f) _ (m g)
      map_smul' := fun c f => by rw [map_smul]; exact H.smul c _ (m f) }
  have n1 : h 1 = 1 := by
    change ∫ p, toFun quat 1 p ∂μ = 1
    rw [map_one]; exact H.one
  have i : IsIntegral₂ h := integral_of_left_invariant f1 h n1 fun g f => by
    refine Eq.trans ?_ (H.left g _ (m f))
    change ∫ p, toFun quat (lt (pts (quat g)) f) p ∂μ = ∫ p, toFun quat f (g * p) ∂μ
    refine congrArg (fun F : S3 → ℂ => ∫ p, F p ∂μ) (funext fun p => ?_)
    rw [toFun_apply, toFun_apply, ev_lt, map_mul]
  refine ⟨fun R _ => ⟨vacuum_every_item (hopfO R), level_zero_items R, haar_items R, bi_invariant_items R⟩,
    ⟨fun α => ?_, f1, h, fun _ => rfl, i, n1, ?_⟩, operator_items p1 p2⟩
  · exact ((level_zero_items ℂ).1 α).trans (congrArg (fun u => ev u (α 1)) (map_one quat).symm)
  · rw [chi, map_add, (SL2Haar.haar_every_item ℂ).2.2 h i, (SL2Haar.haar_every_item ℂ).2.2 h i, add_zero]

end QOU.BraidKnot.SU2Vacuum
