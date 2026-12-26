import HeckeTemperleyLieb.MarkovTraceQuotient
import Mathlib.RingTheory.Artinian.Ring
import Mathlib.RingTheory.Artinian.Module
import Mathlib.RingTheory.Jacobson.Ideal
import Mathlib.RingTheory.SimpleModule.Basic

set_option autoImplicit false

/-!
# `WenzlTowerStep` at the Markov trace over the quotient `A / rad τ` (bean `qou-s7z2`)

The quotient `TraceQuot τ` (`MarkovTraceQuotient`, brick 1), its descended braided
presentation (brick 2) and the tower inclusion composed with the quotient map are enough to
*state* `WenzlTowerStep` with `Hn1 := TraceQuot τ`. This file gives two ways to discharge it.

* **Trace route** (`isSemisimpleRing_of_trace_nondegenerate`): an Artinian ring (for instance a
  finite algebra over a field) with a tracial functional that kills nilpotent elements and pairs non-degenerately is a
  semisimple ring. This generalises `MathlibExt.isSemisimpleRing_of_regTraceForm_nondegenerate`
  from the regular trace to any such trace. On the quotient, non-degeneracy is
  `quot_pairing_nondegenerate`, so the only input is that `quotTrace` kills nilpotents
  (`wenzlTowerStep_traceQuot_of_nil`).
* **Ambient route** (`isSemisimpleRing_traceQuot`): a quotient of a semisimple ring by a
  two-sided ideal is semisimple, so if the ambient algebra (`H_{n+1}(q)` at generic `q`) is
  semisimple the class holds for every trace (`wenzlTowerStep_traceQuot_of_ambient`). As at a
  Hecke carrier (`wenzlTowerStep_vacuous_of_isSemisimpleRing`), the conclusion is then free:
  the class does not constrain the trace.

Neither route uses the hypothesis `IsSemisimpleRing Hn` of `semisimple_ascend`, matching the
finding of PR #5842 that it is not consumed.

**At a root of unity the trace route's input fails, and so does the class.**
`MarkovTraceRootOfUnityCounterexample` shows that at `q² = −1` the rank-two Hecke algebra is the
dual numbers `K[ε]` with `g = q + ε`. For a Markov parameter `z ≠ q` the Markov trace is
tracial and non-degenerate, so the quotient is all of `H₂`, yet `τ ε = z − q ≠ 0` and `H₂` is
not semisimple. This sharpens `TraceNondegeneracyInsufficient` (an abstract functional on
`ℚ[ε]`) to a genuine Markov trace on a Hecke algebra.
-/

namespace QOU.QBeta.MarkovTraceQuotientWenzl

open QOU.QBeta.MarkovTraceQuotient

/-- **Trace route.** An Artinian ring with a tracial function (valued in any type with a zero)
that kills nilpotent elements and whose pairing `(y, z) ↦ τ (y z)` is non-degenerate, is
semisimple. A finite algebra over a field is Artinian (`IsArtinianRing.of_finite`), which is the
case of a finite-dimensional Hecke quotient. -/
theorem isSemisimpleRing_of_trace_nondegenerate {K B : Type*} [Zero K] [Ring B]
    [IsArtinianRing B] (τ : B → K) (hcyc : ∀ x y : B, τ (x * y) = τ (y * x))
    (hnil : ∀ x : B, IsNilpotent x → τ x = 0)
    (hnd : ∀ y : B, y ≠ 0 → ∃ z : B, τ (y * z) ≠ 0) : IsSemisimpleRing B := by
  rw [IsArtinianRing.isSemisimpleRing_iff_jacobson, eq_bot_iff]
  obtain ⟨n, hn⟩ : IsNilpotent (Ring.jacobson B) :=
    Ideal.jacobson_bot (R := B) ▸ IsArtinianRing.isNilpotent_jacobson_bot
  intro x hx
  rw [Ideal.mem_bot]
  by_contra hx0
  obtain ⟨z, hz⟩ := hnd x hx0
  apply hz
  rw [hcyc]
  have hzx : z * x ∈ Ring.jacobson B := Ideal.mul_mem_left _ z hx
  apply hnil
  refine ⟨n, ?_⟩
  have hmem : (z * x) ^ n ∈ (Ring.jacobson B) ^ n := Ideal.pow_mem_pow hzx n
  rw [hn] at hmem
  exact Ideal.mem_bot.mp hmem

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (tau : A →ₗ[R] R) (hcyc : ∀ x y : A, tau (x * y) = tau (y * x))

