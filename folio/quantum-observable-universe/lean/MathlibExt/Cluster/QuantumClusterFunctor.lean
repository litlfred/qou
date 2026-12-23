import MathlibExt.Cluster.QuantumSeedStar
import Mathlib.CategoryTheory.Groupoid
import Mathlib.CategoryTheory.Opposites
import Mathlib.CategoryTheory.PathCategory.Basic
import Mathlib.CategoryTheory.Quotient

/-!
# The quantum space of a cluster ensemble as a functor

* `PosField K` is the category of skew fields over `K` with an involution and a set of positive
  elements. The quantum torus of a seed gives an object, `quantumTorus`.
* `ClusterGroupoid I` is the special cluster modular groupoid, Definition 1.9. Its objects are the
  seeds with index set `I`. Its morphisms are the composites of mutations and isomorphisms of seeds,
  modulo the relations `ClusterRel`: a mutation is an involution, isomorphisms compose and commute
  with mutations, and the standard `(h + 2)`-gons close up.
* `quantumSpace` is **Proposition 3.8**: the quantum mutation maps give a functor from this groupoid
  to the opposite of `PosField K`. In particular every quantum mutation map is an isomorphism.

`K` is any field with an involution, `q` any unit with `q* = q⁻¹`, and `I` any type. For the source
take `K = ℚ(q)`.

## References

* V. V. Fock, A. B. Goncharov, *Cluster ensembles, quantization and the dilogarithm*, Ann. Sci.
  Éc. Norm. Supér. 42 (2009), 865–930, section 3. [fock-goncharov2009]
-/

set_option autoImplicit false

namespace MathlibExt.Cluster.QuantumTorusField

open QuantumMutation QuantumYSystem QuantumSeed QuantumRankTwo Seed CategoryTheory

/-! ### Skew fields with an involution and a positive part -/

/-- A skew field over `K` with an antiautomorphism over the involution of `K` and a set of
positive elements that is closed under addition, multiplication and division. -/
structure PosField (K : Type*) [Field K] [StarRing K] where
  /-- the skew field -/
  carrier : Type*
  [divisionRing : DivisionRing carrier]
  [algebra : Algebra K carrier]
  /-- the involution -/
  star : carrier → carrier
  star_star : ∀ x, star (star x) = x
  star_add : ∀ x y, star (x + y) = star x + star y
  star_mul : ∀ x y, star (x * y) = star y * star x
  star_smul : ∀ (a : K) x, star (a • x) = Star.star a • star x
  /-- the positive elements -/
  Pos : carrier → Prop
  pos_add : ∀ x y, Pos x → Pos y → Pos (x + y)
  pos_mul : ∀ x y, Pos x → Pos y → Pos (x * y)
  pos_inv : ∀ x, Pos x → Pos x⁻¹

attribute [instance] PosField.divisionRing PosField.algebra

variable {K : Type*} [Field K] [StarRing K]

namespace PosField

/-- Homomorphisms that respect the involution and map positive elements to positive elements. -/
@[ext] structure Hom (A B : PosField K) where
  /-- the homomorphism -/
  hom : A.carrier →ₐ[K] B.carrier
  map_star : ∀ x, hom (A.star x) = B.star (hom x)
  map_pos : ∀ x, A.Pos x → B.Pos (hom x)

instance : Category (PosField K) where
  Hom := Hom
  id A := ⟨AlgHom.id K _, fun _ => rfl, fun _ h => h⟩
  comp f g := ⟨g.hom.comp f.hom, fun x => by
    rw [AlgHom.comp_apply, f.map_star, g.map_star]; rfl, fun x h => g.map_pos _ (f.map_pos _ h)⟩

end PosField

variable {I : Type*} [DecidableEq I]

/-- The positive elements of the skew field of a seed: those obtained from the coordinates and the
powers of `q` by addition, multiplication and division. -/
inductive IsPos (q : Kˣ) (s : QSeed I) : SeedField q s → Prop
  | ofCoord (i : I) : IsPos q s (coord q s i)
  | scalar (n : ℤ) : IsPos q s (algebraMap K _ ((q ^ n : Kˣ) : K))
  | add (x y : SeedField q s) : IsPos q s x → IsPos q s y → IsPos q s (x + y)
  | mul (x y : SeedField q s) : IsPos q s x → IsPos q s y → IsPos q s (x * y)
  | inv (x : SeedField q s) : IsPos q s x → IsPos q s x⁻¹

