import Mathlib.CategoryTheory.Action
import Mathlib.GroupTheory.GroupAction.ConjAct
import Mathlib.Tactic.NoncommRing
import HeckeTemperleyLieb.GaugeHeckeBraidThreeFaithful

/-!
# Faithful realisations of a conjugation groupoid

The states of the conjugation groupoid of a group `G` are the elements of `G`; an arrow from
`x` to `y` is an element `g` with `g x g⁻¹ = y`. The automorphisms of a state are its
centraliser, and the automorphisms of the state `1` are all of `G`.

* `realization_iff`: every automorphism monoid of the conjugation groupoid embeds in a monoid `H`
  if and only if `G` embeds in `H`. One embedding decides all states.
* `braidThree_realization`: for `G = B₃` and `H = H₃(q)` over `ℤ[q, q⁻¹]` this holds, by
  `heckeBraidThree_injective`.
* `cornerHom`: an injective multiplicative map `φ` into a ring that need not send `1` to `1`
  gives the injective monoid homomorphism `g ↦ φ g + (1 - φ 1)`. So a monoid that embeds in one
  block of an algebra embeds in the algebra.

-- Ref: [leitner2026] conj:gauge-hecke-realization
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.ConjugationGroupoid

open CategoryTheory

/-- The conjugation groupoid of `G`: states are elements, arrows are conjugations. -/
abbrev ConjGroupoid (G : Type*) [Group G] : Type _ := ActionCategory (ConjAct G) G

section Realization

variable {G H : Type*} [Group G] [Monoid H]

/-- The state `x`. -/
def state (x : G) : ConjGroupoid G := ActionCategory.objEquiv (ConjAct G) G x

/-- The conjugating element of an automorphism, as a homomorphism to `G`. -/
def autToGroup (X : ConjGroupoid G) : End X →* G where
  toFun f := ConjAct.ofConjAct f.asHom.hom
  map_one' := rfl
  map_mul' _ _ := rfl

theorem autToGroup_injective (X : ConjGroupoid G) : Function.Injective (autToGroup X) :=
  fun _ _ h => End.ext (Functor.Elements.Hom.ext h)

/-- Every element of `G` fixes the state `1`. -/
def groupToAut : G →* End (state (1 : G)) where
  toFun g := .of (Functor.Elements.homMk (ConjAct.toConjAct g) (by
    change ConjAct.toConjAct g • (1 : G) = 1
    rw [ConjAct.smul_def]; simp))
  map_one' := rfl
  map_mul' _ _ := rfl

theorem groupToAut_injective : Function.Injective (groupToAut (G := G)) :=
  fun _ _ h => congrArg (autToGroup (state (1 : G))) h

/-- **One embedding decides all states.** Every automorphism monoid of the conjugation groupoid of
`G` embeds in `H` if and only if `G` does. -/
theorem realization_iff :
    (∀ X : ConjGroupoid G, ∃ Φ : End X →* H, Function.Injective Φ) ↔
      ∃ Φ : G →* H, Function.Injective Φ := by
  constructor
  · intro h
    obtain ⟨Φ, hΦ⟩ := h (state 1)
    exact ⟨Φ.comp groupToAut, hΦ.comp groupToAut_injective⟩
  · rintro ⟨Φ, hΦ⟩ X
    exact ⟨Φ.comp (autToGroup X), hΦ.comp (autToGroup_injective X)⟩

end Realization

/-- **The three-strand case.** Every automorphism monoid of the conjugation groupoid of `B₃`
embeds in the multiplicative monoid of `H₃(q)` over `ℤ[q, q⁻¹]`. -/
theorem braidThree_realization :
    ∀ X : ConjGroupoid (MathlibExt.Braid.BraidGroup 2),
      ∃ Φ : End X →* GaugeHeckeBraidThree.H3, Function.Injective Φ :=
  realization_iff.2 ⟨(Units.coeHom _).comp GaugeHeckeBraidThree.hecke,
    Units.val_injective.comp GaugeHeckeBraidThree.heckeBraidThree_injective⟩

section Corner

variable {M A : Type*} [Monoid M] [Ring A]

/-- Complete a multiplicative map `φ` by the complementary idempotent: `g ↦ φ g + (1 - φ 1)`. -/
def cornerHom (φ : M →ₙ* A) : M →* A where
  toFun g := φ g + (1 - φ 1)
  map_one' := by abel
  map_mul' a b := by
    have h1 : φ a * φ 1 = φ a := by rw [← map_mul, mul_one]
    have h2 : φ 1 * φ b = φ b := by rw [← map_mul, one_mul]
    have h3 : φ 1 * φ 1 = φ 1 := by rw [← map_mul, one_mul]
    rw [map_mul]
    calc φ a * φ b + (1 - φ 1)
        = φ a * φ b + (φ a - φ a) + (φ b - φ b) + (1 - φ 1 - φ 1 + φ 1) := by abel
      _ = φ a * φ b + (φ a - φ a * φ 1) + (φ b - φ 1 * φ b)
            + (1 - φ 1 - φ 1 + φ 1 * φ 1) := by rw [h1, h2, h3]
      _ = (φ a + (1 - φ 1)) * (φ b + (1 - φ 1)) := by noncomm_ring

theorem cornerHom_injective (φ : M →ₙ* A) (h : Function.Injective φ) :
    Function.Injective (cornerHom φ) :=
  fun _ _ hab => h (add_right_cancel hab)

end Corner

end QOU.HeckeTemperleyLieb.ConjugationGroupoid
