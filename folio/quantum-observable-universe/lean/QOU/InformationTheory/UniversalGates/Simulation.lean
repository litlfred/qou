import QOU.InformationTheory.UniversalGates.Rotations

/-!
# Sets of gates that simulate each other

A set of gates that simulates each gate of a universal set, with two extra wires, is universal. With
the Toffoli gate, any real gate that changes the basis simulates a rotation of both coordinates
nonzero, and either the controlled NOT with a rotation of infinite order or the Hadamard gate.

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {R : Type*} [CommRing R] {k l n : ℕ}

/-- Two extra wires, both set. -/
def ones : BitVec 2 := fun _ => true

/-- The same gate on other wires. -/
def PlacedGate.place {G : Set (RealGate R)} (σ : Fin l ↪ Fin k) (g : PlacedGate G l) :
    PlacedGate G k := ⟨g.gate, g.mem, g.wires.trans σ⟩

lemma eval_place {G : Set (RealGate R)} (σ : Fin l ↪ Fin k) (C : Circuit G l) (Φ : RealQState R k)
    (x : BitVec k) (y : BitVec l) :
    Circuit.eval (C.map (PlacedGate.place σ)) Φ (glueBits σ x y) =
      Circuit.eval C (fun y' => Φ (glueBits σ x y')) y := by
  induction C generalizing Φ with
  | nil => rfl
  | cons g C ih =>
    rw [List.map_cons, Circuit.eval_cons, ih, Circuit.eval_cons]
    congr 1
    funext y'
    have h : (g.place σ).kernel = placeKernel σ g.kernel :=
      (placeKernel_comp σ.injective g.wires g.gate.kernel).symm
    rw [h, applyRealOp_placeKernel σ.injective]

/-- A gate is simulated by circuits over `G` when some circuit on two more wires acts as the gate
whenever these two wires are set, and leaves them set. -/
def Simulated (G : Set (RealGate R)) (g : RealGate R) : Prop :=
  ∃ C : Circuit G (g.arity + 2), ∀ Φ : RealQState R g.arity,
    C.eval (tensor Φ (basisState ones)) = tensor (applyRealOp g.kernel Φ) (basisState ones)

/-- The wires `σ` together with the two extra wires. -/
def withTwo (σ : Fin l ↪ Fin n) : Fin (l + 2) ↪ Fin (n + 2) where
  toFun := Fin.addCases (fun i => Fin.castAdd 2 (σ i)) (Fin.natAdd n)
  inj' := by
    intro i j
    induction i using Fin.addCases <;> induction j using Fin.addCases <;> intro h
    · simp only [Fin.addCases_left] at h
      rw [σ.injective (Fin.castAdd_injective _ _ h)]
    · simp only [Fin.addCases_left, Fin.addCases_right] at h
      have := congrArg Fin.val h; simp at this; omega
    · simp only [Fin.addCases_left, Fin.addCases_right] at h
      have := congrArg Fin.val h; simp at this; omega
    · simp only [Fin.addCases_right] at h
      rw [(Fin.natAdd_injective _ _ h)]

lemma withTwo_left (σ : Fin l ↪ Fin n) (i : Fin l) :
    withTwo σ (Fin.castAdd 2 i) = Fin.castAdd 2 (σ i) := by
  change Fin.addCases (motive := fun _ => Fin (n + 2)) (fun i => Fin.castAdd 2 (σ i)) (Fin.natAdd n) (Fin.castAdd 2 i) = _
  exact Fin.addCases_left (motive := fun _ => Fin (n + 2)) i

lemma withTwo_right (σ : Fin l ↪ Fin n) (i : Fin 2) :
    withTwo σ (Fin.natAdd l i) = Fin.natAdd n i := by
  change Fin.addCases (motive := fun _ => Fin (n + 2)) (fun i => Fin.castAdd 2 (σ i)) (Fin.natAdd n) (Fin.natAdd l i) = _
  exact Fin.addCases_right (motive := fun _ => Fin (n + 2)) i

