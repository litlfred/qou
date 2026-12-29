/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import MathlibExt.ReversibleGates.Edges

/-!
# The Toffoli gate with two constant wires computes everything

Two more wires that hold the constant `1` turn the Toffoli gate into a CNOT gate and into a NOT
gate. A gate with more controls leaves these wires unused, and one of them serves as the spare
wire. So Toffoli gates alone, with these two constants, compute every reversible function, and with
zero outputs as well they compute every function. One constant wire is not enough.
-/

namespace MathlibExt.ReversibleGates

open Equiv

variable {κ : Type*} [DecidableEq κ]

/-- A state of the wires `κ`, with two more wires that hold `1`. -/
def pad (x : κ → Bool) : κ ⊕ Fin 2 → Bool := Sum.elim x fun _ => true

/-- A controlled gate is a circuit of Toffoli gates with two constants. -/
theorem gate_pad {S : Finset κ} {t : κ} (tS : t ∉ S) :
    ∃ G ∈ Toffoli (κ ⊕ Fin 2), ∀ x, G (pad x) = pad (gate S t x) := by
  obtain ⟨T, _, cT⟩ := Finset.exists_subset_card_eq (s := (Finset.univ : Finset (Fin 2)))
    (n := 2 - S.card) (by rw [Finset.card_univ, Fintype.card_fin]; omega)
  have tT : (.inl t : κ ⊕ Fin 2) ∉ S.disjSum T := by simpa using tS
  refine ⟨gate (S.disjSum T) (.inl t), ?_, fun x => funext fun u => ?_⟩
  · rcases Nat.lt_or_ge 2 S.card with h | h
    · have T0 : T = ∅ := Finset.card_eq_zero.1 (by omega)
      exact gate_mem_toffoli _ _ tT (by rw [Finset.card_disjSum]; omega)
        ⟨.inr 0, by simp [T0], by simp⟩
    · exact Subgroup.subset_closure ⟨_, _, tT, by rw [Finset.card_disjSum, cT]; omega, rfl⟩
  · have c : ctrl (S.disjSum T) (.inl t) (pad x) = ctrl S t x := by
      unfold ctrl; exact decide_eq_decide.2 (by simp [pad])
    rw [gate_apply, c]
    cases u with
    | inl i => simp [pad, gate_apply]
    | inr i => simp [pad]

/-- The permutations that Toffoli gates compute with two constants. -/
def Computed (κ : Type*) [DecidableEq κ] : Subgroup (Perm (κ → Bool)) where
  carrier := {g | ∃ G ∈ Toffoli (κ ⊕ Fin 2), ∀ x, G (pad x) = pad (g x)}
  one_mem' := ⟨1, one_mem _, fun _ => rfl⟩
  mul_mem' := fun ⟨G, mG, eG⟩ ⟨H, mH, eH⟩ =>
    ⟨G * H, mul_mem mG mH, fun x => by rw [Perm.mul_apply, eH, eG, Perm.mul_apply]⟩
  inv_mem' := fun ⟨G, mG, eG⟩ =>
    ⟨G⁻¹, inv_mem mG, fun x => by rw [Perm.inv_eq_iff_eq, eG, Equiv.Perm.inv_def, Equiv.apply_symm_apply]⟩

theorem circuits_le : Circuits κ ≤ Computed κ :=
  (Subgroup.closure_le _).2 fun _ ⟨_, _, tS, _, e⟩ => e ▸ gate_pad tS

/-- **Toffoli gates compute every reversible function**, with two further wires that hold `1` and
are returned unchanged. -/
theorem reversible_toffoli [Fintype κ] (f : Perm (κ → Bool)) :
    ∃ G ∈ Toffoli (κ ⊕ Fin 2), ∀ x, G (pad x) = pad (f x) := by
  refine mem_of_edges (K := Computed κ) (fun z t => ?_) f
  obtain ⟨c, rfl⟩ := exists_flips z
  rw [← flips_nb, swap_flips, ← edge_ones]
  exact mul_mem (mul_mem (circuits_le (flips_mem c)) (gate_pad (Finset.notMem_erase t _)))
    (inv_mem (circuits_le (flips_mem c)))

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
    ∃ G ∈ Toffoli ((ι ⊕ κ) ⊕ Fin 2), ∀ x : ι → Bool,
      G (pad (Sum.elim x fun _ => false)) = pad (Sum.elim x (h x)) := by
  obtain ⟨G, mG, eG⟩ := reversible_toffoli (graphPerm h)
  refine ⟨G, mG, fun x => ?_⟩
  rw [eG]
  congr 1
  funext o
  rcases o with i | k
  · rfl
  · exact Bool.false_xor _

/-- Toffoli gates fix every state in which at most one wire holds `1`. -/
theorem toffoli_fix {G : Perm (κ → Bool)} (hG : G ∈ Toffoli κ) {x : κ → Bool}
    (hx : ∀ i j, x i = true → x j = true → i = j) : G x = x := by
  refine (Subgroup.closure_le (K := MulAction.stabilizer (Perm (κ → Bool)) x)).2 ?_ hG
  rintro _ ⟨S, t, tS, hS, rfl⟩
  obtain ⟨a, b, hab, rfl⟩ := Finset.card_eq_two.1 hS
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at tS
  have c : ctrl {a, b} t x = false := decide_eq_false fun h =>
    hab (hx a b (h a (by simp) (Ne.symm tS.1)) (h b (by simp) (Ne.symm tS.2)))
  refine funext fun u => ?_
  change gate {a, b} t x u = x u
  rw [gate_apply, c]
  split_ifs with e
  · rw [e, Bool.xor_false]
  · rfl

/-- **One constant wire is not enough**: whatever it holds, a circuit of Toffoli gates that returns
it unchanged computes a function that fixes the zero state. -/
theorem one_wire {G : Perm (Option κ → Bool)} (hG : G ∈ Toffoli (Option κ)) (b : Bool)
    {f : (κ → Bool) → κ → Bool}
    (h : ∀ x : κ → Bool, G (fun o => o.elim b x) = fun o => o.elim b (f x)) :
    f (fun _ => false) = fun _ => false := by
  have k := h fun _ => false
  rw [toffoli_fix hG fun i j hi hj => by
    cases i <;> cases j <;>
      first | rfl | exact absurd hj Bool.false_ne_true | exact absurd hi Bool.false_ne_true] at k
  exact funext fun i => (congrFun k (some i)).symm

end MathlibExt.ReversibleGates
