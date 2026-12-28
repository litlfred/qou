import MathlibExt.AlternatingCoordinates
import MathlibExt.ConfigurationClass
import MathlibExt.GroupHomologyPermutation

/-!
# Group extensions with central elements that kill the homology of the kernel

Let `π : G → L` be a surjective homomorphism of groups with kernel `B`, and let `k` be a commutative ring.
Let `g_j` be finitely many elements of `G` with `π (g_j)` in the centre of `L`, and let `c_j ∈ k` with
`∑ c_j = 1`. Suppose that `∑ c_j (conj g_j)_* = 0` on `H_q(B; k)` for `1 ≤ q ≤ m`.

* `CentralKill.homologyMap_injective`: then `H_q(G; k) → H_q(L; k)` is injective for `q ≤ m`.

The proof uses the exact complex of lists of elements of `L`, on which `G` acts through `π`. The
operator `∑ c_j ρ_j`, with `ρ_j` the right multiplication by `π (g_j)⁻¹`, is the identity on the trivial
representation and zero on `H_q(G; C_n)` for `1 ≤ q ≤ m`, `n ≥ 1`. The long exact sequences show that a power
of it is zero on the kernel of `H_q(G; k) → H_q(L; k)`.
-/

open CategoryTheory groupHomology Finsupp OrderedClique KTheory

universe u

namespace groupHomology

variable {k G : Type u} [CommRing k] [Group G]

noncomputable section

