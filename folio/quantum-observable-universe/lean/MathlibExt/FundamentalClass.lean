import MathlibExt.LocalSections

/-!
# The fundamental class of a closed manifold (Hatcher, Theorem 3.26)

Let `M` be a compact Hausdorff space locally homeomorphic to a real inner product space of dimension
`n + 1`, and `k` any commutative ring.

* `H_i(M; k) = 0` for `i > n + 1` (`vanishing_above`).
* `H_{n+1}(M; k)` is the module of sections of the local homology `x ↦ H_{n+1}(M, M ∖ x; k)`, by
  sending a class to its restrictions to points (`homologyEquivSections`).
* An orientation is a section that generates the local homology at every point (`Orientation`); it is
  the section of exactly one class of `H_{n+1}(M; k)` (`fundamental_class`), the fundamental class
  (`fundamentalClass`).
* If `M` is connected, a class of `H_{n+1}(M; k)` is determined by its restriction to any one point
  (`toPoint_injective`), so a class with the right restriction at one point is the fundamental class
  (`eq_fundamental_of_local`). If `M` is moreover oriented, `H_{n+1}(M; k) → H_{n+1}(M, M ∖ x; k)` is
  bijective (`toPoint_bijective`), and `H_{n+1}(M; k)` is free of rank one on the fundamental class
  (`bijective_smul_fundamentalClass`).

**Why.** `H_i(M)` is `H_i(M, M ∖ K)` for the compact set `K = M`, so these are Lemma 3.27
(`MathlibExt.CompactGood`, `MathlibExt.CompactExtends`) for `K = M`, and the connected case is that a
section is determined by one value (`MathlibExt.LocalSections.eq_of_eq_at`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FundamentalClass

open Set CategoryTheory CategoryTheory.Limits Module MathlibExt.SingularSubdivision
  MathlibExt.MayerVietorisChains MathlibExt.RelativeChains MathlibExt.TripleChains
  MathlibExt.SingularAffine MathlibExt.SingularNaturality MathlibExt.LocalHomology
  MathlibExt.ManifoldLocalHomology MathlibExt.CompactVanishing MathlibExt.LocalSections

variable (k : Type) [CommRing k] {M : Type} [TopologicalSpace M]

/-- `H_i(M) → H_i(M, M ∖ M)` is an isomorphism: there are no simplices in the empty set. -/
theorem isIso_toRelHS_univ (i : ℕ) : IsIso (toRelHS k (univ : Set M) i) := by
  have h0 : ∀ j, IsZero ((onSetCpx k (inS (univ : Set M)ᶜ)).cpx.X j) := fun j =>
    ModuleCat.isZero_iff_subsingleton.2 (subsingleton_of_forall_eq 0 fun y => Subtype.ext
      (Finsupp.support_eq_empty.1 (Finset.eq_empty_of_forall_notMem fun σ hσ => by
        obtain ⟨_, h⟩ := (Finsupp.mem_supported k _).1 y.2 hσ
        exact h (mem_range_self (MathlibExt.LinearSimplices.vert j 0)) (mem_univ _))))
  haveI : QuasiIso (proj (onSetCpx k (inS (univ : Set M)ᶜ)) (topCpx k (singular M))) :=
    quasiIso_g_of_acyclic (relSC_shortExact (onSet_le_top (inS (univ : Set M)ᶜ))) fun j =>
      ShortComplex.isZero_homology_of_isZero_X₂ _ (h0 j)
  exact inferInstanceAs (IsIso (HomologicalComplex.homologyMap _ i))

variable {k}

/-- Restricting `H_i(M) → H_i(M, M ∖ A)` further to a point, on elements. -/
theorem restrict_toRelHS {A B : Set M} (h : A ⊆ B) (i : ℕ) (c : (fullCpx k (singular M)).homology i) :
    restrictHS k h i (toRelHS k B i c) = toRelHS k A i c := by
  rw [← ConcreteCategory.comp_apply, toRelHS_restrictHS]

/-- The restrictions of a class to points form a section. -/
theorem toPoint_mem_sections {n : ℕ} (c : (fullCpx k (singular M)).homology (n + 1)) :
    (fun x => toRelHS k {x} (n + 1) c) ∈ sections k M n := fun x =>
  ⟨univ, isOpen_univ, mem_univ x, toRelHS k univ (n + 1) c, fun _ _ => restrict_toRelHS _ _ c⟩

variable (k M) in
/-- **An orientation**: a section of the local homology that generates it at every point. -/
structure Orientation (n : ℕ) where
  /-- The local class at each point. -/
  μ : ∀ x : M, relHS k M {x}ᶜ (n + 1)
  /-- It generates the local homology. -/
  gen : ∀ x, Submodule.span k {μ x} = ⊤
  /-- Near each point the local classes come from one class. -/
  locallyConsistent : μ ∈ sections k M n

/-- In a module isomorphic to `k`, a generator is a basis: `r ↦ r • m` is bijective. -/
theorem bijective_smul_of_span {N : ModuleCat.{0} k} (e : N ≅ ModuleCat.of k k) {m : N}
    (hm : Submodule.span k {m} = ⊤) : Function.Bijective fun r : k => r • m := by
  have hs : Function.Surjective fun r : k => r • m := fun y =>
    Submodule.mem_span_singleton.1 (hm.ge (Submodule.mem_top (x := y)))
  refine ⟨fun r s hrs => ?_, hs⟩
  obtain ⟨t, ht⟩ := hs (e.inv (1 : k))
  let u : k := e.hom m
  have hu : t * u = 1 := by
    have h1 : e.hom (t • m) = (1 : k) := by
      rw [show t • m = e.inv (1 : k) from ht, ← ConcreteCategory.comp_apply, e.inv_hom_id]
      rfl
    rwa [map_smul] at h1
  have h2 : r * u = s * u := by
    have := congrArg e.hom hrs
    simp only [map_smul] at this
    exact this
  calc r = r * u * t := by rw [mul_assoc, mul_comm u t, hu, mul_one]
    _ = s := by rw [h2, mul_assoc, mul_comm u t, hu, mul_one]

variable [T2Space M] [CompactSpace M] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] {n : ℕ} (hE : finrank ℝ E = n + 1)
  (hloc : ∀ x : M, ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))

