import CompactQuantumMetrics.OqSU2ObservableUniverse
import QOU.BringsSurface.DescartesTheorem

/-!
# The Bring universe exists

`bring_curve_exists`: over an algebraically closed field of characteristic zero the function field
`k(x)(t)`, `t⁵ x² (x - 1) = -(x + 1)`, has genus 4 and a faithful action of `S₅`, so the category of the
Descartes theorem is not empty.

`descartes_every_item`: the Descartes theorem for universes over `O_q(SU(2))`, together with the existence of
its Bring object over a nonzero Noetherian ring in which `q = s²` and every `qⁿ - 1` is a unit.
-/

set_option autoImplicit false

open Polynomial Equiv CategoryTheory RiemannRoch RiemannRoch.Hyperelliptic

universe u w w'

namespace QOU.BringsSurface.BringUniverseObject

open DescartesTheorem UniverseGaugeCategory

/-- The function field `k(x)(t)` with `t⁵ x² (x - 1) = -(x + 1)`. -/
theorem exists_model (k : Type u) [Field k] :
    ∃ (F : Type u) (_ : Field F) (_ : Algebra k F) (x t : F), IsBringModel k x t := by
  haveI : Fact (Irreducible (X ^ 5 - C (bringFun k))) := ⟨irreducible_bring k⟩
  let F := AdjoinRoot (X ^ 5 - C (bringFun k))
  letI : Algebra k F := ((algebraMap (RatFunc k) F).comp (algebraMap k (RatFunc k))).toAlgebra
  haveI : IsScalarTower k (RatFunc k) F := IsScalarTower.of_algebraMap_eq fun _ => rfl
  let j := algebraMap (RatFunc k) F
  let t : F := AdjoinRoot.root _
  have ht : t ^ 5 = j (bringFun k) := by
    have h := AdjoinRoot.eval₂_root (X ^ 5 - C (bringFun k))
    rw [eval₂_sub, eval₂_X_pow, eval₂_C] at h
    exact sub_eq_zero.1 h
  refine ⟨F, inferInstance, inferInstance, j RatFunc.X, t, ?_, ?_, ?_⟩
  · exact (transcendental_algebraMap_iff j.injective).2 RatFunc.transcendental_X
  · rw [ht, ← map_one j, ← map_sub, ← map_pow, ← map_mul, ← map_mul, bringFun_mul, map_neg, map_add]
  · rw [eq_top_iff]
    set E := IntermediateField.adjoin k {j RatFunc.X, t} with hE
    have hx : j RatFunc.X ∈ E := IntermediateField.subset_adjoin _ _ (by simp)
    have htE : t ∈ E := IntermediateField.subset_adjoin _ _ (by simp)
    have hp : ∀ p : k[X], j (algebraMap k[X] (RatFunc k) p) ∈ E := fun p => by
      induction p using Polynomial.induction_on' with
      | add p q hp hq => rw [map_add, map_add]; exact add_mem hp hq
      | monomial n a =>
        rw [← C_mul_X_pow_eq_monomial, map_mul, map_mul, map_pow, map_pow, RatFunc.algebraMap_X]
        refine mul_mem ?_ (pow_mem hx n)
        rw [RatFunc.algebraMap_C]
        exact E.algebraMap_mem a
    have hr : ∀ r : RatFunc k, j r ∈ E := fun r => by
      rw [← RatFunc.num_div_denom r, map_div₀]
      exact div_mem (hp _) (hp _)
    intro y _
    induction y using AdjoinRoot.induction_on with
    | ih p =>
      induction p using Polynomial.induction_on' with
      | add p q hp hq => rw [map_add]; exact add_mem (hp trivial) (hq trivial)
      | monomial n a =>
        rw [← C_mul_X_pow_eq_monomial, map_mul, map_pow, AdjoinRoot.mk_C, AdjoinRoot.mk_X]
        exact mul_mem (hr a) (pow_mem htE n)

