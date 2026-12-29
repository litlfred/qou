import MathlibExt.Cluster.ConjugateSurfacePairing
import MathlibExt.Cluster.QuantumSpiderMove
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sum

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Quantum Hamiltonians of a ribbon graph and the spider move

`QuantumSpiderMove` proves Goncharov–Kenyon, Proposition 4.9 from two properties of the classes of
the edges. Here both are derived from the graph, so that the statement is about dimer covers.

* `Cover s t`: the dimer covers of a bipartite graph with white ends `s` and black ends `t`;
* `hamiltonian`: the quantum Hamiltonian (45), the sum of `g ([M] - α) X_{[M] - α}` over the dimer
  covers `M`, for a reference chain `α` and a function `g` that selects the homology class;
* `sum_cover`: the sum over dimer covers as a sum over perfect matchings of the vertices;
* `srcBefore`, `tgtBefore`, `srcAfter`, `tgtAfter`: the graphs before and after the move, with any
  outside graph;
* `transfer`: the identification of the two lattices of cycles;
* `spider_hamiltonian`: **Proposition 4.9**.

## References

* A. B. Goncharov, R. Kenyon, *Dimers and cluster integrable systems*, Ann. Sci. Éc. Norm.
  Supér. 46 (2013), sections 3.2, 4.1.1, Lemma 4.1, Proposition 4.9, (45). [goncharov-kenyon2013]
-/

namespace MathlibExt.Cluster.SpiderGraph

open Finset ConjugateSurface QuantumMutation SpiderMove AddMonoidAlgebra

/-! ## Dimer covers -/

section Cover

variable {E W B : Type*} [Fintype E] [DecidableEq W] [DecidableEq B]

