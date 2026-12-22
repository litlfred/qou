import Mathlib.Algebra.Colimit.DirectLimit
import Mathlib.GroupTheory.Abelianization.Defs
import MathlibExt.FreeGroupHomology
import MathlibExt.GroupHomologyDirectedColimit

/-!
# A functorial acyclic group over every group

For every group `P` we build a group `AcyclicCover P` and a homomorphism `proj P` to `P`, both
functorial in `P`, such that

* `AcyclicCover.isAcyclic`: `H_n(AcyclicCover P; V) = 0` for `n ≥ 1` and every trivial
  coefficient module `V` over every commutative ring;
* `AcyclicCover.le_range_proj`, `AcyclicCover.commutator_range_proj`: the image of `proj P` is the
  largest perfect subgroup of `P`. In particular `proj P` is onto when `P` is perfect.

This is the group-theoretic input for Quillen's plus construction: gluing the cone on
`B(AcyclicCover P)` onto `BP` kills the largest perfect subgroup. That space is not built here.

The group is the colimit of `F → F → F → ⋯`, where `F` is free and every map is one endomorphism
that sends each generator to a product of commutators (`FreeTelescope`). Homology above degree 1
vanishes because `F` is free, and degree 1 dies because the endomorphism is zero on `H_1`.
-/

open CategoryTheory

universe u

/-- A group is acyclic when its homology with trivial coefficients vanishes in positive degrees,
for every module over every commutative ring. -/
def Group.IsAcyclic (G : Type u) [Group G] : Prop :=
  ∀ (k : Type u) [CommRing k] (V : Type u) [AddCommGroup V] [Module k V] (n : ℕ),
    Limits.IsZero (groupHomology (Rep.trivial k G V) (n + 1))

namespace FreeTelescope

variable {X : Type u} (φ : FreeGroup X →* FreeGroup X)

/-- The iterates of `φ`. -/
def iter : ℕ → (FreeGroup X →* FreeGroup X)
  | 0 => MonoidHom.id _
  | m + 1 => (iter m).comp φ

theorem iter_iter (m n : ℕ) (x : FreeGroup X) : iter φ m (iter φ n x) = iter φ (n + m) x := by
  induction n generalizing x with
  | zero => rw [Nat.zero_add]; rfl
  | succ n ih => rw [show n + 1 + m = n + m + 1 by omega]; exact ih (φ x)

/-- The transition maps are iterates of `φ`. -/
def transition (i j : ℕ) (_ : i ≤ j) : FreeGroup X →* FreeGroup X := iter φ (j - i)

theorem transition_transition (i j l : ℕ) (hij : i ≤ j) (hjl : j ≤ l) (x : FreeGroup X) :
    transition φ j l hjl (transition φ i j hij x) = transition φ i l (hij.trans hjl) x := by
  rw [transition, transition, iter_iter, show j - i + (l - j) = l - i by omega]; rfl

theorem transition_succ (i : ℕ) : transition φ i (i + 1) (Nat.le_succ i) = φ := by
  rw [transition, show i + 1 - i = 1 by omega]; rfl

instance : DirectedSystem (fun _ : ℕ => FreeGroup X) (transition φ · · ·) where
  map_self i x := by rw [transition, Nat.sub_self]; rfl
  map_map _ _ _ _ _ x := transition_transition φ _ _ _ _ _ x

/-- The colimit of `F → F → F → ⋯`, with every map equal to `φ`. -/
abbrev Tel : Type u := DirectLimit (fun _ : ℕ => FreeGroup X) (transition φ)

/-- The `i`-th stage of the colimit. -/
def stage (i : ℕ) : FreeGroup X →* Tel φ where
  toFun x := ⟦⟨i, x⟩⟧
  map_one' := (DirectLimit.one_def _).symm
  map_mul' _ _ := (DirectLimit.mul_def ..).symm

theorem stage_comp (i j : ℕ) (h : i ≤ j) : (stage φ j).comp (transition φ i j h) = stage φ i := by
  refine MonoidHom.ext fun x => ?_
  exact (DirectLimit.eq_of_le (f := transition φ) ⟨i, x⟩ j h).symm

