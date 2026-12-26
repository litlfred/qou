import BraidKnotOctonion.MilnorTriple.Borromean
import Mathlib.GroupTheory.Perm.Fin

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Closed braids with labelled components, and the symmetry of the Borromean rings

A labelled closed braid is a braid with a label on every component of its closure. The Markov moves
(conjugation and stabilisation) carry the components along, so they act on labelled closed braids;
`LabelledEquiv` is the equivalence relation that they generate.

* `LabelledEquiv.exists_transfer`: equivalent labelled closed braids have corresponding components
  with the same labels, the same linking numbers and the same triple linking numbers.
* `borromean_relabel_iff`: for the Borromean rings `(σ₀ σ₁⁻¹)³` with labels `ℓ` on the three
  components, permuting the labels by `s` gives an equivalent labelled closed braid **exactly when
  `s` is even or two of the labels are equal**.
* `borromean_relabel_of_not_injective`: so with a repeated label all placements of the labels are
  equivalent, and every invariant of labelled closed braids is the same for all of them.
* `borromean_relabel_reverse`: an odd permutation of the labels gives the closure of the reversed
  braid, which is the same link with the direction of every component reversed. So all
  permutations of the components occur once directions are forgotten.

The three-cycles come from conjugation by `σ₀ σ₁⁻¹`, which commutes with its own cube, and the odd
permutations with reversal from conjugation by `σ₀`. An odd permutation is impossible with the
directions kept because it changes the sign of the triple linking number, which is `1` or `-1`.

-- Ref: [milnor1954] Milnor, "Link groups", Ann. of Math. 59 (1954) 177–195
-/

namespace BraidKnotOctonion.MilnorTriple

open QOU.LinkCarrier

variable {m : ℕ} {Λ : Type*}

/-- A braid on any number of strands, with a label on every component of its closure. -/
abbrev LabelledBraid (Λ : Type*) := Σ x : AnyBraid, Comp x.2 → Λ

/-- The Markov moves on labelled closed braids. Labels travel with the components. -/
inductive LabelledStep : LabelledBraid Λ → LabelledBraid Λ → Prop
  | conj {m : ℕ} (g b : Braid m) (f : Comp (g * b * g⁻¹) → Λ) :
      LabelledStep ⟨⟨m, b⟩, f ∘ conjComp g b⟩ ⟨⟨m, g * b * g⁻¹⟩, f⟩
  | stab {m : ℕ} (b : Braid m) {l : Braid (m + 1)} (hl : l = σlast m ∨ l = (σlast m)⁻¹)
      (f : Comp (stab m b * l) → Λ) :
      LabelledStep ⟨⟨m, b⟩, f ∘ stabComp b hl⟩ ⟨⟨m + 1, stab m b * l⟩, f⟩

/-- Equivalence of labelled closed braids. -/
def LabelledEquiv : LabelledBraid Λ → LabelledBraid Λ → Prop := Relation.EqvGen LabelledStep

