import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.GroupTheory.Perm.ViaEmbedding
import Mathlib.Algebra.Group.Action.Sigma
import Mathlib.Tactic

/-!
# Grushko's theorem

If `n` elements generate the free product `A * B`, then there are generating sets of `A` and of `B`
with at most `n` elements together (`grushko`).

**The proof** folds graphs. A graph has a finite set `E` of edges. Each edge `e` joins a vertex of
type `A` to a vertex of type `B` and has a label in `A` and a label in `B`; each vertex has a finite
set of elements of its group. Such a graph describes the sets `Ω` with an action of `A` and an
action of `B` and with a marked point for each edge, where the points of two edges at one vertex
are related by the labels (`Side.Compat`). The cost of a graph is the number of elements at the
vertices plus its first Betti number.

* Elements `g₁, …, gₙ` of `A * B` give a graph of cost `n` in which they all fix the point of a base
  edge: follow each word along new edges (`St.tail`) and close it up (`St.close`).
* If two edges must have the same point, they can be replaced by one edge, and the cost does not
  grow (`Side.exists_glue`, `St.of_fold`).
* If no two edges must have the same point, then the cosets of the groups at the vertices, glued
  along the edges, form a set `Ω` in which the points of the edges are different. If all of `A`
  and of `B` fix the base point, then the graph has one edge, and the elements at its two vertices
  generate `A` and `B` (`St.terminal`).

-- Ref: [grushko1940] I. A. Grushko, *On the bases of a free product of groups*, Mat. Sb. 8 (1940).
-- Ref: [stallings1965] J. R. Stallings, *A topological proof of Grushko's theorem on free
--      products*, Math. Z. 90 (1965), 1-8.
-/

set_option autoImplicit false

namespace QOU.MassTheory.GrushkoFolding

open Subgroup Equiv

universe u

/-- One side of the graph: the vertices of one type, and the labels of the edges there. -/
structure Side (A : Type u) [Group A] (E : Type u) where
  /-- The vertices. -/
  I : Type u
  /-- They are finitely many. -/
  fin : Fintype I
  /-- The vertex of an edge. -/
  i : E → I
  /-- The label of an edge. -/
  α : E → A
  /-- The elements at a vertex. -/
  s : I → Finset A

attribute [instance] Side.fin

namespace Side

variable {A : Type u} [Group A] {E : Type u} (S : Side A E)

/-- The number of elements at the vertices minus the number of vertices. -/
def w : ℤ := (∑ x, (S.s x).card : ℕ) - (Fintype.card S.I : ℤ)

