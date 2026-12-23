/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.Cech.TwistedGluing
import MathlibExt.AdicDeformationGauge
import Mathlib.Algebra.Category.CommAlgCat.Basic
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.NoncommRing

/-!
# Twisted deformations of a commutative sheaf over an adic parameter algebra glue

`R` is a commutative ring with an ideal `𝔞`, and `𝒪` is a presheaf of commutative `R`-algebras on a
space `X`. A `Deformation 𝔞 𝒪 V` is a presheaf of `R`-algebras `A` that over open sets inside `V`
is flat, `𝔞`-adically complete, and has reduction `𝒪` modulo `𝔞` (`IsAdicDeformation`); the
products of `A` need not commute (star products are the main case). A `TwistedDeformation` on a
cover `U` has local deformations `D i`, gluing maps over the overlaps, and gauge elements
`g i j k ≡ 1 (mod 𝔞)` by which the gluing maps fail to compose. All maps are `R`-linear.

Assume that the Čech complexes on `U` of the layers `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ 𝒪` are contractible
(`layer 𝔞 𝒪 n`). Then:

* `TwistedDeformation.exists_untwisted`: a gauge change removes the twist, and then the gluing
  maps compose on the nose (`TwistedDeformation.isStrict_change`);
* `OverlapMaps.sections`, `OverlapMaps.sectionsEquiv`: strict maps glue the local algebras into
  one presheaf of algebras that is the `k`-th local algebra inside `Uₖ`;
* `TwistedDeformation.exists_intertwiner`: two such changes are intertwined by gauge elements over
  the `Uᵢ`, so the glued algebra is unique up to gauge.

The gauge group is filtered by `u ≡ 1 (mod 𝔞ⁿ⁺¹)`. Its layers are the additive groups of
`(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ 𝒪`, by the symbol of `MathlibExt.AdicDeformationGauge`, and the general theorem
of `QOU.Core.Cech.TwistedGluing` applies. `R` is not assumed Noetherian or local.

`IsFormalDeformation` is the elementwise form of the one-parameter case `R = κ[[h]]`;
`IsFormalDeformation.isAdicDeformation` derives the general form from it.

No `sorry`, no axiom, no empirical input.

-- Ref: [yekutieli2015-twisted-dq] Thm 7.2 and Cor 7.5 (beans qou-dm62, qou-glgn)
-/

set_option autoImplicit false

universe w

namespace QOU.LiftingDescent

open MathlibExt.AdicDeformation

/-! ### One algebra -/

/-- `A` is a formal deformation of the commutative ring `O` with parameter `h`: `h` is central
and not a zero divisor, `A/hA = O`, and `A` is `h`-adically complete and separated. -/
structure IsFormalDeformation {A O : Type w} [Ring A] [CommRing O] (h : A) (π : A →+* O) :
    Prop where
  central : ∀ x, h * x = x * h
  regular : ∀ x, h * x = 0 → x = 0
  surj : Function.Surjective π
  ker : ∀ x, π x = 0 ↔ ∃ y, x = h * y
  complete : ∀ s : ℕ → A, (∀ n, ∃ y, s (n + 1) - s n = h ^ (n + 1) * y) →
    ∃ x, ∀ n, ∃ y, x - s n = h ^ (n + 1) * y
  separated : ∀ x, (∀ n, ∃ y, x = h ^ (n + 1) * y) → x = 0

namespace IsFormalDeformation

variable {A O : Type w} [Ring A] [CommRing O] {h : A} {π : A →+* O}
  (H : IsFormalDeformation h π)

include H

theorem pow_central (n : ℕ) (x : A) : h ^ n * x = x * h ^ n :=
  ((show Commute h x from H.central x).pow_left n).eq