section Pos

variable {q : Kˣ} {s t : QSeed I}

omit [StarRing K] in
theorem IsPos.one : IsPos q s 1 := by simpa using IsPos.scalar (q := q) (s := s) 0

omit [StarRing K] in
/-- A homomorphism that maps the coordinates to positive elements respects positivity. -/
theorem IsPos.map (φ : SeedField q t →ₐ[K] SeedField q s) (h : ∀ i, IsPos q s (φ (coord q t i)))
    {x : SeedField q t} (hx : IsPos q t x) : IsPos q s (φ x) := by
  induction hx with
  | ofCoord i => exact h i
  | scalar n => rw [φ.commutes]; exact .scalar n
  | add x y _ _ hx hy => rw [map_add]; exact .add _ _ hx hy
  | mul x y _ _ hx hy => rw [map_mul]; exact .mul _ _ hx hy
  | inv x _ hx => rw [map_inv₀]; exact .inv _ hx

omit [StarRing K] in
theorem IsPos.zpow {x : (SeedField q s)ˣ} (hx : IsPos q s x) (n : ℤ) :
    IsPos q s (x ^ n : (SeedField q s)ˣ) := by
  induction n using Int.induction_on with
  | zero => rw [zpow_zero, Units.val_one]; exact .one
  | succ i ih => rw [zpow_add_one, Units.val_mul]; exact .mul _ _ ih hx
  | pred i ih =>
    rw [zpow_sub_one, Units.val_mul, Units.val_inv_eq_inv_val]; exact .mul _ _ ih (.inv _ hx)

omit [StarRing K] in
theorem IsPos.shift {u : ℤ → (SeedField q s)ˣ} (hu : ∀ i, IsPos q s (u i)) (n : ℤ) :
    IsPos q s (shift u n : (SeedField q s)ˣ) := by
  induction n using Int.induction_on with
  | zero => rw [shift_zero, Units.val_one]; exact .one
  | succ i ih => rw [shift_add_one, Units.val_mul]; exact .mul _ _ ih (hu _)
  | pred i ih =>
    have := shift_add_one u (-(i : ℤ) - 1)
    rw [sub_add_cancel, ← mul_inv_eq_iff_eq_mul] at this
    rw [← this, Units.val_mul, Units.val_inv_eq_inv_val]; exact .mul _ _ ih (.inv _ (hu _))

omit [StarRing K] in
theorem isPos_facs (k : I) (i : ℤ) : IsPos q s (facs q s k i) := by
  change IsPos q s (1 + _ • _)
  rw [Algebra.smul_def, ← zpow_mul]
  exact .add _ _ .one (.mul _ _ (.scalar _) (.ofCoord k))

omit [StarRing K] in
theorem isPos_mutHom (k : I) (i : I) : IsPos q s (mutHom q s k (coord q (s.mutate k) i)) := by
  have h := mutHom_isQMut q s k
  by_cases hi : i = k
  · have := congrArg Units.val h.centre
    rw [Units.val_inv_eq_inv_val] at this
    change mutHom q s k _ = _ at this
    rw [hi, this]; exact .inv _ (.ofCoord k)
  · have := congrArg Units.val (h.other i hi)
    change mutHom q s k _ = _ at this
    rw [this, factor, Units.val_mul, Units.val_mul, Units.val_mul, ← zpow_mul]
    exact .mul _ _ (.ofCoord i) (.mul _ _ (.shift (isPos_facs k) _)
      (.mul _ _ (.scalar _) (.zpow (.ofCoord k) _)))

end Pos

/-! ### The functor on generators -/

section Functor

variable {q : Kˣ} (hq : star (q : K) = ((q⁻¹ : Kˣ) : K))

/-- **The quantum torus of a seed**, as a skew field with involution and positive part. -/
noncomputable def quantumTorus (s : QSeed I) : PosField K where
  carrier := SeedField q s
  star := starMap hq s
  star_star := starMap_starMap hq s
  star_add := starMap_add hq s
  star_mul := starMap_mul hq s
  star_smul a x := by
    rw [Algebra.smul_def, Algebra.smul_def, starMap_mul, starMap_algebraMap, Algebra.commutes]
  Pos := IsPos q s
  pos_add := .add
  pos_mul := .mul
  pos_inv := .inv

