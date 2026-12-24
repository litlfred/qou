import Mathlib.Data.Finset.Lattice.Fold

/-!
# Stage `T0`: the causal coverage on prefix lattices of traces

In a trace monoid `M(Σ, I)` the prefixes of a trace `w` form a finite distributive lattice `↓w`
(cited: Birkhoff 1937, Nielsen–Plotkin–Winskel 1981, Diekert 1990). This file is the lattice
core of `prop:trace-prefix-causal-site`. It works in any distributive lattice `α` with a least
element `⊥` (the empty trace); finiteness is not used.

1. `PrefixSieve w`: a sieve on `w`, a down-closed set of elements below `w`. It *covers* `w` when it
   contains finitely many elements whose join is `w` (`PrefixSieve.Covers`).
2. The three coverage axioms: the maximal sieve covers (`covers_top`); covers are stable under
   pullback along `v ≤ w` (`covers_pullback`, which is distributivity); covers are local
   (`covers_trans`).
3. `PrefixPresheaf`: a presheaf of types on the order (restriction maps along `≤`).
   `IsJoinSheaf`: unique gluing for every finite family `(u i)_{i ∈ s}` with `⋁ u i = w`.
4. `isJoinSheaf_iff`: a presheaf is a sheaf for finite join covers iff `F ⊥` has exactly one
   element and `F (a ⊔ b)` is the fibre product `F a ×_{F (a ⊓ b)} F b`. The reduction is an
   induction on the number of pieces that uses `(⋁_{i ∈ s} u i) ⊓ u a = ⋁_{i ∈ s} (u a ⊓ u i)`.

This is qou's own wrapper, not Mathlib's `Sieve` / `GrothendieckTopology`. No ring, no `classical`,
no `sorry`, no axioms; the coverage lemmas take `[DecidableEq α]` (for `Finset.image` and `∪`).
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0PrefixCausalSite

universe u v

/-! ## The coverage -/

section Coverage

variable {α : Type u} [DistribLattice α] [OrderBot α]

/-- A sieve on `w` in the prefix order: a set of elements below `w`, closed downwards. -/
structure PrefixSieve (w : α) where
  /-- The elements of the sieve. -/
  carrier : Set α
  /-- Every element of the sieve lies below `w`. -/
  le_of_mem : ∀ {x : α}, x ∈ carrier → x ≤ w
  /-- The sieve is closed downwards. -/
  down_closed : ∀ {x y : α}, y ≤ x → x ∈ carrier → y ∈ carrier

namespace PrefixSieve

variable {w : α}

/-- `S` covers `w` when it contains finitely many elements whose join is `w`. -/
def Covers (S : PrefixSieve w) : Prop :=
  ∃ s : Finset α, (∀ x ∈ s, x ∈ S.carrier) ∧ s.sup id = w

/-- The maximal sieve on `w`: everything below `w`. -/
def top (w : α) : PrefixSieve w where
  carrier := {x | x ≤ w}
  le_of_mem h := h
  down_closed hyx hx := le_trans hyx hx

/-- The pullback of a sieve on `w` along `v ≤ w`: its elements that lie below `v`. -/
def pullback (S : PrefixSieve w) {v : α} (_ : v ≤ w) : PrefixSieve v where
  carrier := {x | x ∈ S.carrier ∧ x ≤ v}
  le_of_mem h := h.2
  down_closed hyx hx := ⟨S.down_closed hyx hx.1, le_trans hyx hx.2⟩

/-- **Axiom 1 (maximality).** The maximal sieve covers: `w` alone has join `w`. -/
theorem covers_top (w : α) : (top w).Covers := by
  refine ⟨{w}, ?_, ?_⟩
  · intro x hx
    rw [Finset.mem_singleton.mp hx]
    exact le_refl w
  · rw [Finset.sup_singleton]
    rfl

