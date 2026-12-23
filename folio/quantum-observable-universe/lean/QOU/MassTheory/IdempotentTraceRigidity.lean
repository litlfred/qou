import Mathlib.LinearAlgebra.Trace
import MathlibExt.IdemOrder
import Mathlib.LinearAlgebra.Projection
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.Topology.Instances.Int
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Analysis.Complex.Basic

/-!
# Trace rigidity of families of idempotent endomorphisms

This file proves three abstract basis-free `Module.End` lemmas used as **step 3 of the rigidity
route** in `docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md` §5 (the comparison of two
continuous families of representations of the semisimple Hecke algebra by their block
multiplicities, where a block multiplicity is the trace of the image of a central
idempotent divided by the block size).

* `trace_eq_rank` — over any field `K`, an idempotent endomorphism `P : Module.End K V` of a
  finite-dimensional `K`-vector space satisfies
  `LinearMap.trace K V P = (Module.finrank K (LinearMap.range P) : K)`. No characteristic
  hypothesis is needed for this identity (it is the statement in `K`; injectivity of `ℕ → K` is a
  separate matter). It is Mathlib's `LinearMap.IsProj.trace`.
* `eq_zero_of_trace_eq_zero`, `eq_of_le_of_trace_eq` — over a field of characteristic zero an
  idempotent of trace `0` is `0`, and two idempotents with `f e = e = e f` and equal traces are
  equal (`f - e` is an idempotent, `IsIdempotentElem.sub_of_le`).
* `rank_const_of_isPreconnected` / `trace_const_of_isPreconnected` — if
  `P : X → Module.End ℂ V` has continuous trace on a preconnected set `S` and is idempotent at
  every point of `S`, then `Module.finrank ℂ (LinearMap.range (P x))` and
  `LinearMap.trace ℂ V (P x)` are constant on `S`.
  The trace is continuous and takes values in the image of `ℕ`, a discrete subset;
  continuity is only needed on `S`.
* `trace_eq_of_isPreconnected` — two such families (possibly on different vector spaces) whose
  traces agree at one point of `S` have equal traces (and equal ranks) at every point of `S`.

The first lemma is stated over a generic field (§7c); `ℂ` enters only for the topology.
-/

namespace QOU.Mass.IdempotentTraceRigidity

section Field

variable {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]

/-- The trace of an idempotent endomorphism over a field equals the `finrank` of its range
(cast into the field). -/
theorem trace_eq_rank (P : Module.End K V) (hP : IsIdempotentElem P) :
    LinearMap.trace K V P = (Module.finrank K (LinearMap.range P) : K) :=
  (LinearMap.IsIdempotentElem.isProj_range _ hP).trace

/-- An idempotent endomorphism of trace `0` over a field of characteristic zero is `0`. -/
theorem eq_zero_of_trace_eq_zero [CharZero K] {P : Module.End K V}
    (hP : IsIdempotentElem P) (htr : LinearMap.trace K V P = 0) : P = 0 := by
  rw [(LinearMap.IsIdempotentElem.isProj_range _ hP).trace, Nat.cast_eq_zero,
    Submodule.finrank_eq_zero] at htr
  ext v
  have hv : P v ∈ LinearMap.range P := LinearMap.mem_range_self P v
  rw [htr, Submodule.mem_bot] at hv
  simpa using hv

/-- **Idempotents compared by absorption and trace.** Two idempotent endomorphisms with
`f e = e = e f` and equal traces are equal, over a field of characteristic zero. -/
theorem eq_of_le_of_trace_eq [CharZero K] {e f : Module.End K V}
    (he : IsIdempotentElem e) (hf : IsIdempotentElem f) (hfe : f * e = e) (hef : e * f = e)
    (htr : LinearMap.trace K V e = LinearMap.trace K V f) : e = f := by
  have h := eq_zero_of_trace_eq_zero (he.sub_of_le hf hfe hef)
    (by rw [map_sub, htr, sub_self])
  exact (sub_eq_zero.mp h).symm

end Field

section Topology

variable {X : Type*} [TopologicalSpace X]

/-- `ℤ`, embedded in `ℝ`, has discrete range. -/
private lemma discrete_range_intCast : DiscreteTopology (Set.range ((↑) : ℤ → ℝ)) :=
  (Int.isClosedEmbedding_coe_real.isEmbedding.toHomeomorph).discreteTopology_iff.mp
    inferInstance

