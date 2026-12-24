/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Smearing.OrbitTuples

/-!
# Smearing a tuple of points over a group

Let `G` and `Γ` be groups acting on a set `Y`, each element of `Γ` acting as some element of `G`.
Let `m` be an additive function on some subsets of `G`, with values in a commutative ring `k`,
unchanged under left and right translations (`InvariantMean`), and let `κ : Y → Γ` be a
`Γ`-equivariant map (`Rounding`): it says in which translate of a fundamental domain a point lies.

For points `v₀, …, vₙ` of `Y`, the element `g` moves them to `g v₀, …, g vₙ`, which round to the
tuple `(κ (g v₀), …, κ (g vₙ))` of elements of `Γ`. The weight of a tuple `γ` is `m` of the set of
all `g` that round to it (`Rounding.weight`). This is Thurston's smearing with the simplex `v`
replaced by its rounded translates, so that only finitely many simplices occur.

* The weight does not change under `Γ`, as `m` is left invariant, and it is nonzero for finitely many
  orbits only, so it is a finitely supported function on orbits (`Rounding.coeff`).
* Summing over one entry gives the weight of the remaining points, as `m` is additive
  (`Rounding.mapDomain_coeff`).
* The weight does not change if `v` is moved by an element of `G`, as `m` is right invariant
  (`Rounding.coeff_congr`).

So if `v` and `v'` have congruent faces, all sums over one entry of `coeff v - coeff v'` vanish, and
it gives a cycle (`Rounding.sbd_smear`). All this is over any commutative ring. The total weight is
`m {g | κ (g v₀) = 1}` (`Rounding.sum_coeff`), whatever the other points are.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.Smearing

open Finsupp MathlibExt.SingularSubdivision

/-- An additive function on a ring of subsets of `G`, with values in `k`, invariant under left and
right translations. A bi-invariant measure on its sets of finite measure is an example. -/
structure InvariantMean (G : Type*) [Group G] (k : Type*) [CommRing k] where
  /-- The sets that have a size. -/
  P : Set G → Prop
  /-- The size. -/
  m : Set G → k
  union : ∀ {A B}, P A → P B → P (A ∪ B)
  inter : ∀ {A B}, P A → P B → P (A ∩ B)
  m_empty : m ∅ = 0
  m_union : ∀ {A B}, P A → P B → Disjoint A B → m (A ∪ B) = m A + m B
  left : ∀ (g : G) {A}, P A → m ((g * ·) ⁻¹' A) = m A
  right : ∀ (g : G) {A}, P A → m ((· * g) ⁻¹' A) = m A

namespace InvariantMean

variable {G : Type*} [Group G] {k : Type*} [CommRing k] (M : InvariantMean G k)

theorem biUnion {ι : Type*} (S : Finset ι) (A : ι → Set G) (hS : S.Nonempty)
    (hA : ∀ i ∈ S, M.P (A i)) (hd : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → Disjoint (A i) (A j)) :
    M.P (⋃ i ∈ S, A i) ∧ M.m (⋃ i ∈ S, A i) = ∑ i ∈ S, M.m (A i) := by
  induction hS using Finset.Nonempty.cons_induction with
  | singleton a => simpa using hA a (Finset.mem_singleton_self a)
  | cons a S ha hS ih =>
    have h1 := ih (fun i hi => hA i (Finset.mem_cons_of_mem hi)) fun i hi j hj =>
      hd i (Finset.mem_cons_of_mem hi) j (Finset.mem_cons_of_mem hj)
    have e : (⋃ i ∈ Finset.cons a S ha, A i) = A a ∪ ⋃ i ∈ S, A i := by
      ext x; simp
    have hdis : Disjoint (A a) (⋃ i ∈ S, A i) := by
      rw [Set.disjoint_iUnion₂_right]
      exact fun i hi => hd a (Finset.mem_cons_self a S) i (Finset.mem_cons_of_mem hi)
        fun h => ha (h ▸ hi)
    rw [e, Finset.sum_cons, ← h1.2]
    exact ⟨M.union (hA a (Finset.mem_cons_self a S)) h1.1,
      M.m_union (hA a (Finset.mem_cons_self a S)) h1.1 hdis⟩

end InvariantMean

variable {G Γ Y : Type*} [Group G] [Group Γ] [MulAction G Y] [MulAction Γ Y]
  {k : Type*} [CommRing k]

/-- A `Γ`-equivariant map `κ : Y → Γ` whose level sets, seen from `G`, have a size, and that is
coarse: how `κ` differs at `g y` and `g y'` takes finitely many values as `g` varies. -/
structure Rounding (Y : Type*) (Γ : Type*) [Group Γ] [MulAction G Y] [MulAction Γ Y]
    (M : InvariantMean G k) where
  /-- The map. -/
  κ : Y → Γ
  equi : ∀ (h : Γ) y, κ (h • y) = h * κ y
  cell : ∀ y γ, M.P {g : G | κ (g • y) = γ}
  coarse : ∀ y y', (Set.range fun g : G => (κ (g • y))⁻¹ * κ (g • y')).Finite
  lift : ∀ h : Γ, ∃ g : G, ∀ y : Y, g • y = h • y

