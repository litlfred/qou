import MathlibExt.GroupHomologyPermutation
import MathlibExt.RationalKGroup
import MathlibExt.HomologicalStability
import Mathlib.Algebra.Homology.HomologySequenceLemmas
import Mathlib.RepresentationTheory.Homological.GroupHomology.LongExactSequence

/-!
# The Wang sequence: a normal subgroup with quotient `ℤ`

Let `q : G →* Multiplicative ℤ` be surjective, with kernel `N`.  The sequence of
`G`-representations `0 → k[ℤ] → k[ℤ] → k → 0`, where `G` acts on `ℤ` through `q`, the first map
is `t - 1` for the generator `t` and the second is the augmentation, is exact, and
`H_n(G; k[ℤ]) ≅ H_n(N; k)` (Shapiro).  Its long exact sequence is the Wang sequence

  `⋯ → H_n(N; k) → H_n(N; k) → H_n(G; k) → H_{n-1}(N; k) → ⋯`.

* `Wang.shortExact`: the sequence `0 → k[ℤ] → k[ℤ] → k → 0`.
* `Wang.shapiro_bijective`: `H_n(N; k) ≅ H_n(G; k[ℤ])`.
* `Wang.homologyMap_bijective_of_comp_eq`: for `f : G →* G'` with `q' ∘ f = q` (`q`, `q'`
  surjective), if `H_t(N; k) → H_t(N'; k)` is bijective for `t ≤ n`, so is
  `H_t(G; k) → H_t(G'; k)`.  Any commutative ring `k`; decidable equality of `G` and `G'` is
  a hypothesis.

Reference: K. S. Brown, *Cohomology of groups*, VII.
-/

namespace Wang

open CategoryTheory Finsupp

universe u

variable {k : Type u} [CommRing k]

/-! ## The sequence `0 → k[ℤ] → k[ℤ] → k → 0` -/

/-- The shift `z ↦ z + 1` of `ℤ`. -/
def sh (x : ULift.{u} ℤ) : ULift.{u} ℤ := ⟨x.down + 1⟩

theorem sh_injective : Function.Injective sh := fun x y h => by
  have := congrArg ULift.down h
  simp only [sh] at this
  exact ULift.ext _ _ (by omega)

variable (k) in
/-- The map `t - 1` on `k[ℤ]`. -/
noncomputable def shiftSub : (ULift.{u} ℤ →₀ k) →ₗ[k] (ULift.{u} ℤ →₀ k) :=
  Finsupp.lmapDomain k k sh - LinearMap.id

variable (k) in
/-- The augmentation `k[ℤ] → k`. -/
noncomputable def aug : (ULift.{u} ℤ →₀ k) →ₗ[k] k := Finsupp.lsum k fun _ => LinearMap.id

theorem shiftSub_single (z : ULift.{u} ℤ) (c : k) :
    shiftSub k (single z c) = single (sh z) c - single z c := by
  simp [shiftSub]

theorem aug_single (z : ULift.{u} ℤ) (c : k) : aug k (single z c) = c := by
  simp [aug]

theorem aug_shiftSub (x : ULift.{u} ℤ →₀ k) : aug k (shiftSub k x) = 0 := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | single z c => rw [shiftSub_single, map_sub, aug_single, aug_single, sub_self]

