/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.LiftingDescent.TwistedDeformation

/-!
# The glued algebra of a twisted deformation, and its uniqueness

Continues `QOU.LiftingDescent.TwistedDeformation`.

* `OverlapMaps.glued`: the presheaf of algebras glued from strict overlap maps; it is a sheaf when
  the local algebras are (`OverlapMaps.glued_hasGluing`), and inside `Uₖ` it is the `k`-th local
  algebra, compatibly with restriction (`OverlapMaps.sectionsEquiv_restrict`).
* `TwistedGaugeEquiv`: twisted gauge equivalence of twisted deformations.
* `TwistedGaugeEquiv.exists_localIso`: untwisted deformations that are twisted gauge equivalent
  are gauge equivalent. With existence, this is the bijection of Yekutieli's Cor 7.5.
* `global_gluing`: existence and uniqueness in one statement.
* `Deformation.trivial`, `TwistedDeformation.trivial`: the definitions are inhabited.

No `sorry`, no axiom, no empirical input.

-- Ref: [yekutieli2015-twisted-dq] Thm 7.2 and Cor 7.5 (bean qou-dm62)
-/

set_option autoImplicit false

universe w u

namespace QOU.LiftingDescent

open CategoryTheory Opposite TopologicalSpace CentralExtension.Cech

