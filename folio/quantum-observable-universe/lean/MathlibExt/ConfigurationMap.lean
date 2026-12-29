import MathlibExt.AlternatingClasses
import MathlibExt.ConfigurationSequence
import MathlibExt.ConfigurationValue

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Maps of configurations

Let `X` be a family of configurations for a group `G` on a set `V`, and `Y` one for a group `H` on a set `W`.
A homomorphism `f : G → H` and an equivariant map `p : V → W` that takes configurations to configurations
induce maps on chains, cycles and homology.

* `AlternatingChains.Config.Map`: such a pair, with the maps `Map.C` on chains and `Map.Z` on cycles.
* `AlternatingChains.Config.Map.chains_classOf`: the image of the class of a configuration.
* `AlternatingChains.Config.exists_lift`, `AlternatingChains.Config.Map.exists_of_lift`: let `Y` be in general
  position, and let `q` be a configuration of four points of `X`. If the boundary of `q` is zero in
  `H_0(G; C_3)`, and `H_1(G; C_2) → H_1(G; C_1)` is injective, then the class of the boundary of `p(q)` in
  `H_0(H; Z_3)` is the image of a class in `H_2(H; Z_1)` that comes from a class in `H_2(G; C_1)` that does not
  depend on `Y` and `p`. The family `X` need not be in general position.
-/

open CategoryTheory groupHomology KTheory

universe u

namespace AlternatingChains

namespace Config

noncomputable section

section Naturality

variable {k G H : Type u} [CommRing k] [Group G] [Group H] (f : G →* H)

theorem map_hmap {A : Rep k G} {B C : Rep k H} (φ : A ⟶ (Rep.resFunctor f).obj B) (ψ : B ⟶ C) (q : ℕ) (x) :
    hmap ψ q ((groupHomology.map f φ q).hom x) = (groupHomology.map f (φ ≫ (Rep.resFunctor f).map ψ) q).hom x :=
  (congrArg (fun F => F.hom x) (groupHomology.map_comp f (MonoidHom.id H) φ ψ q)).symm

theorem hmap_map {A B : Rep k G} {C : Rep k H} (ψ : A ⟶ B) (φ : B ⟶ (Rep.resFunctor f).obj C) (q : ℕ) (x) :
    (groupHomology.map f φ q).hom (hmap ψ q x) = (groupHomology.map f (ψ ≫ φ) q).hom x :=
  (congrArg (fun F => F.hom x) (groupHomology.map_comp (MonoidHom.id G) f ψ φ q)).symm

theorem map_H0π {A : Rep k G} {B : Rep k H} (φ : A ⟶ (Rep.resFunctor f).obj B) (a : A) :
    (groupHomology.map f φ 0).hom ((H0π A).hom a) = (H0π B).hom (φ.hom a) :=
  congrArg (fun F => F.hom a) (H0π_comp_map f φ)

end Naturality

variable (k : Type u) {G V H W : Type u} [CommRing k] [Group G] [MulAction G V] [Group H] [MulAction H W]

section Boundaries

variable (X : Config G V)

/-- The boundaries, as a representation. -/
abbrev B (n : ℕ) : Rep k G := subRep (rep k G V) ((X.chains k (n + 1)).map (bd k)) (by
  rintro g _ ⟨z, hz, rfl⟩
  exact ⟨rep k G V g z, X.rep_mem k _ g z hz, bd_rep g z⟩)

/-- The boundaries are cycles. -/
def boundIncl (n : ℕ) : X.B k n ⟶ X.Z k n :=
  Rep.ofHom ⟨(Submodule.inclusion (by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨X.bd_mem k n z hz, bd_bd k z⟩)), fun _ => rfl⟩

/-- The boundary map to the boundaries. -/
def toB (n : ℕ) : X.C k (n + 1) ⟶ X.B k n :=
  Rep.ofHom ⟨(bd k).restrict fun z hz => ⟨z, hz, rfl⟩,
    fun g => LinearMap.ext fun z => Subtype.ext (bd_rep g z.1)⟩

/-- `0 → Z_{n+1} → C_{n+1} → B_n → 0`. -/
abbrev boundSequence (n : ℕ) : ShortComplex (Rep k G) :=
  ShortComplex.mk (X.incl k (n + 1)) (X.toB k n)
    (Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun z => Subtype.ext z.2.2)))