theorem isAcyclic (hφ : ∀ x, φ x ∈ commutator (FreeGroup X)) : Group.IsAcyclic (Tel φ) := by
  intro k _ V _ _ n
  refine groupHomology.isZero_of_colimit (k := k) (F := fun _ : ℕ => FreeGroup X)
    (f := transition φ) (κ := stage φ) (transition_transition φ) (stage_comp φ) ?_ ?_ V (n + 1) ?_
  · intro g
    induction g using DirectLimit.induction with
    | _ i x => exact ⟨i, x, rfl⟩
  · intro i _ _ h
    obtain ⟨j, h1, h2, e⟩ := Quotient.eq.mp h
    exact ⟨j, h1, e⟩
  · intro i
    refine ⟨i + 1, Nat.le_succ i, ?_⟩
    rw [transition_succ]
    cases n with
    | zero => exact groupHomology.corestrict_one_eq_zero φ hφ V
    | succ n =>
      refine LinearMap.ext fun x => ?_
      have := ModuleCat.subsingleton_of_isZero
        (groupHomology.isZero_freeGroup (Rep.trivial k (FreeGroup X) V) n)
      exact Subsingleton.elim _ _

variable {φ} {P : Type u} [Group P]

/-- A homomorphism `ρ` with `ρ ∘ φ = ρ` extends to the colimit. -/
def desc (ρ : FreeGroup X →* P) (h : ρ.comp φ = ρ) : Tel φ →* P :=
  have key : ∀ (m : ℕ) x, ρ (iter φ m x) = ρ x := fun m => by
    induction m with
    | zero => intro x; rfl
    | succ m ih =>
      intro x
      exact (ih (φ x)).trans (DFunLike.congr_fun h x)
  { toFun := Quotient.lift (fun x : Σ _ : ℕ, FreeGroup X => ρ x.2) (by
      rintro ⟨i, x⟩ ⟨j, y⟩ ⟨l, h1, h2, e⟩
      exact (key _ x).symm.trans ((congrArg ρ e).trans (key _ y)))
    map_one' := by rw [DirectLimit.one_def 0]; exact map_one ρ
    map_mul' := DirectLimit.induction₂ _ fun i x y => by
      rw [DirectLimit.mul_def]; exact map_mul ρ x y }

@[simp] theorem desc_stage (ρ : FreeGroup X →* P) (h : ρ.comp φ = ρ) (i : ℕ) (x : FreeGroup X) :
    desc ρ h (stage φ i x) = ρ x := rfl

/-- Two homomorphisms out of the colimit agree when they agree on every stage. -/
theorem hom_ext {f g : Tel φ →* P} (h : ∀ i x, f (stage φ i x) = g (stage φ i x)) : f = g :=
  MonoidHom.ext fun x => by
    induction x using DirectLimit.induction with
    | _ i x => exact h i x

theorem stage_succ (i : ℕ) (x : FreeGroup X) : stage φ (i + 1) (φ x) = stage φ i x := by
  have := DFunLike.congr_fun (stage_comp φ i (i + 1) (Nat.le_succ i)) x
  rwa [transition_succ] at this

/-- A homomorphism of free groups that commutes with the endomorphisms, on the colimits. -/
def mapTel {Y : Type u} {ψ : FreeGroup Y →* FreeGroup Y} (g : FreeGroup X →* FreeGroup Y)
    (h : ∀ x, g (φ x) = ψ (g x)) : Tel φ →* Tel ψ :=
  have key : ∀ (m : ℕ) x, g (iter φ m x) = iter ψ m (g x) := fun m => by
    induction m with
    | zero => intro x; rfl
    | succ m ih => intro x; exact (ih (φ x)).trans (congrArg _ (h x))
  { toFun := Quotient.lift (fun x : Σ _ : ℕ, FreeGroup X => stage ψ x.1 (g x.2)) (by
      rintro ⟨i, x⟩ ⟨j, y⟩ ⟨l, h1, h2, e⟩
      refine Quotient.sound ⟨l, h1, h2, ?_⟩
      exact (key _ x).symm.trans ((congrArg g e).trans (key _ y)))
    map_one' := by
      rw [DirectLimit.one_def 0]; exact (congrArg _ (map_one g)).trans (map_one (stage ψ 0))
    map_mul' := DirectLimit.induction₂ _ fun i x y => by
      rw [DirectLimit.mul_def]
      exact (congrArg _ (map_mul g x y)).trans (map_mul (stage ψ i) _ _) }