/-- The connecting maps are natural for a homomorphism of groups. -/
theorem map_δ {H : Type u} [Group H] (f : G →* H) {S : ShortComplex (Rep k G)} {S' : ShortComplex (Rep k H)}
    (hS : S.ShortExact) (hS' : S'.ShortExact) (τ₁ : S.X₁ ⟶ (Action.res _ f).obj S'.X₁)
    (τ₂ : S.X₂ ⟶ (Action.res _ f).obj S'.X₂) (τ₃ : S.X₃ ⟶ (Action.res _ f).obj S'.X₃)
    (h₁ : τ₁ ≫ (Action.res _ f).map S'.f = S.f ≫ τ₂) (h₂ : τ₂ ≫ (Action.res _ f).map S'.g = S.g ≫ τ₃)
    (i j : ℕ) (hij : j + 1 = i) :
    δ hS i j hij ≫ groupHomology.map f τ₁ j = groupHomology.map f τ₃ i ≫ δ hS' i j hij := by
  let φ : S.map (chainsFunctor k G) ⟶ S'.map (chainsFunctor k H) :=
    { τ₁ := chainsMap f τ₁
      τ₂ := chainsMap f τ₂
      τ₃ := chainsMap f τ₃
      comm₁₂ := (chainsMap_comp f (MonoidHom.id H) τ₁ S'.f).symm.trans
        ((congrArg (chainsMap f) h₁).trans (chainsMap_comp (MonoidHom.id G) f S.f τ₂))
      comm₂₃ := (chainsMap_comp f (MonoidHom.id H) τ₂ S'.g).symm.trans
        ((congrArg (chainsMap f) h₂).trans (chainsMap_comp (MonoidHom.id G) f S.g τ₃)) }
  exact HomologicalComplex.HomologySequence.δ_naturality φ (map_chainsFunctor_shortExact hS)
    (map_chainsFunctor_shortExact hS') i j hij

/-- The connecting maps are natural for maps of representations. -/
theorem hmap_δ {S S' : ShortComplex (Rep k G)} (hS : S.ShortExact) (hS' : S'.ShortExact) (φ : S ⟶ S')
    (n : ℕ) (x : groupHomology S.X₃ (n + 1)) : hmap φ.τ₁ n ((δ hS (n + 1) n rfl).hom x) =
      (δ hS' (n + 1) n rfl).hom (hmap φ.τ₃ (n + 1) x) :=
  congrArg (fun F => F.hom x) (map_δ (MonoidHom.id G) hS hS' φ.τ₁ φ.τ₂ φ.τ₃ φ.comm₁₂ φ.comm₂₃ (n + 1) n rfl)

theorem proj_rho (A : Rep k G) (g : G) (x : A) : (H0π A).hom (A.ρ g x) = (H0π A).hom x := by
  have h : Function.Injective (H0Iso A).hom.hom := (ModuleCat.mono_iff_injective _).1 inferInstance
  refine h ?_
  have e := fun y : A => congrArg (fun F => F.hom y) (H0π_comp_H0Iso_hom A)
  exact (e _).trans ((Representation.Coinvariants.mk_self_apply A.ρ g x).trans (e x).symm)

variable [DecidableEq G]

/-- A translate `g x` of a vector fixed by a subgroup that `g` normalises gives the same map as `x`, up to
the conjugation by `g`. -/
theorem fixedMap_conj (S : Subgroup G) (C : Rep k G) (n : ℕ) (g : G) (c : S →* S)
    (hc : ∀ s : S, (c s : G) = g * s * g⁻¹) (x y : fixedBy S C) (hy : (y : C) = C.ρ g x)
    (z : groupHomology (Rep.trivial k S k) n) :
    fixedMap S C n y (homologyMap k c n z) = fixedMap S C n x z := by
  refine Eq.trans ?_ (map_conj C g n (fixedMap S C n x z))
  have e := groupHomology.map_comp (A := Rep.trivial k S k) (B := C) (C := C) S.subtype
    (MulAut.conj g).toMonoidHom (fixedHom S C x) (conjSelfHom C g) n
  refine Eq.trans ?_ (congrArg (fun φ => φ.hom z) e)
  have e' := groupHomology.map_comp (A := Rep.trivial k S k) (B := Rep.trivial k S k) (C := C) c S.subtype
    (𝟙 _) (fixedHom S C y) n
  refine (congrArg (fun φ => φ.hom z) e').symm.trans ?_
  have hf : S.subtype.comp c = (MulAut.conj g).toMonoidHom.comp S.subtype := MonoidHom.ext hc
  have key : ∀ (f f' : S →* G) (_ : f = f') (φ : Rep.trivial k S k ⟶ (Action.res _ f).obj C)
      (φ' : Rep.trivial k S k ⟶ (Action.res _ f').obj C), φ.hom.hom (1 : k) = φ'.hom.hom (1 : k) →
        (groupHomology.map f φ n).hom z = (groupHomology.map f' φ' n).hom z := by
    rintro f _ rfl φ φ' hφ
    refine congrArg (fun ψ => (groupHomology.map f ψ n).hom z) ?_
    ext1
    exact ModuleCat.hom_ext (LinearMap.ext_ring hφ)
  refine key _ _ hf _ _ ?_
  change (1 : k) • (y : C) = C.ρ g ((1 : k) • (x : C))
  rw [one_smul, one_smul, hy]

end

end groupHomology

namespace CentralKill

variable (k : Type u) [CommRing k] {G L : Type u} [Group G] [Group L]

noncomputable section

/-- The set `L` with the action of `G` through `π`. -/
def Via (_ : G →* L) : Type u := L

variable (π : G →* L)

instance : MulAction G (Via π) where
  smul g x := π g * (show L from x)
  one_smul x := (congrArg (· * (show L from x)) (map_one π)).trans (one_mul _)
  mul_smul g h x := (congrArg (· * (show L from x)) (map_mul π g h)).trans (mul_assoc _ _ _)

instance : MulAction L (Via π) := inferInstanceAs (MulAction L L)

instance : MulAction Lᵐᵒᵖ (Via π) := inferInstanceAs (MulAction Lᵐᵒᵖ L)

theorem smul_comm_op (g : G) (a : Lᵐᵒᵖ) (x : Via π) : g • a • x = a • g • x :=
  (mul_assoc (π g) (show L from x) a.unop).symm

/-- All lists. -/
abbrev T : Set (List (Via π)) := Set.univ

theorem hT : SublistClosed (T π) := fun _ _ => trivial

theorem hG (g : G) : ∀ l ∈ T π, l.map (g • ·) ∈ T π := fun _ _ => trivial

theorem hL (g : L) : ∀ l ∈ T π, l.map (g • ·) ∈ T π := fun _ _ => trivial

theorem acyc (n : ℕ) : Acyc k (T π) n := fun _ hz h₀ =>
  exists_cone_lev (T := T π) (X := T π) (e := (show Via π from (1 : L))) (fun _ _ => trivial) hz h₀

variable {J : Type*} [Fintype J] (c : J → k) (a : J → L)

/-- The operator `∑ c_j ρ_j` on chains, with `ρ_j` the right multiplication by `a_j`. -/
def op : (List (Via π) →₀ k) →ₗ[k] (List (Via π) →₀ k) :=
  ∑ j, c j • listRep k Lᵐᵒᵖ (Via π) (MulOpposite.op (a j))

theorem op_apply (z : List (Via π) →₀ k) :
    op k π c a z = ∑ j, c j • listRep k Lᵐᵒᵖ (Via π) (MulOpposite.op (a j)) z := by
  rw [op, LinearMap.sum_apply]; rfl

theorem op_mem (n : ℕ) : ∀ z ∈ supported k k (lev (T π) n), op k π c a z ∈ supported k k (lev (T π) n) := by
    intro z hz
    rw [op_apply]
    exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _
      (listRep_mem k (G := Lᵐᵒᵖ) (T := T π) (fun _ _ _ => trivial) n _ z hz)

theorem bdry_op (z : List (Via π) →₀ k) : bdry k (Via π) (op k π c a z) = op k π c a (bdry k (Via π) z) := by
  rw [op_apply, op_apply, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [map_smul, listRep_apply, listRep_apply, bdry_mapDomain]

theorem op_mem_cyc (n : ℕ) : ∀ z ∈ cyc k (T π) n, op k π c a z ∈ cyc k (T π) n := fun z hz =>
  ⟨op_mem k π c a n z hz.1, by
    change bdry k _ _ = 0
    rw [bdry_op, LinearMap.mem_ker.1 hz.2, map_zero]⟩

theorem listRep_comm (g : G) (b : Lᵐᵒᵖ) (z : List (Via π) →₀ k) :
    listRep k Lᵐᵒᵖ (Via π) b (listRep k G (Via π) g z) =
      listRep k G (Via π) g (listRep k Lᵐᵒᵖ (Via π) b z) := by
  rw [listRep_apply, listRep_apply, listRep_apply, listRep_apply, ← mapDomain_comp, ← mapDomain_comp]
  refine congrArg (mapDomain · z) (funext fun l => ?_)
  rw [Function.comp_apply, Function.comp_apply, List.map_map, List.map_map]
  exact List.map_congr_left fun x _ => (smul_comm_op π g b x).symm

theorem op_listRep (g : G) (z : List (Via π) →₀ k) :
    op k π c a (listRep k G (Via π) g z) = listRep k G (Via π) g (op k π c a z) := by
  rw [op_apply, op_apply, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [map_smul, listRep_comm]

/-- The operator on the chains of length `n`. -/
def opC (n : ℕ) : chainRep k (hG π) n ⟶ chainRep k (hG π) n where
  hom := ModuleCat.ofHom ((op k π c a).restrict (op_mem k π c a n))
  comm g := ModuleCat.hom_ext (LinearMap.ext fun z => Subtype.ext (op_listRep k π c a g z.1))

/-- The operator on the cycles of length `n`. -/
def opZ (n : ℕ) : cycRep k (hG π) n ⟶ cycRep k (hG π) n where
  hom := ModuleCat.ofHom ((op k π c a).restrict (op_mem_cyc k π c a n))
  comm g := ModuleCat.hom_ext (LinearMap.ext fun z => Subtype.ext (op_listRep k π c a g z.1))

/-- The operator on the exact sequence of the cycles. -/
def opS (n : ℕ) : cycSequence k (hT π) (hG π) n ⟶ cycSequence k (hT π) (hG π) n where
  τ₁ := opZ k π c a (n + 1)
  τ₂ := opC k π c a (n + 1)
  τ₃ := opZ k π c a n
  comm₁₂ := rfl
  comm₂₃ := Action.Hom.ext (ModuleCat.hom_ext (LinearMap.ext fun z =>
    Subtype.ext (bdry_op k π c a z.1)))

theorem nilOp_zero (hc : ∑ j, c j = 1) : nilHom k (hG π) trivial ≫ opZ k π c a 0 = nilHom k (hG π) trivial :=
  Action.Hom.ext (ModuleCat.hom_ext (LinearMap.ext fun r => Subtype.ext (by
    change op k π c a (single [] r) = single [] r
    rw [op_apply]
    simp only [listRep_single, List.map_nil, ← Finset.sum_smul, hc, one_smul])))

/-- The quotient map on the cycles, along `π`. -/
def toL (n : ℕ) : cycRep k (hG π) n ⟶ (Action.res _ π).obj (cycRep k (hL π) n) where
  hom := ModuleCat.ofHom LinearMap.id
  comm _ := rfl

/-- The quotient map on the chains, along `π`. -/
def toLC (n : ℕ) : chainRep k (hG π) n ⟶ (Action.res _ π).obj (chainRep k (hL π) n) where
  hom := ModuleCat.ofHom LinearMap.id
  comm _ := rfl

/-- `H_q(G; Z_n) → H_q(L; Z_n)`. -/
def quot (n q : ℕ) : groupHomology (cycRep k (hG π) n) q →ₗ[k] groupHomology (cycRep k (hL π) n) q :=
  (groupHomology.map π (toL k π n) q).hom

theorem quot_zero_injective (hπ : Function.Surjective π) (n : ℕ) (y : groupHomology (cycRep k (hG π) n) 0)
    (hy : quot k π n 0 y = 0) : y = 0 := by
  obtain ⟨z, rfl⟩ := (ModuleCat.epi_iff_surjective (H0π (cycRep k (hG π) n))).1 inferInstance y
  let φ : cycRep k (hL π) n ⟶ Rep.trivial k L (groupHomology (cycRep k (hG π) n) 0) :=
    { hom := ModuleCat.ofHom (H0π (cycRep k (hG π) n)).hom
      comm := fun g => ModuleCat.hom_ext (LinearMap.ext fun x => by
        obtain ⟨g, rfl⟩ := hπ g
        exact proj_rho (cycRep k (hG π) n) g x) }
  have h₁ : quot k π n 0 ((H0π (cycRep k (hG π) n)).hom z) = (H0π (cycRep k (hL π) n)).hom z :=
    congrArg (fun F => F.hom z) (H0π_comp_map (A := cycRep k (hG π) n) (B := cycRep k (hL π) n) π (toL k π n))
  have h₂ := coinv_π k (cycRep k (hL π) n) φ z
  have h₃ : (H0π (cycRep k (hL π) n)).hom z = 0 := h₁.symm.trans hy
  rw [h₃, map_zero] at h₂
  exact h₂.symm

/-! ### The operator on the homology with coefficients in the chains -/

section Orbits

variable (n : ℕ)

/-- A nonempty list, as its first entry and the rest. -/
abbrev Pt : Type u := Via π × {l : List (Via π) // l.length = n}

instance : MulAction G (Pt π n) where
  smul g x := (g • x.1, ⟨x.2.1.map (g • ·), (List.length_map _).trans x.2.2⟩)
  one_smul x := Prod.ext (one_smul G x.1) (Subtype.ext (by
    change x.2.1.map ((1 : G) • ·) = x.2.1
    simp))
  mul_smul g h x := Prod.ext (mul_smul g h x.1) (Subtype.ext (by
    change x.2.1.map ((g * h) • ·) = (x.2.1.map (h • ·)).map (g • ·)
    rw [List.map_map]
    exact List.map_congr_left fun _ _ => mul_smul g h _))

theorem map_eq_self (l : List (Via π)) (g : G) (hg : π g = 1) : l.map (g • ·) = l := by
  refine (List.map_congr_left fun x _ => ?_).trans (List.map_id l)
  exact (congrArg (· * (show L from x)) hg).trans (one_mul _)

/-- The orbits of `G` on nonempty lists. -/
def orbits (hπ : Function.Surjective π) : OrbitData G (Pt π n) {l : List (Via π) // l.length = n} where
  idx x := ⟨x.2.1.map fun y => ((show L from x.1)⁻¹ * (show L from y) : L),
    (List.length_map _).trans x.2.2⟩
  idx_smul g x := Subtype.ext (by
    change (x.2.1.map (g • ·)).map (fun y => ((π g * (show L from x.1))⁻¹ * (show L from y) : L)) = _
    rw [List.map_map]
    refine List.map_congr_left fun y _ => ?_
    change (π g * (show L from x.1))⁻¹ * (π g * (show L from y)) = _
    group)
  rep m := ((1 : L), m)
  idx_rep m := Subtype.ext ((List.map_congr_left fun x _ => by
    change ((1 : L)⁻¹ * (show L from x) : L) = id x
    rw [inv_one, one_mul]; rfl).trans (List.map_id _))
  exists_smul x := by
    obtain ⟨g, hg⟩ := hπ x.1
    refine ⟨g, Prod.ext ((mul_one (π g)).trans hg) (Subtype.ext ?_)⟩
    change (x.2.1.map _).map (g • ·) = x.2.1
    rw [List.map_map]
    refine (List.map_congr_left fun y _ => ?_).trans (List.map_id _)
    change π g * ((show L from x.1)⁻¹ * (show L from y)) = y
    rw [hg, mul_inv_cancel_left]

/-- The chains as a permutation module. -/
def ofPt : Rep.ofMulActionFinsupp k G (Pt π n) ⟶ chainRep k (hG π) (n + 1) where
  hom := ModuleCat.ofHom (LinearMap.codRestrict _
    (lmapDomain k k fun x : Pt π n => x.1 :: x.2.1) fun z => by
      induction z using Finsupp.induction_linear with
      | zero => rw [map_zero]; exact zero_mem _
      | add x y hx hy => rw [map_add]; exact add_mem hx hy
      | single x r =>
        rw [lmapDomain_apply, mapDomain_single]
        exact single_mem_supported k r ⟨trivial, congrArg (· + 1) x.2.2⟩)
  comm g := ModuleCat.hom_ext (LinearMap.ext fun z => Subtype.ext (by
    change mapDomain _ (mapDomain (g • ·) z) = listRep k G (Via π) g (mapDomain _ z)
    rw [listRep_apply, ← mapDomain_comp, ← mapDomain_comp]
    rfl))

/-- The inverse of `ofPt`, on lists. -/
def split : List (Via π) → Pt π n
  | [] => ((1 : L), ⟨List.replicate n (1 : L), List.length_replicate⟩)
  | x :: l => if h : l.length = n then (x, ⟨l, h⟩) else
    ((1 : L), ⟨List.replicate n (1 : L), List.length_replicate⟩)

theorem split_cons (x : Pt π n) : split π n (x.1 :: x.2.1) = x := dif_pos x.2.2

theorem ofPt_bijective : Function.Bijective (ofPt k π n).hom.hom := by
  constructor
  · intro x y h
    have h' := congrArg (mapDomain (split π n)) (congrArg Subtype.val h)
    change mapDomain _ (mapDomain _ x) = mapDomain _ (mapDomain _ y) at h'
    rw [← mapDomain_comp, ← mapDomain_comp] at h'
    have e : split π n ∘ (fun x : Pt π n => x.1 :: x.2.1) = id := funext (split_cons π n)
    rwa [e, mapDomain_id, mapDomain_id] at h'
  · rintro ⟨z, hz⟩
    have : supported k k (lev (T π) (n + 1)) ≤
        LinearMap.range (lmapDomain k k fun x : Pt π n => x.1 :: x.2.1) := by
      rw [supported_eq_span_single, Submodule.span_le]
      rintro _ ⟨l, hl, rfl⟩
      match l, hl with
      | x :: l, hl => exact ⟨single (x, ⟨l, Nat.succ.inj hl.2⟩) 1, by
          rw [lmapDomain_apply, mapDomain_single]⟩
    obtain ⟨w, hw⟩ := this hz
    exact ⟨w, Subtype.ext hw⟩

theorem hmap_ofPt_surjective (q : ℕ) : Function.Surjective (hmap (ofPt k π n) q) := by
  have h : IsIso (ofPt k π n).hom := (ConcreteCategory.isIso_iff_bijective _).2 (ofPt_bijective k π n)
  have : IsIso (ofPt k π n) := Action.isIso_of_hom_isIso _
  exact ((ModuleCat.epi_iff_surjective ((functor k G q).map (ofPt k π n))).1 inferInstance)

variable {n}

/-- The list `1 :: l` as a vector fixed by the kernel. -/
def oneVec (l : {l : List (Via π) // l.length = n}) : fixedBy π.ker (chainRep k (hG π) (n + 1)) :=
  ⟨⟨single ((1 : L) :: l.1) 1, single_mem_supported k 1 ⟨trivial, congrArg (· + 1) l.2⟩⟩, fun s hs =>
    Subtype.ext (by
      change listRep k G (Via π) s (single ((1 : L) :: l.1) 1) = _
      rw [listRep_single, map_eq_self π _ s hs])⟩

variable [DecidableEq G]

omit [DecidableEq G] in
theorem ker_le (hπ : Function.Surjective π) (l) :
    π.ker ≤ MulAction.stabilizer G ((orbits π n hπ).rep l) := fun s hs =>
  Prod.ext ((congrArg (· * (1 : L)) (show π s = 1 from hs)).trans (one_mul _))
    (Subtype.ext (map_eq_self π _ s hs))

/-- `H_q(G; C_{n+1})` is generated by the images of `H_q(ker π; k)` for the lists `1 :: l`. -/
theorem induction_chains [DecidableEq L] (hπ : Function.Surjective π) (q : ℕ)
    {P : groupHomology (chainRep k (hG π) (n + 1)) q → Prop} (h0 : P 0)
    (hadd : ∀ x y, P x → P y → P (x + y))
    (h : ∀ l z, P (fixedMap π.ker _ q (oneVec k π l) z)) (x) : P x := by
  have : DecidableEq (Via π) := inferInstanceAs (DecidableEq L)
  obtain ⟨y, rfl⟩ := hmap_ofPt_surjective k π n q x
  obtain ⟨f, rfl⟩ := ((orbits π n hπ).permMap_bijective k π.ker (ker_le π hπ) q fun l => by
    have e : π.ker = MulAction.stabilizer G ((orbits π n hπ).rep l) :=
      le_antisymm (ker_le π hπ l) fun s hs => by
        have := congrArg Prod.fst (show s • (orbits π n hπ).rep l = _ from hs)
        exact (mul_one (π s)).symm.trans this
    exact homologyMap_equiv_bijective k (MulEquiv.subgroupCongr e) q).2 y
  induction f using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero]; exact h0
  | add f g hf hg => rw [map_add, map_add]; exact hadd _ _ hf hg
  | single l z =>
    rw [OrbitData.permMap_single, OrbitData.hmap_fixedMap]
    have e : OrbitData.fixedImage k (ofPt k π n) ((orbits π n hπ).vec k π.ker (ker_le π hπ) l) = oneVec k π l :=
      Subtype.ext (Subtype.ext (mapDomain_single (f := fun x : Pt π n => x.1 :: x.2.1)))
    rw [e]
    exact h l z

/-- The conjugation of `ker π` by `g`. -/
def conjKer (g : G) : π.ker →* π.ker :=
  ((MulAut.conj g).toMonoidHom.comp π.ker.subtype).codRestrict π.ker fun s => by
    change π (g * s * g⁻¹) = 1
    rw [map_mul, map_mul, show π s = 1 from s.2, mul_one, ← map_mul, mul_inv_cancel, map_one]

variable (g : J → G)

/-- The operator is zero on the homology with coefficients in the chains. -/
theorem hmap_opC_eq_zero [DecidableEq L] (hπ : Function.Surjective π)
    (hg : ∀ j x, π (g j) * x = x * π (g j)) {q : ℕ}
    (h : ∀ z : groupHomology (Rep.trivial k π.ker k) q, ∑ j, c j • homologyMap k (conjKer π (g j)) q z = 0)
    (x : groupHomology (chainRep k (hG π) (n + 1)) q) :
    hmap (opC k π c (fun j => π (g j)⁻¹) (n + 1)) q x = 0 := by
  induction x using induction_chains k π hπ q with
  | h0 => exact map_zero _
  | hadd x y hx hy => rw [map_add, hx, hy, add_zero]
  | h l z =>
    rw [OrbitData.hmap_fixedMap]
    have hy (j : J) : ∃ y : fixedBy π.ker (chainRep k (hG π) (n + 1)),
        (y : chainRep k (hG π) (n + 1)) = (chainRep k (hG π) (n + 1)).ρ (g j)⁻¹ (oneVec k π l) := by
      refine ⟨⟨_, fun s hs => ?_⟩, rfl⟩
      have e : s * (g j)⁻¹ = (g j)⁻¹ * (g j * s * (g j)⁻¹) := by group
      rw [← Module.End.mul_apply, ← map_mul, e, map_mul, Module.End.mul_apply]
      exact congrArg _ ((oneVec k π l).2 _ (conjKer π (g j) ⟨s, hs⟩).2)
    choose y hy using hy
    have e : OrbitData.fixedImage k (opC k π c (fun j => π (g j)⁻¹) (n + 1)) (oneVec k π l) = ∑ j, c j • y j := by
      refine Subtype.ext (Subtype.ext ?_)
      rw [Submodule.coe_sum, Submodule.coe_sum]
      refine (op_apply k π c _ _).trans (Finset.sum_congr rfl fun j _ => ?_)
      change _ = c j • (show supported k k (lev (T π) (n + 1)) from (y j).1).1
      rw [hy j]
      change _ = c j • listRep k G (Via π) (g j)⁻¹ (single ((1 : L) :: l.1) 1)
      rw [listRep_single]
      refine congrArg (c j • ·) ((listRep_single _ _ _ _).trans ?_)
      refine congrArg (single · (1 : k)) (List.map_congr_left fun x _ => ?_)
      change (show L from x) * π (g j)⁻¹ = π (g j)⁻¹ * (show L from x)
      rw [map_inv, eq_inv_mul_iff_mul_eq, ← mul_assoc, hg j, mul_inv_cancel_right]
    rw [e, map_sum, LinearMap.sum_apply]
    have e₂ (j : J) : fixedMap π.ker _ q (c j • y j) z =
        fixedMap π.ker _ q (oneVec k π l) (c j • homologyMap k (conjKer π (g j)) q z) := by
      rw [map_smul, LinearMap.smul_apply, map_smul]
      refine congrArg (c j • ·) (fixedMap_conj π.ker _ q (g j) (conjKer π (g j)) (fun _ => rfl) (y j)
        (oneVec k π l) ?_ z).symm
      rw [hy j, ← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one]
      rfl
    rw [Finset.sum_congr rfl fun j _ => e₂ j, ← map_sum, h z, map_zero]

end Orbits

/-! ### The operator on the kernel of the quotient map -/

section Main

variable [DecidableEq G] [DecidableEq L] (hπ : Function.Surjective π) (g : J → G)
  (hg : ∀ j x, π (g j) * x = x * π (g j)) (m : ℕ)
  (h : ∀ q, 1 ≤ q → q ≤ m → ∀ z : groupHomology (Rep.trivial k π.ker k) q,
    ∑ j, c j • homologyMap k (conjKer π (g j)) q z = 0)

include hπ hg h in
theorem iterate_eq_zero (q : ℕ) (hq : q ≤ m) (n : ℕ) (y : groupHomology (cycRep k (hG π) n) q)
    (hy : quot k π n q y = 0) : (hmap (opZ k π c (fun j => π (g j)⁻¹) n) q)^[q] y = 0 := by
  induction q generalizing n with
  | zero => exact quot_zero_injective k π hπ n y hy
  | succ q ih =>
    set a : J → L := fun j => π (g j)⁻¹
    have hS := cycSequence_shortExact k (hT π) (hG π) (acyc k π n)
    have hS' := cycSequence_shortExact k (hT π) (hL π) (acyc k π n)
    have h₁ : quot k π (n + 1) q ((δ hS (q + 1) q rfl).hom y) = 0 := by
      have e := congrArg (fun F => F.hom y) (map_δ π hS hS' (toL k π (n + 1)) (toLC k π (n + 1))
        (toL k π n) rfl rfl (q + 1) q rfl)
      refine e.trans ((congrArg (δ hS' (q + 1) q rfl).hom hy).trans (map_zero _))
    have h₂ := ih (by omega) (n + 1) _ h₁
    have h₃ (i : ℕ) : (hmap (opZ k π c a (n + 1)) q)^[i] ((δ hS (q + 1) q rfl).hom y) =
        (δ hS (q + 1) q rfl).hom ((hmap (opZ k π c a n) (q + 1))^[i] y) := by
      induction i with
      | zero => rfl
      | succ i hi =>
        rw [Function.iterate_succ_apply', Function.iterate_succ_apply', hi]
        exact hmap_δ hS hS (opS k π c a n) q _
    rw [h₃ q] at h₂
    obtain ⟨w, hw⟩ := (ShortComplex.moduleCat_exact_iff _).1
      (mapShortComplex₃_exact hS (i := q + 1) (j := q) rfl) _ h₂
    rw [Function.iterate_succ_apply', ← hw]
    have e := hmap_opC_eq_zero k π c (n := n) g hπ hg (h (q + 1) (by omega) hq) w
    have e₂ : hmap (opZ k π c a n) (q + 1) (hmap (toCyc k (hT π) (hG π) n) (q + 1) w) =
        hmap (toCyc k (hT π) (hG π) n) (q + 1) (hmap (opC k π c a (n + 1)) (q + 1) w) := by
      rw [← hmap_comp, ← hmap_comp]
      exact congrArg (fun φ => hmap φ (q + 1) w) (opS k π c a n).comm₂₃.symm
    exact e₂.trans ((congrArg _ e).trans (map_zero _))

/-- The value of a cycle of length `0`. -/
def cycNil : cycRep k (hG π) 0 ⟶ Rep.trivial k G k where
  hom := ModuleCat.ofHom (Finsupp.lapply [] ∘ₗ Submodule.subtype _)
  comm g := ModuleCat.hom_ext (LinearMap.ext fun z => by
    obtain ⟨w, hw⟩ : ∃ r, z.1 = single [] r := by
      refine ⟨z.1 [], Finsupp.ext fun l => ?_⟩
      by_cases hl : l = []
      · rw [hl, single_eq_same]
      · rw [single_eq_of_ne hl]
        by_contra h'
        exact hl (List.length_eq_zero_iff.1 (z.2.1 (mem_support_iff.2 h')).2)
    change (listRep k G (Via π) g z.1) [] = z.1 []
    rw [hw, listRep_single, List.map_nil])

include hπ hg h in
/-- **Central elements that kill the homology of the kernel.** Let `π : G → L` be surjective, let
`g_j ∈ G` have central image in `L`, and let `∑ c_j = 1`. If `∑ c_j (conj g_j)_* = 0` on `H_q(ker π; k)` for
`1 ≤ q ≤ m`, then `H_q(G; k) → H_q(L; k)` is injective for `q ≤ m`. -/
theorem homologyMap_injective (hc : ∑ j, c j = 1) (q : ℕ) (hq : q ≤ m) :
    Function.Injective (homologyMap k π q) := by
  refine (injective_iff_map_eq_zero _).2 fun y hy => ?_
  have h₁ : quot k π 0 q (hmap (nilHom k (hG π) trivial) q y) = 0 := by
    have e₁ := groupHomology.map_comp (A := Rep.trivial k G k) (B := cycRep k (hG π) 0)
      (C := cycRep k (hL π) 0) (MonoidHom.id G) π (nilHom k (hG π) trivial) (toL k π 0) q
    have e₂ := groupHomology.map_comp (A := Rep.trivial k G k) (B := Rep.trivial k L k)
      (C := cycRep k (hL π) 0) π (MonoidHom.id L) (𝟙 _) (nilHom k (hL π) trivial) q
    refine (congrArg (fun F => F.hom y) e₁).symm.trans ((congrArg (fun F => F.hom y) e₂).trans ?_)
    exact (congrArg (hmap (nilHom k (hL π) trivial) q) hy).trans (map_zero _)
  have h₂ := iterate_eq_zero k π c hπ g hg m h q hq 0 _ h₁
  have h₃ (i : ℕ) : (hmap (opZ k π c (fun j => π (g j)⁻¹) 0) q)^[i] (hmap (nilHom k (hG π) trivial) q y) =
      hmap (nilHom k (hG π) trivial) q y := by
    induction i with
    | zero => rfl
    | succ i hi =>
      rw [Function.iterate_succ_apply', hi, ← hmap_comp, nilOp_zero k π c _ hc]
  rw [h₃] at h₂
  have h₄ : nilHom k (hG π) trivial ≫ cycNil k π = 𝟙 (Rep.trivial k G k) :=
    Action.Hom.ext (ModuleCat.hom_ext (LinearMap.ext fun r => single_eq_same (a := ([] : List (Via π)))))
  have h₅ := congrArg (hmap (cycNil k π) q) h₂
  rw [← hmap_comp, h₄, map_zero] at h₅
  exact (homologyMap_id k q y).symm.trans h₅

end Main

end

end CentralKill