theorem boundSequence_shortExact (n : ℕ) : (X.boundSequence k n).ShortExact where
  exact := (Rep.exact_iff _).2 fun x hx => ⟨⟨x.1, x.2, congrArg Subtype.val hx⟩, rfl⟩
  mono_f := (Rep.mono_iff_injective _).2 fun x y hxy =>
    Subtype.ext (congrArg (fun z : X.C k (n + 1) => z.1) hxy)
  epi_g := (Rep.epi_iff_surjective _).2 fun x => by
    obtain ⟨_, w, hw, rfl⟩ := x
    exact ⟨⟨w, hw⟩, rfl⟩

variable {X k}

theorem exists_of_incl_eq_zero_bound {n q : ℕ} {w} (hw : hmap (X.incl k (n + 1)) q w = 0) :
    ∃ y, (δ (X.boundSequence_shortExact k n) (q + 1) q rfl).hom y = w :=
  (ShortComplex.moduleCat_exact_iff _).1 (mapShortComplex₁_exact (X.boundSequence_shortExact k n)
    (i := q + 1) (j := q) rfl) w hw

end Boundaries

/-- A homomorphism of groups and an equivariant map that preserves configurations. -/
structure Map (X : Config G V) (Y : Config H W) where
  /-- The homomorphism. -/
  hom : G →* H
  /-- The map on points. -/
  pt : V → W
  pt_smul (g : G) (v : V) : pt (g • v) = hom g • pt v
  mem {n : ℕ} {x : Fin n → V} : x ∈ X.S n → pt ∘ x ∈ Y.S n

namespace Map

variable {X : Config G V} {Y : Config H W} (p : Map X Y)

theorem mapHom_rep (g : G) (z : Chains k V) :
    mapHom k p.pt (rep k G V g z) = rep k H W (p.hom g) (mapHom k p.pt z) := by
  have h : p.pt ∘ (g • ·) = (p.hom g • ·) ∘ p.pt := funext (p.pt_smul g)
  have h₁ := congrArg (fun F => F z) (mapHom_comp k p.pt (g • · : V → V))
  have h₂ := congrArg (fun F => F z) (mapHom_comp k (p.hom g • · : W → W) p.pt)
  exact h₁.symm.trans ((congrArg (fun f => mapHom k f z) h).trans h₂)

theorem mapHom_mem {n : ℕ} : ∀ z ∈ X.chains k n, mapHom k p.pt z ∈ Y.chains k n := by
  change X.chains k n ≤ (Y.chains k n).comap (mapHom k p.pt).toLinearMap
  refine Submodule.span_le.2 ?_
  rintro _ ⟨x, hx, rfl⟩
  change mapHom k p.pt (wedge k x) ∈ Y.chains k n
  rw [mapHom_wedge]
  exact wedge_mem k (p.mem hx)

/-- The map on chains. -/
def C (n : ℕ) : X.C k n ⟶ (Rep.resFunctor p.hom).obj (Y.C k n) :=
  Rep.ofHom ⟨(mapHom k p.pt).toLinearMap.restrict (p.mapHom_mem k),
    fun g => LinearMap.ext fun z => Subtype.ext (p.mapHom_rep k g z.1)⟩

/-- The map on cycles. -/
def Z (n : ℕ) : X.Z k n ⟶ (Rep.resFunctor p.hom).obj (Y.Z k n) :=
  Rep.ofHom ⟨((mapHom k p.pt).toLinearMap.restrict fun z hz => ⟨p.mapHom_mem k z hz.1, by
    change bd k (mapHom k p.pt z) = 0
    rw [bd_mapHom, LinearMap.mem_ker.1 hz.2, map_zero]⟩), fun g => (LinearMap.ext fun z => Subtype.ext (p.mapHom_rep k g z.1))⟩

theorem δ_bound (h : Y.GeneralPosition) (n q : ℕ) (y) :
    con k h n q ((groupHomology.map p.hom (X.boundIncl k n ≫ p.Z k n) (q + 1)).hom y) =
      (groupHomology.map p.hom (p.Z k (n + 1)) q).hom ((δ (X.boundSequence_shortExact k n) (q + 1) q rfl).hom y) :=
  (congrArg (fun F => F.hom y) (map_δ p.hom (X.boundSequence_shortExact k n) (sequence_shortExact k h n)
    (p.Z k (n + 1)) (p.C k (n + 1)) (X.boundIncl k n ≫ p.Z k n) rfl
    (Rep.hom_ext (Representation.IntertwiningMap.ext
      (LinearMap.ext fun z => Subtype.ext (bd_mapHom k p.pt z.1))))
    (q + 1) q rfl)).symm