/-- The colimit is a perfect group. -/
theorem commutator_eq_top (hφ : ∀ x, φ x ∈ commutator (FreeGroup X)) : commutator (Tel φ) = ⊤ := by
  refine eq_top_iff.2 fun x _ => ?_
  induction x using DirectLimit.induction with
  | _ i x =>
    change stage φ i x ∈ _
    rw [← stage_succ]
    exact by
      have := Subgroup.mem_map_of_mem (stage φ (i + 1)) (hφ x)
      rw [commutator_def, Subgroup.map_commutator] at this
      exact Subgroup.commutator_mono le_top le_top this

end FreeTelescope

namespace AcyclicCover

variable (P : Type u) [Group P]

/-- A sequence `ρ` of elements of `P`, with a formula `φ n` that writes each `ρ n` as a product of
commutators of members of the sequence. -/
structure Datum where
  φ : ℕ → FreeGroup ℕ
  φ_mem : ∀ n, φ n ∈ commutator (FreeGroup ℕ)
  ρ : ℕ → P
  compat : ∀ n, FreeGroup.lift ρ (φ n) = ρ n

/-- Every generator is replaced by its formula. -/
def endo : FreeGroup (Datum P × ℕ) →* FreeGroup (Datum P × ℕ) :=
  FreeGroup.lift fun x => FreeGroup.map (fun m => (x.1, m)) (x.1.φ x.2)

/-- The functorial acyclic group of `P`. -/
abbrev _root_.AcyclicCover : Type u := FreeTelescope.Tel (endo P)

variable {P}

theorem endo_mem (x : FreeGroup (Datum P × ℕ)) :
    endo P x ∈ commutator (FreeGroup (Datum P × ℕ)) := by
  have h : ∀ {S T : Type _} [Group S] [Group T] (f : S →* T) (s : S), s ∈ commutator S →
      f s ∈ commutator T := by
    intro S T _ _ f s hs
    have := Subgroup.mem_map_of_mem f hs
    rw [commutator_def, Subgroup.map_commutator] at this
    exact Subgroup.commutator_mono le_top le_top this
  induction x using FreeGroup.induction_on with
  | C1 => rw [map_one]; exact one_mem _
  | of x => rw [endo, FreeGroup.lift_apply_of]; exact h _ _ (x.1.φ_mem x.2)
  | inv_of x hx => rw [_root_.map_inv]; exact inv_mem hx
  | mul x y hx hy => rw [_root_.map_mul]; exact mul_mem hx hy

/-- `AcyclicCover P` is acyclic. -/
theorem isAcyclic : Group.IsAcyclic (AcyclicCover P) := FreeTelescope.isAcyclic _ endo_mem

/-- The map to `P` on generators. -/
def toP : FreeGroup (Datum P × ℕ) →* P := FreeGroup.lift fun x => x.1.ρ x.2

theorem toP_comp_endo : (toP (P := P)).comp (endo P) = toP := by
  refine FreeGroup.ext_hom _ _ fun x => ?_
  rw [MonoidHom.comp_apply, endo, FreeGroup.lift_apply_of, toP, FreeGroup.lift_apply_of]
  refine Eq.trans ?_ (x.1.compat x.2)
  exact DFunLike.congr_fun (FreeGroup.ext_hom ((toP (P := P)).comp (FreeGroup.map _))
    (FreeGroup.lift x.1.ρ) fun m => by simp [toP]) (x.1.φ x.2)

variable (P) in
/-- The homomorphism from the acyclic group to `P`. -/
def proj : AcyclicCover P →* P := FreeTelescope.desc toP toP_comp_endo

