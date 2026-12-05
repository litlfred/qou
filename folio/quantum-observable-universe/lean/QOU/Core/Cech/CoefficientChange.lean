import MathlibExt.CechColimitConverse
import MathlibExt.CechChernClass

/-!
# Čech 2-cocycles: change of coefficients

Pushing a Čech 2-cocycle, and its class in the colimit `Ȟ²`, forward along a
morphism of presheaves of groups `φ : 𝒜 ⟶ 𝒜'` on any category. This is pure
algebra (naturality of `φ` and `φ` a group map); no topology, no analysis.

Extracted from `QOU.Transcendental.BraidKnotOctonion.CechKummerSurface` by the
per-theorem transcendental strangler (owner 2026-12-04, bean `qou-tnz4`). The
declarations keep their names and namespace (`QOU.CentralExtension.CechGerbe`),
so dot notation and every reference still resolve. The Kummer specialisation
(`U(1)`, `μₙ ⊂ U(1)`, the Chern class) stays in the source file.

* `TwoCocycle.map`, `TwoCocycle.Rel.map`: pushforward of cocycles and of the
  cohomology relation.
* `CoverCocycle.map`, `CechH2.map`, `CechH2.map_cechClass`, `CechH2.map_one`:
  pushforward on the colimit `Ȟ²`.

No `sorry`, no axiom, no empirical input.
-/

universe w' w v u

open CategoryTheory Opposite

namespace QOU.CentralExtension.CechGerbe

variable {C : Type u} [Category.{v} C]

/-! ### Change of coefficients -/

section Map

variable {I : Type w'} {U : I → C} {𝒜 𝒜' : Cᵒᵖ ⥤ GrpCat.{w}} (φ : 𝒜 ⟶ 𝒜')

/-- Two 2-cocycles with the same underlying cochain are equal. -/
theorem TwoCocycle.ext_cochain {c d : TwoCocycle U 𝒜} (h : c.toTwoCochain = d.toTwoCochain) :
    c = d := by
  cases c; cases d; subst h; rfl

/-- Push a 2-cocycle forward along a morphism of presheaves of groups. -/
def TwoCocycle.map (c : TwoCocycle U 𝒜) : TwoCocycle U 𝒜' where
  ev i j k _ a b d := φ.app _ (c.ev i j k a b d)
  ev_precomp i j k T T' g a b d := by
    rw [← NatTrans.naturality_apply, TwoCochain.ev_precomp]
  cocycle i j k l _ a b d e := by
    rw [← map_mul, ← map_mul, c.cocycle]

@[simp] theorem TwoCocycle.map_ev (c : TwoCocycle U 𝒜) (i j k : I) ⦃T : C⦄
    (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k) :
    (c.map φ).ev i j k a b d = φ.app _ (c.ev i j k a b d) := rfl

theorem TwoCocycle.one_map : (TwoCocycle.one : TwoCocycle U 𝒜).map φ = TwoCocycle.one := by
  apply TwoCocycle.ext_cochain
  ext i j k T a b d
  exact map_one _

/-- Cohomologous cocycles push forward to cohomologous cocycles. -/
theorem TwoCocycle.Rel.map {c₁ c₂ : TwoCocycle U 𝒜} (h : TwoCocycle.Rel c₁ c₂) :
    TwoCocycle.Rel (c₁.map φ) (c₂.map φ) := by
  obtain ⟨α, hα⟩ := h
  refine ⟨mapOneCochain φ α, fun i j k T a b d => ?_⟩
  simp only [TwoCocycle.map_ev, hα, map_mul, map_inv]
  rfl

end Map

section ColimitMap

variable {X : C} {𝒜 𝒜' : Cᵒᵖ ⥤ GrpCat.{w}} {Cov : Cover.{w'} X → Prop} (φ : 𝒜 ⟶ 𝒜')

/-- Push a cocycle on an admissible cover forward. -/
def CoverCocycle.map (x : CoverCocycle 𝒜 Cov) : CoverCocycle 𝒜' Cov :=
  ⟨x.cov, x.adm, x.c.map φ⟩

/-- **Change of coefficients on the colimit `Ȟ²`.** It is well defined because
pushing forward commutes with refinement (definitionally) and preserves the
cohomology relation (`TwoCocycle.Rel.map`). -/
def CechH2.map : CechH2 𝒜 Cov → CechH2 𝒜' Cov :=
  Quot.lift (fun x => Quot.mk _ (x.map φ)) (fun x y h => by
    cases h with
    | refine x 𝒱 h𝒱 ρ => exact Quot.sound (CoverCocycle.Step.refine (x.map φ) 𝒱 h𝒱 ρ)
    | coh 𝒰 h𝒰 c₁ c₂ h => exact Quot.sound (CoverCocycle.Step.coh 𝒰 h𝒰 _ _ (h.map φ)))

@[simp] theorem CechH2.map_cechClass (𝒰 : Cover.{w'} X) (h𝒰 : Cov 𝒰) (c : TwoCocycle 𝒰.obj 𝒜) :
    CechH2.map φ (cechClass 𝒰 h𝒰 c) = cechClass 𝒰 h𝒰 (c.map φ) := rfl

theorem CechH2.map_one (𝒰 : Cover.{w'} X) (h𝒰 : Cov 𝒰) :
    CechH2.map φ (cechClass 𝒰 h𝒰 (TwoCocycle.one : TwoCocycle 𝒰.obj 𝒜)) =
      cechClass 𝒰 h𝒰 TwoCocycle.one := by
  rw [CechH2.map_cechClass, TwoCocycle.one_map]

end ColimitMap

end QOU.CentralExtension.CechGerbe