/-- The points `ω e` of the edges satisfy the relations of the graph. -/
def Compat {Ω : Type u} (φ : A →* Perm Ω) (ω : E → Ω) : Prop :=
  ∀ e e', S.i e = S.i e' → ∀ h ∈ closure (S.s (S.i e) : Set A),
    φ ((S.α e')⁻¹ * h * S.α e) (ω e) = ω e'

/-- The relations of this side force the edges `e` and `e'` to have the same point. -/
def Glued (e e' : E) : Prop :=
  S.i e = S.i e' ∧ S.α e' * (S.α e)⁻¹ ∈ closure (S.s (S.i e) : Set A)

/-- **Gluing.** One more element, or one vertex less, makes two edges have the same point. -/
theorem exists_glue (e e' : E) : ∃ S' : Side A E, S'.w ≤ S.w + 1 ∧ S'.Glued e e' ∧
    (∀ {Ω : Type u} (φ : A →* Perm Ω) (ω : E → Ω), S'.Compat φ ω → S.Compat φ ω ∧ ω e = ω e') ∧
    ∃ π : S.I → S'.I, Function.Surjective π ∧ ∀ f, S'.i f = π (S.i f) := by
  classical
  by_cases h : S.i e = S.i e'
  · let s' : S.I → Finset A := fun x =>
      if x = S.i e then insert (S.α e' * (S.α e)⁻¹) (S.s x) else S.s x
    have hsub : ∀ x, S.s x ⊆ s' x := fun x => by
      simp only [s']; split_ifs
      · exact Finset.subset_insert _ _
      · exact Finset.Subset.refl _
    have hmem : S.α e' * (S.α e)⁻¹ ∈ closure (s' (S.i e) : Set A) :=
      subset_closure (by simp [s'])
    refine ⟨⟨S.I, S.fin, S.i, S.α, s'⟩, ?_, ⟨h, hmem⟩, fun φ ω hc => ⟨fun f f' hf g hg =>
      hc f f' hf g (closure_mono (Finset.coe_subset.mpr (hsub _)) hg), ?_⟩,
      id, Function.surjective_id, fun _ => rfl⟩
    · have : ∑ x, (s' x).card ≤ ∑ x, (S.s x).card + 1 := by
        calc ∑ x, (s' x).card ≤ ∑ x, ((S.s x).card + if x = S.i e then 1 else 0) := by
              refine Finset.sum_le_sum fun x _ => ?_
              simp only [s']; split_ifs
              · exact Finset.card_insert_le _ _
              · exact le_rfl
          _ = _ := by rw [Finset.sum_add_distrib]; simp
      simp only [w]; push_cast at this ⊢
      have := (Nat.cast_le (α := ℤ)).mpr this
      push_cast at this
      linarith
    · have := hc e e' h _ hmem
      simpa [mul_assoc] using this
  · set c := S.α e * (S.α e')⁻¹ with hc
    let I' := {x // x ≠ S.i e'}
    let π : S.I → I' := fun x => if hx : x = S.i e' then ⟨S.i e, h⟩ else ⟨x, hx⟩
    have hπ : ∀ x, x ≠ S.i e' → (π x).1 = x := fun x hx => by simp [π, hx]
    have hπ' : π (S.i e') = ⟨S.i e, h⟩ := by simp [π]
    let conj : Finset A := (S.s (S.i e')).image fun g => c * g * c⁻¹
    let s' : I' → Finset A := fun x => S.s x.1 ∪ if x.1 = S.i e then conj else ∅
    let α' : E → A := fun f => if S.i f = S.i e' then c * S.α f else S.α f
    have h1 : ∀ x, x ≠ S.i e' → ∀ g ∈ closure (S.s x : Set A),
        g ∈ closure (s' (π x) : Set A) := fun x hx g hg => by
      refine closure_mono (Finset.coe_subset.mpr ?_) hg
      simp only [s', hπ x hx]; exact Finset.subset_union_left
    have h2 : ∀ g ∈ closure (S.s (S.i e') : Set A),
        c * g * c⁻¹ ∈ closure (s' (π (S.i e')) : Set A) := fun g hg => by
      have : c * g * c⁻¹ ∈ (closure (S.s (S.i e') : Set A)).map (MulAut.conj c).toMonoidHom :=
        ⟨g, hg, rfl⟩
      rw [MonoidHom.map_closure] at this
      refine closure_mono ?_ this
      rintro _ ⟨g, hg, rfl⟩
      rw [hπ']
      simp only [s', ite_true, Finset.coe_union]
      exact Or.inr (Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨g, hg, rfl⟩))
    have hie : π (S.i e) = π (S.i e') := by rw [hπ']; exact Subtype.ext (hπ _ h)
    have hαe : α' e = S.α e := by simp [α', h]
    have hαe' : α' e' = S.α e := by simp [α', hc]
    refine ⟨⟨I', inferInstance, fun f => π (S.i f), α', s'⟩, ?_, ⟨hie, ?_⟩,
      fun φ ω H => ⟨fun f f' hf g hg => ?_, ?_⟩, π, fun x => ⟨x.1, Subtype.ext (hπ _ x.2)⟩,
      fun _ => rfl⟩
    · have hcard : Fintype.card I' = Fintype.card S.I - 1 := by
        simp only [I']; rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq]
      have hpos : 0 < Fintype.card S.I := Fintype.card_pos_iff.mpr ⟨S.i e⟩
      have hsum : ∑ x : I', (s' x).card ≤ ∑ x, (S.s x).card := by
        have a1 : ∑ x : I', (s' x).card ≤
            ∑ x : I', ((S.s x.1).card + if x.1 = S.i e then (S.s (S.i e')).card else 0) := by
          refine Finset.sum_le_sum fun x _ => (Finset.card_union_le _ _).trans ?_
          split_ifs
          · exact Nat.add_le_add_left Finset.card_image_le _
          · simp
        have a2 : ∑ x : I', (if x.1 = S.i e then (S.s (S.i e')).card else 0) =
            (S.s (S.i e')).card := by
          rw [Finset.sum_eq_single (⟨S.i e, h⟩ : I')]
          · simp
          · intro x _ hx; rw [ite_eq_right fun h' => hx (Subtype.ext h')]
          · simp
        have a3 : ∑ x, (S.s x).card = (S.s (S.i e')).card + ∑ x : I', (S.s x.1).card := by
          rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (S.i e'))]
          congr 1
          refine (Finset.sum_subtype _ (fun x => ?_) _)
          simp
        rw [Finset.sum_add_distrib, a2] at a1
        rw [a3]; omega
      have := (Nat.cast_le (α := ℤ)).mpr hsum
      simp only [w]; rw [hcard]; push_cast [Nat.cast_sub hpos] at this ⊢
      linarith
    · show α' e' * (α' e)⁻¹ ∈ _
      rw [hαe, hαe', mul_inv_cancel]; exact one_mem _
    · by_cases hf' : S.i f = S.i e'
      · have hf'' : S.i f' = S.i e' := hf ▸ hf'
        have a := H f f' (congrArg π hf) (c * g * c⁻¹) (by
          show _ ∈ closure (s' (π (S.i f)) : Set A)
          rw [hf'] at hg ⊢; exact h2 g hg)
        have b : (α' f')⁻¹ * (c * g * c⁻¹) * α' f = (S.α f')⁻¹ * g * S.α f := by
          simp only [α', hf', hf'', ite_true]; group
        change φ ((α' f')⁻¹ * (c * g * c⁻¹) * α' f) (ω f) = _ at a
        rwa [b] at a
      · have hf'' : S.i f' ≠ S.i e' := hf ▸ hf'
        have a := H f f' (congrArg π hf) g (h1 _ hf' g hg)
        change φ ((α' f')⁻¹ * g * α' f) (ω f) = _ at a
        simpa only [α', ite_eq_right hf', ite_eq_right hf''] using a
    · have a := H e e' hie 1 (one_mem _)
      change φ ((α' e')⁻¹ * 1 * α' e) (ω e) = _ at a
      rw [hαe, hαe'] at a
      simpa using a

/-- **Removing a double edge.** If `ρ` sends each edge to one with the same point, the points of the
edges in its image determine those of all edges. -/
theorem compat_comp {E' : Type u} (S : Side A E) (k : E' → E) (ρ : E → E')
    (hρ : ∀ f, S.Glued (k (ρ f)) f) {Ω : Type u} (φ : A →* Perm Ω) (ω : E' → Ω)
    (h : (Side.mk S.I S.fin (S.i ∘ k) (S.α ∘ k) S.s).Compat φ ω) : S.Compat φ (ω ∘ ρ) := by
  intro f f' hf g hg
  obtain ⟨a1, a2⟩ := hρ f
  obtain ⟨b1, b2⟩ := hρ f'
  have e1 : S.i (k (ρ f)) = S.i (k (ρ f')) := a1.trans (hf.trans b1.symm)
  have := h (ρ f) (ρ f') e1 ((S.α f' * (S.α (k (ρ f')))⁻¹)⁻¹ * g * (S.α f * (S.α (k (ρ f)))⁻¹)) (by
    change _ ∈ closure (S.s (S.i (k (ρ f))) : Set A)
    refine mul_mem (mul_mem (inv_mem ?_) ?_) a2
    · rw [e1]; exact b2
    · rw [a1]; exact hg)
  change φ ((S.α (k (ρ f')))⁻¹ * _ * S.α (k (ρ f))) (ω (ρ f)) = ω (ρ f') at this
  have e : (S.α (k (ρ f')))⁻¹ * ((S.α f' * (S.α (k (ρ f')))⁻¹)⁻¹ * g *
      (S.α f * (S.α (k (ρ f)))⁻¹)) * S.α (k (ρ f)) = (S.α f')⁻¹ * g * S.α f := by group
  rw [e] at this
  exact this

end Side

variable {A B : Type u} [Group A] [Group B]

/-- The graph is connected, in terms of functions that are constant along the edges. -/
def Conn {E : Type u} (S : Side A E) (T : Side B E) (e₀ : E) : Prop :=
  ∀ (f : S.I → Prop) (g : T.I → Prop), (∀ e, f (S.i e) ↔ g (T.i e)) → f (S.i e₀) →
    (∀ x, f x) ∧ ∀ y, g y

/-- There is a connected graph of cost at most `n` that forces the relation `Q` between the points
of its two marked edges. -/
def St (A B : Type u) [Group A] [Group B] (n : ℕ)
    (Q : ∀ (Ω : Type u), (A →* Perm Ω) → (B →* Perm Ω) → Ω → Ω → Prop) : Prop :=
  ∃ (E : Type u) (_ : Fintype E) (S : Side A E) (T : Side B E) (e₀ e₁ : E),
    S.w + T.w + Fintype.card E + 1 ≤ n ∧ Conn S T e₀ ∧
    ∀ (Ω : Type u) (φ : A →* Perm Ω) (ψ : B →* Perm Ω) (ω : E → Ω),
      S.Compat φ ω → T.Compat ψ ω → Q Ω φ ψ (ω e₀) (ω e₁)

lemma Conn.swap {E : Type u} {S : Side A E} {T : Side B E} {e₀ : E} (h : Conn S T e₀) :
    Conn T S e₀ := fun f g hfg h0 =>
  (h g f (fun e => (hfg e).symm) ((hfg e₀).mp h0)).symm

lemma Conn.map {E : Type u} {S : Side A E} {T T' : Side B E} {e₀ : E} (h : Conn S T e₀)
    (π : T.I → T'.I) (hπ : Function.Surjective π) (hi : ∀ f, T'.i f = π (T.i f)) :
    Conn S T' e₀ := fun f g hfg h0 => by
  obtain ⟨h1, h2⟩ := h f (g ∘ π) (fun e => by rw [hfg e, hi]; rfl) h0
  exact ⟨h1, fun y => by obtain ⟨x, rfl⟩ := hπ y; exact h2 x⟩

/-- The graph with one edge. -/
lemma St.start : St A B 0 fun _ _ _ x y => x = y := by
  refine ⟨PUnit, inferInstance, ⟨PUnit, inferInstance, id, 1, fun _ => ∅⟩,
    ⟨PUnit, inferInstance, id, 1, fun _ => ∅⟩, .unit, .unit, by simp [Side.w], ?_,
    fun _ _ _ _ _ _ => rfl⟩
  exact fun f g h h0 => ⟨fun _ => h0, fun _ => (h .unit).mp h0⟩

lemma St.mono {n : ℕ} {Q Q' : ∀ (Ω : Type u), (A →* Perm Ω) → (B →* Perm Ω) → Ω → Ω → Prop}
    (h : St A B n Q) (hQ : ∀ Ω φ ψ x y, Q Ω φ ψ x y → Q' Ω φ ψ x y) : St A B n Q' := by
  obtain ⟨E, _, S, T, e₀, e₁, h1, h2, h3⟩ := h
  exact ⟨E, _, S, T, e₀, e₁, h1, h2, fun Ω φ ψ ω a b => hQ _ _ _ _ _ (h3 Ω φ ψ ω a b)⟩

lemma St.swap {n : ℕ} {Q : ∀ (Ω : Type u), (A →* Perm Ω) → (B →* Perm Ω) → Ω → Ω → Prop}
    (h : St A B n Q) : St B A n fun Ω ψ φ => Q Ω φ ψ := by
  obtain ⟨E, _, S, T, e₀, e₁, h1, h2, h3⟩ := h
  exact ⟨E, _, T, S, e₀, e₁, by linarith, h2.swap, fun Ω ψ φ ω a b => h3 Ω φ ψ ω b a⟩

/-- **A new edge.** The second marked point moves by an element of `A`, at no cost. -/
lemma St.tail {n : ℕ} {Q : ∀ (Ω : Type u), (A →* Perm Ω) → (B →* Perm Ω) → Ω → Ω → Prop}
    (h : St A B n Q) (a : A) : St A B n fun Ω φ ψ x y => ∃ z, Q Ω φ ψ x z ∧ y = φ a z := by
  obtain ⟨E, _, S, T, e₀, e₁, h1, h2, h3⟩ := h
  refine ⟨Option E, inferInstance,
    ⟨S.I, S.fin, fun f => f.elim (S.i e₁) S.i, fun f => f.elim (S.α e₁ * a⁻¹) S.α, S.s⟩,
    ⟨Option T.I, inferInstance, fun f => f.map T.i, fun f => f.elim 1 T.α, fun x => x.elim ∅ T.s⟩,
    some e₀, none, ?_, fun f g hfg h0 => ?_, fun Ω φ ψ ω hS hT => ?_⟩
  · simp only [Side.w, Fintype.card_option, Fintype.sum_option, Option.elim] at h1 ⊢
    push_cast at h1 ⊢
    simp only [Finset.card_empty, Nat.cast_zero]
    linarith
  · obtain ⟨a1, a2⟩ := h2 f (g ∘ some) (fun e => hfg (some e)) h0
    refine ⟨a1, fun y => ?_⟩
    cases y with
    | none => exact (hfg none).mp (a1 _)
    | some y => exact a2 y
  · refine ⟨ω (some e₁), h3 Ω φ ψ (ω ∘ some) (fun e e' he g hg => hS (some e) (some e') he g hg)
      (fun e e' he g hg => hT (some e) (some e') (congrArg some he) g hg), ?_⟩
    have := hS (some e₁) none rfl 1 (one_mem _)
    rw [← this]
    simp [mul_assoc]

/-- **Closing a loop.** One more unit of cost makes the two marked points equal. -/
lemma St.close {n : ℕ} {Q : ∀ (Ω : Type u), (A →* Perm Ω) → (B →* Perm Ω) → Ω → Ω → Prop}
    (h : St A B n Q) : St A B (n + 1) fun Ω φ ψ x y => Q Ω φ ψ x y ∧ x = y := by
  obtain ⟨E, _, S, T, e₀, e₁, h1, h2, h3⟩ := h
  obtain ⟨T', a1, -, a3, π, hπ, hi⟩ := T.exists_glue e₀ e₁
  refine ⟨E, _, S, T', e₀, e₁, by push_cast; linarith, h2.map π hπ hi, fun Ω φ ψ ω hS hT => ?_⟩
  obtain ⟨b1, b2⟩ := a3 ψ ω hT
  exact ⟨h3 Ω φ ψ ω hS b1, b2⟩

/-- The statement to be proved for the final relation. -/
def Goal (A B : Type u) [Group A] [Group B] (n : ℕ) : Prop :=
  ∃ (X : Finset A) (Y : Finset B), closure (X : Set A) = ⊤ ∧ closure (Y : Set B) = ⊤ ∧
    X.card + Y.card ≤ n

/-- `A` and `B` fix the base point. -/
def Fixed (Ω : Type u) (φ : A →* Perm Ω) (ψ : B →* Perm Ω) (x _y : Ω) : Prop :=
  (∀ a, φ a x = x) ∧ ∀ b, ψ b x = x

section Cosets

variable {E : Type u} (S : Side A E)

/-- The cosets of the groups at the vertices. -/
abbrev Side.Cosets : Type u := Σ x : S.I, A ⧸ closure (S.s x : Set A)

/-- The point of an edge in the set of cosets. -/
def Side.pt (e : E) : S.Cosets := ⟨S.i e, ((S.α e)⁻¹ : A)⟩

lemma Side.smul_pt {e e' : E} (he : S.i e = S.i e') {g : A}
    (hg : g ∈ closure (S.s (S.i e) : Set A)) :
    ((S.α e')⁻¹ * g * S.α e) • S.pt e = S.pt e' := by
  have h1 : ((S.α e')⁻¹ * g * S.α e) • S.pt e = ⟨S.i e, ((S.α e')⁻¹ : A)⟩ := by
    refine Sigma.ext rfl (heq_of_eq ?_)
    change (((S.α e')⁻¹ * g * S.α e * (S.α e)⁻¹ : A) : A ⧸ closure (S.s (S.i e) : Set A)) = _
    rw [QuotientGroup.eq]
    simpa [mul_assoc] using inv_mem hg
  rw [h1, Side.pt]
  generalize S.α e' = a
  rw [he]

lemma Side.glued_of_pt {e e' : E} (h : S.pt e = S.pt e') : S.Glued e e' := by
  have h1 : S.i e = S.i e' := congrArg Sigma.fst h
  refine ⟨h1, ?_⟩
  have h2 : S.pt e' = ⟨S.i e, ((S.α e')⁻¹ : A)⟩ := by
    rw [Side.pt]; generalize S.α e' = a; rw [h1]
  rw [h2] at h
  have h3 := eq_of_heq (Sigma.mk.inj h).2
  rw [QuotientGroup.eq] at h3
  simpa using inv_mem h3

/-- If everything fixes the point of an edge, the elements at its vertex generate. -/
lemma Side.closure_eq_top {e : E} (h : ∀ a : A, a • S.pt e = S.pt e) :
    closure (S.s (S.i e) : Set A) = ⊤ := by
  refine eq_top_iff.mpr fun g _ => ?_
  have h1 := eq_of_heq (Sigma.mk.inj (h ((S.α e)⁻¹ * g * S.α e))).2
  change (((S.α e)⁻¹ * g * S.α e * (S.α e)⁻¹ : A) : A ⧸ closure (S.s (S.i e) : Set A)) = _ at h1
  rw [QuotientGroup.eq] at h1
  simpa [mul_assoc] using inv_mem h1

end Cosets

/-- **The end of the folding.** -/
lemma St.terminal {n : ℕ} {E : Type u} [Fintype E] {S : Side A E} {T : Side B E} {e₀ e₁ : E}
    (h1 : S.w + T.w + Fintype.card E + 1 ≤ n) (h2 : Conn S T e₀)
    (h3 : ∀ (Ω : Type u) (φ : A →* Perm Ω) (ψ : B →* Perm Ω) (ω : E → Ω),
      S.Compat φ ω → T.Compat ψ ω → Fixed Ω φ ψ (ω e₀) (ω e₁))
    (hS : ∀ e e', S.Glued e e' → e = e') (hT : ∀ e e', T.Glued e e' → e = e') : Goal A B n := by
  classical
  have iS : Function.Injective S.pt := fun e e' h => hS _ _ (S.glued_of_pt h)
  have iT : Function.Injective T.pt := fun e e' h => hT _ _ (T.glued_of_pt h)
  let Ω : Type u := E ⊕ (S.Cosets ⊕ T.Cosets)
  let jS : S.Cosets ↪ Ω :=
    { toFun := fun x => if h : ∃ e, S.pt e = x then .inl h.choose else .inr (.inl x)
      inj' := fun x y hxy => by
        dsimp only at hxy
        split_ifs at hxy with hx hy
        · rw [← hx.choose_spec, ← hy.choose_spec, Sum.inl.inj hxy]
        · exact Sum.inl.inj (Sum.inr.inj hxy) }
  let jT : T.Cosets ↪ Ω :=
    { toFun := fun x => if h : ∃ e, T.pt e = x then .inl h.choose else .inr (.inr x)
      inj' := fun x y hxy => by
        dsimp only at hxy
        split_ifs at hxy with hx hy
        · rw [← hx.choose_spec, ← hy.choose_spec, Sum.inl.inj hxy]
        · exact Sum.inr.inj (Sum.inr.inj hxy) }
  have eS : ∀ e, jS (S.pt e) = .inl e := fun e => by
    have h : ∃ f, S.pt f = S.pt e := ⟨e, rfl⟩
    change (if h : ∃ f, S.pt f = S.pt e then _ else _) = _
    rw [dite_eq_left h, iS h.choose_spec]
  have eT : ∀ e, jT (T.pt e) = .inl e := fun e => by
    have h : ∃ f, T.pt f = T.pt e := ⟨e, rfl⟩
    change (if h : ∃ f, T.pt f = T.pt e then _ else _) = _
    rw [dite_eq_left h, iT h.choose_spec]
  let φ : A →* Perm Ω := (Perm.viaEmbeddingHom jS).comp (MulAction.toPermHom A S.Cosets)
  let ψ : B →* Perm Ω := (Perm.viaEmbeddingHom jT).comp (MulAction.toPermHom B T.Cosets)
  have hφ : ∀ a x, φ a (jS x) = jS (a • x) := fun a x => Perm.viaEmbedding_apply _ jS x
  have hψ : ∀ b x, ψ b (jT x) = jT (b • x) := fun b x => Perm.viaEmbedding_apply _ jT x
  obtain ⟨fA, fB⟩ := h3 Ω φ ψ Sum.inl
    (fun e e' he g hg => by rw [← eS e, hφ, S.smul_pt he hg, eS])
    (fun e e' he g hg => by rw [← eT e, hψ, T.smul_pt he hg, eT])
  have tA : closure (S.s (S.i e₀) : Set A) = ⊤ := S.closure_eq_top fun a => jS.injective (by
    rw [← hφ, eS, fA])
  have tB : closure (T.s (T.i e₀) : Set B) = ⊤ := T.closure_eq_top fun b => jT.injective (by
    rw [← hψ, eT, fB])
  have uS : ∀ e, S.i e = S.i e₀ → e = e₀ := fun e he => (hS e₀ e ⟨he.symm, by
    rw [tA]; trivial⟩).symm
  have uT : ∀ e, T.i e = T.i e₀ → e = e₀ := fun e he => (hT e₀ e ⟨he.symm, by
    rw [tB]; trivial⟩).symm
  obtain ⟨aI, aJ⟩ := h2 (· = S.i e₀) (· = T.i e₀)
    (fun e => ⟨fun h => by rw [uS e h], fun h => by rw [uT e h]⟩) rfl
  have cI : Fintype.card S.I = 1 := Fintype.card_eq_one_iff.mpr ⟨_, aI⟩
  have cJ : Fintype.card T.I = 1 := Fintype.card_eq_one_iff.mpr ⟨_, aJ⟩
  have cE : Fintype.card E = 1 := Fintype.card_eq_one_iff.mpr ⟨e₀, fun e => uS e (aI _)⟩
  have sI : ∑ x, (S.s x).card = (S.s (S.i e₀)).card :=
    Fintype.sum_eq_single _ fun x hx => absurd (aI x) hx
  have sJ : ∑ x, (T.s x).card = (T.s (T.i e₀)).card :=
    Fintype.sum_eq_single _ fun x hx => absurd (aJ x) hx
  refine ⟨_, _, tA, tB, ?_⟩
  rw [Side.w, Side.w, cI, cJ, cE, sI, sJ] at h1
  push_cast at h1
  omega

/-- Two edges with the same point on both sides can be replaced by one. -/
lemma exists_drop {n : ℕ} {E : Type u} [Fintype E] {S : Side A E} {T : Side B E} {e₀ e₁ : E}
    (h1 : S.w + T.w + Fintype.card E + 1 ≤ (n : ℤ) + 1) (h2 : Conn S T e₀)
    (h3 : ∀ (Ω : Type u) (φ : A →* Perm Ω) (ψ : B →* Perm Ω) (ω : E → Ω),
      S.Compat φ ω → T.Compat ψ ω → Fixed Ω φ ψ (ω e₀) (ω e₁))
    {e e' : E} (hne : e ≠ e') (gS : S.Glued e e') (gT : T.Glued e e') :
    ∃ (E' : Type u) (_ : Fintype E') (S' : Side A E') (T' : Side B E') (e₀' e₁' : E'),
      Fintype.card E' < Fintype.card E ∧ S'.w + T'.w + Fintype.card E' + 1 ≤ (n : ℤ) ∧
      Conn S' T' e₀' ∧ ∀ (Ω : Type u) (φ : A →* Perm Ω) (ψ : B →* Perm Ω) (ω : E' → Ω),
        S'.Compat φ ω → T'.Compat ψ ω → Fixed Ω φ ψ (ω e₀') (ω e₁') := by
  classical
  let E' := {f // f ≠ e'}
  let ρ : E → E' := fun f => if h : f = e' then ⟨e, hne⟩ else ⟨f, h⟩
  have hρ : ∀ f, (ρ f).1 = if f = e' then e else f := fun f => by simp only [ρ]; split_ifs <;> rfl
  have kS : ∀ f, S.Glued (ρ f).1 f := fun f => by
    rw [hρ]; split_ifs with h
    · rw [h]; exact gS
    · exact ⟨rfl, by rw [mul_inv_cancel]; exact one_mem _⟩
  have kT : ∀ f, T.Glued (ρ f).1 f := fun f => by
    rw [hρ]; split_ifs with h
    · rw [h]; exact gT
    · exact ⟨rfl, by rw [mul_inv_cancel]; exact one_mem _⟩
  have hcard : Fintype.card E' = Fintype.card E - 1 := by
    simp only [E']; rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq]
  have hpos : 0 < Fintype.card E := Fintype.card_pos_iff.mpr ⟨e⟩
  refine ⟨E', inferInstance, ⟨S.I, S.fin, S.i ∘ Subtype.val, S.α ∘ Subtype.val, S.s⟩,
    ⟨T.I, T.fin, T.i ∘ Subtype.val, T.α ∘ Subtype.val, T.s⟩, ρ e₀, ρ e₁, by omega, ?_, ?_,
    fun Ω φ ψ ω a b => h3 Ω φ ψ (ω ∘ ρ) (S.compat_comp _ ρ kS φ ω a) (T.compat_comp _ ρ kT ψ ω b)⟩
  · change S.w + T.w + _ + 1 ≤ _
    rw [hcard]; push_cast [Nat.cast_sub hpos]; linarith
  · intro f g hfg h0
    refine h2 f g (fun a => ?_) ?_
    · rw [← (kS a).1, ← (kT a).1]; exact hfg (ρ a)
    · rw [← (kS e₀).1]; exact h0

/-- **Folding.** -/
lemma St.fold {n : ℕ} : St A B n Fixed → Goal A B n := by
  rintro ⟨E, _, S, T, e₀, e₁, h1, h2, h3⟩
  induction hk : Fintype.card E using Nat.strong_induction_on generalizing E with
  | _ k ih =>
  subst hk
  by_cases hS : ∃ e e', S.Glued e e' ∧ e ≠ e'
  · obtain ⟨e, e', g, hne⟩ := hS
    obtain ⟨T', a1, a2, a3, π, hπ, hi⟩ := T.exists_glue e e'
    obtain ⟨E', _, S₂, T₂, c₀, c₁, hlt, b1, b2, b3⟩ := exists_drop (n := n) (S := S) (T := T')
      (e₀ := e₀) (e₁ := e₁) (by linarith) (h2.map π hπ hi)
      (fun Ω φ ψ ω a b => h3 Ω φ ψ ω a (a3 ψ ω b).1) hne g a2
    exact ih _ hlt E' _ S₂ T₂ c₀ c₁ b1 b2 b3 rfl
  by_cases hT : ∃ e e', T.Glued e e' ∧ e ≠ e'
  · obtain ⟨e, e', g, hne⟩ := hT
    obtain ⟨S', a1, a2, a3, π, hπ, hi⟩ := S.exists_glue e e'
    obtain ⟨E', _, S₂, T₂, c₀, c₁, hlt, b1, b2, b3⟩ := exists_drop (n := n) (S := S') (T := T)
      (e₀ := e₀) (e₁ := e₁) (by linarith) (h2.swap.map π hπ hi).swap
      (fun Ω φ ψ ω a b => h3 Ω φ ψ ω (a3 φ ω a).1 b) hne a2 g
    exact ih _ hlt E' _ S₂ T₂ c₀ c₁ b1 b2 b3 rfl
  push Not at hS hT
  exact St.terminal h1 h2 h3 hS hT

open Monoid in
/-- The second marked point moves by an element of the free product, at no cost. -/
lemma St.tails {n : ℕ} {Q : ∀ (Ω : Type u), (A →* Perm Ω) → (B →* Perm Ω) → Ω → Ω → Prop}
    (h : St A B n Q) (g : Coprod A B) :
    St A B n fun Ω φ ψ x y => ∃ z, Q Ω φ ψ x z ∧ y = Coprod.lift φ ψ g z := by
  induction g using Coprod.induction_on generalizing Q with
  | inl a => simpa using h.tail a
  | inr b => simpa using (h.swap.tail b).swap
  | mul g g' ih ih' =>
    refine (ih (ih' h)).mono ?_
    rintro Ω φ ψ x y ⟨z, ⟨z', hz', rfl⟩, rfl⟩
    exact ⟨z', hz', by rw [map_mul]; rfl⟩

open Monoid in
/-- **Grushko's theorem.** If a finite set generates the free product `A * B`, then `A` and `B` have
generating sets with together at most as many elements. -/
theorem grushko (S : Finset (Coprod A B)) (hS : closure (S : Set (Coprod A B)) = ⊤) :
    ∃ (X : Finset A) (Y : Finset B), closure (X : Set A) = ⊤ ∧ closure (Y : Set B) = ⊤ ∧
      X.card + Y.card ≤ S.card := by
  classical
  have key : ∀ S : Finset (Coprod A B), St A B S.card fun Ω φ ψ x y =>
      x = y ∧ ∀ g ∈ S, Coprod.lift φ ψ g x = x := fun S => by
    induction S using Finset.induction_on with
    | empty => exact St.start.mono fun Ω φ ψ x y h => ⟨h, by simp⟩
    | insert g S hg ih =>
      rw [Finset.card_insert_of_notMem hg]
      refine (ih.tails g).close.mono ?_
      rintro Ω φ ψ x y ⟨⟨z, ⟨rfl, h⟩, rfl⟩, h'⟩
      refine ⟨h', fun k hk => ?_⟩
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact h'.symm
      · exact h k hk
  refine ((key S).mono fun Ω φ ψ x y h => ?_).fold
  have hall : ∀ g, Coprod.lift φ ψ g x = x := fun g => by
    have hle : closure (S : Set (Coprod A B)) ≤
        (MulAction.stabilizer (Perm Ω) x).comap (Coprod.lift φ ψ) :=
      (closure_le _).mpr fun k hk => h.2 k hk
    rw [hS] at hle
    exact hle (Subgroup.mem_top g)
  exact ⟨fun a => by simpa using hall (Coprod.inl a), fun b => by simpa using hall (Coprod.inr b)⟩

end QOU.MassTheory.GrushkoFolding
