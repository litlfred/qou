import QOU.Transcendental.InformationTheory.ReversibleHistoryMap
import QOU.Transcendental.InformationTheory.SuspensionFlow
import QOU.InformationTheory.UniversalTuringMachine

/-!
# Turing-complete suspension flows

Fourth layer of `prop:reeb-turing-completeness-classical`. Every Post-Turing machine `M` with
finite alphabet and states gives a homeomorphism `machineHomeo M` of a compact space, and its
suspension flow simulates `M`: the forward orbit of the point that encodes an input word enters the
open region `haltRegion M` exactly when `M` halts on that word (`reaches_haltRegion_iff`). For the
universal machine this makes reachability undecidable, although the starting points come from a
computable family of words (`exists_flow_reachability_not_computable`).

The time ring `R` is abstract. The real case is
`QOU.Transcendental.InformationTheory.TuringSuspensionReal`.

**What this does not prove.** Cardona, Miranda, Peralta-Salas and Presas realise such a return map
inside a Reeb flow on a closed contact 3-manifold [cardona2021]. That step embeds the symbolic
space as a Cantor set in a disk, extends the map to an area-preserving diffeomorphism, and realises
the diffeomorphism as a return map of a contact form. Mathlib has no contact forms, no
area-preserving extension theorem and no smooth suspension, so that step stays cited.
-/

open Turing Function Topology

namespace QOU.InformationTheory

open Nat.Partrec (Code)

variable {a b : ℕ}

/-- Two-way infinite sequences of machine configurations: the present in cell `0`, the past in the
negative cells. -/
abbrev HistorySpace (a b : ℕ) : Type := ℤ → MachineSpace a b

/-- The machine as a homeomorphism of a compact space. -/
def machineHomeo (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1))) :
    HistorySpace a b ≃ₜ HistorySpace a b :=
  historyHomeo (machineMap M) (continuous_machineMap M)

/-- The initial configuration on the word `l`, with empty past. -/
def startSeq (l : List (Fin (b + 1))) : HistorySpace a b :=
  Pi.single 0 (encodeCfg (TM0.init l))

/-- The sequences whose present configuration is halted. -/
def haltedSet (a b : ℕ) : Set (HistorySpace a b) := {s | (s 0).1 = 0}

theorem isClopen_haltedSet : IsClopen (haltedSet a b) :=
  (isClopen_discrete ({0} : Set (Fin (a + 2)))).preimage
    (continuous_fst.comp (continuous_apply 0))

/-- The homeomorphism simulates the machine. -/
theorem machineHomeo_iterate_mem_iff (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1)))
    (l : List (Fin (b + 1))) :
    (∃ n : ℕ, (machineHomeo M)^[n] (startSeq l) ∈ haltedSet a b) ↔ (TM0.eval M l).Dom := by
  have h : ∀ n : ℕ, (machineHomeo M)^[n] (startSeq l) 0 =
      (machineMap M)^[n] (encodeCfg (TM0.init l)) :=
    fun n => (historyMap_iterate (machineMap M) _ n).1
  simp only [haltedSet, Set.mem_setOf_eq, h]
  exact halts_iff M _

variable (R : Type*) [Ring R]

/-- The point of the cross-section that encodes the input word `l`. -/
def startPoint (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1))) (l : List (Fin (b + 1))) :
    Suspension R (machineHomeo M) :=
  Suspension.mk _ (startSeq l) 0

variable [LinearOrder R]

/-- The region over the halted sequences. -/
def haltRegion (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1))) :
    Set (Suspension R (machineHomeo M)) :=
  Suspension.region (machineHomeo M) (haltedSet a b)

variable [TopologicalSpace R] [IsTopologicalRing R]

theorem isOpen_haltRegion [OrderTopology R] (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1))) :
    IsOpen (haltRegion R M) :=
  Suspension.isOpen_region isClopen_haltedSet.isOpen

variable [IsStrictOrderedRing R] [DenselyOrdered R]

/-- **The suspension flow simulates the machine.** The forward orbit of the point of `l` enters the
halt region exactly when the machine halts on `l`. -/
theorem reaches_haltRegion_iff (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1)))
    (l : List (Fin (b + 1))) :
    (∃ t : R, 0 ≤ t ∧ Suspension.flow (machineHomeo M) t (startPoint R M l) ∈ haltRegion R M) ↔
      (TM0.eval M l).Dom :=
  (Suspension.reaches_region_iff _ _).trans (machineHomeo_iterate_mem_iff M l)

/-- **Reachability for a suspension flow is undecidable.** For one fixed machine and a computable
family of input words, no algorithm decides whether the forward orbit of the `n`-th starting point
enters the halt region. -/
theorem exists_flow_reachability_not_computable :
    ∃ (a b : ℕ) (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1))) (w : ℕ → List (Fin (b + 1))),
      Computable w ∧
      ¬ ComputablePred fun n : ℕ => ∃ t : R, 0 ≤ t ∧
        Suspension.flow (machineHomeo M) t (startPoint R M (w n)) ∈ haltRegion R M := by
  obtain ⟨a, b, M, w, hw, h⟩ := exists_universal_machine
  refine ⟨a, b, M, w, hw, fun hc => ComputablePred.halting_problem 0 ?_⟩
  obtain ⟨d, hd, hp⟩ := ComputablePred.computable_iff.1 hc
  refine ComputablePred.computable_iff.2
    ⟨fun c => d (Encodable.encode c), hd.comp Computable.encode, funext fun c => ?_⟩
  rw [← congrFun hp (Encodable.encode c), reaches_haltRegion_iff, h, Denumerable.ofNat_encode]

end QOU.InformationTheory
