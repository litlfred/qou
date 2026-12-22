import BraidKnotOctonion.HeckeCharacterTableInvertible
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
* `observation_eq_sum_heckeChar`: over a field of characteristic `0`, with `q ≠ 0` not a root of
  unity, there is exactly one family `y` with `tr_M = Σ_λ y_λ χ_λ`, and the observable is
  `Σ_λ ev(y_λ) ev(χ_λ)`.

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

/-- **The trace law for every `n`**: `tr_M = Σ_λ y_λ χ_λ` for exactly one family `y`, and the
observable is the same sum after evaluation. -/
theorem observation_eq_sum_heckeChar {K S : Type*} [Field K] [CharZero K] [CommRing S] (q z : K)
    (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (ev : K →+* S) (m : ℕ) :
    ∃! y : Nat.Partition (m + 1) → K,
      tr q q⁻¹ z m = ∑ lam, y lam • heckeChar q hq0 hq2 m lam ∧
      ∀ x, observation q q⁻¹ z ev m x =
        ∑ lam, ev (y lam) * ev (heckeChar q hq0 hq2 m lam x) := by
  obtain ⟨y, hy, huniq⟩ := trace_eq_sum_heckeChar q hq0 hq2 m (tr q q⁻¹ z m)
    (cyc_sym q q⁻¹ z m).1
  refine ⟨y, ⟨hy, fun x => ?_⟩, fun y' h => huniq y' h.1⟩
  rw [observation, hy]
  simp [LinearMap.sum_apply, map_sum]

end QOU.SchurWeyl.ObservationTrace