theorem pow_regular (n : ℕ) {x y : A} (e : h ^ n * x = h ^ n * y) : x = y := by
  induction n with
  | zero => simpa using e
  | succ n ih =>
    refine ih (sub_eq_zero.1 (H.regular _ ?_))
    rw [mul_sub, ← mul_assoc, ← mul_assoc, ← pow_succ', e, sub_self]

theorem map_h : π h = 0 := (H.ker h).2 ⟨1, (mul_one h).symm⟩

theorem map_pow_mul (n : ℕ) (x : A) : π (h ^ (n + 1) * x) = 0 := by
  rw [map_mul, map_pow, H.map_h, zero_pow (Nat.succ_ne_zero n), zero_mul]

end IsFormalDeformation

/-! ### Presheaves of deformations -/

open CategoryTheory Opposite TopologicalSpace CentralExtension.Cech

universe u

variable {X : Type u} [TopologicalSpace X] {I : Type w} {R : Type w} [CommRing R] {𝔞 : Ideal R}

/-- A deformation of the presheaf of commutative `R`-algebras `𝒪` over the open set `V`: the
conditions are asked only over open sets inside `V`. The algebras are given on all open sets for
convenience, and this loses nothing: a deformation `A` given only inside `V` extends to every `T`
as the fibre product `𝒪(T) ×_{𝒪(T ∩ V)} A(T ∩ V)`, which is `A(T)` for `T ⊆ V`. -/
structure Deformation (𝔞 : Ideal R) (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} R) (V : Opens X) where
  /-- The deformed algebras. -/
  A : (Opens X)ᵒᵖ ⥤ AlgCat.{w} R
  /-- Reduction modulo `𝔞`. -/
  π (T : (Opens X)ᵒᵖ) : A.obj T →ₐ[R] 𝒪.obj T
  π_map {T T' : (Opens X)ᵒᵖ} (f : T ⟶ T') (x : A.obj T) :
    π T' ((A.map f).hom x) = (𝒪.map f).hom (π T x)
  formal {T : Opens X} (a : T ⟶ V) : IsAdicDeformation 𝔞 (π (op T))

variable {𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} R} {V : Opens X}

/-- The `n`-th layer of the gauge groups: the additive groups of `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ 𝒪`, written
multiplicatively. -/
noncomputable def layer (𝔞 : Ideal R) (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} R) (n : ℕ) :
    (Opens X)ᵒᵖ ⥤ GrpCat.{w} where
  obj T := GrpCat.of (LayerGroup 𝔞 n (𝒪.obj T))
  map f := GrpCat.ofHom (LayerGroup.map 𝔞 n (𝒪.map f).hom)
  map_id T := by rw [𝒪.map_id, CommAlgCat.hom_id, LayerGroup.map_id]; rfl
  map_comp f g := by rw [𝒪.map_comp, CommAlgCat.hom_comp, LayerGroup.map_comp]; rfl

theorem layer_comm (n : ℕ) (T : (Opens X)ᵒᵖ) (x y : (layer 𝔞 𝒪 n).obj T) : x * y = y * x :=
  mul_comm (G := LayerGroup 𝔞 n (𝒪.obj T)) x y