/-- **Ambient route.** The quotient of a semisimple ring by the trace radical is semisimple. -/
theorem isSemisimpleRing_traceQuot [IsSemisimpleRing A] :
    IsSemisimpleRing (TraceQuot tau hcyc) :=
  RingHom.isSemisimpleRing_of_surjective (quotMk tau hcyc).toRingHom
    (fun x => by
      induction x using Quotient.inductionOn with
      | h a => exact ⟨a, rfl⟩)

/-- `WenzlTowerStep` with `Hn1 := TraceQuot τ`, the descended presentation and any tower map,
when the ambient algebra is semisimple. -/
theorem wenzlTowerStep_traceQuot_of_ambient [IsSemisimpleRing A] (q : Rˣ) (rank : ℕ)
    (σ : ℕ → A) [QOU.Machinery.HeckeTower.HeckeBraidedPresentationOfRank q rank A σ]
    {Hn : Type*} [Ring Hn] [Algebra R Hn] (ι : Hn →ₐ[R] TraceQuot tau hcyc) :
    (letI := heckeBraidedPresentationOfRank_quot tau hcyc q rank σ
     QOU.Machinery.HeckeTower.WenzlTowerStep R q rank Hn (TraceQuot tau hcyc)
      (fun i => quotMk tau hcyc (σ i)) ι (quotTrace tau hcyc)) := by
  letI := heckeBraidedPresentationOfRank_quot tau hcyc q rank σ
  exact ⟨fun _ _ => isSemisimpleRing_traceQuot tau hcyc⟩

/-- `WenzlTowerStep` with `Hn1 := TraceQuot τ` over a commutative ring, when the quotient is an
Artinian ring (over a field: finite-dimensional, `IsArtinianRing.of_finite`) and the descended
trace kills nilpotent classes. Non-degeneracy is `quot_pairing_nondegenerate`. -/
theorem wenzlTowerStep_traceQuot_of_nil {K : Type*} [CommRing K] {B : Type*} [Ring B] [Algebra K B]
    (tauK : B →ₗ[K] K) (hcycK : ∀ x y : B, tauK (x * y) = tauK (y * x))
    [IsArtinianRing (TraceQuot tauK hcycK)] (q : Kˣ) (rank : ℕ) (σ : ℕ → B)
    [QOU.Machinery.HeckeTower.HeckeBraidedPresentationOfRank q rank B σ]
    {Hn : Type*} [Ring Hn] [Algebra K Hn] (ι : Hn →ₐ[K] TraceQuot tauK hcycK)
    (hnil : ∀ x : TraceQuot tauK hcycK, IsNilpotent x → quotTrace tauK hcycK x = 0) :
    (letI := heckeBraidedPresentationOfRank_quot tauK hcycK q rank σ
     QOU.Machinery.HeckeTower.WenzlTowerStep K q rank Hn (TraceQuot tauK hcycK)
      (fun i => quotMk tauK hcycK (σ i)) ι (quotTrace tauK hcycK)) := by
  letI := heckeBraidedPresentationOfRank_quot tauK hcycK q rank σ
  exact ⟨fun _ hnd => isSemisimpleRing_of_trace_nondegenerate (K := K) (quotTrace tauK hcycK)
    (fun x y => by
      induction x using Quotient.inductionOn with
      | h a => induction y using Quotient.inductionOn with
        | h b => exact hcycK a b)
    hnil hnd⟩

end QOU.QBeta.MarkovTraceQuotientWenzl