namespace Rounding

variable {M : InvariantMean G k} (R : Rounding Y Γ M) {n : ℕ}

/-- The elements that move `v` to points rounding to `γ`. -/
def cells (v : Fin (n + 1) → Y) (γ : Fin (n + 1) → Γ) : Set G := {g | ∀ i, R.κ (g • v i) = γ i}

theorem P_cells (v : Fin (n + 1) → Y) (γ : Fin (n + 1) → Γ) : M.P (R.cells v γ) := by
  induction n with
  | zero =>
    have : R.cells v γ = {g : G | R.κ (g • v 0) = γ 0} := by
      ext g; simp [cells]
    exact this ▸ R.cell _ _
  | succ n ih =>
    have : R.cells v γ = {g : G | R.κ (g • v 0) = γ 0} ∩ R.cells (v ∘ Fin.succ) (γ ∘ Fin.succ) := by
      ext g; simp [cells, Fin.forall_fin_succ]
    exact this ▸ M.inter (R.cell _ _) (ih _ _)

/-- The weight of a tuple. -/
def weight (v : Fin (n + 1) → Y) (γ : Fin (n + 1) → Γ) : k := M.m (R.cells v γ)

theorem weight_smul (v : Fin (n + 1) → Y) (h : Γ) (γ : Fin (n + 1) → Γ) :
    R.weight v (h • γ) = R.weight v γ := by
  obtain ⟨g₀, hg₀⟩ := R.lift h⁻¹
  rw [weight, weight, ← M.left g₀ (R.P_cells v γ)]
  congr 1
  ext g
  simp only [cells, Set.mem_setOf_eq, Set.mem_preimage, MulAction.mul_smul, hg₀, R.equi,
    Pi.smul_apply, smul_eq_mul, inv_mul_eq_iff_eq_mul]

theorem weight_congr {v v' : Fin (n + 1) → Y} {g₀ : G} (h : ∀ i, g₀ • v i = v' i) :
    R.weight v' = R.weight v := by
  funext γ
  rw [weight, weight, ← M.right g₀ (R.P_cells v γ)]
  congr 1
  ext g
  simp only [cells, Set.mem_setOf_eq, Set.mem_preimage, MulAction.mul_smul, h]

theorem exists_of_weight_ne_zero {v : Fin (n + 1) → Y} {γ : Fin (n + 1) → Γ}
    (h : R.weight v γ ≠ 0) : ∃ g : G, ∀ i, R.κ (g • v i) = γ i := by
  by_contra hn
  have : R.cells v γ = ∅ := Set.eq_empty_iff_forall_notMem.2 fun g hg => hn ⟨g, hg⟩
  exact h (by rw [weight, this, M.m_empty])