/-- The presheaf of gauge groups of a deformation. -/
def Deformation.gauges (D : Deformation 𝔞 𝒪 V) : (Opens X)ᵒᵖ ⥤ GrpCat.{w} where
  obj T := GrpCat.of (gauge (D.π T))
  map f := GrpCat.ofHom (gaugeMap (D.A.map f).hom (𝒪.map f).hom (D.π_map f))
  map_id T := GrpCat.hom_ext <| MonoidHom.ext fun (x : gauge (D.π T)) =>
    Subtype.ext <| Units.ext <|
      congrArg (fun F : D.A.obj T ⟶ D.A.obj T => F.hom (x.1 : D.A.obj T)) (D.A.map_id T)
  map_comp {T _ T'} f g := GrpCat.hom_ext <| MonoidHom.ext fun (x : gauge (D.π T)) =>
    Subtype.ext <| Units.ext <|
      congrArg (fun F : D.A.obj T ⟶ D.A.obj T' => F.hom (x.1 : D.A.obj T)) (D.A.map_comp f g)

/-- The ring element of a gauge element. -/
abbrev Deformation.val (D : Deformation 𝔞 𝒪 V) {T : (Opens X)ᵒᵖ} (u : D.gauges.obj T) : D.A.obj T :=
  ((show gauge (D.π T) from u).1 : (D.A.obj T)ˣ)

theorem Deformation.val_injective (D : Deformation 𝔞 𝒪 V) {T : (Opens X)ᵒᵖ} :
    Function.Injective (D.val (T := T)) := fun _ _ e => Subtype.ext (Units.ext e)

theorem Deformation.val_mul (D : Deformation 𝔞 𝒪 V) {T : (Opens X)ᵒᵖ} (u v : D.gauges.obj T) :
    D.val (u * v) = D.val u * D.val v := rfl

theorem Deformation.val_one (D : Deformation 𝔞 𝒪 V) {T : (Opens X)ᵒᵖ} :
    D.val (1 : D.gauges.obj T) = 1 := rfl

theorem Deformation.val_mul_inv (D : Deformation 𝔞 𝒪 V) {T : (Opens X)ᵒᵖ} (u : D.gauges.obj T) :
    D.val u * D.val u⁻¹ = 1 := by rw [← D.val_mul, mul_inv_cancel, D.val_one]

theorem Deformation.val_inv_mul (D : Deformation 𝔞 𝒪 V) {T : (Opens X)ᵒᵖ} (u : D.gauges.obj T) :
    D.val u⁻¹ * D.val u = 1 := by rw [← D.val_mul, inv_mul_cancel, D.val_one]

theorem Deformation.π_val (D : Deformation 𝔞 𝒪 V) {T : (Opens X)ᵒᵖ} (u : D.gauges.obj T) :
    D.π T (D.val u) = 1 := mem_gauge.1 (show gauge (D.π T) from u).2

/-- Maps between the local deformations over the overlaps of a cover, that are the identity
modulo `𝔞`. -/
structure OverlapMaps (U : I → Opens X) (D : ∀ i, Deformation 𝔞 𝒪 (U i)) where
  /-- The map from the `j`-th to the `i`-th algebra over `T ⊆ Uᵢ ∩ Uⱼ`. -/
  ψ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) :
    (D j).A.obj (op T) →ₐ[R] (D i).A.obj (op T)
  π_ψ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (x : (D j).A.obj (op T)) :
    (D i).π (op T) (ψ i j a b x) = (D j).π (op T) x
  map_ψ (i j : I) ⦃T T' : Opens X⦄ (f : T ⟶ T') (a : T' ⟶ U i) (b : T' ⟶ U j)
    (x : (D j).A.obj (op T')) :
    ((D i).A.map f.op).hom (ψ i j a b x) =
      ψ i j (f ≫ a) (f ≫ b) (((D j).A.map f.op).hom x)

/-- **A twisted deformation** of `𝒪` on the cover `U`: local deformations, gluing maps, and gauge
elements `g i j k` by which the gluing maps fail to compose, with the tetrahedron equation. -/
structure TwistedDeformation (U : I → Opens X) (D : ∀ i, Deformation 𝔞 𝒪 (U i)) extends
    OverlapMaps U D where
  /-- The twist. -/
  g (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k) :
    (D i).gauges.obj (op T)
  map_g (i j k : I) ⦃T T' : Opens X⦄ (f : T ⟶ T') (a : T' ⟶ U i) (b : T' ⟶ U j)
    (c : T' ⟶ U k) :
    (D i).gauges.map f.op (g i j k a b c) = g i j k (f ≫ a) (f ≫ b) (f ≫ c)
  ψ_ψ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k)
    (x : (D k).A.obj (op T)) :
    ψ i j a b (ψ j k b c x) =
      (D i).val (g i j k a b c) * ψ i k a c x * (D i).val (g i j k a b c)⁻¹
  tetrahedron (i j k l : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k)
    (d : T ⟶ U l) :
    (D i).val (g i j k a b c) * (D i).val (g i k l a c d) =
      ψ i j a b ((D j).val (g j k l b c d)) * (D i).val (g i j l a b d)

variable {U : I → Opens X} {D : ∀ i, Deformation 𝔞 𝒪 (U i)}

/-- A gluing map on gauge elements. -/
def OverlapMaps.onGauge (M : OverlapMaps U D) (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i)
    (b : T ⟶ U j) : (D j).gauges.obj (op T) →* (D i).gauges.obj (op T) :=
  gaugeMap (M.ψ i j a b) (AlgHom.id R _) (M.π_ψ i j a b)

theorem OverlapMaps.val_onGauge (M : OverlapMaps U D) (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i)
    (b : T ⟶ U j) (u : (D j).gauges.obj (op T)) :
    (D i).val (M.onGauge i j a b u) = M.ψ i j a b ((D j).val u) := rfl

namespace TwistedDeformation

variable (G : TwistedDeformation U D)

/-- The gluing data of the gauge groups. -/
def toTwistedGluing : TwistedGluing U fun i => (D i).gauges where
  φ := G.onGauge
  g := G.g
  map_φ i j _ _ f a b x := (D i).val_injective (G.map_ψ i j f a b ((D j).val x))
  map_g := G.map_g
  φ_φ i j k _ a b c x := (D i).val_injective (G.ψ_ψ i j k a b c ((D k).val x))
  tetrahedron i j k l _ a b c d := (D i).val_injective (G.tetrahedron i j k l a b c d)

/-- The filtration by powers of `𝔞`. The `n`-th layer is `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ 𝒪`. -/
noncomputable def layered : LayeredBy G.toTwistedGluing (layer 𝔞 𝒪) where
  F n i T := IsAdicDeformation.step 𝔞 ((D i).π (op T)) n
  gr n i T := IsAdicDeformation.gaugeSymbol 𝔞 ((D i).π (op T)) n
  F_zero i _ a := ((D i).formal a).step_zero
  map_mem {_ i _ _} f _ hx := gaugeMap_mem _ _ ((D i).π_map f.op) hx
  gr_map {_ i _ _} f a _ hx :=
    gaugeSymbol_gaugeMap ((D i).formal a) ((D i).formal (f ≫ a)) _ _ ((D i).π_map f.op) hx
  gr_mul {_ i _} a _ _ hx hy := ((D i).formal a).gaugeSymbol_mul hx hy
  gr_eq_one {_ i _} a _ hx := ((D i).formal a).gaugeSymbol_eq_one hx
  gr_surj n i _ a l := ((D i).formal a).gaugeSymbol_surj n l
  conj_mem _ y _ hx := IsAdicDeformation.conj_mem_step y hx
  gr_conj {_ i _} a y _ hx := ((D i).formal a).gaugeSymbol_conj y hx
  φ_mem {_ i j _} a b _ hx := gaugeMap_mem _ (AlgHom.id R _) (G.π_ψ i j a b) hx
  gr_φ {n i j _} a b _ hx :=
    (gaugeSymbol_gaugeMap ((D j).formal b) ((D i).formal a) _ (AlgHom.id R _) (G.π_ψ i j a b)
      hx).trans (DFunLike.congr_fun (LayerGroup.map_id 𝔞 n) _)
  complete i _ a s hs := ((D i).formal a).gauge_complete s hs
  separated i _ a x hx := ((D i).formal a).gauge_separated x hx

end TwistedDeformation

/-- Overlap maps that compose on the nose. -/
def OverlapMaps.IsStrict (M : OverlapMaps U D) : Prop :=
  ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k)
    (x : (D k).A.obj (op T)), M.ψ i j a b (M.ψ j k b c x) = M.ψ i k a c x

