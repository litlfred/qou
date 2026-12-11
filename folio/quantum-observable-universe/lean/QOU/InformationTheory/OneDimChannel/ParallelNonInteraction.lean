import Mathlib.Algebra.Ring.Basic

namespace QOU.Information.OneDimChannel

variable {R : Type*} [CommRing R]
variable {M : Type*}

/-- A channel algebra or link category admitting a parallel composition
    and a Markov trace. -/
class SplitLinkTrace (M : Type*) (R : Type*) [CommRing R] where
  tr_M : M → R
  parallel : M → M → M
  multiplicative : ∀ A B : M, tr_M (parallel A B) = tr_M A * tr_M B

/-- **Parallel fibres are non-interacting.**
    The Markov trace is multiplicative over split links, so the
    transmitted datum of the joint channel factorizes. -/
theorem parallel_noninteraction [inst : SplitLinkTrace M R] (F_A F_B : M) :
    inst.tr_M (inst.parallel F_A F_B) =
    inst.tr_M F_A * inst.tr_M F_B :=
  inst.multiplicative F_A F_B

/-- A one-dimensional channel modelled by its transmitted datum, a single trace
    value in `R` (the model of `prop:parallel-fibre-noninteraction`). -/
@[ext] structure TraceChannel (R : Type*) where
  /-- The transmitted datum `tr_M(F)`. -/
  trace : R

/-- Parallel placement: the channel whose trace is the product of the traces. -/
def TraceChannel.parallel (A B : TraceChannel R) : TraceChannel R := ⟨A.trace * B.trace⟩

/-- The vacuum channel, of trace `1`. -/
def TraceChannel.vacuum : TraceChannel R := ⟨1⟩

/-- **Parallel placement forms a commutative monoid** (`prop:parallel-fibre-noninteraction`).
    The product rule holds by definition; associativity, commutativity and the two
    vacuum identities follow from the ring laws of `R`. -/
theorem parallel_fibre_noninteraction_statement :
    (∀ A B : TraceChannel R, (A.parallel B).trace = A.trace * B.trace) ∧
    (∀ A B : TraceChannel R, A.parallel B = B.parallel A) ∧
    (∀ A B C : TraceChannel R, (A.parallel B).parallel C = A.parallel (B.parallel C)) ∧
    (∀ A : TraceChannel R, TraceChannel.vacuum.parallel A = A) ∧
    (∀ A : TraceChannel R, A.parallel TraceChannel.vacuum = A) := by
  refine ⟨fun _ _ => rfl, fun A B => ?_, fun A B C => ?_, fun A => ?_, fun A => ?_⟩
  · ext; exact mul_comm _ _
  · ext; exact mul_assoc _ _ _
  · ext; exact one_mul _
  · ext; exact mul_one _

end QOU.Information.OneDimChannel
