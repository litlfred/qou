import MathlibExt.Electrical.StellarAll

/-!
# The infinite Kennelly stellar tower of a triangulated network

A share rule that can be iterated forever on any triangulated network. Let `N(a, b)` be the number
of triangles of `T` on the side `ab`. Each triangle moves

  `w t = ½ · min over its three sides e of c(e) / N(e)`

into its Kennelly star. Then every side gives away at most half its conductance
(`share_le_half`), so all old sides stay positive, the new spokes `3 w t` are positive, and the
refined triangulation (each triangle `abc` replaced by `abu, bcu, cau`) satisfies the same
hypotheses again. No count of triangles per edge has to be re-proved at each level.

* `TriLevel`: a connected loopless network with a set of triangles whose sides are positive.
* `TriLevel.next`: one stellar step; `TriLevel.tower`, `TriLevel.towerExact`: the infinite tower,
  Kron-exact at every level, so `KronTower.effRes_tower` keeps every old effective resistance.
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

namespace Network

variable (N : Network V K) (T : Finset (V × V × V))

/-- The number of triangles on the side `ab`. -/
def triCount (a b : V) : ℕ := (T.filter fun t => InTri a t ∧ InTri b t).card

theorem triCount_symm (a b : V) : triCount T a b = triCount T b a := by
  unfold triCount; simp_rw [and_comm]

/-- Half the conductance of a side, divided among its triangles. -/
def sideW (a b : V) : K := N.c a b / (2 * triCount T a b)

theorem sideW_symm (a b : V) : N.sideW T a b = N.sideW T b a := by
  unfold sideW; rw [N.symm, triCount_symm]

/-- **The share rule.** -/
def wRule (t : V × V × V) : K :=
  min (min (N.sideW T t.1 t.2.1) (N.sideW T t.2.1 t.2.2)) (N.sideW T t.1 t.2.2)

/-- The sides of the triangles have positive conductance. -/
def SidesPos : Prop :=
  ∀ t ∈ T, 0 < N.c t.1 t.2.1 ∧ 0 < N.c t.2.1 t.2.2 ∧ 0 < N.c t.1 t.2.2

theorem triCount_pos {t : V × V × V} (ht : t ∈ T) {a b : V} (ha : InTri a t) (hb : InTri b t) :
    0 < triCount T a b :=
  card_pos.2 ⟨t, mem_filter.2 ⟨ht, ha, hb⟩⟩

theorem sideW_pos {t : V × V × V} (ht : t ∈ T) {a b : V} (ha : InTri a t) (hb : InTri b t)
    (hc : 0 < N.c a b) : 0 < N.sideW T a b := by
  unfold sideW
  have : (0 : K) < triCount T a b := by exact_mod_cast triCount_pos T ht ha hb
  positivity

theorem wRule_pos (hs : N.SidesPos T) : ∀ t ∈ T, 0 < N.wRule T t := by
  intro t ht
  obtain ⟨h1, h2, h3⟩ := hs t ht
  have i1 : InTri t.1 t := Or.inl rfl
  have i2 : InTri t.2.1 t := Or.inr (Or.inl rfl)
  have i3 : InTri t.2.2 t := Or.inr (Or.inr rfl)
  unfold wRule
  exact lt_min (lt_min (N.sideW_pos T ht i1 i2 h1) (N.sideW_pos T ht i2 i3 h2))
    (N.sideW_pos T ht i1 i3 h3)

theorem wRule_le {t : V × V × V} {a b : V}
    (hab : a ≠ b) (ha : InTri a t) (hb : InTri b t) : N.wRule T t ≤ N.sideW T a b := by
  have m1 : N.wRule T t ≤ N.sideW T t.1 t.2.1 := (min_le_left _ _).trans (min_le_left _ _)
  have m2 : N.wRule T t ≤ N.sideW T t.2.1 t.2.2 := (min_le_left _ _).trans (min_le_right _ _)
  have m3 : N.wRule T t ≤ N.sideW T t.1 t.2.2 := min_le_right _ _
  rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl
  all_goals first
    | exact absurd rfl hab
    | assumption
    | (rw [N.sideW_symm]; assumption)