/-- **Bring's curve is a curve of genus 4 with a faithful action of `S₅`.** -/
theorem bring_curve_exists (k : Type u) [Field k] [IsAlgClosed k] [CharZero k] :
    Nonempty (SymmetricFiveCurve.{u, u} k) := by
  obtain ⟨F, _, _, x, t, hm⟩ := exists_model k
  have h2 : (2 : k) ≠ 0 := two_ne_zero
  have h3 : (3 : k) ≠ 0 := three_ne_zero
  have h5 : (5 : k) ≠ 0 := by norm_num
  haveI : NeZero ((5 : ℕ) : k) := ⟨by exact_mod_cast h5⟩
  obtain ⟨ζ, hζ⟩ := HasEnoughRootsOfUnity.exists_primitiveRoot k 5
  obtain ⟨φ, -⟩ := IsBring.autEquivPerm' (hm.isBring hζ h2 h3 h5) (by norm_num)
  obtain ⟨i1, i2, i3, i4, i5, i6, i7, -, hg, -⟩ := hm.exists_functionField hζ h2 h5
  exact ⟨{ K := F, genus_eq := hg, ρ := φ.toMonoidHom, faithful := φ.injective }⟩

open AlgebraicSubstrate.OqSU2.Transmutation in
/-- **The Descartes theorem, every item.** (1) Every curve of genus 4 with a faithful `S₅`-action is Bring's
curve, by exactly one equivariant isomorphism, and such a curve exists, with `2 - 2g = -6`. (2) Every
equivariant map of base curves lifts to a morphism, any two lifts are gauge equivalent, every object is
terminal in the category of gauge classes, and such an object exists. (3) No object is terminal in the
category itself. (4) Over a nonzero Noetherian ring in which every `qⁿ - 1` is a unit, `q = s²`, the comodules
of `O_q(SU(2))` are an observable universe with fundamental object `R²`. -/
theorem descartes_every_item {k : Type u} [Field k] [IsAlgClosed k] [CharZero k] :
    ((∀ X Y : SymmetricFiveCurve.{u, u} k,
      (∃! e : Y.K ≃ₐ[k] X.K, ∀ π x, e (Y.ρ π x) = X.ρ π (e x)) ∧
        ∃ z : Fin 5 → X.K, IsBring k z ∧ ∀ π i j, X.ρ π (z i / z j) = z (π i) / z (π j)) ∧
      Nonempty (SymmetricFiveCurve.{u, u} k) ∧
      ∀ X : SymmetricFiveCurve.{u, u} k, 2 - 2 * (genus k X.K : ℤ) = -6) ∧
    (∀ {R : Type w} [CommRing R] [Nontrivial R] {q : Rˣ} [Fact (IsUnit ((q : R) ^ 2 - 1))],
      (∀ (X Y : Universe (SymmetricFiveCurve.{u, u} k) q) (m : X.base ⟶ Y.base),
        ∃ f : X ⟶ Y, Universe.Hom.onBase f = m) ∧
      (∀ (X Y : Universe (SymmetricFiveCurve.{u, u} k) q) (f f' : X ⟶ Y),
        Universe.Hom.onBase f = Universe.Hom.onBase f' → gaugeRel f f') ∧
      (∀ Y : Universe (SymmetricFiveCurve.{u, u} k) q,
        Nonempty (Limits.IsTerminal ((Quotient.functor gaugeRel).obj Y))) ∧
      (∀ X : Universe (SymmetricFiveCurve.{u, u} k) q, IsEmpty (Limits.IsTerminal X)) ∧
      Nonempty (Universe (SymmetricFiveCurve.{u, u} k) q)) ∧
    ∀ {R : Type w} [CommRing R] [Nontrivial R] [IsNoetherianRing R] (s : Rˣ)
      (hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Rˣ) : R) ^ n - 1)),
      IsUnit (((s ^ 2 : Rˣ) : R) ^ 2 - 1) ∧
      (qouModel hq).toQUModel = quModel (isHaar_haarState hq) ∧
      (quModel (isHaar_haarState hq)).transcribedHopfHaar.obj = aObj s ∧
      (qouModel hq).fundamentalSource = vObj s ∧ (qouModel hq).exteriorSquareProj = capC s ∧
      (qouModel hq).twistScalar = (s : R) ^ 3 := by
  refine ⟨⟨descartes_base_curve, bring_curve_exists k, fun X => by rw [X.genus_eq]; norm_num⟩,
    fun {R} _ _ {q} _ => ?_, fun {R} _ _ _ s hq =>
      ⟨hq 2 two_pos, rfl, rfl, rfl, rfl, rfl⟩⟩
  obtain ⟨-, ⟨a, b, c⟩, d⟩ := descartes_universes (k := k) (R := R) (q := q)
  exact ⟨a, b, c, d, (bring_curve_exists k).map fun C => ⟨C⟩⟩

end QOU.BringsSurface.BringUniverseObject
