/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.QFaithfulObservableUniverseWitness

/-!
# N68 is independent of the axioms: the existence witness has a non-simple fundamental object

Named choice N68 (`conj:fundamental-object-simple`) asks `End_C(V₀) = R · id`. This module shows
that the `q`-faithful existence witness `QOU.QFaithfulWitness.qFaithfulQOU` (the model behind
`prop:quantum-observable-universe-exists`, which satisfies every field of
`QOU.QuantumObservableUniverse`) has a fundamental object whose endomorphisms are not all
scalars: the weight projector onto `(1, 0)` is a morphism of `CartanCat R u`, idempotent, and not
a scalar multiple of the identity.

The measurability condition (axiom 4, `c₁(Ad A) = c₂(Ad A) = 0`) has no Lean carrier in the
structure. For the record, the two weight-level readings of it hold in the witness: the weights of
`Ad(A) = R_{(2,2)} ⊕ R_{(-2,-2)}` sum to zero (its top exterior power has weight `(0,0)`, the unit),
and each weight is null for the bicharacter, `B(±(2,2), ±(2,2)) = 0`, so the twist is trivial on
`Ad(A)` (`adWeights_sum_zero`, `adWeights_null`).

Scope (a). Generic commutative ring, no `q` value, no reals, no measured input.

-- Ref: [leitner2026] conj:fundamental-object-simple; prop:quantum-observable-universe-exists
-- Ref: [joyal1993] Joyal & Street, Braided tensor categories, Adv. Math. 102 (1993) — braiding a
   category graded by an abelian group with a bicharacter
-/

set_option autoImplicit false

open CategoryTheory

universe w

namespace QOU.QFaithfulWitness

variable {R : Type w} [CommRing R]

/-- The weight projector of an object of `CartanCat R u` is a morphism of `CartanCat R u`. -/
def wtProjHom {u : Rˣ} (X : CartanCat R u) (g : Wt) : X ⟶ X :=
  ⟨X.wtProj g, fun h => by
    rw [X.wtProj_mul h g, X.wtProj_mul g h]
    by_cases hgh : h = g
    · subst hgh; simp
    · rw [if_neg hgh, if_neg (Ne.symm hgh)]⟩

@[simp] lemma wtProjHom_hom {u : Rˣ} (X : CartanCat R u) (g : Wt) :
    (wtProjHom X g).hom = X.wtProj g := rfl

/-- The weight projector is idempotent in `End(X)`. -/
lemma wtProjHom_idem {u : Rˣ} (X : CartanCat R u) (g : Wt) :
    wtProjHom X g ≫ wtProjHom X g = wtProjHom X g := by
  apply CartanCat.hom_ext
  simp [X.wtProj_mul g g]

/-- The `(1, 0)` projector of the fundamental doublet: identity on `e₀`. -/
lemma wtProjVf_e0 (u : Rˣ) :
    ((wtProjHom (objVf (R := R) u) (1, 0)).hom).hom (eb 0) = eb 0 := by
  change basisProjL (R := R) wtV (1, 0) (eb 0) = eb 0
  rw [basisProjL_eb]; simp [wtV]

/-- The `(1, 0)` projector of the fundamental doublet: zero on `e₁`. -/
lemma wtProjVf_e1 (u : Rˣ) :
    ((wtProjHom (objVf (R := R) u) (1, 0)).hom).hom (eb 1) = 0 := by
  change basisProjL (R := R) wtV (1, 0) (eb 1) = 0
  rw [basisProjL_eb]; simp [wtV]

/-- **The fundamental doublet is not simple.** Over a nontrivial ring, the `(1, 0)` weight
projector is an endomorphism of `Vf` in `CartanCat R u` that is not a scalar multiple of the
identity. -/
theorem wtProjVf_not_scalar [Nontrivial R] (u : Rˣ) (r : R) :
    wtProjHom (objVf (R := R) u) (1, 0) ≠ r • 𝟙 (objVf u) := by
  intro h
  have h0 := wtProjVf_e0 (R := R) u
  have h1 := wtProjVf_e1 (R := R) u
  rw [h] at h0 h1
  change r • eb (R := R) (0 : Fin 2) = eb 0 at h0
  change r • eb (R := R) (1 : Fin 2) = 0 at h1
  have hr1 : r = 1 := by
    have := congrFun h0 0
    simpa [eb] using this
  have hr0 : r = 0 := by
    have := congrFun h1 1
    simpa [eb] using this
  exact one_ne_zero (hr1.symm.trans hr0)

/-- **N68 fails in the existence witness.** In `qFaithfulQOU`, a model of every field of
`QOU.QuantumObservableUniverse`, the fundamental object has an idempotent endomorphism that is
not a scalar, so `End(V₀) = R · id` (named choice N68) is not a consequence of those axioms. -/
theorem not_fundamentalObject_simple [Nontrivial R] (u : Rˣ) :
    ∃ p : objVf (R := R) u ⟶ objVf u, p ≫ p = p ∧ ∀ r : R, p ≠ r • 𝟙 (objVf u) :=
  ⟨wtProjHom _ (1, 0), wtProjHom_idem _ _, wtProjVf_not_scalar u⟩

/-- The fundamental object of the existence witness is `objVf`. -/
lemma qFaithfulQOU_fundamentalObj (q qinv : R) (hq : q * qinv = 1)
    (hc : IsUnit (q - qinv)) (h6 : IsUnit (6 : R)) (hg : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) :
    (qFaithfulQOU R q qinv hq hc h6 hg).fundamentalObj =
      objVf (R := R) ⟨q, qinv, hq, mul_comm q qinv ▸ hq⟩ := rfl

/-- Weight-level reading of `c₁(Ad A) = 0`: the weights of `Ad(A)` sum to zero. -/
lemma adWeights_sum_zero : wtAd 0 + wtAd 1 = (0 : Wt) := by decide

/-- Weight-level reading of `c₂(Ad A) = 0` and trivial twist on `Ad(A)`: each weight is null. -/
lemma adWeights_null (i j : Fin 2) : lorentzForm (wtAd i) (wtAd j) = 0 := by
  fin_cases i <;> fin_cases j <;> decide

/-- **N68 is not a consequence of the axioms.** Over a commutative ring with the genericity
hypotheses of `prop:quantum-observable-universe-exists`, there is a model of
`QOU.QuantumObservableUniverse` whose fundamental object has an idempotent endomorphism that is
not a scalar multiple of the identity. -/
theorem exists_qou_fundamental_not_simple (q qinv : R) (hq : q * qinv = 1)
    (hc : IsUnit (q - qinv)) (h6 : IsUnit (6 : R)) (hg : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) :
    ∃ M : QOU.QuantumObservableUniverse.{w + 1, w, w} R,
      letI := M.catInst; letI := M.preInst; letI := M.linInst
      ∃ p : M.fundamentalObj ⟶ M.fundamentalObj, p ≫ p = p ∧ ∀ r : R, p ≠ r • 𝟙 M.fundamentalObj := by
  haveI : Nontrivial R := ⟨⟨q ^ 2, 1, hg 2 (by omega)⟩⟩
  exact ⟨qFaithfulQOU R q qinv hq hc h6 hg,
    not_fundamentalObject_simple (R := R) ⟨q, qinv, hq, mul_comm q qinv ▸ hq⟩⟩

end QOU.QFaithfulWitness
