import CompactQuantumMetrics.OqSLGaugeRigid
import MathlibExt.BilinearFormHopf
import MathlibExt.TorusGaugeCounterexample

/-!
# Universes over any Hopf algebra

`𝓑` is any category, for instance the curves of genus 4 with a faithful action of `S₅`. An object is an
object of `𝓑` together with a member of a family of bialgebras over a commutative ring `R`, for instance
Hopf algebras, each with a comodule whose coefficients generate it. A morphism is a morphism of `𝓑` and an
algebra map in the other direction that covers an allowed isomorphism of the comodules
(`MathlibExt.GaugeTerminal`).

`universes_over_hopf_algebras`: when morphisms of `𝓑` lift, and when the lifts are gauge equivalent; when an
object is terminal up to gauge; the condition on one bialgebra; and the three cases `O_q(SL_n)`, the Hopf
algebras of bilinear forms, and the torus. If every object of `𝓑` is terminal, as for the curves
(`QOU.BringsSurface.DescartesTheorem.isTerminal_curve`), the condition on the base always holds
(`isTerminal_gauge_iff_of_base`).

LaTeX label: `thm:descartes-hopf-algebras`
-/

set_option autoImplicit false

open CategoryTheory MathlibExt.FundamentalComoduleMaps
  MathlibExt.FundamentalComoduleMaps.GeneratedBialgebra QOU.AlgebraicSubstrate.OqMat
  MathlibExt.BilinearFormHopf MathlibExt.TorusGaugeCounterexample

universe u₁ v₁ v w i r

namespace QOU.AlgebraicSubstrate.UniversesOverHopfAlgebras

variable {𝓑 : Type u₁} [Category.{v₁} 𝓑] {R : Type r} [CommRing R]

/-- **Terminal universes when every base is terminal.** -/
theorem isTerminal_gauge_iff_of_base (h𝓑 : ∀ b : 𝓑, Nonempty (Limits.IsTerminal b))
    {F : Family.{r, v, w, i} R} (Y : Pair 𝓑 F) :
    Nonempty (Limits.IsTerminal ((Quotient.functor gaugeRel).obj Y)) ↔
      ∀ a : F.ι, (∃ φ : (F.H Y.idx).A →ₐ[R] (F.H a).A, F.IsMap φ) ∧ F.GaugeRigid Y.idx a := by
  rw [nonempty_isTerminal_gauge_iff]
  exact and_iff_right (h𝓑 Y.base)

variable (𝓑 R)

set_option backward.isDefEq.respectTransparency false in
/-- **The Descartes theorem over any Hopf algebra.** `R` is a commutative ring and `𝓑` any category.

(1) A morphism of `𝓑` lifts exactly when the bialgebras have a map, and its lifts are gauge equivalent
exactly when any two of these maps differ by a conjugation. (2) An object is terminal up to gauge exactly
when its base is terminal and both hold for every member of the family. (3) For one bialgebra the condition
is that every allowed automorphism of the comodule that is covered by an algebra map is a point followed by
an automorphism of the comodule. (4) Over `O_q(SL_n)`, `q² − 1` a unit, every object with terminal base is
terminal up to gauge, and for `n ≥ 2` and `R ≠ 0` none is terminal. (5) Over the Hopf algebras of bilinear
forms `E a` on finitely generated projective modules `V a`, with `V a → (V a)*` bijective, an object with
terminal base is terminal up to gauge exactly when its form is isometric to every form of the family.
(6) Over the torus with the comodule `t ⊕ t⁻¹` and `R ≠ 0`, no object is terminal up to gauge. -/
theorem universes_over_hopf_algebras :
    (∀ (F : Family.{r, v, w, i} R) (X Y : Pair 𝓑 F) (m : X.base ⟶ Y.base),
      ((∃ f : X ⟶ Y, Pair.Hom.onBase f = m) ↔
        ∃ φ : (F.H Y.idx).A →ₐ[R] (F.H X.idx).A, F.IsMap φ) ∧
      ((∀ f f' : X ⟶ Y, Pair.Hom.onBase f = m → Pair.Hom.onBase f' = m → gaugeRel f f') ↔
        F.GaugeRigid Y.idx X.idx)) ∧
    (∀ (F : Family.{r, v, w, i} R) (Y : Pair 𝓑 F),
      Nonempty (Limits.IsTerminal ((Quotient.functor gaugeRel).obj Y)) ↔
        Nonempty (Limits.IsTerminal Y.base) ∧
          ∀ a : F.ι, (∃ φ : (F.H Y.idx).A →ₐ[R] (F.H a).A, F.IsMap φ) ∧ F.GaugeRigid Y.idx a) ∧
    (∀ (F : Family.{r, v, w, i} R) (a : F.ι), F.GaugeRigid a a ↔
      ∀ g : (F.H a).V ≃ₗ[R] (F.H a).V, F.Allowed g → (∃ φ, Covers φ g) →
        ∃ (P : (F.H a).Point) (c : (F.H a).V ≃ₗ[R] (F.H a).V),
          Covers (AlgHom.id R (F.H a).A) c ∧ g = P.act.trans c) ∧
    (∀ (q : Rˣ) (n : ℕ), IsUnit ((q : R) ^ 2 - 1) → ∀ Y : Pair 𝓑 (slFamily q n),
      (Nonempty (Limits.IsTerminal Y.base) →
        Nonempty (Limits.IsTerminal ((Quotient.functor gaugeRel).obj Y))) ∧
          (Nontrivial R → 2 ≤ n → IsEmpty (Limits.IsTerminal Y))) ∧
    (∀ (ι : Type i) (V : ι → Type w) [∀ a, AddCommGroup (V a)] [∀ a, Module R (V a)]
      [∀ a, Module.Finite R (V a)] [∀ a, Module.Projective R (V a)]
      (E : ∀ a, V a →ₗ[R] V a →ₗ[R] R) (hE : ∀ a, Function.Bijective (E a))
      (Y : Pair 𝓑 (formFamily fun a => DualForm.ofBijective (E a) (hE a))),
        Nonempty (Limits.IsTerminal ((Quotient.functor gaugeRel).obj Y)) ↔
          Nonempty (Limits.IsTerminal Y.base) ∧
            ∀ a : ι, ∃ g : V Y.idx ≃ₗ[R] V a, ∀ x y, E a (g x) (g y) = E Y.idx x y) ∧
    (Nontrivial R → ∀ Y : Pair 𝓑 (torusFamily R),
      IsEmpty (Limits.IsTerminal ((Quotient.functor gaugeRel).obj Y))) := by
  refine ⟨fun F X Y m => ⟨exists_lift_iff X Y m, lift_unique_iff X Y m⟩,
    fun F Y => nonempty_isTerminal_gauge_iff Y, fun F a => gaugeRigid_iff a,
    fun q n hq Y => ⟨sl_isTerminal hq Y, fun _ hn => sl_not_isTerminal hq hn Y⟩,
    fun ι V _ _ _ _ E hE Y => ?_, fun _ Y => torus_not_isTerminal R Y⟩
  refine (isTerminal_form_iff _ Y).trans ?_
  simp only [DualForm.ofBijective_E]

end QOU.AlgebraicSubstrate.UniversesOverHopfAlgebras
