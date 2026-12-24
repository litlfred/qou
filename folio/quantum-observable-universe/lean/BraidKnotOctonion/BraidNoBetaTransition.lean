import BraidKnotOctonion.QuantumGLWeightsRing
import BraidKnotOctonion.QuantumGLNotRootOfUnity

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

The last two results hold for any operator on words, not only for braid operators:

* `not_commute_of_amplitude`: an operator with a nonzero amplitude between words of different content
  does not commute with the weight projectors.
* `not_commute_of_release`: an operator with different eigenvalues on a state and on its raised partner
  does not commute with the raising operator.

Add a pair `c₀₁ e₀e₁ + c₁₀ e₁e₀` beside the neutron word `011`, and cross the third strand with the first
strand of the pair. The total content is unchanged, so the first obstruction does not apply:

* `emission_amplitude`: by position, the amplitude to `010` beside `11` is `c₀₁`. This term only swaps
  the two strands: the strand of the pair with letter `0` takes the third place, and no strand changes its letter.
* `emission_tracked_pos`, `emission_tracked_neg`: following the strands instead, the third strand of the neutron
  changes its letter from `1` to `0` with amplitude `0` at the crossing `σ` and `−(q − qi) c₀₁` at the crossing
  `σ − (q − qi) = σ⁻¹`. This is the charged part of a crossing in `QOU/Confinement/ChargedCurrentW.lean`.

Not claimed: that this pair is an electron and an antineutrino, that the term enters the evolution, or
that any energy is released.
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

/-- **A transition needs an operator that does not preserve the content.** -/
theorem not_commute_of_amplitude {n : ℕ} (T : Module.End R (Tensor R d n)) {a b : Fin n → Fin d}
    (hab : content a ≠ content b) (hT : T (Pi.single a 1) b ≠ 0) :
    T * weightEnd (content a) ≠ weightEnd (content a) * T := by
  intro hc
  have h := congrFun (LinearMap.congr_fun hc (Pi.single a 1)) b
  have e : weightEnd (content a) (Pi.single a 1 : Tensor R d n) = Pi.single a 1 := by
    funext c
    rw [weightEnd_apply]
    by_cases hc : c = a
    · rw [hc, if_pos rfl]
    · rw [Pi.single_eq_of_ne hc, ite_self]
  rw [Module.End.mul_apply, Module.End.mul_apply, e, weightEnd_apply, if_neg (Ne.symm hab)] at h
  exact hT h

/-- **An energy release needs an operator that does not commute with raising.** -/
theorem not_commute_of_release [NoZeroDivisors R] {n : ℕ} (T E : Module.End R (Tensor R d n))
    {v : Tensor R d n} {c c' : R} (hv : T v = c • v) (hne : E v ≠ 0) (hw : T (E v) = c' • E v)
    (hc : c' ≠ c) : T * E ≠ E * T := by
  intro h
  have h1 := LinearMap.congr_fun h v
  rw [Module.End.mul_apply, Module.End.mul_apply, hv, map_smul, hw] at h1
  obtain ⟨b, hb⟩ := Function.ne_iff.mp hne
  exact hc (mul_right_cancel₀ hb (congrFun h1 b))

/-- The neutron word `011` beside the pair `c₀₁ e₀e₁ + c₁₀ e₁e₀`. -/
def neutronPair (c₀₁ c₁₀ : R) : Tensor R 2 5 := fun a =>
  if a = ![0, 1, 1, 0, 1] then c₀₁ else if a = ![0, 1, 1, 1, 0] then c₁₀ else 0

/-- **The swap term**: by position, the proton word appears with the coefficient of the pair. No strand changes
its letter. -/
theorem emission_amplitude (q qi c₀₁ c₁₀ : R) :
    braidEnd q qi (2 : Fin 4) (neutronPair c₀₁ c₁₀) ![0, 1, 0, 1, 1] = c₀₁ := by
  have e : (![0, 1, 0, 1, 1] : Fin 5 → Fin 2) ∘ Equiv.swap (2 : Fin 4).castSucc (2 : Fin 4).succ
      = ![0, 1, 1, 0, 1] := by decide
  have h1 : (![0, 1, 0, 1, 1] : Fin 5 → Fin 2) ≠ ![0, 1, 1, 0, 1] := by decide
  have h2 : (![0, 1, 0, 1, 1] : Fin 5 → Fin 2) ≠ ![0, 1, 1, 1, 0] := by decide
  have h3 : ¬ (![0, 1, 0, 1, 1] : Fin 5 → Fin 2) (2 : Fin 4).castSucc
      = (![0, 1, 0, 1, 1] : Fin 5 → Fin 2) (2 : Fin 4).succ := by decide
  rw [braidEnd_apply_word, e, if_neg h3]
  simp [neutronPair, h1, h2]

/-- **The crossing `σ` does not change the letter of the neutron's strand.** After the crossing that strand is in
the fourth place, so a change of its letter to `0` leaves the word `01101`. -/
theorem emission_tracked_pos (q qi c₀₁ c₁₀ : R) :
    braidEnd q qi (2 : Fin 4) (neutronPair c₀₁ c₁₀) ![0, 1, 1, 0, 1] = 0 := by
  have e : (![0, 1, 1, 0, 1] : Fin 5 → Fin 2) ∘ Equiv.swap (2 : Fin 4).castSucc (2 : Fin 4).succ
      = ![0, 1, 0, 1, 1] := by decide
  have h1 : (![0, 1, 0, 1, 1] : Fin 5 → Fin 2) ≠ ![0, 1, 1, 0, 1] := by decide
  have h2 : (![0, 1, 0, 1, 1] : Fin 5 → Fin 2) ≠ ![0, 1, 1, 1, 0] := by decide
  have h3 : ¬ (![0, 1, 1, 0, 1] : Fin 5 → Fin 2) (2 : Fin 4).castSucc
      = (![0, 1, 1, 0, 1] : Fin 5 → Fin 2) (2 : Fin 4).succ := by decide
  have h4 : ¬ (![0, 1, 1, 0, 1] : Fin 5 → Fin 2) (2 : Fin 4).castSucc
      < (![0, 1, 1, 0, 1] : Fin 5 → Fin 2) (2 : Fin 4).succ := by decide
  rw [braidEnd_apply_word, e, if_neg h3, if_neg h4]
  simp [neutronPair, h1, h2]

/-- **The inverse crossing changes the letter of the neutron's strand**, with amplitude `−(q − qi) c₀₁`. -/
theorem emission_tracked_neg (q qi c₀₁ c₁₀ : R) :
    (braidEnd q qi (2 : Fin 4) - (q - qi) • 1) (neutronPair c₀₁ c₁₀) ![0, 1, 1, 0, 1]
      = -((q - qi) * c₀₁) := by
  rw [LinearMap.sub_apply, Pi.sub_apply, emission_tracked_pos, LinearMap.smul_apply, Module.End.one_apply,
    Pi.smul_apply, smul_eq_mul]
  simp [neutronPair]

end QOU.SchurWeyl.BraidNoBetaTransition
