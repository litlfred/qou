/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.LiftingDescent.GluedDeformation

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Twisted gauge equivalence: composition, inverses, and passage to a finer cover

* `TwistedGaugeEquiv.symm`, `TwistedGaugeEquiv.trans`: on a fixed cover, twisted gauge equivalence
  is an equivalence relation.
* `TwistedDeformation.restrict`, `TwistedGaugeEquiv.restrict`: a refinement `W j ≤ U (ρ j)` pulls
  back twisted deformations and their equivalences.

No `sorry`, no axiom, no empirical input.

-- Ref: [yekutieli2015-twisted-dq] §5 (refinements), Cor 7.5 (bean qou-glgn)
-/

set_option autoImplicit false

universe w u

namespace QOU.LiftingDescent

open CategoryTheory Opposite TopologicalSpace CentralExtension.Cech MathlibExt.AdicDeformation

variable {X : Type u} [TopologicalSpace X] {I J : Type w} {R : Type w} [CommRing R]
  {𝔞 : Ideal R} {𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} R}
  {B : Set (Opens X)} {U : I → Opens X} {D D' D'' : ∀ i, Deformation 𝔞 𝒪 (U i) B}

namespace LocalIso

/-- The action of local isomorphisms on gauge elements. -/
def onGauge (F : LocalIso U D D') (i : I) ⦃T : Opens X⦄ (a : T ⟶ U i) :
    (D i).gauges.obj (op T) →* (D' i).gauges.obj (op T) :=
  gaugeMap (F.θ i a : _ →ₐ[R] _) (AlgHom.id R _) (F.π_θ i a)

theorem val_onGauge (F : LocalIso U D D') (i : I) ⦃T : Opens X⦄ (a : T ⟶ U i)
    (u : (D i).gauges.obj (op T)) : (D' i).val (F.onGauge i a u) = F.θ i a ((D i).val u) := rfl

theorem map_onGauge (F : LocalIso U D D') (i : I) ⦃T T' : Opens X⦄ (f : T ⟶ T') (a : T' ⟶ U i)
    (u : (D i).gauges.obj (op T')) :
    (D' i).gauges.map f.op (F.onGauge i a u) = F.onGauge i (f ≫ a) ((D i).gauges.map f.op u) :=
  (D' i).val_injective (F.map_θ i f a ((D i).val u))

/-- The inverse isomorphisms. -/
def symm (F : LocalIso U D D') : LocalIso U D' D where
  θ i _ a := (F.θ i a).symm
  π_θ i _ a x := by rw [← F.π_θ i a, AlgEquiv.apply_symm_apply]
  map_θ i _ _ f a x := (F.θ i (f ≫ a)).injective (by
    rw [← F.map_θ, AlgEquiv.apply_symm_apply, AlgEquiv.apply_symm_apply])

theorem onGauge_symm (F : LocalIso U D D') (i : I) ⦃T : Opens X⦄ (a : T ⟶ U i)
    (u : (D' i).gauges.obj (op T)) : F.onGauge i a (F.symm.onGauge i a u) = u :=
  (D' i).val_injective ((F.θ i a).apply_symm_apply _)

theorem symm_onGauge (F : LocalIso U D D') (i : I) ⦃T : Opens X⦄ (a : T ⟶ U i)
    (u : (D i).gauges.obj (op T)) : F.symm.onGauge i a (F.onGauge i a u) = u :=
  (D i).val_injective ((F.θ i a).symm_apply_apply _)

/-- Composition of local isomorphisms. -/
def trans (F : LocalIso U D D') (F' : LocalIso U D' D'') : LocalIso U D D'' where
  θ i _ a := (F.θ i a).trans (F'.θ i a)
  π_θ i _ a x := (F'.π_θ i a _).trans (F.π_θ i a x)
  map_θ i _ _ f a x := (F'.map_θ i f a _).trans (congrArg _ (F.map_θ i f a x))

/-- The image of a gauge cochain. -/
def onCochain (F : LocalIso U D D') (b : GaugeCochain U fun i => (D i).gauges) :
    GaugeCochain U fun i => (D' i).gauges where
  ev i j _ p q := F.onGauge i p (b.ev i j p q)
  map_ev i j _ _ f p q := by rw [F.map_onGauge, b.map_ev]

end LocalIso

namespace TwistedGaugeEquiv

variable {G : TwistedDeformation U D} {G' : TwistedDeformation U D'}
  {G'' : TwistedDeformation U D''}

/-- `ψ_θ` on gauge elements. -/
theorem onGauge_ψ (e : TwistedGaugeEquiv G G') (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i)
    (q : T ⟶ U j) (u : (D j).gauges.obj (op T)) :
    G'.onGauge i j p q (e.onGauge j q u) =
      e.onGauge i p (e.b.ev i j p q * G.onGauge i j p q u * (e.b.ev i j p q)⁻¹) :=
  (D' i).val_injective (e.ψ_θ i j p q ((D j).val u))

/-- `g_θ` in the gauge group. -/
theorem g_eq (e : TwistedGaugeEquiv G G') (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j)
    (r : T ⟶ U k) : G'.g i j k p q r = e.onGauge i p (e.b.ev i j p q *
      G.onGauge i j p q (e.b.ev j k q r) * G.g i j k p q r * (e.b.ev i k p r)⁻¹) :=
  (D' i).val_injective (e.g_θ i j k p q r)

/-- Conjugation is compatible with local isomorphisms. -/
theorem θ_conj (F : LocalIso U D D') (i : I) ⦃T : Opens X⦄ (a : T ⟶ U i)
    (u : (D i).gauges.obj (op T)) (x : (D i).A.obj (op T)) :
    F.θ i a ((D i).conj u x) = (D' i).conj (F.onGauge i a u) (F.θ i a x) := by
  rw [Deformation.conj_apply, Deformation.conj_apply, map_mul, map_mul, ← map_inv]
  rfl

/-- **Twisted gauge equivalence is symmetric.** -/
def symm (e : TwistedGaugeEquiv G G') : TwistedGaugeEquiv G' G where
  toLocalIso := e.toLocalIso.symm
  b := ⟨fun i j _ p q => (e.onGauge i p (e.b.ev i j p q))⁻¹, fun i j _ _ f p q => by
    rw [map_inv, e.map_onGauge, e.b.map_ev]⟩
  ψ_θ i j T p q x := by
    obtain ⟨y, rfl⟩ := (e.θ j q).surjective x
    refine (e.θ i p).injective ?_
    refine Eq.trans ?_ ((e.θ i p).apply_symm_apply _).symm
    change _ = (D' i).conj _ (G'.ψ i j p q _)
    rw [e.ψ_θ]
    change e.θ i p (G.ψ i j p q ((e.θ j q).symm _)) =
      (D' i).conj _ (e.θ i p ((D i).conj _ (G.ψ i j p q y)))
    rw [θ_conj, AlgEquiv.symm_apply_apply, Deformation.conj_apply, Deformation.conj_apply, inv_inv]
    simp only [← mul_assoc]
    rw [Deformation.val_inv_mul, one_mul, mul_assoc, Deformation.val_inv_mul, mul_one]
  g_θ i j k T p q r := by
    refine congrArg (D i).val (?_ : G.g i j k p q r = e.toLocalIso.symm.onGauge i p
      ((e.onGauge i p (e.b.ev i j p q))⁻¹ * G'.onGauge i j p q (e.onGauge j q (e.b.ev j k q r))⁻¹ *
        G'.g i j k p q r * (e.onGauge i p (e.b.ev i k p r))⁻¹⁻¹))
    rw [map_inv, e.onGauge_ψ, e.g_eq, ← map_inv, ← map_inv, inv_inv, ← map_mul, ← map_mul,
      ← map_mul, LocalIso.symm_onGauge]
    group

/-- **Twisted gauge equivalence is transitive.** -/
def trans (e : TwistedGaugeEquiv G G') (e' : TwistedGaugeEquiv G' G'') :
    TwistedGaugeEquiv G G'' where
  toLocalIso := e.toLocalIso.trans e'.toLocalIso
  b := e.toLocalIso.symm.onCochain e'.b * e.b
  ψ_θ i j T p q x := by
    refine (e'.ψ_θ i j p q _).trans (congrArg (e'.θ i p) ?_)
    change (D' i).conj _ (G'.ψ i j p q (e.θ j q x)) = e.θ i p ((D i).conj _ (G.ψ i j p q x))
    rw [e.ψ_θ]
    change (D' i).conj _ (e.θ i p ((D i).conj _ (G.ψ i j p q x))) = _
    rw [θ_conj, θ_conj, GaugeCochain.mul_ev, map_mul]
    change _ = (D' i).conj (e.onGauge i p (e.toLocalIso.symm.onGauge i p _) * _) _
    rw [LocalIso.onGauge_symm]
    simp only [Deformation.conj_apply, Deformation.val_mul, mul_inv_rev, mul_assoc]
  g_θ i j k T p q r := by
    refine congrArg (D'' i).val (?_ : G''.g i j k p q r = e'.onGauge i p (e.onGauge i p
      (e.toLocalIso.symm.onGauge i p (e'.b.ev i j p q) * e.b.ev i j p q * G.onGauge i j p q
        (e.toLocalIso.symm.onGauge j q (e'.b.ev j k q r) * e.b.ev j k q r) * G.g i j k p q r *
          (e.toLocalIso.symm.onGauge i p (e'.b.ev i k p r) * e.b.ev i k p r)⁻¹)))
    rw [e'.g_eq, e.g_eq]
    refine congrArg _ ?_
    have h := e.onGauge_ψ i j p q (e.toLocalIso.symm.onGauge j q (e'.b.ev j k q r))
    rw [LocalIso.onGauge_symm] at h
    rw [h]
    simp only [map_mul, map_inv, LocalIso.onGauge_symm]
    group

end TwistedGaugeEquiv

/-! ### Finer covers -/

variable {W : J → Opens X} (ρ : J → I) (hρ : ∀ j, W j ⟶ U (ρ j))

/-- A deformation over `V` restricts to a smaller open set. -/
def Deformation.restrict {V V' : Opens X} (D : Deformation 𝔞 𝒪 V B) (f : V' ⟶ V) :
    Deformation 𝔞 𝒪 V' B where
  A := D.A
  π := D.π
  π_map := D.π_map
  formal hT a := D.formal hT (a ≫ f)

/-- A gauge cochain restricts to a finer cover. -/
def restrictCochain (b : GaugeCochain U fun i => (D i).gauges) :
    GaugeCochain W fun j => ((D (ρ j)).restrict (hρ j)).gauges where
  ev i j _ p q := b.ev (ρ i) (ρ j) (p ≫ hρ i) (q ≫ hρ j)
  map_ev i j _ _ f p q := b.map_ev (ρ i) (ρ j) f (p ≫ hρ i) (q ≫ hρ j)

/-- **A twisted deformation restricts to a finer cover.** -/
def TwistedDeformation.restrict (G : TwistedDeformation U D) :
    TwistedDeformation W fun j => (D (ρ j)).restrict (hρ j) where
  ψ i j _ p q := G.ψ (ρ i) (ρ j) (p ≫ hρ i) (q ≫ hρ j)
  π_ψ i j _ p q := G.π_ψ (ρ i) (ρ j) (p ≫ hρ i) (q ≫ hρ j)
  map_ψ i j _ _ f p q := G.map_ψ (ρ i) (ρ j) f (p ≫ hρ i) (q ≫ hρ j)
  ψ_injective i j _ p q := G.ψ_injective (ρ i) (ρ j) (p ≫ hρ i) (q ≫ hρ j)
  g i j k _ p q r := G.g (ρ i) (ρ j) (ρ k) (p ≫ hρ i) (q ≫ hρ j) (r ≫ hρ k)
  map_g i j k _ _ f p q r := G.map_g (ρ i) (ρ j) (ρ k) f (p ≫ hρ i) (q ≫ hρ j) (r ≫ hρ k)
  ψ_ψ i j k _ p q r := G.ψ_ψ (ρ i) (ρ j) (ρ k) (p ≫ hρ i) (q ≫ hρ j) (r ≫ hρ k)
  tetrahedron i j k l _ p q r s :=
    G.tetrahedron (ρ i) (ρ j) (ρ k) (ρ l) (p ≫ hρ i) (q ≫ hρ j) (r ≫ hρ k) (s ≫ hρ l)

/-- **A twisted gauge equivalence restricts to a finer cover.** -/
def TwistedGaugeEquiv.restrict {G : TwistedDeformation U D} {G' : TwistedDeformation U D'}
    (e : TwistedGaugeEquiv G G') : TwistedGaugeEquiv (G.restrict ρ hρ) (G'.restrict ρ hρ) where
  θ j _ a := e.θ (ρ j) (a ≫ hρ j)
  π_θ j _ a := e.π_θ (ρ j) (a ≫ hρ j)
  map_θ j _ _ f a := e.map_θ (ρ j) f (a ≫ hρ j)
  b := restrictCochain ρ hρ e.b
  ψ_θ i j _ p q := e.ψ_θ (ρ i) (ρ j) (p ≫ hρ i) (q ≫ hρ j)
  g_θ i j k _ p q r := e.g_θ (ρ i) (ρ j) (ρ k) (p ≫ hρ i) (q ≫ hρ j) (r ≫ hρ k)

/-! ### Independence of the refinement map -/

namespace TwistedDeformation

variable (G : TwistedDeformation U D)

theorem onGauge_onGauge (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k)
    (u : (D k).gauges.obj (op T)) : G.onGauge i j a b (G.onGauge j k b c u) =
      G.g i j k a b c * G.onGauge i k a c u * (G.g i j k a b c)⁻¹ :=
  G.toTwistedGluing.φ_φ i j k a b c u

theorem tetrahedron_gauge (i j k l : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k)
    (d : T ⟶ U l) : G.g i j k a b c * G.g i k l a c d =
      G.onGauge i j a b (G.g j k l b c d) * G.g i j l a b d :=
  G.toTwistedGluing.tetrahedron i j k l a b c d

/-- The gluing map from `D i` to itself is the conjugation by `g i i i`. -/
theorem ψ_self (i : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (x : (D i).A.obj (op T)) :
    G.ψ i i a a x = (D i).conj (G.g i i i a a a) x := by
  have h : G.onGauge i i a a (G.g i i i a a a) = G.g i i i a a a :=
    (mul_right_cancel (G.tetrahedron_gauge i i i i a a a a)).symm
  refine G.ψ_injective i i a a ((G.ψ_ψ i i i a a a x).trans ?_)
  rw [Deformation.conj_apply, map_mul, map_mul, ← G.val_onGauge, ← G.val_onGauge, map_inv, h]

theorem ψ_bijective (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) :
    Function.Bijective (G.ψ i j a b) := by
  refine ⟨G.ψ_injective i j a b, fun y => ?_⟩
  obtain ⟨x, hx⟩ := ((D i).conjEquiv (G.g i j i a b a * G.g i i i a a a)).surjective y
  refine ⟨G.ψ j i b a x, (G.ψ_ψ i j i a b a x).trans (Eq.trans ?_ hx)⟩
  rw [G.ψ_self]
  change _ = (D i).val _ * x * (D i).val _
  rw [mul_inv_rev, Deformation.val_mul, Deformation.val_mul, Deformation.conj_apply]
  simp only [mul_assoc]

variable {ρ} (ρ' : J → I) (hρ' : ∀ j, W j ⟶ U (ρ' j))

/-- The local isomorphisms between the restrictions along two refinement maps. -/
noncomputable def refineIso : LocalIso W (fun j => (D (ρ j)).restrict (hρ j))
    (fun j => (D (ρ' j)).restrict (hρ' j)) where
  θ j _ a := AlgEquiv.ofBijective (G.ψ (ρ' j) (ρ j) (a ≫ hρ' j) (a ≫ hρ j)) (G.ψ_bijective _ _ _ _)
  π_θ j _ a := G.π_ψ (ρ' j) (ρ j) (a ≫ hρ' j) (a ≫ hρ j)
  map_θ j _ _ f a := G.map_ψ (ρ' j) (ρ j) f (a ≫ hρ' j) (a ≫ hρ j)

theorem refineIso_onGauge (i : J) ⦃T : Opens X⦄ (p : T ⟶ W i) (u : (D (ρ i)).gauges.obj (op T)) :
    (G.refineIso hρ ρ' hρ').onGauge i p u =
      G.onGauge (ρ' i) (ρ i) (p ≫ hρ' i) (p ≫ hρ i) u := rfl

/-- The gauge cochain between the restrictions along two refinement maps. -/
noncomputable def refineCochain :
    GaugeCochain W fun j => ((D (ρ j)).restrict (hρ j)).gauges where
  ev i j _ p q := (G.refineIso hρ ρ' hρ').symm.onGauge i p
    (G.g (ρ' i) (ρ' j) (ρ j) (p ≫ hρ' i) (q ≫ hρ' j) (q ≫ hρ j) *
      (G.g (ρ' i) (ρ i) (ρ j) (p ≫ hρ' i) (p ≫ hρ i) (q ≫ hρ j))⁻¹)
  map_ev i j _ _ f p q := by
    refine ((G.refineIso hρ ρ' hρ').symm.map_onGauge i f p _).trans (congrArg _ ?_)
    rw [map_mul, map_inv]
    exact congrArg₂ (fun u v => u * v⁻¹) (G.map_g _ _ _ f _ _ _) (G.map_g _ _ _ f _ _ _)

theorem onGauge_refineCochain (i j : J) ⦃T : Opens X⦄ (p : T ⟶ W i) (q : T ⟶ W j) :
    G.onGauge (ρ' i) (ρ i) (p ≫ hρ' i) (p ≫ hρ i) ((G.refineCochain hρ ρ' hρ').ev i j p q) =
      G.g (ρ' i) (ρ' j) (ρ j) (p ≫ hρ' i) (q ≫ hρ' j) (q ≫ hρ j) *
        (G.g (ρ' i) (ρ i) (ρ j) (p ≫ hρ' i) (p ≫ hρ i) (q ≫ hρ j))⁻¹ :=
  (G.refineIso hρ ρ' hρ').onGauge_symm i p _

private theorem refine_aux {Γ : Type*} [Group Γ] {P A c Y G₀ E F M N H K : Γ}
    (t₁ : c * M = G₀ * F) (t₂ : A * M = K * N) (t₃ : P * E = H * N) (h : H * K⁻¹ = A * Y * A⁻¹) :
    P = A * c⁻¹ * (c * Y * c⁻¹) * G₀ * (E * F⁻¹)⁻¹ := by
  obtain rfl := eq_mul_inv_of_mul_eq t₃
  obtain rfl := eq_mul_inv_of_mul_eq t₁.symm
  obtain rfl := eq_mul_inv_of_mul_eq t₂.symm
  obtain rfl : Y = A⁻¹ * (H * (A * M * N⁻¹)⁻¹) * A := by rw [h]; group
  group

/-- **The restriction to a finer cover does not depend on the refinement map**, up to twisted
gauge equivalence. -/
noncomputable def refineEquiv : TwistedGaugeEquiv (G.restrict ρ hρ) (G.restrict ρ' hρ') where
  toLocalIso := G.refineIso hρ ρ' hρ'
  b := G.refineCochain hρ ρ' hρ'
  ψ_θ i j T p q x := by
    refine Eq.trans ?_ (TwistedGaugeEquiv.θ_conj (G.refineIso hρ ρ' hρ') i p _ _).symm
    rw [G.refineIso_onGauge, G.onGauge_refineCochain]
    refine (G.ψ_ψ (ρ' i) (ρ' j) (ρ j) (p ≫ hρ' i) (q ≫ hρ' j) (q ≫ hρ j) x).trans ?_
    refine Eq.trans ?_ (congrArg ((D (ρ' i)).conj _)
      (G.ψ_ψ (ρ' i) (ρ i) (ρ j) (p ≫ hρ' i) (p ≫ hρ i) (q ≫ hρ j) x)).symm
    generalize G.g (ρ' i) (ρ i) (ρ j) _ _ _ = v
    rw [Deformation.conj_apply, mul_inv_rev, inv_inv, Deformation.val_mul, Deformation.val_mul]
    simp only [mul_assoc]
    rw [← mul_assoc ((D (ρ' i)).val v⁻¹), Deformation.val_inv_mul, one_mul,
      ← mul_assoc ((D (ρ' i)).val v⁻¹), Deformation.val_inv_mul, one_mul]
  g_θ i j k T p q r := by
    let β : ∀ (i j : J) ⦃T : Opens X⦄ (_ : T ⟶ W i) (_ : T ⟶ W j), (D (ρ i)).gauges.obj (op T) :=
      (G.refineCochain hρ ρ' hρ').ev
    refine congrArg (D (ρ' i)).val (?_ : G.g (ρ' i) (ρ' j) (ρ' k) _ _ _ =
      G.onGauge (ρ' i) (ρ i) (p ≫ hρ' i) (p ≫ hρ i) (β i j p q *
        G.onGauge (ρ i) (ρ j) (p ≫ hρ i) (q ≫ hρ j) (β j k q r) *
          G.g (ρ i) (ρ j) (ρ k) (p ≫ hρ i) (q ≫ hρ j) (r ≫ hρ k) * (β i k p r)⁻¹))
    have t1 := G.tetrahedron_gauge (ρ' i) (ρ i) (ρ j) (ρ k) (p ≫ hρ' i) (p ≫ hρ i) (q ≫ hρ j)
      (r ≫ hρ k)
    have t2 := G.tetrahedron_gauge (ρ' i) (ρ' j) (ρ j) (ρ k) (p ≫ hρ' i) (q ≫ hρ' j) (q ≫ hρ j)
      (r ≫ hρ k)
    have t3 := G.tetrahedron_gauge (ρ' i) (ρ' j) (ρ' k) (ρ k) (p ≫ hρ' i) (q ≫ hρ' j) (r ≫ hρ' k)
      (r ≫ hρ k)
    have h := G.onGauge_onGauge (ρ' i) (ρ' j) (ρ j) (p ≫ hρ' i) (q ≫ hρ' j) (q ≫ hρ j)
      ((G.refineCochain hρ ρ' hρ').ev j k q r)
    rw [G.onGauge_refineCochain, map_mul, map_inv] at h
    refine Eq.trans (refine_aux t1 t2 t3 h) ?_
    rw [← G.onGauge_refineCochain hρ ρ' hρ' i j p q, ← G.onGauge_refineCochain hρ ρ' hρ' i k p r,
      ← G.onGauge_onGauge, ← map_mul, ← map_mul, ← map_inv, ← map_mul]

end TwistedDeformation

end QOU.LiftingDescent
