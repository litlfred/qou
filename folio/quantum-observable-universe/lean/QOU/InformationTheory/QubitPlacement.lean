import QOU.InformationTheory.ToffoliHadamardUniversality
import QOU.InformationTheory.ToffoliHadamardPlanes
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Logic.Embedding.Basic
import Mathlib.Tactic.IntervalCases

/-!
# Placing gates and circuits on chosen wires

Gates act on a few wires of a larger register. This module moves circuits and kernels from `l` wires
to chosen wires `σ` of `k`, and shows that errors, norms and the real encoding of complex gates are
compatible with the move. Everything is over a commutative ring, ordered where a bound is stated.

The mean-square bound avoids splitting the register into two factors: a sum over all strings, taken
`2 ^ l` times, is the sum over strings and over ways to overwrite the chosen bits.
-/

namespace QOU.InformationTheory.ToffoliHadamard
/-- A complex gate that preserves the total probability `∑ₓ |ψ x|²` of every state. In finite
dimension this is unitarity. -/
def ComplexGate.IsUnitary {R : Type*} [CommRing R] {m : ℕ} (V : ComplexGate R m) : Prop :=
  ∀ ψ : ComplexQState R m, ∑ x, complexBorn (applyComplexGate V ψ) x = ∑ x, complexBorn ψ x

section
variable {R : Type*} {k l : ℕ}

/-- Overwrite the bits of `x` at the wires `σ` by those of `y`. -/
noncomputable def glueBits (σ : Fin l → Fin k) (x : BitVec k) (y : BitVec l) : BitVec k :=
  Function.extend σ y x

lemma glueBits_apply {σ : Fin l → Fin k} (hσ : Function.Injective σ) (x : BitVec k) (y : BitVec l)
    (i : Fin l) : glueBits σ x y (σ i) = y i := hσ.extend_apply _ _ _

lemma glueBits_comp {σ : Fin l → Fin k} (hσ : Function.Injective σ) (x : BitVec k) (y : BitVec l) :
    glueBits σ x y ∘ σ = y := funext (glueBits_apply hσ x y)

lemma glueBits_off {σ : Fin l → Fin k} (x : BitVec k) (y : BitVec l) {j : Fin k}
    (hj : ∀ i, σ i ≠ j) : glueBits σ x y j = x j :=
  Function.extend_apply' _ _ _ fun ⟨i, hi⟩ => hj i hi

lemma glueBits_glueBits {σ : Fin l → Fin k} (hσ : Function.Injective σ) (x : BitVec k)
    (y y' : BitVec l) : glueBits σ (glueBits σ x y) y' = glueBits σ x y' := by
  funext j
  by_cases hj : ∃ i, σ i = j
  · obtain ⟨i, rfl⟩ := hj; rw [glueBits_apply hσ, glueBits_apply hσ]
  · push_neg at hj; rw [glueBits_off _ _ hj, glueBits_off _ _ hj, glueBits_off _ _ hj]

lemma glueBits_self {σ : Fin l → Fin k} (hσ : Function.Injective σ) (x : BitVec k) :
    glueBits σ x (x ∘ σ) = x := by
  funext j
  by_cases hj : ∃ i, σ i = j
  · obtain ⟨i, rfl⟩ := hj; rw [glueBits_apply hσ]; rfl
  · push_neg at hj; rw [glueBits_off _ _ hj]

lemma update_glueBits {σ : Fin l → Fin k} (hσ : Function.Injective σ) (x : BitVec k) (y : BitVec l)
    (i : Fin l) (b : Bool) :
    Function.update (glueBits σ x y) (σ i) b = glueBits σ x (Function.update y i b) := by
  funext j
  by_cases hj : ∃ i, σ i = j
  · obtain ⟨i', rfl⟩ := hj
    rw [glueBits_apply hσ, Function.update_apply, Function.update_apply, glueBits_apply hσ]
    simp only [hσ.eq_iff]
  · push_neg at hj
    rw [glueBits_off _ _ hj, Function.update_of_ne (hj i).symm, glueBits_off _ _ hj]

/-- A gate on `l` wires, moved to the wires `σ`. -/
def THGate.place (σ : Fin l → Fin k) (hσ : Function.Injective σ) : THGate l → THGate k
  | .hadamard i => .hadamard (σ i)
  | .toffoli c1 c2 t h1 h2 => .toffoli (σ c1) (σ c2) (σ t) (hσ.ne h1) (hσ.ne h2)

lemma THGate.IsProper.place {σ : Fin l → Fin k} (hσ : Function.Injective σ) {g : THGate l}
    (hg : g.IsProper) : (g.place σ hσ).IsProper := by
  cases g with
  | hadamard i => trivial
  | toffoli c1 c2 t h1 h2 => exact hσ.ne hg

/-- The kernel on `k` wires that acts as `κ` on the wires `σ` and as the identity on the others. -/
def placeKernel [Zero R] (σ : Fin l → Fin k) (κ : BitVec l → BitVec l → R) :
    BitVec k → BitVec k → R :=
  fun x y => if ∀ j, (∀ i, σ i ≠ j) → x j = y j then κ (x ∘ σ) (y ∘ σ) else 0

variable [CommRing R]

lemma evalTHGate_place (s : R) {σ : Fin l → Fin k} (hσ : Function.Injective σ) (g : THGate l)
    (Φ : RealQState R k) (x : BitVec k) (y : BitVec l) :
    evalTHGate s (g.place σ hσ) Φ (glueBits σ x y) =
      evalTHGate s g (fun y' => Φ (glueBits σ x y')) y := by
  cases g with
  | hadamard i =>
    simp only [THGate.place, evalTHGate, evalHadamard, update_glueBits hσ, glueBits_apply hσ]
  | toffoli c1 c2 t h1 h2 =>
    simp only [THGate.place, evalTHGate, evalToffoli, toffoliPerm, flipBit, glueBits_apply hσ,
      update_glueBits hσ]
    split <;> rfl