include hE hloc

/-- **The homology of a closed manifold vanishes above its dimension.** -/
theorem vanishing_above {i : ℕ} (hi : n + 1 < i) : IsZero ((fullCpx k (singular M)).homology i) :=
  haveI := isIso_toRelHS_univ k (M := M) i
  IsZero.of_iso ((CompactGood.good_of_isCompact hE hloc isCompact_univ).1 i hi)
    (asIso (toRelHS k (univ : Set M) i))

/-- **A class in the top degree is determined by its restrictions to points.** -/
theorem eq_of_toPoint {c d : (fullCpx k (singular M)).homology (n + 1)}
    (h : ∀ x, toRelHS k {x} (n + 1) c = toRelHS k {x} (n + 1) d) : c = d := by
  haveI := isIso_toRelHS_univ k (M := M) (n + 1)
  refine (ConcreteCategory.bijective_of_isIso (toRelHS k (univ : Set M) (n + 1))).1 ?_
  exact (CompactGood.good_of_isCompact hE hloc isCompact_univ).eq fun x _ => by
    rw [restrict_toRelHS, restrict_toRelHS, h x]

/-- **Every section comes from a unique class in the top degree.** -/
theorem exists_unique_class {μ : ∀ x : M, relHS k M {x}ᶜ (n + 1)} (hμ : μ ∈ sections k M n) :
    ∃! c : (fullCpx k (singular M)).homology (n + 1), ∀ x, toRelHS k {x} (n + 1) c = μ x := by
  haveI := isIso_toRelHS_univ k (M := M) (n + 1)
  obtain ⟨α, hα⟩ := CompactExtends.extends_of_isCompact hE hloc isCompact_univ fun x _ => hμ x
  obtain ⟨c, rfl⟩ := (ConcreteCategory.bijective_of_isIso (toRelHS k (univ : Set M) (n + 1))).2 α
  have hc : ∀ x, toRelHS k {x} (n + 1) c = μ x := fun x => by
    rw [← hα x (mem_univ x), restrict_toRelHS]
  exact ⟨c, hc, fun d hd => eq_of_toPoint hE hloc fun x => (hd x).trans (hc x).symm⟩

