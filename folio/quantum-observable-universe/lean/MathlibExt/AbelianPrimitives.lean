import MathlibExt.KunnethUnit
import MathlibExt.RationalKGroup
import MathlibExt.WangSequence
import MathlibExt.PrimitiveHomologyUnion
import Mathlib.GroupTheory.FiniteAbelian.Basic

/-!
# Primitive classes of abelian groups

For an abelian group `A` and `m ≥ 2`, every primitive class in `H_m(A; ℚ)` is zero.

* `groupHomology.eq_zero_of_subsingleton`: a trivial group has no homology in positive degrees.
* `groupHomology.eq_zero_of_bijective_int`: `ℤ` has no homology in degrees `≥ 2` (Wang sequence).
* `groupHomology.exists_eq_smul_one`: `H_0(G; k)` is spanned by the unit class.
* `KTheory.homologyMap_pow_primitive`: `x ↦ x ^ j` multiplies a primitive class by `j`.
* `KTheory.Scales.freeAb`: on `H_m(ℤ^r; k)`, `k` semisimple, `x ↦ x ^ j` is multiplication by
  `j ^ m` (Künneth).
* `KTheory.primitive_eq_zero`: for an abelian group `A`, `m ≥ 2` and `k` a semisimple
  `ℚ`-algebra, every primitive class of `H_m(A; k)` is zero.  The proof uses the structure theorem
  for finitely generated abelian groups and no computation of `H_*(A; k)`.

Reference: K. S. Brown, *Cohomology of groups*, V.6 (the Pontryagin ring of an abelian group).
-/

open CategoryTheory Opposite Simplicial MonoidalCategory TensorProduct

universe u

namespace groupHomology

variable {k : Type u} [CommRing k] {G H : Type u} [Group G] [Group H]

/-- Group homology of a group with an isomorphic chain complex: classes come from classes of the
chains of the nerve. -/
theorem exists_nerve_cls {n : ℕ} (y : groupHomology (Rep.trivial k G k) n) :
    ∃ z, y = HomologicalComplex.homologyMap (nerveIso k G).hom n (ChainTensor.cls _ n z) := by
  obtain ⟨z, hz⟩ := ChainTensor.cls_surjective _ n
    ((HomologicalComplex.homologyMap (nerveIso k G).inv n).hom y)
  refine ⟨z, ?_⟩
  rw [hz]
  change y = (HomologicalComplex.homologyMap (nerveIso k G).inv n ≫
    HomologicalComplex.homologyMap (nerveIso k G).hom n).hom y
  rw [← HomologicalComplex.homologyMap_comp, Iso.inv_hom_id, HomologicalComplex.homologyMap_id]
  rfl

/-- **The trivial group has no homology in positive degrees.** -/
theorem eq_zero_punit {m : ℕ} (y : groupHomology (Rep.trivial k PUnit.{u + 1} k) (m + 1)) :
    y = 0 := by
  obtain ⟨z, rfl⟩ := exists_nerve_cls y
  obtain ⟨w, hw⟩ := punitCone.exact (k := k) m z ((ChainTensor.mem_Z_succ _).1 z.2)
  have : z = ⟨_, ChainTensor.d_mem_Z w⟩ := Subtype.ext hw.symm
  rw [this, ChainTensor.cls_d, map_zero]

instance : Subsingleton ((N G) _⦋0⦌) :=
  ⟨fun _ _ => bar_injective (funext fun i => i.elim0)⟩

