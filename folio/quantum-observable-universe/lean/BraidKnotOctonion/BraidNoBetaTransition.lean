import BraidKnotOctonion.QuantumGLWeightsRing

/-!
# Braid evolution alone gives no β transition

Ref: [leitner2026] `def:decay-functional-weight-trace`, `conj:neutron-lifetime-weak-bridge`.

The Hecke algebra acts on words in the letters of a quantum `GL_d` by the operators `rhoGL x`. For two
letters and three strands the words with one second letter are the proton words (`uud`) and the words
with two are the neutron words (`udd`). Everything below holds over a commutative ring.

* `amplitude_eq_zero`: the amplitude of any `x` in the Hecke algebra between words of different
  content is zero. So no braid evolution, and no polynomial in braid operators, turns a neutron
  into a proton.
* `raise_stationary`: the raising operator replaces a letter by its neighbour, and it takes a stationary state of
  `rhoGL x` to a stationary state with the same eigenvalue.
* `no_release`: hence a state and its raised partner have the same eigenvalue whenever the raised
  state is not zero. An evolution built from braid operators releases no energy in the transition.

A decay rate therefore needs two things that the braid action does not contain: an operator that
changes the content and enters the evolution, and a term that does not commute with it.

Not claimed: that the paper has no other source for either of them.
-/

namespace QOU.SchurWeyl.BraidNoBetaTransition

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL

variable {R : Type*} [CommRing R] {d : ℕ}

/-- **No braid operator connects words of different content.** -/
theorem amplitude_eq_zero (q qi : R) (hqi : q * qi = 1) (m : ℕ) (x : Hecke R q qi m)
    {a b : Fin (m + 1) → Fin d} (hab : content a ≠ content b) :
    rhoGL q qi hqi m x (Pi.single a 1) b = 0 := by
  have h := congrFun (LinearMap.congr_fun (rhoGL_commute_weightEnd q qi hqi m (content a) x)
    (Pi.single a 1)) b
  have e : weightEnd (content a) (Pi.single a 1 : Tensor R d (m + 1)) = Pi.single a 1 := by
    funext c
    rw [weightEnd_apply]
    by_cases hc : c = a
    · rw [hc, if_pos rfl]
    · rw [Pi.single_eq_of_ne hc, ite_self]
  rw [Module.End.mul_apply, Module.End.mul_apply, e, weightEnd_apply, if_neg (Ne.symm hab)] at h
  exact h

/-- **Raising a stationary state keeps its eigenvalue.** -/
theorem raise_stationary (q qi : R) (hqi : q * qi = 1) (m : ℕ) {i j : Fin d}
    (hij : (j : ℕ) = i + 1) (x : Hecke R q qi m) {v : Tensor R d (m + 1)} {c : R}
    (hv : rhoGL q qi hqi m x v = c • v) :
    rhoGL q qi hqi m x (raiseEnd q qi (m + 1) i j v) = c • raiseEnd q qi (m + 1) i j v := by
  have h := LinearMap.congr_fun (rhoGL_commute_raise q qi hqi m hij x) v
  rw [Module.End.mul_apply, Module.End.mul_apply, hv, map_smul] at h
  exact h

/-- **No energy release.** If the raised state is not zero, its eigenvalue is the one it came from. -/
theorem no_release [NoZeroDivisors R] (q qi : R) (hqi : q * qi = 1) (m : ℕ) {i j : Fin d}
    (hij : (j : ℕ) = i + 1) (x : Hecke R q qi m) {v : Tensor R d (m + 1)} {c c' : R}
    (hv : rhoGL q qi hqi m x v = c • v) (hne : raiseEnd q qi (m + 1) i j v ≠ 0)
    (hw : rhoGL q qi hqi m x (raiseEnd q qi (m + 1) i j v) = c' • raiseEnd q qi (m + 1) i j v) :
    c' = c := by
  obtain ⟨b, hb⟩ := Function.ne_iff.mp hne
  have h := congrFun (hw.symm.trans (raise_stationary q qi hqi m hij x hv)) b
  exact mul_right_cancel₀ hb h

end QOU.SchurWeyl.BraidNoBetaTransition
