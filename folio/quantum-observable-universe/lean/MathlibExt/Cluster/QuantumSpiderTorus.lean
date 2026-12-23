import MathlibExt.Cluster.QuantumSpiderGraph

/-!
# The quantum cluster transformation of a spider move is a map of quantum tori

`QuantumSpiderGraph` compares the Hamiltonians of the graphs `Γ` and `Γ'` before and after a spider
move through the identification `transfer` of their lattices of cycles. Here `Γ'` has its own
ribbon structure and its own conjugate surface.

* `RibbonMove`: the cyclic orders of `Γ'`. The edges `A, B` take the place of `a`, the edges `C, D`
  the place of `f`, `E` the place of `c, e` and `F` the place of `b, d`;
* `form_transfer`: the identification of the lattices preserves the intersection forms;
* `transferCycles_faceClass`: the class of the face changes its sign, (30);
* `isTorus_spider`: the quantum cluster transformation is an algebra map from the quantum torus of
  `Γ'`;
* `spider_casimir`: **Proposition 4.9 for the Casimirs**: a central element of the quantum torus of
  `Γ'` goes to a central element for `Γ`, the one with the same class.

## References

* A. B. Goncharov, R. Kenyon, *Dimers and cluster integrable systems*, Ann. Sci. Éc. Norm.
  Supér. 46 (2013), Lemma 4.1, (30), Lemma 4.5, Proposition 4.9. [goncharov-kenyon2013]
-/

namespace MathlibExt.Cluster.SpiderGraph

open Finset ConjugateSurface QuantumMutation

variable {O B Eo : Type*} [Fintype Eo] [DecidableEq O] [DecidableEq B] {σ : Eo → O}
  {ι : Fin 4 → B} {τ : Eo → B}

/-- The ribbon structures of the two graphs of a spider move, with ranks `r` (white) and `r'`
(black) before and `ρ`, `ρ'` after the move. The ranks at a vertex describe a cyclic order, so the
place where they start may be chosen, and it is chosen here outside the face. The orders at the
inner white vertices are `c, b, a` and `d, e, f` before and `D, F, A` and `B, E, C` after the move.
An edge outside has the same position with respect to the new edges as to the edges whose place they
take. -/
structure RibbonMove (ι : Fin 4 → B) (τ : Eo → B) (r r' ρ ρ' : Fin 6 ⊕ Eo → ℤ) : Prop where
  out_white : ∀ e, ρ (.inr e) = r (.inr e)
  out_black : ∀ e, ρ' (.inr e) = r' (.inr e)
  cb : r (.inl 2) < r (.inl 1)
  ba : r (.inl 1) < r (.inl 0)
  de : r (.inl 3) < r (.inl 4)
  ef : r (.inl 4) < r (.inl 5)
  ec : r' (.inl 4) < r' (.inl 2)
  bd : r' (.inl 1) < r' (.inl 3)
  DF : ρ (.inl 3) < ρ (.inl 5)
  FA : ρ (.inl 5) < ρ (.inl 0)
  BE : ρ (.inl 1) < ρ (.inl 4)
  EC : ρ (.inl 4) < ρ (.inl 2)
  BA : ρ' (.inl 1) < ρ' (.inl 0)
  DC : ρ' (.inl 3) < ρ' (.inl 2)
  A : ∀ e, τ e = ι 0 → (r' (.inr e) - ρ' (.inl 0)).sign = (r' (.inr e) - r' (.inl 0)).sign
  B : ∀ e, τ e = ι 0 → (r' (.inr e) - ρ' (.inl 1)).sign = (r' (.inr e) - r' (.inl 0)).sign
  c : ∀ e, τ e = ι 1 → (r' (.inr e) - r' (.inl 2)).sign = (r' (.inr e) - ρ' (.inl 4)).sign
  e : ∀ e, τ e = ι 1 → (r' (.inr e) - r' (.inl 4)).sign = (r' (.inr e) - ρ' (.inl 4)).sign
  C : ∀ e, τ e = ι 2 → (r' (.inr e) - ρ' (.inl 2)).sign = (r' (.inr e) - r' (.inl 5)).sign
  D : ∀ e, τ e = ι 2 → (r' (.inr e) - ρ' (.inl 3)).sign = (r' (.inr e) - r' (.inl 5)).sign
  b : ∀ e, τ e = ι 3 → (r' (.inr e) - r' (.inl 1)).sign = (r' (.inr e) - ρ' (.inl 5)).sign
  d : ∀ e, τ e = ι 3 → (r' (.inr e) - r' (.inl 3)).sign = (r' (.inr e) - ρ' (.inl 5)).sign