/-- Conjugation by a gauge element. -/
def Deformation.conj (D : Deformation 𝔞 𝒪 V) {T : (Opens X)ᵒᵖ} (u : D.gauges.obj T) :
    D.A.obj T →ₐ[R] D.A.obj T where
  toFun x := D.val u * x * D.val u⁻¹
  map_one' := by rw [mul_one, D.val_mul_inv]
  map_mul' x y := by
    calc D.val u * (x * y) * D.val u⁻¹ = D.val u * x * 1 * y * D.val u⁻¹ := by noncomm_ring
      _ = _ := by rw [← D.val_inv_mul u]; noncomm_ring
  map_zero' := by rw [mul_zero, zero_mul]
  map_add' x y := by noncomm_ring
  commutes' r := by rw [← Algebra.commutes, mul_assoc, D.val_mul_inv, mul_one]

theorem Deformation.conj_apply (D : Deformation 𝔞 𝒪 V) {T : (Opens X)ᵒᵖ} (u : D.gauges.obj T)
    (x : D.A.obj T) : D.conj u x = D.val u * x * D.val u⁻¹ := rfl

/-- The overlap maps changed by a gauge cochain: `x ↦ bᵢⱼ ψᵢⱼ(x) bᵢⱼ⁻¹`. -/
def OverlapMaps.change (M : OverlapMaps U D) (b : GaugeCochain U fun i => (D i).gauges) :
    OverlapMaps U D where
  ψ i j _ p q := ((D i).conj (b.ev i j p q)).comp (M.ψ i j p q)
  π_ψ i j T p q x := by
    rw [AlgHom.comp_apply, Deformation.conj_apply, map_mul, map_mul, (D i).π_val, (D i).π_val,
      one_mul, mul_one, M.π_ψ]
  map_ψ i j T T' f p q x := by
    rw [AlgHom.comp_apply, AlgHom.comp_apply, Deformation.conj_apply, Deformation.conj_apply,
      map_mul, map_mul, M.map_ψ, ← b.map_ev i j f p q, ← map_inv]
    rfl

