import MathlibExt.AlternatingChains
import MathlibExt.GroupCohomologyResolution
import MathlibExt.GroupHomologyOrbit
import MathlibExt.RepExactSequence

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The complex of alternating chains on configurations

Let a group `G` act on a set `V`, and let `S n` be a set of `n`-tuples of points of `V` for each `n`,
stable under `G`, under permutations and under omitting a point: the configurations. Suppose that for every
finite set of configurations of `n` points there is a point that can be added to each of them. Then the
alternating chains on the configurations form an exact complex of representations of `G`.

* `AlternatingChains.Config`: such a family of sets.
* `AlternatingChains.Config.sequence_shortExact`: the sequence `0 → Z_{n+1} → C_{n+1} → Z_n → 0`, with
  `C_n` the chains and `Z_n` the cycles.
* `AlternatingChains.Config.orbitMap_surjective`: if `n!` is invertible in `k` and `G` acts transitively on
  `S n`, the homology of the stabiliser of a configuration maps onto `H_q(G; C_n)`.
* `AlternatingChains.Config.orbitMap_eq_zero`: classes from a subgroup of the stabiliser that commutes with an
  element of `G` that acts on the configuration by an odd permutation are zero.
-/

open CategoryTheory groupHomology Finsupp KTheory

universe u

namespace AlternatingChains

/-- The representation on a stable submodule. -/
noncomputable abbrev subRep {k G M : Type u} [CommRing k] [Group G] [AddCommGroup M] [Module k M]
    (ρ : Representation k G M) (W : Submodule k M) (h : ∀ g, ∀ z ∈ W, ρ g z ∈ W) : Rep k G :=
  Rep.of (X := W)
    { toFun g := (ρ g).restrict (h g)
      map_one' := LinearMap.ext fun z => Subtype.ext (by
        rw [LinearMap.restrict_coe_apply, map_one]; rfl)
      map_mul' g g' := LinearMap.ext fun z => Subtype.ext (by
        rw [LinearMap.restrict_coe_apply, map_mul]; rfl) }

/-- A family of configurations, stable under a group, permutations and faces. -/
structure Config (G V : Type u) [Group G] [MulAction G V] where
  /-- The configurations of `n` points. -/
  S (n : ℕ) : Set (Fin n → V)
  smul_mem {n : ℕ} (g : G) {x : Fin n → V} : x ∈ S n → g • x ∈ S n
  perm_mem {n : ℕ} (σ : Equiv.Perm (Fin n)) {x : Fin n → V} : x ∈ S n → x ∘ σ ∈ S n
  face_mem {n : ℕ} (i : Fin (n + 1)) {x : Fin (n + 1) → V} : x ∈ S (n + 1) → x ∘ i.succAbove ∈ S n

variable {k G V : Type u} [CommRing k] [Group G] [MulAction G V]

noncomputable section

variable (k G V) in
/-- The action of `G` on alternating chains. -/
def rep : Representation k G (Chains k V) where
  toFun g := (mapHom k (g • ·)).toLinearMap
  map_one' := LinearMap.ext fun z => by
    have : ((1 : G) • · : V → V) = id := funext (one_smul G)
    rw [this, mapHom_id]; rfl
  map_mul' g h := LinearMap.ext fun z => by
    have : ((g * h) • · : V → V) = (g • ·) ∘ (h • ·) := funext (mul_smul g h)
    rw [this, mapHom_comp]; rfl

theorem rep_wedge (g : G) {n : ℕ} (x : Fin n → V) : rep k G V g (wedge k x) = wedge k (g • x) :=
  mapHom_wedge k _ x

theorem bd_rep (g : G) (z : Chains k V) : bd k (rep k G V g z) = rep k G V g (bd k z) := bd_mapHom k _ z

namespace Config

variable (k) (X : Config G V)

/-- The chains on the configurations of `n` points. -/
def chains (n : ℕ) : Submodule k (Chains k V) := Submodule.span k (wedge k '' X.S n)

/-- The cycles. -/
def cycles (n : ℕ) : Submodule k (Chains k V) := X.chains k n ⊓ LinearMap.ker (bd k)

variable {X} in
theorem wedge_mem {n : ℕ} {x : Fin n → V} (hx : x ∈ X.S n) : wedge k x ∈ X.chains k n :=
  Submodule.subset_span ⟨x, hx, rfl⟩