/-- `starPairing` for the edges `Fin 6 ⊕ Eo`: the inner part, the mixed part and the outside part. -/
theorem star_split {V : Type*} [DecidableEq V] (f : Fin 6 ⊕ Eo → V) (r n m : Fin 6 ⊕ Eo → ℤ) :
    starPairing f r n m = (∑ i : Fin 6, ∑ j : Fin 6, if f (.inl i) = f (.inl j) then
        n (.inl i) * m (.inl j) * (r (.inl j) - r (.inl i)).sign else 0)
      + ((∑ e : Eo, ∑ i : Fin 6, if f (.inl i) = f (.inr e) then
          n (.inl i) * m (.inr e) * (r (.inr e) - r (.inl i)).sign else 0)
        - ∑ e : Eo, ∑ i : Fin 6, if f (.inl i) = f (.inr e) then
          m (.inl i) * n (.inr e) * (r (.inr e) - r (.inl i)).sign else 0)
      + ∑ x : Eo, ∑ y : Eo, if f (.inr x) = f (.inr y) then
        n (.inr x) * m (.inr y) * (r (.inr y) - r (.inr x)).sign else 0 := by
  have h : ∀ (x : Eo) (i : Fin 6), (if f (.inr x) = f (.inl i) then
      n (.inr x) * m (.inl i) * (r (.inl i) - r (.inr x)).sign else 0)
      = -(if f (.inl i) = f (.inr x) then
          m (.inl i) * n (.inr x) * (r (.inr x) - r (.inl i)).sign else 0) := fun x i => by
    simp only [eq_comm (a := f (.inr x))]
    split_ifs
    · rw [← neg_sub (r (.inr x)), Int.sign_neg]; ring
    · simp
  simp only [starPairing, Fintype.sum_sum_type, sum_add_distrib, h, sum_neg_distrib]
  rw [sum_comm (s := (univ : Finset (Fin 6))) (t := (univ : Finset Eo))]
  ring

variable {r r' ρ ρ' : Fin 6 ⊕ Eo → ℤ}