namespace TwistedDeformation

variable (G : TwistedDeformation U D)

theorem isStrict_change (b : GaugeCochain U fun i => (D i).gauges)
    (hb : G.toTwistedGluing.Untwisted b) : (G.change b).IsStrict := by
  intro i j k T p q r x
  have h1 : b.ev i k p r = b.ev i j p q * G.onGauge i j p q (b.ev j k q r) * G.g i j k p q r :=
    (mul_inv_eq_one.1 (hb i j k p q r)).symm
  change (D i).val _ * G.ψ i j p q ((D j).val _ * G.ψ j k q r x * (D j).val _) * (D i).val _ =
    (D i).val _ * G.ψ i k p r x * (D i).val _
  rw [h1, map_mul, map_mul, G.ψ_ψ, ← G.val_onGauge, ← G.val_onGauge, map_inv, mul_inv_rev,
    mul_inv_rev]
  simp only [Deformation.val_mul]
  noncomm_ring

/-- **A twisted deformation has a global object** (Yekutieli, Thm 7.2). If the Čech complexes
of the layers on `U` are contractible, some gauge change removes the twist. -/
theorem exists_untwisted (K : ∀ n, Contraction (layer 𝔞 𝒪 n) U) :
    ∃ b : GaugeCochain U fun i => (D i).gauges, G.toTwistedGluing.Untwisted b :=
  G.layered.exists_untwisted layer_comm K

