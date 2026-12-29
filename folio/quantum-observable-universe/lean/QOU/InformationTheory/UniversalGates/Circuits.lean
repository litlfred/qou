import QOU.InformationTheory.UniversalGates.TwoWires
import QOU.InformationTheory.QubitPlacement

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Real gates, circuits, and universal sets of gates

A real gate is an orthogonal kernel on finitely many wires. A set of gates is universal when
circuits over it approximate every real gate, with extra wires prepared by a circuit over the same
set. This is the definition in Section 2 of the source, for real gates.

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {R : Type*} [CommRing R]

/-! ### Gates, bases and circuits -/

/-- A real gate: an operator on the states of finitely many wires, given by its entries. -/
structure RealGate (R : Type*) where
  /-- the number of wires -/
  arity : ℕ
  /-- the entries -/
  kernel : BitVec arity → BitVec arity → R

/-- A kernel that preserves the norm of every real state. -/
def IsOrthogonal {k : ℕ} (κ : BitVec k → BitVec k → R) : Prop :=
  ∀ Φ : RealQState R k, normSq (applyRealOp κ Φ) = normSq Φ

/-- A gate of the set `G`, applied to chosen wires among `n`. -/
structure PlacedGate (G : Set (RealGate R)) (n : ℕ) where
  /-- the gate -/
  gate : RealGate R
  mem : gate ∈ G
  /-- the wires, in order -/
  wires : Fin gate.arity ↪ Fin n

/-- The operator of a placed gate on all wires. -/
def PlacedGate.kernel {G : Set (RealGate R)} {n : ℕ} (g : PlacedGate G n) :
    BitVec n → BitVec n → R := placeKernel g.wires g.gate.kernel

/-- A circuit over `G` on `n` wires, applied from left to right. -/
abbrev Circuit (G : Set (RealGate R)) (n : ℕ) : Type _ := List (PlacedGate G n)

/-- The state after a circuit. -/
def Circuit.eval {G : Set (RealGate R)} {n : ℕ} (C : Circuit G n) (Φ : RealQState R n) :
    RealQState R n := evalRealOpCircuit (C.map PlacedGate.kernel) Φ

lemma Circuit.eval_nil {G : Set (RealGate R)} {n : ℕ} (Φ : RealQState R n) :
    Circuit.eval ([] : Circuit G n) Φ = Φ := rfl

lemma Circuit.eval_cons {G : Set (RealGate R)} {n : ℕ} (g : PlacedGate G n) (C : Circuit G n)
    (Φ : RealQState R n) : Circuit.eval (g :: C) Φ = Circuit.eval C (applyRealOp g.kernel Φ) := rfl

lemma Circuit.eval_append {G : Set (RealGate R)} {n : ℕ} (C D : Circuit G n)
    (Φ : RealQState R n) : Circuit.eval (C ++ D) Φ = Circuit.eval D (Circuit.eval C Φ) := by
  simp [Circuit.eval, evalRealOpCircuit]

/-- The basis state `|b⟩`. -/
def basisState {k : ℕ} (b : BitVec k) : RealQState R k := fun x => if x = b then 1 else 0

/-- The product state of `r` wires followed by `a` wires. -/
def tensor {r a : ℕ} (ξ : RealQState R r) (Ψ : RealQState R a) : RealQState R (r + a) :=
  fun x => ξ (fun i => x (Fin.castAdd a i)) * Ψ (fun i => x (Fin.natAdd r i))

/-- **Universality** (Section 2 of the source, for real gates). Every real gate is
approximated to every precision by a circuit over `G` that uses extra wires in a state `Ψ`, itself
made by a circuit over `G` from a basis state. -/
def IsUniversal [LinearOrder R] (G : Set (RealGate R)) : Prop :=
  ∀ (r : ℕ) (U : BitVec r → BitVec r → R), IsOrthogonal U → ∀ ε : R, 0 < ε →
    ∃ (a : ℕ) (b : BitVec a) (A : Circuit G a) (C : Circuit G (r + a)), ∀ ξ : RealQState R r,
      normSq (fun x => C.eval (tensor ξ (A.eval (basisState b))) x -
        tensor (applyRealOp U ξ) (A.eval (basisState b)) x) ≤ ε ^ 2 * normSq ξ

/-! ### The gates of the theorems -/

/-- The operator that permutes the basis states by the involution `p`. -/
def permKernel {k : ℕ} (p : BitVec k → BitVec k) : BitVec k → BitVec k → R :=
  fun x y => if y = p x then 1 else 0