lemma tensor_glue (σ : Fin l ↪ Fin n) (Φ : RealQState R n) (Ψ : RealQState R 2)
    (x : BitVec (n + 2)) (y : BitVec (l + 2)) :
    tensor Φ Ψ (glueBits (withTwo σ) x y) =
      tensor (fun y' => Φ (glueBits σ (fun i => x (Fin.castAdd 2 i)) y')) Ψ y := by
  have hi := (withTwo σ).injective
  unfold tensor
  congr 2
  · funext i
    by_cases h : ∃ i', σ i' = i
    · obtain ⟨i', rfl⟩ := h
      rw [glueBits_apply σ.injective]
      have := glueBits_apply hi x y (Fin.castAdd 2 i')
      rwa [withTwo_left] at this
    · push_neg at h
      rw [glueBits_off _ _ h]
      refine glueBits_off _ _ fun j hj => ?_
      induction j using Fin.addCases with
      | left j =>
        rw [withTwo_left] at hj
        exact h j (Fin.castAdd_injective _ _ hj)
      | right j =>
        rw [withTwo_right] at hj
        have := congrArg Fin.val hj; simp at this; omega
  · funext j
    have := glueBits_apply hi x y (Fin.natAdd l j)
    rwa [withTwo_right] at this

/-- Circuits over simulated gates are simulated. -/
theorem exists_simulation {G G' : Set (RealGate R)} (h : ∀ g ∈ G, Simulated G' g)
    (C : Circuit G n) : ∃ C' : Circuit G' (n + 2), ∀ Φ : RealQState R n,
      C'.eval (tensor Φ (basisState ones)) = tensor (C.eval Φ) (basisState ones) := by
  induction C with
  | nil => exact ⟨[], fun _ => rfl⟩
  | cons g C ih =>
    obtain ⟨C', hC'⟩ := ih
    obtain ⟨D, hD⟩ := h g.gate g.mem
    refine ⟨D.map (PlacedGate.place (withTwo g.wires)) ++ C', fun Φ => ?_⟩
    rw [Circuit.eval_append, Circuit.eval_cons, ← hC']
    congr 1
    funext x
    have hi := (withTwo g.wires).injective
    conv_lhs => rw [← glueBits_self hi x, eval_place]
    conv_rhs => rw [← glueBits_self hi x]
    rw [tensor_glue]
    simp only [tensor_glue]
    rw [hD]
    congr 1
    funext y
    exact (applyRealOp_placeKernel g.wires.injective _ _ _ _).symm

lemma tensor_assoc {r a : ℕ} (ξ : RealQState R r) (Ψ : RealQState R a) (Ω : RealQState R 2) :
    tensor (a := a + 2) ξ (tensor Ψ Ω) = tensor (r := r + a) (tensor ξ Ψ) Ω := by
  funext x
  unfold tensor
  rw [mul_assoc]
  congr 3
  funext i
  exact congrArg x (Fin.ext (by simp [Nat.add_assoc]))

/-- **A set of gates that simulates a universal set is universal.** -/
theorem IsUniversal.of_simulated [LinearOrder R] {G G' : Set (RealGate R)} (hG : IsUniversal G)
    (h : ∀ g ∈ G, Simulated G' g) : IsUniversal G' := by
  intro r U hU ε hε
  obtain ⟨a, b, A, C, hC⟩ := hG r U hU ε hε
  obtain ⟨A', hA'⟩ := exists_simulation h A
  obtain ⟨C', hC'⟩ := exists_simulation h C
  refine ⟨a + 2, Fin.append b ones, A', C', fun ξ => ?_⟩
  have hb : basisState (R := R) (Fin.append b ones) = tensor (basisState b) (basisState ones) := by
    funext x
    unfold basisState tensor
    have : x = Fin.append b ones ↔ (fun i => x (Fin.castAdd 2 i)) = b ∧
        (fun i => x (Fin.natAdd a i)) = ones := by
      constructor
      · rintro rfl; exact ⟨by funext i; simp, by funext i; simp⟩
      · rintro ⟨h1, h2⟩
        funext i
        induction i using Fin.addCases with
        | left i => rw [Fin.append_left]; exact congrFun h1 i
        | right i => rw [Fin.append_right]; exact congrFun h2 i
    by_cases h1 : (fun i => x (Fin.castAdd 2 i)) = b <;>
      by_cases h2 : (fun i => x (Fin.natAdd a i)) = ones <;> simp [this, h1, h2]
  rw [hb, hA', tensor_assoc]
  have h1 := hC' (tensor ξ (A.eval (basisState b)))
  have h2 := hC ξ
  rw [← normSq_tensor_basis _ ones] at h2
  refine le_trans (le_of_eq (congrArg normSq (funext fun x => ?_))) h2
  change Circuit.eval C' _ x - _ = _
  rw [h1, tensor_assoc]
  exact (sub_mul _ _ _).symm

/-! ### Simulated gates -/

/-- The product of two gates on one wire: first `T`, then `S`. -/
def gmul (S T : Bool → Bool → R) : Bool → Bool → R := fun x y => ∑ z, S x z * T z y

/-- The NOT gate. -/
def notGate : Bool → Bool → R := fun x y => if x = y then 0 else 1

lemma simulated_self {G : Set (RealGate R)} {g : RealGate R} (hg : g ∈ G) : Simulated G g := by
  refine ⟨[⟨g, hg, Fin.castAddEmb 2⟩], fun Φ => ?_⟩
  have hσ := Fin.castAdd_injective g.arity 2
  funext x
  change applyRealOp (placeKernel (Fin.castAdd 2) g.kernel) _ x = _
  have h := applyRealOp_placeKernel hσ g.kernel (tensor Φ (basisState ones)) x (x ∘ Fin.castAdd 2)
  rw [glueBits_self hσ] at h
  rw [h]
  simp only [tensor, applyRealOp, Finset.sum_mul]
  refine Finset.sum_congr rfl fun y _ => ?_
  have h1 : (fun i => glueBits (Fin.castAdd 2) x y (Fin.castAdd 2 i)) = y :=
    funext (glueBits_apply hσ x y)
  have h2 : (fun i => glueBits (Fin.castAdd 2) x y (Fin.natAdd g.arity i)) =
      fun i => x (Fin.natAdd g.arity i) :=
    funext fun i => glueBits_off _ _ fun i' hi => by
      have := congrArg Fin.val hi; simp at this; omega
  rw [h1, h2, mul_assoc]; rfl

lemma simulated_gmul {G : Set (RealGate R)} {S T : Bool → Bool → R}
    (hS : Simulated G (oneGate S)) (hT : Simulated G (oneGate T)) :
    Simulated G (oneGate (gmul S T)) := by
  obtain ⟨C, hC⟩ := hS
  obtain ⟨D, hD⟩ := hT
  refine ⟨(show Circuit G (1 + 2) from D) ++ (show Circuit G (1 + 2) from C), fun Φ => ?_⟩
  refine (Circuit.eval_append (n := 1 + 2) D C _).trans ?_
  refine (congrArg (Circuit.eval C) (hD Φ)).trans ?_
  refine (hC _).trans ?_
  congr 1
  funext x
  have e : ∀ f : BitVec 1 → R, ∑ x, f x = ∑ b, f fun _ => b := fun f =>
    (Equiv.sum_comp (Equiv.funUnique (Fin 1) Bool).symm f).symm
  change ∑ y : BitVec 1, S (x (0 : Fin 1)) (y 0) * ∑ z : BitVec 1, T (y 0) (z 0) * Φ z =
    ∑ z : BitVec 1, gmul S T (x (0 : Fin 1)) (z 0) * Φ z
  simp only [e, gmul, Fintype.sum_bool]; ring

lemma basisState_ones (y : BitVec 2) :
    (basisState ones y : R) = if y 0 = true ∧ y 1 = true then 1 else 0 := by
  have : y = ones ↔ y 0 = true ∧ y 1 = true :=
    ⟨fun h => by rw [h]; exact ⟨rfl, rfl⟩, fun h => by
      funext i; fin_cases i; exacts [h.1, h.2]⟩
  rw [basisState, if_congr this rfl rfl]

lemma toffoli_cnot (Φ : RealQState R 2) (x : BitVec 4) :
    tensor (r := 2) (a := 2) Φ (basisState ones) (toffoliPerm 2 0 1 x) =
      Φ (cnotPerm 0 1 fun i => x (Fin.castAdd 2 i)) *
        basisState ones fun i => x (Fin.natAdd 2 i) := by
  have h2 : toffoliPerm 2 0 1 x 2 = x 2 := by
    unfold toffoliPerm flipBit; split_ifs <;> simp
  have h3 : toffoliPerm 2 0 1 x 3 = x 3 := by
    unfold toffoliPerm flipBit; split_ifs <;> simp
  unfold tensor
  rw [basisState_ones, basisState_ones]
  change _ * (if toffoliPerm 2 0 1 x 2 = true ∧ toffoliPerm 2 0 1 x 3 = true then _ else _) =
    _ * (if x 2 = true ∧ x 3 = true then _ else _)
  rw [h2, h3]
  by_cases h : x 2 = true ∧ x 3 = true
  · rw [if_pos h]
    congr 2
    funext i
    have h0 : x (Fin.castAdd 2 (0 : Fin 2)) = x 0 := rfl
    simp only [toffoliPerm, cnotPerm, h.1, h0, Bool.true_and]
    fin_cases i <;> by_cases hx : x 0 = true <;> simp [hx, flipBit]
  · rw [if_neg h, mul_zero, mul_zero]

lemma toffoli_not (Φ : RealQState R 1) (x : BitVec 3) :
    tensor (r := 1) (a := 2) Φ (basisState ones) (toffoliPerm 1 2 0 x) =
      (∑ b : Bool, notGate (x 0) b * Φ fun _ => b) *
        basisState ones fun i => x (Fin.natAdd 1 i) := by
  have h2 : toffoliPerm 1 2 0 x 1 = x 1 := by
    unfold toffoliPerm flipBit; split_ifs <;> simp
  have h3 : toffoliPerm 1 2 0 x 2 = x 2 := by
    unfold toffoliPerm flipBit; split_ifs <;> simp
  unfold tensor
  rw [basisState_ones, basisState_ones]
  change _ * (if toffoliPerm 1 2 0 x 1 = true ∧ toffoliPerm 1 2 0 x 2 = true then _ else _) =
    _ * (if x 1 = true ∧ x 2 = true then _ else _)
  rw [h2, h3]
  by_cases h : x 1 = true ∧ x 2 = true
  · rw [if_pos h]
    congr 1
    have : (fun i : Fin 1 => toffoliPerm 1 2 0 x (Fin.castAdd 2 i)) = fun _ => !(x 0) := by
      funext i
      obtain rfl := Subsingleton.elim i 0
      simp [toffoliPerm, h.1, h.2, flipBit]
    rw [this, Fintype.sum_bool]
    cases x 0 <;> simp [notGate]
  · rw [if_neg h, mul_zero, mul_zero]

/-- A Toffoli gate with one control on an extra wire is a controlled NOT. -/
lemma simulated_cnot {G : Set (RealGate R)} (hG : toffoliGate ∈ G) :
    Simulated G (cnotGate : RealGate R) := by
  have hσ : Function.Injective fun i : Fin 3 =>
      if i = 0 then (2 : Fin 4) else if i = 1 then 0 else 1 := by decide
  refine ⟨([⟨toffoliGate, hG, ⟨_, hσ⟩⟩] : Circuit G 4), fun Φ => ?_⟩
  funext x
  refine (congrArg (fun κ => applyRealOp κ _ x) (place_toffoli hσ)).trans ?_
  refine (applyRealOp_permKernel _ _ x).trans ((toffoli_cnot Φ x).trans ?_)
  exact congrArg (· * _) (applyRealOp_permKernel _ Φ _).symm

/-- A Toffoli gate with both controls on the extra wires is a NOT gate. -/
lemma simulated_not {G : Set (RealGate R)} (hG : toffoliGate ∈ G) :
    Simulated G (oneGate notGate : RealGate R) := by
  have hσ : Function.Injective fun i : Fin 3 =>
      if i = 0 then (1 : Fin 3) else if i = 1 then 2 else 0 := by decide
  refine ⟨([⟨toffoliGate, hG, ⟨_, hσ⟩⟩] : Circuit G 3), fun Φ => ?_⟩
  funext x
  refine (congrArg (fun κ => applyRealOp κ _ x) (place_toffoli hσ)).trans ?_
  refine (applyRealOp_permKernel _ _ x).trans ((toffoli_not Φ x).trans ?_)
  refine congrArg (· * _) ?_
  exact Equiv.sum_comp (Equiv.funUnique (Fin 1) Bool).symm
    fun y : BitVec 1 => notGate (x 0) (y 0) * Φ y

lemma isRealGate_refl {c s : R} (h : c ^ 2 + s ^ 2 = 1) : IsRealGate (reflGate c s) := by
  intro y y'
  cases y <;> cases y' <;>
    simp only [reflGate, Fintype.sum_bool, if_true, if_false, reduceCtorEq] <;>
    first | ring1 | linear_combination h

lemma gmul_rot (c s c' s' : R) :
    gmul (rotGate c s) (rotGate c' s') = rotGate (c * c' - s * s') (c * s' + s * c') := by
  funext x y
  cases x <;> cases y <;>
    simp only [gmul, rotGate, Fintype.sum_bool, if_true, if_false, reduceCtorEq] <;> ring1

lemma gmul_not_refl (c s : R) : gmul notGate (reflGate c s) = rotGate s c := by
  funext x y
  cases x <;> cases y <;> simp [gmul, notGate, rotGate, reflGate]

lemma gmul_not_rot (c : R) : gmul notGate (rotGate c c) = reflGate c c := by
  funext x y
  cases x <;> cases y <;> simp [gmul, notGate, rotGate, reflGate]

/-- With the Toffoli gate, a real gate that changes the basis simulates a rotation with nonzero
cosine and sine. -/
lemma exists_rot [IsDomain R] {S : Bool → Bool → R} (hS : IsRealGate S) (h : ¬ PreservesBasis S) :
    ∃ c s : R, c ^ 2 + s ^ 2 = 1 ∧ c ≠ 0 ∧ s ≠ 0 ∧
      Simulated ({toffoliGate, oneGate S} : Set (RealGate R)) (oneGate (rotGate c s)) := by
  have hs := simulated_self (G := ({toffoliGate, oneGate S} : Set (RealGate R))) (Or.inr rfl)
  obtain ⟨c, s, hcs, hS'⟩ := rot_or_refl hS
  obtain ⟨hc, hs0⟩ := ne_zero_of_changing hS' h
  rcases hS' with hS' | hS'
  · exact ⟨c, s, hcs, hc, hs0, by rw [← hS']; exact hs⟩
  · refine ⟨s, c, by rw [add_comm]; exact hcs, hs0, hc, ?_⟩
    have := simulated_gmul (simulated_not (Or.inl rfl)) hs
    rwa [show gmul notGate S = rotGate s c by rw [hS', gmul_not_refl]] at this

/-- An odd multiple of an eighth of a turn and the NOT gate give the Hadamard gate, up to sign. -/
lemma exists_hadamard [IsDomain R] {G : Set (RealGate R)} (hG : toffoliGate ∈ G) {c s : R}
    (hcs : c ^ 2 + s ^ 2 = 1) (h : c ^ 2 = s ^ 2) (hS : Simulated G (oneGate (rotGate c s))) :
    ∃ r : R, 2 * r ^ 2 = 1 ∧ Simulated G (oneGate (reflGate r r)) := by
  have h2 : 2 * c ^ 2 = 1 := by linear_combination hcs + h
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 h with rfl | rfl
  · exact ⟨c, h2, by rw [← gmul_not_rot]; exact simulated_gmul (simulated_not hG) hS⟩
  · refine ⟨s, by linear_combination h2, ?_⟩
    have h3 := simulated_gmul hS (simulated_gmul hS hS)
    rw [gmul_rot, gmul_rot, show -s * (-s * -s - s * s) - s * (-s * s + s * -s) = s by
      linear_combination s * h2, show -s * (-s * s + s * -s) + s * (-s * -s - s * s) = s by
      linear_combination s * h2] at h3
    rw [← gmul_not_rot]; exact simulated_gmul (simulated_not hG) h3

end QOU.InformationTheory.ToffoliHadamard.Universal
