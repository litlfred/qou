import QOU.BraidsAndKnots.MarkovFormsAgree
import BraidKnotOctonion.Topology.PL.BraidClosureComponents

/-!
# Every link becomes an unlink after finitely many crossing changes

`UnknottingByCrossingChanges` treats knots. Here the number of components is arbitrary.

* `exists_crossings_unlink`: every braid becomes, after finitely many crossing changes, a braid whose
  closure is the closure of a trivial braid.
* `link_reaches_unlink`: every nonempty polygonal link in `ℝ³` becomes, after finitely many crossing
  changes, the unlink with the same number of components.

**Why.** Up to crossing changes a braid is its permutation. If the permutation is trivial, the braid
becomes trivial. If not, a conjugation makes the permutation send the last strand but one to the last
one. Then the braid becomes a braid on one strand less, followed by the last generator, and a Markov
move removes the last strand. A crossing change keeps the permutation, so it keeps the number of
components.

-- Ref: [lickorish1997] Ch. 1.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.UnknottingByCrossingChanges

open QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm braidPerm_σ)
open Relation Equiv

/-- Two braids are joined by crossing changes exactly when they have the same permutation. -/
theorem crossings_iff_perm_eq {n : ℕ} (β γ : BraidGroup n) :
    ReflTransGen Crossing β γ ↔ braidPerm n β = braidPerm n γ := by
  refine ⟨fun h => ?_, crossings_of_perm_eq⟩
  induction h with
  | refl => rfl
  | tail _ h ih => exact ih.trans h.perm_eq

/-- Two distinct points can be moved to two given distinct points. -/
theorem exists_perm_pair {α : Type*} [DecidableEq α] {a b x y : α} (hab : a ≠ b) (hxy : x ≠ y) :
    ∃ τ : Perm α, τ a = x ∧ τ b = y := by
  have hb : swap a x b ≠ x := fun h => hab ((swap a x).injective (by rw [h, swap_apply_left]))
  refine ⟨swap (swap a x b) y * swap a x, ?_, ?_⟩
  · rw [Perm.mul_apply, swap_apply_left, swap_apply_of_ne_of_ne hb.symm hxy]
  · rw [Perm.mul_apply, swap_apply_left]

/-- A permutation that fixes the last strand is the permutation of a braid on the other strands. -/
theorem exists_incl {n : ℕ} (ρ : Perm (Fin (n + 2))) (h : ρ (Fin.last (n + 1)) = Fin.last (n + 1)) :
    ∃ α : BraidGroup n, braidPerm (n + 1) (incl n α) = ρ := by
  have hne : ∀ x : Fin (n + 1), ρ x.castSucc ≠ Fin.last (n + 1) := fun x e =>
    (Fin.castSucc_lt_last x).ne (ρ.injective (e.trans h.symm))
  let f : Fin (n + 1) → Fin (n + 1) := fun x => (ρ x.castSucc).castPred (hne x)
  have hf : Function.Injective f := fun x y e =>
    Fin.castSucc_injective _ (ρ.injective (Fin.castPred_inj.1 e))
  obtain ⟨α, hα⟩ := braidPerm_surjective n (Equiv.ofBijective f (Finite.injective_iff_bijective.1 hf))
  refine ⟨α, Equiv.ext fun x => ?_⟩
  rcases Fin.eq_castSucc_or_eq_last x with ⟨x, rfl⟩ | rfl
  · rw [(braidPerm_incl α).1, hα]
    exact Fin.castSucc_castPred _ (hne x)
  · rw [(braidPerm_incl α).2, h]