theorem share_le_half (a b : V) (hab : a ≠ b) :
    share T (N.wRule T) a b ≤ N.c a b / 2 := by
  have hle : share T (N.wRule T) a b
      ≤ ∑ t ∈ T, if InTri a t ∧ InTri b t then N.sideW T a b else 0 := by
    unfold share
    refine sum_le_sum fun t ht => ?_
    split_ifs with h
    · exact N.wRule_le T hab h.1 h.2
    · exact le_refl _
  refine hle.trans ?_
  rw [← sum_filter, sum_const, nsmul_eq_mul]
  change (triCount T a b : K) * (N.c a b / (2 * triCount T a b)) ≤ _
  by_cases h0 : triCount T a b = 0
  · rw [h0]; simp only [Nat.cast_zero, zero_mul]
    have := N.nonneg a b; positivity
  · have : (triCount T a b : K) ≠ 0 := by exact_mod_cast h0
    apply le_of_eq
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination ((N.c a b)*2⁻¹) * (mul_inv_cancel₀ this)

theorem fit (a b : V) (hab : a ≠ b) : share T (N.wRule T) a b ≤ N.c a b := by
  have := N.share_le_half T a b hab
  have := N.nonneg a b
  linarith

/-- The three children `abu, bcu, cau` of a triangle `t = abc` with centre `u = u_t`. -/
abbrev Tri3 := (V ⊕ T) × (V ⊕ T) × (V ⊕ T)

instance : DecidableEq (Tri3 T) :=
  @instDecidableEqProd _ _ inferInstance (@instDecidableEqProd _ _ inferInstance inferInstance)

def child (t : T) (a b : V) : Tri3 T := (Sum.inl a, Sum.inl b, Sum.inr t)

def children (t : T) : Finset (Tri3 T) :=
  {child T t t.1.1 t.1.2.1, child T t t.1.2.1 t.1.2.2, child T t t.1.2.2 t.1.1}

/-- The refined triangulation. -/
def refineT : Finset (Tri3 T) := T.attach.biUnion (children T)

theorem mem_refineT {s : Tri3 T} (hs : s ∈ refineT T) :
    ∃ t : T, s = child T t t.1.1 t.1.2.1 ∨ s = child T t t.1.2.1 t.1.2.2 ∨
      s = child T t t.1.2.2 t.1.1 := by
  unfold refineT at hs
  obtain ⟨t, -, ht⟩ := mem_biUnion.1 hs
  refine ⟨t, ?_⟩
  simpa [children] using ht

theorem refineT_distinct (hT : ∀ t ∈ T, Distinct3 t) : ∀ s ∈ refineT T, Distinct3 s := by
  intro s hs
  obtain ⟨t, h | h | h⟩ := mem_refineT T hs <;> subst h <;>
    obtain ⟨h12, h23, h13⟩ := hT t.1 t.2 <;>
    refine ⟨?_, ?_, ?_⟩ <;> simp [child, h12, h23, Ne.symm h13]

variable (hT : ∀ t ∈ T, Distinct3 t) (hs : N.SidesPos T)

theorem child_sides (t : T) {a b : V} (ha : InTri a t.1) (hb : InTri b t.1) (hab : a ≠ b)
    (hc : 0 < N.c a b) :
    0 < (N.stellar T (N.wRule T) (N.wRule_pos T hs) (N.fit T)).c (Sum.inl a) (Sum.inl b) ∧
    0 < (N.stellar T (N.wRule T) (N.wRule_pos T hs) (N.fit T)).c (Sum.inl b) (Sum.inr t) ∧
    0 < (N.stellar T (N.wRule T) (N.wRule_pos T hs) (N.fit T)).c (Sum.inl a) (Sum.inr t) := by
  have hw := N.wRule_pos T hs t.1 t.2
  have hh := N.share_le_half T a b hab
  simp only [stellar, stellarC, if_neg hab, if_pos ha, if_pos hb]
  refine ⟨by linarith, by positivity, by positivity⟩