/-- **Axiom 2 (pullback stability).** If `⋁ xᵢ = w` with every `xᵢ ∈ S` and `v ≤ w`, then the
meets `xᵢ ⊓ v` lie in the pulled-back sieve and `⋁ (xᵢ ⊓ v) = (⋁ xᵢ) ⊓ v = w ⊓ v = v`. The middle
equality is distributivity. -/
theorem covers_pullback [DecidableEq α] {S : PrefixSieve w} (hS : S.Covers) {v : α}
    (hv : v ≤ w) : (S.pullback hv).Covers := by
  obtain ⟨s, hsS, hsw⟩ := hS
  refine ⟨s.image (· ⊓ v), ?_, ?_⟩
  · intro x hx
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hx
    exact ⟨S.down_closed inf_le_left (hsS t ht), inf_le_right⟩
  · rw [Finset.sup_image]
    calc s.sup (id ∘ fun x => x ⊓ v) = s.sup (fun x => id x ⊓ v) := rfl
      _ = s.sup id ⊓ v := (Finset.sup_inf_distrib_right s id v).symm
      _ = v := by rw [hsw]; exact inf_eq_right.mpr hv

/-- **Axiom 3 (local character).** If `S` covers `w` and a sieve `R` covers each element of `S`
after pullback, then `R` covers `w`: the union of the finite covers of the pieces is a finite
subset of `R` whose join is the join of the pieces. -/
theorem covers_trans [DecidableEq α] {S R : PrefixSieve w} (hS : S.Covers)
    (hR : ∀ {x : α} (hx : x ∈ S.carrier), (R.pullback (S.le_of_mem hx)).Covers) :
    R.Covers := by
  obtain ⟨s, hsS, hsw⟩ := hS
  have key : ∀ t : Finset α, (∀ x ∈ t, x ∈ S.carrier) →
      ∃ r : Finset α, (∀ y ∈ r, y ∈ R.carrier) ∧ r.sup id = t.sup id := by
    intro t
    induction t using Finset.cons_induction with
    | empty => intro _; exact ⟨∅, fun y hy => absurd hy (Finset.notMem_empty y), rfl⟩
    | cons a t hat ih =>
      intro ht
      obtain ⟨r₁, hr₁, hr₁a⟩ := hR (ht a (Finset.mem_cons_self a t))
      obtain ⟨r₂, hr₂, hr₂t⟩ := ih (fun x hx => ht x (Finset.mem_cons_of_mem hx))
      refine ⟨r₁ ∪ r₂, ?_, ?_⟩
      · intro y hy
        rcases Finset.mem_union.mp hy with hy | hy
        · exact (hr₁ y hy).1
        · exact hr₂ y hy
      · rw [Finset.sup_union, Finset.sup_cons, hr₁a, hr₂t]
        rfl
  obtain ⟨r, hr, hrs⟩ := key s hsS
  exact ⟨r, hr, hrs.trans hsw⟩

end PrefixSieve

end Coverage

/-! ## Presheaves and the sheaf condition -/

/-- A presheaf of types on a preorder: a type `obj a` for each `a`, and restriction maps
`obj b → obj a` for `a ≤ b`, functorial. -/
structure PrefixPresheaf (α : Type u) [Preorder α] where
  /-- The sections over `a`. -/
  obj : α → Type v
  /-- Restriction along `a ≤ b`. -/
  res : ∀ {a b : α}, a ≤ b → obj b → obj a
  /-- Restricting along `a ≤ a` does nothing. -/
  res_refl : ∀ {a : α} (x : obj a), res (le_refl a) x = x
  /-- Restricting twice is restricting once. -/
  res_res : ∀ {a b c : α} (hab : a ≤ b) (hbc : b ≤ c) (x : obj c),
    res hab (res hbc x) = res (le_trans hab hbc) x

namespace PrefixPresheaf

variable {α : Type u} [DistribLattice α] [OrderBot α]
variable (F : PrefixPresheaf.{u, v} α)

/-- Each piece of a family lies below the join of the family. -/
theorem le_of_sup_eq {ι : Type} {s : Finset ι} {f : ι → α} {w : α} (hw : s.sup f = w)
    {i : ι} (hi : i ∈ s) : f i ≤ w :=
  hw ▸ Finset.le_sup hi

/-- A family of sections `x i` over `f i` (`i ∈ s`) that agree on every overlap `f i ⊓ f j`. -/
def Compatible {ι : Type} (s : Finset ι) (f : ι → α) (x : ∀ i ∈ s, F.obj (f i)) : Prop :=
  ∀ i (hi : i ∈ s) j (hj : j ∈ s),
    F.res (inf_le_left : f i ⊓ f j ≤ f i) (x i hi) = F.res (inf_le_right : f i ⊓ f j ≤ f j) (x j hj)