/-- The mutation map as a morphism. -/
noncomputable def mutMor (s : QSeed I) (k : I) :
    quantumTorus hq (s.mutate k) ⟶ quantumTorus hq s :=
  ⟨mutHom q s k, mutHom_starMap hq s k, fun _ => IsPos.map _ (isPos_mutHom k)⟩

omit [StarRing K] in
theorem isoHom_coord' {s t : QSeed I} {σ : Equiv.Perm I} (h : s.IsIso t σ) (i : I) :
    isoHom q h (coord q t i) = coord q s (σ.symm i) := by
  rw [← isoHom_coord q h, σ.apply_symm_apply]

/-- The map of an isomorphism of seeds as a morphism. -/
noncomputable def isoMor {s t : QSeed I} {σ : Equiv.Perm I} (h : s.IsIso t σ) :
    quantumTorus hq t ⟶ quantumTorus hq s :=
  ⟨isoHom q h, map_starMap hq _ fun i => by rw [isoHom_coord', starMap_coord],
    fun _ => IsPos.map _ fun i => by rw [isoHom_coord']; exact .ofCoord _⟩

end Functor

/-! ### The groupoid of seeds -/

/-- The seeds after alternating mutations at `i` and `j`. -/
def seedSeq (s : QSeed I) (i j : I) : ℕ → QSeed I
  | 0 => s
  | n + 1 => (seedSeq s i j n).mutate (alt i j n)

theorem seedSeq_ε (s : QSeed I) (i j : I) (n : ℕ) :
    (seedSeq s i j n).ε = matSeq s.ε i j n := by
  induction n with
  | zero => rfl
  | succ n ih => change mutE _ _ = mutE _ _; rw [ih]

theorem seedSeq_m (s : QSeed I) (i j : I) (n : ℕ) : (seedSeq s i j n).m = s.m := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih

/-- The elementary cluster transformations: mutations and isomorphisms of seeds. -/
inductive ClusterStep : QSeed I → QSeed I → Type _
  | mutation (s : QSeed I) (k : I) : ClusterStep s (s.mutate k)
  | iso {s t : QSeed I} (σ : Equiv.Perm I) (h : s.IsIso t σ) : ClusterStep s t

instance : Quiver (QSeed I) := ⟨ClusterStep⟩

/-- Alternating mutations at `i` and `j`, as a composite of cluster transformations. -/
def altPath (s : QSeed I) (i j : I) : ∀ n, Quiver.Path s (seedSeq s i j n)
  | 0 => .nil
  | n + 1 => (altPath s i j n).cons (.mutation _ (alt i j n))

/-- **The special trivial cluster transformations**, as relations: a mutation is an involution,
isomorphisms compose and commute with mutations, and the standard `(h + 2)`-gons, formula (16). -/
inductive ClusterRel : HomRel (Paths (QSeed I))
  | invol (s : QSeed I) (k : I) (h : s.IsIso ((s.mutate k).mutate k) 1) :
      ClusterRel ((Quiver.Hom.toPath (ClusterStep.mutation s k)).cons (.mutation _ k))
        (Quiver.Hom.toPath (ClusterStep.iso 1 h))
  | iso_one (s : QSeed I) (h : s.IsIso s 1) :
      ClusterRel (Quiver.Hom.toPath (ClusterStep.iso 1 h)) Quiver.Path.nil
  | iso_comp {s t r : QSeed I} (σ τ : Equiv.Perm I) (h : s.IsIso t σ) (h' : t.IsIso r τ)
      (h'' : s.IsIso r (σ.trans τ)) :
      ClusterRel ((Quiver.Hom.toPath (ClusterStep.iso σ h)).cons (.iso τ h'))
        (Quiver.Hom.toPath (ClusterStep.iso _ h''))
  | iso_mutation {s t : QSeed I} (σ : Equiv.Perm I) (k : I) (h : s.IsIso t σ)
      (h' : (s.mutate k).IsIso (t.mutate (σ k)) σ) :
      ClusterRel ((Quiver.Hom.toPath (ClusterStep.iso σ h)).cons (.mutation t (σ k)))
        ((Quiver.Hom.toPath (ClusterStep.mutation s k)).cons (.iso σ h'))
  | polygon (s : QSeed I) (i j : I) (c : ℕ) (hij : i ≠ j) (hc : c ≤ 3)
      (hε : s.ε i j * s.ε j i = -c)
      (h : s.IsIso (seedSeq s i j (coxeterNumber c + 2)) (closing i j c)) :
      ClusterRel (altPath s i j (coxeterNumber c + 2))
        (Quiver.Hom.toPath (ClusterStep.iso (closing i j c) h))

omit [DecidableEq I] in
theorem QSeed.isIso_one (s : QSeed I) : s.IsIso s 1 := ⟨fun _ _ => rfl, fun _ => rfl⟩

theorem QSeed.isIso_mutate_mutate (s : QSeed I) (k : I) : s.IsIso ((s.mutate k).mutate k) 1 :=
  ⟨fun a b => congrFun (congrFun (mutE_mutE s.ε k) a) b, fun _ => rfl⟩

omit [DecidableEq I] in
theorem QSeed.IsIso.trans {s t r : QSeed I} {σ τ : Equiv.Perm I} (h : s.IsIso t σ)
    (h' : t.IsIso r τ) : s.IsIso r (σ.trans τ) :=
  ⟨fun a b => (h'.ε _ _).trans (h.ε a b), fun a => (h'.m _).trans (h.m a)⟩

omit [DecidableEq I] in
theorem QSeed.IsIso.symm {s t : QSeed I} {σ : Equiv.Perm I} (h : s.IsIso t σ) :
    t.IsIso s σ.symm :=
  ⟨fun a b => by rw [← h.ε, σ.apply_symm_apply, σ.apply_symm_apply],
    fun a => by rw [← h.m, σ.apply_symm_apply]⟩

theorem QSeed.IsIso.mutate {s t : QSeed I} {σ : Equiv.Perm I} (h : s.IsIso t σ) (k : I) :
    (s.mutate k).IsIso (t.mutate (σ k)) σ :=
  ⟨fun a b => by
    change mutE _ _ _ _ = mutE _ _ _ _
    simp only [mutE, σ.injective.eq_iff, h.ε], h.m⟩

/-- The seed after `h + 2` alternating mutations is isomorphic to the first one. -/
theorem QSeed.isIso_polygon (s : QSeed I) {i j : I} {c : ℕ} (hij : i ≠ j) (hc : c ≤ 3)
    (hε : s.ε i j * s.ε j i = -c) :
    s.IsIso (seedSeq s i j (coxeterNumber c + 2)) (closing i j c) :=
  ⟨fun a b => by rw [seedSeq_ε]; exact matSeq_closing s.skew hij hc hε a b, fun a => by
    rw [seedSeq_m]
    unfold closing
    split
    · next h1 =>
      -- in type `A₂` the two multipliers are equal
      subst h1
      have e := s.skew.skew i j
      have pi := s.skew.pos i
      have pj := s.skew.pos j
      have : s.m i = s.m j := by
        rw [Nat.cast_one] at hε
        rcases Int.eq_one_or_neg_one_of_mul_eq_neg_one hε with h | h
        · have h' : s.ε j i = -1 := by rw [h] at hε; omega
          rw [h, h'] at e; omega
        · have h' : s.ε j i = 1 := by rw [h] at hε; omega
          rw [h, h'] at e; omega
      rw [Equiv.swap_apply_def]
      split
      · next h => rw [h, this]
      · split
        · next h => rw [h, this]
        · rfl
    · rfl⟩

/-! ### The relations hold -/

omit [StarRing K] [DecidableEq I] in
theorem _root_.MathlibExt.Cluster.QuantumSeed.IsQMut.unique {q : Kˣ} {A : Type*} [Ring A]
    [Algebra K A] {m : I → ℤ} {ε : I → I → ℤ} {k : I} {u u' : ℤ → Aˣ} {x x' x'' : I → Aˣ}
    (h : IsQMut q m ε k u x x') (h' : IsQMut q m ε k u' x x'') : x' = x'' := by
  obtain rfl := QuantumSeed.Factors.unique h.factors h'.factors
  funext l
  by_cases hl : l = k
  · rw [hl, h.centre, h'.centre]
  · rw [h.other l hl, h'.other l hl]

omit [StarRing K] [DecidableEq I] in
theorem _root_.MathlibExt.Cluster.QuantumSeed.IsQMut.relabel {q : Kˣ} {A : Type*} [Ring A]
    [Algebra K A] {s t : QSeed I} {σ : Equiv.Perm I} (hσ : s.IsIso t σ) {k : I} {u : ℤ → Aˣ}
    {x x' : I → Aˣ} (h : IsQMut q t.m t.ε (σ k) u x x') :
    IsQMut q s.m s.ε k u (fun i => x (σ i)) fun i => x' (σ i) where
  factors := by rw [← hσ.m]; exact h.factors
  centre := h.centre
  other l hl := by rw [h.other _ (σ.injective.ne hl), hσ.ε, hσ.m]

section Relations

variable {q : Kˣ} (hq : star (q : K) = ((q⁻¹ : Kˣ) : K))

/-- Morphisms between quantum tori of seeds are determined by the images of the coordinates. -/
theorem mor_ext {s t : QSeed I} {f g : quantumTorus hq t ⟶ quantumTorus hq s}
    (h : ∀ i, PosField.Hom.hom f (coord q t i : SeedField q t)
      = PosField.Hom.hom g (coord q t i : SeedField q t)) : f = g :=
  PosField.Hom.ext (hom_ext_coord (s := t) (D := SeedField q s) h)

/-- The map of an elementary cluster transformation. -/
noncomputable def stepMor : ∀ {s t : QSeed I}, ClusterStep s t →
    (quantumTorus hq t ⟶ quantumTorus hq s)
  | _, _, .mutation s k => mutMor hq s k
  | _, _, .iso _ h => isoMor hq h

/-- **The functor on the composites of elementary cluster transformations.** The maps of coordinates go in the
opposite direction. -/
noncomputable def stepFunctor : Paths (QSeed I) ⥤ (PosField K)ᵒᵖ :=
  Paths.lift
    { obj := fun s => .op (quantumTorus hq s)
      map := fun f => (stepMor hq f).op }

/-- The composite of the maps along a path of cluster transformations. -/
noncomputable def pathHom {s t : QSeed I} (p : Quiver.Path s t) :
    SeedField q t →ₐ[K] SeedField q s := PosField.Hom.hom ((stepFunctor hq).map p).unop

theorem pathHom_nil (s : QSeed I) : pathHom hq (Quiver.Path.nil : Quiver.Path s s) = AlgHom.id K _ :=
  rfl

theorem pathHom_mutation {s t : QSeed I} (p : Quiver.Path s t) (k : I) :
    pathHom hq (p.cons (ClusterStep.mutation t k)) = (pathHom hq p).comp (mutHom q t k) := rfl

theorem pathHom_iso {s t r : QSeed I} (p : Quiver.Path s t) {σ : Equiv.Perm I} (h : t.IsIso r σ) :
    pathHom hq (p.cons (ClusterStep.iso σ h)) = (pathHom hq p).comp (isoHom q h) := rfl

theorem rel_of_pathHom {s t : QSeed I} {p p' : Quiver.Path s t} {σ : Equiv.Perm I}
    (h : ∀ i, pathHom hq p (coord q t (σ i)) = pathHom hq p' (coord q t (σ i))) :
    (stepFunctor hq).map (X := s) (Y := t) p = (stepFunctor hq).map (X := s) (Y := t) p' :=
  Quiver.Hom.unop_inj (mor_ext hq fun i => by
    have := h (σ.symm i)
    rwa [σ.apply_symm_apply] at this)

/-- **All the relations of the groupoid hold for the quantum mutation maps.** -/
theorem stepFunctor_rel {s t : Paths (QSeed I)} (p p' : s ⟶ t) (h : ClusterRel p p') :
    (stepFunctor hq).map p = (stepFunctor hq).map p' := by
  cases h with
  | invol s k h =>
    refine rel_of_pathHom hq (σ := 1) fun i => ?_
    have h1 := (mutHom_isQMut q s k).symm
    have h2 := (mutHom_isQMut q (s.mutate k) k).map (mutHom q s k)
    exact (congrArg Units.val (congrFun (h2.unique h1) i)).trans (isoHom_coord q h i).symm
  | iso_one s h => exact rel_of_pathHom hq (σ := 1) fun i => isoHom_coord q h i
  | iso_comp σ τ h h' h'' =>
    refine rel_of_pathHom hq (σ := σ.trans τ) fun i => ?_
    refine Eq.trans ?_ (isoHom_coord q h'' i).symm
    exact (congrArg (isoHom q h) (isoHom_coord q h' (σ i))).trans (isoHom_coord q h i)
  | @iso_mutation s t σ k h h' =>
    refine rel_of_pathHom hq (σ := σ) fun i => ?_
    have h1 := ((mutHom_isQMut q t (σ k)).map (isoHom q h)).relabel h
    have e : (fun i => Units.map (isoHom q h : SeedField q t →* SeedField q s) (coord q t (σ i)))
        = coord q s := funext fun i => Units.ext (isoHom_coord q h i)
    rw [e] at h1
    refine (congrArg Units.val (congrFun (h1.unique (mutHom_isQMut q s k)) i)).trans ?_
    exact (congrArg (mutHom q s k) (isoHom_coord q h' i)).symm
  | polygon s i j c hij hc hε h =>
    refine rel_of_pathHom hq (σ := closing i j c) fun l => ?_
    refine Eq.trans ?_ (isoHom_coord q h l).symm
    have := quantum_seed_periodic (q := q) (x := fun n a => Units.map
        (pathHom hq (altPath s i j n) : SeedField q (seedSeq s i j n) →* SeedField q s)
          (coord q (seedSeq s i j n) a))
      (u := fun n a => Units.map
        (pathHom hq (altPath s i j n) : SeedField q (seedSeq s i j n) →* SeedField q s)
          (facs q (seedSeq s i j n) (alt i j n) a)) s.skew hij hc hε (coord_isCoord q s)
      (fun n _ => by
        have := (mutHom_isQMut q (seedSeq s i j n) (alt i j n)).map (pathHom hq (altPath s i j n))
        rwa [seedSeq_ε, seedSeq_m] at this) l
    exact congrArg Units.val this

end Relations

/-- **The special cluster modular groupoid** `Ĝ`, Definition 1.9: its objects are the seeds, and
its morphisms are the cluster transformations modulo the special trivial ones. -/
abbrev ClusterGroupoid (I : Type*) [DecidableEq I] := CategoryTheory.Quotient (ClusterRel (I := I))

/-- The class of a composite of cluster transformations. -/
def clusterClass {s t : QSeed I} (p : Quiver.Path s t) :
    (CategoryTheory.Quotient.functor (ClusterRel (I := I))).obj s ⟶
      (CategoryTheory.Quotient.functor (ClusterRel (I := I))).obj t :=
  (CategoryTheory.Quotient.functor (ClusterRel (I := I))).map (X := s) (Y := t) p

theorem isIso_clusterClass_iso {s t : QSeed I} {σ : Equiv.Perm I} (h : s.IsIso t σ) :
    CategoryTheory.IsIso (clusterClass (Quiver.Hom.toPath (ClusterStep.iso σ h))) := by
  have key : ∀ {s t : QSeed I} {σ τ : Equiv.Perm I} (h : s.IsIso t σ) (h' : t.IsIso s τ),
      σ.trans τ = 1 → clusterClass (Quiver.Hom.toPath (ClusterStep.iso σ h))
        ≫ clusterClass (Quiver.Hom.toPath (ClusterStep.iso τ h')) = 𝟙 _ := by
    intro s t σ τ h h' e
    have h1 := CategoryTheory.Quotient.sound (ClusterRel (I := I))
      (ClusterRel.iso_comp σ τ h h' (h.trans h'))
    have h2 : ∀ (ρ : Equiv.Perm I) (hρ : s.IsIso s ρ), ρ = 1 →
        clusterClass (Quiver.Hom.toPath (ClusterStep.iso ρ hρ)) = 𝟙 _ := by
      rintro _ hρ rfl
      exact CategoryTheory.Quotient.sound _ (ClusterRel.iso_one s hρ)
    exact h1.trans (h2 _ _ e)
  exact ⟨⟨_, key h h.symm (Equiv.self_trans_symm σ), key h.symm h (Equiv.symm_trans_self σ)⟩⟩

theorem isIso_clusterClass_mutation (s : QSeed I) (k : I) :
    CategoryTheory.IsIso (clusterClass (Quiver.Hom.toPath (ClusterStep.mutation s k))) := by
  have e : ∀ s : QSeed I, clusterClass (Quiver.Hom.toPath (ClusterStep.mutation s k))
      ≫ clusterClass (Quiver.Hom.toPath (ClusterStep.mutation (s.mutate k) k))
        = clusterClass (Quiver.Hom.toPath (ClusterStep.iso 1 (s.isIso_mutate_mutate k))) :=
    fun s => CategoryTheory.Quotient.sound _ (ClusterRel.invol s k _)
  haveI h0 := isIso_clusterClass_iso (s.isIso_mutate_mutate k)
  haveI h1 := isIso_clusterClass_iso ((s.mutate k).isIso_mutate_mutate k)
  -- the second mutation has a left inverse and a right inverse
  haveI : IsSplitEpi (clusterClass (Quiver.Hom.toPath (ClusterStep.mutation (s.mutate k) k))) :=
    ⟨⟨inv (clusterClass (Quiver.Hom.toPath (ClusterStep.iso 1 (s.isIso_mutate_mutate k))))
      ≫ clusterClass (Quiver.Hom.toPath (ClusterStep.mutation s k)), by
        rw [Category.assoc, e, IsIso.inv_hom_id]⟩⟩
  haveI : IsSplitMono (clusterClass (Quiver.Hom.toPath (ClusterStep.mutation (s.mutate k) k))) :=
    ⟨⟨clusterClass (Quiver.Hom.toPath (ClusterStep.mutation ((s.mutate k).mutate k) k))
      ≫ inv (clusterClass (Quiver.Hom.toPath
        (ClusterStep.iso 1 ((s.mutate k).isIso_mutate_mutate k)))), by
        rw [← Category.assoc, e, IsIso.hom_inv_id]⟩⟩
  haveI := isIso_of_mono_of_isSplitEpi
    (clusterClass (Quiver.Hom.toPath (ClusterStep.mutation (s.mutate k) k)))
  have h2 := e s
  rw [← h2] at h0
  exact IsIso.of_isIso_comp_right _
    (clusterClass (Quiver.Hom.toPath (ClusterStep.mutation (s.mutate k) k)))

theorem isIso_clusterClass {s t : QSeed I} (p : Quiver.Path s t) :
    CategoryTheory.IsIso (clusterClass p) := by
  induction p with
  | nil =>
    exact inferInstanceAs (CategoryTheory.IsIso
      (𝟙 ((CategoryTheory.Quotient.functor (ClusterRel (I := I))).obj s)))
  | cons p g ih =>
    haveI := ih
    haveI : CategoryTheory.IsIso (clusterClass (Quiver.Hom.toPath g)) := by
      cases g with
      | mutation k => exact isIso_clusterClass_mutation _ k
      | iso σ h => exact isIso_clusterClass_iso h
    exact inferInstanceAs (CategoryTheory.IsIso (clusterClass p ≫ clusterClass g.toPath))

/-- `Ĝ` is a groupoid. -/
noncomputable instance : Groupoid (ClusterGroupoid I) := Groupoid.ofIsIso fun {X Y} f => by
  obtain ⟨p, rfl⟩ := (CategoryTheory.Quotient.functor (ClusterRel (I := I))).map_surjective
    (X := X.as) (Y := Y.as) f
  exact isIso_clusterClass p

/-- **Fock and Goncharov, Proposition 3.8.** The skew fields of the quantum tori of the seeds and
the quantum mutation maps form a functor from the special cluster modular groupoid to the opposite
of the category of skew fields with involution and positive part. -/
noncomputable def quantumSpace {q : Kˣ} (hq : star (q : K) = ((q⁻¹ : Kˣ) : K)) :
    ClusterGroupoid I ⥤ (PosField K)ᵒᵖ :=
  CategoryTheory.Quotient.lift _ (stepFunctor hq) fun _ _ p p' h => stepFunctor_rel hq p p' h

/-- The functor sends the class of a mutation to the quantum mutation map. -/
theorem quantumSpace_mutation {q : Kˣ} (hq : star (q : K) = ((q⁻¹ : Kˣ) : K)) (s : QSeed I)
    (k : I) : (quantumSpace hq).map (clusterClass (Quiver.Hom.toPath (ClusterStep.mutation s k)))
      = (mutMor hq s k).op := Category.id_comp _

end MathlibExt.Cluster.QuantumTorusField