/-- **Rigidity of rank.** A family of idempotent complex endomorphisms whose trace is continuous
on a preconnected set has constant range `finrank` on that set. -/
theorem rank_const_of_isPreconnected {V : Type*} [AddCommGroup V] [Module ℂ V]
    [FiniteDimensional ℂ V] {S : Set X} (hS : IsPreconnected S) {P : X → Module.End ℂ V}
    (hc : ContinuousOn (fun z => LinearMap.trace ℂ V (P z)) S)
    (hidem : ∀ x ∈ S, IsIdempotentElem (P x)) {x y : X} (hx : x ∈ S) (hy : y ∈ S) :
    Module.finrank ℂ (LinearMap.range (P x)) = Module.finrank ℂ (LinearMap.range (P y)) := by
  haveI := discrete_range_intCast
  -- the real part of the trace is continuous on `S` and equals the (integer-cast) rank
  have hre : ContinuousOn (fun z => (LinearMap.trace ℂ V (P z)).re) S :=
    Complex.continuous_re.comp_continuousOn hc
  have hval : ∀ z ∈ S,
      (LinearMap.trace ℂ V (P z)).re = ((Module.finrank ℂ (LinearMap.range (P z)) : ℤ) : ℝ) := by
    intro z hz
    rw [trace_eq_rank _ (hidem z hz)]
    simp
  have hmaps : Set.MapsTo (fun z => (LinearMap.trace ℂ V (P z)).re) S
      (Set.range ((↑) : ℤ → ℝ)) := fun z hz => ⟨_, (hval z hz).symm⟩
  have h := hS.constant_of_mapsTo hre hmaps hx hy
  simp only at h
  rw [hval x hx, hval y hy] at h
  exact_mod_cast h

/-- **Rigidity of trace.** A family of idempotent complex endomorphisms whose trace is continuous
on a preconnected set has constant trace on that set. -/
theorem trace_const_of_isPreconnected {V : Type*} [AddCommGroup V] [Module ℂ V]
    [FiniteDimensional ℂ V] {S : Set X} (hS : IsPreconnected S) {P : X → Module.End ℂ V}
    (hc : ContinuousOn (fun z => LinearMap.trace ℂ V (P z)) S)
    (hidem : ∀ x ∈ S, IsIdempotentElem (P x)) {x y : X} (hx : x ∈ S) (hy : y ∈ S) :
    LinearMap.trace ℂ V (P x) = LinearMap.trace ℂ V (P y) := by
  rw [trace_eq_rank _ (hidem x hx), trace_eq_rank _ (hidem y hy),
    rank_const_of_isPreconnected hS hc hidem hx hy]

/-- **Two-family comparison.** Two families of idempotent complex endomorphisms (possibly on
different finite-dimensional vector spaces) with continuous traces on a preconnected set whose
traces agree at one point have equal traces at every point of the set. -/
theorem trace_eq_of_isPreconnected {V W : Type*} [AddCommGroup V] [Module ℂ V]
    [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    {S : Set X} (hS : IsPreconnected S)
    {P : X → Module.End ℂ V} (hPc : ContinuousOn (fun z => LinearMap.trace ℂ V (P z)) S)
    (hP : ∀ x ∈ S, IsIdempotentElem (P x))
    {Q : X → Module.End ℂ W} (hQc : ContinuousOn (fun z => LinearMap.trace ℂ W (Q z)) S)
    (hQ : ∀ x ∈ S, IsIdempotentElem (Q x))
    {x₀ : X} (hx₀ : x₀ ∈ S) (h₀ : LinearMap.trace ℂ V (P x₀) = LinearMap.trace ℂ W (Q x₀)) :
    ∀ x ∈ S, LinearMap.trace ℂ V (P x) = LinearMap.trace ℂ W (Q x) := by
  intro x hx
  rw [trace_const_of_isPreconnected hS hPc hP hx hx₀,
    trace_const_of_isPreconnected hS hQc hQ hx hx₀, h₀]

/-- The rank version of the two-family comparison. -/
theorem rank_eq_of_isPreconnected {V W : Type*} [AddCommGroup V] [Module ℂ V]
    [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    {S : Set X} (hS : IsPreconnected S)
    {P : X → Module.End ℂ V} (hPc : ContinuousOn (fun z => LinearMap.trace ℂ V (P z)) S)
    (hP : ∀ x ∈ S, IsIdempotentElem (P x))
    {Q : X → Module.End ℂ W} (hQc : ContinuousOn (fun z => LinearMap.trace ℂ W (Q z)) S)
    (hQ : ∀ x ∈ S, IsIdempotentElem (Q x))
    {x₀ : X} (hx₀ : x₀ ∈ S) (h₀ : LinearMap.trace ℂ V (P x₀) = LinearMap.trace ℂ W (Q x₀)) :
    ∀ x ∈ S, Module.finrank ℂ (LinearMap.range (P x)) =
      Module.finrank ℂ (LinearMap.range (Q x)) := by
  intro x hx
  have h := trace_eq_of_isPreconnected hS hPc hP hQc hQ hx₀ h₀ x hx
  rw [trace_eq_rank _ (hP x hx), trace_eq_rank _ (hQ x hx)] at h
  exact_mod_cast h

end Topology

end QOU.Mass.IdempotentTraceRigidity