/-- Finitely many orbits of tuples occur. -/
theorem finite_orb (v : Fin (n + 1) → Y) :
    (Set.range fun g : G => orb fun i => R.κ (g • v i)).Finite := by
  refine ((Set.Finite.pi' fun i => R.coarse (v 0) (v i)).image orb).subset ?_
  rintro _ ⟨g, rfl⟩
  exact ⟨(R.κ (g • v 0))⁻¹ • fun i => R.κ (g • v i), fun i => ⟨g, rfl⟩, orb_smul _ _⟩

/-- **The weights, as a finitely supported function on the orbits of tuples.** -/
def coeff (v : Fin (n + 1) → Y) : Orb Γ n →₀ k :=
  Finsupp.ofSupportFinite (Orb.lift (R.weight v) (R.weight_smul v)) <| by
    refine (R.finite_orb v).subset fun x hx => ?_
    obtain ⟨γ, rfl⟩ := orb_surjective x
    obtain ⟨g, hg⟩ := R.exists_of_weight_ne_zero (show R.weight v γ ≠ 0 from hx)
    exact ⟨g, congrArg orb (funext hg)⟩

@[simp] theorem coeff_orb (v : Fin (n + 1) → Y) (γ : Fin (n + 1) → Γ) :
    R.coeff v (orb γ) = R.weight v γ := rfl

/-- **Congruent tuples have the same weights.** -/
theorem coeff_congr {v v' : Fin (n + 1) → Y} {g₀ : G} (h : ∀ i, g₀ • v i = v' i) :
    R.coeff v' = R.coeff v := by
  ext x
  obtain ⟨γ, rfl⟩ := orb_surjective x
  exact congrFun (R.weight_congr h) γ

/-- **Summing the weights over one entry gives the weights of the remaining points.** -/
theorem mapDomain_coeff (v : Fin (n + 2) → Y) (i : Fin (n + 2)) :
    mapDomain (face i) (R.coeff v) = R.coeff (v ∘ i.succAbove) := by
  ext x
  obtain ⟨η, rfl⟩ := orb_surjective x
  rw [mapDomain_face]
  simp only [coeff_orb]
  -- the elements of `Γ` that can be inserted
  let A : Γ → Set G := fun h => R.cells v (i.insertNth (α := fun _ => Γ) h η)
  have hmem : ∀ h g, g ∈ A h ↔ R.κ (g • v i) = h ∧ g ∈ R.cells (v ∘ i.succAbove) η := by
    intro h g
    simp only [A, cells, Set.mem_setOf_eq, Fin.forall_iff_succAbove i, Fin.insertNth_apply_same,
      Fin.insertNth_apply_succAbove, Function.comp_apply]
  have hfin : {h | (A h).Nonempty}.Finite := by
    refine ((R.coarse (v (i.succAbove 0)) (v i)).image (η 0 * ·)).subset ?_
    rintro h ⟨g, hg⟩
    obtain ⟨h1, h2⟩ := (hmem h g).1 hg
    refine ⟨_, ⟨g, rfl⟩, ?_⟩
    have : R.κ (g • v (i.succAbove 0)) = η 0 := h2 0
    simp [this, h1]
  have hsupp : (Function.support fun h => R.weight v (i.insertNth (α := fun _ => Γ) h η)) ⊆
      hfin.toFinset := fun h hh => by
    obtain ⟨g, hg⟩ := R.exists_of_weight_ne_zero hh
    exact hfin.mem_toFinset.2 ⟨g, hg⟩
  rw [finsum_eq_sum_of_support_subset _ hsupp]
  have hU : R.cells (v ∘ i.succAbove) η = ⋃ h ∈ hfin.toFinset, A h := by
    ext g
    simp only [Set.mem_iUnion, Set.Finite.mem_toFinset, Set.mem_setOf_eq, exists_prop]
    constructor
    · intro hg
      have := (hmem _ g).2 ⟨rfl, hg⟩
      exact ⟨_, ⟨g, this⟩, this⟩
    · rintro ⟨h, -, hg⟩
      exact ((hmem h g).1 hg).2
  rw [weight, hU]
  rcases hfin.toFinset.eq_empty_or_nonempty with he | hne
  · simp [he, M.m_empty]
  · refine (M.biUnion _ A hne (fun h _ => R.P_cells _ _) fun h _ h' _ hh => ?_).2.symm
    rw [Set.disjoint_left]
    exact fun g hg hg' => hh (((hmem h g).1 hg).1.symm.trans ((hmem h' g).1 hg').1)

/-- **The total weight is the size of `{g | κ (g v₀) = 1}`.** -/
theorem sum_coeff (v : Fin (n + 1) → Y) :
    ((R.coeff v).sum fun _ a => a) = M.m {g : G | R.κ (g • v 0) = 1} := by
  induction n with
  | zero =>
    have hx : ∀ x : Orb Γ 0, x = orb fun _ => 1 := fun x => by
      obtain ⟨γ, rfl⟩ := orb_surjective x
      refine orb_eq_iff.2 ⟨γ 0, funext fun i => ?_⟩
      obtain rfl : i = 0 := Fin.ext (by omega)
      simp
    rw [Finsupp.sum_of_support_subset (s := {orb fun _ => 1}) _ (fun x _ => by simp [← hx x])
      _ (fun _ _ => rfl), Finset.sum_singleton, coeff_orb, weight]
    congr 1
    ext g
    simp [cells]
  | succ n ih =>
    have := ih (v ∘ (Fin.last (n + 1)).succAbove)
    rw [← R.mapDomain_coeff, Finsupp.sum_mapDomain_index (fun _ => rfl) (fun _ _ _ => rfl)] at this
    simpa using this

/-- The smeared chain of two tuples: the weights of `v` minus those of `v'`. -/
def smear {A : AffineSimplicial} (F : Family Γ A) (v v' : Fin (n + 1) → Y) : SC A k n :=
  F.chain n (R.coeff v - R.coeff v')

/-- **If the faces of `v` and `v'` are congruent, the smeared chain is a cycle.** -/
theorem sbd_smear {A : AffineSimplicial} (F : Family Γ A) {v v' : Fin (n + 2) → Y}
    (h : ∀ i : Fin (n + 2), ∃ g₀ : G, ∀ j, g₀ • v (i.succAbove j) = v' (i.succAbove j)) :
    sbd n (R.smear F v v') = 0 := by
  refine F.sbd_chain_eq_zero n fun i => ?_
  obtain ⟨g₀, hg⟩ := h i
  rw [← lmapDomain_apply k k, map_sub, lmapDomain_apply, lmapDomain_apply, R.mapDomain_coeff,
    R.mapDomain_coeff, R.coeff_congr (v := v ∘ i.succAbove) (v' := v' ∘ i.succAbove) hg, sub_self]

end Rounding

end MathlibExt.Smearing