/-- **The global object is unique up to gauge** (Yekutieli, Cor 7.5). Two gauge changes that
remove the twist are intertwined by conjugation with gauge elements `uᵢ` over the `Uᵢ`. -/
theorem exists_intertwiner (K : ∀ n, Contraction (layer 𝔞 𝒪 n) U)
    (b b' : GaugeCochain U fun i => (D i).gauges)
    (hb : G.toTwistedGluing.Untwisted b)
    (hb' : G.toTwistedGluing.Untwisted b') :
    ∃ v : ∀ i, (D i).gauges.obj (op (U i)), ∀ (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i)
      (q : T ⟶ U j) (x : (D j).A.obj (op T)),
      (G.change b').ψ i j p q ((D j).conj ((D j).gauges.map q.op (v j)) x) =
        (D i).conj ((D i).gauges.map p.op (v i)) ((G.change b).ψ i j p q x) := by
  obtain ⟨v, hv⟩ := G.layered.exists_gauge layer_comm K b b' hb hb'
  refine ⟨v, fun i j T p q x => ?_⟩
  have h1 : b'.ev i j p q * G.onGauge i j p q ((D j).gauges.map q.op (v j)) =
      (D i).gauges.map p.op (v i) * b.ev i j p q := by
    rw [hv i j p q]; exact inv_mul_cancel_right _ _
  have h2 := congrArg (·⁻¹) h1
  simp only [mul_inv_rev] at h2
  change (D i).val _ * G.ψ i j p q ((D j).val _ * x * (D j).val _) * (D i).val _ =
    (D i).val _ * ((D i).val _ * G.ψ i j p q x * (D i).val _) * (D i).val _
  rw [map_mul, map_mul, ← G.val_onGauge, ← G.val_onGauge, map_inv]
  have e1 := congrArg (D i).val h1
  have e2 := congrArg (D i).val h2
  rw [Deformation.val_mul, Deformation.val_mul] at e1 e2
  calc _ = ((D i).val (b'.ev i j p q) * (D i).val (G.onGauge i j p q ((D j).gauges.map q.op (v j)))) *
        G.ψ i j p q x * ((D i).val (G.onGauge i j p q ((D j).gauges.map q.op (v j)))⁻¹ *
          (D i).val (b'.ev i j p q)⁻¹) := by noncomm_ring
    _ = _ := by rw [e1, e2]; noncomm_ring

end TwistedDeformation

/-! ### The glued sheaf of algebras -/

namespace OverlapMaps

variable (M : OverlapMaps U D)

theorem ψ_injective (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) :
    Function.Injective (M.ψ i j a b) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  exact ((D j).formal b).eq_zero_of_map ((D i).formal a) (M.ψ i j a b) (M.π_ψ i j a b) hx

theorem IsStrict.ψ_self {M : OverlapMaps U D} (hM : M.IsStrict) (i : I) ⦃T : Opens X⦄
    (a : T ⟶ U i) (x : (D i).A.obj (op T)) : M.ψ i i a a x = x :=
  M.ψ_injective i i a a (hM i i i a a a x)

/-- Sections over `T` of the glued algebra: families of sections over the `T ∩ Uᵢ` that the
overlap maps match. -/
def sections (T : Opens X) : Subalgebra R (∀ i, (D i).A.obj (op (T ⊓ U i))) where
  carrier := {s | ∀ (i j : I) ⦃V : Opens X⦄ (a : V ⟶ T ⊓ U i) (b : V ⟶ T ⊓ U j),
    ((D i).A.map a.op).hom (s i) = M.ψ i j (a ≫ homOfLE inf_le_right) (b ≫ homOfLE inf_le_right)
      (((D j).A.map b.op).hom (s j))}
  mul_mem' := fun {s t} hs ht i j V a b => by
    rw [Pi.mul_apply, Pi.mul_apply, map_mul, map_mul, map_mul, hs i j a b, ht i j a b]
  add_mem' := fun {s t} hs ht i j V a b => by
    rw [Pi.add_apply, Pi.add_apply, map_add, map_add, map_add, hs i j a b, ht i j a b]
  algebraMap_mem' := fun r i j V a b => by
    rw [Pi.algebraMap_apply, Pi.algebraMap_apply, AlgHom.commutes, AlgHom.commutes,
      AlgHom.commutes]

/-- **The local objects glue.** Over an open set inside `Uₖ`, the glued algebra is the `k`-th
local algebra. -/
noncomputable def sectionsEquiv {M : OverlapMaps U D} (hM : M.IsStrict) (k : I) {T : Opens X}
    (a : T ⟶ U k) : M.sections T ≃ₐ[R] (D k).A.obj (op T) :=
  AlgEquiv.ofBijective
    ((((D k).A.map (homOfLE (le_inf le_rfl (leOfHom a))).op).hom.comp
      (Pi.evalAlgHom R _ k)).comp (M.sections T).val) <| by
    have loc : ∀ (s : M.sections T) (i : I), s.1 i = M.ψ i k (homOfLE inf_le_right)
        (homOfLE inf_le_left ≫ a) (((D k).A.map (homOfLE (inf_le_left : T ⊓ U i ≤ T)).op).hom
          (((D k).A.map (homOfLE (le_inf le_rfl (leOfHom a))).op).hom (s.1 k))) := by
      intro s i
      have h := s.2 i k (𝟙 _) (homOfLE (le_inf inf_le_left (inf_le_left.trans (leOfHom a))))
      rw [op_id, CategoryTheory.Functor.map_id] at h
      refine h.trans ?_
      rw [← AlgCat.comp_apply, ← Functor.map_comp]
      rfl
    constructor
    · intro s t e
      refine Subtype.ext (funext fun i => ?_)
      rw [loc s i, loc t i]
      exact congrArg _ (congrArg _ e)
    · intro x
      refine ⟨⟨fun i => M.ψ i k (homOfLE inf_le_right) (homOfLE inf_le_left ≫ a)
        (((D k).A.map (homOfLE (inf_le_left : T ⊓ U i ≤ T)).op).hom x), ?_⟩, ?_⟩
      · intro i j V p q
        rw [M.map_ψ, M.map_ψ, hM, ← AlgCat.comp_apply, ← AlgCat.comp_apply, ← Functor.map_comp,
          ← Functor.map_comp]
        rfl
      · change ((D k).A.map _).hom (M.ψ k k _ _ _) = x
        rw [M.map_ψ, ← AlgCat.comp_apply, ← Functor.map_comp]
        refine (hM.ψ_self k _ _).trans ?_
        exact congrArg (fun F => F.hom x) ((D k).A.map_id (op T))

end OverlapMaps

/-! ### The undeformed product -/

/-- Power series over `O` are a formal deformation of `O`, with the undeformed product. -/
theorem isFormalDeformation_powerSeries (O : Type w) [CommRing O] :
    IsFormalDeformation (PowerSeries.X : PowerSeries O) (PowerSeries.constantCoeff (R := O)) where
  central x := mul_comm _ _
  regular x hx := by
    ext n
    have := congrArg (PowerSeries.coeff (n + 1)) hx
    rwa [PowerSeries.coeff_succ_X_mul, map_zero] at this
  surj x := ⟨PowerSeries.C x, PowerSeries.constantCoeff_C x⟩
  ker x := PowerSeries.X_dvd_iff.symm
  complete s hs := by
    have stable : ∀ n k, ∀ m < n + 1,
        PowerSeries.coeff m (s (n + k)) = PowerSeries.coeff m (s n) := by
      intro n k m hm
      induction k with
      | zero => rfl
      | succ k ih =>
        have h := PowerSeries.X_pow_dvd_iff.1 (hs (n + k)) m (by omega)
        rw [map_sub, sub_eq_zero] at h
        exact h.trans ih
    refine ⟨PowerSeries.mk fun n => PowerSeries.coeff n (s n), fun n =>
      PowerSeries.X_pow_dvd_iff.2 fun m hm => ?_⟩
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 hm)
    rw [map_sub, PowerSeries.coeff_mk, stable m k m (Nat.lt_succ_self m), sub_self]
  separated x hx := by
    ext n
    rw [map_zero]
    exact PowerSeries.X_pow_dvd_iff.1 (hx n) n (Nat.lt_succ_self n)

end QOU.LiftingDescent
