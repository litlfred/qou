import BraidKnotOctonion.JimboCoproductCommute
import HeckeTemperleyLieb.MarkovTraceUnique

/-!
# At `z_N` every Markov trace factors through the action on `V^{⊗(n+1)}`, over a commutative ring

Serves `prop:sm-colour-homfly-level-three`.

`R` is a commutative ring with `q·qi = 1`, `V = R^N` with `N ≥ 1`, and the quantum dimension
`1 + q² + ⋯ + q^{2(N−1)}` has the inverse `u`.

* `levelFamily` — the normalised weighted trace of the Jimbo action is a Markov trace family with
  parameter `z_N = q^{2N−1}·u`;
* `tr_eq_level` — so every Markov trace family with that parameter is this one;
* `tr_mul_eq_zero_of_jimboEnd_eq_zero` — hence an element that acts as zero on `V^{⊗(n+1)}` lies in
  the radical of the trace.

Over a field, with `q` not a root of unity, the trace is given by Wenzl's weights
(`JimboGL.jimboTrace_eq_wenzl`) and the image of the action is the commutant of `U_q(𝔤𝔩_N)`
(`QuantumGL.quantum_schur_weyl_duality`).

-- Ref: [wenzl1988] Hecke algebras of type A_n and subfactors
-- Ref: [jimbo1986] https://doi.org/10.1007/BF00400222
-/

set_option autoImplicit false

namespace QOU.Braiding.LevelTrace

open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.SchurWeyl
open QOU.Braiding.JimboCoproduct

variable {R : Type*} [CommRing R] {q qi u : R} {N : ℕ}

/-- **The normalised trace of the Jimbo action on `(R^N)^{⊗(n+1)}` is a Markov trace family** with
parameter `z_N = q^{2N−1}/(1 + q² + ⋯ + q^{2(N−1)})`. -/
noncomputable def levelFamily (hqi : q * qi = 1) (hN : 1 ≤ N) (hu : qDimPoly q N * u = 1) :
    HeckeCoset.MarkovTraceFamily R q qi (q ^ (2 * N - 1) * u) where
  tr n := normalizedOcneanuTrace R hqi N u n
  tr_one n := (normalizedOcneanuTrace_axioms R hqi hN hu n 1 1).1
  tr_cyclic n x y := (normalizedOcneanuTrace_axioms R hqi hN hu n x y).2.1
  tr_incl n x := (normalizedOcneanuTrace_axioms R hqi hN hu n x x).2.2.1
  tr_markov n x := (normalizedOcneanuTrace_axioms R hqi hN hu n x x).2.2.2.1

/-- **Every Markov trace with parameter `z_N` is the normalised trace of the Jimbo action.** -/
theorem tr_eq_level (hqi : q * qi = 1) (hN : 1 ≤ N) (hu : qDimPoly q N * u = 1)
    (T : HeckeCoset.MarkovTraceFamily R q qi (q ^ (2 * N - 1) * u)) (n : ℕ)
    (x : Hecke R q qi n) : T.tr n x = normalizedOcneanuTrace R hqi N u n x :=
  HeckeCoset.markovTrace_unique T (levelFamily hqi hN hu) n x

/-- **At `z_N` a Markov trace factors through `End((R^N)^{⊗(n+1)})`**: if `x` acts as zero, then
`tr(x·y) = 0` for every `y`. -/
theorem tr_mul_eq_zero_of_jimboEnd_eq_zero (hqi : q * qi = 1) (hN : 1 ≤ N)
    (hu : qDimPoly q N * u = 1)
    (T : HeckeCoset.MarkovTraceFamily R q qi (q ^ (2 * N - 1) * u)) {n : ℕ}
    {x : Hecke R q qi n} (hx : jimboEnd (d := N) hqi x = 0) (y : Hecke R q qi n) :
    T.tr n (x * y) = 0 := by
  have h : jimboHeckeHom R hqi N n x = 0 := by
    rw [← toMatrixAlgEquiv'_jimboEnd, hx, map_zero]
  rw [tr_eq_level hqi hN hu, normalizedOcneanuTrace, LinearMap.smul_apply, ocneanuRankTrace_apply,
    map_mul, h, zero_mul]
  simp

end QOU.Braiding.LevelTrace