theorem shiftSub_injective : Function.Injective (shiftSub k) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro x hx
  by_contra hne
  have hs : (x.support.image ULift.down).Nonempty := by
    rw [Finset.image_nonempty, Finsupp.support_nonempty_iff]; exact hne
  set m := (x.support.image ULift.down).max' hs
  have hm : x ⟨m⟩ ≠ 0 := by
    obtain ⟨y, hy, hym⟩ := Finset.mem_image.1 ((x.support.image ULift.down).max'_mem hs)
    rw [← Finsupp.mem_support_iff]
    convert hy
    exact hym.symm
  have hm1 : x ⟨m + 1⟩ = 0 := by
    by_contra h
    have := (x.support.image ULift.down).le_max' (m + 1)
      (Finset.mem_image.2 ⟨⟨m + 1⟩, Finsupp.mem_support_iff.2 h, rfl⟩)
    omega
  have h1 : (Finsupp.mapDomain sh x) (sh ⟨m⟩) = x ⟨m⟩ := Finsupp.mapDomain_apply sh_injective x _
  have h2 : Finsupp.mapDomain sh x = x := by
    have : shiftSub k x = Finsupp.mapDomain sh x - x := rfl
    rw [this, sub_eq_zero] at hx; exact hx
  rw [h2] at h1
  exact hm (h1.symm.trans hm1)

theorem single_sub_mem_range (a : ℤ) (c : k) (n : ℕ) :
    single (⟨a + n⟩ : ULift.{u} ℤ) c - single ⟨a⟩ c ∈ LinearMap.range (shiftSub k) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have e : single (⟨a + (n + 1 : ℕ)⟩ : ULift.{u} ℤ) c - single ⟨a⟩ c =
        shiftSub k (single ⟨a + n⟩ c) + (single ⟨a + n⟩ c - single ⟨a⟩ c) := by
      rw [shiftSub_single]
      simp only [sh, Nat.cast_succ, add_assoc]
      abel
    rw [e]
    exact add_mem ⟨_, rfl⟩ ih

theorem sub_aug_mem_range (y : ULift.{u} ℤ →₀ k) :
    y - single ⟨0⟩ (aug k y) ∈ LinearMap.range (shiftSub k) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy =>
    have e : x + y - single ⟨0⟩ (aug k (x + y)) =
        (x - single ⟨0⟩ (aug k x)) + (y - single ⟨0⟩ (aug k y)) := by
      rw [LinearMap.map_add, single_add]; abel
    rw [e]; exact add_mem hx hy
  | single z c =>
    rw [aug_single]
    obtain ⟨z⟩ := z
    rcases le_or_gt 0 z with hz | hz
    · have := single_sub_mem_range (k := k) 0 c z.toNat
      rwa [Int.toNat_of_nonneg hz, zero_add] at this
    · have := single_sub_mem_range (k := k) z c (-z).toNat
      rw [Int.toNat_of_nonneg (by omega), add_neg_cancel] at this
      have := neg_mem this
      rwa [neg_sub] at this

theorem exists_shiftSub {y : ULift.{u} ℤ →₀ k} (hy : aug k y = 0) : ∃ x, shiftSub k x = y := by
  have := sub_aug_mem_range y
  rwa [hy, single_zero, sub_zero] at this

/-! ## The representation `k[ℤ]` of `G` -/

variable {G : Type u} [Group G]

/-- `ℤ`, on which `G` acts by translation through `q`. -/
def Line (_q : G →* Multiplicative ℤ) : Type u := ULift.{u} ℤ

instance (q : G →* Multiplicative ℤ) : MulAction G (Line q) where
  smul g x := (⟨(show ULift.{u} ℤ from x).down + Multiplicative.toAdd (q g)⟩ : ULift.{u} ℤ)
  one_smul x := by
    change (⟨(show ULift.{u} ℤ from x).down + Multiplicative.toAdd (q 1)⟩ : ULift.{u} ℤ) = x
    rw [map_one, toAdd_one, add_zero]; rfl
  mul_smul a b x := by
    change (⟨(show ULift.{u} ℤ from x).down + Multiplicative.toAdd (q (a * b))⟩ : ULift.{u} ℤ) =
      ⟨(show ULift.{u} ℤ from x).down + Multiplicative.toAdd (q b) + Multiplicative.toAdd (q a)⟩
    rw [map_mul, toAdd_mul, add_comm (Multiplicative.toAdd (q a)), add_assoc]

theorem smul_line (q : G →* Multiplicative ℤ) (g : G) (x : Line q) :
    (show ULift.{u} ℤ from g • x) =
      ⟨(show ULift.{u} ℤ from x).down + Multiplicative.toAdd (q g)⟩ := rfl

theorem sh_smul (q : G →* Multiplicative ℤ) (g : G) (x : Line q) :
    sh (show ULift.{u} ℤ from g • x) = show ULift.{u} ℤ from g • (show Line q from sh x) := by
  simp only [sh, smul_line]; congr 1; abel

variable (k) in
/-- `k[ℤ]` as a representation of `G`. -/
noncomputable abbrev rep (q : G →* Multiplicative ℤ) : Rep k G := Rep.ofMulAction k G (Line q)

variable (k) in
/-- `t - 1`, as a morphism of representations. -/
noncomputable def subMap (q : G →* Multiplicative ℤ) : rep k q ⟶ rep k q where
  hom := ModuleCat.ofHom (shiftSub k)
  comm g := by
    apply ModuleCat.hom_ext
    refine Finsupp.lhom_ext fun x c => ?_
    change shiftSub k (Representation.ofMulAction k G (Line q) g (single x c)) =
      Representation.ofMulAction k G (Line q) g (shiftSub k (single x c))
    rw [Representation.ofMulAction_single]
    erw [shiftSub_single, shiftSub_single]
    rw [map_sub]
    erw [Representation.ofMulAction_single, Representation.ofMulAction_single]
    rw [sh_smul]

variable (k) in
/-- The augmentation, as a morphism of representations. -/
noncomputable def augMap (q : G →* Multiplicative ℤ) : rep k q ⟶ Rep.trivial k G k where
  hom := ModuleCat.ofHom (aug k)
  comm g := by
    apply ModuleCat.hom_ext
    refine Finsupp.lhom_ext fun x c => ?_
    change aug k (Representation.ofMulAction k G (Line q) g (single x c)) = aug k (single x c)
    rw [Representation.ofMulAction_single]
    erw [aug_single, aug_single]

variable (k) in
/-- The short complex `k[ℤ] → k[ℤ] → k`. -/
noncomputable def shortComplex (q : G →* Multiplicative ℤ) : ShortComplex (Rep k G) :=
  ShortComplex.mk (subMap k q) (augMap k q) (by
    ext1
    exact ModuleCat.hom_ext (LinearMap.ext fun x => aug_shiftSub x))

theorem shortExact (q : G →* Multiplicative ℤ) : (shortComplex k q).ShortExact where
  exact := (forget₂ _ (ModuleCat k)).reflects_exact_of_faithful _ <|
    (ShortComplex.moduleCat_exact_iff _).2 fun _ hy => exists_shiftSub hy
  mono_f := (Rep.mono_iff_injective _).2 shiftSub_injective
  epi_g := (Rep.epi_iff_surjective _).2 fun (c : k) => ⟨single ⟨0⟩ c, aug_single _ c⟩

/-! ## Comparison along a homomorphism -/

variable {G' : Type u} [Group G'] (f : G →* G') (q' : G' →* Multiplicative ℤ)

variable (k) in
/-- The identity of `k[ℤ]`, from `G` acting through `q' ∘ f` to `G'` acting through `q'`. -/
noncomputable def lineHom : rep k (q'.comp f) ⟶ (Action.res _ f).obj (rep k q') where
  hom := ModuleCat.ofHom LinearMap.id
  comm _ := rfl

variable (k) in
/-- The morphism of short complexes of chain complexes induced by `f`. -/
noncomputable def compare :
    (shortComplex k (q'.comp f)).map (groupHomology.chainsFunctor k G) ⟶
      (shortComplex k q').map (groupHomology.chainsFunctor k G') where
  τ₁ := groupHomology.chainsMap f (lineHom k f q')
  τ₂ := groupHomology.chainsMap f (lineHom k f q')
  τ₃ := groupHomology.chainsMap f (𝟙 _)
  comm₁₂ := by
    refine HomologicalComplex.hom_ext _ _ fun n => ?_
    refine ModuleCat.hom_ext (Finsupp.lhom_ext fun x a => ?_)
    change ((groupHomology.chainsMap (MonoidHom.id G') (subMap k q')).f n).hom
        (((groupHomology.chainsMap f (lineHom k f q')).f n).hom (single x a)) =
      ((groupHomology.chainsMap f (lineHom k f q')).f n).hom
        (((groupHomology.chainsMap (MonoidHom.id G) (subMap k (q'.comp f))).f n).hom (single x a))
    erw [groupHomology.chainsMap_f_single, groupHomology.chainsMap_f_single,
      groupHomology.chainsMap_f_single, groupHomology.chainsMap_f_single]
    rfl
  comm₂₃ := by
    refine HomologicalComplex.hom_ext _ _ fun n => ?_
    refine ModuleCat.hom_ext (Finsupp.lhom_ext fun x a => ?_)
    change ((groupHomology.chainsMap (A := rep k q') (B := Rep.trivial k G' k) (MonoidHom.id G')
          (augMap k q')).f n).hom
        (((groupHomology.chainsMap f (lineHom k f q')).f n).hom (single x a)) =
      ((groupHomology.chainsMap f (𝟙 (Rep.trivial k G k))).f n).hom
        (((groupHomology.chainsMap (A := rep k (q'.comp f)) (B := Rep.trivial k G k)
          (MonoidHom.id G)
          (augMap k (q'.comp f))).f n).hom (single x a))
    erw [groupHomology.chainsMap_f_single, groupHomology.chainsMap_f_single,
      groupHomology.chainsMap_f_single, groupHomology.chainsMap_f_single]
    rfl

/-- **The five lemma for the Wang sequence**, with `k[ℤ]` coefficients still in place: if
`H_t(G; k[ℤ]) → H_t(G'; k[ℤ])` is bijective for `t ≤ n`, then so is `H_t(G; k) → H_t(G'; k)`. -/
theorem homologyMap_bijective_of_line {n : ℕ}
    (h : ∀ t ≤ n, Function.Bijective (groupHomology.map f (lineHom k f q') t).hom) :
    ∀ t ≤ n, Function.Bijective (KTheory.homologyMap k f t) := by
  intro t ht
  have hiso : ∀ s ≤ n, IsIso (HomologicalComplex.homologyMap (compare k f q').τ₁ s) :=
    fun s hs => (ConcreteCategory.isIso_iff_bijective _).2 (h s hs)
  have key := HomologicalComplex.HomologySequence.isIso_homologyMap_τ₃ (compare k f q')
    (groupHomology.map_chainsFunctor_shortExact (shortExact (k := k) (q'.comp f)))
    (groupHomology.map_chainsFunctor_shortExact (shortExact (k := k) q')) t
    (by have := hiso t ht; infer_instance) (hiso t ht)
    (fun j (hj : j + 1 = t) => hiso j (by omega))
    (fun j (hj : j + 1 = t) => by
      have : IsIso (HomologicalComplex.homologyMap (compare k f q').τ₂ j) := hiso j (by omega)
      infer_instance)
  exact (ConcreteCategory.isIso_iff_bijective _).1 key

/-! ## Shapiro's lemma for `k[ℤ]` -/

/-- The single orbit of `G` on `ℤ`, when `q` is surjective. -/
def orbitData (q : G →* Multiplicative ℤ) (hq : Function.Surjective q) :
    groupHomology.OrbitData G (Line q) PUnit.{u + 1} where
  idx _ := PUnit.unit
  idx_smul _ _ := rfl
  rep _ := (⟨0⟩ : ULift.{u} ℤ)
  idx_rep _ := rfl
  exists_smul y := by
    obtain ⟨g, hg⟩ := hq (Multiplicative.ofAdd (show ULift.{u} ℤ from y).down)
    refine ⟨g, ?_⟩
    change (⟨0 + Multiplicative.toAdd (q g)⟩ : ULift.{u} ℤ) = y
    rw [hg, toAdd_ofAdd, zero_add]
    rfl

theorem ker_le_stabilizer (q : G →* Multiplicative ℤ) (hq : Function.Surjective q)
    (m : PUnit.{u + 1}) :
    q.ker ≤ MulAction.stabilizer G ((orbitData q hq).rep m) := fun g hg => by
  change (⟨0 + Multiplicative.toAdd (q g)⟩ : ULift.{u} ℤ) = ⟨0⟩
  rw [MonoidHom.mem_ker.1 hg, toAdd_one, add_zero]

theorem stabilizer_le_ker (q : G →* Multiplicative ℤ) (hq : Function.Surjective q)
    (m : PUnit.{u + 1}) :
    MulAction.stabilizer G ((orbitData q hq).rep m) ≤ q.ker := fun g hg => by
  have h : (⟨0 + Multiplicative.toAdd (q g)⟩ : ULift.{u} ℤ) = ⟨0⟩ := hg
  have h2 := congrArg ULift.down h
  simp only [zero_add] at h2
  rw [MonoidHom.mem_ker, ← ofAdd_toAdd (q g), h2, ofAdd_zero]

variable (k) in
/-- `H_n(ker q; k) ≅ H_n(G; k[ℤ])`, as the map `PUnit →₀ H_n(ker q) → H_n(G; k[ℤ])`. -/
noncomputable abbrev shapiro (q : G →* Multiplicative ℤ) (hq : Function.Surjective q) (n : ℕ) :=
  (orbitData q hq).permMap k q.ker (ker_le_stabilizer q hq) n

theorem shapiro_bijective [DecidableEq G] (q : G →* Multiplicative ℤ)
    (hq : Function.Surjective q) (n : ℕ) : Function.Bijective (shapiro k q hq n) := by
  refine (orbitData q hq).permMap_bijective k q.ker (ker_le_stabilizer q hq) n fun m => ?_
  have e := le_antisymm (ker_le_stabilizer q hq m) (stabilizer_le_ker q hq m)
  have := homologyMap_equiv_bijective k (MulEquiv.subgroupCongr e) n
  convert this using 2

/-- The map `ker q → ker q'` induced by `f`, when `q' ∘ f = q`. -/
def kerMap (q : G →* Multiplicative ℤ) (hc : q'.comp f = q) : q.ker →* q'.ker :=
  MonoidHom.codRestrict (f.comp q.ker.subtype) q'.ker fun x => by
    rw [MonoidHom.mem_ker, MonoidHom.comp_apply, ← MonoidHom.comp_apply q' f, hc]; exact x.2

theorem map_shapiro (hq : Function.Surjective (q'.comp f)) (hq' : Function.Surjective q') (n : ℕ)
    (z : groupHomology (Rep.trivial k (q'.comp f).ker k) n) :
    (groupHomology.map f (lineHom k f q') n).hom
        (shapiro k (q'.comp f) hq n (single PUnit.unit z)) =
      shapiro k q' hq' n
        (single PUnit.unit (KTheory.homologyMap k (kerMap f q' (q'.comp f) rfl) n z)) := by
  rw [groupHomology.OrbitData.permMap_single, groupHomology.OrbitData.permMap_single]
  have e1 := groupHomology.map_comp (A := Rep.trivial k (q'.comp f).ker k)
    (B := rep k (q'.comp f)) (C := rep k q') (q'.comp f).ker.subtype f
    (groupHomology.fixedHom _ _ ((orbitData (q'.comp f) hq).vec k (q'.comp f).ker
      (ker_le_stabilizer _ hq) PUnit.unit)) (lineHom k f q') n
  have e2 := groupHomology.map_comp (A := Rep.trivial k (q'.comp f).ker k)
    (B := Rep.trivial k q'.ker k) (C := rep k q') (kerMap f q' (q'.comp f) rfl) q'.ker.subtype
    (𝟙 _) (groupHomology.fixedHom _ _ ((orbitData q' hq').vec k q'.ker
      (ker_le_stabilizer _ hq') PUnit.unit)) n
  have h1 := congrArg (fun φ => ModuleCat.Hom.hom φ z) e1
  have h2 := congrArg (fun φ => ModuleCat.Hom.hom φ z) e2
  exact h1.symm.trans (Eq.trans rfl h2)

theorem lineMap_bijective [DecidableEq G] [DecidableEq G'] (hq : Function.Surjective (q'.comp f))
    (hq' : Function.Surjective q') (n : ℕ)
    (h : Function.Bijective (KTheory.homologyMap k (kerMap f q' (q'.comp f) rfl) n)) :
    Function.Bijective (groupHomology.map f (lineHom k f q') n).hom := by
  have hsq : (groupHomology.map f (lineHom k f q') n).hom ∘ shapiro k (q'.comp f) hq n =
      shapiro k q' hq' n ∘ Finsupp.mapRange.linearEquiv (LinearEquiv.ofBijective _ h) := by
    funext w
    induction w using Finsupp.induction_linear with
    | zero => simp only [Function.comp_apply, map_zero]
    | add x y hx hy =>
      simp only [Function.comp_apply, map_add] at hx hy ⊢
      rw [hx, hy]
    | single m z =>
      obtain rfl : m = PUnit.unit := rfl
      simp only [Function.comp_apply]
      rw [map_shapiro f q' hq hq']
      congr 1
      exact (Finsupp.mapRange_single (hf := map_zero _)).symm
  have hr := (shapiro_bijective (k := k) q' hq' n).comp
    (Finsupp.mapRange.linearEquiv (LinearEquiv.ofBijective _ h)).bijective
  rw [← hsq] at hr
  exact (Function.Bijective.of_comp_iff _ (shapiro_bijective (k := k) (q'.comp f) hq n)).1 hr

/-- **Wang comparison.**  Let `q : G → ℤ` and `q' : G' → ℤ` be surjective, with kernels `N` and
`N'`, and let `f : G →* G'` satisfy `q' ∘ f = q`.  If `H_t(N; k) → H_t(N'; k)` is bijective for
every `t ≤ n`, then `H_t(G; k) → H_t(G'; k)` is bijective for every `t ≤ n`.  Here `k` is any
commutative ring.  This is the five lemma applied to the Wang sequences of `G` and `G'`. -/
theorem homologyMap_bijective [DecidableEq G] [DecidableEq G']
    (hq : Function.Surjective (q'.comp f)) (hq' : Function.Surjective q') {n : ℕ}
    (h : ∀ t ≤ n, Function.Bijective (KTheory.homologyMap k (kerMap f q' (q'.comp f) rfl) t)) :
    ∀ t ≤ n, Function.Bijective (KTheory.homologyMap k f t) :=
  homologyMap_bijective_of_line f q' fun t ht => lineMap_bijective f q' hq hq' t (h t ht)

/-- **Wang comparison**, for any `q` with `q' ∘ f = q`. -/
theorem homologyMap_bijective_of_comp_eq [DecidableEq G] [DecidableEq G']
    (q : G →* Multiplicative ℤ) (hc : q'.comp f = q) (hq : Function.Surjective q)
    (hq' : Function.Surjective q') {n : ℕ}
    (h : ∀ t ≤ n, Function.Bijective (KTheory.homologyMap k (kerMap f q' q hc) t)) :
    ∀ t ≤ n, Function.Bijective (KTheory.homologyMap k f t) := by
  subst hc
  exact homologyMap_bijective f q' hq hq' h

end Wang
