/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import MathlibExt.ReversibleGates.ExtraWire

/-!
# The Toffoli gate with two constant wires computes everything

Two more wires that hold the constant `1` turn the Toffoli gate into a CNOT gate and into a NOT
gate. So Toffoli gates alone, with these two constants and one wire that holds any bit, compute
every reversible function, and with zero outputs as well they compute every function.
-/

namespace MathlibExt.ReversibleGates

open Equiv

variable {κ : Type*} [DecidableEq κ]

/-- The circuits of Toffoli gates: every gate has exactly two controls. -/
def Toffoli (κ : Type*) [DecidableEq κ] : Subgroup (Perm (κ → Bool)) :=
  Subgroup.closure {g | ∃ (S : Finset κ) (t : κ), t ∉ S ∧ S.card = 2 ∧ g = gate S t}

/-- A state of the wires `κ`, with two more wires that hold `1`. -/
def pad (x : κ → Bool) : κ ⊕ Fin 2 → Bool := Sum.elim x fun _ => true

/-- A gate with at most two controls is a Toffoli gate with constants on the missing controls. -/
theorem gate_pad {S : Finset κ} {t : κ} (tS : t ∉ S) (hS : S.card ≤ 2) :
    ∃ G ∈ Toffoli (κ ⊕ Fin 2), ∀ x, G (pad x) = pad (gate S t x) := by
  obtain ⟨T, _, cT⟩ := Finset.exists_subset_card_eq (s := (Finset.univ : Finset (Fin 2)))
    (n := 2 - S.card) (by rw [Finset.card_univ, Fintype.card_fin]; omega)
  refine ⟨gate (S.disjSum T) (.inl t), Subgroup.subset_closure ⟨_, _, by simpa using tS, ?_, rfl⟩,
    fun x => funext fun u => ?_⟩
  · rw [Finset.card_disjSum, cT]; omega
  · have c : ctrl (S.disjSum T) (.inl t) (pad x) = ctrl S t x := by
      unfold ctrl; exact decide_eq_decide.2 (by simp [pad])
    rw [gate_apply, c]
    cases u with
    | inl i => simp [pad, gate_apply]
    | inr i => simp [pad]

/-- A circuit of NOT, CNOT and Toffoli gates is a circuit of Toffoli gates with two constants. -/
theorem exists_toffoli {g : Perm (κ → Bool)} (hg : g ∈ Circuits κ) :
    ∃ G ∈ Toffoli (κ ⊕ Fin 2), ∀ x, G (pad x) = pad (g x) := by
  induction hg using Subgroup.closure_induction with
  | mem g h => obtain ⟨S, t, tS, hS, rfl⟩ := h; exact gate_pad tS hS
  | one => exact ⟨1, one_mem _, fun _ => rfl⟩
  | mul g h _ _ ig ih =>
    obtain ⟨G, mG, eG⟩ := ig
    obtain ⟨H, mH, eH⟩ := ih
    exact ⟨G * H, mul_mem mG mH, fun x => by rw [Perm.mul_apply, eH, eG, Perm.mul_apply]⟩
  | inv g _ ig =>
    obtain ⟨G, mG, eG⟩ := ig
    exact ⟨G⁻¹, inv_mem mG, fun x => by rw [Perm.inv_eq_iff_eq, eG, Perm.apply_inv_self]⟩

/-- **Toffoli gates compute every reversible function.** The three further wires hold `b`, `1`
and `1`, and they are returned unchanged. -/
theorem reversible_toffoli [Fintype κ] (f : Perm (κ → Bool)) :
    ∃ G ∈ Toffoli (Option κ ⊕ Fin 2), ∀ (x : κ → Bool) (b : Bool),
      G (pad fun o => o.elim b x) = pad fun o => o.elim b (f x) := by
  obtain ⟨G, mG, eG⟩ := exists_toffoli (extend_mem f)
  refine ⟨G, mG, fun x b => ?_⟩
  rw [eG]
  congr 1

/-- The reversible function `(x, y) ↦ (x, y ⊕ h x)` of a function `h`. -/
def graphPerm {ι κ : Type*} (h : (ι → Bool) → κ → Bool) : Perm (ι ⊕ κ → Bool) where
  toFun z := Sum.elim (fun i => z (.inl i)) fun k => xor (z (.inr k)) (h (fun i => z (.inl i)) k)
  invFun z := Sum.elim (fun i => z (.inl i)) fun k => xor (z (.inr k)) (h (fun i => z (.inl i)) k)
  left_inv z := funext fun u => by cases u <;> simp
  right_inv z := funext fun u => by cases u <;> simp

/-- **Toffoli gates compute every function.** The input `x` is kept, and the value `h x` appears
on wires that held `0`. -/
theorem function_toffoli {ι κ : Type*} [DecidableEq ι] [DecidableEq κ] [Fintype ι] [Fintype κ]
    (h : (ι → Bool) → κ → Bool) :
    ∃ G ∈ Toffoli (Option (ι ⊕ κ) ⊕ Fin 2), ∀ (x : ι → Bool) (b : Bool),
      G (pad fun o => o.elim b (Sum.elim x fun _ => false)) =
        pad fun o => o.elim b (Sum.elim x (h x)) := by
  obtain ⟨G, mG, eG⟩ := reversible_toffoli (graphPerm h)
  refine ⟨G, mG, fun x b => ?_⟩
  rw [eG]
  congr 1
  funext o
  rcases o with _ | i | k
  · rfl
  · rfl
  · exact Bool.false_xor _

end MathlibExt.ReversibleGates