/-- `H_0(G; k)` is spanned by the unit class. -/
theorem exists_eq_smul_one (y : groupHomology (Rep.trivial k G k) 0) :
    ∃ c : k, y = c • one k G := by
  obtain ⟨z, rfl⟩ := exists_nerve_cls y
  obtain ⟨v⟩ : Nonempty ((N G) _⦋0⦌) := ⟨(bar_surjective (G := G) (n := 0) fun i => i.elim0).choose⟩
  have hz : (z : ((SSet.chains k).obj (N G)).X 0) =
      (show (N G) _⦋0⦌ →₀ k from z.1) v • SSet.single v := by
    change (show (N G) _⦋0⦌ →₀ k from z.1) = (show (N G) _⦋0⦌ →₀ k from z.1) v • Finsupp.single v 1
    rw [Finsupp.smul_single, smul_eq_mul, mul_one]
    ext x
    rw [Subsingleton.elim x v, Finsupp.single_eq_same]
  obtain ⟨c, e1⟩ : ∃ c : k, z = c • (⟨SSet.single v, ChainTensor.mem_Z_zero _⟩ :
      ChainTensor.Z ((SSet.chains k).obj (N G)) 0) := ⟨_, Subtype.ext hz⟩
  refine ⟨c, ?_⟩
  rw [e1, map_smul, map_smul]
  congr 1
  unfold one onePU
  change _ = (HomologicalComplex.homologyMap (nerveIso k PUnit.{u + 1}).hom 0 ≫
    HomologicalComplex.homologyMap (chainsMap (1 : PUnit.{u + 1} →* G) (trivialMap k _)) 0).hom _
  rw [← HomologicalComplex.homologyMap_comp, ← nerveIso_naturality,
    HomologicalComplex.homologyMap_comp]
  change _ = (HomologicalComplex.homologyMap (nerveIso k G).hom 0).hom
    ((HomologicalComplex.homologyMap ((SSet.chains k).map (nmap 1)) 0).hom _)
  erw [ChainTensor.homologyMap_cls, ChainTensor.homologyMap_cls]
  erw [ChainTensor.homologyMap_cls (nerveIso k G).hom]
  congr 1
  refine Subtype.ext ?_
  change ((nerveIso k G).hom.f 0).hom (SSet.single v) =
    ((nerveIso k G).hom.f 0).hom (((SSet.chains k).map (nmap (1 : PUnit.{u + 1} →* G))).f 0
      (SSet.single punitCone.pt))
  exact congrArg _ ((SSet.chains_map_single (k := k) (nmap (1 : PUnit.{u + 1} →* G))
    punitCone.pt).trans (congrArg _ (Subsingleton.elim _ _))).symm