/-- Every compatible family on the cover `(f i)_{i ∈ s}` of `w = ⋁ f i` has exactly one
amalgamation over `w`. -/
def GluesUniquely {ι : Type} (s : Finset ι) (f : ι → α) (w : α) (hw : s.sup f = w) : Prop :=
  ∀ x : (∀ i ∈ s, F.obj (f i)), F.Compatible s f x →
    ∃! y : F.obj w, ∀ i (hi : i ∈ s), F.res (le_of_sup_eq hw hi) y = x i hi

/-- `F` is a sheaf for the coverage by finite joins. -/
def IsJoinSheaf : Prop :=
  ∀ (ι : Type) (s : Finset ι) (f : ι → α) (w : α) (hw : s.sup f = w), F.GluesUniquely s f w hw

/-- `F ⊥` has exactly one element: the unique initial state. -/
def UniqueInitial : Prop :=
  ∃ y : F.obj ⊥, ∀ z : F.obj ⊥, z = y

/-- Binary gluing: if `a ⊔ b = w`, then `F w` is the fibre product `F a ×_{F (a ⊓ b)} F b`. -/
def BinaryGluing : Prop :=
  ∀ (a b w : α) (h : a ⊔ b = w) (xa : F.obj a) (xb : F.obj b),
    F.res (inf_le_left : a ⊓ b ≤ a) xa = F.res (inf_le_right : a ⊓ b ≤ b) xb →
    ∃! y : F.obj w, F.res (le_sup_left.trans h.le) y = xa ∧ F.res (le_sup_right.trans h.le) y = xb

/-- A sheaf for finite joins has a unique initial state: the empty family covers `⊥`. -/
theorem uniqueInitial_of_isJoinSheaf (hF : F.IsJoinSheaf) : F.UniqueInitial := by
  obtain ⟨y, _, huniq⟩ := hF Empty ∅ (fun e => nomatch e) ⊥ Finset.sup_empty
    (fun i => nomatch i) (fun i => nomatch i)
  exact ⟨y, fun z => huniq z (fun i => nomatch i)⟩

/-- A sheaf for finite joins glues two pieces. -/
theorem binaryGluing_of_isJoinSheaf (hF : F.IsJoinSheaf) : F.BinaryGluing := by
  intro a b w h xa xb hab
  let f : Bool → α := fun i => cond i a b
  have hw : ({true, false} : Finset Bool).sup f = w := by
    rw [Finset.sup_insert, Finset.sup_singleton]
    exact h
  let x : ∀ i ∈ ({true, false} : Finset Bool), F.obj (f i) :=
    fun i _ => Bool.rec (motive := fun i => F.obj (f i)) xb xa i
  have hx : F.Compatible {true, false} f x := by
    intro i hi j hj
    cases i <;> cases j
    · rfl
    · have hba := congrArg (F.res ((inf_comm b a).le : b ⊓ a ≤ a ⊓ b)) hab
      rw [F.res_res, F.res_res] at hba
      exact hba.symm
    · exact hab
    · rfl
  obtain ⟨y, hy, huniq⟩ := hF Bool {true, false} f w hw x hx
  refine ⟨y, ⟨hy true (by simp), hy false (by simp)⟩, ?_⟩
  rintro z ⟨hz₁, hz₂⟩
  refine huniq z ?_
  intro i hi
  cases i
  · exact hz₂
  · exact hz₁

