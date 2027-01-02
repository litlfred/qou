import QOU.MassTheory.MassDescentAtomReadout

/-!
# Trace readouts and the commutator span, item by item

`A` is any ring and `[A, A]` the additive span of its commutators. One theorem states: traces are the additive maps that
kill `[A, A]`; functions of trace values ignore `[A, A]` and conjugation; the split of an additive functional along
`A = Z(A) ⊕ [A, A]`; and the readout of the atom word. The central projection is constructed from the splitting.
-/

set_option autoImplicit false

namespace QOU.MassTheory.DescentReadout

open QOU.MathlibExt.OcneanuTrace QOU.Mass.AtomTraceFactorisation
open QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.BraidedBlockShiftTrace

/-- **The central projection exists.** If every element is a central element plus an element of `[A, A]`, in one way only,
then there is exactly one additive map `π` into the centre with `x - π x ∈ [A, A]`, and it kills `[A, A]`. -/
theorem exists_split {A : Type*} [Ring A] (h1 : ∀ x : A, ∃ z ∈ Set.center A, x - z ∈ commSpan A)
    (h2 : ∀ z ∈ Set.center A, z ∈ commSpan A → z = 0) :
    (∃ h : CentreCocentreSplit A, ∀ x, h.desc x ∈ Set.center A ∧ x - h.desc x ∈ commSpan A) ∧
    ∀ h h' : CentreCocentreSplit A, h.desc = h'.desc := by
  have hz : ∀ {a b : A}, a ∈ Set.center A → b ∈ Set.center A → a - b ∈ Set.center A := fun ha hb =>
    (Subring.center A).sub_mem ha hb
  have uniq : ∀ {x a b : A}, a ∈ Set.center A → b ∈ Set.center A → x - a ∈ commSpan A → x - b ∈ commSpan A → a = b :=
    fun {x a b} ha hb h3 h4 => sub_eq_zero.1 (h2 _ (hz ha hb) (by
      have := (commSpan A).sub_mem h4 h3
      rwa [sub_sub_sub_cancel_left] at this))
  choose f hf hf' using h1
  refine ⟨⟨⟨AddMonoidHom.mk' f fun a b => uniq (hf _) ((Subring.center A).add_mem (hf a) (hf b)) (hf' _) ?_, hf, hf',
    fun c hc => uniq (hf c) (Subring.center A).zero_mem (hf' c) (by rwa [sub_zero])⟩, fun x => ⟨hf x, hf' x⟩⟩, ?_⟩
  · rw [add_sub_add_comm]; exact (commSpan A).add_mem (hf' a) (hf' b)
  · intro h h'
    ext x
    exact uniq (h.desc_mem_center x) (h'.desc_mem_center x) (h.sub_desc_mem x) (h'.sub_desc_mem x)

/-- **Trace readouts and the commutator span, every item.** `A` is a ring and `M` an additive group.

1. An additive map is a trace exactly when it vanishes on `[A, A]`; a trace factors uniquely through `A/[A, A]`, and every
   additive map out of `A/[A, A]` gives a trace.
2. A function of trace values is unchanged by adding an element of `[A, A]` and by conjugating by a unit.
3. If `A = Z(A) ⊕ [A, A]`, the central projection exists and is unique, `Φ = B^desc + B^trans`, `B^trans = 0` exactly when
   `Φ` is a trace, and trace readouts depend on the central part only.
4. Markov traces and ring homomorphisms to commutative rings are traces, crossings are units, and the readout of every
   element that agrees with the atom word modulo `[A, A]` is a function of `∏ (z + d_k) · P_p^Z · P_n^N`. -/
theorem mass_categorical_descent_every_item {A : Type*} [Ring A] :
    (∀ (M : Type*) [AddCommGroup M],
      (∀ τ : A →+ M, (IsTrace τ ↔ ∀ c ∈ commSpan A, τ c = 0) ∧
        (IsTrace τ → ∃! σ : Cocentre A →+ M, ∀ x : A, σ (QuotientAddGroup.mk x) = τ x)) ∧
      ∀ σ : Cocentre A →+ M, IsTrace (σ.comp (QuotientAddGroup.mk' (commSpan A)))) ∧
    (∀ (M ι S : Type*) [AddCommGroup M] (τ : ι → A →+ M) (_ : ∀ i, IsTrace (τ i)) (F : (ι → M) → S) (x : A),
      (∀ c ∈ commSpan A, F (fun i => τ i (x + c)) = F fun i => τ i x) ∧
      ∀ u : Aˣ, F (fun i => τ i ((u : A) * x * ↑u⁻¹)) = F fun i => τ i x) ∧
    ((∀ x : A, ∃ z ∈ Set.center A, x - z ∈ commSpan A) → (∀ z ∈ Set.center A, z ∈ commSpan A → z = 0) →
      (∃ h : CentreCocentreSplit A, ∀ x, h.desc x ∈ Set.center A ∧ x - h.desc x ∈ commSpan A) ∧
      (∀ h h' : CentreCocentreSplit A, h.desc = h'.desc) ∧
      ∀ (h : CentreCocentreSplit A) (M : Type*) [AddCommGroup M],
        (∀ Φ : A →+ M, (∀ x, Φ x = Φ (h.desc x) + Φ (x - h.desc x)) ∧
          ((∀ x, Φ (x - h.desc x) = 0) ↔ IsTrace Φ)) ∧
        ∀ (ι S : Type*) (τ : ι → A →+ M) (_ : ∀ i, IsTrace (τ i)) (F : (ι → M) → S) (x : A),
          F (fun i => τ i x) = F fun i => τ i (h.desc x)) ∧
    ((∀ (B : Type*) [CommRing B] (φ : A →+* B), IsTrace φ.toAddMonoidHom) ∧
      ∀ (R : Type*) [CommRing R] [Algebra R A] (S : MarkovTrace R A),
        IsTrace (Markov.trAdd S) ∧ (∀ n, IsUnit (S.g n) ∧ S.g n * S.ginv n = 1 ∧ S.ginv n * S.g n = 1) ∧
        ∀ [BraidedTower S] (X : Type*) (F : R → X) (isP : ℕ → Prop) [DecidablePred isP] (wp wn : List (ℕ × R × R))
          (_ : ∀ l ∈ wp, l.1 ≤ 1) (_ : ∀ l ∈ wn, l.1 ≤ 1) (d : ℕ → R) (n : ℕ) (x : A),
          x - atomWord S isP wp wn d n ∈ commSpan A →
          F (S.tr x) = F ((∏ k ∈ Finset.range (n + 1), (S.z + d k))
            * S.tr (wordVal S 0 wp) ^ ((Finset.range (n + 2)).filter isP).card
            * S.tr (wordVal S 0 wn) ^ ((Finset.range (n + 2)).filter (fun k => ¬ isP k)).card)) := by
  refine ⟨fun M _ => ⟨fun τ => ⟨isTrace_iff_commSpan_le_ker τ, fun hτ => ⟨hτ.liftCocentre, hτ.liftCocentre_mk, fun σ hσ =>
      hτ.liftCocentre_unique σ hσ⟩⟩, isTrace_comp_mk⟩, fun M ι S _ τ hτ F x => ⟨fun c hc =>
      traceReadout_add_commSpan hτ F x hc, fun u => traceReadout_conj hτ F u x⟩, fun h1 h2 => ⟨(exists_split h1 h2).1,
      (exists_split h1 h2).2, fun h M _ => ⟨fun Φ => ⟨binding_additive h Φ, transient_vanishes_iff_isTrace h Φ⟩,
      fun ι S τ hτ F x => traceReadout_descends h hτ F x⟩⟩, fun B _ φ => Markov.isTrace_ringHom φ, fun R _ _ S =>
      ⟨Markov.isTrace_markov S, fun n => ⟨(Markov.crossingUnit S n).isUnit, S.mul_ginv n, S.ginv_mul n⟩, ?_⟩⟩
  intro _ X F isP _ wp wn hp hn d n x hx
  exact Markov.atomReadout_cocentre S F isP wp wn hp hn d n hx

end QOU.MassTheory.DescentReadout
