import QOU.MassTheory.GrushkoFolding
import QOU.MassTheory.NucleonCover

/-!
# The canonical nuclear word of `A` nucleons needs `2A + 1` colours

Let `W` be the canonical nuclear word of `A ≥ 1` nucleons with the averaged letters resolved to one
sign. `exists_coloring_of_rank`: the closure of `W` has a core colouring in a group `Γ` such that
every finite family of colours from which all colours of the strands follow, by the rule
`(x, y) ↦ x y⁻¹ x` of the crossings, has at least `2A + 1` elements.

**What it gives for the bridge number.** In a position of the link with `m` bridges the colours of
all arcs follow from those of the `m` bridges. So `m ≥ 2A + 1`. This last step is topology and is not
part of this file. `NuclearWordMeridians.meridians` turns the colouring into a bound on the number of
meridians that generate the group of the link.

**Why.** Each nucleon block has a colouring in which two quotients of colours do not commute
(`nucleon_coloring`), so they generate a group that one element does not generate. In the free
product of these `A` groups the colourings of the blocks fit together: at the crossing between two
blocks both strands have the same colour. The quotients of all colours generate the free product,
and by Grushko's theorem it needs `2A` generators.

-- Ref: [grushko1940] I. A. Grushko, *On the bases of a free product of groups*, Mat. Sb. 8 (1940).
-- Ref: [wada1992] M. Wada, *Group invariants of links*, Topology 31 (1992), 399-406.
-/

set_option autoImplicit false

namespace QOU.MassTheory.NuclearWordColourRank

open Subgroup QOU.MassTheory.CanonicalNuclearWordComponents QOU.MassTheory.NucleonCover
open QOU.MassTheory.GrushkoFolding Monoid

/-! ### Colourings of words on any number of strands -/

variable {Γ : Type} [Group Γ]

/-- A letter acts on the colours of the strands, as `crossing` does for three strands. -/
def cross (t : ℕ → Γ) (l : ℕ × Bool) : ℕ → Γ := fun p =>
  if p = l.1 then (if l.2 then t l.1 * (t (l.1 + 1))⁻¹ * t l.1 else t (l.1 + 1))
  else if p = l.1 + 1 then (if l.2 then t l.1 else t (l.1 + 1) * (t l.1)⁻¹ * t (l.1 + 1))
  else t p

/-- The colours at the top of the word come back at the bottom. -/
def IsWordColoring (w : List (ℕ × Bool)) (t : ℕ → Γ) : Prop := w.foldl cross t = t

/-- The colours that follow from those in `C` by the rule of the crossings. -/
inductive Follows (C : Set Γ) : Γ → Prop
  | mem {x : Γ} : x ∈ C → Follows C x
  | cross {x y : Γ} : Follows C x → Follows C y → Follows C (x * y⁻¹ * x)

/-- The canonical nuclear word with its averaged letters resolved to the sign `a`. -/
def resolvedWord (a : Bool) (fs : List Flavour) : List (ℕ × Bool) :=
  (signedWord fs).map fun x => (x.1, match x.2 with | .pos => true | .neg => false | .avg => a)

/-- The function with three given values at `s`, `s + 1`, `s + 2`. -/
def splice (t : ℕ → Γ) (s : ℕ) (T : Γ × Γ × Γ) : ℕ → Γ := fun p =>
  if p = s then T.1 else if p = s + 1 then T.2.1 else if p = s + 2 then T.2.2 else t p

omit [Group Γ] in
lemma splice_self (t : ℕ → Γ) (s : ℕ) : splice t s (t s, t (s + 1), t (s + 2)) = t := by
  funext p; simp only [splice]; split_ifs <;> simp_all

lemma cross_splice (t : ℕ → Γ) (s : ℕ) (T : Γ × Γ × Γ) (l : ℕ × Bool) (hl : l.1 ≤ 1) :
    cross (splice t s T) (l.1 + s, l.2) = splice t s (crossing T l) := by
  obtain ⟨g, b⟩ := l
  obtain ⟨x, y, z⟩ := T
  have h : g = 0 ∨ g = 1 := by simp at hl; omega
  have e4 : 1 + s = s + 1 := by omega
  rcases h with rfl | rfl <;> cases b <;> funext p <;>
    by_cases h1 : p = s <;> by_cases h2 : p = s + 1 <;> by_cases h3 : p = s + 2 <;>
    first
    | omega
    | simp [cross, splice, crossing, h1, h2, h3, e4, Nat.add_assoc]