theorem rep_mem (n : ℕ) (g : G) : ∀ z ∈ X.chains k n, rep k G V g z ∈ X.chains k n := by
  change X.chains k n ≤ (X.chains k n).comap (rep k G V g)
  refine Submodule.span_le.2 ?_
  rintro _ ⟨x, hx, rfl⟩
  change rep k G V g (wedge k x) ∈ X.chains k n
  rw [rep_wedge]
  exact wedge_mem k (X.smul_mem g hx)

theorem bd_mem (n : ℕ) : ∀ z ∈ X.chains k (n + 1), bd k z ∈ X.chains k n := by
  change X.chains k (n + 1) ≤ (X.chains k n).comap (bd k)
  refine Submodule.span_le.2 ?_
  rintro _ ⟨x, hx, rfl⟩
  change bd k (wedge k x) ∈ X.chains k n
  rw [bd_wedge]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (wedge_mem k (X.face_mem i hx))

theorem rep_mem_cycles (n : ℕ) (g : G) : ∀ z ∈ X.cycles k n, rep k G V g z ∈ X.cycles k n := fun z hz =>
  ⟨X.rep_mem k n g z hz.1, by
    change bd k _ = 0
    rw [bd_rep, LinearMap.mem_ker.1 hz.2, map_zero]⟩

/-- The representation on the chains. -/
abbrev C (n : ℕ) : Rep k G := subRep (rep k G V) (X.chains k n) (X.rep_mem k n)

/-- The representation on the cycles. -/
abbrev Z (n : ℕ) : Rep k G := subRep (rep k G V) (X.cycles k n) (X.rep_mem_cycles k n)

/-- The inclusion of the cycles. -/
def incl (n : ℕ) : X.Z k n ⟶ X.C k n :=
  Rep.ofHom ⟨(Submodule.inclusion inf_le_left), fun _ => rfl⟩

/-- The boundary map to the cycles. -/
def toZ (n : ℕ) : X.C k (n + 1) ⟶ X.Z k n :=
  Rep.ofHom ⟨(bd k).restrict fun z hz => ⟨X.bd_mem k n z hz, bd_bd k z⟩,
    fun g => LinearMap.ext fun z => Subtype.ext (bd_rep g z.1)⟩

/-- `0 → Z_{n+1} → C_{n+1} → Z_n → 0`. -/
abbrev sequence (n : ℕ) : ShortComplex (Rep k G) :=
  ShortComplex.mk (X.incl k (n + 1)) (X.toZ k n)
    (Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun z => Subtype.ext z.2.2)))

/-- For every finite set of configurations of `n` points there is a point that can be added to each. -/
def GeneralPosition : Prop := ∀ (n : ℕ) (s : Set (Fin n → V)), s.Finite → s ⊆ X.S n →
  ∃ v : V, ∀ x ∈ s, (Fin.cons v x : Fin (n + 1) → V) ∈ X.S (n + 1)

variable {X}

/-- **Every cycle is a boundary**: `z = ∂(v z)` for a point `v` in general position. -/
theorem exists_bd_eq (h : X.GeneralPosition) {n : ℕ} {z : Chains k V} (hz : z ∈ X.cycles k n) :
    ∃ w ∈ X.chains k (n + 1), bd k w = z := by
  obtain ⟨l, hl, hlz⟩ := (mem_span_image_iff_linearCombination k).1 hz.1
  obtain ⟨v, hv⟩ := h n l.support l.support.finite_toSet hl
  refine ⟨pt k v * z, ?_, ?_⟩
  · rw [← hlz, linearCombination_apply, Finsupp.sum, Finset.mul_sum]
    refine Submodule.sum_mem _ fun x hx => ?_
    rw [mul_smul_comm, ← wedge_cons]
    exact Submodule.smul_mem _ _ (wedge_mem k (hv x hx))
  · rw [bd_pt_mul, LinearMap.mem_ker.1 hz.2, mul_zero, sub_zero]

/-- **The complex of alternating chains on configurations is exact.** -/
theorem sequence_shortExact (h : X.GeneralPosition) (n : ℕ) : (X.sequence k n).ShortExact where
  exact := (Rep.exact_iff _).2 fun x hx => ⟨⟨x.1, x.2, congrArg Subtype.val hx⟩, rfl⟩
  mono_f := (Rep.mono_iff_injective _).2 fun x y hxy =>
    Subtype.ext (congrArg (fun z : X.C k (n + 1) => z.1) hxy)
  epi_g := (Rep.epi_iff_surjective _).2 fun x => by
    obtain ⟨w, hw, h⟩ := exists_bd_eq k h x.2
    exact ⟨⟨w, hw⟩, Subtype.ext h⟩