variable {X : Type u} [TopologicalSpace X] {I : Type w} {𝒪 : (Opens X)ᵒᵖ ⥤ CommRingCat.{w}}
  {U : I → Opens X} {D D' : ∀ i, Deformation 𝒪 (U i)}

theorem map_map_ring (A : (Opens X)ᵒᵖ ⥤ RingCat.{w}) {S T V : Opens X} (f : T ⟶ S) (g : V ⟶ T)
    (x : A.obj (op S)) : (A.map g.op).hom ((A.map f.op).hom x) = (A.map (g ≫ f).op).hom x := by
  rw [← RingCat.comp_apply, ← Functor.map_comp]; rfl

namespace OverlapMaps

variable (M : OverlapMaps U D)

/-- Restriction of glued sections. -/
def restrict {S T : Opens X} (f : T ⟶ S) : M.sections S →+* M.sections T where
  toFun s := ⟨fun i => ((D i).A.map (homOfLE (inf_le_inf_right (U i) (leOfHom f))).op).hom (s.1 i),
    fun i j V a b => by
      rw [map_map_ring, map_map_ring]
      exact s.2 i j _ _⟩
  map_one' := Subtype.ext (funext fun _ => map_one _)
  map_mul' _ _ := Subtype.ext (funext fun _ => map_mul _ _ _)
  map_zero' := Subtype.ext (funext fun _ => map_zero _)
  map_add' _ _ := Subtype.ext (funext fun _ => map_add _ _ _)

/-- **The glued presheaf of algebras.** -/
def glued : (Opens X)ᵒᵖ ⥤ RingCat.{w} where
  obj T := RingCat.of (M.sections T.unop)
  map f := RingCat.ofHom (M.restrict f.unop)
  map_id T := RingCat.hom_ext <| RingHom.ext fun (s : M.sections T.unop) =>
    Subtype.ext <| funext fun i => congrArg (fun F => F.hom (s.1 i)) ((D i).A.map_id _)
  map_comp _ _ := RingCat.hom_ext <| RingHom.ext fun (s : M.sections _) =>
    Subtype.ext <| funext fun i => (map_map_ring (D i).A _ _ (s.1 i)).symm

/-- The local identifications of `sectionsEquiv` commute with restriction. -/
theorem sectionsEquiv_restrict {M : OverlapMaps U D} (hM : M.IsStrict) (k : I) {S T : Opens X}
    (f : T ⟶ S) (a : S ⟶ U k) (s : M.sections S) :
    sectionsEquiv hM k (f ≫ a) (M.restrict f s) =
      ((D k).A.map f.op).hom (sectionsEquiv hM k a s) := by
  change ((D k).A.map _).hom (((D k).A.map _).hom (s.1 k)) =
    ((D k).A.map _).hom (((D k).A.map _).hom (s.1 k))
  rw [map_map_ring, map_map_ring]
  rfl

/-- On `Uᵢ ∩ Uⱼ` the local identifications differ by the overlap map. -/
theorem sectionsEquiv_overlap {M : OverlapMaps U D} (hM : M.IsStrict) (i j : I) {T : Opens X}
    (a : T ⟶ U i) (b : T ⟶ U j) (s : M.sections T) :
    sectionsEquiv hM i a s = M.ψ i j a b (sectionsEquiv hM j b s) :=
  s.2 i j (homOfLE (le_inf le_rfl (leOfHom a))) (homOfLE (le_inf le_rfl (leOfHom b)))

end OverlapMaps

/-- The gluing axiom over open sets `T ⊆ S`, in elements: for any open cover `V` of `T`, matching sections come from
exactly one section. -/
def HasGluing (S : Opens X) (A : (Opens X)ᵒᵖ ⥤ RingCat.{w}) : Prop :=
  ∀ {K : Type w} (T : Opens X) (_ : T ≤ S) (V : K → Opens X) (hV : ∀ k, V k ≤ T) (_ : T ≤ ⨆ k, V k)
    (s : ∀ k, A.obj (op (V k))),
    (∀ (k l : K) ⦃W : Opens X⦄ (a : W ⟶ V k) (b : W ⟶ V l),
      (A.map a.op).hom (s k) = (A.map b.op).hom (s l)) →
    ∃! t : A.obj (op T), ∀ k, (A.map (homOfLE (hV k)).op).hom t = s k

/-- **The glued presheaf is a sheaf** when the local algebras are. -/
theorem OverlapMaps.glued_hasGluing (M : OverlapMaps U D) (hD : ∀ i, HasGluing (U i) (D i).A) :
    HasGluing ⊤ M.glued := by
  intro K T _ V hV hT s hs
  replace hs : ∀ (k l : K) ⦃W : Opens X⦄ (a : W ⟶ V k) (b : W ⟶ V l) (i : I),
      ((D i).A.map (homOfLE (inf_le_inf_right (U i) (leOfHom a))).op).hom
        ((show M.sections (V k) from s k).1 i) =
      ((D i).A.map (homOfLE (inf_le_inf_right (U i) (leOfHom b))).op).hom
        ((show M.sections (V l) from s l).1 i) :=
    fun k l W a b i => congrArg (fun x : M.sections W => x.1 i) (hs k l a b)
  let σ : ∀ k, M.sections (V k) := s
  have cov : ∀ W : Opens X, W ≤ T → W ≤ ⨆ k, V k ⊓ W := fun W hW x hx => by
    obtain ⟨k, hk⟩ := Opens.mem_iSup.1 (hT (hW hx))
    exact Opens.mem_iSup.2 ⟨k, hk, hx⟩
  have glue : ∀ i, ∃! t : (D i).A.obj (op (T ⊓ U i)), ∀ k,
      ((D i).A.map (homOfLE (inf_le_inf_right (U i) (hV k))).op).hom t = (σ k).1 i := fun i =>
    hD i (T ⊓ U i) inf_le_right (fun k => V k ⊓ U i) (fun k => inf_le_inf_right _ (hV k))
      (fun x hx => by
        obtain ⟨k, hk⟩ := Opens.mem_iSup.1 (hT hx.1)
        exact Opens.mem_iSup.2 ⟨k, hk, hx.2⟩) (fun k => (σ k).1 i) fun k l W a b => by
        have h := hs k l (W := W) (a ≫ homOfLE inf_le_left) (b ≫ homOfLE inf_le_left) i
        have h' := congrArg ((D i).A.map
          (homOfLE (le_inf le_rfl ((leOfHom a).trans inf_le_right)) : W ⟶ W ⊓ U i).op).hom h
        rw [map_map_ring, map_map_ring] at h'
        exact h'
  choose t ht hu using glue
  have mem : t ∈ M.sections T := by
    intro i j W a b
    refine (hD i W ((leOfHom a).trans inf_le_right) (fun k => V k ⊓ W) (fun k => inf_le_right)
      (cov W ((leOfHom a).trans inf_le_left)) (fun k => ((D i).A.map (homOfLE inf_le_right).op).hom
        (((D i).A.map a.op).hom (t i))) fun k l W' a' b' => by
        rw [map_map_ring, map_map_ring, map_map_ring, map_map_ring]; rfl).unique
      (fun k => rfl) fun k => ?_
    have hi : V k ⊓ W ≤ V k ⊓ U i := inf_le_inf_left _ ((leOfHom a).trans inf_le_right)
    have hj : V k ⊓ W ≤ V k ⊓ U j := inf_le_inf_left _ ((leOfHom b).trans inf_le_right)
    have e := (σ k).2 i j (homOfLE hi) (homOfLE hj)
    rw [← ht i k, ← ht j k, map_map_ring, map_map_ring] at e
    rw [M.map_ψ, map_map_ring, map_map_ring]
    exact e.symm
  refine ⟨(⟨t, mem⟩ : M.sections T), fun k => Subtype.ext (funext fun i => ht i k), ?_⟩
  intro (y : M.sections T) hy
  exact Subtype.ext (funext fun i => hu i (y.1 i) fun k =>
    congrArg (fun x : M.sections (V k) => x.1 i) (hy k))