/-- A dimer cover: an edge at every white vertex, such that every black vertex is used once. -/
abbrev Cover (s : E → W) (t : E → B) :=
  {M : W → E // (∀ w, s (M w) = w) ∧ Function.Bijective fun w => t (M w)}

/-- The total weights of a chain at the ends `f` of the edges. -/
def weight {V : Type*} [DecidableEq V] (f : E → V) : (E → ℤ) →+ (V → ℤ) where
  toFun c v := ∑ x, if f x = v then c x else 0
  map_zero' := by ext v; simp
  map_add' c c' := by
    ext v
    rw [Pi.add_apply, ← sum_add_distrib]
    exact sum_congr rfl fun x _ => by split_ifs <;> simp

theorem weight_apply {V : Type*} [DecidableEq V] (f : E → V) (c : E → ℤ) (v : V) :
    weight f c v = ∑ x, if f x = v then c x else 0 := rfl

theorem weight_single {V : Type*} [DecidableEq E] [DecidableEq V] (f : E → V) (e : E) :
    weight f (Pi.single e 1) = Pi.single (f e) 1 := by
  ext v
  rw [weight_apply, sum_eq_single e (fun x _ h => by simp [h]) (by simp), Pi.single_eq_same,
    Pi.single_apply]
  exact if_congr eq_comm rfl rfl

theorem mem_cycles {s : E → W} {t : E → B} {z : E → ℤ} :
    z ∈ cycles s t ↔ weight s z = 0 ∧ weight t z = 0 :=
  ⟨fun h => ⟨funext h.1, funext h.2⟩, fun h => ⟨congrFun h.1, congrFun h.2⟩⟩

/-- The chain `[M]`, the sum of the edges of a dimer cover. -/
def Cover.chain [DecidableEq E] [Fintype W] {s : E → W} {t : E → B} (M : Cover s t) : E → ℤ := ∑ w, Pi.single (M.1 w) 1

/-- A chain with total weight one at every vertex, as for a dimer cover. -/
def IsReference (s : E → W) (t : E → B) (α : E → ℤ) : Prop := weight s α = 1 ∧ weight t α = 1

theorem Cover.isReference [DecidableEq E] [Fintype W] [Fintype B] {s : E → W} {t : E → B} (M : Cover s t) : IsReference s t M.chain := by
  constructor
  · simp only [Cover.chain, map_sum, weight_single, M.2.1]
    exact Finset.univ_sum_single (1 : W → ℤ)
  · simp only [Cover.chain, map_sum, weight_single]
    rw [M.2.2.sum_comp fun b => (Pi.single b 1 : B → ℤ)]
    exact Finset.univ_sum_single (1 : B → ℤ)

theorem IsReference.sub_mem {s : E → W} {t : E → B} {α β : E → ℤ} (hα : IsReference s t α)
    (hβ : IsReference s t β) : α - β ∈ cycles s t :=
  mem_cycles.2 ⟨by rw [map_sub, hα.1, hβ.1, sub_self], by rw [map_sub, hα.2, hβ.2, sub_self]⟩

/-- The class `[M] - α` of a dimer cover, relative to the reference `α`. -/
def Cover.cycle [DecidableEq E] [Fintype W] [Fintype B] {s : E → W} {t : E → B} {α : E → ℤ} (hα : IsReference s t α) (M : Cover s t) :
    cycles s t := ⟨M.chain - α, M.isReference.sub_mem hα⟩

/-- **The quantum Hamiltonian**, (45): the sum of the basis elements `X_{[M] - α}` over the dimer
covers `M`, weighted by `g`. For the indicator function `g` of a homology class it is the
Hamiltonian of that class. -/
def hamiltonian [DecidableEq E] [Fintype W] [Fintype B] {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {s : E → W} {t : E → B}
    {α : E → ℤ} (hα : IsReference s t α) (g : cycles s t → R) (X : cycles s t → A) : A :=
  ∑ M : Cover s t, g (M.cycle hα) • X (M.cycle hα)

/-- A sum over dimer covers is a sum over perfect matchings of the vertices, where the weights of
parallel edges are added. -/
theorem sum_cover [DecidableEq E] [Fintype W] [Fintype B] {S : Type*} [CommSemiring S] (s : E → W) (t : E → B) (u : E → S) :
    ∑ σ : W ≃ B, ∏ w, (∑ e, if s e = w ∧ t e = σ w then u e else 0)
      = ∑ M : Cover s t, ∏ w, u (M.1 w) := by
  have h1 : ∀ σ : W ≃ B, ∏ w, (∑ e, if s e = w ∧ t e = σ w then u e else 0)
      = ∑ M : W → E, if ∀ w, s (M w) = w ∧ t (M w) = σ w then ∏ w, u (M w) else 0 := fun σ => by
    rw [Finset.prod_univ_sum, Fintype.piFinset_univ]
    refine sum_congr rfl fun M _ => ?_
    split_ifs with h
    · exact prod_congr rfl fun w _ => if_pos (h w)
    · push_neg at h
      obtain ⟨w, hw⟩ := h
      exact prod_eq_zero (mem_univ w) (if_neg fun e => hw e.1 e.2)
  have h2 : ∀ M : W → E,
      (∑ σ : W ≃ B, if ∀ w, s (M w) = w ∧ t (M w) = σ w then ∏ w, u (M w) else 0)
        = if (∀ w, s (M w) = w) ∧ Function.Bijective fun w => t (M w) then ∏ w, u (M w) else 0 := by
    intro M
    split_ifs with h
    · rw [sum_eq_single (Equiv.ofBijective _ h.2)]
      · exact if_pos fun w => ⟨h.1 w, rfl⟩
      · intro σ _ hσ
        exact if_neg fun e => hσ (Equiv.ext fun w => (e w).2.symm)
      · simp
    · refine sum_eq_zero fun σ _ => if_neg fun e => h ⟨fun w => (e w).1, ?_⟩
      have : (fun w => t (M w)) = σ := funext fun w => (e w).2
      rw [this]
      exact σ.bijective
  rw [sum_congr rfl fun σ _ => h1 σ, sum_comm, sum_congr rfl fun M _ => h2 M, ← sum_filter]
  exact sum_subtype (univ.filter _) (fun M => by rw [mem_filter, and_iff_right (mem_univ M)])
    fun M : W → E => ∏ w, u (M w)

/-! ## Classes of the edges -/

/-- A chain from `w` to `b`: its total weight is one at these two vertices and zero at the
others. -/
def Joins (s : E → W) (t : E → B) (c : E → ℤ) (w : W) (b : B) : Prop :=
  weight s c = Pi.single w 1 ∧ weight t c = Pi.single b 1

theorem joins_single [DecidableEq E] (s : E → W) (t : E → B) (e : E) : Joins s t (Pi.single e 1) (s e) (t e) :=
  ⟨weight_single s e, weight_single t e⟩

/-- Every bipartite graph has potentials `P`, `Q` on its vertices such that `c - P w - Q b` is a
cycle for every chain `c` from `w` to `b`. -/
theorem exists_potential (s : E → W) (t : E → B) : ∃ (P : W → E → ℤ) (Q : B → E → ℤ),
    ∀ c w b, Joins s t c w b → c - P w - Q b ∈ cycles s t := by
  -- white vertices in the same component, and a root in each component
  let S : Setoid W :=
    { r := fun w w' => ∃ c, weight s c = Pi.single w 1 - Pi.single w' 1 ∧ weight t c = 0
      iseqv := ⟨fun w => ⟨0, by simp⟩,
        fun ⟨c, h, h'⟩ => ⟨-c, by rw [map_neg, h, neg_sub], by rw [map_neg, h', neg_zero]⟩,
        fun ⟨c, h, h'⟩ ⟨d, k, k'⟩ =>
          ⟨c + d, by rw [map_add, h, k, sub_add_sub_cancel], by rw [map_add, h', k', add_zero]⟩⟩ }
  let root : W → W := fun w => (Quotient.mk S w).out
  have hroot : ∀ w, S w (root w) := fun w => S.symm (Quotient.mk_out w)
  choose P hP hP' using hroot
  have hQ : ∀ b, ∃ q : E → ℤ, ∀ c w, Joins s t c w b → c - P w - q ∈ cycles s t := by
    intro b
    by_cases h : ∃ c w, Joins s t c w b
    · obtain ⟨c₀, w₀, h₀⟩ := h
      refine ⟨c₀ - P w₀, fun c w hc => mem_cycles.2 ⟨?_, ?_⟩⟩
      · have hr : root w = root w₀ := congrArg Quotient.out (Quotient.sound (s := S)
          ⟨c - c₀, by rw [map_sub, hc.1, h₀.1], by rw [map_sub, hc.2, h₀.2, sub_self]⟩)
        simp only [map_sub, hc.1, h₀.1, hP, hr]
        abel
      · simp only [map_sub, hc.2, h₀.2, hP']
        abel
    · exact ⟨0, fun c w hc => absurd ⟨c, w, hc⟩ h⟩
  choose Q hQ using hQ
  exact ⟨P, Q, fun c w b h => hQ b c w h⟩

end Cover

/-! ## The Hamiltonian from the group ring -/

section GroupRing

variable {R : Type*} [CommRing R] {Λ : Type*} [AddCommGroup Λ] {A : Type*} [Ring A] [Algebra R A]
  {E O B : Type*} [Fintype E] [DecidableEq E] [Fintype O] [DecidableEq O] [Fintype B]
  [DecidableEq B]

theorem mono_sum {κ : Type*} (S : Finset κ) (v : κ → Λ) :
    ∏ k ∈ S, mono R (v k) = mono R (∑ k ∈ S, v k) := by
  induction S using Finset.cons_induction with
  | empty => simp [mono, AddMonoidAlgebra.one_def]
  | cons k S hk ih => rw [prod_cons, sum_cons, ih, mono, mono, single_mul_single, mul_one]

/-- The partition function in the group ring, as a sum over the dimer covers. -/
theorem quantize_partition (s : E → Fin 2 ⊕ O) (t : E → B) (v : E → Λ) (β : Λ) (g : Λ → R)
    (Y : Λ → A) {K : Fin 2 → B → AddMonoidAlgebra R Λ} {L : O → B → AddMonoidAlgebra R Λ}
    (hK : ∀ i x, K i x = ∑ e, if s e = .inl i ∧ t e = x then mono R (v e) else 0)
    (hL : ∀ o x, L o x = ∑ e, if s e = .inr o ∧ t e = x then mono R (v e) else 0) :
    quantize g Y (mono R (-β) * partition K L)
      = ∑ M : Cover s t, g (∑ w, v (M.1 w) - β) • Y (∑ w, v (M.1 w) - β) := by
  have h : partition K L = ∑ M : Cover s t, mono R (∑ w, v (M.1 w)) := by
    simp only [← mono_sum]
    rw [← sum_cover s t fun e => mono R (v e), partition]
    refine sum_congr rfl fun σ _ => ?_
    rw [Fintype.prod_sum_type, Fin.prod_univ_two, hK, hK]
    simp only [hL]
  rw [h, mul_sum, map_sum]
  refine sum_congr rfl fun M _ => ?_
  rw [mono, mono, single_mul_single, mul_one, quantize_single, one_smul, neg_add_eq_sub]

theorem Homog.sum {h : Λ →+ ℤ} {n : ℤ} {κ : Type*} (S : Finset κ) {f : κ → AddMonoidAlgebra R Λ}
    (hf : ∀ k, Homog h n (f k)) : Homog h n (∑ k ∈ S, f k) := by
  intro v hv
  rw [AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply] at hv
  obtain ⟨k, -, hk⟩ := exists_ne_zero_of_sum_ne_zero hv
  exact hf k v hk

end GroupRing

/-! ## The two graphs of a spider move -/

section Spider

variable {O B Eo : Type*}

/-- White ends before the move. The inner edges are `a, b, c` at the first and `d, e, f` at the
second inner white vertex; `Eo` are the edges outside. -/
def srcBefore (σ : Eo → O) : Fin 6 ⊕ Eo → Fin 2 ⊕ O := Sum.map ![0, 0, 0, 1, 1, 1] σ

/-- Black ends before the move; `ι` places the four external black vertices. -/
def tgtBefore (ι : Fin 4 → B) (τ : Eo → B) : Fin 6 ⊕ Eo → B :=
  Sum.elim (fun k => ι (![0, 3, 1, 3, 1, 2] k)) τ

/-- White ends after the move, for the inner edges `A, B, C, D, E, F`. -/
def srcAfter (σ : Eo → O) : Fin 6 ⊕ Eo → Fin 2 ⊕ O := Sum.map ![1, 0, 0, 1, 0, 1] σ

/-- Black ends after the move. -/
def tgtAfter (ι : Fin 4 → B) (τ : Eo → B) : Fin 6 ⊕ Eo → B :=
  Sum.elim (fun k => ι (![0, 0, 2, 2, 1, 3] k)) τ

/-- The identification of the chains after the move with the chains before the move. An inner edge
goes to a path with the same ends: `A ↦ a`, `B ↦ a - b + d`, `C ↦ f`, `D ↦ f - e + c`, `E ↦ e`,
`F ↦ b`; the edges outside do not change. -/
def transfer : (Fin 6 ⊕ Eo → ℤ) ≃+ (Fin 6 ⊕ Eo → ℤ) where
  toFun z := Sum.elim ![z (.inl 0) + z (.inl 1), z (.inl 5) - z (.inl 1), z (.inl 3), z (.inl 1),
    z (.inl 4) - z (.inl 3), z (.inl 2) + z (.inl 3)] fun e => z (.inr e)
  invFun z := Sum.elim ![z (.inl 0) - z (.inl 3), z (.inl 3), z (.inl 5) - z (.inl 2), z (.inl 2),
    z (.inl 4) + z (.inl 2), z (.inl 1) + z (.inl 3)] fun e => z (.inr e)
  left_inv z := by
    ext (k | e)
    · fin_cases k <;> simp
    · rfl
  right_inv z := by
    ext (k | e)
    · fin_cases k <;> simp
    · rfl
  map_add' z z' := by
    ext (k | e)
    · fin_cases k <;> simp <;> ring
    · rfl

variable [Fintype Eo] [DecidableEq O] [DecidableEq B] (σ : Eo → O) (ι : Fin 4 → B) (τ : Eo → B)

/-- The two inner white vertices trade places. -/
def flip : Fin 2 ⊕ O ≃ Fin 2 ⊕ O := Equiv.sumCongr (Equiv.swap 0 1) (Equiv.refl O)

omit [DecidableEq O] in
theorem flip_inl_zero : flip (.inl 0 : Fin 2 ⊕ O) = .inl 1 := rfl

omit [DecidableEq O] in
theorem flip_inl_one : flip (.inl 1 : Fin 2 ⊕ O) = .inl 0 := rfl

omit [DecidableEq O] in
theorem flip_inr (o : O) : flip (.inr o : Fin 2 ⊕ O) = .inr o := rfl

theorem weight_src_transfer (z : Fin 6 ⊕ Eo → ℤ) (w : Fin 2 ⊕ O) :
    weight (srcBefore σ) (transfer z) (flip w) = weight (srcAfter σ) z w := by
  simp only [weight_apply, Fintype.sum_sum_type, Fin.sum_univ_six]
  rcases w with i | o
  · fin_cases i <;> simp [transfer, flip_inl_zero, flip_inl_one, srcBefore, srcAfter] <;> ring
  · simp [transfer, flip_inr, srcBefore, srcAfter]

theorem weight_tgt_transfer (z : Fin 6 ⊕ Eo → ℤ) :
    weight (tgtBefore ι τ) (transfer z) = weight (tgtAfter ι τ) z := by
  ext b
  simp only [weight_apply, Fintype.sum_sum_type, Fin.sum_univ_six]
  simp only [transfer, tgtBefore, tgtAfter, AddEquiv.coe_mk, Equiv.coe_fn_mk, Sum.elim_inl,
    Sum.elim_inr, Matrix.cons_val]
  congr 1
  split_ifs <;> ring

/-- The identification of the lattices of cycles of the two graphs. -/
def transferCycles : cycles (srcAfter σ) (tgtAfter ι τ) ≃+ cycles (srcBefore σ) (tgtBefore ι τ) where
  toFun z := ⟨transfer z, mem_cycles.2 ⟨by
    ext w
    obtain ⟨w, rfl⟩ := (flip (O := O)).surjective w
    rw [weight_src_transfer, (mem_cycles.1 z.2).1]; rfl, by
    rw [weight_tgt_transfer, (mem_cycles.1 z.2).2]⟩⟩
  invFun z := ⟨transfer.symm z, mem_cycles.2 ⟨by
    ext w
    rw [← weight_src_transfer, AddEquiv.apply_symm_apply, (mem_cycles.1 z.2).1]; rfl, by
    rw [← weight_tgt_transfer, AddEquiv.apply_symm_apply, (mem_cycles.1 z.2).2]⟩⟩
  left_inv z := Subtype.ext (transfer.symm_apply_apply _)
  right_inv z := Subtype.ext (transfer.apply_symm_apply _)
  map_add' z z' := Subtype.ext (map_add transfer _ _)

variable {σ ι τ}

/-- The reference before the move, seen after the move, is a reference. -/
theorem IsReference.transfer_symm {α : Fin 6 ⊕ Eo → ℤ}
    (hα : IsReference (srcBefore σ) (tgtBefore ι τ) α) :
    IsReference (srcAfter σ) (tgtAfter ι τ) (transfer.symm α) := by
  refine ⟨?_, ?_⟩
  · ext w
    rw [← weight_src_transfer, AddEquiv.apply_symm_apply, hα.1]; rfl
  · rw [← weight_tgt_transfer, AddEquiv.apply_symm_apply, hα.2]

variable (σ ι τ) in
/-- The class of the face with the sides `b, c, d, e`. -/
def faceClass [DecidableEq Eo] : cycles (srcBefore σ) (tgtBefore ι τ) :=
  ⟨faceChain (.inl 1) (.inl 2) (.inl 3) (.inl 4), mem_cycles.2 ⟨by
    simp only [faceChain, map_sub, map_add, weight_single]
    simp [srcBefore]; abel, by
    simp only [faceChain, map_sub, map_add, weight_single]
    simp [tgtBefore]⟩⟩

theorem extend_before {S : Type*} [CommRing S] (hι : Function.Injective ι)
    (u : Fin 6 ⊕ Eo → S) (i : Fin 2) (x : B) :
    extend ι (before (u (.inl 0)) (u (.inl 1)) (u (.inl 2)) (u (.inl 3)) (u (.inl 4)) (u (.inl 5)))
      i x = ∑ e, if srcBefore σ e = .inl i ∧ tgtBefore ι τ e = x then u e else 0 := by
  rw [Fintype.sum_sum_type, Fin.sum_univ_six]
  by_cases hx : ∃ j, ι j = x
  · obtain ⟨j, rfl⟩ := hx
    fin_cases i <;> fin_cases j <;>
      simp [extend, hι.extend_apply, before, srcBefore, tgtBefore, hι.eq_iff]
  · rw [extend, Function.extend_apply' _ _ _ hx]
    push_neg at hx
    fin_cases i <;> simp [srcBefore, tgtBefore, hx]

theorem extend_after {S : Type*} [CommRing S] (hι : Function.Injective ι)
    (u : Fin 6 ⊕ Eo → S) (i : Fin 2) (x : B) :
    extend ι (after (u (.inl 0)) (u (.inl 1)) (u (.inl 2)) (u (.inl 3)) (u (.inl 4)) (u (.inl 5)))
      i x = ∑ e, if srcAfter σ e = .inl i ∧ tgtAfter ι τ e = x then u e else 0 := by
  rw [Fintype.sum_sum_type, Fin.sum_univ_six]
  by_cases hx : ∃ j, ι j = x
  · obtain ⟨j, rfl⟩ := hx
    fin_cases i <;> fin_cases j <;>
      simp [extend, hι.extend_apply, after, srcAfter, tgtAfter, hι.eq_iff]
  · rw [extend, Function.extend_apply' _ _ _ hx]
    push_neg at hx
    fin_cases i <;> simp [srcAfter, tgtAfter, hx]

omit [Fintype Eo] in
theorem transfer_single [DecidableEq Eo] :
    transfer (Pi.single (.inl 0 : Fin 6 ⊕ Eo) 1) = Pi.single (.inl 0) 1 ∧
    transfer (Pi.single (.inl 1 : Fin 6 ⊕ Eo) 1)
      = Pi.single (.inl 0) 1 - Pi.single (.inl 1) 1 + Pi.single (.inl 3) 1 ∧
    transfer (Pi.single (.inl 2 : Fin 6 ⊕ Eo) 1) = Pi.single (.inl 5) 1 ∧
    transfer (Pi.single (.inl 3 : Fin 6 ⊕ Eo) 1)
      = Pi.single (.inl 5) 1 - Pi.single (.inl 4) 1 + Pi.single (.inl 2) 1 ∧
    transfer (Pi.single (.inl 4 : Fin 6 ⊕ Eo) 1) = Pi.single (.inl 4) 1 ∧
    transfer (Pi.single (.inl 5 : Fin 6 ⊕ Eo) 1) = Pi.single (.inl 1) 1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext (k | e) <;>
    first
    | (fin_cases k <;> simp [transfer])
    | simp [transfer]

theorem joins_transfer [DecidableEq Eo] (e : Fin 6 ⊕ Eo) :
    Joins (srcBefore σ) (tgtBefore ι τ) (transfer (Pi.single e 1)) (flip (srcAfter σ e))
      (tgtAfter ι τ e) := by
  refine ⟨?_, by rw [weight_tgt_transfer, weight_single]⟩
  ext w
  obtain ⟨w, rfl⟩ := (flip (O := O)).surjective w
  rw [weight_src_transfer, weight_single, Pi.single_apply, Pi.single_apply]
  exact if_congr (flip (O := O)).injective.eq_iff.symm rfl rfl

variable [Fintype O] [Fintype B] [DecidableEq Eo]
  {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- **Goncharov–Kenyon, Proposition 4.9, for the Hamiltonians.** `Γ` is a bipartite ribbon graph
with a face with four sides `b, c, d, e`, whose two white vertices have one more edge each, `a` and
`f`; the rest of `Γ` is arbitrary. `X` realises the quantum torus of the conjugate surface of `Γ`
in an algebra in which the factors `1 + q ^ (2 i + 1) X_F` are units, with `F` the class of the
face. The quantum cluster transformation of the spider move `Γ → Γ'`, which is the identification
of the lattices followed by the mutation at `F`, sends the quantum Hamiltonians of `Γ'` to those of
`Γ`.

The function `g` selects the homology class on the surface, in which `F` is zero. The reference
`α` has total weight one on the four sides of the face.
Ref: [goncharov-kenyon2013] Proposition 4.9, (45). Cited result:
arxiv-1107.5588v2#proposition:4.9 -/
theorem spider_hamiltonian (hι : Function.Injective ι) {r r' : Fin 6 ⊕ Eo → ℤ}
    (hr : Ranked (srcBefore σ) r) (hr' : Ranked (tgtBefore ι τ) r')
    (hf : IsFace (srcBefore σ) (tgtBefore ι τ) r r' (.inl 1) (.inl 2) (.inl 3) (.inl 4))
    {q : Rˣ} {X : cycles (srcBefore σ) (tgtBefore ι τ) → A} (hX : IsTorus q (form hr hr') X)
    {t : ℤ → Aˣ} (ht : Factors q (X (faceClass σ ι τ)) t) {α : Fin 6 ⊕ Eo → ℤ}
    (hα : IsReference (srcBefore σ) (tgtBefore ι τ) α)
    (hs : α (.inl 1) + α (.inl 2) + α (.inl 3) + α (.inl 4) = 1)
    {g : cycles (srcBefore σ) (tgtBefore ι τ) → R} (hg : ∀ z, g (z + faceClass σ ι τ) = g z) :
    hamiltonian hα.transfer_symm (fun z => g (transferCycles σ ι τ z))
        (fun z => mutate (form hr hr') X (faceClass σ ι τ) t (transferCycles σ ι τ z))
      = hamiltonian hα g X := by
  obtain ⟨P, Q, hPQ⟩ := exists_potential (srcBefore σ) (tgtBefore ι τ)
  -- the classes of the edges before and after the move
  let v : Fin 6 ⊕ Eo → cycles (srcBefore σ) (tgtBefore ι τ) := fun e =>
    ⟨_, hPQ _ _ _ (joins_single (srcBefore σ) (tgtBefore ι τ) e)⟩
  let v' : Fin 6 ⊕ Eo → cycles (srcBefore σ) (tgtBefore ι τ) := fun e =>
    ⟨_, hPQ _ _ _ (joins_transfer (σ := σ) (ι := ι) (τ := τ) e)⟩
  have sumv : ∀ M : Cover (srcBefore σ) (tgtBefore ι τ),
      ((∑ w, v (M.1 w) : cycles (srcBefore σ) (tgtBefore ι τ)) : Fin 6 ⊕ Eo → ℤ)
        = M.chain - ∑ w, P w - ∑ b, Q b := fun M => by
    refine (map_sum (cycles (srcBefore σ) (tgtBefore ι τ)).subtype _ _).trans ?_
    simp only [AddSubgroup.subtype_apply]
    simp only [v, sum_sub_distrib, M.2.1]
    rw [M.2.2.sum_comp Q, Cover.chain]
  have sumv' : ∀ M : Cover (srcAfter σ) (tgtAfter ι τ),
      ((∑ w, v' (M.1 w) : cycles (srcBefore σ) (tgtBefore ι τ)) : Fin 6 ⊕ Eo → ℤ)
        = transfer M.chain - ∑ w, P w - ∑ b, Q b := fun M => by
    refine (map_sum (cycles (srcBefore σ) (tgtBefore ι τ)).subtype _ _).trans ?_
    simp only [AddSubgroup.subtype_apply]
    simp only [v', sum_sub_distrib, M.2.1]
    rw [M.2.2.sum_comp Q, (flip (O := O)).sum_comp P, Cover.chain, map_sum]
  by_cases hβ : α - ∑ w, P w - ∑ b, Q b ∈ cycles (srcBefore σ) (tgtBefore ι τ)
  swap
  · -- there is no dimer cover
    have e1 : IsEmpty (Cover (srcBefore σ) (tgtBefore ι τ)) := ⟨fun M => hβ (by
      have := sub_mem (∑ w, v (M.1 w)).2 (M.cycle hα).2
      rw [sumv, Cover.cycle] at this
      have e : α - ∑ w, P w - ∑ b, Q b
          = M.chain - ∑ w, P w - ∑ b, Q b - (M.chain - α) := by abel
      rw [e]; exact this)⟩
    have e2 : IsEmpty (Cover (srcAfter σ) (tgtAfter ι τ)) := ⟨fun M => hβ (by
      have := sub_mem (∑ w, v' (M.1 w)).2
        (transferCycles σ ι τ (M.cycle hα.transfer_symm)).2
      rw [sumv'] at this
      change _ - transfer (M.chain - transfer.symm α) ∈ _ at this
      rw [map_sub, AddEquiv.apply_symm_apply] at this
      have e : α - ∑ w, P w - ∑ b, Q b
          = transfer M.chain - ∑ w, P w - ∑ b, Q b - (transfer M.chain - α) := by abel
      rw [e]; exact this)⟩
    rw [hamiltonian, hamiltonian, univ_eq_empty, univ_eq_empty, sum_empty, sum_empty]
  let β : cycles (srcBefore σ) (tgtBefore ι τ) := ⟨_, hβ⟩
  have cyc : ∀ M : Cover (srcBefore σ) (tgtBefore ι τ), M.cycle hα = ∑ w, v (M.1 w) - β :=
    fun M => Subtype.ext (by
      rw [AddSubgroup.coe_sub, sumv]; simp only [Cover.cycle, β]; abel)
  have cyc' : ∀ M : Cover (srcAfter σ) (tgtAfter ι τ),
      transferCycles σ ι τ (M.cycle hα.transfer_symm) = ∑ w, v' (M.1 w) - β :=
    fun M => Subtype.ext (by
      rw [AddSubgroup.coe_sub, sumv']
      change transfer (M.chain - transfer.symm α) = _
      rw [map_sub, AddEquiv.apply_symm_apply]; simp only [β]; abel)
  let L : O → B → AddMonoidAlgebra R (cycles (srcBefore σ) (tgtBefore ι τ)) := fun o x =>
    ∑ e, if srcBefore σ e = .inr o ∧ tgtBefore ι τ e = x then mono R (v e) else 0
  have hL' : ∀ o x, L o x
      = ∑ e, if srcAfter σ e = .inr o ∧ tgtAfter ι τ e = x then mono R (v' e) else 0 := by
    intro o x
    have hvv : ∀ e, v' (.inr e) = v (.inr e) := fun e => Subtype.ext (by
      have : transfer (Pi.single (.inr e : Fin 6 ⊕ Eo) 1) = Pi.single (.inr e) 1 := by
        ext (k | e')
        · fin_cases k <;> simp [transfer]
        · simp [transfer]
      simp only [v, v', this]; rfl)
    simp only [L]
    rw [Fintype.sum_sum_type, Fintype.sum_sum_type]
    refine congrArg₂ (· + ·) ?_ ?_
    · simp [srcBefore, srcAfter]
    · exact sum_congr rfl fun e _ => by rw [hvv]; rfl
  -- the total weight on the sides of the face
  let S : (Fin 6 ⊕ Eo → ℤ) →+ ℤ :=
    { toFun := fun z => z (.inl 1) + z (.inl 2) + z (.inl 3) + z (.inl 4)
      map_zero' := by simp
      map_add' := fun z z' => by simp only [Pi.add_apply]; ring }
  have hS : ∀ z : cycles (srcBefore σ) (tgtBefore ι τ),
      form hr hr' (faceClass σ ι τ) z = S z := fun z => form_face hr hr' hf _ z rfl
  have hSv : ∀ e, form hr hr' (faceClass σ ι τ) (v e)
      = S (Pi.single e 1) - S (P (srcBefore σ e)) - S (Q (tgtBefore ι τ e)) := fun e => by
    rw [hS]; simp only [v, map_sub]
  have hl : IsLocal (form hr hr' (faceClass σ ι τ)) ι L (v (.inl 0)) (v (.inl 1)) (v (.inl 2))
      (v (.inl 3)) (v (.inl 4)) (v (.inl 5)) β (fun w => -S (P w)) (fun b => -S (Q b)) := by
    constructor
    case outside =>
      intro o x
      refine Homog.sum _ fun e => ?_
      split_ifs with h
      · have := Homog.single (form hr hr' (faceClass σ ι τ)) (v e) (1 : R)
        rw [hSv, h.1, h.2] at this
        have h0 : S (Pi.single e 1) = 0 := by
          rcases e with k | e
          · simp [srcBefore] at h
          · simp [S]
        rwa [h0, zero_sub, sub_eq_add_neg] at this
      · intro z hz; exact absurd rfl hz
    case reference =>
      rw [hS]
      simp only [β, map_sub, map_sum, sum_neg_distrib]
      rw [show S α = 1 from hs]; ring
    all_goals
      rw [hSv]
      simp [S, srcBefore, tgtBefore]
      try ring
  have hv : VectorMutation (faceClass σ ι τ) (v (.inl 0)) (v (.inl 1)) (v (.inl 2)) (v (.inl 3))
      (v (.inl 4)) (v (.inl 5)) β (v' (.inl 0)) (v' (.inl 1)) (v' (.inl 2)) (v' (.inl 3))
      (v' (.inl 4)) (v' (.inl 5)) β := by
    obtain ⟨tA, tB, tC, tD, tE, tF⟩ := transfer_single (Eo := Eo)
    constructor <;> refine Subtype.ext ?_ <;>
      simp only [v, v', tA, tB, tC, tD, tE, tF, faceClass, faceChain, AddSubgroup.coe_add,
        AddSubgroup.coe_sub, srcBefore, tgtBefore, srcAfter, tgtAfter, Sum.map_inl, Sum.elim_inl,
        Matrix.cons_val, flip_inl_zero, flip_inl_one] <;>
      abel
  have key := quantum_hamiltonian_eq hι (form_self hr hr') hX ht hg hl hv
  rw [quantize_partition (srcAfter σ) (tgtAfter ι τ) v' β g _
      (fun i x => extend_after hι (fun e => mono R (v' e)) i x) hL',
    quantize_partition (srcBefore σ) (tgtBefore ι τ) v β g _
      (fun i x => extend_before hι (fun e => mono R (v e)) i x) fun _ _ => rfl] at key
  simp only [hamiltonian, cyc, cyc']
  exact key

end Spider

end MathlibExt.Cluster.SpiderGraph