/-- Every braid becomes, after finitely many crossing changes, a braid whose closure is the closure
of a trivial braid. -/
theorem exists_crossings_unlink : ∀ (n : ℕ) (β : BraidGroup n),
    ∃ c, ∃ γ : BraidGroup n, ReflTransGen Crossing β γ ∧ close γ = close (1 : BraidGroup c)
  | 0, β => ⟨0, 1, crossings_of_perm_eq (Subsingleton.elim (α := Perm (Fin 1)) _ _), rfl⟩
  | n + 1, β => by
    by_cases h : braidPerm (n + 1) β = 1
    · exact ⟨n + 1, 1, crossings_of_perm_eq (by rw [h, map_one]), rfl⟩
    obtain ⟨x, hx⟩ : ∃ x, x ≠ braidPerm (n + 1) β x := by
      by_contra hc
      push_neg at hc
      exact h (Equiv.ext fun x => (hc x).symm)
    obtain ⟨τ, h1, h2⟩ := exists_perm_pair
      (Fin.castSucc_lt_last (Fin.last n)).ne hx
    obtain ⟨δ, rfl⟩ := braidPerm_surjective _ τ
    let s : Perm (Fin (n + 2)) := swap (Fin.last n).castSucc (Fin.last n).succ
    obtain ⟨α, hα⟩ := exists_incl
      ((braidPerm (n + 1) δ)⁻¹ * braidPerm (n + 1) β * braidPerm (n + 1) δ * s) (by
        have : s (Fin.last (n + 1)) = (Fin.last n).castSucc := swap_apply_right _ _
        rw [Perm.mul_apply, this, Perm.mul_apply, Perm.mul_apply, h1, ← h2, Perm.inv_def, Equiv.symm_apply_apply])
    obtain ⟨c, γ, hγ, hc⟩ := exists_crossings_unlink n α
    have hγ' : braidPerm (n + 1) (incl n γ) = braidPerm (n + 1) (incl n α) := by
      have e := (crossings_iff_perm_eq _ _).1 hγ
      refine Equiv.ext fun x => ?_
      rcases Fin.eq_castSucc_or_eq_last x with ⟨x, rfl⟩ | rfl
      · rw [(braidPerm_incl _).1, (braidPerm_incl _).1, e]
      · rw [(braidPerm_incl _).2, (braidPerm_incl _).2]
    refine ⟨c, δ * (incl n γ * σ (Fin.last n)) * δ⁻¹, crossings_of_perm_eq ?_, ?_⟩
    · have hs : s * s = 1 := swap_mul_self _ _
      rw [map_mul, map_mul, map_mul, map_inv, braidPerm_σ, hγ', hα]
      change _ = _ * (_ * _ * _ * s * s) * _
      rw [mul_assoc _ s s, hs]
      group
    · rw [close_conj, ← hc]
      exact (Quot.sound (.stab n γ)).symm

end QOU.BraidsAndKnots.UnknottingByCrossingChanges

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure QOU.LinkCarrier QOU.BraidsAndKnots
open Relation
open QOU.MathlibExt.Braid (BraidGroup)

/-- A crossing change of links in `ℝ³`: two closed braids whose words differ in the sign of one
crossing. -/
def LinkClass.Crossing (K L : LinkClass) : Prop :=
  ∃ (n : ℕ) (u v : BraidWord n) (c : BraidCrossing n),
    (⟦closureLink (u ++ c :: v)⟧ : LinkClass) = K ∧ (⟦closureLink (u ++ flip c :: v)⟧ : LinkClass) = L

/-- The permutation of a closed braid does not see the sign of a crossing. -/
theorem endPerm_append_flip {n : ℕ} (u v : BraidWord n) (c : BraidCrossing n) :
    endPerm (u ++ flip c :: v) = endPerm (u ++ c :: v) := by
  refine Equiv.ext fun p => ?_
  induction u generalizing p with
  | nil => rw [List.nil_append, List.nil_append, GenBraid.endPerm_cons, GenBraid.endPerm_cons]; rfl
  | cons d u ih =>
    rw [List.cons_append, List.cons_append, GenBraid.endPerm_cons, GenBraid.endPerm_cons, ih]

/-- A crossing change keeps the number of components. -/
theorem LinkClass.Crossing.card_eq {K L : LinkClass} (h : LinkClass.Crossing K L) :
    K.card = L.card := by
  obtain ⟨n, u, v, c, rfl, rfl⟩ := h
  rw [LinkClass.card_mk, LinkClass.card_mk, closureLink_k, closureLink_k, reps, reps,
    endPerm_append_flip]

theorem card_eq_of_crossings {K L : LinkClass} (h : ReflTransGen LinkClass.Crossing K L) :
    K.card = L.card := by
  induction h with
  | refl => rfl
  | tail _ h ih => exact ih.trans h.card_eq

/-- The link in `ℝ³` of the closure of a braid. -/
noncomputable def linkOf (K : UnknottingByCrossingChanges.Link) : LinkClass := (linkEquivLinkTypes K).1

theorem linkOf_close {m : ℕ} (b : Braid m) :
    linkOf (UnknottingByCrossingChanges.close (libraryEquiv m b)) = braidLink m b := by
  have : UnknottingByCrossingChanges.close (libraryEquiv m b) = closureEquivLink (close ⟨m, b⟩) := rfl
  rw [linkOf, linkEquivLinkTypes, Equiv.trans_apply, this, Equiv.symm_apply_apply,
    braidClosureEquiv_close]
  rfl

theorem linkOf_close_one (c : ℕ) :
    linkOf (UnknottingByCrossingChanges.close (1 : BraidGroup c)) =
      ⟦closureLink ([] : BraidWord (c + 1))⟧ := by
  rw [← map_one (libraryEquiv c), linkOf_close]
  exact braidLink_mk (m := c) []

theorem card_unlink (n : ℕ) : LinkClass.card ⟦closureLink ([] : BraidWord n)⟧ = n := by
  rw [LinkClass.card_mk, closureLink_k_eq_components, components_nil]

private theorem crossing_words {m : ℕ} (x y : Braid m) (i : Fin m) (b : Bool) :
    LinkClass.Crossing (braidLink m (x * PresentedGroup.mk (rels m) (FreeGroup.mk [(i, b)]) * y))
      (braidLink m (x * PresentedGroup.mk (rels m) (FreeGroup.mk [(i, !b)]) * y)) := by
  obtain ⟨g, rfl⟩ := PresentedGroup.mk_surjective (rels m) x
  obtain ⟨h, rfl⟩ := PresentedGroup.mk_surjective (rels m) y
  have key : ∀ s : Bool, PresentedGroup.mk (rels m) g *
      PresentedGroup.mk (rels m) (FreeGroup.mk [(i, s)]) * PresentedGroup.mk (rels m) h =
        (QuotientGroup.mk (FreeGroup.mk (g.toWord ++ (i, s) :: h.toWord)) : Braid m) := fun s => by
    rw [← map_mul, ← map_mul]
    show (QuotientGroup.mk (g * FreeGroup.mk [(i, s)] * h) : Braid m) = _
    conv_lhs => rw [← FreeGroup.mk_toWord (x := g), ← FreeGroup.mk_toWord (x := h)]
    rw [FreeGroup.mul_mk, FreeGroup.mul_mk, List.append_assoc]
    rfl
  refine ⟨m + 1, toBraidWord g.toWord, toBraidWord h.toWord, letter (i, b), ?_, ?_⟩
  · rw [key, braidLink_mk, toBraidWord_append]; rfl
  · rw [key, braidLink_mk, toBraidWord_append, ← letter_not]; rfl

/-- A crossing change of braids is a crossing change of their closures in `ℝ³`. -/
theorem crossing_linkOf {n : ℕ} {β γ : BraidGroup n} (h : UnknottingByCrossingChanges.Crossing β γ) :
    LinkClass.Crossing (linkOf (UnknottingByCrossingChanges.close β))
      (linkOf (UnknottingByCrossingChanges.close γ)) := by
  have e : ∀ (x y : Braid n) (i : Fin n), libraryEquiv n x * QOU.MathlibExt.Braid.σ i * libraryEquiv n y
      = libraryEquiv n (x * PresentedGroup.mk (rels n) (FreeGroup.mk [(i, true)]) * y) := fun x y i => by
    rw [map_mul, map_mul, ← libraryEquiv_σ]; rfl
  have e' : ∀ (x y : Braid n) (i : Fin n),
      libraryEquiv n x * (QOU.MathlibExt.Braid.σ i)⁻¹ * libraryEquiv n y
        = libraryEquiv n (x * PresentedGroup.mk (rels n) (FreeGroup.mk [(i, false)]) * y) := fun x y i => by
    rw [map_mul, map_mul, ← libraryEquiv_σ, ← map_inv]; rfl
  cases h with
  | neg x y i =>
    obtain ⟨x, rfl⟩ := (libraryEquiv n).surjective x
    obtain ⟨y, rfl⟩ := (libraryEquiv n).surjective y
    rw [e, e', linkOf_close, linkOf_close]
    exact crossing_words x y i true
  | pos x y i =>
    obtain ⟨x, rfl⟩ := (libraryEquiv n).surjective x
    obtain ⟨y, rfl⟩ := (libraryEquiv n).surjective y
    rw [e, e', linkOf_close, linkOf_close]
    exact crossing_words x y i false

/-- **Every braid becomes, after finitely many crossing changes, a braid whose closure is the unlink
with as many components as the closure of the first braid.** -/
theorem braid_reaches_unlink {n : ℕ} (β : BraidGroup n) :
    ∃ γ : BraidGroup n, ReflTransGen UnknottingByCrossingChanges.Crossing β γ ∧
      linkOf (UnknottingByCrossingChanges.close γ) =
        ⟦closureLink ([] : BraidWord (linkOf (UnknottingByCrossingChanges.close β)).card)⟧ := by
  obtain ⟨c, γ, h, hc⟩ := UnknottingByCrossingChanges.exists_crossings_unlink n β
  refine ⟨γ, h, ?_⟩
  have h2 := card_eq_of_crossings
    (h.lift (fun β => linkOf (UnknottingByCrossingChanges.close β)) fun _ _ => crossing_linkOf)
  beta_reduce at h2
  rw [hc, linkOf_close_one, card_unlink] at h2
  rw [hc, linkOf_close_one, h2]

/-- **Every nonempty link in `ℝ³` becomes, after finitely many crossing changes, the unlink with the
same number of components.** -/
theorem link_reaches_unlink (L : PolygonalLink ℝ (Fin 3 → ℝ)) (hL : 0 < L.k) :
    ReflTransGen LinkClass.Crossing ⟦L⟧ ⟦closureLink ([] : BraidWord L.k)⟧ := by
  obtain ⟨⟨⟨m, b⟩⟩, hb⟩ := braidClosureEquiv.surjective ⟨⟦L⟧, hL⟩
  have hb' : braidLink m b = ⟦L⟧ := congrArg Subtype.val hb
  obtain ⟨γ, h, hc⟩ := braid_reaches_unlink (libraryEquiv m b)
  have h2 := h.lift (fun β => linkOf (UnknottingByCrossingChanges.close β)) fun _ _ => crossing_linkOf
  simp only [Function.onFun] at h2
  rw [hc, linkOf_close, hb', LinkClass.card_mk] at h2
  exact h2

end QOU.MathlibExt.PL.GeomBraid
