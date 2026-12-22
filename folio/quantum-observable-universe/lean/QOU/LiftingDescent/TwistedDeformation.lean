/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.Cech.TwistedGluing
import Mathlib.Algebra.Category.Ring.Basic
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.NoncommRing

/-!
# Twisted formal deformations of a commutative sheaf glue

`𝒪` is a presheaf of commutative rings on a space `X`. A `Deformation 𝒪` is a presheaf of
algebras `A` with a central parameter `h`, not a zero divisor, such that `A/hA = 𝒪` and `A` is
`h`-adically complete; the products of `A` need not commute (star products are the main case).
A `TwistedDeformation` on a cover `U` has local deformations `D i`, gluing maps over the
overlaps, and gauge elements `g i j k ≡ 1 (mod h)` by which the gluing maps fail to compose.

Assume that the Čech complex of `𝒪` on `U` is contractible. This holds when `𝒪` has partitions of
unity subordinate to `U`. Then:

* `TwistedDeformation.exists_untwisted`: a gauge change removes the twist, and then the gluing
  maps compose on the nose (`TwistedDeformation.isStrict_change`);
* `OverlapMaps.sections`, `OverlapMaps.sectionsEquiv`: strict maps glue the local algebras into
  one presheaf of algebras that is the `k`-th local algebra inside `Uₖ`;
* `TwistedDeformation.exists_intertwiner`: two such changes are intertwined by gauge elements over
  the `Uᵢ`, so the glued algebra is unique up to gauge.

The gauge group is filtered by `u ≡ 1 (mod hⁿ⁺¹)`. The symbol of `1 + hⁿ⁺¹ y` is `y mod h`, so
every layer is the additive group of `𝒪`, and the general theorem of `QOU.Core.Cech.TwistedGluing`
applies.

Scope: the parameter ring is `k[[h]]` with one parameter, and the cover is fixed. Yekutieli's
theorem allows any complete Noetherian local parameter algebra and lets the cover be refined.

No `sorry`, no axiom, no empirical input.

-- Ref: [yekutieli2015-twisted-dq] Thm 7.2 and Cor 7.5 (bean qou-dm62)
-/

set_option autoImplicit false

universe w

namespace QOU.LiftingDescent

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

/-- `1 + h y` is invertible. -/
theorem isUnit_one_add (y : A) : IsUnit (1 + h * y) := by
  set t := -(h * y) with ht
  have hpow : ∀ n, t ^ n = h ^ n * (-y) ^ n := fun n => by
    rw [ht, ← mul_neg, (show Commute h (-y) from H.central _).mul_pow]
  obtain ⟨x, hx⟩ := H.complete (fun n => ∑ m ∈ Finset.range (n + 1), t ^ m) fun n =>
    ⟨(-y) ^ (n + 1), by
      dsimp only
      rw [Finset.sum_range_succ _ (n + 1), add_sub_cancel_left, hpow]⟩
  have e : 1 + h * y = 1 - t := by rw [ht, sub_neg_eq_add]
  rw [e]
  refine isUnit_iff_exists.2 ⟨x, ?_, ?_⟩ <;> refine sub_eq_zero.1 (H.separated _ fun n => ?_) <;>
    obtain ⟨z, hz⟩ := hx n
  · refine ⟨(1 - t) * z - (-y) ^ (n + 1), ?_⟩
    have h1 : (1 - t) * ∑ m ∈ Finset.range (n + 1), t ^ m = 1 - t ^ (n + 1) := mul_neg_geom_sum t _
    rw [mul_sub, ← hpow, ← mul_assoc, H.pow_central, mul_assoc, ← hz, mul_sub, h1]
    abel
  · refine ⟨z * (1 - t) - (-y) ^ (n + 1), ?_⟩
    have h1 : (∑ m ∈ Finset.range (n + 1), t ^ m) * (1 - t) = 1 - t ^ (n + 1) := geom_sum_mul_neg t _
    rw [mul_sub (h ^ (n + 1)), ← hpow, ← mul_assoc, ← hz, sub_mul, h1]
    abel

end IsFormalDeformation