lemma evalTHCircuit_place (s : R) {σ : Fin l → Fin k} (hσ : Function.Injective σ) (C : THCircuit l)
    (Φ : RealQState R k) (x : BitVec k) (y : BitVec l) :
    evalTHCircuit s (C.map (THGate.place σ hσ)) Φ (glueBits σ x y) =
      evalTHCircuit s C (fun y' => Φ (glueBits σ x y')) y := by
  induction C generalizing Φ with
  | nil => rfl
  | cons g C ih =>
    rw [List.map_cons, evalTHCircuit_cons, ih, evalTHCircuit_cons]
    congr 1
    funext y'
    exact evalTHGate_place s hσ g Φ x y'

lemma applyRealOp_placeKernel {σ : Fin l → Fin k} (hσ : Function.Injective σ)
    (κ : BitVec l → BitVec l → R) (Φ : RealQState R k) (x : BitVec k) (y : BitVec l) :
    applyRealOp (placeKernel σ κ) Φ (glueBits σ x y) =
      applyRealOp κ (fun y' => Φ (glueBits σ x y')) y := by
  unfold applyRealOp placeKernel
  simp only [ite_mul, zero_mul, glueBits_comp hσ]
  rw [← Finset.sum_filter]
  refine Finset.sum_bij' (fun z _ => z ∘ σ) (fun y' _ => glueBits σ x y') ?_ ?_ ?_ ?_ ?_
  · intro _ _; exact Finset.mem_univ _
  · intro y' _
    refine Finset.mem_filter.2 ⟨Finset.mem_univ _, fun j hj => ?_⟩
    (try dsimp only)
    rw [glueBits_off _ _ hj, glueBits_off _ _ hj]
  · intro z hz
    have hz := (Finset.mem_filter.1 hz).2
    funext j
    (try dsimp only)
    by_cases hj : ∃ i, σ i = j
    · obtain ⟨i, rfl⟩ := hj; rw [glueBits_apply hσ]; rfl
    · push_neg at hj; rw [glueBits_off _ _ hj, ← hz j hj, glueBits_off _ _ hj]
  · intro y' _; exact glueBits_comp hσ x y'
  · intro z hz
    have hz := (Finset.mem_filter.1 hz).2
    congr 2
    funext j
    by_cases hj : ∃ i, σ i = j
    · obtain ⟨i, rfl⟩ := hj; rw [glueBits_apply hσ]; rfl
    · push_neg at hj; rw [glueBits_off _ _ hj, ← hz j hj, glueBits_off _ _ hj]