/-- **What equivalent labelled closed braids share**: a correspondence of the components that keeps
the labels, the linking numbers and the triple linking numbers. -/
theorem LabelledEquiv.exists_transfer {x y : LabelledBraid Λ} (h : LabelledEquiv x y) :
    ∃ e : Comp x.1.2 ≃ Comp y.1.2, x.2 = y.2 ∘ e ∧ TransferBy.{0} x.1.2 y.1.2 e := by
  induction h with
  | rel x y h =>
    cases h with
    | conj g b f => exact ⟨conjComp g b, rfl, transferBy_conj g b⟩
    | stab b hl f => exact ⟨stabComp b hl, rfl, transferBy_stab b hl⟩
  | refl x => exact ⟨Equiv.refl _, rfl, fun _ _ _ => rfl, fun _ _ _ _ _ => Iff.rfl⟩
  | symm x y _ ih =>
    obtain ⟨e, h1, h2, h3⟩ := ih
    refine ⟨e.symm, ?_, fun I J hIJ => ?_, fun R _ T hT r => ?_⟩
    · rw [h1]; funext I; simp
    · have := h2 (e.symm I) (e.symm J) fun h => hIJ (e.symm.injective h)
      rw [e.apply_symm_apply, e.apply_symm_apply] at this
      exact this.symm
    · have := h3 R (e.symm ∘ T) (e.symm.injective.comp hT) r
      rw [show e ∘ e.symm ∘ T = T from funext fun p => e.apply_symm_apply _] at this
      exact this.symm
  | trans x y z _ _ ih1 ih2 =>
    obtain ⟨e, h1, h2, h3⟩ := ih1
    obtain ⟨f, k1, k2, k3⟩ := ih2
    refine ⟨e.trans f, by rw [h1, k1]; rfl, fun I J hIJ => ?_, fun R _ T hT r => ?_⟩
    · rw [Equiv.trans_apply, Equiv.trans_apply, k2 _ _ fun h => hIJ (e.injective h), h2 _ _ hIJ]
    · exact (k3 R (e ∘ T) (e.injective.comp hT) r).trans (h3 R T hT r)

/-- An invariant of labelled closed braids takes the same value on equivalent ones. -/
theorem LabelledEquiv.eq_of_invariant {X : Type*} (F : LabelledBraid Λ → X)
    (hF : ∀ x y, LabelledStep x y → F x = F y) {x y : LabelledBraid Λ} (h : LabelledEquiv x y) :
    F x = F y := by
  induction h with
  | rel x y h => exact hF x y h
  | refl x => rfl
  | symm x y _ ih => exact ih.symm
  | trans x y z _ _ ih1 ih2 => exact ih1.trans ih2

/-- Labels on the strands that are constant along the closure give labels on the components. -/
def strandLabel (b : Braid m) (f : Fin (m + 1) → Λ) (h : ∀ p, f (perm m b p) = f p) : Comp b → Λ :=
  Quotient.lift f fun _ _ h' => eq_of_sameCycle h h'

@[simp] theorem strandLabel_comp (b : Braid m) (f : Fin (m + 1) → Λ)
    (h : ∀ p, f (perm m b p) = f p) (p : Fin (m + 1)) : strandLabel b f h (comp b p) = f p := rfl

