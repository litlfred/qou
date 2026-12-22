import Mathlib.Computability.PostTuringMachine
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Instances.Discrete
import Mathlib.Topology.ContinuousOn
import Mathlib.Algebra.Group.Fin.Basic
import Mathlib.Topology.Order

/-!
# A Turing machine as a homeomorphism of a compact space

Second layer of `prop:reeb-turing-completeness-classical`. Two constructions.

**The machine as a continuous map.** A Post-Turing machine with alphabet `Fin (b + 1)` and
states `Fin (a + 1)` acts on `MachineSpace a b = Fin (a + 2) × (ℤ → Fin (b + 1))`: a control
symbol, where `0` means halted, and a two-way infinite tape read at position `0`. One step looks
at one cell, so `machineMap` is continuous. This is Moore's picture of a machine as a shift with a
local rule. `halts_iff` says that the machine halts exactly when the orbit reaches control `0`.

**Making it invertible.** A machine step forgets data, so `machineMap` is not injective, while a
first-return map of a flow must be. For any continuous self-map `f` of a topological abelian group
`G`, the map `s ↦ (i ↦ s (i + 1) + [i = 0] f (s 0))` on `ℤ → G` is a homeomorphism
(`historyHomeo`). Cell `0` carries the state, the negative cells store its past, and the positive
cells supply zeros. Started at a sequence supported at `0`, cell `0` runs through the orbit of `f`
exactly (`historyMap_iterate`).
-/

open Turing Function

namespace QOU.InformationTheory

section History
variable {G : Type*} [AddCommGroup G]

/-- Shift the sequence and add `f (s 0)` to the incoming cell. -/
def historyMap (f : G → G) (s : ℤ → G) : ℤ → G := fun i =>
  if i = 0 then s 1 + f (s 0) else s (i + 1)

/-- The inverse: recover the overwritten cell from the stored past. -/
def historyInv (f : G → G) (t : ℤ → G) : ℤ → G := fun i =>
  if i = 1 then t 0 - f (t (-1)) else t (i - 1)

theorem historyInv_historyMap (f : G → G) (s : ℤ → G) : historyInv f (historyMap f s) = s := by
  funext i
  by_cases h : i = 1
  · subst h; simp [historyInv, historyMap]
  · have : i - 1 ≠ 0 := by omega
    simp [historyInv, historyMap, h, this]

theorem historyMap_historyInv (f : G → G) (t : ℤ → G) : historyMap f (historyInv f t) = t := by
  funext i
  by_cases h : i = 0
  · subst h; simp [historyInv, historyMap]
  · simp [historyInv, historyMap, h]

variable [TopologicalSpace G] [IsTopologicalAddGroup G]

/-- **Reversible history extension.** For continuous `f` the history map is a homeomorphism of
`ℤ → G`. -/
def historyHomeo (f : G → G) (hf : Continuous f) : (ℤ → G) ≃ₜ (ℤ → G) where
  toFun := historyMap f
  invFun := historyInv f
  left_inv := historyInv_historyMap f
  right_inv := historyMap_historyInv f
  continuous_toFun := by
    refine continuous_pi fun i => ?_
    unfold historyMap
    split_ifs
    · exact (continuous_apply 1).add (hf.comp (continuous_apply 0))
    · exact continuous_apply _
  continuous_invFun := by
    refine continuous_pi fun i => ?_
    unfold historyInv
    split_ifs
    · exact (continuous_apply 0).sub (hf.comp (continuous_apply (-1)))
    · exact continuous_apply _

omit [TopologicalSpace G] [IsTopologicalAddGroup G] in
/-- Started at a sequence supported at `0`, cell `0` follows the orbit of `f`. -/
theorem historyMap_iterate (f : G → G) (x : G) (n : ℕ) :
    ((historyMap f)^[n] (Pi.single 0 x)) 0 = f^[n] x ∧
      ∀ i : ℤ, 0 < i → ((historyMap f)^[n] (Pi.single 0 x)) i = 0 := by
  induction n with
  | zero => exact ⟨by simp, fun i hi => by simp [hi.ne']⟩
  | succ n ih =>
    rw [iterate_succ_apply', iterate_succ_apply']
    refine ⟨?_, fun i hi => ?_⟩
    · simp [historyMap, ih.1, ih.2 1 one_pos]
    · simp [historyMap, hi.ne', ih.2 (i + 1) (by omega)]

end History

section Machine
variable {a b : ℕ}

/-- Control symbol (`0` is halted) and a two-way infinite tape read at position `0`. -/
abbrev MachineSpace (a b : ℕ) : Type := Fin (a + 2) × (ℤ → Fin (b + 1))

/-- The action of a move or a write on the tape, seen from the head. -/
def actTape : TM0.Stmt (Fin (b + 1)) → (ℤ → Fin (b + 1)) → ℤ → Fin (b + 1)
  | .move .left, T => fun i => T (i - 1)
  | .move .right, T => fun i => T (i + 1)
  | .write c, T => fun i => if i = 0 then c else T i

/-- One step, with the control symbol and the scanned cell given separately. -/
def machineMapAux (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1))) (c : Fin (a + 2) × Fin (b + 1))
    (T : ℤ → Fin (b + 1)) : MachineSpace a b :=
  Fin.cases (0, T) (fun q => match M q c.2 with
    | none => (0, T)
    | some (q', s) => (q'.succ, actTape s T)) c.1