/-- Summing over overwritten strings counts each string `2 ^ l` times. -/
lemma sum_glueBits {σ : Fin l → Fin k} (hσ : Function.Injective σ) (F : BitVec k → R) :
    ∑ x, ∑ y : BitVec l, F (glueBits σ x y) = (2 : R) ^ l * ∑ x, F x := by
  have h : ∑ p : BitVec k × BitVec l, F (glueBits σ p.1 p.2) = ∑ p : BitVec k × BitVec l, F p.1 := by
    refine Finset.sum_bij' (fun p _ => (glueBits σ p.1 p.2, p.1 ∘ σ))
      (fun p _ => (glueBits σ p.1 p.2, p.1 ∘ σ)) ?_ ?_ ?_ ?_ ?_
    · intro _ _; exact Finset.mem_univ _
    · intro _ _; exact Finset.mem_univ _
    · intro p _; ext1
      · exact (glueBits_glueBits hσ _ _ _).trans (glueBits_self hσ _)
      · exact glueBits_comp hσ _ _
    · intro p _; ext1
      · exact (glueBits_glueBits hσ _ _ _).trans (glueBits_self hσ _)
      · exact glueBits_comp hσ _ _
    · intro _ _; rfl
  rw [← Fintype.sum_prod_type', h, Fintype.sum_prod_type]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  rw [← Finset.mul_sum]
  simp

lemma normSq_glue {σ : Fin l → Fin k} (hσ : Function.Injective σ) (Φ : RealQState R k) :
    ∑ x, normSq (fun y => Φ (glueBits σ x y)) = (2 : R) ^ l * normSq Φ :=
  sum_glueBits hσ fun x => Φ x ^ 2

/-- **Placement keeps the error.** If a circuit on `l` wires is within `δ` of a kernel in mean square
on every state, then so are the placed circuit and the placed kernel on `k` wires, whatever the
state of the other wires. -/
theorem normSq_place_sub_le [LinearOrder R] [IsStrictOrderedRing R] {s δ : R}
    {σ : Fin l → Fin k} (hσ : Function.Injective σ) (C : THCircuit l) (κ : BitVec l → BitVec l → R)
    (h : ∀ Ψ : RealQState R l,
      normSq (fun y => evalTHCircuit s C Ψ y - applyRealOp κ Ψ y) ≤ δ * normSq Ψ)
    (Φ : RealQState R k) :
    normSq (fun x => evalTHCircuit s (C.map (THGate.place σ hσ)) Φ x -
      applyRealOp (placeKernel σ κ) Φ x) ≤ δ * normSq Φ := by
  refine le_of_mul_le_mul_left ?_ (pow_pos (two_pos (α := R)) l)
  rw [mul_left_comm, ← normSq_glue hσ, ← normSq_glue hσ, Finset.mul_sum]
  refine Finset.sum_le_sum fun x _ => ?_
  simp only [evalTHCircuit_place, applyRealOp_placeKernel hσ]
  exact h _

/-- A placed norm-preserving kernel preserves the norm. -/
theorem normSq_placeKernel [LinearOrder R] [IsStrictOrderedRing R] {σ : Fin l → Fin k}
    (hσ : Function.Injective σ) {κ : BitVec l → BitVec l → R}
    (h : ∀ Ψ : RealQState R l, normSq (applyRealOp κ Ψ) = normSq Ψ) (Φ : RealQState R k) :
    normSq (applyRealOp (placeKernel σ κ) Φ) = normSq Φ := by
  refine mul_left_cancel₀ (pow_pos (two_pos (α := R)) l).ne' ?_
  rw [← normSq_glue hσ, ← normSq_glue hσ]
  refine Finset.sum_congr rfl fun x _ => ?_
  simp only [applyRealOp_placeKernel hσ]
  exact h _

/-- The wires `σ` together with the last wire, which carries the imaginary part. -/
def withLast {m : ℕ} (σ : Fin l → Fin m) : Fin (l + 1) → Fin (m + 1) :=
  Fin.lastCases (Fin.last m) fun i => (σ i).castSucc

lemma withLast_injective {m : ℕ} {σ : Fin l → Fin m} (hσ : Function.Injective σ) :
    Function.Injective (withLast σ) := by
  intro i j
  induction i using Fin.lastCases <;> induction j using Fin.lastCases <;>
    simp [withLast, hσ.eq_iff, Fin.castSucc_ne_last, (Fin.castSucc_ne_last _).symm]

/-- The real encoding of a placed gate is the placed real encoding, with the last wire added. -/
theorem encodeRealGate_place {m : ℕ} (σ : Fin l → Fin m) (V : ComplexGate R l) :
    encodeRealGate (placeKernel σ V) = placeKernel (withLast σ) (encodeRealGate V) := by
  funext z w
  have hi : ∀ z : BitVec (m + 1), initBits (z ∘ withLast σ) = initBits z ∘ σ := by
    intro z; funext i; simp [initBits, withLast]
  have hl : ∀ z : BitVec (m + 1), (z ∘ withLast σ) (Fin.last l) = z (Fin.last m) := by
    intro z; simp [withLast]
  have hc : (∀ j, (∀ i, withLast σ i ≠ j) → z j = w j) ↔
      ∀ j, (∀ i, σ i ≠ j) → initBits z j = initBits w j := by
    constructor
    · intro h j hj
      refine h j.castSucc fun i => ?_
      induction i using Fin.lastCases with
      | last => simpa [withLast] using (Fin.castSucc_ne_last j).symm
      | cast i => simpa [withLast] using hj i
    · intro h j hj
      induction j using Fin.lastCases with
      | last => exact absurd (by simp [withLast]) (hj (Fin.last l))
      | cast j => exact h j fun i hi => hj i.castSucc (by simp [withLast, hi])
  unfold encodeRealGate placeKernel
  simp only [hi, hl, hc]
  by_cases h : ∀ j, (∀ i, σ i ≠ j) → initBits z j = initBits w j
  · simp only [if_pos h]
  · simp only [if_neg h]
    cases z (Fin.last m) <;> cases w (Fin.last m) <;> simp

omit [CommRing R] in
/-- Placing twice is placing along the composite. -/
theorem placeKernel_comp {l' : ℕ} [Zero R] {σ : Fin l → Fin k} (hσ : Function.Injective σ)
    (τ : Fin l' → Fin l) (κ : BitVec l' → BitVec l' → R) :
    placeKernel σ (placeKernel τ κ) = placeKernel (σ ∘ τ) κ := by
  funext x y
  have hc : (∀ j, (∀ i, (σ ∘ τ) i ≠ j) → x j = y j) ↔
      (∀ j, (∀ i, σ i ≠ j) → x j = y j) ∧ ∀ i, (∀ i', τ i' ≠ i) → (x ∘ σ) i = (y ∘ σ) i := by
    constructor
    · exact fun h => ⟨fun j hj => h j fun i => hj (τ i), fun i hi => h (σ i) fun i' => hσ.ne (hi i')⟩
    · rintro ⟨h1, h2⟩ j hj
      by_cases h : ∃ i, σ i = j
      · obtain ⟨i, rfl⟩ := h; exact h2 i fun i' hi' => hj i' (congrArg σ hi')
      · push_neg at h; exact h1 j h
  unfold placeKernel
  simp only [hc]
  by_cases h1 : ∀ j, (∀ i, σ i ≠ j) → x j = y j
  · by_cases h2 : ∀ i, (∀ i', τ i' ≠ i) → (x ∘ σ) i = (y ∘ σ) i
    · rw [if_pos h1, if_pos h2, if_pos ⟨h1, h2⟩]; rfl
    · rw [if_pos h1, if_neg h2, if_neg fun h => h2 h.2]
  · rw [if_neg h1, if_neg fun h => h1 h.1]

/-- Errors add along a circuit: replacing `T` norm-preserving gates by circuits, each within `δ`,
changes the final state by at most `T δ`. -/
theorem L2Within_flatMap [LinearOrder R] [IsStrictOrderedRing R] {s : R} (hs : 2 * s ^ 2 = 1)
    {Γ : Type*} (U : Γ → BitVec k → BitVec k → R) (D : Γ → THCircuit k) {δ : R}
    (hU : ∀ g Φ, normSq (applyRealOp (U g) Φ) = normSq Φ)
    (hD : ∀ g Φ, normSq Φ = 1 → L2Within (evalTHCircuit s (D g) Φ) (applyRealOp (U g) Φ) δ)
    (C : List Γ) (Φ : RealQState R k) (hΦ : normSq Φ = 1) :
    L2Within (evalTHCircuit s (C.flatMap D) Φ) (evalRealOpCircuit (C.map U) Φ) (C.length * δ) := by
  have hC : ∀ (C : List Γ) (Φ Ψ : RealQState R k),
      normSq (fun z => evalRealOpCircuit (C.map U) Φ z - evalRealOpCircuit (C.map U) Ψ z) =
        normSq fun z => Φ z - Ψ z := by
    intro C
    induction C with
    | nil => intro Φ Ψ; rfl
    | cons g C ih =>
      intro Φ Ψ
      refine (ih (applyRealOp (U g) Φ) (applyRealOp (U g) Ψ)).trans ?_
      rw [← applyRealOp_sub, hU]
  induction C generalizing Φ with
  | nil =>
    refine ⟨by simp, ?_⟩
    simp [normSq, evalRealOpCircuit]
  | cons g C ih =>
    have h1 := hD g Φ hΦ
    have h2 := ih (evalTHCircuit s (D g) Φ) (by rw [evalTHCircuit_normSq_preserved hs, hΦ])
    have h3 : L2Within (evalRealOpCircuit (C.map U) (evalTHCircuit s (D g) Φ))
        (evalRealOpCircuit ((g :: C).map U) Φ) δ :=
      ⟨h1.1, (hC C _ (applyRealOp (U g) Φ)).trans_le h1.2⟩
    have h := L2Within_triangle h2 h3
    rw [List.flatMap_cons, evalTHCircuit_append]
    have e : (C.length : R) * δ + δ = ((g :: C).length : R) * δ := by
      rw [List.length_cons]; push_cast; ring
    rwa [e] at h

lemma normSq_evalRealOpCircuit {Γ : Type*} (U : Γ → BitVec k → BitVec k → R)
    (hU : ∀ g Φ, normSq (applyRealOp (U g) Φ) = normSq Φ) (C : List Γ) (Φ : RealQState R k) :
    normSq (evalRealOpCircuit (C.map U) Φ) = normSq Φ := by
  induction C generalizing Φ with
  | nil => rfl
  | cons g C ih => exact (ih _).trans (hU g Φ)

/-- The real encoding of a unitary gate preserves the norm of every real state. -/
theorem normSq_encodeRealGate {m : ℕ} {V : ComplexGate R m}
    (hV : V.IsUnitary)
    (Φ : RealQState R (m + 1)) : normSq (applyRealOp (encodeRealGate V) Φ) = normSq Φ := by
  have h : Φ = encodeReal fun x => (Φ (snocBits x false), Φ (snocBits x true)) := by
    funext z
    unfold encodeReal
    conv_lhs => rw [← snocBits_initBits z]
    cases z (Fin.last m) <;> rfl
  rw [h, encodeReal_simulates_gate, normSq_encodeReal_eq_sum_complexBorn, hV,
    normSq_encodeReal_eq_sum_complexBorn]

/-- A unitary gate on at most two of `m` wires. -/
structure SmallGate (R : Type*) [CommRing R] (m : ℕ) where
  /-- the number of wires it acts on -/
  arity : ℕ
  /-- at most two -/
  arity_le : arity ≤ 2
  /-- its kernel on those wires -/
  gate : ComplexGate R arity
  /-- it preserves the total probability of every state -/
  unitary : gate.IsUnitary
  /-- the wires it acts on -/
  wires : Fin arity ↪ Fin m

/-- The kernel of a gate on all `m` wires. -/
def SmallGate.kernel {m : ℕ} (g : SmallGate R m) : ComplexGate R m := placeKernel g.wires g.gate

/-- A placed unitary gate is unitary. -/
theorem isUnitary_placeKernel [LinearOrder R] [IsStrictOrderedRing R] {l m : ℕ} {σ : Fin l → Fin m} (hσ : Function.Injective σ)
    {V : ComplexGate R l} (hV : V.IsUnitary) : ComplexGate.IsUnitary (placeKernel σ V) := by
  intro ψ
  rw [← normSq_encodeReal_eq_sum_complexBorn, ← encodeReal_simulates_gate, encodeRealGate_place,
    normSq_placeKernel (withLast_injective hσ) (normSq_encodeRealGate hV),
    normSq_encodeReal_eq_sum_complexBorn]

/-- On two or more wires, a gate on at most two wires is a gate on exactly two. -/
theorem exists_two_qubit [LinearOrder R] [IsStrictOrderedRing R] {m : ℕ} (hm : 2 ≤ m) (g : SmallGate R m) :
    ∃ h : ComplexGate R 2 × (Fin 2 ↪ Fin m), h.1.IsUnitary ∧ placeKernel h.2 h.1 = g.kernel := by
  obtain ⟨a, ha, V, hV, w⟩ := g
  have key : ∃ σ : Fin 2 ↪ Fin m, ∀ i, σ (Fin.castLE ha i) = w i := by
    have := Fin.nontrivial_iff_two_le.2 hm
    interval_cases a
    · exact ⟨Fin.castLEEmb hm, fun i => i.elim0⟩
    · obtain ⟨j, hj⟩ := exists_ne (w 0)
      refine ⟨⟨![w 0, j], ?_⟩, fun i => ?_⟩
      · intro p q
        fin_cases p <;> fin_cases q <;> simp [hj, hj.symm]
      · fin_cases i; rfl
    · exact ⟨w, fun i => rfl⟩
  obtain ⟨σ, hσ⟩ := key
  refine ⟨(placeKernel (Fin.castLE ha) V, σ), isUnitary_placeKernel (Fin.castLE_injective ha) hV, ?_⟩
  change placeKernel σ (placeKernel (Fin.castLE ha) V) = placeKernel w V
  rw [placeKernel_comp σ.injective]
  congr 1
  exact funext hσ

end

end QOU.InformationTheory.ToffoliHadamard