/-- Conjugation by `g` carries the label of strand `p` to strand `perm g p`. -/
theorem labelledEquiv_conj (g : Braid m) {b c : Braid m} (hc : g * b * g⁻¹ = c)
    (f f' : Fin (m + 1) → Λ) (h : ∀ p, f (perm m b p) = f p) (h' : ∀ p, f' (perm m c p) = f' p)
    (hf : ∀ p, f' (perm m g p) = f p) :
    LabelledEquiv ⟨⟨m, b⟩, strandLabel b f h⟩ ⟨⟨m, c⟩, strandLabel c f' h'⟩ := by
  subst hc
  have e : strandLabel b f h = strandLabel (g * b * g⁻¹) f' h' ∘ conjComp g b := by
    funext I
    induction I using Quotient.inductionOn with
    | h p => exact (hf p).symm
  rw [e]
  exact .rel _ _ (.conj g b _)

/-! ### The Borromean rings -/

/-- The Borromean rings with the label `ℓ p` on the component of strand `p`. -/
def borromeanLabelled (ℓ : Fin 3 → Λ) : LabelledBraid Λ :=
  ⟨⟨2, borromean⟩, strandLabel borromean ℓ fun p => by rw [perm_borromean]; rfl⟩

/-- An even permutation of the labels is a rotation of the closed braid. -/
theorem borromean_relabel_of_even (ℓ : Fin 3 → Λ) {s : Equiv.Perm (Fin 3)}
    (hs : Equiv.Perm.sign s = 1) :
    LabelledEquiv (borromeanLabelled (ℓ ∘ s)) (borromeanLabelled ℓ) := by
  have hc : ∃ k : ℕ, perm 2 ((σ 0 * (σ 1)⁻¹) ^ k) = s := by
    have h : ∀ s : Equiv.Perm (Fin 3), Equiv.Perm.sign s = 1 →
        ∃ k : Fin 3, (Equiv.swap 0 1 * Equiv.swap 1 2 : Equiv.Perm (Fin 3)) ^ (k : ℕ) = s := by
      decide
    obtain ⟨k, hk⟩ := h s hs
    refine ⟨k, ?_⟩
    rw [← hk, map_pow, map_mul, map_inv, perm_σ, perm_σ, Equiv.swap_inv]
    rfl
  obtain ⟨k, hk⟩ := hc
  refine labelledEquiv_conj ((σ 0 * (σ 1)⁻¹) ^ k) ?_ _ _ _ _ fun p => by rw [hk]; rfl
  rw [borromean, ← pow_add, add_comm, pow_add, mul_inv_cancel_right]

/-- **With a repeated label all placements of the labels are equivalent.** -/
theorem borromean_relabel_of_not_injective {ℓ : Fin 3 → Λ} (hℓ : ¬ Function.Injective ℓ)
    (s : Equiv.Perm (Fin 3)) :
    LabelledEquiv (borromeanLabelled (ℓ ∘ s)) (borromeanLabelled ℓ) := by
  rcases Int.units_eq_one_or (Equiv.Perm.sign s) with hs | hs
  · exact borromean_relabel_of_even ℓ hs
  · obtain ⟨i, j, hij, hne⟩ : ∃ i j, ℓ i = ℓ j ∧ i ≠ j := by
      simpa [Function.Injective] using hℓ
    have hw : ℓ ∘ Equiv.swap i j = ℓ := by
      funext p
      rw [Function.comp_apply, Equiv.swap_apply_def]
      split_ifs with h1 h2
      · rw [h1, hij]
      · rw [h2, hij]
      · rfl
    have := borromean_relabel_of_even ℓ (s := Equiv.swap i j * s) (by
      rw [map_mul, Equiv.Perm.sign_swap hne, hs]; rfl)
    rwa [Equiv.Perm.coe_mul, ← Function.comp_assoc, hw] at this

/-- **The symmetry of the Borromean rings.** A permutation `s` of the labels of the three
components gives an equivalent labelled closed braid exactly when `s` is even or two of the labels
are equal. -/
theorem borromean_relabel_iff (ℓ : Fin 3 → Λ) (s : Equiv.Perm (Fin 3)) :
    LabelledEquiv (borromeanLabelled (ℓ ∘ s)) (borromeanLabelled ℓ) ↔
      Equiv.Perm.sign s = 1 ∨ ¬ Function.Injective ℓ := by
  constructor
  · intro h
    by_cases hℓ : Function.Injective ℓ
    swap
    · exact Or.inr hℓ
    left
    obtain ⟨e, h1, -, h3⟩ := h.exists_transfer
    have he : e ∘ borromeanComp = borromeanComp ∘ s := by
      funext p
      obtain ⟨q, hq⟩ := Quotient.exists_rep (e (borromeanComp p))
      have h4 : ℓ (s p) = ℓ q := by
        have := congrFun h1 (borromeanComp p)
        rw [Function.comp_apply, ← hq] at this
        exact this
      rw [Function.comp_apply, Function.comp_apply, ← hq, hℓ h4]
      rfl
    obtain ⟨-, r, hr, ht⟩ := borromean_triple ℤ
    have h5 := (h3 ℤ borromeanComp borromeanComp_injective r).2 ht
    have h6 : IsTriple borromean (borromeanComp ∘ s) r := he ▸ h5
    have h7 := h6.unique (borromeanComp_injective.comp s.injective)
      (ht.perm borromeanComp_injective s)
    rcases Int.units_eq_one_or (Equiv.Perm.sign s) with hs | hs
    · exact hs
    · rw [hs] at h7
      rcases hr with rfl | rfl <;> norm_num at h7
  · rintro (hs | hℓ)
    · exact borromean_relabel_of_even ℓ hs
    · exact borromean_relabel_of_not_injective hℓ s

/-! ### Reversing the direction of the strands -/

/-- The reversed braid: the word read from the other end. Its closure is the closure of the braid
with the direction of every component reversed. -/
def revHom (m : ℕ) : Braid m →* (Braid m)ᵐᵒᵖ :=
  lift (fun i => MulOpposite.op (σ i))
    (fun i j h => by
      simp only [← MulOpposite.op_mul, ← mul_assoc]
      exact congrArg _ (σ_braid i j h))
    (fun i j h => by
      simp only [← MulOpposite.op_mul]
      exact congrArg _ (σ_comm i j h).symm)

/-- The reversed braid. -/
def rev (b : Braid m) : Braid m := (revHom m b).unop

theorem rev_mul (b c : Braid m) : rev (b * c) = rev c * rev b := by
  rw [rev, map_mul, MulOpposite.unop_mul]; rfl

@[simp] theorem rev_σ (i : Fin m) : rev (σ i) = σ i := by
  rw [rev, revHom, lift_σ]; rfl

theorem rev_inv (b : Braid m) : rev b⁻¹ = (rev b)⁻¹ := by
  rw [rev, map_inv, MulOpposite.unop_inv]; rfl

theorem rev_pow (b : Braid m) (k : ℕ) : rev (b ^ k) = rev b ^ k := by
  rw [rev, map_pow, MulOpposite.unop_pow]; rfl

theorem rev_borromean : rev borromean = ((σ 1)⁻¹ * σ 0) ^ 3 := by
  rw [borromean, rev_pow, rev_mul, rev_inv, rev_σ, rev_σ]

theorem perm_rev_borromean : perm 2 (rev borromean) = 1 := by
  rw [rev_borromean]
  simp only [map_pow, map_mul, map_inv, perm_σ]
  decide

/-- The Borromean rings with every direction reversed, and the label `ℓ p` on the component of
strand `p`. -/
def borromeanReversed (ℓ : Fin 3 → Λ) : LabelledBraid Λ :=
  ⟨⟨2, rev borromean⟩, strandLabel (rev borromean) ℓ fun p => by rw [perm_rev_borromean]; rfl⟩

/-- **An odd permutation of the labels reverses all directions.** -/
theorem borromean_relabel_reverse (ℓ : Fin 3 → Λ) {s : Equiv.Perm (Fin 3)}
    (hs : Equiv.Perm.sign s = -1) :
    LabelledEquiv (borromeanLabelled (ℓ ∘ s)) (borromeanReversed ℓ) := by
  let w : Equiv.Perm (Fin 3) := Equiv.swap 0 1
  have h1 : LabelledEquiv (borromeanLabelled ((ℓ ∘ w) ∘ (w * s : Equiv.Perm (Fin 3))))
      (borromeanLabelled (ℓ ∘ w)) :=
    borromean_relabel_of_even _ (by
      rw [map_mul, show Equiv.Perm.sign w = -1 from by decide, hs]; rfl)
  have e : (ℓ ∘ w) ∘ (w * s : Equiv.Perm (Fin 3)) = ℓ ∘ s := by
    funext p
    simp [w]
  rw [e] at h1
  refine Relation.EqvGen.trans _ _ _ h1 (labelledEquiv_conj (σ 0)⁻¹ ?_ _ _ _ _ fun p => ?_)
  · rw [rev_borromean, borromean]
    simp only [pow_succ, pow_zero, one_mul]
    group
  · rw [map_inv, perm_σ, Equiv.swap_inv]; rfl

end BraidKnotOctonion.MilnorTriple