/-- One step of the machine; halted configurations are fixed. -/
def machineMap (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1))) (x : MachineSpace a b) :
    MachineSpace a b := machineMapAux M (x.1, x.2 0) x.2

theorem continuous_actTape (s : TM0.Stmt (Fin (b + 1))) : Continuous (actTape s) := by
  refine continuous_pi fun i => ?_
  rcases s with (_ | _) | c
  · exact continuous_apply _
  · exact continuous_apply _
  · change Continuous fun T : ℤ → Fin (b + 1) => if i = 0 then c else T i
    split_ifs
    · exact continuous_const
    · exact continuous_apply _

/-- A machine step reads one cell, so it is continuous. -/
theorem continuous_machineMap (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1))) :
    Continuous (machineMap M) := by
  have h : Continuous fun p : (Fin (a + 2) × Fin (b + 1)) × (ℤ → Fin (b + 1)) =>
      machineMapAux M p.1 p.2 := by
    refine continuous_prod_of_discrete_left.2 fun ⟨q, c⟩ => ?_
    change Continuous fun T => machineMapAux M (q, c) T
    unfold machineMapAux
    refine Fin.cases ?_ (fun q => ?_) q
    · exact continuous_const.prodMk continuous_id
    · simp only [Fin.cases_succ]
      rcases M q c with _ | ⟨q', s⟩
      · exact continuous_const.prodMk continuous_id
      · exact continuous_const.prodMk (continuous_actTape s)
  have h₀ : Continuous fun x : MachineSpace a b => x.2 0 := (continuous_apply 0).comp continuous_snd
  exact h.comp ((continuous_fst.prodMk h₀).prodMk continuous_snd)

/-- A machine configuration as a point of the space. -/
def encodeCfg (c : TM0.Cfg (Fin (b + 1)) (Fin (a + 1))) : MachineSpace a b := (c.q.succ, c.Tape.nth)

/-- The map carries a configuration to its successor, and to control `0` when there is none. -/
theorem machineMap_encodeCfg (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1)))
    (c : TM0.Cfg (Fin (b + 1)) (Fin (a + 1))) :
    machineMap M (encodeCfg c) = match TM0.step M c with
      | none => (0, c.Tape.nth)
      | some c' => encodeCfg c' := by
  obtain ⟨q, T⟩ := c
  simp only [machineMap, machineMapAux, encodeCfg, Fin.cases_succ, TM0.step, Tape.nth_zero]
  rcases M q T.1 with _ | ⟨q', (_ | _) | c⟩
  · rfl
  · simp only [Option.map_some, actTape]; congr 1; funext i; exact (Tape.move_left_nth T i).symm
  · simp only [Option.map_some, actTape]; congr 1; funext i; exact (Tape.move_right_nth T i).symm
  · simp only [Option.map_some, actTape]; congr 1; funext i; exact (Tape.write_nth c T).symm

/-- The orbit of a configuration reaches control `0` exactly when the machine halts on it. -/
theorem halts_iff (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1)))
    (c : TM0.Cfg (Fin (b + 1)) (Fin (a + 1))) :
    (∃ n, ((machineMap M)^[n] (encodeCfg c)).1 = 0) ↔ (Turing.eval (TM0.step M) c).Dom := by
  constructor
  · rintro ⟨n, hn⟩
    induction n generalizing c with
    | zero => exact absurd hn (Fin.succ_ne_zero _)
    | succ n ih =>
      rw [iterate_succ_apply, machineMap_encodeCfg] at hn
      rcases e : TM0.step M c with _ | c'
      · exact Part.dom_iff_mem.2 ⟨c, mem_eval.2 ⟨.refl, e⟩⟩
      · rw [e] at hn
        rw [reaches_eval (Relation.ReflTransGen.single (show c' ∈ TM0.step M c from e))]
        exact ih c' hn
  · intro h
    obtain ⟨c', hc'⟩ := Part.dom_iff_mem.1 h
    obtain ⟨hr, hn⟩ := mem_eval.1 hc'
    clear h hc'
    induction hr using Relation.ReflTransGen.head_induction_on with
    | refl => exact ⟨1, by rw [iterate_one, machineMap_encodeCfg, hn]⟩
    | head h _ ih =>
      obtain ⟨n, hn'⟩ := ih
      refine ⟨n + 1, ?_⟩
      rw [iterate_succ_apply, machineMap_encodeCfg, show TM0.step M _ = some _ from h]
      exact hn'

end Machine

end QOU.InformationTheory
