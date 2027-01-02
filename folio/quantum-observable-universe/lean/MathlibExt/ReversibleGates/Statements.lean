import MathlibExt.ReversibleGates.Constants
import MathlibExt.ReversibleGates.ExtraWire
import MathlibExt.ReversibleGates.Parity

/-!
# Circuits of Toffoli gates, in one statement

`toffoli_circuits` states every item of the page `toffoli-circuits-reversible-functions`.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace MathlibExt.ReversibleGates

open Equiv

/-- **Reversible circuits.** (1) On at most three wires the circuits of NOT, CNOT and Toffoli gates are
all permutations of the states; on four or more they are the even ones. (2) One further wire makes every
permutation a circuit. (3) With two further wires that hold `1` the Toffoli gate alone is enough, and one
further wire with a constant bit is not: the zero state would be fixed. (4) Every function `h` is computed
as `(x, 0, 1, 1) ↦ (x, h x, 1, 1)` by Toffoli gates. -/
theorem toffoli_circuits {ι κ : Type*} [DecidableEq ι] [DecidableEq κ] [Fintype ι] [Fintype κ] :
    ((Fintype.card ι ≤ 3 → Circuits ι = ⊤) ∧
      (4 ≤ Fintype.card ι → Circuits ι = alternatingGroup (ι → Bool))) ∧
    (∀ f : Perm (ι → Bool), ∃ G ∈ Circuits (Option ι), ∀ x : Option ι → Bool,
      G x none = x none ∧ ∀ i, G x (some i) = f (fun i => x (some i)) i) ∧
    ((∀ f : Perm (ι → Bool), ∃ G ∈ Toffoli (ι ⊕ Fin 2), ∀ x : ι → Bool,
        G (Sum.elim x fun _ => true) = Sum.elim (f x) fun _ => true) ∧
      ∀ G ∈ Toffoli (Option ι), ∀ (b : Bool) (f : (ι → Bool) → ι → Bool),
        (∀ x : ι → Bool, G (fun o => o.elim b x) = fun o => o.elim b (f x)) →
          f (fun _ => false) = fun _ => false) ∧
    ∀ h : (ι → Bool) → κ → Bool, ∃ G ∈ Toffoli ((ι ⊕ κ) ⊕ Fin 2), ∀ x : ι → Bool,
      G (Sum.elim (Sum.elim x fun _ => false) fun _ => true)
        = Sum.elim (Sum.elim x (h x)) fun _ => true :=
  ⟨⟨circuits_eq_top, circuits_eq_alternating⟩,
    fun f => ⟨extend f, extend_mem f, fun x => ⟨extend_none f x, extend_some f x⟩⟩,
    ⟨reversible_toffoli, fun _ hG b _ h => one_wire hG b h⟩, function_toffoli⟩

end MathlibExt.ReversibleGates