/-- The image of the class of a configuration. -/
theorem chains_classOf {K : Type u} [Group K] (f : K →* G) {n : ℕ} (q : ℕ) {x : Fin n → V} (hx : x ∈ X.S n)
    (h : ∀ s, f s • x = x) (h' : ∀ s, (p.hom.comp f) s • (p.pt ∘ x) = p.pt ∘ x) (z) :
    (groupHomology.map p.hom (p.C k n) q).hom (classOf k f q hx h z) =
      classOf k (p.hom.comp f) q (p.mem hx) h' z := by
  have e := groupHomology.map_comp (A := Rep.trivial k K k) (B := X.C k n) (C := Y.C k n) f
    p.hom (classHom k f hx h) (p.C k n) q
  refine (congrArg (fun φ => φ.hom z) e).symm.trans ?_
  refine congrArg (fun φ => φ.hom z) (map_congr k (C := Y.C k n) q rfl _ _ (Subtype.ext ?_))
  change mapHom k p.pt ((1 : k) • wedge k x) = (1 : k) • wedge k (p.pt ∘ x)
  rw [one_smul, one_smul, mapHom_wedge]

theorem cycles_bdClass {n : ℕ} {x : Fin (n + 1) → V} (hx : x ∈ X.S (n + 1)) :
    (groupHomology.map p.hom (p.Z k n) 0).hom (bdClass k X hx) = bdClass k Y (p.mem hx) := by
  refine (map_H0π p.hom (p.Z k n) _).trans (congrArg (H0π (Y.Z k n)).hom (Subtype.ext ?_))
  change mapHom k p.pt (bd k (wedge k x)) = bd k (wedge k (p.pt ∘ x))
  rw [← bd_mapHom, mapHom_wedge]

end Map

variable {X : Config G V}

/-- **A lift of the class of a boundary** through the two connecting maps for the boundaries. -/
theorem exists_lift {q : Fin 4 → V} (hq : q ∈ X.S 4) (h₀ : hmap (X.incl k 3) 0 (bdClass k X hq) = 0)
    (h₁ : Function.Injective (hmap (X.toZ k 1 ≫ X.incl k 1) 1)) :
    ∃ (y : groupHomology (X.B k 2) 1) (e : groupHomology (X.B k 1) 2),
      (δ (X.boundSequence_shortExact k 2) 1 0 rfl).hom y = bdClass k X hq ∧
        (δ (X.boundSequence_shortExact k 1) 2 1 rfl).hom e = hmap (X.boundIncl k 2) 1 y := by
  obtain ⟨y, hy⟩ := exists_of_incl_eq_zero_bound h₀
  have hy₁ : hmap (X.incl k 2) 1 (hmap (X.boundIncl k 2) 1 y) = 0 := h₁ (by
    have e₀ : (X.boundIncl k 2 ≫ X.incl k 2) ≫ X.toZ k 1 ≫ X.incl k 1 = 0 :=
      Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun z => Subtype.ext (by
        obtain ⟨_, z, -, rfl⟩ := z
        exact bd_bd k z)))
    rw [map_zero, ← hmap_comp, ← hmap_comp, ← Category.assoc, e₀, hmap_zero])
  obtain ⟨e, he⟩ := exists_of_incl_eq_zero_bound hy₁
  exact ⟨y, e, hy, he⟩

/-- **The image of the lift** under a map to configurations in general position. -/
theorem Map.exists_of_lift {Y : Config H W} (p : Map X Y) (h : Y.GeneralPosition) {q : Fin 4 → V} (hq : q ∈ X.S 4)
    {y : groupHomology (X.B k 2) 1} {e : groupHomology (X.B k 1) 2}
    (hy : (δ (X.boundSequence_shortExact k 2) 1 0 rfl).hom y = bdClass k X hq)
    (he : (δ (X.boundSequence_shortExact k 1) 2 1 rfl).hom e = hmap (X.boundIncl k 2) 1 y) :
    ∃ e' : groupHomology (Y.Z k 1) 2, con k h 2 0 (con k h 1 1 e') = bdClass k Y (p.mem hq) ∧
      hmap (Y.incl k 1) 2 e' = (groupHomology.map p.hom (p.C k 1) 2).hom (hmap (X.boundIncl k 1 ≫ X.incl k 1) 2 e) := by
  refine ⟨(groupHomology.map p.hom (X.boundIncl k 1 ≫ p.Z k 1) 2).hom e, ?_, ?_⟩
  · rw [δ_bound, he, hmap_map, δ_bound, hy, cycles_bdClass]
  · rw [map_hmap, hmap_map]
    rfl

end

end Config

end AlternatingChains