/-! ### Item 2: untwisted deformations with the same twisted deformation are isomorphic -/

/-- A family of isomorphisms of local deformations over the cover, the identity modulo `h`. -/
structure LocalIso (U : I → Opens X) (D D' : ∀ i, Deformation 𝒪 (U i)) where
  /-- The isomorphism over `T ⊆ Uᵢ`. -/
  θ (i : I) ⦃T : Opens X⦄ (a : T ⟶ U i) : (D i).A.obj (op T) ≃+* (D' i).A.obj (op T)
  π_θ (i : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (x : (D i).A.obj (op T)) :
    (D' i).π (op T) (θ i a x) = (D i).π (op T) x
  θ_h (i : I) ⦃T : Opens X⦄ (a : T ⟶ U i) : θ i a ((D i).h (op T)) = (D' i).h (op T)
  map_θ (i : I) ⦃T T' : Opens X⦄ (f : T ⟶ T') (a : T' ⟶ U i) (x : (D i).A.obj (op T')) :
    ((D' i).A.map f.op).hom (θ i a x) = θ i (f ≫ a) (((D i).A.map f.op).hom x)

/-- **Twisted gauge equivalence** from `G` to `G'`: local isomorphisms `θ i` that carry the
gluing maps and the twist of `G`, changed by a gauge cochain `b`, to those of `G'`. -/
structure TwistedGaugeEquiv (G : TwistedDeformation U D) (G' : TwistedDeformation U D') extends
    LocalIso U D D' where
  /-- The gauge cochain. -/
  b : GaugeCochain U fun i => (D i).gauges
  ψ_θ (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (x : (D j).A.obj (op T)) :
    G'.ψ i j p q (θ j q x) = θ i p ((G.change b).ψ i j p q x)
  g_θ (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k) :
    (D' i).val (G'.g i j k p q r) = θ i p ((D i).val (G.toTwistedGluing.tw b i j k p q r))

/-- The untwisted deformation obtained from a gauge change that removes the twist. -/
def TwistedDeformation.untwist (G : TwistedDeformation U D)
    (b : GaugeCochain U fun i => (D i).gauges) (hb : G.toTwistedGluing.Untwisted b) :
    TwistedDeformation U D where
  __ := G.change b
  g i _ _ _ _ _ _ := 1
  map_g _ _ _ _ _ _ _ _ _ := map_one _
  ψ_ψ i j k _ a c d x := by
    rw [inv_one, Deformation.val_one, one_mul, mul_one]
    exact G.isStrict_change b hb i j k a c d x
  tetrahedron _ _ _ _ _ _ _ _ _ := by
    rw [Deformation.val_one, Deformation.val_one, map_one]

/-- A twisted deformation is twisted gauge equivalent to the untwisted one. -/
def TwistedDeformation.untwistEquiv (G : TwistedDeformation U D)
    (b : GaugeCochain U fun i => (D i).gauges) (hb : G.toTwistedGluing.Untwisted b) :
    TwistedGaugeEquiv G (G.untwist b hb) where
  θ _ _ _ := RingEquiv.refl _
  π_θ _ _ _ _ := rfl
  θ_h _ _ _ := rfl
  map_θ _ _ _ _ _ _ := rfl
  b := b
  ψ_θ _ _ _ _ _ _ := rfl
  g_θ i j k _ p q r := congrArg (D i).val (hb i j k p q r).symm

/-- Conjugation by a gauge element, as an automorphism. -/
def Deformation.conjEquiv {V : Opens X} (D : Deformation 𝒪 V) {T : (Opens X)ᵒᵖ} (u : D.gauges.obj T) :
    D.A.obj T ≃+* D.A.obj T :=
  { D.conj u with
    invFun := D.conj u⁻¹
    left_inv := fun x => by
      change D.val u⁻¹ * (D.val u * x * D.val u⁻¹) * D.val u⁻¹⁻¹ = x
      rw [← mul_assoc, ← mul_assoc, D.val_inv_mul, one_mul, mul_assoc, D.val_mul_inv, mul_one]
    right_inv := fun x => by
      change D.val u * (D.val u⁻¹ * x * D.val u⁻¹⁻¹) * D.val u⁻¹ = x
      rw [inv_inv, ← mul_assoc, ← mul_assoc, D.val_mul_inv, one_mul, mul_assoc, D.val_mul_inv,
        mul_one] }

/-- **Uniqueness of the global object, as injectivity of `deformations → twisted deformations`**
(Yekutieli, Cor 7.5). If two untwisted deformations are twisted gauge equivalent, they are gauge
equivalent: some local isomorphisms, the identity modulo `h`, commute with the gluing maps on the
nose, so they glue to an isomorphism of the global algebras. -/
theorem TwistedGaugeEquiv.exists_localIso {G : TwistedDeformation U D}
    {G' : TwistedDeformation U D'} (e : TwistedGaugeEquiv G G') (K : Contraction (layer 𝒪) U)
    (hG : ∀ (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
      G.g i j k p q r = 1)
    (hG' : ∀ (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
      G'.g i j k p q r = 1) :
    ∃ F : LocalIso U D D', ∀ (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j)
      (x : (D j).A.obj (op T)), G'.ψ i j p q (F.θ j q x) = F.θ i p (G.ψ i j p q x) := by
  have h1 : G.toTwistedGluing.Untwisted 1 := by
    intro i j k T p q r
    change (1 : (D i).gauges.obj (op T)) * G.onGauge i j p q 1 * G.g i j k p q r * 1⁻¹ = 1
    rw [hG, map_one, inv_one, mul_one, mul_one, mul_one]
  have hb : G.toTwistedGluing.Untwisted e.b := by
    intro i j k T p q r
    refine (D i).val_injective ((e.θ i p).injective ?_)
    rw [← e.g_θ, hG', Deformation.val_one, Deformation.val_one, map_one]
  obtain ⟨v, hv⟩ := G.exists_intertwiner K 1 e.b h1 hb
  let c : ∀ (i : I) ⦃T : Opens X⦄ (_ : T ⟶ U i), (D i).gauges.obj (op T) :=
    fun i T a => (D i).gauges.map a.op (v i)
  refine ⟨⟨fun i T a => ((D i).conjEquiv (c i a)).trans (e.θ i a), ?_, ?_, ?_⟩, ?_⟩
  · intro i T a x
    refine (e.π_θ i a _).trans ?_
    change (D i).π _ ((D i).val _ * x * (D i).val _) = _
    rw [map_mul, map_mul, (D i).π_val, (D i).π_val, one_mul, mul_one]
  · intro i T a
    refine Eq.trans (congrArg (e.θ i a) ?_) (e.θ_h i a)
    change (D i).val _ * _ * (D i).val _ = _
    rw [← ((D i).formal a).central, mul_assoc, (D i).val_mul_inv, mul_one]
  · intro i T T' f a x
    refine (e.map_θ i f a _).trans (congrArg _ ?_)
    change ((D i).A.map f.op).hom ((D i).val _ * x * (D i).val _) = (D i).val _ * _ * (D i).val _
    have hc : c i (f ≫ a) = (D i).gauges.map f.op (c i a) := by
      change (D i).gauges.map (a.op ≫ f.op) (v i) = _
      rw [Functor.map_comp]; rfl
    rw [map_mul, map_mul, hc, ← map_inv]; rfl
  · intro i j T p q x
    refine (e.ψ_θ i j p q _).trans (congrArg _ ((hv i j p q x).trans (congrArg _ ?_)))
    change (D i).val 1 * G.ψ i j p q x * (D i).val 1⁻¹ = _
    rw [inv_one, Deformation.val_one, one_mul, mul_one]

/-! ### The two items together -/

/-- **Global gluing** (Yekutieli, Thm 7.2 and Cor 7.5, on a fixed cover). Suppose the Čech complex
of `𝒪` on `U` is contractible.

1. Every twisted deformation `G` is twisted gauge equivalent to an untwisted one, `H`. The overlap
   maps of `H` compose on the nose. Its glued presheaf of algebras is a sheaf when the local
   algebras are sheaves on the `Uᵢ`. Inside `Uₖ` it is the `k`-th local algebra, compatibly with
   restriction and with the overlap maps.
2. Two untwisted deformations that are twisted gauge equivalent are gauge equivalent. -/
theorem global_gluing (K : Contraction (layer 𝒪) U) :
    (∀ {D : ∀ i, Deformation 𝒪 (U i)} (G : TwistedDeformation U D),
      ∃ (H : TwistedDeformation U D) (_ : TwistedGaugeEquiv G H),
        (∀ (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
          H.g i j k p q r = 1) ∧
        H.IsStrict ∧
        ((∀ i, HasGluing (U i) (D i).A) → HasGluing ⊤ H.glued) ∧
        ∃ e : ∀ (k : I) ⦃T : Opens X⦄ (_ : T ⟶ U k),
            H.glued.obj (op T) ≃+* (D k).A.obj (op T),
          (∀ (k : I) ⦃T S : Opens X⦄ (f : T ⟶ S) (a : S ⟶ U k) (s : H.glued.obj (op S)),
            e k (f ≫ a) ((H.glued.map f.op).hom s) = ((D k).A.map f.op).hom (e k a s)) ∧
          ∀ (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (s : H.glued.obj (op T)),
            e i p s = H.ψ i j p q (e j q s)) ∧
    ∀ {D D' : ∀ i, Deformation 𝒪 (U i)} {G : TwistedDeformation U D}
      {G' : TwistedDeformation U D'} (_ : TwistedGaugeEquiv G G'),
      (∀ (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
        G.g i j k p q r = 1) →
      (∀ (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
        G'.g i j k p q r = 1) →
      ∃ F : LocalIso U D D', ∀ (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j)
        (x : (D j).A.obj (op T)), G'.ψ i j p q (F.θ j q x) = F.θ i p (G.ψ i j p q x) := by
  refine ⟨fun G => ?_, fun e hG hG' => e.exists_localIso K hG hG'⟩
  obtain ⟨b, hb⟩ := G.exists_untwisted K
  have hs := G.isStrict_change b hb
  exact ⟨G.untwist b hb, G.untwistEquiv b hb, fun _ _ _ _ _ _ _ => rfl, hs,
    (G.change b).glued_hasGluing, fun k _ a => OverlapMaps.sectionsEquiv hs k a,
    fun k _ _ f a s => OverlapMaps.sectionsEquiv_restrict hs k f a s,
    fun i j _ p q s => OverlapMaps.sectionsEquiv_overlap hs i j p q s⟩

/-! ### The definitions are inhabited -/

/-- The undeformed power series over `𝒪`. -/
noncomputable def Deformation.trivial (𝒪 : (Opens X)ᵒᵖ ⥤ CommRingCat.{w}) (V : Opens X) :
    Deformation 𝒪 V where
  A :=
    { obj := fun T => RingCat.of (PowerSeries (𝒪.obj T))
      map := fun f => RingCat.ofHom (PowerSeries.map (𝒪.map f).hom)
      map_id := fun T => RingCat.hom_ext <| RingHom.ext fun (x : PowerSeries (𝒪.obj T)) =>
        PowerSeries.ext fun n => by
          change PowerSeries.coeff n (PowerSeries.map _ x) = PowerSeries.coeff n x
          rw [PowerSeries.coeff_map, 𝒪.map_id]; rfl
      map_comp := fun {T _ _} f g => RingCat.hom_ext <| RingHom.ext
        fun (x : PowerSeries (𝒪.obj T)) => PowerSeries.ext fun n => by
          change PowerSeries.coeff n (PowerSeries.map _ x) =
            PowerSeries.coeff n (PowerSeries.map _ (PowerSeries.map _ x))
          rw [PowerSeries.coeff_map, PowerSeries.coeff_map, PowerSeries.coeff_map, 𝒪.map_comp]
          rfl }
  h _ := PowerSeries.X
  π _ := PowerSeries.constantCoeff
  map_h f := PowerSeries.map_X _
  π_map f x := by
    change PowerSeries.constantCoeff (PowerSeries.map _ x) = _
    rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_map,
      PowerSeries.coeff_zero_eq_constantCoeff_apply]
  formal {T} _ := isFormalDeformation_powerSeries (𝒪.obj (op T))

/-- The twisted deformation with one local object, identity maps and no twist. -/
noncomputable def TwistedDeformation.trivial (U : I → Opens X)
    (𝒪 : (Opens X)ᵒᵖ ⥤ CommRingCat.{w}) :
    TwistedDeformation U fun i => Deformation.trivial 𝒪 (U i) where
  ψ _ _ _ _ _ := RingHom.id _
  ψ_h _ _ _ _ _ := rfl
  π_ψ _ _ _ _ _ _ := rfl
  map_ψ _ _ _ _ _ _ _ _ := rfl
  g _ _ _ _ _ _ _ := 1
  map_g _ _ _ _ _ _ _ _ _ := map_one _
  ψ_ψ _ _ _ _ _ _ _ x := by
    rw [inv_one, Deformation.val_one, one_mul, mul_one]; rfl
  tetrahedron _ _ _ _ _ _ _ _ _ := by
    rw [Deformation.val_one]; rfl

end QOU.LiftingDescent