/-- The gauge group: the units congruent to `1` modulo `h`. -/
def gauge {A O : Type w} [Ring A] [CommRing O] (π : A →+* O) : Subgroup Aˣ :=
  (Units.map π.toMonoidHom).ker

theorem mem_gauge {A O : Type w} [Ring A] [CommRing O] {π : A →+* O} {u : Aˣ} :
    u ∈ gauge π ↔ π u = 1 := by
  rw [gauge, MonoidHom.mem_ker, Units.ext_iff]; rfl

namespace IsFormalDeformation

variable {A O : Type w} [Ring A] [CommRing O] {h : A} {π : A →+* O}
  (H : IsFormalDeformation h π)

/-- The `n`-th step of the filtration: `u ≡ 1` modulo `hⁿ⁺¹`. -/
def step (n : ℕ) : Subgroup (gauge π) where
  carrier := {u | ∃ y, (u.1 : A) - 1 = h ^ (n + 1) * y}
  one_mem' := ⟨0, by simp⟩
  mul_mem' := by
    rintro u v ⟨y, hy⟩ ⟨z, hz⟩
    refine ⟨y * v.1 + z, ?_⟩
    rw [mul_add, ← mul_assoc, ← hy, ← hz]
    push_cast
    noncomm_ring
  inv_mem' := by
    rintro u ⟨y, hy⟩
    refine ⟨-(y * (u.1⁻¹ : Aˣ)), ?_⟩
    rw [mul_neg, ← mul_assoc, ← hy, sub_mul, Units.mul_inv, one_mul, neg_sub]
    rfl

/-- The symbol: `1 + hⁿ⁺¹ y ↦ π y`. -/
noncomputable def symbol (h : A) (π : A →+* O) (n : ℕ) (u : gauge π) : Multiplicative O :=
  Function.extend (fun y => h ^ (n + 1) * y) (fun y => Multiplicative.ofAdd (π y)) (fun _ => 1)
    ((u.1 : A) - 1)

include H

theorem symbol_eq {n : ℕ} {u : gauge π} {y : A} (hy : (u.1 : A) - 1 = h ^ (n + 1) * y) :
    symbol h π n u = Multiplicative.ofAdd (π y) := by
  rw [symbol, hy]
  exact Function.Injective.extend_apply (f := fun y => h ^ (n + 1) * y)
    (fun _ _ e => H.pow_regular (n + 1) e) _ _ y

theorem step_zero : step (h := h) (π := π) 0 = ⊤ := by
  refine eq_top_iff.2 fun u _ => ?_
  obtain ⟨y, hy⟩ := (H.ker ((u.1 : A) - 1)).1 (by rw [map_sub, mem_gauge.1 u.2, map_one, sub_self])
  exact ⟨y, by rw [zero_add, pow_one, hy]⟩

theorem symbol_mul {n : ℕ} {u v : gauge π} (hu : u ∈ step (h := h) n) (hv : v ∈ step (h := h) n) :
    symbol h π n (u * v) = symbol h π n u * symbol h π n v := by
  obtain ⟨y, hy⟩ := hu
  obtain ⟨z, hz⟩ := hv
  have e : (((u * v : gauge π).1 : Aˣ) : A) - 1 = h ^ (n + 1) * (y * v.1 + z) := by
    rw [mul_add, ← mul_assoc, ← hy, ← hz]
    push_cast
    noncomm_ring
  rw [H.symbol_eq hy, H.symbol_eq hz, H.symbol_eq e, ← ofAdd_add, map_add, map_mul,
    mem_gauge.1 v.2, mul_one]

theorem symbol_eq_one {n : ℕ} {u : gauge π} (hu : u ∈ step (h := h) n) :
    symbol h π n u = 1 ↔ u ∈ step (h := h) (π := π) (n + 1) := by
  obtain ⟨y, hy⟩ := hu
  rw [H.symbol_eq hy, ← ofAdd_zero, Multiplicative.ofAdd.injective.eq_iff, H.ker]
  constructor
  · rintro ⟨z, rfl⟩
    exact ⟨z, by rw [hy, ← mul_assoc, ← pow_succ]⟩
  · rintro ⟨z, hz⟩
    exact ⟨z, H.pow_regular (n + 1) (by rw [← hy, hz, ← mul_assoc, ← pow_succ])⟩