section Orbit

variable (X)

/-- The action on the configurations of `n` points. -/
instance (n : ℕ) : MulAction G (X.S n) where
  smul g x := ⟨g • x.1, X.smul_mem g x.2⟩
  one_smul x := Subtype.ext (one_smul G x.1)
  mul_smul g h x := Subtype.ext (mul_smul g h x.1)

/-- From ordered to alternating chains. -/
def ofOrdered (n : ℕ) : Rep.ofMulActionFinsupp k G (X.S n) ⟶ X.C k n :=
  Rep.ofHom ⟨(linearCombination k fun x : X.S n => (⟨wedge k x.1, wedge_mem k x.2⟩ : X.chains k n)), fun g => (lhom_ext fun x c => Subtype.ext (by
    change (linearCombination k (fun x : X.S n => (⟨wedge k x.1, wedge_mem k x.2⟩ : X.chains k n))
      (Representation.ofMulActionFinsupp k G _ g (single x c))).1 = rep k G V g
        (linearCombination k (fun x : X.S n => (⟨wedge k x.1, wedge_mem k x.2⟩ : X.chains k n)) (single x c)).1
    rw [Representation.ofMulActionFinsupp_single, linearCombination_single, linearCombination_single]
    change c • wedge k (g • x.1) = rep k G V g (c • wedge k x.1)
    rw [map_smul, rep_wedge]))⟩

/-- The alternating sum over the orderings, on configurations. -/
def orderedLinear (n : ℕ) : X.chains k n →ₗ[k] (X.S n →₀ k) :=
  (lsubtypeDomain (X.S n)).comp ((unwedge k n).comp (Submodule.subtype _))