include hT in
theorem refine_sidesPos :
    (N.stellar T (N.wRule T) (N.wRule_pos T hs) (N.fit T)).SidesPos (refineT T) := by
  intro s hsT
  have i1 : ∀ t : T, InTri t.1.1 t.1 := fun _ => Or.inl rfl
  have i2 : ∀ t : T, InTri t.1.2.1 t.1 := fun _ => Or.inr (Or.inl rfl)
  have i3 : ∀ t : T, InTri t.1.2.2 t.1 := fun _ => Or.inr (Or.inr rfl)
  obtain ⟨t, h | h | h⟩ := mem_refineT T hsT <;> subst h <;>
    obtain ⟨h12, h23, h13⟩ := hT t.1 t.2 <;> obtain ⟨c12, c23, c13⟩ := hs t.1 t.2
  · exact N.child_sides T hs t (i1 t) (i2 t) h12 c12
  · exact N.child_sides T hs t (i2 t) (i3 t) h23 c23
  · exact N.child_sides T hs t (i3 t) (i1 t) (Ne.symm h13) (by rw [N.symm]; exact c13)

theorem stellar_loop (u : V ⊕ T) :
    (N.stellar T (N.wRule T) (N.wRule_pos T hs) (N.fit T)).c u u = 0 := by
  rcases u with a | t
  · simp [stellar, stellarC]
  · rfl

end Network

/-! ## The tower -/

universe u

/-- One level of a stellar tower: a connected loopless network with a set of triangles of
distinct corners and positive sides. -/
structure TriLevel (K : Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K] where
  V : Type u
  [fin : Fintype V]
  [dec : DecidableEq V]
  [ne : Nonempty V]
  net : Network V K
  T : Finset (V × V × V)
  distinct : ∀ t ∈ T, Distinct3 t
  sides : net.SidesPos T
  conn : net.Connected
  loop : ∀ x, net.c x x = 0

attribute [instance] TriLevel.fin TriLevel.dec TriLevel.ne

namespace TriLevel

/-- The refined network of a level. -/
noncomputable def refNet (L : TriLevel.{u} K) : Network (L.V ⊕ L.T) K :=
  L.net.stellar L.T (L.net.wRule L.T) (L.net.wRule_pos L.T L.sides) (L.net.fit L.T)

/-- **One Kennelly step on every triangle.** -/
noncomputable def next (L : TriLevel.{u} K) : TriLevel.{u} K where
  V := L.V ⊕ L.T
  net := L.refNet
  T := Network.refineT L.T
  distinct := Network.refineT_distinct L.T L.distinct
  sides := L.net.refine_sidesPos L.T L.distinct L.sides
  conn := L.net.stellar_connected L.T _ _ _ L.conn
  loop := L.net.stellar_loop L.T L.sides

noncomputable def iter (L : TriLevel.{u} K) : ℕ → TriLevel.{u} K
  | 0 => L
  | n + 1 => (L.iter n).next

/-- **The infinite stellar tower over `L`.** -/
noncomputable def tower (L : TriLevel.{u} K) : KronTower K where
  V n := (L.iter n).V
  fin n := (L.iter n).fin
  dec n := (L.iter n).dec
  net n := (L.iter n).net
  ne n := (L.iter n).ne

/-- The stellar tower is Kron-exact at every level. -/
noncomputable def towerExact (L : TriLevel.{u} K) : L.tower.Exact where
  liouville n := (L.iter n).net.liouville_of_connected (L.iter n).conn
  S n := Network.oldT (L.iter n).T
  hS n := Network.oldT_nonempty (L.iter n).T
  conn n := (L.iter (n + 1)).conn
  e n := Network.oldTEquiv (L.iter n).T
  exact n x y := (L.iter n).net.stellarAll_exact (L.iter n).T _ (L.iter n).distinct
    ((L.iter n).net.wRule_pos (L.iter n).T (L.iter n).sides) ((L.iter n).net.fit (L.iter n).T)
    (L.iter n).conn (L.iter n).loop x y

end TriLevel

end MathlibExt.Electrical