theorem symbol_surj (n : ℕ) (l : Multiplicative O) :
    ∃ u ∈ step (h := h) (π := π) n, symbol h π n u = l := by
  obtain ⟨y, hy⟩ := H.surj (Multiplicative.toAdd l)
  obtain ⟨u, hu⟩ := H.isUnit_one_add (h ^ n * y)
  have e : (u : A) - 1 = h ^ (n + 1) * y := by rw [hu, pow_succ', mul_assoc, add_sub_cancel_left]
  have hg : u ∈ gauge π := mem_gauge.2 (by
    rw [← sub_add_cancel (u : A) 1, e, map_add, H.map_pow_mul, map_one, zero_add])
  exact ⟨⟨u, hg⟩, ⟨y, e⟩, by rw [H.symbol_eq (u := ⟨u, hg⟩) e, hy]; rfl⟩

theorem conj_eq {n : ℕ} (v : gauge π) {u : gauge π} {y : A}
    (hy : (u.1 : A) - 1 = h ^ (n + 1) * y) :
    (((v * u * v⁻¹ : gauge π).1 : Aˣ) : A) - 1 =
      h ^ (n + 1) * (v.1 * y * (v.1⁻¹ : Aˣ)) := by
  rw [← mul_assoc, ← mul_assoc, H.pow_central, mul_assoc (v.1 : A), ← hy, mul_sub, sub_mul, mul_one,
    Units.mul_inv]
  rfl

theorem conj_mem_step {n : ℕ} (v : gauge π) {u : gauge π} (hu : u ∈ step (h := h) n) :
    v * u * v⁻¹ ∈ step (h := h) (π := π) n := by
  obtain ⟨y, hy⟩ := hu
  exact ⟨_, H.conj_eq v hy⟩

theorem symbol_conj {n : ℕ} (v : gauge π) {u : gauge π} (hu : u ∈ step (h := h) n) :
    symbol h π n (v * u * v⁻¹) = symbol h π n u := by
  obtain ⟨y, hy⟩ := hu
  rw [H.symbol_eq (H.conj_eq v hy), H.symbol_eq hy]
  refine congrArg _ ?_
  rw [π.map_mul, π.map_mul, mul_right_comm, ← π.map_mul, Units.mul_inv, π.map_one, one_mul]

theorem gauge_separated (u : gauge π) (hu : ∀ n, u ∈ step (h := h) (π := π) n) : u = 1 :=
  Subtype.ext (Units.ext (sub_eq_zero.1 (H.separated _ hu)))

theorem gauge_complete (s : ℕ → gauge π)
    (hs : ∀ n, s (n + 1) * (s n)⁻¹ ∈ step (h := h) (π := π) n) :
    ∃ x : gauge π, ∀ n, x * (s n)⁻¹ ∈ step (h := h) (π := π) n := by
  have quot : ∀ (u v : gauge π) (n : ℕ), u * v⁻¹ ∈ step (h := h) (π := π) n ↔
      ∃ y, (u.1 : A) - v.1 = h ^ (n + 1) * y := by
    intro u v n
    have e : (((u * v⁻¹ : gauge π).1 : Aˣ) : A) - 1 = ((u.1 : A) - v.1) * (v.1⁻¹ : Aˣ) := by
      rw [sub_mul, Units.mul_inv]; rfl
    constructor
    · rintro ⟨y, hy⟩
      refine ⟨y * v.1, ?_⟩
      rw [← mul_assoc, ← hy, e, mul_assoc, Units.inv_mul, mul_one]
    · rintro ⟨y, hy⟩
      exact ⟨y * (v.1⁻¹ : Aˣ), by rw [e, hy, mul_assoc]⟩
  obtain ⟨x, hx⟩ := H.complete (fun n => ((s n).1 : A)) fun n => (quot _ _ n).1 (hs n)
  obtain ⟨y, hy⟩ := hx 0
  have hu : IsUnit x := by
    have e : x = (s 0).1 * (1 + h * (((s 0).1⁻¹ : Aˣ) * y)) := by
      rw [mul_add, mul_one, ← mul_assoc, ← mul_assoc, ← H.central, mul_assoc h, Units.mul_inv,
        mul_one, ← sub_eq_iff_eq_add', hy, zero_add, pow_one]
    rw [e]
    exact (s 0).1.isUnit.mul (H.isUnit_one_add _)
  obtain ⟨u, rfl⟩ := hu
  have hg : u ∈ gauge π := mem_gauge.2 (by
    rw [← sub_add_cancel (u : A) (s 0).1, hy, map_add, H.map_pow_mul, zero_add]
    exact mem_gauge.1 (s 0).2)
  exact ⟨⟨u, hg⟩, fun n => (quot ⟨u, hg⟩ (s n) n).2 (hx n)⟩

end IsFormalDeformation

section Hom

variable {A B O P : Type w} [Ring A] [Ring B] [CommRing O] [CommRing P] {h : A} {k : B}
  {π : A →+* O} {ρ : B →+* P}

/-- A ring homomorphism over `f : O → P` maps gauge elements to gauge elements. -/
def gaugeMap (φ : A →+* B) (f : O →+* P) (e : ∀ x, ρ (φ x) = f (π x)) : gauge π →* gauge ρ :=
  ((Units.map φ.toMonoidHom).comp (gauge π).subtype).codRestrict _ fun u =>
    mem_gauge.2 ((e _).trans ((congrArg f (mem_gauge.1 u.2)).trans f.map_one))

theorem gaugeMap_eq (φ : A →+* B) (f : O →+* P) (e : ∀ x, ρ (φ x) = f (π x)) (hk : φ h = k)
    {n : ℕ} {u : gauge π} {y : A} (hy : (u.1 : A) - 1 = h ^ (n + 1) * y) :
    ((gaugeMap φ f e u).1 : B) - 1 = k ^ (n + 1) * φ y := by
  rw [← hk, ← map_pow, ← map_mul, ← hy, map_sub, map_one]; rfl

theorem symbol_gaugeMap (Hh : IsFormalDeformation h π) (Hk : IsFormalDeformation k ρ)
    (φ : A →+* B) (f : O →+* P) (e : ∀ x, ρ (φ x) = f (π x)) (hk : φ h = k)
    {n : ℕ} {u : gauge π} (hu : u ∈ IsFormalDeformation.step (h := h) n) :
    IsFormalDeformation.symbol k ρ n (gaugeMap φ f e u) =
      Multiplicative.ofAdd (f (Multiplicative.toAdd (IsFormalDeformation.symbol h π n u))) := by
  obtain ⟨y, hy⟩ := hu
  rw [Hk.symbol_eq (gaugeMap_eq φ f e hk hy), Hh.symbol_eq hy, e]; rfl

end Hom

/-! ### Presheaves of deformations -/

open CategoryTheory Opposite TopologicalSpace CentralExtension.Cech

universe u

variable {X : Type u} [TopologicalSpace X] {I : Type w}

/-- A formal deformation of the presheaf of commutative rings `𝒪` over the open set `V`: the
conditions are asked only over open sets inside `V`. The algebras are given on all open sets for
convenience, and this loses nothing: a deformation `A` given only inside `V` extends to every `T`
as the fibre product `𝒪(T) ×_{𝒪(T ∩ V)} A(T ∩ V)`, which is `A(T)` for `T ⊆ V`. -/
structure Deformation (𝒪 : (Opens X)ᵒᵖ ⥤ CommRingCat.{w}) (V : Opens X) where
  /-- The deformed algebras. -/
  A : (Opens X)ᵒᵖ ⥤ RingCat.{w}
  /-- The parameter. -/
  h (T : (Opens X)ᵒᵖ) : A.obj T
  /-- Reduction modulo the parameter. -/
  π (T : (Opens X)ᵒᵖ) : A.obj T →+* 𝒪.obj T
  map_h {T T' : (Opens X)ᵒᵖ} (f : T ⟶ T') : (A.map f).hom (h T) = h T'
  π_map {T T' : (Opens X)ᵒᵖ} (f : T ⟶ T') (x : A.obj T) :
    π T' ((A.map f).hom x) = (𝒪.map f).hom (π T x)
  formal {T : Opens X} (a : T ⟶ V) : IsFormalDeformation (h (op T)) (π (op T))

variable {𝒪 : (Opens X)ᵒᵖ ⥤ CommRingCat.{w}} {V : Opens X}

/-- The additive groups of `𝒪`, written multiplicatively: the layers of the gauge groups. -/
def layer (𝒪 : (Opens X)ᵒᵖ ⥤ CommRingCat.{w}) : (Opens X)ᵒᵖ ⥤ GrpCat.{w} where
  obj T := GrpCat.of (Multiplicative (𝒪.obj T))
  map f := GrpCat.ofHom (AddMonoidHom.toMultiplicative (𝒪.map f).hom.toAddMonoidHom)
  map_id T := GrpCat.hom_ext <| MonoidHom.ext fun (x : Multiplicative (𝒪.obj T)) =>
    congrArg (fun F : 𝒪.obj T ⟶ 𝒪.obj T => F.hom (Multiplicative.toAdd x)) (𝒪.map_id T)
  map_comp {T _ T'} f g := GrpCat.hom_ext <| MonoidHom.ext fun (x : Multiplicative (𝒪.obj T)) =>
    congrArg (fun F : 𝒪.obj T ⟶ 𝒪.obj T' => F.hom (Multiplicative.toAdd x)) (𝒪.map_comp f g)

/-- The presheaf of gauge groups of a deformation. -/
def Deformation.gauges (D : Deformation 𝒪 V) : (Opens X)ᵒᵖ ⥤ GrpCat.{w} where
  obj T := GrpCat.of (gauge (D.π T))
  map f := GrpCat.ofHom (gaugeMap (D.A.map f).hom (𝒪.map f).hom (D.π_map f))
  map_id T := GrpCat.hom_ext <| MonoidHom.ext fun (x : gauge (D.π T)) =>
    Subtype.ext <| Units.ext <|
      congrArg (fun F : D.A.obj T ⟶ D.A.obj T => F.hom (x.1 : D.A.obj T)) (D.A.map_id T)
  map_comp {T _ T'} f g := GrpCat.hom_ext <| MonoidHom.ext fun (x : gauge (D.π T)) =>
    Subtype.ext <| Units.ext <|
      congrArg (fun F : D.A.obj T ⟶ D.A.obj T' => F.hom (x.1 : D.A.obj T)) (D.A.map_comp f g)

/-- The ring element of a gauge element. -/
abbrev Deformation.val (D : Deformation 𝒪 V) {T : (Opens X)ᵒᵖ} (u : D.gauges.obj T) : D.A.obj T :=
  ((show gauge (D.π T) from u).1 : (D.A.obj T)ˣ)

theorem Deformation.val_injective (D : Deformation 𝒪 V) {T : (Opens X)ᵒᵖ} :
    Function.Injective (D.val (T := T)) := fun _ _ e => Subtype.ext (Units.ext e)

theorem Deformation.val_mul (D : Deformation 𝒪 V) {T : (Opens X)ᵒᵖ} (u v : D.gauges.obj T) :
    D.val (u * v) = D.val u * D.val v := rfl

theorem Deformation.val_one (D : Deformation 𝒪 V) {T : (Opens X)ᵒᵖ} :
    D.val (1 : D.gauges.obj T) = 1 := rfl

theorem Deformation.val_mul_inv (D : Deformation 𝒪 V) {T : (Opens X)ᵒᵖ} (u : D.gauges.obj T) :
    D.val u * D.val u⁻¹ = 1 := by rw [← D.val_mul, mul_inv_cancel, D.val_one]

theorem Deformation.val_inv_mul (D : Deformation 𝒪 V) {T : (Opens X)ᵒᵖ} (u : D.gauges.obj T) :
    D.val u⁻¹ * D.val u = 1 := by rw [← D.val_mul, inv_mul_cancel, D.val_one]

theorem Deformation.π_val (D : Deformation 𝒪 V) {T : (Opens X)ᵒᵖ} (u : D.gauges.obj T) :
    D.π T (D.val u) = 1 := mem_gauge.1 (show gauge (D.π T) from u).2

/-- Maps between the local deformations over the overlaps of a cover, that are the identity
modulo the parameter. -/
structure OverlapMaps (U : I → Opens X) (D : ∀ i, Deformation 𝒪 (U i)) where
  /-- The map from the `j`-th to the `i`-th algebra over `T ⊆ Uᵢ ∩ Uⱼ`. -/
  ψ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) :
    (D j).A.obj (op T) →+* (D i).A.obj (op T)
  ψ_h (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) :
    ψ i j a b ((D j).h (op T)) = (D i).h (op T)
  π_ψ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (x : (D j).A.obj (op T)) :
    (D i).π (op T) (ψ i j a b x) = (D j).π (op T) x
  map_ψ (i j : I) ⦃T T' : Opens X⦄ (f : T ⟶ T') (a : T' ⟶ U i) (b : T' ⟶ U j)
    (x : (D j).A.obj (op T')) :
    ((D i).A.map f.op).hom (ψ i j a b x) =
      ψ i j (f ≫ a) (f ≫ b) (((D j).A.map f.op).hom x)

/-- **A twisted deformation** of `𝒪` on the cover `U`: local deformations, gluing maps, and gauge
elements `g i j k` by which the gluing maps fail to compose, with the tetrahedron equation. -/
structure TwistedDeformation (U : I → Opens X) (D : ∀ i, Deformation 𝒪 (U i)) extends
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

variable {U : I → Opens X} {D : ∀ i, Deformation 𝒪 (U i)}

/-- A gluing map on gauge elements. -/
def OverlapMaps.onGauge (M : OverlapMaps U D) (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i)
    (b : T ⟶ U j) : (D j).gauges.obj (op T) →* (D i).gauges.obj (op T) :=
  gaugeMap (M.ψ i j a b) (RingHom.id _) (M.π_ψ i j a b)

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

/-- The filtration by powers of the parameter. Every layer is `𝒪`. -/
noncomputable def layered : LayeredBy G.toTwistedGluing fun _ => layer 𝒪 where
  F n i T := IsFormalDeformation.step (h := (D i).h (op T)) (π := (D i).π (op T)) n
  gr n i T := IsFormalDeformation.symbol ((D i).h (op T)) ((D i).π (op T)) n
  F_zero i T a := ((D i).formal a).step_zero
  map_mem {n i T T'} f x hx := by
    obtain ⟨y, hy⟩ := hx
    exact ⟨_, gaugeMap_eq _ _ ((D i).π_map f.op) ((D i).map_h f.op) hy⟩
  gr_map {n i T T'} f a x hx :=
    symbol_gaugeMap ((D i).formal a) ((D i).formal (f ≫ a)) _ _ ((D i).π_map f.op) ((D i).map_h f.op) hx
  gr_mul {n i T} a x y hx hy := ((D i).formal a).symbol_mul hx hy
  gr_eq_one {n i T} a x hx := ((D i).formal a).symbol_eq_one hx
  gr_surj n i T a l := ((D i).formal a).symbol_surj n l
  conj_mem {n i T} a y x hx := ((D i).formal a).conj_mem_step y hx
  gr_conj {n i T} a y x hx := ((D i).formal a).symbol_conj y hx
  φ_mem {n i j T} a b x hx := by
    obtain ⟨y, hy⟩ := hx
    exact ⟨_, gaugeMap_eq _ (RingHom.id _) (G.π_ψ i j a b) (G.ψ_h i j a b) hy⟩
  gr_φ {n i j T} a b x hx :=
    symbol_gaugeMap ((D j).formal b) ((D i).formal a) _ (RingHom.id _) (G.π_ψ i j a b)
      (G.ψ_h i j a b) hx
  complete i T a s hs := ((D i).formal a).gauge_complete s hs
  separated i T a x hx := ((D i).formal a).gauge_separated x hx

end TwistedDeformation

/-- Overlap maps that compose on the nose. -/
def OverlapMaps.IsStrict (M : OverlapMaps U D) : Prop :=
  ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k)
    (x : (D k).A.obj (op T)), M.ψ i j a b (M.ψ j k b c x) = M.ψ i k a c x

/-- Conjugation by a gauge element. -/
def Deformation.conj (D : Deformation 𝒪 V) {T : (Opens X)ᵒᵖ} (u : D.gauges.obj T) :
    D.A.obj T →+* D.A.obj T where
  toFun x := D.val u * x * D.val u⁻¹
  map_one' := by rw [mul_one, D.val_mul_inv]
  map_mul' x y := by
    calc D.val u * (x * y) * D.val u⁻¹ = D.val u * x * 1 * y * D.val u⁻¹ := by noncomm_ring
      _ = _ := by rw [← D.val_inv_mul u]; noncomm_ring
  map_zero' := by rw [mul_zero, zero_mul]
  map_add' x y := by noncomm_ring

theorem Deformation.conj_apply (D : Deformation 𝒪 V) {T : (Opens X)ᵒᵖ} (u : D.gauges.obj T)
    (x : D.A.obj T) : D.conj u x = D.val u * x * D.val u⁻¹ := rfl

/-- The overlap maps changed by a gauge cochain: `x ↦ bᵢⱼ ψᵢⱼ(x) bᵢⱼ⁻¹`. -/
def OverlapMaps.change (M : OverlapMaps U D) (b : GaugeCochain U fun i => (D i).gauges) :
    OverlapMaps U D where
  ψ i j _ p q := ((D i).conj (b.ev i j p q)).comp (M.ψ i j p q)
  ψ_h i j T p q := by
    rw [RingHom.comp_apply, M.ψ_h, Deformation.conj_apply, ← ((D i).formal p).central,
      mul_assoc, (D i).val_mul_inv, mul_one]
  π_ψ i j T p q x := by
    rw [RingHom.comp_apply, Deformation.conj_apply, map_mul, map_mul, (D i).π_val, (D i).π_val,
      one_mul, mul_one, M.π_ψ]
  map_ψ i j T T' f p q x := by
    rw [RingHom.comp_apply, RingHom.comp_apply, Deformation.conj_apply, Deformation.conj_apply,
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

/-- **A twisted deformation has a global object** (Yekutieli, Thm 7.2). If the Čech complex of
`𝒪` on `U` is contractible, some gauge change removes the twist. -/
theorem exists_untwisted (K : Contraction (layer 𝒪) U) :
    ∃ b : GaugeCochain U fun i => (D i).gauges, G.toTwistedGluing.Untwisted b :=
  G.layered.exists_untwisted
    (fun _ T x y => mul_comm (G := Multiplicative (𝒪.obj T)) x y) fun _ => K

/-- **The global object is unique up to gauge** (Yekutieli, Cor 7.5). Two gauge changes that
remove the twist are intertwined by conjugation with gauge elements `uᵢ` over the `Uᵢ`. -/
theorem exists_intertwiner (K : Contraction (layer 𝒪) U)
    (b b' : GaugeCochain U fun i => (D i).gauges)
    (hb : G.toTwistedGluing.Untwisted b)
    (hb' : G.toTwistedGluing.Untwisted b') :
    ∃ v : ∀ i, (D i).gauges.obj (op (U i)), ∀ (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i)
      (q : T ⟶ U j) (x : (D j).A.obj (op T)),
      (G.change b').ψ i j p q ((D j).conj ((D j).gauges.map q.op (v j)) x) =
        (D i).conj ((D i).gauges.map p.op (v i)) ((G.change b).ψ i j p q x) := by
  obtain ⟨v, hv⟩ := G.layered.exists_gauge
    (fun _ T x y => mul_comm (G := Multiplicative (𝒪.obj T)) x y) (fun _ => K) b b' hb hb'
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
  have Hi := (D i).formal a
  have Hj := (D j).formal b
  have key : ∀ n, ∃ y, x = (D j).h (op T) ^ n * y := by
    intro n
    induction n with
    | zero => exact ⟨x, by simp⟩
    | succ n ih =>
      obtain ⟨y, rfl⟩ := ih
      rw [map_mul, map_pow, M.ψ_h] at hx
      have h0 : M.ψ i j a b y = 0 := Hi.pow_regular n (by rw [hx, mul_zero])
      obtain ⟨z, rfl⟩ := (Hj.ker y).1 (by rw [← M.π_ψ i j a b, h0, map_zero])
      exact ⟨z, by rw [← mul_assoc, ← pow_succ]⟩
  exact Hj.separated x fun n => key (n + 1)

theorem IsStrict.ψ_self {M : OverlapMaps U D} (hM : M.IsStrict) (i : I) ⦃T : Opens X⦄
    (a : T ⟶ U i) (x : (D i).A.obj (op T)) : M.ψ i i a a x = x :=
  M.ψ_injective i i a a (hM i i i a a a x)

/-- Sections over `T` of the glued algebra: families of sections over the `T ∩ Uᵢ` that the
overlap maps match. -/
def sections (T : Opens X) : Subring (∀ i, (D i).A.obj (op (T ⊓ U i))) where
  carrier := {s | ∀ (i j : I) ⦃V : Opens X⦄ (a : V ⟶ T ⊓ U i) (b : V ⟶ T ⊓ U j),
    ((D i).A.map a.op).hom (s i) = M.ψ i j (a ≫ homOfLE inf_le_right) (b ≫ homOfLE inf_le_right)
      (((D j).A.map b.op).hom (s j))}
  one_mem' := fun i j V a b => by simp
  mul_mem' := fun {s t} hs ht i j V a b => by
    rw [Pi.mul_apply, Pi.mul_apply, map_mul, map_mul, map_mul, hs i j a b, ht i j a b]
  zero_mem' := fun i j V a b => by simp
  add_mem' := fun {s t} hs ht i j V a b => by
    rw [Pi.add_apply, Pi.add_apply, map_add, map_add, map_add, hs i j a b, ht i j a b]
  neg_mem' := fun {s} hs i j V a b => by
    rw [Pi.neg_apply, Pi.neg_apply, map_neg, map_neg, map_neg, hs i j a b]

/-- **The local objects glue.** Over an open set inside `Uₖ`, the glued algebra is the `k`-th
local algebra. -/
noncomputable def sectionsEquiv {M : OverlapMaps U D} (hM : M.IsStrict) (k : I) {T : Opens X}
    (a : T ⟶ U k) : M.sections T ≃+* (D k).A.obj (op T) :=
  RingEquiv.ofBijective
    ((((D k).A.map (homOfLE (le_inf le_rfl (leOfHom a))).op).hom.comp
      (Pi.evalRingHom _ k)).comp (M.sections T).subtype) <| by
    have loc : ∀ (s : M.sections T) (i : I), s.1 i = M.ψ i k (homOfLE inf_le_right)
        (homOfLE inf_le_left ≫ a) (((D k).A.map (homOfLE (inf_le_left : T ⊓ U i ≤ T)).op).hom
          (((D k).A.map (homOfLE (le_inf le_rfl (leOfHom a))).op).hom (s.1 k))) := by
      intro s i
      have h := s.2 i k (𝟙 _) (homOfLE (le_inf inf_le_left (inf_le_left.trans (leOfHom a))))
      rw [op_id, CategoryTheory.Functor.map_id] at h
      refine h.trans ?_
      rw [← RingCat.comp_apply, ← Functor.map_comp]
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
        rw [M.map_ψ, M.map_ψ, hM, ← RingCat.comp_apply, ← RingCat.comp_apply, ← Functor.map_comp,
          ← Functor.map_comp]
        rfl
      · change ((D k).A.map _).hom (M.ψ k k _ _ _) = x
        rw [M.map_ψ, ← RingCat.comp_apply, ← Functor.map_comp]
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