variable {X} in
theorem orderedLinear_wedge {n : ℕ} {x : Fin n → V} (hx : x ∈ X.S n) :
    X.orderedLinear k n ⟨wedge k x, wedge_mem k hx⟩ =
      ∑ σ : Equiv.Perm (Fin n), Equiv.Perm.sign σ • single ⟨x ∘ σ, X.perm_mem σ hx⟩ 1 := by
  change lsubtypeDomain (R := k) (X.S n) (unwedge k n (wedge k x)) = _
  rw [unwedge_wedge, map_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  refine ((lsubtypeDomain (R := k) (X.S n)).map_smul_of_tower (Equiv.Perm.sign σ) _).trans
    (congrArg _ ?_)
  refine Finsupp.ext fun y => ?_
  change single (x ∘ σ) (1 : k) y.1 = _
  exact single_apply_left (f := Subtype.val) Subtype.val_injective ⟨x ∘ σ, X.perm_mem σ hx⟩ y 1

theorem chains_ext {n : ℕ} {M : Type*} [AddCommMonoid M] [Module k M] {f g : X.chains k n →ₗ[k] M}
    (h : ∀ x (hx : x ∈ X.S n), f ⟨wedge k x, wedge_mem k hx⟩ = g ⟨wedge k x, wedge_mem k hx⟩) :
    f = g := by
  refine LinearMap.ext fun ⟨z, hz⟩ => ?_
  induction hz using Submodule.span_induction with
  | mem z hz => obtain ⟨x, hx, rfl⟩ := hz; exact h x hx
  | zero => exact (map_zero f).trans (map_zero g).symm
  | add x y hx hy h₁ h₂ =>
    refine (map_add f ⟨x, hx⟩ ⟨y, hy⟩).trans ?_
    exact (congrArg₂ (· + ·) h₁ h₂).trans (map_add g ⟨x, hx⟩ ⟨y, hy⟩).symm
  | smul c x hx h₁ =>
    refine (map_smul f c ⟨x, hx⟩).trans ?_
    exact (congrArg (c • ·) h₁).trans (map_smul g c ⟨x, hx⟩).symm

/-- From alternating to ordered chains. -/
def toOrdered (n : ℕ) : X.C k n ⟶ Rep.ofMulActionFinsupp k G (X.S n) :=
  Rep.ofHom ⟨(X.orderedLinear k n), fun g => (X.chains_ext k fun x hx => by
    change X.orderedLinear k n ⟨rep k G V g (wedge k x), _⟩ =
      Representation.ofMulActionFinsupp k G _ g (X.orderedLinear k n ⟨wedge k x, _⟩)
    have h : (⟨rep k G V g (wedge k x), X.rep_mem k n g _ (wedge_mem k hx)⟩ : X.chains k n) =
        ⟨wedge k (g • x), wedge_mem k (X.smul_mem g hx)⟩ := Subtype.ext (rep_wedge g x)
    rw [h, orderedLinear_wedge k (X.smul_mem g hx), orderedLinear_wedge k hx, map_sum]
    refine Finset.sum_congr rfl fun σ _ => ?_
    refine Eq.symm (((Representation.ofMulActionFinsupp k G _ g).map_smul_of_tower (Equiv.Perm.sign σ) _).trans
      (congrArg _ ?_))
    exact Representation.ofMulActionFinsupp_single g _ 1)⟩

theorem toOrdered_ofOrdered (n : ℕ) : X.toOrdered k n ≫ X.ofOrdered k n = (n.factorial : k) • 𝟙 (X.C k n) :=
  Rep.hom_ext (Representation.IntertwiningMap.ext (X.chains_ext k fun x hx => Subtype.ext (by
    have h := wedge_unwedge k x
    change ((linearCombination k fun x : X.S n => (⟨wedge k x.1, wedge_mem k x.2⟩ : X.chains k n))
      (X.orderedLinear k n ⟨wedge k x, _⟩)).1 = (n.factorial : k) • wedge k x
    rw [Nat.cast_smul_eq_nsmul, ← h, orderedLinear_wedge k hx, unwedge_wedge, map_sum, map_sum,
      AddSubmonoidClass.coe_finset_sum]
    refine Finset.sum_congr rfl fun σ _ => ?_
    have h₁ := (linearCombination k fun x : X.S n => (⟨wedge k x.1, wedge_mem k x.2⟩ : X.chains k n)
      ).map_smul_of_tower (Equiv.Perm.sign σ) (single ⟨x ∘ σ, X.perm_mem σ hx⟩ 1)
    have h₂ := (linearCombination k (wedge k (V := V) (n := n))).map_smul_of_tower (Equiv.Perm.sign σ)
      (single (x ∘ σ) 1)
    rw [h₁, h₂, linearCombination_single, linearCombination_single, one_smul, one_smul]
    rfl)))

variable {X}

/-- A configuration, as a vector fixed by a subgroup of its stabiliser. -/
def fixedWedge {n : ℕ} {x : Fin n → V} (hx : x ∈ X.S n) (H : Subgroup G) (hH : ∀ g ∈ H, g • x = x) :
    fixedBy H (X.C k n) :=
  ⟨⟨wedge k x, wedge_mem k hx⟩, fun g hg => Subtype.ext
    ((rep_wedge g x).trans (congrArg (wedge k) (hH g hg)))⟩

/-- The map from the homology of a subgroup of the stabiliser of a configuration. -/
abbrev orbitMap {n : ℕ} {x : Fin n → V} (hx : x ∈ X.S n) (H : Subgroup G) (hH : ∀ g ∈ H, g • x = x)
    (q : ℕ) : groupHomology (Rep.trivial k H k) q →ₗ[k] groupHomology (X.C k n) q :=
  fixedMap H (X.C k n) q (fixedWedge k hx H hH)

variable [DecidableEq G]

omit [DecidableEq G] in
/-- A map with a section up to a unit is surjective on homology. -/
theorem hmap_surjective_of_section {A B : Rep k G} (p : B ⟶ A) (s : A ⟶ B) {c : k} (hc : IsUnit c)
    (h : s ≫ p = c • 𝟙 A) (q : ℕ) : Function.Surjective (hmap p q) := fun y => by
  obtain ⟨b, hb⟩ := hc.exists_left_inv
  refine ⟨hmap s q (b • y), ?_⟩
  rw [← hmap_comp, h]
  have h₁ : (functor k G q).map (c • 𝟙 A) = c • 𝟙 _ :=
    (map_smul_right (MonoidHom.id G) c (𝟙 A) q).trans
      (congrArg (c • ·) ((functor k G q).map_id A))
  refine (congrArg (fun φ => φ.hom (b • y)) h₁).trans ?_
  change c • b • y = y
  rw [smul_smul, mul_comm, hb, one_smul]

/-- An ordered configuration, as a vector fixed by its stabiliser. -/
def fixedSingle {n : ℕ} {x : Fin n → V} (hx : x ∈ X.S n) (H : Subgroup G) (hH : ∀ g ∈ H, g • x = x) :
    fixedBy H (Rep.ofMulActionFinsupp k G (X.S n)) :=
  ⟨single ⟨x, hx⟩ 1, fun g hg => by
    change Representation.ofMulActionFinsupp k G _ g _ = _
    rw [Representation.ofMulActionFinsupp_single]
    exact congrArg (single · (1 : k)) (Subtype.ext (hH g hg))⟩

omit [DecidableEq G] in
theorem hmap_ofOrdered {n : ℕ} {x : Fin n → V} (hx : x ∈ X.S n) (H : Subgroup G)
    (hH : ∀ g ∈ H, g • x = x) (q : ℕ) (z : groupHomology (Rep.trivial k H k) q) :
    hmap (X.ofOrdered k n) q (fixedMap H (Rep.ofMulActionFinsupp k G (X.S n)) q (fixedSingle k hx H hH) z) =
      orbitMap k hx H hH q z :=
  map_fixedMap H (X.ofOrdered k n) q _ _ (Subtype.ext (by
    change (linearCombination k (fun x : X.S n => (⟨wedge k x.1, wedge_mem k x.2⟩ : X.chains k n))
      (single ⟨x, hx⟩ 1)).1 = wedge k x
    rw [linearCombination_single, one_smul])) z

/-- **The homology of the stabiliser maps onto the homology of `G` with coefficients in `C_n`.** -/
theorem orbitMap_surjective {n : ℕ} (hn : IsUnit (n.factorial : k)) {x : Fin n → V} (hx : x ∈ X.S n)
    (H : Subgroup G) (hH : ∀ g, g ∈ H ↔ g • x = x) (ht : ∀ y ∈ X.S n, ∃ g : G, g • x = y) (q : ℕ) :
    Function.Surjective (orbitMap k hx H (fun g hg => (hH g).1 hg) q) := by
  have h₁ := fixedMap_bijective H (x₀ := (⟨x, hx⟩ : X.S n)) (fun y => by
      obtain ⟨g, hg⟩ := ht y.1 y.2
      exact ⟨g, Subtype.ext hg⟩) (fun g hg => (hH g).2 (congrArg Subtype.val hg))
    (fixedSingle k hx H fun g hg => (hH g).1 hg) rfl q
  intro y
  obtain ⟨w, rfl⟩ := hmap_surjective_of_section k _ _ hn (X.toOrdered_ofOrdered k n) q y
  obtain ⟨z, rfl⟩ := h₁.2 w
  exact ⟨z, (hmap_ofOrdered k hx H _ q z).symm⟩

/-- **Classes that commute with an odd permutation of the configuration are zero.** -/
theorem orbitMap_eq_zero (h2 : IsUnit (2 : k)) {n : ℕ} {x : Fin n → V} (hx : x ∈ X.S n)
    (H : Subgroup G) (hH : ∀ g ∈ H, g • x = x) (g : G) (σ : Equiv.Perm (Fin n))
    (hσ : Equiv.Perm.sign σ = -1) (hg : g • x = x ∘ σ) (hc : ∀ s ∈ H, g * s = s * g) (q : ℕ) :
    orbitMap k hx H hH q = 0 := by
  let v := fixedWedge k hx H hH
  have h := fixedMap_smul H (X.C k n) q g hc v (-v) (Subtype.ext (by
    change -wedge k x = rep k G V g (wedge k x)
    rw [rep_wedge, hg, wedge_perm, hσ, Units.neg_smul, one_smul]))
  rw [map_neg] at h
  obtain ⟨c, hc⟩ := h2.exists_left_inv
  have h₁ : (2 : k) • fixedMap H (X.C k n) q v = 0 := by
    rw [two_smul]
    nth_rw 1 [← h]
    exact neg_add_cancel _
  calc fixedMap H (X.C k n) q v = c • (2 : k) • fixedMap H (X.C k n) q v := by
        rw [smul_smul, hc, one_smul]
    _ = 0 := by rw [h₁, smul_zero]

end Orbit

end Config

end

end AlternatingChains