/-- **The top homology of a closed manifold is the module of sections of its local homology.** -/
def homologyEquivSections : (fullCpx k (singular M)).homology (n + 1) ≃ₗ[k] sections k M n :=
  LinearEquiv.ofBijective
    { toFun := fun c => ⟨fun x => toRelHS k {x} (n + 1) c, toPoint_mem_sections c⟩
      map_add' := fun _ _ => Subtype.ext (funext fun _ => map_add _ _ _)
      map_smul' := fun _ _ => Subtype.ext (funext fun _ => map_smul _ _ _) }
    ⟨fun _ _ h => eq_of_toPoint hE hloc fun x => congrFun (congrArg Subtype.val h) x,
      fun μ => (exists_unique_class hE hloc μ.2).exists.imp fun _ hc => Subtype.ext (funext hc)⟩

/-- **The fundamental class** of an oriented closed manifold: the one class of `H_{n+1}(M; k)` whose
restriction to each point is the orientation there. -/
theorem fundamental_class (o : Orientation k M n) :
    ∃! c : (fullCpx k (singular M)).homology (n + 1), ∀ x, toRelHS k {x} (n + 1) c = o.μ x :=
  exists_unique_class hE hloc o.locallyConsistent

/-- The fundamental class. -/
def fundamentalClass (o : Orientation k M n) : (fullCpx k (singular M)).homology (n + 1) :=
  (homologyEquivSections hE hloc).symm ⟨o.μ, o.locallyConsistent⟩

theorem toPoint_fundamentalClass (o : Orientation k M n) (x : M) :
    toRelHS k {x} (n + 1) (fundamentalClass hE hloc o) = o.μ x :=
  congrFun (congrArg Subtype.val ((homologyEquivSections (k := k) hE hloc).apply_symm_apply
    ⟨o.μ, o.locallyConsistent⟩)) x

section connected

variable [PreconnectedSpace M]

/-- **On a connected closed manifold a top class is determined at one point.** -/
theorem toPoint_injective (x : M) : Function.Injective (toRelHS k {x} (n + 1)) := fun c d h =>
  eq_of_toPoint hE hloc fun y =>
    congrFun (eq_of_eq_at hloc (toPoint_mem_sections c) (toPoint_mem_sections d) h) y

/-- **A class with the right restriction at one point is the fundamental class.** -/
theorem eq_fundamental_of_local (o : Orientation k M n)
    {c : (fullCpx k (singular M)).homology (n + 1)} (x : M)
    (h : toRelHS k {x} (n + 1) c = o.μ x) : c = fundamentalClass hE hloc o :=
  toPoint_injective hE hloc x (h.trans (toPoint_fundamentalClass hE hloc o x).symm)

/-- **On a connected oriented closed manifold** `H_{n+1}(M) → H_{n+1}(M, M ∖ x)` is bijective. -/
theorem toPoint_bijective (o : Orientation k M n) (x : M) :
    Function.Bijective (toRelHS k {x} (n + 1)) := by
  refine ⟨toPoint_injective hE hloc x, fun α => ?_⟩
  obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.1 ((o.gen x).ge (Submodule.mem_top (x := α)))
  exact ⟨r • fundamentalClass hE hloc o, by rw [map_smul, toPoint_fundamentalClass]⟩

/-- **The top homology of a connected oriented closed manifold is free on the fundamental class.** -/
theorem bijective_smul_fundamentalClass [Nonempty M] (o : Orientation k M n) :
    Function.Bijective fun r : k => r • fundamentalClass hE hloc o := by
  obtain ⟨x⟩ := ‹Nonempty M›
  obtain ⟨U, hU, hx, ⟨h⟩⟩ := hloc x
  obtain ⟨e⟩ := manifold_local_top k hU hx h hE
  refine (Function.Bijective.of_comp_iff' (toPoint_bijective hE hloc o x) _).1 ?_
  have : (toRelHS k {x} (n + 1)) ∘ (fun r : k => r • fundamentalClass hE hloc o) =
      fun r : k => r • o.μ x := funext fun r => by
    rw [Function.comp_apply, map_smul, toPoint_fundamentalClass]
  rw [this]
  exact bijective_smul_of_span e (o.gen x)

end connected

end MathlibExt.FundamentalClass

end