lemma applyRealOp_permKernel {k : ℕ} (p : BitVec k → BitVec k) (Φ : RealQState R k)
    (x : BitVec k) : applyRealOp (permKernel p) Φ x = Φ (p x) := by
  simp [applyRealOp, permKernel]

/-- The Toffoli gate: it flips the third wire when the first two are set. -/
def toffoliGate : RealGate R := ⟨3, permKernel (toffoliPerm 0 1 2)⟩

/-- The controlled NOT gate: it flips the second wire when the first is set. -/
def cnotGate : RealGate R := ⟨2, permKernel (cnotPerm 0 1)⟩

/-- A gate on one wire with entries `S x y`. -/
def oneGate (S : Bool → Bool → R) : RealGate R := ⟨1, fun x y => S (x 0) (y 0)⟩

/-- The columns of `S` are orthonormal. -/
def IsRealGate (S : Bool → Bool → R) : Prop :=
  ∀ y y', ∑ x, S x y * S x y' = if y = y' then 1 else 0

/-- `S` maps each basis state to a multiple of a basis state. -/
def PreservesBasis (S : Bool → Bool → R) : Prop := ∀ y, ∃ x, ∀ z, z ≠ x → S z y = 0

/-- The square of a gate on one wire. -/
def sq (S : Bool → Bool → R) : Bool → Bool → R := fun x y => ∑ z, S x z * S z y

/-! ### Placed gates -/

variable {k n : ℕ}

lemma place_perm {σ : Fin k → Fin n} {p : BitVec k → BitVec k} {P : BitVec n → BitVec n}
    (h1 : ∀ x, P x ∘ σ = p (x ∘ σ)) (h2 : ∀ x j, (∀ i, σ i ≠ j) → P x j = x j) :
    placeKernel σ (permKernel p : BitVec k → BitVec k → R) = permKernel P := by
  funext x y
  unfold placeKernel permKernel
  by_cases h : y = P x
  · subst h
    rw [if_pos fun j hj => (h2 x j hj).symm, if_pos (h1 x), if_pos rfl]
  · rw [if_neg h]
    split_ifs with h3 h4
    · refine absurd (funext fun j => ?_) h
      by_cases hj : ∃ i, σ i = j
      · obtain ⟨i, rfl⟩ := hj
        exact (congrFun h4 i).trans (congrFun (h1 x) i).symm
      · push_neg at hj; rw [h2 x j hj, h3 j hj]
    · rfl
    · rfl

lemma flipBit_comp {σ : Fin k → Fin n} (hσ : Function.Injective σ) (i : Fin k) (x : BitVec n) :
    flipBit (σ i) x ∘ σ = flipBit i (x ∘ σ) := by
  funext j
  by_cases h : j = i
  · subst h; simp
  · rw [Function.comp_apply, flipBit_of_ne _ _ (hσ.ne h), flipBit_of_ne _ _ h]; rfl

lemma place_toffoli {σ : Fin 3 → Fin n} (hσ : Function.Injective σ) :
    placeKernel σ (permKernel (toffoliPerm 0 1 2) : BitVec 3 → BitVec 3 → R) =
      permKernel (toffoliPerm (σ 0) (σ 1) (σ 2)) := by
  refine place_perm (fun x => ?_) fun x j hj => ?_
  · unfold toffoliPerm
    simp only [Function.comp_apply]
    split_ifs
    · exact flipBit_comp hσ 2 x
    · rfl
  · unfold toffoliPerm
    split_ifs
    · exact flipBit_of_ne _ _ (hj 2).symm _
    · rfl

lemma place_cnot {σ : Fin 2 → Fin n} (hσ : Function.Injective σ) :
    placeKernel σ (permKernel (cnotPerm 0 1) : BitVec 2 → BitVec 2 → R) =
      permKernel (cnotPerm (σ 0) (σ 1)) := by
  refine place_perm (fun x => ?_) fun x j hj => ?_
  · unfold cnotPerm
    simp only [Function.comp_apply]
    split_ifs
    · exact flipBit_comp hσ 1 x
    · rfl
  · unfold cnotPerm
    split_ifs
    · exact flipBit_of_ne _ _ (hj 1).symm _
    · rfl

/-- A gate on one wire, applied to the wire `i`. -/
def wireKernel (S : Bool → Bool → R) (i : Fin n) : BitVec n → BitVec n → R :=
  fun x y => if ∀ j, j ≠ i → x j = y j then S (x i) (y i) else 0

