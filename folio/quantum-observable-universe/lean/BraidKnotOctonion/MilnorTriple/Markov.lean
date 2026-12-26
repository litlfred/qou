import BraidKnotOctonion.MilnorTriple.Components
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.GCDMonoid.Nat

set_option autoImplicit false

/-!
# The triple linking number is unchanged by the Markov moves

* `TransferBy` : a correspondence of the components of two closures that keeps the linking numbers
  and the triple values. `transferBy_conj` and `transferBy_stab` name it for the Markov moves.
* `Transfer` : two braids whose closures have corresponding components, with the same linking
  numbers and the same triple values over every commutative ring.
* `transfer_of_markovEquiv` : Markov equivalent braids are related in this way.
* `exists_tripleNumber` : the value exists in `ZMod Δ`, where Δ is the greatest common divisor of the three
  linking numbers.

-- Ref: [milnor1954] Milnor, "Link groups", Ann. of Math. 59 (1954) 177–195
-/

namespace BraidKnotOctonion.MilnorTriple

open QOU.LinkCarrier Finset

universe u

variable {m : ℕ}

/-- The correspondence `e` of components keeps the linking numbers and the triple values over every
commutative ring. -/
def TransferBy {m n : ℕ} (b : Braid m) (c : Braid n) (e : Comp b ≃ Comp c) : Prop :=
  (∀ I J, I ≠ J → lk c (e I) (e J) = lk b I J) ∧
    ∀ (R : Type u) [CommRing R] (T : Fin 3 → Comp b), Function.Injective T → ∀ r : R,
      IsTriple c (e ∘ T) r ↔ IsTriple b T r

/-- The components of two closures correspond, and carry the same linking numbers and the same
triple values over every commutative ring. -/
def Transfer {m n : ℕ} (b : Braid m) (c : Braid n) : Prop :=
  ∃ e : Comp b ≃ Comp c, TransferBy.{u} b c e

theorem Transfer.refl (b : Braid m) : Transfer.{u} b b :=
  ⟨Equiv.refl _, fun _ _ _ => rfl, fun _ _ _ _ _ => Iff.rfl⟩

theorem Transfer.symm {n : ℕ} {b : Braid m} {c : Braid n} (h : Transfer.{u} b c) :
    Transfer.{u} c b := by
  obtain ⟨e, h1, h2⟩ := h
  refine ⟨e.symm, fun I J hIJ => ?_, fun R _ T hT r => ?_⟩
  · have := h1 (e.symm I) (e.symm J) (fun h => hIJ (e.symm.injective h))
    rw [e.apply_symm_apply, e.apply_symm_apply] at this
    exact this.symm
  · have := h2 R (e.symm ∘ T) (e.symm.injective.comp hT) r
    rw [← this]
    have e1 : e ∘ (e.symm ∘ T) = T := by funext x; simp
    rw [e1]

