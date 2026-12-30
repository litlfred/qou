import CompactQuantumMetrics.OqSU2ObservableUniverse
import QOU.BringsSurface.DescartesTheorem
import QOU.MathlibExt.BringGenus.Coordinate
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed

/-!
# The Bring universe exists

`bring_curve_exists`: over a field `k` of characteristic zero in which every nonconstant polynomial has a root (a
commutative ring with `IsField k`), the function field
of Bring's curve has genus 4 and a faithful action of `S₅`, so the category of the
Descartes theorem is not empty.

`descartes_every_item`: the Descartes theorem for universes over `O_q(SU(2))`, together with the existence of
its Bring object over a nonzero Noetherian ring in which `q = s²` and every `qⁿ - 1` is a unit.
-/

set_option autoImplicit false

open Polynomial Equiv CategoryTheory RiemannRoch RiemannRoch.Hyperelliptic

universe u w w'

namespace QOU.BringsSurface.BringUniverseObject

open DescartesTheorem UniverseGaugeCategory

/-- **Bring's curve is a curve of genus 4 with a faithful action of `S₅`.** -/
theorem bring_curve_exists {k : Type u} [CommRing k] [hc : CharZero k] (hk : IsField k)
    (hroot : ∀ p : k[X], p.degree ≠ 0 → ∃ x, p.IsRoot x) :
    letI := hk.toField
    Nonempty (SymmetricFiveCurve.{u, u} k) := by
  letI := hk.toField
  haveI : CharZero k := hc
  haveI : IsAlgClosed k := IsAlgClosed.of_exists_root k fun p _ hp => hroot p (degree_pos_of_irreducible hp).ne'
  obtain ⟨F, _, _, z, hz⟩ := exists_isBring k
  have h2 : (2 : k) ≠ 0 := two_ne_zero
  have h5 : (5 : k) ≠ 0 := by norm_num
  haveI : NeZero ((5 : ℕ) : k) := ⟨by exact_mod_cast h5⟩
  obtain ⟨ζ, hζ⟩ := HasEnoughRootsOfUnity.exists_primitiveRoot k 5
  obtain ⟨φ, -⟩ := IsBring.autEquivPerm' hz (by norm_num)
  obtain ⟨x, t, hm, -⟩ := hz.exists_model hζ h2 h5
  obtain ⟨i1, i2, i3, i4, i5, i6, i7, -, hg, -⟩ := hm.exists_functionField hζ h2 h5
  exact ⟨{ K := F, genus_eq := hg, ρ := φ.toMonoidHom, faithful := φ.injective }⟩

open AlgebraicSubstrate.OqSU2.Transmutation in
/-- **The Descartes theorem, every item.** (1) Every curve of genus 4 with a faithful `S₅`-action is Bring's
curve, by exactly one equivariant isomorphism, and such a curve exists, with `2 - 2g = -6`. (2) Every
equivariant map of base curves lifts to a morphism, any two lifts are gauge equivalent, every object is
terminal in the category of gauge classes, and such an object exists. (3) No object is terminal in the
category itself. (4) Over a nonzero Noetherian ring in which every `qⁿ - 1` is a unit, `q = s²`, the comodules
of `O_q(SU(2))` are an observable universe with fundamental object `R²`. -/
theorem descartes_every_item {k : Type u} [CommRing k] [hc : CharZero k] (hk : IsField k)
    (hroot : ∀ p : k[X], p.degree ≠ 0 → ∃ x, p.IsRoot x) :
    letI := hk.toField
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
  letI := hk.toField
  haveI : CharZero k := hc
  haveI : IsAlgClosed k := IsAlgClosed.of_exists_root k fun p _ hp => hroot p (degree_pos_of_irreducible hp).ne'
  have curve := bring_curve_exists hk hroot
  refine ⟨⟨descartes_base_curve, curve, fun X => by rw [X.genus_eq]; norm_num⟩,
    fun {R} _ _ {q} _ => ?_, fun {R} _ _ _ s hq =>
      ⟨hq 2 two_pos, rfl, rfl, rfl, rfl, rfl⟩⟩
  obtain ⟨-, ⟨a, b, c⟩, d⟩ := descartes_universes (k := k) (R := R) (q := q)
  exact ⟨a, b, c, d, curve.map fun C => ⟨C⟩⟩

end QOU.BringsSurface.BringUniverseObject
