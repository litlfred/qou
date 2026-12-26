import BraidKnotOctonion.HeckeCharacterRing
import HeckeTemperleyLieb.MarkovTraceOnHecke
import HeckeTemperleyLieb.OcneanuTraceAnyRing

/-!
# QOU.SchurWeyl.ObservationTrace — the trace law of the observation functor, for every `n`

`QOU.Archimedean.TauFunctorReduction` lists five laws for the observation functor `τ`. Law F3 (trace
realization) asks that the observable be the Markov trace `tr_M = Σ_λ y_λ χ_λ`, evaluated through a
ring map. That file proved it at `n = 3` and took the class
`QOU.Machinery.MarkovTrace` as a hypothesis for general `n`, with the stabilisation of the
trace along the Hecke tower as a second hypothesis. Both hold for every `n`:

* `markovTrace_instance`: the Ocneanu trace is an instance of that class on `H_{m+1}(q)`, over any
  commutative ring and for every parameter `z`.
* `observation_cyclic`, `observation_stable`, `observation_one`, `observation_markov`: after any ring
  map `ev : R →+* S` the observable is cyclic, unchanged by adding a strand, normalised, and
  multiplies by `ev z` for a new crossing.
* `observation_eq_sum_heckeCharOf`: over any commutative ring, with `q · qi = 1`, every `1 − q^m`
  (`m ≠ 0`) a unit, and the blocks separated (`hsep`), there is exactly one family `y` with
  `tr_M = Σ_λ y_λ χ_λ`, and the observable is `Σ_λ ev(y_λ) ev(χ_λ)`. The family is the Ocneanu
  weights. The field form, `observation_eq_sum_heckeChar`, is in `HeckeCharacterTableInvertible`.

This settles the general-`n` part of law F3 only. The other laws (the functor on morphisms, its
braiding, and the comparison with Hodge conjugation) are not touched here.

-- Ref: [jones1987] https://doi.org/10.2307/1971403 (§5, the Ocneanu trace)
-/

namespace QOU.SchurWeyl.ObservationTrace

open QOU.SchurWeyl.OcneanuTraceAnyRing QOU.SchurWeyl.HeckeInclusion

section Ring

variable {R S : Type*} [CommRing R] [CommRing S] (q qi z : R) (ev : R →+* S)

/-- **The Markov trace on `H_{m+1}(q)`, for every `m`**, as an instance of the class that
`TauFunctorReduction` assumes. -/
instance markovTrace_instance (m : ℕ) :
    QOU.Machinery.MarkovTrace R (Hecke R q qi m) (tr q qi z m) where
  cyclic := (cyc_sym q qi z m).1
  map_add := map_add _
  map_smul r x := by rw [map_smul, smul_eq_mul]

/-- The observable: the Markov trace followed by a ring map. -/
noncomputable def observation (m : ℕ) (x : Hecke R q qi m) : S := ev (tr q qi z m x)

theorem observation_cyclic (m : ℕ) (x y : Hecke R q qi m) :
    observation q qi z ev m (x * y) = observation q qi z ev m (y * x) :=
  congrArg ev ((cyc_sym q qi z m).1 x y)

/-- Adding an uncrossed strand does not change the observable. -/
theorem observation_stable (m : ℕ) (x : Hecke R q qi m) :
    observation q qi z ev (m + 1) (heckeIncl R q qi m x) = observation q qi z ev m x :=
  congrArg ev (tr_incl q qi z m x)

theorem observation_one (m : ℕ) : observation q qi z ev m 1 = 1 := by
  rw [observation, tr_one, map_one]

/-- A new crossing on a new strand multiplies the observable by `ev z`. -/
theorem observation_markov (m : ℕ) (x : Hecke R q qi m) :
    observation q qi z ev (m + 1) (heckeIncl R q qi m x * top q qi m) =
      ev z * observation q qi z ev m x := by
  rw [observation, tr_markov, map_mul, observation]

end Ring

/-- **The trace law for every `n`, over a commutative ring**: `tr_M = Σ_λ y_λ χ_λ` for exactly
one family `y`, the Ocneanu weights, and the observable is the same sum after evaluation. -/
theorem observation_eq_sum_heckeCharOf {R S : Type*} [CommRing R] [CommRing S] (q qi z : R)
    (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q) (ev : R →+* S) (m : ℕ)
    (hsep : ∀ lam lam' : Nat.Partition (m + 1), lam ≠ lam' →
      ∃ k : ℕ, IsUnit (contentPowSumR q lam k - contentPowSumR q lam' k)) :
    ∃! y : Nat.Partition (m + 1) → R,
      tr q qi z m = ∑ lam, y lam • heckeCharOf q qi hqi hq2 m lam ∧
      ∀ x, observation q qi z ev m x =
        ∑ lam, ev (y lam) * ev (heckeCharOf q qi hqi hq2 m lam x) := by
  obtain ⟨y, hy, huniq⟩ :=
    markovTrace_existsUnique_heckeCharOf q qi hqi hq2 (ocneanuTraceFamily q qi z) m hsep
  refine ⟨y, ⟨hy, fun x => ?_⟩, fun y' h => huniq y' h.1⟩
  rw [observation]
  change ev ((ocneanuTraceFamily q qi z).tr m x) = _
  rw [hy]
  simp [LinearMap.sum_apply, map_sum]

end QOU.SchurWeyl.ObservationTrace