/-- **Cover reduction.** A unique initial state and binary gluing give unique gluing for every
finite join cover. Induction on the cover: for `w = f a ⊔ ⋁_{i ∈ s} f i`, glue the pieces in `s`
first; the result agrees with the section over `f a` on `f a ⊓ ⋁_{i ∈ s} f i`, because that meet is
`⋁_{i ∈ s} (f a ⊓ f i)` (distributivity) and a section over it is determined by its restrictions
to these smaller pieces (the induction hypothesis again); then glue the two by binary gluing. -/
theorem isJoinSheaf_of_binaryGluing (h₀ : F.UniqueInitial) (h₂ : F.BinaryGluing) :
    F.IsJoinSheaf := by
  intro ι s
  induction s using Finset.cons_induction with
  | empty =>
    intro f w hw x _
    rw [Finset.sup_empty] at hw
    subst hw
    obtain ⟨y, hy⟩ := h₀
    exact ⟨y, fun i hi => absurd hi (Finset.notMem_empty i), fun z _ => hy z⟩
  | cons a s ha ih =>
    intro f w hw x hx
    have hw' : f a ⊔ s.sup f = w := (Finset.sup_cons ha).symm.trans hw
    -- the pieces in `s`, glued by the induction hypothesis
    let xs : ∀ i ∈ s, F.obj (f i) := fun i hi => x i (Finset.mem_cons_of_mem hi)
    have hxs : F.Compatible s f xs := fun i hi j hj =>
      hx i (Finset.mem_cons_of_mem hi) j (Finset.mem_cons_of_mem hj)
    obtain ⟨ys, hys, hysu⟩ := ih f (s.sup f) rfl xs hxs
    let xa : F.obj (f a) := x a (Finset.mem_cons_self a s)
    -- the overlap `f a ⊓ ⋁ f i` is covered by the meets `f a ⊓ f i`
    let g : ι → α := fun i => f a ⊓ f i
    have hg : s.sup g = f a ⊓ s.sup f := (Finset.sup_inf_distrib_left s f (f a)).symm
    let xg : ∀ i ∈ s, F.obj (g i) := fun i _ => F.res (inf_le_left : f a ⊓ f i ≤ f a) xa
    have hxg : F.Compatible s g xg := by
      intro i _ j _
      simp only [xg, F.res_res]
    obtain ⟨_, _, hgu⟩ := ih g (f a ⊓ s.sup f) hg xg hxg
    have hagree : F.res (inf_le_left : f a ⊓ s.sup f ≤ f a) xa
        = F.res (inf_le_right : f a ⊓ s.sup f ≤ s.sup f) ys := by
      refine (hgu _ ?_).trans (hgu _ ?_).symm
      · intro i hi
        simp only [xg, F.res_res]
      · intro i hi
        rw [F.res_res]
        calc F.res (le_trans (le_of_sup_eq hg hi) inf_le_right) ys
            = F.res (inf_le_right : f a ⊓ f i ≤ f i)
                (F.res (le_of_sup_eq (rfl : s.sup f = s.sup f) hi) ys) := (F.res_res _ _ ys).symm
          _ = F.res (inf_le_right : f a ⊓ f i ≤ f i) (x i (Finset.mem_cons_of_mem hi)) := by
                rw [hys i hi]
          _ = F.res (inf_le_left : f a ⊓ f i ≤ f a) xa :=
                (hx a (Finset.mem_cons_self a s) i (Finset.mem_cons_of_mem hi)).symm
    -- glue `xa` and `ys` along the overlap
    obtain ⟨y, ⟨hy₁, hy₂⟩, hyu⟩ := h₂ (f a) (s.sup f) w hw' xa ys hagree
    refine ⟨y, ?_, ?_⟩
    · intro i hi
      rcases Finset.mem_cons.mp hi with rfl | hi'
      · exact hy₁
      · calc F.res (le_of_sup_eq hw hi) y
            = F.res (le_of_sup_eq (rfl : s.sup f = s.sup f) hi')
                (F.res (le_sup_right.trans hw'.le) y) := (F.res_res _ _ y).symm
          _ = F.res (le_of_sup_eq (rfl : s.sup f = s.sup f) hi') ys := by rw [hy₂]
          _ = x i hi := hys i hi'
    · intro z hz
      refine hyu z ⟨hz a (Finset.mem_cons_self a s), ?_⟩
      refine hysu _ ?_
      intro i hi
      rw [F.res_res]
      exact hz i (Finset.mem_cons_of_mem hi)

/-- **The sheaf condition for the causal coverage, reduced.** A presheaf on a distributive lattice
is a sheaf for finite join covers iff it has a unique initial state and glues two pieces. -/
theorem isJoinSheaf_iff : F.IsJoinSheaf ↔ F.UniqueInitial ∧ F.BinaryGluing :=
  ⟨fun hF => ⟨F.uniqueInitial_of_isJoinSheaf hF, F.binaryGluing_of_isJoinSheaf hF⟩,
    fun h => F.isJoinSheaf_of_binaryGluing h.1 h.2⟩

end PrefixPresheaf

end QOU.PreTranscription.T0PrefixCausalSite