/-- **The identification of the lattices preserves the intersection forms.** With the lattices of
the two graphs identified, a spider move is a mutation of seeds. -/
theorem form_transfer [DecidableEq Eo] (hι : Function.Injective ι) (hr : Ranked (srcBefore σ) r)
    (hr' : Ranked (tgtBefore ι τ) r') (hρ : Ranked (srcAfter σ) ρ)
    (hρ' : Ranked (tgtAfter ι τ) ρ') (H : RibbonMove ι τ r r' ρ ρ')
    (z y : cycles (srcAfter σ) (tgtAfter ι τ)) :
    form hr hr' (transferCycles σ ι τ z) (transferCycles σ ι τ y) = form hρ hρ' z y := by
  have key := two_mul_form hr hr' (transferCycles σ ι τ z) (transferCycles σ ι τ y)
  have key' := two_mul_form hρ hρ' z y
  suffices h : starPairing (srcBefore σ) r (transfer z) (transfer y)
      - starPairing (tgtBefore ι τ) r' (transfer z) (transfer y)
      = starPairing (srcAfter σ) ρ z y - starPairing (tgtAfter ι τ) ρ' z y by
    change _ = starPairing (srcBefore σ) r (transfer z) (transfer y)
      - starPairing (tgtBefore ι τ) r' (transfer z) (transfer y) at key
    linarith
  -- the mixed part at the black vertices
  have mix : ∀ (u : Fin 6 ⊕ Eo → ℤ) (e : Eo) (k : ℤ),
      (∑ i : Fin 6, if tgtBefore ι τ (.inl i) = tgtBefore ι τ (.inr e) then
        transfer u (.inl i) * k * (r' (.inr e) - r' (.inl i)).sign else 0)
      = ∑ i : Fin 6, if tgtAfter ι τ (.inl i) = tgtAfter ι τ (.inr e) then
        u (.inl i) * k * (ρ' (.inr e) - ρ' (.inl i)).sign else 0 := by
    intro u e k
    simp only [Fin.sum_univ_six, tgtBefore, tgtAfter, Sum.elim_inl, Sum.elim_inr, Matrix.cons_val,
      transfer, AddEquiv.coe_mk, Equiv.coe_fn_mk, H.out_black]
    by_cases h : ∃ j, ι j = τ e
    · obtain ⟨j, hj⟩ := h
      simp only [← hj, hι.eq_iff]
      fin_cases j
      · simp [H.A e hj.symm, H.B e hj.symm]; ring
      · simp [H.c e hj.symm, H.e e hj.symm]; ring
      · simp [H.C e hj.symm, H.D e hj.symm]; ring
      · simp [H.b e hj.symm, H.d e hj.symm]; ring
    · push_neg at h
      simp [h]
  have z0 := congrFun (mem_cycles.1 z.2).1 (.inl 0)
  have z1 := congrFun (mem_cycles.1 z.2).1 (.inl 1)
  have y0 := congrFun (mem_cycles.1 y.2).1 (.inl 0)
  have y1 := congrFun (mem_cycles.1 y.2).1 (.inl 1)
  simp [weight_apply, Fin.sum_univ_six, srcAfter] at z0 z1 y0 y1
  have pos : ∀ {i j : ℤ}, i < j → (j - i).sign = 1 := fun h =>
    Int.sign_eq_one_of_pos (sub_pos.2 h)
  have neg : ∀ {i j : ℤ}, i < j → (i - j).sign = -1 := fun h =>
    Int.sign_eq_neg_one_of_neg (sub_neg.2 h)
  rw [star_split, star_split, star_split, star_split]
  simp only [mix]
  have o : ∀ (u : Fin 6 ⊕ Eo → ℤ) (e : Eo), transfer u (.inr e) = u (.inr e) := fun _ _ => rfl
  simp only [o, H.out_white, H.out_black]
  have w1 : ∀ (i : Fin 6) (e : Eo), srcBefore σ (.inl i) ≠ srcBefore σ (.inr e) := by
    intro i e h; simp [srcBefore] at h
  have w2 : ∀ (i : Fin 6) (e : Eo), srcAfter σ (.inl i) ≠ srcAfter σ (.inr e) := by
    intro i e h; simp [srcAfter] at h
  simp only [w1, w2, if_false, sum_const_zero, sub_zero, add_zero]
  have i1 : (∑ i : Fin 6, ∑ j : Fin 6, if srcBefore σ (.inl i) = srcBefore σ (.inl j) then
        transfer (z : Fin 6 ⊕ Eo → ℤ) (.inl i) * transfer (y : Fin 6 ⊕ Eo → ℤ) (.inl j)
          * (r (.inl j) - r (.inl i)).sign else 0)
      - (∑ i : Fin 6, ∑ j : Fin 6, if tgtBefore ι τ (.inl i) = tgtBefore ι τ (.inl j) then
        transfer (z : Fin 6 ⊕ Eo → ℤ) (.inl i) * transfer (y : Fin 6 ⊕ Eo → ℤ) (.inl j)
          * (r' (.inl j) - r' (.inl i)).sign else 0)
      = (∑ i : Fin 6, ∑ j : Fin 6, if srcAfter σ (.inl i) = srcAfter σ (.inl j) then
        (z : Fin 6 ⊕ Eo → ℤ) (.inl i) * (y : Fin 6 ⊕ Eo → ℤ) (.inl j)
          * (ρ (.inl j) - ρ (.inl i)).sign else 0)
      - (∑ i : Fin 6, ∑ j : Fin 6, if tgtAfter ι τ (.inl i) = tgtAfter ι τ (.inl j) then
        (z : Fin 6 ⊕ Eo → ℤ) (.inl i) * (y : Fin 6 ⊕ Eo → ℤ) (.inl j)
          * (ρ' (.inl j) - ρ' (.inl i)).sign else 0) := by
    simp only [Fin.sum_univ_six, srcBefore, tgtBefore, srcAfter, tgtAfter, Sum.map_inl,
      Sum.elim_inl, Matrix.cons_val, Sum.inl.injEq, hι.eq_iff]
    simp [transfer, pos H.cb, pos H.ba, pos (H.cb.trans H.ba), pos H.de, pos H.ef,
      pos (H.de.trans H.ef), pos H.ec, pos H.bd, pos H.DF, pos H.FA, pos (H.DF.trans H.FA),
      pos H.BE, pos H.EC, pos (H.BE.trans H.EC), pos H.BA, pos H.DC,
      neg H.cb, neg H.ba, neg (H.cb.trans H.ba), neg H.de, neg H.ef,
      neg (H.de.trans H.ef), neg H.ec, neg H.bd, neg H.DF, neg H.FA, neg (H.DF.trans H.FA),
      neg H.BE, neg H.EC, neg (H.BE.trans H.EC), neg H.BA, neg H.DC]
    have hA : (z : Fin 6 ⊕ Eo → ℤ) (.inl 0) = -(z.1 (.inl 3) + z.1 (.inl 5)) := by linarith
    have hC : (z : Fin 6 ⊕ Eo → ℤ) (.inl 2) = -(z.1 (.inl 1) + z.1 (.inl 4)) := by linarith
    have hA' : (y : Fin 6 ⊕ Eo → ℤ) (.inl 0) = -(y.1 (.inl 3) + y.1 (.inl 5)) := by linarith
    have hC' : (y : Fin 6 ⊕ Eo → ℤ) (.inl 2) = -(y.1 (.inl 1) + y.1 (.inl 4)) := by linarith
    rw [hA, hC, hA', hC']
    ring
  have same : ∀ x x' : Eo, (srcBefore σ (.inr x) = srcBefore σ (.inr x'))
      = (srcAfter σ (.inr x) = srcAfter σ (.inr x')) := fun _ _ => rfl
  have same' : ∀ x x' : Eo, (tgtBefore ι τ (.inr x) = tgtBefore ι τ (.inr x'))
      = (tgtAfter ι τ (.inr x) = tgtAfter ι τ (.inr x')) := fun _ _ => rfl
  simp only [same, same']
  linarith

variable (σ ι τ) in
/-- The class of the new face, with the sides `B, C, A, D`. -/
def newFaceClass [DecidableEq Eo] : cycles (srcAfter σ) (tgtAfter ι τ) :=
  ⟨faceChain (.inl 1) (.inl 2) (.inl 0) (.inl 3), mem_cycles.2 ⟨by
    simp only [faceChain, map_sub, map_add, weight_single]
    simp [srcAfter]; abel, by
    simp only [faceChain, map_sub, map_add, weight_single]
    simp [tgtAfter]⟩⟩

/-- The class of the face changes its sign, (30). -/
theorem transferCycles_faceClass [DecidableEq Eo] :
    transferCycles σ ι τ (newFaceClass σ ι τ) = -faceClass σ ι τ := by
  refine Subtype.ext ?_
  change transfer (faceChain (.inl 1) (.inl 2) (.inl 0) (.inl 3)) = -faceChain _ _ _ _
  obtain ⟨tA, tB, tC, tD, -, -⟩ := transfer_single (Eo := Eo)
  simp only [faceChain, map_sub, map_add, tA, tB, tC, tD]
  abel

variable [DecidableEq Eo] {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- **The quantum cluster transformation of a spider move is an algebra map** from the quantum torus
of the graph after the move. -/
theorem isTorus_spider (hι : Function.Injective ι) (hr : Ranked (srcBefore σ) r)
    (hr' : Ranked (tgtBefore ι τ) r') (hρ : Ranked (srcAfter σ) ρ)
    (hρ' : Ranked (tgtAfter ι τ) ρ') (H : RibbonMove ι τ r r' ρ ρ') {q : Rˣ}
    {X : cycles (srcBefore σ) (tgtBefore ι τ) → A} (hX : IsTorus q (form hr hr') X)
    {t : ℤ → Aˣ} (ht : Factors q (X (faceClass σ ι τ)) t) :
    IsTorus q (form hρ hρ') fun z =>
      mutate (form hr hr') X (faceClass σ ι τ) t (transferCycles σ ι τ z) where
  zero := by rw [map_zero]; exact (hX.mutate (form_self hr hr') ht).zero
  mul z y := by
    rw [(hX.mutate (form_self hr hr') ht).mul, form_transfer hι hr hr' hρ hρ' H, map_add]

/-- **Goncharov–Kenyon, Proposition 4.9, for the Casimirs.** A cycle `z` of the graph after the move
that pairs to zero with all cycles gives a central element. The quantum cluster transformation
sends it to the basis element of the same class, which is central before the move.
Ref: [goncharov-kenyon2013] Proposition 4.9. Cited result: arxiv-1107.5588v2#proposition:4.9 -/
theorem spider_casimir (hι : Function.Injective ι) (hr : Ranked (srcBefore σ) r)
    (hr' : Ranked (tgtBefore ι τ) r') (hρ : Ranked (srcAfter σ) ρ)
    (hρ' : Ranked (tgtAfter ι τ) ρ') (H : RibbonMove ι τ r r' ρ ρ')
    (X : cycles (srcBefore σ) (tgtBefore ι τ) → A) (t : ℤ → Aˣ)
    {z : cycles (srcAfter σ) (tgtAfter ι τ)} (hz : ∀ y, form hρ hρ' y z = 0) :
    (∀ y, form hr hr' y (transferCycles σ ι τ z) = 0) ∧
      mutate (form hr hr') X (faceClass σ ι τ) t (transferCycles σ ι τ z)
        = X (transferCycles σ ι τ z) := by
  have h : ∀ y, form hr hr' y (transferCycles σ ι τ z) = 0 := fun y => by
    obtain ⟨y, rfl⟩ := (transferCycles σ ι τ).surjective y
    rw [form_transfer hι hr hr' hρ hρ' H, hz]
  exact ⟨h, mutate_casimir h⟩

end MathlibExt.Cluster.SpiderGraph
