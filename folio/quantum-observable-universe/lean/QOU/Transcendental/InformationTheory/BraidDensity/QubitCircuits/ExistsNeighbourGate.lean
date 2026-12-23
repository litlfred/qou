import QOU.Transcendental.InformationTheory.BraidDensity.QubitCircuits.ActMove

/-!
# exists neighbour gate

One step of `QubitCircuits.lean`.

Archimedean step: T3 `exists_neighbour_gate`
-/

namespace QOU.InformationTheory

open Finset Function

/-- A gate on two different qubits. -/
structure QGate (m : ℕ) where
  /-- the first qubit -/
  fst : Fin m
  /-- the second qubit -/
  snd : Fin m
  ne : fst ≠ snd
  /-- the unitary operator on the two qubits -/
  op : unitary (Two →L[ℂ] Two)

/-- The operation of a circuit; the first gate of the list acts first. -/
noncomputable def run {m : ℕ} (G : List (QGate m)) (ψ : Reg m) : Reg m :=
  G.foldl (fun ψ g => act g.fst g.snd g.op ψ) ψ

/-- The operation of a circuit of gates on neighbouring qubits, each named by its first qubit. -/
noncomputable def runN {m : ℕ} (G : List (Fin (m + 1) × unitary (Two →L[ℂ] Two)))
    (ψ : Reg (m + 2)) : Reg (m + 2) :=
  G.foldl (fun ψ g => act g.1.castSucc g.1.succ g.2 ψ) ψ

theorem exists_neighbour_gate {m : ℕ} : ∀ (d : ℕ) (i j : Fin (m + 2)), i.val + d + 1 = j.val →
    ∀ U : unitary (Two →L[ℂ] Two), ∃ G : List (Fin (m + 1) × unitary (Two →L[ℂ] Two)),
      G.length ≤ 2 * d + 1 ∧ ∀ ψ, runN G ψ = act i j U ψ
  | 0, i, j, h, U => by
    obtain ⟨k, rfl⟩ : ∃ k : Fin (m + 1), i = k.castSucc := ⟨⟨i, by omega⟩, rfl⟩
    obtain rfl : j = k.succ := Fin.ext (by simpa using h.symm)
    exact ⟨[(k, U)], by simp, fun ψ => rfl⟩
  | d + 1, i, j, h, U => by
    obtain ⟨l, rfl⟩ : ∃ l : Fin (m + 1), j = l.succ := ⟨⟨j - 1, by omega⟩, Fin.ext (by simp; omega)⟩
    have hl : i.val + d + 1 = l.val := by simp at h; omega
    obtain ⟨G, h1, h2⟩ := exists_neighbour_gate d i l.castSucc hl U
    refine ⟨(l, exch) :: (G ++ [(l, exch)]), by simp; omega, fun ψ => ?_⟩
    have h3 : runN ((l, exch) :: (G ++ [(l, exch)])) ψ =
        act l.castSucc l.succ exch (runN G (act l.castSucc l.succ exch ψ)) := by
      simp only [runN, List.foldl_cons, List.foldl_append, List.foldl_nil]
    rw [h3, h2]
    refine act_move ?_ ?_ ?_ U ψ <;> intro e <;> have := congrArg Fin.val e <;> simp at this <;> omega

end QOU.InformationTheory
