import BraidKnotOctonion.WhiteheadChainKernels

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The coloured state sum of a closed chain of twists, belts and clasps

`chainCode w` is the diagram of the closure of a composition `w` of the tangles of van der Veen's
Figure 1 on two antiparallel strands: the full twist, the belt, the clasp, and their mirror images. The
Whitehead chain `W_{a,b,c,d}` is the case of `|a|` twists, `b` belts, `c` clasps and `d` mirror clasps.

**The edges.** Between two tangles there is a level, with one edge of strand `A` and one of strand `B`.
`A` runs from level `i` to level `i + 1` and `B` back. The other edges are inside one tangle. The joins
carry the turns of the arcs, and two joins close the last level to the first.

* `wellFormed_chainCode`: every edge has one head and one tail.
* `value_chainCode`: over every commutative ring in which `s² - s⁻²` and `[2m]!` are units, the state sum
  of the coloured `U_q(sl₂)` model is the quantum trace of the composed operators.

The sum over the labels inside a tangle gives its kernel (`WhiteheadChainKernels`), and the kernels
multiply along the chain.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Definition 1 and Figure 1
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 200000

namespace QOU.Mass.QuantumSl2.WhiteheadChain

open Finset PLDiagram
open scoped TensorProduct
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.LinkDiagramRing
open QOU.Mass.QuantumSl2.TwistKnot (castSucc_eq_iff_sum succ_eq_iff_sum countP_bind_univ blockK blockW
  sum_blockW fun5 hat block_kernel belt_kernel clasp_kernel_gen)

/-! ### The diagram -/

/-- The tangles of a chain: a full twist, a belt, a clasp; `pos` is the sign of the crossings of the
twist and of the clasp. -/
inductive Tangle
  | twist (pos : Bool)
  | belt
  | clasp (pos : Bool)
  deriving DecidableEq

namespace Tangle

/-- The number of edges inside a tangle. -/
def size : Tangle → ℕ
  | twist _ => 4
  | belt => 9
  | clasp _ => 5

section Codes

variable {E : Type*} (A A' B B' : E)

