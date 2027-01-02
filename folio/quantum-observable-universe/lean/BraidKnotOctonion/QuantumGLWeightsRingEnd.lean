/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import BraidKnotOctonion.QuantumGLActionEnd
import BraidKnotOctonion.QuantumGLWeightsRing

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The ring-level Jimbo operators are the native operators

`QuantumGLWeightsRing` defines `rhoGL`, `braidEnd`, `raiseEnd`, `lowerEnd` by reading coordinate
arrays through `endOf`. This file shows each is the operator built directly on the word basis
in `TensorEmbeddingGLEnd` and `QuantumGLActionEnd`:

* `braidEnd_eq_strandBraidE`, `raiseEnd_eq_raiseE`, `lowerEnd_eq_lowerE`,
  `cartanEnd_eq_cartanE`;
* `rhoGL_eq_heckeActionGLE`: `rhoGL` is the native Hecke action `heckeActionGLE` after the
  skein presentation.

So a consumer can move to the native operators one lemma at a time.
-/

namespace QOU.SchurWeyl.QuantumGLRing

open QOU.IwahoriHecke.TensorEmbedGLEnd QOU.SchurWeyl.QuantumGLEnd QOU.SchurWeyl

variable {R : Type*} [CommRing R] {d : ℕ}

/-- Reading an array through `endOf` gives `f` iff `f` has that array in the word basis. -/
theorem endOf_eq_iff {n : ℕ} (M : (Fin n → Fin d) → (Fin n → Fin d) → R)
    (f : Module.End R (Tensor R d n)) : endOf R d n M = f ↔ LinearMap.toMatrix' f = M := by
  rw [AlgEquiv.symm_apply_eq]
  exact eq_comm

theorem braidEnd_eq_strandBraidE (q qi : R) {m : ℕ} (a : Fin m) :
    braidEnd (d := d) q qi a = strandBraidE q qi a :=
  (endOf_eq_iff _ _).mpr (toMatrix'_strandBraidE q qi a)

theorem raiseEnd_eq_raiseE (q qi : R) (n : ℕ) (i j : Fin d) :
    raiseEnd q qi n i j = raiseE q qi i j :=
  (endOf_eq_iff _ _).mpr (toMatrix'_raiseE q qi i j)

theorem lowerEnd_eq_lowerE (q qi : R) (n : ℕ) (i j : Fin d) :
    lowerEnd q qi n i j = lowerE q qi i j :=
  (endOf_eq_iff _ _).mpr (toMatrix'_lowerE q qi i j)

theorem cartanEnd_eq_cartanE {n : ℕ} (c : Fin d → R) :
    (cartanEnd c : Module.End R (Tensor R d n)) = cartanE c := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [cartanEnd_apply, cartanE_apply]

/-- **`rhoGL` is the native Hecke action.** Both are algebra maps agreeing on the balanced
generators. -/
theorem rhoGL_eq_heckeActionGLE (q qi : R) (hqi : q * qi = 1) (m : ℕ) :
    rhoGL (d := d) q qi hqi m = (heckeActionGLE q qi hqi).comp
      (QOU.SchurWeyl.JimboActionKernel.skeinCoxAEquivOf q qi hqi m).toAlgHom := by
  rw [rhoGL, ← AlgHom.comp_assoc]
  congr 1
  refine QOU.IwahoriHecke.Balanced.hom_ext_sigma hqi _ _ fun a => ?_
  rw [AlgHom.comp_apply, QOU.IwahoriHecke.TensorEmbedGL.heckeActionGL_sigma,
    heckeActionGLE_sigma]
  exact (endOf_eq_iff _ _).mpr (toMatrix'_strandBraidE q qi a)

end QOU.SchurWeyl.QuantumGLRing