theorem Transfer.trans {n k : ℕ} {b : Braid m} {c : Braid n} {d : Braid k} (h : Transfer.{u} b c)
    (h' : Transfer.{u} c d) : Transfer.{u} b d := by
  obtain ⟨e, h1, h2⟩ := h
  obtain ⟨f, h3, h4⟩ := h'
  refine ⟨e.trans f, fun I J hIJ => ?_, fun R _ T hT r => ?_⟩
  · rw [Equiv.trans_apply, Equiv.trans_apply, h3 _ _ (fun h => hIJ (e.injective h)), h1 _ _ hIJ]
  · exact (h4 R (e ∘ T) (e.injective.comp hT) r).trans (h2 R T hT r)

/-- One direction is enough, because a value exists exactly when the linking numbers vanish, and
is unique. -/
theorem transfer_of {n : ℕ} {b : Braid m} {c : Braid n} (e : Comp b ≃ Comp c)
    (h1 : ∀ I J, I ≠ J → lk c (e I) (e J) = lk b I J)
    (h2 : ∀ (R : Type u) [CommRing R] (T : Fin 3 → Comp b), Function.Injective T → ∀ r : R,
      IsTriple b T r → IsTriple c (e ∘ T) r) : TransferBy.{u} b c e := by
  refine ⟨h1, fun R _ T hT r => ⟨fun h => ?_, h2 R T hT r⟩⟩
  have hT' : Function.Injective (e ∘ T) := e.injective.comp hT
  obtain ⟨t, ht, -⟩ := id h
  have h3 := (exists_labelling_iff c hT').1 ⟨t, ht⟩
  obtain ⟨t', ht'⟩ := (exists_labelling_iff (R := R) b hT).2 fun d d' hd => by
    rw [← h1 _ _ (fun h => hd (hT h))]; exact h3 d d' hd
  have h4 : IsTriple b T _ := ⟨t', ht', rfl⟩
  rw [IsTriple.unique hT' h (h2 R T hT _ h4)]
  exact h4

/-- The tag of a component after a bijection of the components. -/
theorem tag_equiv {C D : Type*} [DecidableEq C] [DecidableEq D] (e : C ≃ D) (T : Fin 3 → C) (x : C) :
    tag (e ∘ T) (e x) = tag T x := by
  simp [tag, e.injective.eq_iff]

/-- Linking numbers computed from any tuple of names of the components. -/
theorem lk_of_names {n : ℕ} {b : Braid m} {c : Braid n} (e : Comp b ≃ Comp c) (I J : Comp b)
    (s : Fin (n + 1) → Comp b) (hs : ∀ p, e (s p) = comp c p) :
    lk c (e I) (e J) = (lkCocycle I J).total c s := by
  have := Rack.map_total (lkCocycle I J) (lkCocycle (e I) (e J)) e (fun _ _ => rfl)
    (AddMonoidHom.id ℤ) (fun x y => by simp [lkCocycle, e.injective.eq_iff]) c s
  rw [AddMonoidHom.id_apply, show e ∘ s = comp c from funext hs] at this
  exact this.symm

/-! ### Conjugation -/

/-- The components of a conjugate. -/
def conjComp (g b : Braid m) : Comp b ≃ Comp (g * b * g⁻¹) :=
  Quotient.congr (perm m g) fun p q => by
    change (perm m b).SameCycle p q ↔ (perm m (g * b * g⁻¹)).SameCycle (perm m g p) (perm m g q)
    rw [map_mul, map_mul, map_inv, Equiv.Perm.sameCycle_conj]
    simp only [Equiv.Perm.inv_def, Equiv.symm_apply_apply]

theorem conjComp_comp (g b : Braid m) (p : Fin (m + 1)) :
    conjComp g b (comp b p) = comp (g * b * g⁻¹) (perm m g p) := rfl

theorem transferBy_conj (g b : Braid m) : TransferBy.{u} b (g * b * g⁻¹) (conjComp g b) := by
  refine transfer_of (conjComp g b) (fun I J _ => ?_) fun R _ T hT r => ?_
  · have hc : ∀ p, conjComp g b ((Rack.trivialRack (Comp b)).braidCol g (comp b) p) =
        comp (g * b * g⁻¹) p := by
      intro q
      obtain ⟨p, rfl⟩ := (perm m g).surjective q
      rw [show (Rack.trivialRack (Comp b)).braidCol g (comp b) (perm m g p) = comp b p from
        label_col (Q := Rack.trivialRack (Comp b)) id (fun _ _ => rfl) g (comp b) p, conjComp_comp]
    rw [lk_of_names (conjComp g b) I J _ hc, ← (lkCocycle I J).col_eq, Rack.Cocycle.total_conj]
    · rfl
    · rw [(lkCocycle I J).col_eq]
      funext q
      obtain ⟨p, rfl⟩ := (perm m b).surjective q
      rw [show (Rack.trivialRack (Comp b)).braidCol b (comp b) (perm m b p) = comp b p from
        label_col (Q := Rack.trivialRack (Comp b)) id (fun _ _ => rfl) b (comp b) p, comp_perm]
  · rintro ⟨t, ht, rfl⟩
    have h0 : ∀ p, (labRack R).braidCol g t (perm m g p) = ((t p).1,
        ((labRack R).braidCol g t (perm m g p)).2) := fun p =>
      Prod.ext (label_col (Q := labRack R) (fun x : Lab R => x.1) (fun _ _ => rfl) g t p) rfl
    refine ⟨(labRack R).braidCol g t, ⟨fun q => ?_, fun q hq => ?_, ?_⟩, ?_⟩
    · obtain ⟨p, rfl⟩ := (perm m g).surjective q
      rw [h0, ht.tag p, strandTag, strandTag, ← conjComp_comp, tag_equiv]
    · obtain ⟨p, rfl⟩ := (perm m g).surjective q
      rw [h0] at hq
      funext d
      rw [braidCol_snd_eq g d t p (Or.inl hq), ht.zero p hq]
    · rw [← Rack.Cocycle.col_eq (lkLab R 0 1), ← Rack.Cocycle.col_eq (lkLab R 0 1)]
      refine Rack.Cocycle.col_conj _ g b ?_
      rw [Rack.Cocycle.col_eq]; exact ht.closed
    · rw [← Rack.Cocycle.col_eq (tripleCocycle (R := R) (i := 0) (j := 1) (k := 2)
        (by decide) (by decide) (by decide)), Rack.Cocycle.total_conj]
      rw [Rack.Cocycle.col_eq]; exact ht.closed

theorem transfer_conj (g b : Braid m) : Transfer.{u} b (g * b * g⁻¹) := ⟨_, transferBy_conj g b⟩

/-! ### Stabilisation -/

section Stab

variable {X A : Type*} [AddCommGroup A] {Q : Rack X} (w : Q.Cocycle A)

/-- A tuple with one more entry on the right. -/
def snoc (t : Fin (m + 1) → X) (z : X) : Fin (m + 2) → X := fun p =>
  if h : p.val < m + 1 then t ⟨p.val, h⟩ else z

@[simp] theorem snoc_castSucc (t : Fin (m + 1) → X) (z : X) (p : Fin (m + 1)) :
    snoc t z p.castSucc = t p := by
  simp [snoc]; try (intro h; exfalso; have := p.isLt; omega)

@[simp] theorem snoc_last (t : Fin (m + 1) → X) (z : X) : snoc t z (Fin.last (m + 1)) = z := by
  simp [snoc]

theorem crossFun_snoc (i : Fin m) (t : Fin (m + 1) → X) (z : X) :
    Rack.crossFun Q i.castSucc (snoc t z) = snoc (Rack.crossFun Q i t) z := by
  have e1 : i.castSucc.succ = i.succ.castSucc := rfl
  funext p
  refine Fin.lastCases ?_ (fun p => ?_) p
  · rw [snoc_last, Rack.crossFun_other, snoc_last]
    · simp only [ne_eq, Fin.ext_iff, Fin.val_last, Fin.coe_castSucc]; omega
    · simp only [ne_eq, Fin.ext_iff, Fin.val_last, Fin.coe_castSucc, Fin.val_succ]; omega
  · rw [snoc_castSucc]
    simp only [Rack.crossFun, e1, snoc_castSucc, Fin.castSucc_inj]

theorem act_stab (b : Braid m) (z : X) (t : Fin (m + 1) → X) (a : A) :
    w.act (m + 1) (stab m b) (snoc t z, a) = (snoc (w.col b t) z, a + w.total b t) := by
  have := Rack.intertwine (w.act m) ((w.act (m + 1)).comp (stab m))
    (fun s : (Fin (m + 1) → X) × A => (snoc s.1 z, s.2)) (fun i s => by
      rw [MonoidHom.comp_apply, stab_σ, w.act_σ, w.act_σ, w.gen_apply, w.gen_apply]
      refine Prod.ext (crossFun_snoc i s.1 z).symm ?_
      simp only [snoc_castSucc]
      rw [show (i.castSucc.succ : Fin (m + 2)) = i.succ.castSucc from rfl, snoc_castSucc]) b (t, a)
  rw [MonoidHom.comp_apply, w.act_eq b] at this
  exact this.symm

theorem col_stab (b : Braid m) (z : X) (t : Fin (m + 1) → X) :
    w.col (stab m b) (snoc t z) = snoc (w.col b t) z := by rw [Rack.Cocycle.col, act_stab]

theorem total_stab (b : Braid m) (z : X) (t : Fin (m + 1) → X) :
    w.total (stab m b) (snoc t z) = w.total b t := by rw [Rack.Cocycle.total, act_stab, zero_add]

/-- The two last strands of the doubled tuple agree, so the last crossing does nothing. -/
theorem col_last (t : Fin (m + 1) → X) (h : Q.op (t (Fin.last m)) (t (Fin.last m)) = t (Fin.last m)) :
    w.col (σlast m) (snoc t (t (Fin.last m))) = snoc t (t (Fin.last m)) := by
  rw [σlast, w.col_σ]
  funext p
  by_cases a : p = (Fin.last m).castSucc
  · subst a
    rw [Rack.crossFun_castSucc, snoc_castSucc, Fin.succ_last, snoc_last]
  by_cases a' : p = (Fin.last m).succ
  · subst a'
    rw [Rack.crossFun_succ, snoc_castSucc, Fin.succ_last, snoc_last, h]
  rw [Rack.crossFun_other _ _ a a']

theorem total_last (t : Fin (m + 1) → X) :
    w.total (σlast m) (snoc t (t (Fin.last m))) = w.wt (t (Fin.last m)) (t (Fin.last m)) := by
  rw [σlast, w.total_σ, snoc_castSucc, Fin.succ_last, snoc_last]

theorem col_total_stab (b : Braid m) (t : Fin (m + 1) → X)
    (h : Q.op (t (Fin.last m)) (t (Fin.last m)) = t (Fin.last m))
    (h' : w.wt (t (Fin.last m)) (t (Fin.last m)) = 0) (ht : w.col b t = t)
    {l : Braid (m + 1)} (hl : l = σlast m ∨ l = (σlast m)⁻¹) :
    w.col (stab m b * l) (snoc t (t (Fin.last m))) = snoc t (t (Fin.last m)) ∧
      w.total (stab m b * l) (snoc t (t (Fin.last m))) = w.total b t := by
  have k1 : w.col l (snoc t (t (Fin.last m))) = snoc t (t (Fin.last m)) := by
    rcases hl with rfl | rfl
    · exact col_last w t h
    · conv_lhs => rw [← col_last w t h]
      exact w.col_inv_col _ _
  have k2 : w.total l (snoc t (t (Fin.last m))) = 0 := by
    rcases hl with rfl | rfl
    · rw [total_last, h']
    · rw [w.total_inv, k1, total_last, h', neg_zero]
  rw [w.col_mul, w.total_mul, k1, k2, col_stab, total_stab, ht, zero_add]
  exact ⟨rfl, rfl⟩

end Stab

theorem perm_stab_castSucc (b : Braid m) (p : Fin (m + 1)) :
    perm (m + 1) (stab m b) p.castSucc = (perm m b p).castSucc := by
  have := Rack.intertwine (perm m) ((perm (m + 1)).comp (stab m)) Fin.castSucc (fun i q => by
    rw [MonoidHom.comp_apply, stab_σ, perm_σ, perm_σ,
      show (i.castSucc.succ : Fin (m + 2)) = i.succ.castSucc from rfl]
    by_cases a : q = i.castSucc
    · subst a; rw [Equiv.swap_apply_left, Equiv.swap_apply_left]
    by_cases a' : q = i.succ
    · subst a'; rw [Equiv.swap_apply_right, Equiv.swap_apply_right]
    rw [Equiv.swap_apply_of_ne_of_ne a a', Equiv.swap_apply_of_ne_of_ne]
    · exact fun h => a (Fin.castSucc_injective _ h)
    · exact fun h => a' (Fin.castSucc_injective _ h)) b p
  exact this.symm

theorem perm_last {l : Braid (m + 1)} (hl : l = σlast m ∨ l = (σlast m)⁻¹) :
    perm (m + 1) l = Equiv.swap (Fin.last m).castSucc (Fin.last (m + 1)) := by
  rcases hl with rfl | rfl
  · rw [σlast, perm_σ, Fin.succ_last]
  · rw [map_inv, σlast, perm_σ, Fin.succ_last, Equiv.swap_inv]

theorem perm_stab_last (b : Braid m) :
    perm (m + 1) (stab m b) (Fin.last (m + 1)) = Fin.last (m + 1) := by
  rcases Fin.eq_castSucc_or_eq_last (perm (m + 1) (stab m b) (Fin.last (m + 1))) with ⟨q, hq⟩ | h
  · obtain ⟨p, rfl⟩ := (perm m b).surjective q
    rw [← perm_stab_castSucc] at hq
    have := (perm (m + 1) (stab m b)).injective hq
    exact absurd this.symm (Fin.castSucc_lt_last p).ne
  · exact h

section StabComp

variable (b : Braid m) {l : Braid (m + 1)} (hl : l = σlast m ∨ l = (σlast m)⁻¹)
include hl

theorem perm_stab_of_ne {p : Fin (m + 1)} (hp : p ≠ Fin.last m) :
    perm (m + 1) (stab m b * l) p.castSucc = (perm m b p).castSucc := by
  rw [map_mul, Equiv.Perm.mul_apply, perm_last hl, Equiv.swap_apply_of_ne_of_ne, perm_stab_castSucc]
  · simpa using hp
  · exact (Fin.castSucc_lt_last p).ne

theorem perm_stab_top :
    perm (m + 1) (stab m b * l) (Fin.last m).castSucc = Fin.last (m + 1) := by
  rw [map_mul, Equiv.Perm.mul_apply, perm_last hl, Equiv.swap_apply_left, perm_stab_last]

theorem perm_stab_new :
    perm (m + 1) (stab m b * l) (Fin.last (m + 1)) = (perm m b (Fin.last m)).castSucc := by
  rw [map_mul, Equiv.Perm.mul_apply, perm_last hl, Equiv.swap_apply_right, perm_stab_castSucc]

theorem comp_new : comp (stab m b * l) (Fin.last (m + 1)) = comp (stab m b * l) (Fin.last m).castSucc := by
  rw [← perm_stab_top b hl, comp_perm]

theorem comp_old_step (p : Fin (m + 1)) :
    comp (stab m b * l) (perm m b p).castSucc = comp (stab m b * l) p.castSucc := by
  by_cases hp : p = Fin.last m
  · subst hp
    rw [← perm_stab_new b hl, comp_perm, comp_new b hl]
  · rw [← perm_stab_of_ne b hl hp, comp_perm]

theorem names_step (p : Fin (m + 2)) :
    snoc (comp b) (comp b (Fin.last m)) (perm (m + 1) (stab m b * l) p) =
      snoc (comp b) (comp b (Fin.last m)) p := by
  refine Fin.lastCases ?_ (fun p => ?_) p
  · rw [perm_stab_new b hl, snoc_castSucc, snoc_last, comp_perm]
  · by_cases hp : p = Fin.last m
    · subst hp; rw [perm_stab_top b hl, snoc_last, snoc_castSucc]
    · rw [perm_stab_of_ne b hl hp, snoc_castSucc, snoc_castSucc, comp_perm]

/-- The components of a stabilisation. -/
def stabComp : Comp b ≃ Comp (stab m b * l) where
  toFun := Quotient.lift (fun p => comp (stab m b * l) p.castSucc)
    fun _ _ h => eq_of_sameCycle (f := fun p : Fin (m + 1) => comp (stab m b * l) p.castSucc)
      (comp_old_step b hl) h
  invFun := Quotient.lift (snoc (comp b) (comp b (Fin.last m)))
    fun _ _ h => eq_of_sameCycle (names_step b hl) h
  left_inv x := by
    induction x using Quotient.inductionOn with
    | h p => exact snoc_castSucc (comp b) _ p
  right_inv x := by
    induction x using Quotient.inductionOn with
    | h p =>
      refine Fin.lastCases ?_ (fun p => ?_) p
      · change Quotient.lift _ _ (snoc (comp b) (comp b (Fin.last m)) (Fin.last (m + 1))) = _
        rw [snoc_last]; exact (comp_new b hl).symm
      · change Quotient.lift _ _ (snoc (comp b) (comp b (Fin.last m)) p.castSucc) = _
        rw [snoc_castSucc]; rfl

theorem stabComp_comp (p : Fin (m + 1)) :
    stabComp b hl (comp b p) = comp (stab m b * l) p.castSucc := rfl

theorem stabComp_names (p : Fin (m + 2)) :
    stabComp b hl (snoc (comp b) (comp b (Fin.last m)) p) = comp (stab m b * l) p := by
  refine Fin.lastCases ?_ (fun p => ?_) p
  · rw [snoc_last, stabComp_comp, comp_new b hl]
  · rw [snoc_castSucc, stabComp_comp]

theorem transferBy_stab : TransferBy.{u} b (stab m b * l) (stabComp b hl) := by
  refine transfer_of (stabComp b hl) (fun I J hIJ => ?_) fun R _ T hT r => ?_
  · rw [lk_of_names (stabComp b hl) I J _ (stabComp_names b hl)]
    refine (col_total_stab (lkCocycle I J) b (comp b) rfl ?_ ?_ hl).2
    · simp only [lkCocycle]
      exact if_neg fun h => hIJ (h.1.symm.trans h.2)
    · rw [(lkCocycle I J).col_eq]
      funext q
      obtain ⟨p, rfl⟩ := (perm m b).surjective q
      rw [show (Rack.trivialRack (Comp b)).braidCol b (comp b) (perm m b p) = comp b p from
        label_col (Q := Rack.trivialRack (Comp b)) id (fun _ _ => rfl) b (comp b) p, comp_perm]
  · rintro ⟨t, ht, rfl⟩
    have h1 : ∀ x : Lab R, (labRack R).op x x = x := fun x => by
      refine Prod.ext rfl (funext fun d => ?_)
      rw [labRack_snd, bump, ind]
      by_cases h : x.1 = some d <;> simp [h]
    have h2 : ∀ x : Lab R, tripleWt 0 1 2 x x = 0 := fun x => by
      unfold tripleWt
      rw [if_neg, if_neg, add_zero]
      · rintro ⟨a, a'⟩; rw [a] at a'; exact absurd a' (by decide)
      · rintro ⟨a, a'⟩; rw [a] at a'; exact absurd a' (by decide)
    obtain ⟨h3, h4⟩ := col_total_stab (tripleCocycle (R := R) (i := 0) (j := 1) (k := 2)
      (by decide) (by decide) (by decide)) b t (h1 _) (h2 _)
      (by rw [Rack.Cocycle.col_eq]; exact ht.closed) hl
    have h5 : ∀ p : Fin (m + 2), ∃ q, snoc t (t (Fin.last m)) p = t q ∧
        comp (stab m b * l) p = stabComp b hl (comp b q) := by
      intro p
      refine Fin.lastCases ⟨Fin.last m, snoc_last _ _, ?_⟩ (fun p => ⟨p, snoc_castSucc _ _ _, rfl⟩) p
      rw [comp_new b hl]; rfl
    refine ⟨_, ⟨fun p => ?_, fun p hp => ?_, ?_⟩, h4⟩
    · obtain ⟨q, e1, e2⟩ := h5 p
      rw [e1, ht.tag q, strandTag, strandTag, e2, tag_equiv]
    · obtain ⟨q, e1, -⟩ := h5 p
      rw [e1] at hp ⊢; exact ht.zero q hp
    · rwa [Rack.Cocycle.col_eq] at h3

theorem transfer_stab : Transfer.{u} b (stab m b * l) := ⟨_, transferBy_stab b hl⟩

end StabComp

/-- **Markov equivalent braids have corresponding components, with the same linking numbers and
the same triple values over every commutative ring.** -/
theorem transfer_of_markovEquiv {x y : AnyBraid} (h : MarkovEquiv x y) : Transfer.{u} x.2 y.2 := by
  induction h with
  | rel x y h =>
    cases h with
    | conj m g b => exact (transfer_conj g b).symm
    | stabPos m b => exact (transfer_stab b (Or.inl rfl)).symm
    | stabNeg m b => exact (transfer_stab b (Or.inr rfl)).symm
  | refl x => exact Transfer.refl _
  | symm x y _ ih => exact ih.symm
  | trans x y z _ _ ih1 ih2 => exact ih1.trans ih2

/-! ### The value modulo the greatest common divisor -/

/-- The greatest common divisor of the three linking numbers. -/
def linkGcd (b : Braid m) (T : Fin 3 → Comp b) : ℕ :=
  Int.gcd (lk b (T 0) (T 1)) (Int.gcd (lk b (T 0) (T 2)) (lk b (T 1) (T 2)))

theorem linkGcd_cast_eq_zero_iff (b : Braid m) {T : Fin 3 → Comp b} (hT : Function.Injective T)
    (R : Type*) [CommRing R] :
    ((linkGcd b T : ℕ) : R) = 0 ↔ ∀ d e, d ≠ e → (lk b (T d) (T e) : R) = 0 := by
  have d1 : (linkGcd b T : ℤ) ∣ lk b (T 0) (T 1) := Int.gcd_dvd_left _ _
  have d0 : (linkGcd b T : ℤ) ∣ (Int.gcd (lk b (T 0) (T 2)) (lk b (T 1) (T 2)) : ℤ) :=
    Int.gcd_dvd_right _ _
  have d2 : (linkGcd b T : ℤ) ∣ lk b (T 0) (T 2) := d0.trans (Int.gcd_dvd_left _ _)
  have d3 : (linkGcd b T : ℤ) ∣ lk b (T 1) (T 2) := d0.trans (Int.gcd_dvd_right _ _)
  constructor
  · intro h
    have k : ∀ z : ℤ, (linkGcd b T : ℤ) ∣ z → (z : R) = 0 := by
      rintro z ⟨c, rfl⟩
      rw [Int.cast_mul, Int.cast_natCast, h, zero_mul]
    have s1 := lk_symm b hT (d := 0) (e := 1) (by decide)
    have s2 := lk_symm b hT (d := 0) (e := 2) (by decide)
    have s3 := lk_symm b hT (d := 1) (e := 2) (by decide)
    intro d e hde
    fin_cases d <;> fin_cases e <;> first
      | exact absurd rfl hde
      | exact k _ d1
      | exact k _ d2
      | exact k _ d3
      | exact k _ (s1 ▸ d1)
      | exact k _ (s2 ▸ d2)
      | exact k _ (s3 ▸ d3)
  · intro h
    have e1 : ((linkGcd b T : ℕ) : ℤ) = _ := Int.gcd_eq_gcd_ab (lk b (T 0) (T 1)) _
    have e2 := Int.gcd_eq_gcd_ab (lk b (T 0) (T 2)) (lk b (T 1) (T 2))
    have : ((linkGcd b T : ℤ) : R) = 0 := by
      rw [e1, e2]
      push_cast
      rw [h 0 1 (by decide), h 0 2 (by decide), h 1 2 (by decide)]
      ring
    exact_mod_cast this

/-- A ring homomorphism carries triple values to triple values. -/
theorem IsTriple.map {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) {b : Braid m}
    {T : Fin 3 → Comp b} {r : R} (h : IsTriple b T r) : IsTriple b T (φ r) := by
  obtain ⟨t, ht, rfl⟩ := h
  let f : Lab R → Lab S := fun x => (x.1, fun d => φ (x.2 d))
  have hf : ∀ x y, f ((labRack R).op y x) = (labRack S).op (f y) (f x) := fun x y => by
    refine Prod.ext rfl (funext fun d => ?_)
    simp only [f, labRack_snd, map_add, bump, ind]
    split_ifs <;> simp
  refine ⟨f ∘ t, ⟨ht.tag, fun p hp => ?_, ?_⟩, ?_⟩
  · funext d
    have := ht.zero p hp
    simp [f, this]
  · rw [← Rack.map_col f hf, ht.closed]
  · refine (Rack.map_total _ _ f hf φ.toAddMonoidHom (fun x y => ?_) b t).symm
    simp only [tripleCocycle, tripleWt, f, RingHom.toAddMonoidHom_eq_coe, AddMonoidHom.coe_coe]
    split_ifs <;> simp

/-- **The triple linking number** of three components exists as an integer modulo the greatest
common divisor of their linking numbers; it is unique by `IsTriple.unique`. -/
theorem exists_tripleNumber (b : Braid m) {T : Fin 3 → Comp b} (hT : Function.Injective T) :
    ∃ μ : ZMod (linkGcd b T), IsTriple b T μ := by
  obtain ⟨t, ht⟩ := (exists_labelling_iff (R := ZMod (linkGcd b T)) b hT).2
    ((linkGcd_cast_eq_zero_iff b hT _).1 (ZMod.natCast_self _))
  exact ⟨_, t, ht, rfl⟩

/-- **The greatest common divisor is the exact indeterminacy.** A commutative ring carries a triple
value of the three components exactly when it receives a homomorphism from the integers modulo
the greatest common divisor of the linking numbers. -/
theorem exists_triple_iff (b : Braid m) {T : Fin 3 → Comp b} (hT : Function.Injective T)
    (R : Type*) [CommRing R] :
    (∃ r : R, IsTriple b T r) ↔ Nonempty (ZMod (linkGcd b T) →+* R) := by
  constructor
  · rintro ⟨r, t, ht, -⟩
    have h := (linkGcd_cast_eq_zero_iff b hT R).2 ((exists_labelling_iff b hT).1 ⟨t, ht⟩)
    haveI := ringChar.charP R
    exact ⟨ZMod.castHom ((ringChar.spec R _).1 h) R⟩
  · rintro ⟨φ⟩
    obtain ⟨μ, hμ⟩ := exists_tripleNumber b hT
    exact ⟨_, hμ.map φ⟩

/-- The triple values over `R` are the images of the triple linking number. -/
theorem isTriple_iff (b : Braid m) {T : Fin 3 → Comp b} (hT : Function.Injective T)
    {μ : ZMod (linkGcd b T)} (hμ : IsTriple b T μ)
    {R : Type*} [CommRing R] (φ : ZMod (linkGcd b T) →+* R) (r : R) :
    IsTriple b T r ↔ r = φ μ :=
  ⟨fun h => h.unique hT (hμ.map φ), fun h => h ▸ hμ.map φ⟩

end BraidKnotOctonion.MilnorTriple