/-- **A trivial group has no homology in positive degrees.** -/
theorem eq_zero_of_subsingleton [Subsingleton G] {m : ℕ}
    (y : groupHomology (Rep.trivial k G k) (m + 1)) : y = 0 := by
  let e : G ≃* PUnit.{u + 1} :=
    { toFun := fun _ => 1, invFun := fun _ => 1, left_inv := fun _ => Subsingleton.elim _ _,
      right_inv := fun _ => rfl, map_mul' := fun _ _ => rfl }
  exact (homologyMap_equiv_bijective k e (m + 1)).1 (eq_zero_punit _ |>.trans (map_zero _).symm)

/-- **A group isomorphic to `ℤ` has no homology in degrees `≥ 2`.**  The Wang sequence of
`q : G ≅ ℤ` has `k[ℤ]`-homology `H_j(ker q; k) = 0` for `j ≥ 1` (Shapiro), so its connecting map
`H_{j+1}(G; k) → H_j(G; k[ℤ])` lands in zero and is injective. -/
theorem eq_zero_of_bijective_int [DecidableEq G] (q : G →* Multiplicative ℤ)
    (hq : Function.Bijective q) {m : ℕ} (y : groupHomology (Rep.trivial k G k) (m + 2)) :
    y = 0 := by
  haveI : Subsingleton q.ker := ⟨fun a b => Subtype.ext (hq.1 (a.2.trans b.2.symm))⟩
  have hv : ∀ j (x : groupHomology (Wang.rep k q) (j + 1)), x = 0 := by
    intro j x
    obtain ⟨z, rfl⟩ := (Wang.shapiro_bijective (k := k) q hq.2 (j + 1)).2 x
    have : z = 0 := Finsupp.ext fun _ => eq_zero_of_subsingleton _
    rw [this, map_zero]
  have hx := (ShortComplex.moduleCat_exact_iff _).1
    (mapShortComplex₃_exact (Wang.shortExact (k := k) q) (i := m + 2) (j := m + 1) rfl) y
    (hv m _)
  obtain ⟨x, hx⟩ := hx
  rw [← hx, hv (m + 1) x, map_zero]

end groupHomology

namespace KTheory

variable {k : Type u} [CommRing k]

/-- **Powers act on primitive classes by multiplication.**  For an abelian group `A`, the power
map `x ↦ x ^ j` multiplies a primitive class by `j`, because `x ^ (j + 1)` is the product of `x`
and `x ^ j`, and the diagonal sends a primitive class to the sum of its two inclusions. -/
theorem homologyMap_pow_primitive {A : Type u} [CommGroup A] {n : ℕ}
    {y : groupHomology (Rep.trivial k A k) n} (hy : y ∈ primitiveHomology k A n) {j : ℕ}
    (hj : 1 ≤ j) : homologyMap k (powMonoidHom j) n y = j • y := by
  induction j, hj using Nat.le_induction with
  | base =>
    rw [one_smul, show (powMonoidHom 1 : A →* A) = MonoidHom.id A by ext; simp, homologyMap_id]
  | succ j hj ih =>
    have e : (powMonoidHom (j + 1) : A →* A) = (mulMonoidHom.comp
        ((MonoidHom.id A).prodMap (powMonoidHom j))).comp
        ((MonoidHom.id A).prod (MonoidHom.id A)) := by
      ext x; simp [pow_succ']
    have el : (mulMonoidHom.comp ((MonoidHom.id A).prodMap (powMonoidHom j))).comp
        (MonoidHom.inl A A) = MonoidHom.id A := by ext x; simp
    have er : (mulMonoidHom.comp ((MonoidHom.id A).prodMap (powMonoidHom j))).comp
        (MonoidHom.inr A A) = powMonoidHom j := by ext x; simp
    rw [e, homologyMap_comp, (mem_primitiveHomology k).1 hy, map_add, ← homologyMap_comp,
      ← homologyMap_comp, el, er, homologyMap_id, ih, succ_nsmul']

/-- Over a `ℚ`-algebra, a nonzero natural multiple vanishes only at zero. -/
theorem eq_zero_of_nsmul_eq_zero [Algebra ℚ k] {M : Type*} [AddCommGroup M] [Module k M]
    {c : ℕ} (hc : c ≠ 0) {w : M} (h : c • w = 0) : w = 0 := by
  have h' : (c : k) • w = 0 := by rw [Nat.cast_smul_eq_nsmul]; exact h
  have hu : algebraMap ℚ k (c : ℚ)⁻¹ * (c : k) = 1 := by
    rw [← map_natCast (algebraMap ℚ k), ← map_mul, inv_mul_cancel₀ (Nat.cast_ne_zero.2 hc),
      map_one]
  rw [← one_smul k w, ← hu, mul_smul, h', smul_zero]

/-- **The factorisation argument.**  Let `a : A → F` and `b : F → A` be homomorphisms of abelian
groups with `b ∘ a` the `e`-th power map, `e ≥ 2`, and suppose the `e`-th power map of `F` acts on
`H_m(F; k)` as multiplication by `e ^ m`, `m ≥ 2`.  Then, over a `ℚ`-algebra `k`, every primitive
class of `H_m(A; k)` is zero.  Indeed `w = a_* y` is primitive, so the `e`-th power map multiplies
it both by `e` and by `e ^ m`, and `w = 0`; then `e • y = (b a)_* y = b_* w = 0`. -/
theorem primitive_eq_zero_of_factor [Algebra ℚ k] {A F : Type u} [CommGroup A] [CommGroup F]
    {m e : ℕ} (hm : 2 ≤ m) (he : 2 ≤ e)
    (hF : ∀ z : groupHomology (Rep.trivial k F k) m, homologyMap k (powMonoidHom e) m z = e ^ m • z)
    (a : A →* F) (b : F →* A) (hba : b.comp a = powMonoidHom e)
    {y : groupHomology (Rep.trivial k A k) m} (hy : y ∈ primitiveHomology k A m) : y = 0 := by
  have h1 := homologyMap_pow_primitive (map_mem_primitiveHomology k a hy) (j := e) (by omega)
  rw [hF] at h1
  have hlt : e < e ^ m := by
    calc e = e ^ 1 := (pow_one e).symm
      _ < e ^ m := Nat.pow_lt_pow_right (by omega) (by omega)
  have hw0 : homologyMap k a m y = 0 := by
    refine eq_zero_of_nsmul_eq_zero (k := k) (c := e ^ m - e) (by omega) ?_
    rw [sub_nsmul _ hlt.le, h1, add_neg_cancel]
  refine eq_zero_of_nsmul_eq_zero (k := k) (c := e) (by omega) ?_
  rw [← homologyMap_pow_primitive hy (by omega), ← hba, homologyMap_comp, hw0, map_zero]

theorem homologyMap_eq_map {G H : Type u} [Group G] [Group H] (f : G →* H) (n : ℕ)
    (x : groupHomology (Rep.trivial k G k) n) :
    homologyMap k f n x = groupHomology.map f (groupHomology.trivialMap k f) n x := rfl

/-- A homomorphism sends the unit class to the unit class. -/
theorem homologyMap_one {G H : Type u} [Group G] [Group H] (f : G →* H) :
    homologyMap k f 0 (groupHomology.one k G) = groupHomology.one k H := by
  rw [homologyMap_eq_map, groupHomology.one, ← groupHomology.map_trivial_comp,
    MonoidHom.comp_one]
  rfl

/-- In degree `0` every homomorphism `G → G` acts as the identity. -/
theorem homologyMap_zero_eq {G : Type u} [Group G] (f : G →* G)
    (y : groupHomology (Rep.trivial k G k) 0) : homologyMap k f 0 y = y := by
  obtain ⟨c, rfl⟩ := groupHomology.exists_eq_smul_one y
  rw [map_smul, homologyMap_one]

/-- The `j`-th power map of an abelian group acts on `H_1` as multiplication by `j`. -/
theorem homologyMap_pow_one {A : Type u} [CommGroup A] (j : ℕ)
    (y : groupHomology (Rep.trivial k A k) 1) :
    homologyMap k (powMonoidHom j) 1 y = (j : k) • y := by
  induction y using classOne_induction with
  | zero => rw [map_zero, smul_zero]
  | add x y hx hy => rw [map_add, hx, hy, smul_add]
  | cls g a =>
    rw [homologyMap_classOne, powMonoidHom_apply]
    induction j with
    | zero =>
      have h := classOne_mul k (1 : A) 1 a
      rw [mul_one, left_eq_add] at h
      rw [pow_zero, h, Nat.cast_zero, zero_smul]
    | succ j ih => rw [pow_succ, classOne_mul, ih, Nat.cast_succ, add_smul, one_smul]

variable (k) in
/-- `G` **scales**: for every `j` and `m`, the `j`-th power map acts on `H_m(G; k)` as
multiplication by `j ^ m`. -/
def Scales (G : Type u) [CommGroup G] : Prop :=
  ∀ (j m : ℕ) (z : groupHomology (Rep.trivial k G k) m),
    homologyMap k (powMonoidHom j) m z = (j : k) ^ m • z

/-- Scaling passes along an isomorphism. -/
theorem Scales.of_mulEquiv {G G' : Type u} [CommGroup G] [CommGroup G'] (h : Scales k G)
    (e : G ≃* G') : Scales k G' := by
  intro j m z
  obtain ⟨z, rfl⟩ := (homologyMap_equiv_bijective k e m).2 z
  have hc : (powMonoidHom j).comp e.toMonoidHom = e.toMonoidHom.comp (powMonoidHom j) := by
    ext x; simp
  rw [← homologyMap_comp, hc, homologyMap_comp, h, map_smul]

/-- A trivial group scales. -/
theorem Scales.of_subsingleton {G : Type u} [CommGroup G] [Subsingleton G] : Scales k G := by
  intro j m z
  cases m with
  | zero => rw [pow_zero, one_smul, homologyMap_zero_eq]
  | succ m => rw [groupHomology.eq_zero_of_subsingleton z, map_zero, smul_zero]

/-- `ℤ` scales: `H_0` and `H_1` by the two lemmas above, and nothing above degree `1`. -/
theorem Scales.int {k : Type} [CommRing k] : Scales k (Multiplicative ℤ) := by
  intro j m z
  match m with
  | 0 => rw [pow_zero, one_smul, homologyMap_zero_eq]
  | 1 => rw [pow_one, homologyMap_pow_one]
  | m + 2 =>
    rw [groupHomology.eq_zero_of_bijective_int (MonoidHom.id _) Function.bijective_id z, map_zero,
      smul_zero]

/-- **Products scale** (Künneth): over a semisimple ring, if `G` and `H` scale, so does `G × H`.
Every class of `H_n(G × H)` is a sum of cross products `x × y` of degrees `p + q = n`, and the
power map of `G × H` is the product of the power maps, so it multiplies `x × y` by
`j ^ p · j ^ q = j ^ n`. -/
theorem Scales.prod [IsSemisimpleRing k] {G H : Type u} [CommGroup G] [CommGroup H]
    (hG : Scales k G) (hH : Scales k H) : Scales k (G × H) := by
  intro j n y
  obtain ⟨x, rfl⟩ := (groupHomology.kunneth_bijective (k := k) (G := G) (H := H) n).2 y
  rw [groupHomology.kunneth_apply, map_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun pq _ => ?_
  have hp : (powMonoidHom j : G × H →* G × H) = (powMonoidHom j).prodMap (powMonoidHom j) := by
    ext <;> simp
  have key : ∀ t, TensorProduct.map
      (groupHomology.map (powMonoidHom j : G →* G) (groupHomology.trivialMap k _) pq.1.1).hom
      (groupHomology.map (powMonoidHom j : H →* H) (groupHomology.trivialMap k _) pq.1.2).hom t =
      ((j : k) ^ pq.1.1 * (j : k) ^ pq.1.2) • t := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => rw [map_zero, smul_zero]
    | tmul a b =>
      rw [TensorProduct.map_tmul, ← TensorProduct.smul_tmul_smul]
      exact congrArg₂ _ (hG j _ a) (hH j _ b)
    | add a b ha hb => rw [map_add, ha, hb, smul_add]
  rw [hp, homologyMap_eq_map, ← groupHomology.cross_naturality, key, map_smul, ← pow_add,
    ChainTensor.sum_eq pq]

/-- The free abelian group of rank `r`, written multiplicatively. -/
abbrev FreeAb (r : ℕ) : Type := Fin r → Multiplicative ℤ

/-- `ℤ × ℤ^r ≅ ℤ^(r+1)`. -/
def consMulEquiv (r : ℕ) : Multiplicative ℤ × FreeAb r ≃* FreeAb (r + 1) :=
  { Fin.consEquiv (fun _ => Multiplicative ℤ) with
    map_mul' := fun x y => funext (Fin.cases rfl (by simp)) }

/-- **Free abelian groups scale**, over any semisimple ring. -/
theorem Scales.freeAb {k : Type} [CommRing k] [IsSemisimpleRing k] (r : ℕ) :
    Scales k (FreeAb r) := by
  induction r with
  | zero => exact Scales.of_subsingleton
  | succ r ih => exact (Scales.int.prod ih).of_mulEquiv (consMulEquiv r)

/-- **Primitive classes of a finitely generated abelian group vanish in degrees `≥ 2`**, over a
semisimple `ℚ`-algebra.  By the structure theorem `A ≅ ℤ^r × T` with `T` finite; for `N` the product
of the orders of the cyclic factors of `T` and `E = 2 N`, the `E`-th power map of `A` factors as
`A → ℤ^r → A` (projection, then `E`-th power and inclusion), and `ℤ^r` scales. -/
theorem primitive_eq_zero_of_fg {k : Type} [CommRing k] [IsSemisimpleRing k] [Algebra ℚ k]
    {A : Type} [CommGroup A] [Group.FG A] {m : ℕ} (hm : 2 ≤ m)
    {y : groupHomology (Rep.trivial k A k) m} (hy : y ∈ primitiveHomology k A m) : y = 0 := by
  haveI : AddGroup.FG (Additive A) := GroupFG.iff_add_fg.1 inferInstance
  obtain ⟨r, ι, _, p, hp, e, ⟨f⟩⟩ := AddCommGroup.equiv_free_prod_directSum_zmod (Additive A)
  set N := ∏ i, p i ^ e i with hNdef
  have hN : ∀ t : DirectSum ι fun i => ZMod (p i ^ e i), N • t = 0 := by
    intro t
    refine DFinsupp.ext fun i => ?_
    rw [DFinsupp.smul_apply, nsmul_eq_mul, (ZMod.natCast_eq_zero_iff _ _).2
      (Finset.dvd_prod_of_mem _ (Finset.mem_univ i)), zero_mul]
    rfl
  have hN0 : 0 < N := Finset.prod_pos fun i _ => pow_pos (hp i).pos _
  let u : (Fin r →₀ ℤ) ≃ₗ[ℤ] (Fin r → ℤ) := Finsupp.linearEquivFunOnFinite ℤ ℤ (Fin r)
  let a : A →* FreeAb r :=
    MonoidHom.mk' (fun x i => Multiplicative.ofAdd (u (f (Additive.ofMul x)).1 i))
    (fun x y => by funext i; simp [ofMul_mul])
  let b : FreeAb r →* A := MonoidHom.mk'
    (fun v => Additive.toMul (f.symm ((2 * N) • (u.symm fun i => Multiplicative.toAdd (v i)), 0)))
    (fun v w => by
      rw [← toMul_add, ← map_add, Prod.mk_add_mk, add_zero, ← smul_add, ← map_add]
      rfl)
  refine primitive_eq_zero_of_factor (e := 2 * N) hm (by omega) (fun z => ?_) a b ?_ hy
  · rw [Scales.freeAb r (2 * N) m z, ← Nat.cast_pow, Nat.cast_smul_eq_nsmul]
  · ext x
    change Additive.toMul (f.symm ((2 * N) • (u.symm fun i => (u (f (Additive.ofMul x)).1 i)), 0)) =
      x ^ (2 * N)
    rw [show (fun i => (u (f (Additive.ofMul x)).1 i)) = u (f (Additive.ofMul x)).1 from rfl,
      LinearEquiv.symm_apply_apply]
    have h2 : (2 * N) • (f (Additive.ofMul x)).2 = 0 := by rw [mul_nsmul', hN, smul_zero]
    rw [← h2, ← Prod.smul_mk, ← map_nsmul, AddEquiv.symm_apply_apply]
    rfl

/-- **Primitive classes of an abelian group vanish in degrees `≥ 2`**, over a semisimple
`ℚ`-algebra such as `ℚ`.  A primitive class comes from a primitive class of a finitely generated
subgroup. -/
theorem primitive_eq_zero {k : Type} [CommRing k] [IsSemisimpleRing k] [Algebra ℚ k]
    {A : Type} [CommGroup A] {m : ℕ} (hm : 2 ≤ m)
    {y : groupHomology (Rep.trivial k A k) m} (hy : y ∈ primitiveHomology k A m) : y = 0 := by
  have hS : Directed (· ≤ ·) fun s : {s : Set A // s.Finite} => Subgroup.closure s.1 :=
    fun s t => ⟨⟨s.1 ∪ t.1, s.2.union t.2⟩, Subgroup.closure_mono Set.subset_union_left,
      Subgroup.closure_mono Set.subset_union_right⟩
  have hG : ⨆ s : {s : Set A // s.Finite}, Subgroup.closure s.1 = ⊤ :=
    eq_top_iff.2 fun a _ => Subgroup.mem_iSup_of_mem ⟨{a}, Set.finite_singleton a⟩
      (Subgroup.subset_closure (Set.mem_singleton a))
  haveI : Nonempty {s : Set A // s.Finite} := ⟨⟨∅, Set.finite_empty⟩⟩
  obtain ⟨s, y', hy', rfl⟩ := exists_primitive_homologyMap_eq k hS hG hy
  haveI := s.2.to_subtype
  rw [primitive_eq_zero_of_fg hm hy', map_zero]

/-- **Twisting by an abelian group does not move primitive classes.**  Let `d : G → U` be a
homomorphism to an abelian group and `m ≥ 2`.  For a primitive class `x` of `H_m(G; k)`, `k` a
semisimple `ℚ`-algebra, the homomorphism `g ↦ (g, d g)` sends `x` where `g ↦ (g, 1)` does:
`(g, d g)` is `(id × d)` of the diagonal, the diagonal sends `x` to `inl x + inr x`, and `d_* x`
is a primitive class of `U`, so zero. -/
theorem homologyMap_prod_primitive {k : Type} [CommRing k] [IsSemisimpleRing k] [Algebra ℚ k]
    {G U : Type} [Group G] [CommGroup U] (d : G →* U) {m : ℕ} (hm : 2 ≤ m)
    {x : groupHomology (Rep.trivial k G k) m} (hx : x ∈ primitiveHomology k G m) :
    homologyMap k ((MonoidHom.id G).prod d) m x = homologyMap k (MonoidHom.inl G U) m x := by
  have e : (MonoidHom.id G).prod d =
      ((MonoidHom.id G).prodMap d).comp ((MonoidHom.id G).prod (MonoidHom.id G)) := by
    ext g <;> simp
  have el : ((MonoidHom.id G).prodMap d).comp (MonoidHom.inl G G) = MonoidHom.inl G U := by
    ext g <;> simp
  have er : ((MonoidHom.id G).prodMap d).comp (MonoidHom.inr G G) =
      (MonoidHom.inr G U).comp d := by
    ext g <;> simp
  rw [e, homologyMap_comp, (mem_primitiveHomology k).1 hx, map_add, ← homologyMap_comp,
    ← homologyMap_comp, el, er, homologyMap_comp,
    primitive_eq_zero hm (map_mem_primitiveHomology k d hx), map_zero, add_zero]

/-- The form used for block matrices: if `Ψ : G × U → H` is a homomorphism, `g ↦ Ψ (g, d g)` and
`g ↦ Ψ (g, 1)` agree on primitive classes of degree `≥ 2`. -/
theorem homologyMap_twist_primitive {k : Type} [CommRing k] [IsSemisimpleRing k] [Algebra ℚ k]
    {G U H : Type} [Group G] [CommGroup U] [Group H] (Ψ : G × U →* H) (d : G →* U) {m : ℕ}
    (hm : 2 ≤ m) {x : groupHomology (Rep.trivial k G k) m}
    (hx : x ∈ primitiveHomology k G m) :
    homologyMap k (Ψ.comp ((MonoidHom.id G).prod d)) m x =
      homologyMap k (Ψ.comp (MonoidHom.inl G U)) m x := by
  rw [homologyMap_comp, homologyMap_comp, homologyMap_prod_primitive d hm hx]

end KTheory