/-- A product of members of `Q` only involves countably many of them. -/
theorem exists_countable (Q : Subgroup P) (v : FreeGroup Q) : ∃ S : Set Q, S.Countable ∧
    ∀ r : Q → Q, (∀ s ∈ S, r s = s) →
      FreeGroup.lift (fun t : Q => (r t : P)) v = FreeGroup.lift (fun t : Q => (t : P)) v := by
  induction v using FreeGroup.induction_on with
  | C1 => exact ⟨∅, Set.countable_empty, fun r _ => by rw [map_one, map_one]⟩
  | of x =>
    refine ⟨{x}, Set.countable_singleton x, fun r hr => ?_⟩
    rw [FreeGroup.lift_apply_of, FreeGroup.lift_apply_of, hr x rfl]
  | inv_of x hx =>
    obtain ⟨S, hS, h⟩ := hx
    exact ⟨S, hS, fun r hr => by rw [_root_.map_inv, _root_.map_inv, h r hr]⟩
  | mul x y hx hy =>
    obtain ⟨S, hS, h⟩ := hx
    obtain ⟨T, hT, h'⟩ := hy
    exact ⟨S ∪ T, hS.union hT, fun r hr => by
      rw [_root_.map_mul, _root_.map_mul, h r fun s hs => hr s (Or.inl hs),
        h' r fun s hs => hr s (Or.inr hs)]⟩

/-- In a perfect subgroup every element is a product of commutators of its members. -/
theorem exists_formula (Q : Subgroup P) (hQ : ⁅Q, Q⁆ = Q) (q : Q) :
    ∃ w ∈ commutator (FreeGroup Q), FreeGroup.lift (fun t : Q => (t : P)) w = q := by
  have hr : (⊤ : Subgroup (FreeGroup Q)).map (FreeGroup.lift fun t : Q => (t : P)) = Q := by
    rw [← MonoidHom.range_eq_map, FreeGroup.range_lift_eq_closure]
    exact (congrArg Subgroup.closure Subtype.range_coe).trans (Subgroup.closure_eq Q)
  have hq : (q : P) ∈ (commutator (FreeGroup Q)).map (FreeGroup.lift fun t : Q => (t : P)) := by
    rw [commutator_def, Subgroup.map_commutator, hr, hQ]; exact q.2
  exact hq

/-- Every member of a perfect subgroup occurs in some datum. -/
theorem exists_datum (Q : Subgroup P) (hQ : ⁅Q, Q⁆ = Q) (q : Q) :
    ∃ (d : Datum P) (n : ℕ), d.ρ n = q := by
  classical
  choose w hw hw' using exists_formula Q hQ
  choose S hS hS' using fun t => exists_countable Q (w t)
  let T : ℕ → Set Q := fun n => n.rec {q} fun _ T => ⋃ t ∈ T, S t
  have hT : ∀ n, (T n).Countable := fun n => by
    induction n with
    | zero => exact Set.countable_singleton q
    | succ n ih => exact ih.biUnion fun t _ => hS t
  obtain ⟨e, he⟩ := (Set.countable_iUnion hT).exists_eq_range ⟨q, Set.mem_iUnion.2 ⟨0, rfl⟩⟩
  have hmem : ∀ n, ∀ s ∈ S (e n), s ∈ Set.range e := by
    intro n s hs
    obtain ⟨m, hm⟩ := Set.mem_iUnion.1 (he ▸ Set.mem_range_self n : e n ∈ ⋃ n, T n)
    rw [← he]
    exact Set.mem_iUnion.2 ⟨m + 1, Set.mem_iUnion₂.2 ⟨e n, hm, hs⟩⟩
  let s : Q → ℕ := fun t => if h : t ∈ Set.range e then h.choose else 0
  have hs : ∀ t ∈ Set.range e, e (s t) = t := fun t h => by
    simp only [s, dif_pos h]; exact h.choose_spec
  obtain ⟨n, hn⟩ : q ∈ Set.range e := he ▸ Set.mem_iUnion.2 ⟨0, rfl⟩
  refine ⟨⟨fun n => FreeGroup.map s (w (e n)), fun n => ?_, fun n => e n, fun n => ?_⟩, n,
    congrArg Subtype.val hn⟩
  · have := Subgroup.mem_map_of_mem (FreeGroup.map s) (hw (e n))
    rw [commutator_def, Subgroup.map_commutator] at this
    exact Subgroup.commutator_mono le_top le_top this
  · refine Eq.trans ?_ ((hS' (e n) (fun t => e (s t)) fun t ht => hs t (hmem n t ht)).trans
      (hw' (e n)))
    exact DFunLike.congr_fun (FreeGroup.ext_hom
      ((FreeGroup.lift fun n => (e n : P)).comp (FreeGroup.map s))
      (FreeGroup.lift fun t : Q => (e (s t) : P)) fun t => by simp) (w (e n))

/-- Every perfect subgroup of `P` lies in the image of `proj`. -/
theorem le_range_proj (Q : Subgroup P) (hQ : ⁅Q, Q⁆ = Q) : Q ≤ (proj P).range := by
  intro q hq
  obtain ⟨d, n, h⟩ := exists_datum Q hQ ⟨q, hq⟩
  refine ⟨FreeTelescope.stage _ 0 (FreeGroup.of (d, n)), ?_⟩
  rw [proj, FreeTelescope.desc_stage, toP, FreeGroup.lift_apply_of]
  exact h

variable (P) in
/-- The image of `proj` is perfect. With `le_range_proj`, it is the largest perfect subgroup. -/
theorem commutator_range_proj : ⁅(proj P).range, (proj P).range⁆ = (proj P).range := by
  rw [MonoidHom.range_eq_map, ← Subgroup.map_commutator, ← commutator_def,
    FreeTelescope.commutator_eq_top endo_mem]

/-- `proj` is onto exactly when `P` is perfect. -/
theorem range_proj_eq_top_iff : (proj P).range = ⊤ ↔ commutator P = ⊤ := by
  constructor
  · intro h
    have := commutator_range_proj P
    rwa [h] at this
  · exact fun h => eq_top_iff.2 (le_range_proj ⊤ h)

section Functoriality

variable {P' P'' : Type u} [Group P'] [Group P'']

/-- The image of a datum under a homomorphism. -/
def Datum.map (f : P →* P') (d : Datum P) : Datum P' where
  φ := d.φ
  φ_mem := d.φ_mem
  ρ n := f (d.ρ n)
  compat n := by
    rw [← d.compat n]
    exact DFunLike.congr_fun (FreeGroup.ext_hom (FreeGroup.lift fun n => f (d.ρ n))
      (f.comp (FreeGroup.lift d.ρ)) fun n => by simp) (d.φ n)

/-- The map on generators. -/
def genMap (f : P →* P') : FreeGroup (Datum P × ℕ) →* FreeGroup (Datum P' × ℕ) :=
  FreeGroup.map fun x => (x.1.map f, x.2)

theorem genMap_endo (f : P →* P') (x : FreeGroup (Datum P × ℕ)) :
    genMap f (endo P x) = endo P' (genMap f x) := by
  refine DFunLike.congr_fun (FreeGroup.ext_hom ((genMap f).comp (endo P))
    ((endo P').comp (genMap f)) fun x => ?_) x
  simp only [MonoidHom.comp_apply, endo, genMap, FreeGroup.lift_apply_of, FreeGroup.map.of]
  exact DFunLike.congr_fun (FreeGroup.ext_hom
    ((FreeGroup.map fun x : Datum P × ℕ => (x.1.map f, x.2)).comp (FreeGroup.map fun m => (x.1, m)))
    (FreeGroup.map fun m => (x.1.map f, m)) fun m => by simp) (x.1.φ x.2)

/-- `AcyclicCover` is functorial. -/
def map (f : P →* P') : AcyclicCover P →* AcyclicCover P' :=
  FreeTelescope.mapTel (genMap f) (genMap_endo f)

theorem map_stage (f : P →* P') (i : ℕ) (x : FreeGroup (Datum P × ℕ)) :
    map f (FreeTelescope.stage _ i x) = FreeTelescope.stage _ i (genMap f x) := rfl

/-- `proj` is natural. -/
theorem proj_map (f : P →* P') : (proj P').comp (map f) = f.comp (proj P) := by
  refine FreeTelescope.hom_ext fun i x => ?_
  exact DFunLike.congr_fun (FreeGroup.ext_hom ((toP (P := P')).comp (genMap f)) (f.comp toP)
    fun x => by simp [toP, genMap, Datum.map]) x

theorem map_id : map (MonoidHom.id P) = MonoidHom.id (AcyclicCover P) := by
  refine FreeTelescope.hom_ext fun i x => ?_
  rw [map_stage]
  exact congrArg _ (FreeGroup.map.id x)

theorem map_comp (g : P' →* P'') (f : P →* P') : map (g.comp f) = (map g).comp (map f) := by
  refine FreeTelescope.hom_ext fun i x => ?_
  rw [MonoidHom.comp_apply, map_stage, map_stage, map_stage]
  exact congrArg _ (FreeGroup.map.comp (fun x : Datum P × ℕ => (x.1.map f, x.2))
    (fun x : Datum P' × ℕ => (x.1.map g, x.2)) x).symm

end Functoriality

end AcyclicCover