/-- The crossings of a full twist. `A → A'` and `B' → B` cross twice, and each is over once. -/
def twistXs (pos : Bool) (e : Fin 4 → E) : Multiset (Crossing E) :=
  if pos then {⟨e 1, B, A, e 0, true⟩, ⟨e 0, A', e 3, e 2, true⟩}
  else {⟨A, e 0, e 1, B, false⟩, ⟨e 3, e 2, e 0, A', false⟩}

/-- The joins of a full twist. -/
def twistJs (e : Fin 4 → E) : Multiset (E × E × ℤ) := {(B', e 3, -1), (e 2, e 1, 1)}

/-- The crossings of a belt. The belt passes in front of `A` and `B`, turns, and passes behind `B` and
`A`. -/
def beltXs (e : Fin 9 → E) : Multiset (Crossing E) :=
  {⟨A, e 0, e 8, e 2, false⟩, ⟨e 1, B, e 2, e 3, true⟩, ⟨e 4, e 5, B', e 1, true⟩, ⟨e 6, e 7, e 0, A', false⟩}

/-- The joins of a belt: its own turns. -/
def beltJs (e : Fin 9 → E) : Multiset (E × E × ℤ) := {(e 3, e 4, 1), (e 5, e 6, -1), (e 7, e 8, 1)}

/-- The crossings of a clasp. The arc from `A` to `B` hooks the arc from `B'` to `A'`. -/
def claspXs (pos : Bool) (e : Fin 5 → E) : Multiset (Crossing E) :=
  if pos then {⟨e 4, e 0, e 2, e 3, true⟩, ⟨A, e 1, e 0, A', true⟩}
  else {⟨e 2, e 3, e 4, e 0, false⟩, ⟨e 0, A', A, e 1, false⟩}

/-- The joins of a clasp. -/
def claspJs (e : Fin 5 → E) : Multiset (E × E × ℤ) := {(B', e 4, -1), (e 1, e 2, -1), (e 3, B, 1)}

/-- The crossings of a tangle from level edges `A, B` to level edges `A', B'`, with inner edges `e`. -/
def xs : (τ : Tangle) → (Fin τ.size → E) → Multiset (Crossing E)
  | twist pos, e => twistXs A A' B pos e
  | belt, e => beltXs A A' B B' e
  | clasp pos, e => claspXs A A' pos e

/-- The joins of a tangle. -/
def js : (τ : Tangle) → (Fin τ.size → E) → Multiset (E × E × ℤ)
  | twist _, e => twistJs B' e
  | belt, e => beltJs e
  | clasp _, e => claspJs B B' e

end Codes

end Tangle

variable {k : ℕ}

/-- The edges of the closed chain: the levels, and the edges inside each tangle. -/
abbrev Edge (w : Fin k → Tangle) : Type := (Fin (k + 1) × Bool) ⊕ (Σ i : Fin k, Fin (w i).size)

variable {w : Fin k → Tangle}

/-- The edge of strand `A` at level `i`. -/
abbrev eA (i : Fin (k + 1)) : Edge w := Sum.inl (i, false)
/-- The edge of strand `B` at level `i`. -/
abbrev eB (i : Fin (k + 1)) : Edge w := Sum.inl (i, true)
/-- The edges inside the tangle `i`. -/
abbrev eI (i : Fin k) (r : Fin (w i).size) : Edge w := Sum.inr ⟨i, r⟩

/-- The crossings of the tangle `i` of the chain. -/
def blockXs (w : Fin k → Tangle) (i : Fin k) : Multiset (Crossing (Edge w)) :=
  (w i).xs (eA i.castSucc) (eA i.succ) (eB i.castSucc) (eB i.succ) (eI i)

/-- The joins of the tangle `i` of the chain. -/
def blockJs (w : Fin k → Tangle) (i : Fin k) : Multiset (Edge w × Edge w × ℤ) :=
  (w i).js (eB i.castSucc) (eB i.succ) (eI i)

/-- The two joins that close the chain. -/
def closeJs (w : Fin k → Tangle) : Multiset (Edge w × Edge w × ℤ) :=
  {(eA (Fin.last k), eA 0, -1), (eB 0, eB (Fin.last k), 1)}

/-- **The closed chain** of the tangles `w 0, …, w (k - 1)`. -/
def chainCode (w : Fin k → Tangle) : Code (Edge w) where
  xs := (univ.val : Multiset (Fin k)).bind (blockXs w)
  js := (univ.val : Multiset (Fin k)).bind (blockJs w) + closeJs w

/-! ### Every edge has one head and one tail -/

section Count

variable {E : Type*} [DecidableEq E] (A A' B B' x : E)

theorem count_heads (τ : Tangle) (e : Fin τ.size → E) :
    (τ.xs A A' B B' e).countP (fun c => c.uout = x) + (τ.xs A A' B B' e).countP (fun c => c.oout = x)
      + (τ.js B B' e).countP (fun j => j.2.1 = x)
      = (if A' = x then 1 else 0) + (if B = x then 1 else 0) + ∑ r, if e r = x then 1 else 0 := by
  cases τ with
  | twist pos =>
    change _ = _ + _ + ∑ r : Fin 4, _
    cases pos <;>
      simp [Tangle.xs, Tangle.js, Tangle.twistXs, Tangle.twistJs, Multiset.countP_cons, Fin.sum_univ_succ,
        ← Multiset.cons_zero, -sum_boole] <;> ring
  | belt =>
    change _ = _ + _ + ∑ r : Fin 9, _
    simp [Tangle.xs, Tangle.js, Tangle.beltXs, Tangle.beltJs, Multiset.countP_cons, Fin.sum_univ_succ,
      ← Multiset.cons_zero, -sum_boole]
    ring
  | clasp pos =>
    change _ = _ + _ + ∑ r : Fin 5, _
    cases pos <;>
      simp [Tangle.xs, Tangle.js, Tangle.claspXs, Tangle.claspJs, Multiset.countP_cons, Fin.sum_univ_succ,
        ← Multiset.cons_zero, -sum_boole] <;> ring

theorem count_tails (τ : Tangle) (e : Fin τ.size → E) :
    (τ.xs A A' B B' e).countP (fun c => c.uin = x) + (τ.xs A A' B B' e).countP (fun c => c.oin = x)
      + (τ.js B B' e).countP (fun j => j.1 = x)
      = (if A = x then 1 else 0) + (if B' = x then 1 else 0) + ∑ r, if e r = x then 1 else 0 := by
  cases τ with
  | twist pos =>
    change _ = _ + _ + ∑ r : Fin 4, _
    cases pos <;>
      simp [Tangle.xs, Tangle.js, Tangle.twistXs, Tangle.twistJs, Multiset.countP_cons, Fin.sum_univ_succ,
        ← Multiset.cons_zero, -sum_boole] <;> ring
  | belt =>
    change _ = _ + _ + ∑ r : Fin 9, _
    simp [Tangle.xs, Tangle.js, Tangle.beltXs, Tangle.beltJs, Multiset.countP_cons, Fin.sum_univ_succ,
      ← Multiset.cons_zero, -sum_boole]
    ring
  | clasp pos =>
    change _ = _ + _ + ∑ r : Fin 5, _
    cases pos <;>
      simp [Tangle.xs, Tangle.js, Tangle.claspXs, Tangle.claspJs, Multiset.countP_cons, Fin.sum_univ_succ,
        ← Multiset.cons_zero, -sum_boole] <;> ring

end Count

theorem countP_or {α : Type*} (p q : α → Prop) [DecidablePred p] [DecidablePred q] (t : Multiset α) {j : ℕ}
    (h : t.countP p + t.countP q + j = 1) : t.countP (fun c => p c ∨ q c) + j = 1 := by
  have h0 : t.countP p ≤ t.countP (fun c => p c ∨ q c) ∧ t.countP q ≤ t.countP (fun c => p c ∨ q c)
      ∧ t.countP (fun c => p c ∨ q c) ≤ t.countP p + t.countP q := by
    clear h
    induction t using Multiset.induction_on with
    | empty => simp
    | cons a t ih =>
      simp only [Multiset.countP_cons]
      by_cases hp : p a <;> by_cases hq : q a <;> simp only [hp, hq, or_true, true_or, or_self, if_true, if_false] <;>
        omega
  omega

theorem sum_inner (w : Fin k → Tangle) (x : Edge w) :
    ∑ i, ∑ r, (if eI i r = x then 1 else 0) = if x.isRight then 1 else 0 := by
  rw [← Fintype.sum_sigma' (fun (i : Fin k) (r : Fin (w i).size) => if eI i r = x then 1 else 0)]
  rcases x with x | x
  · simp
  · simp [-sum_boole]

/-- **The closed chain is a link diagram**: every edge has one head and one tail. -/
theorem wellFormed_chainCode (w : Fin k → Tangle) : (chainCode w).WellFormed := by
  intro x _
  have hI := sum_inner w x
  constructor
  · refine countP_or _ _ _ ?_
    simp only [chainCode, Multiset.countP_add, countP_bind_univ]
    have h := fun i => count_heads (eA i.castSucc) (eA i.succ) (eB i.castSucc) (eB i.succ) x (w i) (eI i)
    have h' : ∑ i, ((blockXs w i).countP (fun c => c.uout = x) + (blockXs w i).countP (fun c => c.oout = x)
        + (blockJs w i).countP (fun j => j.2.1 = x)) = _ := sum_congr rfl fun i _ => h i
    simp only [sum_add_distrib, hI] at h'
    rw [← add_assoc, h']
    rcases x with ⟨j, b⟩ | x
    · have hc := castSucc_eq_iff_sum j
      have hs := succ_eq_iff_sum j
      cases b <;> simp [closeJs, Multiset.countP_cons, ← Multiset.cons_zero, -sum_boole] <;> assumption
    · simp [closeJs, ← Multiset.cons_zero]
  · refine countP_or _ _ _ ?_
    simp only [chainCode, Multiset.countP_add, countP_bind_univ]
    have h := fun i => count_tails (eA i.castSucc) (eA i.succ) (eB i.castSucc) (eB i.succ) x (w i) (eI i)
    have h' : ∑ i, ((blockXs w i).countP (fun c => c.uin = x) + (blockXs w i).countP (fun c => c.oin = x)
        + (blockJs w i).countP (fun j => j.1 = x)) = _ := sum_congr rfl fun i _ => h i
    simp only [sum_add_distrib, hI] at h'
    rw [← add_assoc, h']
    rcases x with ⟨j, b⟩ | x
    · have hc := castSucc_eq_iff_sum j
      have hs := succ_eq_iff_sum j
      cases b <;> simp [closeJs, Multiset.countP_cons, ← Multiset.cons_zero, -sum_boole] <;> assumption
    · simp [closeJs, ← Multiset.cons_zero]

theorem occurs_chainCode (w : Fin k → Tangle) (x : Edge w) : (chainCode w).Occurs x := by
  have hX : ∀ i, ∀ c ∈ blockXs w i, c ∈ (chainCode w).xs := fun i c hc =>
    Multiset.mem_bind.2 ⟨i, Finset.mem_univ_val i, hc⟩
  have hJ : ∀ i, ∀ c ∈ blockJs w i, c ∈ (chainCode w).js := fun i c hc =>
    Multiset.mem_add.2 (Or.inl (Multiset.mem_bind.2 ⟨i, Finset.mem_univ_val i, hc⟩))
  have key : ∀ (x : Edge w) (i), (0 < (blockXs w i).countP (fun c => c.uin = x) + (blockXs w i).countP (fun c => c.oin = x)
      + (blockJs w i).countP (fun j => j.1 = x)) → (chainCode w).Occurs x := fun x i h => by
    rcases Nat.eq_zero_or_pos ((blockXs w i).countP (fun c => c.uin = x)) with h1 | h1
    · rcases Nat.eq_zero_or_pos ((blockXs w i).countP (fun c => c.oin = x)) with h2 | h2
      · obtain ⟨c, hc, h3⟩ := Multiset.countP_pos.1 (show 0 < (blockJs w i).countP (fun j => j.1 = x) by omega)
        exact Or.inr ⟨c, hJ i c hc, Or.inl h3⟩
      · obtain ⟨c, hc, h3⟩ := Multiset.countP_pos.1 h2
        exact Or.inl ⟨c, hX i c hc, Or.inr (Or.inr (Or.inl h3))⟩
    · obtain ⟨c, hc, h3⟩ := Multiset.countP_pos.1 h1
      exact Or.inl ⟨c, hX i c hc, Or.inl h3⟩
  rcases x with ⟨j, b⟩ | ⟨i, r⟩
  · cases b
    · refine Fin.lastCases ?_ (fun i => ?_) j
      · exact Or.inr ⟨(eA (Fin.last k), eA 0, -1), Multiset.mem_add.2 (Or.inr (by simp [closeJs])), Or.inl rfl⟩
      · refine key _ i ?_
        rw [blockXs, blockJs, count_tails, if_pos rfl]; omega
    · refine Fin.cases ?_ (fun i => ?_) j
      · exact Or.inr ⟨(eB 0, eB (Fin.last k), 1), Multiset.mem_add.2 (Or.inr (by simp [closeJs])), Or.inl rfl⟩
      · refine key _ i ?_
        rw [blockXs, blockJs, count_tails, if_pos (show eB i.succ = Sum.inl (i.succ, true) from rfl)]; omega
  · refine key _ i ?_
    rw [blockXs, blockJs, count_tails]
    have : 0 < ∑ r', if eI (w := w) i r' = Sum.inr ⟨i, r⟩ then 1 else 0 :=
      sum_pos' (fun _ _ => Nat.zero_le _) ⟨r, mem_univ _, by simp⟩
    omega

/-! ### The state sum, level by level -/

section StateSum

variable {R : Type*} [CommRing R] {ι : Type*} [DecidableEq ι] (M : Model R ι)

/-- The weight of a tangle whose edges carry the labels `x = (A, B)`, `y = (A', B')` and `h`. -/
def tangleW (τ : Tangle) (x y : ι × ι) (h : Fin τ.size → ι) : R :=
  xw M (τ.xs x.1 y.1 x.2 y.2 h) id * jw M (τ.js x.2 y.2 h) id

/-- The weight of the two closing joins. -/
def closeW (x y : ι × ι) : R :=
  (if y.1 = x.1 then ((M.K y.1 ^ (-1 : ℤ) : Rˣ) : R) else 0) * (if x.2 = y.2 then ((M.K x.2 ^ (1 : ℤ) : Rˣ) : R) else 0)

theorem tangleW_label {E : Type*} (τ : Tangle) (A A' B B' : E) (e : Fin τ.size → E) (L : E → ι) :
    xw M (τ.xs A A' B B' e) L * jw M (τ.js B B' e) L
      = tangleW M τ (L A, L B) (L A', L B') (fun r => L (e r)) := by
  cases τ with
  | twist pos => cases pos <;> simp [tangleW, Tangle.xs, Tangle.js, Tangle.twistXs, Tangle.twistJs, xw, jw]
  | belt => simp [tangleW, Tangle.xs, Tangle.js, Tangle.beltXs, Tangle.beltJs, xw, jw]
  | clasp pos => cases pos <;> simp [tangleW, Tangle.xs, Tangle.js, Tangle.claspXs, Tangle.claspJs, xw, jw]

variable [Fintype ι]

/-- The kernel of a tangle: its weight, summed over the labels inside. -/
def tangleK (τ : Tangle) (x y : ι × ι) : R := ∑ h, tangleW M τ x y h

omit [Fintype ι] in
theorem weight_chainCode (w : Fin k → Tangle) (L : Edge w → ι) :
    weight M (chainCode w) L
      = closeW M (L (eA 0), L (eB 0)) (L (eA (Fin.last k)), L (eB (Fin.last k)))
        * ∏ i, tangleW M (w i) (L (eA i.castSucc), L (eB i.castSucc)) (L (eA i.succ), L (eB i.succ))
          (fun r => L (eI i r)) := by
  have hu : ∏ e, uf M (chainCode w) e L = 1 := prod_eq_one fun e _ => if_pos (occurs_chainCode w e)
  rw [weight, hu, mul_one, chainCode]
  simp only [jw_add]
  have h1 : xw M ((univ.val : Multiset (Fin k)).bind (blockXs w)) L = ∏ i, xw M (blockXs w i) L := by
    rw [xw, Multiset.map_bind, Multiset.prod_bind]; rfl
  have h2 : jw M ((univ.val : Multiset (Fin k)).bind (blockJs w)) L = ∏ i, jw M (blockJs w i) L := by
    rw [jw, Multiset.map_bind, Multiset.prod_bind]; rfl
  have h3 : jw M (closeJs w) L = closeW M (L (eA 0), L (eB 0)) (L (eA (Fin.last k)), L (eB (Fin.last k))) := by
    simp [closeW, closeJs, jw]
  rw [h1, h2, h3, ← mul_assoc, ← prod_mul_distrib, mul_comm]
  congr 1
  exact prod_congr rfl fun i _ => tangleW_label M (w i) _ _ _ _ (eI i) L

/-- A labelling of the edges: the levels, and the edges inside each tangle. -/
def labelEquiv (w : Fin k → Tangle) (ι : Type*) :
    (Edge w → ι) ≃ (Fin (k + 1) → ι × ι) × (∀ i, Fin (w i).size → ι) where
  toFun L := (fun i => (L (eA i), L (eB i)), fun i r => L (eI i r))
  invFun p := Sum.elim (fun q => if q.2 then (p.1 q.1).2 else (p.1 q.1).1) (fun q => p.2 q.1 q.2)
  left_inv L := by
    funext e
    rcases e with ⟨i, b⟩ | ⟨i, r⟩
    · cases b <;> rfl
    · rfl
  right_inv _ := rfl

/-- **The state sum of a closed chain**, with the edges inside the tangles summed out. -/
theorem value_eq_path (w : Fin k → Tangle) :
    value M (chainCode w) = ∑ x : Fin (k + 1) → ι × ι,
      closeW M (x 0) (x (Fin.last k)) * ∏ i, tangleK M (w i) (x i.castSucc) (x i.succ) := by
  rw [value, ← (labelEquiv w ι).symm.sum_comp, Fintype.sum_prod_type]
  refine sum_congr rfl fun x _ => ?_
  simp only [weight_chainCode, tangleK]
  rw [prod_univ_sum, Fintype.piFinset_univ, mul_sum]
  rfl

theorem tangleK_twist (pos : Bool) (x y : ι × ι) : tangleK M (.twist pos) x y = blockK M pos x y := by
  rw [← sum_blockW]
  refine sum_congr rfl fun h _ => ?_
  cases pos <;> simp [tangleW, blockW, Tangle.xs, Tangle.js, Tangle.twistXs, Tangle.twistJs, xw, jw]

/-- The labellings of nine edges, the ends of the joins last. -/
def fun9 : (Fin 9 → ι) ≃ ι × ι × ι × ι × ι × ι × ι × ι × ι where
  toFun h := (h 0, h 1, h 2, h 3, h 5, h 7, h 4, h 6, h 8)
  invFun p := ![p.1, p.2.1, p.2.2.1, p.2.2.2.1, p.2.2.2.2.2.2.1, p.2.2.2.2.1, p.2.2.2.2.2.2.2.1, p.2.2.2.2.2.1,
    p.2.2.2.2.2.2.2.2]
  left_inv h := by funext i; fin_cases i <;> rfl
  right_inv _ := rfl

theorem tangleK_belt (x y : ι × ι) :
    tangleK M .belt x y = ∑ a, ∑ b, ∑ c, ∑ r, ∑ j, ∑ l,
      M.X false x.1 a l c * M.X true b x.2 c r * M.X true r j y.2 b * M.X false j l a y.1
        * ((M.K r : R) * ((M.K j ^ (-1 : ℤ) : Rˣ) : R) * (M.K l : R)) := by
  change ∑ h : Fin 9 → ι, _ = _
  rw [← (fun9 (ι := ι)).symm.sum_comp]
  simp only [Fintype.sum_prod_type]
  refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun c _ => sum_congr rfl fun r _ =>
    sum_congr rfl fun j _ => sum_congr rfl fun l _ => ?_
  have e : ∀ r' j' l' : ι, tangleW M .belt x y (fun9.symm (a, b, c, r, j, l, r', j', l'))
      = M.X false x.1 a l' c * M.X true b x.2 c r * M.X true r' j y.2 b * M.X false j' l a y.1
        * ((if r = r' then (M.K r : R) else 0) * (if j = j' then ((M.K j ^ (-1 : ℤ) : Rˣ) : R) else 0)
          * (if l = l' then (M.K l : R) else 0)) := fun r' j' l' => by
    change xw M (Tangle.beltXs x.1 y.1 x.2 y.2 _) id * jw M (Tangle.beltJs _) id = _
    simp only [Tangle.beltXs, Tangle.beltJs, xw, jw, Multiset.insert_eq_cons, Multiset.map_cons,
      Multiset.map_singleton, Multiset.prod_cons, Multiset.prod_singleton, id, zpow_one, mul_assoc]
    rfl
  simp only [e, mul_ite, ite_mul, mul_zero, zero_mul, sum_ite_eq, mem_univ, if_true]

theorem tangleK_clasp (pos : Bool) (x y : ι × ι) :
    tangleK M (.clasp pos) x y = ∑ l, ∑ r,
      (if pos then M.X true y.2 l r x.2 * M.X true x.1 r l y.1 else M.X false r x.2 y.2 l * M.X false l y.1 x.1 r)
        * (((M.K y.2 ^ (-1 : ℤ) : Rˣ) : R) * ((M.K r ^ (-1 : ℤ) : Rˣ) : R) * (M.K x.2 : R)) := by
  change ∑ h : Fin 5 → ι, _ = _
  rw [← (fun5 (ι := ι)).symm.sum_comp]
  simp only [Fintype.sum_prod_type]
  refine sum_congr rfl fun l _ => sum_congr rfl fun r _ => ?_
  have e : ∀ u v z : ι, tangleW M (.clasp pos) x y (fun5.symm (l, r, u, v, z))
      = (if pos then M.X true z l u v * M.X true x.1 r l y.1 else M.X false u v z l * M.X false l y.1 x.1 r)
        * ((if y.2 = z then ((M.K y.2 ^ (-1 : ℤ) : Rˣ) : R) else 0)
          * (if r = u then ((M.K r ^ (-1 : ℤ) : Rˣ) : R) else 0) * (if v = x.2 then (M.K v : R) else 0)) :=
    fun u v z => by
      change xw M (Tangle.claspXs x.1 y.1 pos _) id * jw M (Tangle.claspJs x.2 y.2 _) id = _
      cases pos <;>
      · simp only [Tangle.claspXs, Tangle.claspJs, xw, jw, Multiset.insert_eq_cons, Multiset.map_cons,
          Multiset.map_singleton, Multiset.prod_cons, Multiset.prod_singleton, id, zpow_one, mul_assoc,
          if_true, Bool.false_eq_true, if_false]
        rfl
  simp only [e, mul_ite, ite_mul, mul_zero, zero_mul, sum_ite_eq, sum_ite_eq', sum_ite_irrel, sum_const_zero,
    mem_univ, if_true]

end StateSum

/-! ### The value as a trace -/

section Trace

variable {R : Type*} [CommRing R] {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m
local notation "Kw" i => zpowOf s si hsi (2 * wt m (i : ℕ))

/-- The operator of a tangle on `V ⊗ V`. -/
noncomputable def tangleOp : Tangle → Module.End R (V R m ⊗[R] V R m)
  | .twist true => Ring.inverse Ř * Ring.inverse Ř
  | .twist false => Ř * Ř
  | .belt => beltT hsi m
  | .clasp true => (-1 : R) ^ m • claspXbar hsi m
  | .clasp false => (-1 : R) ^ m • claspX hsi m

/-- The composite `W (k-1) ⋯ W 0`. -/
noncomputable def compOp : {k : ℕ} → (Fin k → Module.End R (V R m ⊗[R] V R m)) → Module.End R (V R m ⊗[R] V R m)
  | 0, _ => 1
  | _ + 1, W => compOp (fun i => W i.succ) * W 0

/-- `Σ_x F(x₀, x_k) ∏ T_i(x_i, x_{i+1})` for kernels `T_i(x, y) = α(x) β(y) W_i(ŷ, x̂)` with `α β = 1`. -/
theorem path_sum (α β : Fin (m + 1) × Fin (m + 1) → R) (hαβ : ∀ x, β x * α x = 1) :
    ∀ (k : ℕ) (W : Fin k → Module.End R (V R m ⊗[R] V R m))
      (T : Fin k → Fin (m + 1) × Fin (m + 1) → Fin (m + 1) × Fin (m + 1) → R)
      (_ : ∀ i x y, T i x y = α x * β y * ent (W i) (hat m y) (hat m x))
      (F : Fin (m + 1) × Fin (m + 1) → Fin (m + 1) × Fin (m + 1) → R),
      ∑ x : Fin (k + 1) → Fin (m + 1) × Fin (m + 1),
          F (x 0) (x (Fin.last k)) * ∏ i : Fin k, T i (x i.castSucc) (x i.succ)
        = ∑ x, ∑ y, F x y * (α x * β y * ent (compOp m W) (hat m y) (hat m x))
  | 0, W, T, hT, F => by
    have hinj : Function.Injective (hat m) := fun x y h => by
      simp only [hat, Prod.mk.injEq] at h
      exact Prod.ext (Fin.rev_injective h.1) h.2
    rw [← (Equiv.funUnique (Fin 1) (Fin (m + 1) × Fin (m + 1))).symm.sum_comp]
    refine sum_congr rfl fun x _ => ?_
    simp only [compOp, ent_one, hinj.eq_iff, mul_ite, mul_one, mul_zero, sum_ite_eq', mem_univ, if_true,
      univ_eq_empty, prod_empty]
    rw [mul_comm (α x), hαβ, mul_one]
    rfl
  | k + 1, W, T, hT, F => by
    rw [← (Fin.consEquiv fun _ : Fin (k + 2) => Fin (m + 1) × Fin (m + 1)).sum_comp, Fintype.sum_prod_type,
      sum_comm]
    have h := path_sum α β hαβ k (fun i => W i.succ) (fun i => T i.succ) (fun i => hT i.succ)
      fun y z => ∑ x, F x z * T 0 x y
    have hl : ∀ (x' : Fin (k + 1) → Fin (m + 1) × Fin (m + 1)),
        ∑ x, F ((Fin.cons x x' : Fin (k + 2) → Fin (m + 1) × Fin (m + 1)) 0)
            ((Fin.cons x x' : Fin (k + 2) → Fin (m + 1) × Fin (m + 1)) (Fin.last (k + 1)))
          * ∏ i : Fin (k + 1), T i ((Fin.cons x x' : Fin (k + 2) → Fin (m + 1) × Fin (m + 1)) i.castSucc)
            ((Fin.cons x x' : Fin (k + 2) → Fin (m + 1) × Fin (m + 1)) i.succ)
        = (∑ x, F x (x' (Fin.last k)) * T 0 x (x' 0)) * ∏ i : Fin k, T i.succ (x' i.castSucc) (x' i.succ) :=
      fun x' => by
      rw [sum_mul]
      refine sum_congr rfl fun x _ => ?_
      rw [Fin.prod_univ_succ, ← Fin.succ_last]
      simp only [Fin.cons_zero, Fin.cons_succ, Fin.castSucc_zero, Fin.castSucc_succ]
      ring
    refine (sum_congr rfl fun x' _ => hl x').trans (h.trans ?_)
    simp only [sum_mul]
    rw [sum_congr rfl fun y _ => sum_comm, sum_comm]
    refine sum_congr rfl fun x _ => ?_
    rw [sum_comm]
    refine sum_congr rfl fun z _ => ?_
    have e : ∀ f : Fin (m + 1) × Fin (m + 1) → R, ∑ y, f (hat m y) = ∑ y, f y := fun f =>
      ((Fin.revPerm.prodCongr (Equiv.refl (Fin (m + 1)))).sum_comp f)
    have hW : ent (compOp m W) (hat m z) (hat m x)
        = ∑ y, ent (compOp m fun i => W i.succ) (hat m z) (hat m y) * ent (W 0) (hat m y) (hat m x) := by
      rw [compOp, ent_mul]
      exact (e fun y => ent (compOp m fun i => W i.succ) (hat m z) y * ent (W 0) y (hat m x)).symm
    rw [hW, mul_sum, mul_sum]
    refine sum_congr rfl fun y _ => ?_
    rw [hT]
    linear_combination (F x z * α x * ent (W 0) (hat m y) (hat m x) * β z
      * ent (compOp m fun i => W i.succ) (hat m z) (hat m y)) * hαβ y

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

/-- **The kernel of every tangle is its operator**, up to factors that telescope. -/
theorem tangleK_eq (τ : Tangle) (x y : Fin (m + 1) × Fin (m + 1)) :
    tangleK (rModelOf s si hsi m) τ x y
      = (cupA hsi m x.1.rev * Kw x.2) * (capB hsi m y.1 * Kw y.2.rev)
        * ent (tangleOp hsi m τ) (hat m y) (hat m x) := by
  have hK : ∀ i : Fin (m + 1), (((rModelOf s si hsi m).K i ^ (-1 : ℤ) : Rˣ) : R) = Kw i.rev := fun i => by
    rw [zpowOf_wt_rev]; exact (coe_qWtUOf_zpow s si hsi m i (-1)).trans (by rw [mul_neg_one])
  have hK1 : ∀ i : Fin (m + 1), ((rModelOf s si hsi m).K i : R) = Kw i := fun i => rfl
  have hZ := rotL_rCheck_eq_inv hsi m hu hfact
  have hZi := rotL_rCheckInv hsi m hu hfact
  match τ with
  | .twist false =>
    rw [tangleK_twist, tangleOp, ← block_kernel hsi m hu hfact hZi hZ (gradeP_rCheck hsi m)]
    simp only [blockK, hK, hK1]
    rfl
  | .twist true =>
    rw [tangleK_twist, tangleOp, ← block_kernel hsi m hu hfact hZ hZi (gradeP_rCheckInv hsi m hu hfact)]
    simp only [blockK, hK, hK1]
    rfl
  | .belt =>
    rw [tangleK_belt, tangleOp, ← belt_kernel hsi m hu hfact]
    simp only [hK, hK1]
    rfl
  | .clasp false =>
    rw [tangleK_clasp, tangleOp, ent_smul, claspX, ← clasp_kernel_gen hsi m hu hfact hZ hZi (gradeP_rCheck hsi m)]
    simp only [hK, hK1]
    rfl
  | .clasp true =>
    rw [tangleK_clasp, tangleOp, ent_smul, claspXbar,
      ← clasp_kernel_gen hsi m hu hfact hZi hZ (gradeP_rCheckInv hsi m hu hfact)]
    simp only [hK, hK1]
    rfl

/-- **The state sum of a closed chain is the quantum trace** of the composite of its operators. -/
theorem value_chainCode (w : Fin k → Tangle) :
    value (rModelOf s si hsi m) (chainCode w)
      = LinearMap.trace R _ (kk s si m * compOp m fun i => tangleOp hsi m (w i)) := by
  have hαβ : ∀ x : Fin (m + 1) × Fin (m + 1),
      (capB hsi m x.1 * Kw x.2.rev) * (cupA hsi m x.1.rev * Kw x.2) = 1 := fun x => by
    linear_combination (Kw x.2.rev) * (Kw x.2) * cupA_rev_capB hsi m hu hfact x.1 + Kw_rev_mul hsi m x.2
  have hK : ∀ i : Fin (m + 1), (((rModelOf s si hsi m).K i ^ (-1 : ℤ) : Rˣ) : R) = Kw i.rev := fun i => by
    rw [zpowOf_wt_rev]; exact (coe_qWtUOf_zpow s si hsi m i (-1)).trans (by rw [mul_neg_one])
  have hK1 : ∀ i : Fin (m + 1), (((rModelOf s si hsi m).K i ^ (1 : ℤ) : Rˣ) : R) = Kw i := fun i => by
    rw [zpow_one]; rfl
  rw [value_eq_path, path_sum m _ _ hαβ k (fun i => tangleOp hsi m (w i)) _
    (fun i x y => tangleK_eq hsi m hu hfact (w i) x y) (closeW (rModelOf s si hsi m)), trace_eq_sum_ent]
  have e : ∀ f : Fin (m + 1) × Fin (m + 1) → R, ∑ y, f (hat m y) = ∑ y, f y := fun f =>
    ((Fin.revPerm.prodCongr (Equiv.refl (Fin (m + 1)))).sum_comp f)
  refine Eq.trans ?_ (e _)
  refine sum_congr rfl fun x _ => ?_
  rw [ent_kk_mul hsi m, Fintype.sum_eq_single x fun y hy => by
    have : ¬ (y.1 = x.1 ∧ x.2 = y.2) := fun h => hy (Prod.ext h.1 h.2.symm)
    rw [closeW]
    split_ifs with h1 h2
    · exact absurd ⟨h1, h2⟩ this
    all_goals ring]
  rw [closeW, if_pos rfl, if_pos rfl, hK, hK1]
  simp only [hat]
  linear_combination ((Kw x.1.rev) * (Kw x.2) * ent (compOp m fun i => tangleOp hsi m (w i)) (x.1.rev, x.2)
    (x.1.rev, x.2)) * hαβ x

end Trace

end QOU.Mass.QuantumSl2.WhiteheadChain