lemma foldl_splice (t : ℕ → Γ) (s : ℕ) (w : List (ℕ × Bool)) (hw : ∀ l ∈ w, l.1 ≤ 1)
    (T : Γ × Γ × Γ) :
    (w.map fun l => (l.1 + s, l.2)).foldl cross (splice t s T) = splice t s (w.foldl crossing T) := by
  induction w generalizing T with
  | nil => rfl
  | cons l w ih =>
    rw [List.map_cons, List.foldl_cons, List.foldl_cons, cross_splice t s T l (hw l (by simp))]
    exact ih (fun l' h => hw l' (by simp [h])) _

lemma block_le (a : Bool) (f : Flavour) : ∀ l ∈ blockLetters a f, l.1 ≤ 1 := by
  cases a <;> cases f <;> decide

/-- The colours of the blocks fit together to a colouring of the word. -/
lemma isWordColoring_of_blocks (a : Bool) (t : ℕ → Γ) (fs : List Flavour)
    (h1 : ∀ k (hk : k < fs.length),
      IsColoring (blockLetters a fs[k]) (t (3 * k), t (3 * k + 1), t (3 * k + 2)))
    (h2 : ∀ k, k + 1 < fs.length → t (3 * k + 2) = t (3 * k + 3)) :
    IsWordColoring (resolvedWord a fs) t := by
  let R : ℕ × Kind → ℕ × Bool := fun x =>
    (x.1, match x.2 with | .pos => true | .neg => false | .avg => a)
  have hb : ∀ f k, IsColoring (blockLetters a f) (t (3 * k), t (3 * k + 1), t (3 * k + 2)) →
      (((block f).map fun x => (x.1 + 3 * k, x.2)).map R).foldl cross t = t := fun f k h => by
    have e : ((block f).map fun x => (x.1 + 3 * k, x.2)).map R =
        (blockLetters a f).map fun l => (l.1 + 3 * k, l.2) := by
      simp only [blockLetters, List.map_map]; rfl
    have := foldl_splice t (3 * k) (blockLetters a f) (block_le a f)
      (t (3 * k), t (3 * k + 1), t (3 * k + 2))
    rw [h, splice_self] at this
    rw [e]; exact this
  have hi : ∀ k b, t (3 * k + 2) = t (3 * k + 3) → cross t (3 * k + 2, b) = t := fun k b h => by
    funext p
    simp only [cross]
    split_ifs with h3 h4 h5 h6
    · rw [h3, ← h]; group
    · rw [h3, ← h]
    · rw [h5, ← h]
    · rw [h5, ← h]; group
    · rfl
  have key : ∀ (fs : List Flavour) (f : Flavour) (k : ℕ),
      (∀ j (hj : j < (f :: fs).length), IsColoring (blockLetters a (f :: fs)[j])
        (t (3 * (k + j)), t (3 * (k + j) + 1), t (3 * (k + j) + 2))) →
      (∀ j, j + 1 < (f :: fs).length → t (3 * (k + j) + 2) = t (3 * (k + j) + 3)) →
      ((signedWord.go f fs k).map R).foldl cross t = t := fun fs => by
    induction fs with
    | nil => exact fun f k g1 _ => hb f k (g1 0 (Nat.succ_pos _))
    | cons f' fs ih =>
      intro f k g1 g2
      rw [signedWord.go, List.map_append, List.map_append, List.foldl_append, List.foldl_append,
        hb f k (g1 0 (Nat.succ_pos _))]
      have : ([(3 * k + 2, interface f f')].map R).foldl cross t = t :=
        hi k _ (by simpa using g2 0 (by simp))
      rw [this]
      refine ih f' (k + 1) (fun j hj => ?_) fun j hj => ?_
      · have := g1 (j + 1) (by simpa using hj)
        rw [show k + (j + 1) = k + 1 + j by omega] at this
        simpa using this
      · have := g2 (j + 1) (by simpa using hj)
        rwa [show k + (j + 1) = k + 1 + j by omega] at this
  cases fs with
  | nil => rfl
  | cons f fs =>
    exact key fs f 0 (fun j hj => by simpa using h1 j hj) fun j hj => by simpa using h2 j hj

/-! ### Translated and mapped colourings -/

lemma crossing_mul (g : Γ) (T : Γ × Γ × Γ) (l : ℕ × Bool) :
    crossing (g * T.1, g * T.2.1, g * T.2.2) l =
      (g * (crossing T l).1, g * (crossing T l).2.1, g * (crossing T l).2.2) := by
  obtain ⟨k, b⟩ := l
  rcases k with _ | k <;> cases b <;> simp only [crossing, Prod.mk.injEq, and_true, true_and] <;>
    group

lemma IsColoring.mul {w : List (ℕ × Bool)} {T : Γ × Γ × Γ} (h : IsColoring w T) (g : Γ) :
    IsColoring w (g * T.1, g * T.2.1, g * T.2.2) := by
  have : ∀ (w : List (ℕ × Bool)) (T : Γ × Γ × Γ),
      w.foldl crossing (g * T.1, g * T.2.1, g * T.2.2) =
        (g * (w.foldl crossing T).1, g * (w.foldl crossing T).2.1,
          g * (w.foldl crossing T).2.2) := fun w => by
    induction w with
    | nil => exact fun _ => rfl
    | cons l w ih => exact fun T => by rw [List.foldl_cons, crossing_mul, ih]; rfl
  rw [IsColoring, this, h]

lemma foldl_map {Δ : Type} [Group Δ] (φ : Γ →* Δ) (w : List (ℕ × Bool)) (T : Γ × Γ × Γ) :
    w.foldl crossing (φ T.1, φ T.2.1, φ T.2.2) =
      (φ (w.foldl crossing T).1, φ (w.foldl crossing T).2.1, φ (w.foldl crossing T).2.2) := by
  induction w generalizing T with
  | nil => rfl
  | cons l w ih =>
    have : crossing (φ T.1, φ T.2.1, φ T.2.2) l =
        (φ (crossing T l).1, φ (crossing T l).2.1, φ (crossing T l).2.2) := by
      obtain ⟨k, b⟩ := l
      rcases k with _ | k <;> cases b <;> simp [crossing]
    rw [List.foldl_cons, this, ih]; rfl

lemma IsColoring.map {Δ : Type} [Group Δ] {w : List (ℕ × Bool)} {T : Γ × Γ × Γ}
    (h : IsColoring w T) (φ : Γ →* Δ) : IsColoring w (φ T.1, φ T.2.1, φ T.2.2) := by
  rw [IsColoring, foldl_map, h]

/-! ### Ranks -/

/-- Every finite generating family has at least `n` elements. -/
def NeedsGenerators (Γ : Type) [Group Γ] (n : ℕ) : Prop :=
  ∀ S : Multiset Γ, closure {g | g ∈ S} = ⊤ → n ≤ S.card

lemma NeedsGenerators.coprod {Δ : Type} [Group Δ] {m n : ℕ} (h : NeedsGenerators Γ m)
    (h' : NeedsGenerators Δ n) : NeedsGenerators (Coprod Γ Δ) (m + n) := fun S hS => by
  obtain ⟨X, Y, hX, hY, hle⟩ := grushko S hS
  exact (Nat.add_le_add (h X hX) (h' Y hY)).trans hle

/-- A group with two elements that do not commute needs two generators. -/
lemma needsGenerators_two {x y : Γ} (h : x * y ≠ y * x) : NeedsGenerators Γ 2 := fun S hS => by
  by_contra! hc
  have hs : ∀ a ∈ S, ∀ b ∈ S, a = b := fun a ha b hb => by
    have h0 : 0 < S.card := Multiset.card_pos_iff_exists_mem.mpr ⟨a, ha⟩
    obtain ⟨g, rfl⟩ := Multiset.card_eq_one.mp (show S.card = 1 by omega)
    rw [Multiset.mem_singleton.mp ha, Multiset.mem_singleton.mp hb]
  have hcomm : {g | g ∈ S}.Pairwise Commute := fun a ha b hb hne => absurd (hs a ha b hb) hne
  have := Subgroup.isMulCommutative_closure hcomm
  have hx : x ∈ closure {g | g ∈ S} := hS ▸ mem_top x
  have hy : y ∈ closure {g | g ∈ S} := hS ▸ mem_top y
  exact h (congrArg Subtype.val (this.is_comm.comm ⟨x, hx⟩ ⟨y, hy⟩))

/-- **The colouring of one block**, with first colour `1` and in the group that the colours
generate. -/
lemma exists_block_coloring (a : Bool) (f : Flavour) : ∃ (Γ : Type) (_ : Group Γ) (x y : Γ),
    IsColoring (blockLetters a f) (1, x, y) ∧ closure {x, y} = ⊤ ∧ NeedsGenerators Γ 2 := by
  obtain ⟨Γ, _, T, hT, hne⟩ := nucleon_coloring a f
  have h1 := IsColoring.mul hT T.1⁻¹
  rw [inv_mul_cancel] at h1
  set x := T.1⁻¹ * T.2.1
  set y := T.1⁻¹ * T.2.2
  let K : Subgroup Γ := closure {x, y}
  let x' : K := ⟨x, subset_closure (by simp)⟩
  let y' : K := ⟨y, subset_closure (by simp)⟩
  refine ⟨K, inferInstance, x', y', ?_, ?_, needsGenerators_two (x := x') (y := y')
    fun h => hne (congrArg Subtype.val h)⟩
  · have h2 := foldl_map K.subtype (blockLetters a f) (1, x', y')
    have h3 : (blockLetters a f).foldl crossing (1, x, y) = (1, x, y) := h1
    have h4 : (K.subtype 1, K.subtype x', K.subtype y') = (1, x, y) := rfl
    rw [h4, h3] at h2
    have inj := K.subtype_injective
    refine Prod.ext (inj ?_) (Prod.ext (inj ?_) (inj ?_))
    · exact (congrArg Prod.fst h2).symm
    · exact (congrArg (fun p => p.2.1) h2).symm
    · exact (congrArg (fun p => p.2.2) h2).symm
  · have := closure_closure_coe_preimage (k := ({x, y} : Set Γ))
    rw [← this]
    congr 1
    ext z
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_preimage, x', y', Subtype.ext_iff]

/-- **The colouring of the chain** in the free product of the groups of the blocks. -/
lemma exists_chain_coloring (a : Bool) (fs : List Flavour) :
    ∃ (Γ : Type) (_ : Group Γ) (t : ℕ → Γ), t 0 = 1 ∧ NeedsGenerators Γ (2 * fs.length) ∧
      closure (t '' Set.Iio (3 * fs.length)) = ⊤ ∧
      (∀ k (hk : k < fs.length),
        IsColoring (blockLetters a fs[k]) (t (3 * k), t (3 * k + 1), t (3 * k + 2))) ∧
      ∀ k, k + 1 < fs.length → t (3 * k + 2) = t (3 * k + 3) := by
  induction fs with
  | nil =>
    exact ⟨Unit, inferInstance, fun _ => 1, rfl, fun _ _ => Nat.zero_le _,
      Subsingleton.elim _ _, fun k hk => absurd hk (by simp), fun k hk => absurd hk (by simp)⟩
  | cons f fs ih =>
    obtain ⟨Δ, _, x, y, hc, hg, hn⟩ := exists_block_coloring a f
    obtain ⟨Γ, _, t, h0, ht, hgen, h1, h2⟩ := ih
    let i : Δ →* Coprod Δ Γ := Coprod.inl
    let j : Γ →* Coprod Δ Γ := Coprod.inr
    let t' : ℕ → Coprod Δ Γ := fun p =>
      if p = 0 then 1 else if p = 1 then i x else if p = 2 then i y else i y * j (t (p - 3))
    have e : ∀ p, t' (p + 3) = i y * j (t p) := fun p => by simp [t']
    refine ⟨Coprod Δ Γ, inferInstance, t', rfl, ?_, ?_, fun k hk => ?_, fun k hk => ?_⟩
    · rw [List.length_cons, show 2 * (fs.length + 1) = 2 + 2 * fs.length by omega]
      exact hn.coprod ht
    · set N := closure (t' '' Set.Iio (3 * (f :: fs).length))
      have m : ∀ p < 3 * (f :: fs).length, t' p ∈ N := fun p hp => subset_closure ⟨p, hp, rfl⟩
      have hl : (f :: fs).length = fs.length + 1 := rfl
      have mx : i x ∈ N := m 1 (by omega)
      have my : i y ∈ N := m 2 (by omega)
      have hi : ∀ d, i d ∈ N := fun d => by
        have : closure {x, y} ≤ N.comap i := (closure_le _).mpr (by
          rintro z (rfl | rfl); exacts [mx, my])
        rw [hg] at this; exact this (mem_top d)
      have hj : ∀ d, j d ∈ N := fun d => by
        have : closure (t '' Set.Iio (3 * fs.length)) ≤ N.comap j := (closure_le _).mpr (by
          rintro _ ⟨p, hp, rfl⟩
          have hp' : p < 3 * fs.length := hp
          have := m (p + 3) (by omega)
          rw [e] at this
          exact (N.mul_mem_cancel_left my).mp this)
        rw [hgen] at this; exact this (mem_top d)
      refine eq_top_iff.mpr fun g _ => ?_
      induction g using Coprod.induction_on with
      | inl d => exact hi d
      | inr d => exact hj d
      | mul g g' h h' => exact mul_mem (h trivial) (h' trivial)
    · cases k with
      | zero =>
        have := IsColoring.map hc i
        simpa [t'] using this
      | succ k =>
        have := IsColoring.mul (IsColoring.map (h1 k (by simpa using hk)) j) (i y)
        rw [show 3 * (k + 1) = 3 * k + 3 by omega, show 3 * k + 3 + 1 = 3 * k + 1 + 3 by omega,
          show 3 * k + 3 + 2 = 3 * k + 2 + 3 by omega, e, e, e]
        simpa using this
    · cases k with
      | zero => simp [t', h0]
      | succ k =>
        rw [show 3 * (k + 1) + 2 = 3 * k + 2 + 3 by omega,
          show 3 * (k + 1) + 3 = 3 * k + 3 + 3 by omega, e, e, h2 k (by simpa using hk)]

/-- The quotients of all colours that follow from `C` are generated by those of `C`. -/
lemma Follows.mem_closure {C : Set Γ} {c x : Γ} (h : Follows C x) :
    c⁻¹ * x ∈ closure ((fun y => c⁻¹ * y) '' C) := by
  induction h with
  | mem h => exact subset_closure ⟨_, h, rfl⟩
  | @cross x y _ _ hx hy =>
    have : c⁻¹ * (x * y⁻¹ * x) = c⁻¹ * x * (c⁻¹ * y)⁻¹ * (c⁻¹ * x) := by group
    rw [this]
    exact mul_mem (mul_mem hx (inv_mem hy)) hx

/-- **The closure of the canonical nuclear word of `A` nucleons needs `2A + 1` colours.** -/
theorem exists_coloring_of_rank (a : Bool) (fs : List Flavour) (hfs : fs ≠ []) :
    ∃ (Γ : Type) (_ : Group Γ) (t : ℕ → Γ), IsWordColoring (resolvedWord a fs) t ∧
      ∀ C : Multiset Γ, (∀ p < 3 * fs.length, Follows {g | g ∈ C} (t p)) →
        2 * fs.length + 1 ≤ C.card := by
  obtain ⟨Γ, _, t, h0, hn, hgen, h1, h2⟩ := exists_chain_coloring a fs
  refine ⟨Γ, _, t, isWordColoring_of_blocks a t fs h1 h2, fun C hC => ?_⟩
  have hpos : 0 < fs.length := List.length_pos_iff.mpr hfs
  obtain ⟨c, hc⟩ : ∃ c, c ∈ C := by
    have : ∀ x : Γ, Follows {g | g ∈ C} x → ∃ c, c ∈ C := fun x h => by
      induction h with
      | mem h => exact ⟨_, h⟩
      | cross _ _ h _ => exact h
    exact this _ (hC 0 (by omega))
  obtain ⟨C, rfl⟩ := Multiset.exists_cons_of_mem hc
  have hS : closure {g | g ∈ C.map fun y => c⁻¹ * y} = ⊤ := by
    have hle : closure ((fun y => c⁻¹ * y) '' {g | g ∈ c ::ₘ C}) ≤
        closure {g | g ∈ C.map fun y => c⁻¹ * y} := by
      refine (closure_le _).mpr ?_
      rintro _ ⟨y, hy, rfl⟩
      rcases Multiset.mem_cons.mp hy with rfl | hy
      · simp
      · exact subset_closure (Multiset.mem_map.mpr ⟨y, hy, rfl⟩)
    have hq : ∀ p < 3 * fs.length, c⁻¹ * t p ∈ closure {g | g ∈ C.map fun y => c⁻¹ * y} :=
      fun p hp => hle (hC p hp).mem_closure
    have hc' : c⁻¹ ∈ closure {g | g ∈ C.map fun y => c⁻¹ * y} := by simpa [h0] using hq 0 (by omega)
    refine eq_top_iff.mpr (hgen ▸ (closure_le _).mpr ?_)
    rintro _ ⟨p, hp, rfl⟩
    exact (Subgroup.mul_mem_cancel_left _ hc').mp (hq p hp)
  have h3 := hn _ hS
  rw [Multiset.card_map] at h3
  rw [Multiset.card_cons]
  omega

end QOU.MassTheory.NuclearWordColourRank