lemma place_one (S : Bool → Bool → R) (σ : Fin 1 → Fin n) :
    placeKernel σ (fun x y : BitVec 1 => S (x 0) (y 0)) = wireKernel S (σ 0) := by
  funext x y
  unfold placeKernel wireKernel
  have : (∀ j, (∀ i, σ i ≠ j) → x j = y j) ↔ ∀ j, j ≠ σ 0 → x j = y j :=
    ⟨fun h j hj => h j fun i => by rw [Subsingleton.elim i 0]; exact hj.symm,
      fun h j hj => h j (hj 0).symm⟩
  simp only [this]; rfl

lemma applyRealOp_wireKernel (S : Bool → Bool → R) (i : Fin n) (Φ : RealQState R n)
    (x : BitVec n) : applyRealOp (wireKernel S i) Φ x =
      ∑ b, S (x i) b * Φ (Function.update x i b) := by
  unfold applyRealOp wireKernel
  simp only [ite_mul, zero_mul]
  rw [← Finset.sum_filter]
  refine Finset.sum_bij' (fun y _ => y i) (fun b _ => Function.update x i b) ?_ ?_ ?_ ?_ ?_
  · intro _ _; exact Finset.mem_univ _
  · intro b _
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    intro j hj; rw [Function.update_of_ne hj]
  · intro y hy
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hy
    funext j
    by_cases hj : j = i
    · subst hj; simp
    · exact (Function.update_of_ne hj _ _).trans (hy j hj)
  · intro b _; simp
  · intro y hy
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hy
    congr 2
    funext j
    by_cases hj : j = i
    · subst hj; simp
    · rw [Function.update_of_ne hj, hy j hj]

/-! ### The gates are orthogonal -/

lemma isOrthogonal_perm {p : BitVec k → BitVec k} (hp : ∀ x, p (p x) = x) :
    IsOrthogonal (permKernel p : BitVec k → BitVec k → R) := by
  intro Φ
  simp only [normSq, applyRealOp_permKernel]
  exact (Equiv.sum_comp ⟨p, p, hp, hp⟩ fun x => Φ x ^ 2)

lemma cnotPerm_involutive {c t : Fin k} (h : c ≠ t) (x : BitVec k) :
    cnotPerm c t (cnotPerm c t x) = x := by
  unfold cnotPerm
  by_cases hc : x c = true
  · rw [if_pos hc, if_pos (by rw [flipBit_of_ne _ _ h]; exact hc)]
    funext j
    by_cases hj : j = t
    · subst hj; simp
    · rw [flipBit_of_ne _ _ hj, flipBit_of_ne _ _ hj]
  · rw [if_neg hc, if_neg hc]

lemma isOrthogonal_toffoli : IsOrthogonal (toffoliGate : RealGate R).kernel :=
  isOrthogonal_perm fun x =>
    toffoliPerm_involutive _ _ _ (show (0 : Fin 3) ≠ 2 by decide) (show (1 : Fin 3) ≠ 2 by decide) x

lemma isOrthogonal_cnot : IsOrthogonal (cnotGate : RealGate R).kernel :=
  isOrthogonal_perm fun x => cnotPerm_involutive (show (0 : Fin 2) ≠ 1 by decide) x

lemma isOrthogonal_one {S : Bool → Bool → R} (hS : IsRealGate S) :
    IsOrthogonal (oneGate S).kernel := by
  change ∀ Φ : RealQState R 1, _
  intro Φ
  have e : ∀ f : BitVec 1 → R, ∑ x, f x = ∑ b, f fun _ => b := fun f =>
    (Equiv.sum_comp (Equiv.funUnique (Fin 1) Bool).symm f).symm
  have h1 := hS true true
  have h2 := hS true false
  have h3 := hS false false
  simp only [Fintype.sum_bool, if_true, reduceCtorEq, if_false] at h1 h2 h3
  simp only [normSq, applyRealOp, oneGate, e, Fintype.sum_bool]
  linear_combination Φ (fun _ => true) ^ 2 * h1 +
    2 * Φ (fun _ => true) * Φ (fun _ => false) * h2 + Φ (fun _ => false) ^ 2 * h3

/-- Adjoining wires in a basis state keeps the norm. -/
lemma normSq_tensor_basis {r a : ℕ} (ξ : RealQState R r) (b : BitVec a) :
    normSq (tensor ξ (basisState b)) = normSq ξ := by
  unfold normSq tensor basisState
  rw [← (Fin.appendEquiv r a).sum_comp, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.sum_eq_single b]
  · simp [Fin.appendEquiv]
  · intro y _ hy; simp [Fin.appendEquiv, hy]
  · simp

end QOU.InformationTheory.ToffoliHadamard.Universal
