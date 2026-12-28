/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringTritangentOrbits
import QOU.MathlibExt.BringGenus.Coordinate
import QOU.MathlibExt.RiemannHurwitz.BringThetaOrbits

/-!
# Bring's curve has exactly 120 tritangent planes

`BringTritangentPlanes.tritangent_planes` lists 120 planes that touch Bring's curve in three points. This file proves that there are no
others, over every integral domain of characteristic zero that contains the roots of `X³ + 2X² + 3X + 4` (`tritangent_complete`,
`tritangents_eq`). It also proves that the planes correspond to the odd theta characteristics (`IsBring.tritangent_theta`).

**Why.** A plane meets the curve in six points with multiplicity. If it touches the curve at three different points, then its section is
`2 D`, where `D` is the sum of these points. So the class of `D` is a theta characteristic, and it is odd, because `D ≥ 0`. An odd class
contains only one divisor `D ≥ 0`, and the plane is determined by its section. So different planes have different classes. There are 120 odd
classes, so there are at most 120 planes.

**The base ring.** The planes and their points of contact are given by vectors over a domain `A`. Two vectors give the same point when their
`2 × 2` minors vanish, so no quotient is needed. The count of the theta characteristics is made on the curve over an algebraically closed
field, and a function field is a field by definition; this part has the field binders `k` and `E`. The theorem over `A` follows, because a
plane over `A` is determined by its extension, and denominators can be cleared in the points of contact.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Proposition 5.6 and Corollary 5.7.
-- Ref: [edge-1981] Edge, Tritangent planes of Bring's curve, J. London Math. Soc. 23 (1981).
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000

open Equiv SymmetricFive BringWeierstrassPoints BringCyclicFixedPoints

namespace BringTritangentPlanes

/-- The plane `Σ lₖ xₖ = 0` contains the tangent line of Bring's curve at the three different points `[w 0]`, `[w 1]`, `[w 2]`. -/
structure Touches {A : Type*} [CommRing A] (l : Fin 5 → A) (w : Fin 3 → Fin 5 → A) : Prop where
  ne : ¬ ∃ m, ∀ k, l k = m
  onBring : ∀ i, OnBring (w i)
  ne_zero : ∀ i, w i ≠ 0
  tangent : ∀ i, TangentAt l (w i)
  distinct : ∀ i j, (∀ m n, w i m * w j n = w i n * w j m) → i = j

theorem Touches.eq_of_smul {A : Type*} [CommRing A] {l : Fin 5 → A} {w : Fin 3 → Fin 5 → A} (h : Touches l w) (i j : Fin 3) (c : A)
    (hc : ∀ k, w i k = c * w j k) : i = j := h.distinct i j fun m n => by rw [hc, hc]; ring

/-- The planes that touch the curve at three points over `A`, as sets of points. -/
def tritangents (A : Type*) [CommRing A] : Set (Set (Fin 5 → A)) := {p | ∃ l w, Touches l w ∧ plane l = p}

/-- The 120 planes of `BringTritangentPlanes.tritangent_planes`. -/
def knownPlanes {A : Type*} [CommRing A] (α β γ : A) : Set (Set (Fin 5 → A)) :=
  orbit (planeOne β γ) ∪ orbit (planeOne γ α) ∪ orbit (planeOne α β) ∪ orbit (planeTwo α β γ)

section General

variable {A : Type*} [CommRing A]

/-- A plane that touches the curve at three points does so over every larger field, if the coefficients condition holds there. -/
theorem Touches.map {k : Type*} [CommRing k] (f : A →+* k) (hf : Function.Injective f) {l : Fin 5 → A} {w : Fin 3 → Fin 5 → A}
    (h : Touches l w) (ht : ∀ i, TangentAt (f ∘ l) (f ∘ w i)) : Touches (f ∘ l) fun i => f ∘ w i :=
  ⟨fun ⟨m, hm⟩ => h.ne ⟨l 0, fun i => hf ((hm i).trans (hm 0).symm)⟩,
    fun i => ⟨by simpa using congrArg f (h.onBring i).1, by simpa using congrArg f (h.onBring i).2.1,
      by simpa using congrArg f (h.onBring i).2.2⟩,
    fun i h0 => h.ne_zero i (funext fun j => hf ((congrFun h0 j).trans (map_zero f).symm)), ht,
    fun i j hij => h.distinct i j fun m n => hf (by simpa using hij m n)⟩

theorem isRoots_map {k : Type*} [CommRing k] (f : A →+* k) {α β γ : A} (hR : IsRoots 1 α β γ) : IsRoots 1 (f α) (f β) (f γ) :=
  ⟨by simpa [show f 2 = 2 from map_ofNat f 2] using congrArg f hR.e1, by simpa [show f 3 = 3 from map_ofNat f 3] using congrArg f hR.e2,
    by simpa [show f 4 = 4 from map_ofNat f 4] using congrArg f hR.e3⟩

theorem mem_plane_map {k : Type*} [CommRing k] (f : A →+* k) (hf : Function.Injective f) (a x : Fin 5 → A) :
    x ∈ plane a ↔ f ∘ x ∈ plane (f ∘ a) := by
  refine and_congr ?_ ?_ <;> rw [← map_eq_zero_iff f hf] <;> simp

/-- The known planes are the restrictions of the known planes over a larger ring. -/
theorem knownPlanes_map {k : Type*} [CommRing k] (f : A →+* k) (hf : Function.Injective f) (α β γ : A) :
    knownPlanes α β γ = (fun p => {x : Fin 5 → A | f ∘ x ∈ p}) '' knownPlanes (f α) (f β) (f γ) := by
  have h1 : ∀ a b : A, (fun p => {x : Fin 5 → A | f ∘ x ∈ p}) '' orbit (planeOne (f a) (f b)) = orbit (planeOne a b) := fun a b => by
    have h : planeOne (f a) (f b) = f ∘ planeOne a b := by funext i; fin_cases i <;> simp [planeOne]
    rw [orbit, orbit, h, ← Set.range_comp]
    exact congrArg Set.range (funext fun τ => Set.ext fun x => (mem_plane_map f hf (fun k => planeOne a b (τ k)) x).symm)
  have h2 : (fun p => {x : Fin 5 → A | f ∘ x ∈ p}) '' orbit (planeTwo (f α) (f β) (f γ)) = orbit (planeTwo α β γ) := by
    have h : planeTwo (f α) (f β) (f γ) = f ∘ planeTwo α β γ := by
      funext i; fin_cases i <;> simp [planeTwo, show f 4 = 4 from map_ofNat f 4]
    rw [orbit, orbit, h, ← Set.range_comp]
    exact congrArg Set.range (funext fun τ => Set.ext fun x => (mem_plane_map f hf (fun k => planeTwo α β γ (τ k)) x).symm)
  rw [knownPlanes, knownPlanes, Set.image_union, Set.image_union, Set.image_union, h1, h1, h1, h2]

theorem tangentAt_of_coeff {l p : Fin 5 → A} {a b c : A} (h : ∀ i, l i = a + b * p i + c * p i ^ 2) : TangentAt l p := fun x h0 h1 h2 => by
  have h3 : ∀ j, l j * x j = a * x j + b * (p j * x j) + c * (p j ^ 2 * x j) := fun j => by rw [h]; ring
  rw [Finset.sum_congr rfl fun j _ => h3 j, Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
    ← Finset.mul_sum, h0, h1, h2, mul_zero, mul_zero, mul_zero, add_zero, add_zero]

end General

end BringTritangentPlanes

namespace RiemannRoch

open BringTritangentPlanes

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E] {z : Fin 5 → E}

section Elementary

omit [IsAlgClosed k]

omit [CharZero k] in
theorem touches_of_isTritangent {l : Fin 5 → k} {w : Fin 3 → Fin 5 → k} (h : IsTritangent l w) : Touches l w := by
  refine ⟨h.ne, h.onBring, h.ne_zero, h.tangent, fun i j hij => ?_⟩
  obtain ⟨m, hm⟩ := Function.ne_iff.1 (h.ne_zero j)
  have hm' : w j m ≠ 0 := hm
  refine h.distinct i j (w i m / w j m) fun n => ?_
  rw [div_mul_eq_mul_div, eq_div_iff hm', hij n m]

omit [CharZero k] in
/-- A plane contains the tangent line at `p` when its coefficients are the values of a polynomial of degree at most 2 at the coordinates
of `p`. -/
theorem exists_coeff {l p : Fin 5 → k} (h : TangentAt l p) :
    ∃ a b c : k, ∀ i, l i = a + b * p i + c * p i ^ 2 := by
  let f : (Fin 5 → k) → Module.Dual k (Fin 5 → k) := fun a => Fintype.linearCombination k a
  have hf : ∀ a x, f a x = ∑ m, a m * x m := fun a x => by
    simp only [f, Fintype.linearCombination_apply, smul_eq_mul, mul_comm]
  have h1 := mem_span_of_iInf_ker_le_ker (L := ![f fun _ => 1, f p, f fun m => p m ^ 2]) (K := f l) fun x hx => by
    simp only [Submodule.mem_iInf, Fin.forall_fin_succ, LinearMap.mem_ker] at hx ⊢
    rw [hf]
    refine h x ?_ ?_ ?_
    · have : f (fun _ => 1) x = 0 := hx.1; rw [hf] at this; simpa using this
    · have : f p x = 0 := hx.2.1; rw [hf] at this; exact this
    · have : f (fun m => p m ^ 2) x = 0 := hx.2.2.1; rw [hf] at this; exact this
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun k).1 h1
  refine ⟨c 0, c 1, c 2, fun i => ?_⟩
  have h2 := congrArg (fun g : Module.Dual k (Fin 5 → k) => g (Pi.single i 1)) hc
  simp only [Fin.sum_univ_three, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul] at h2
  rw [show (![f fun _ => 1, f p, f fun m => p m ^ 2] : Fin 3 → _) 0 = f fun _ => 1 from rfl,
    show (![f fun _ => 1, f p, f fun m => p m ^ 2] : Fin 3 → _) 1 = f p from rfl,
    show (![f fun _ => 1, f p, f fun m => p m ^ 2] : Fin 3 → _) 2 = f fun m => p m ^ 2 from rfl, hf, hf, hf, hf] at h2
  simp only [Pi.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true] at h2
  exact h2.symm

theorem knownPlanes_spec {α β γ : k} (hR : IsRoots 1 α β γ) {u v : k} (huv : u + v = 1)
    (huv' : u * v = 4) : (knownPlanes α β γ).ncard = 120 ∧ knownPlanes α β γ ⊆ tritangents k := by
  obtain ⟨h1, h2, -, -, -, -, h3⟩ := tritangent_planes (K := k) (by norm_num) hR huv huv'
  refine ⟨h3, ?_⟩
  rintro _ (((⟨τ, rfl⟩ | ⟨τ, rfl⟩) | ⟨τ, rfl⟩) | ⟨τ, rfl⟩)
  · obtain ⟨w, hw, -⟩ := h1 (planeOne β γ) (by simp) τ
    exact ⟨_, w, touches_of_isTritangent hw, rfl⟩
  · obtain ⟨w, hw, -⟩ := h1 (planeOne γ α) (by simp) τ
    exact ⟨_, w, touches_of_isTritangent hw, rfl⟩
  · obtain ⟨w, hw, -⟩ := h1 (planeOne α β) (by simp) τ
    exact ⟨_, w, touches_of_isTritangent hw, rfl⟩
  · obtain ⟨w, hw, -⟩ := h2 τ
    exact ⟨_, w, touches_of_isTritangent hw, rfl⟩

omit [CharZero k] in
/-- A plane that contains the tangent line at `p` contains the one at `d p`. -/
theorem tangentAt_smul {l p : Fin 5 → k} (h : TangentAt l p) {d : k} (hd : d ≠ 0) : TangentAt l fun i => d * p i := fun x h0 h1 h2 => by
  refine h x h0 ((mul_eq_zero.1 ?_).resolve_left hd) ((mul_eq_zero.1 ?_).resolve_left (pow_ne_zero 2 hd))
  · rw [Finset.mul_sum, ← h1]; exact Finset.sum_congr rfl fun i _ => by ring
  · rw [Finset.mul_sum, ← h2]; exact Finset.sum_congr rfl fun i _ => by ring

omit [CharZero k] in
/-- Over a field, tangency is given by the coefficients, so a ring homomorphism preserves it. -/
theorem tangentAt_map {L : Type*} [CommRing L] (g : k →+* L) {l p : Fin 5 → k} (h : TangentAt l p) : TangentAt (g ∘ l) (g ∘ p) := by
  obtain ⟨a, b, c, ha⟩ := exists_coeff h
  exact tangentAt_of_coeff (a := g a) (b := g b) (c := g c) fun j => by simp [ha j]

end Elementary

/-- A plane that touches the curve at three points meets it in twice the sum of these points. -/
theorem IsBring.section_of_touches (hz : IsBring k z) {K : curvePoints k E →₀ ℤ} (hK : IsCoordinateDivisor z K) {l : Fin 5 → k}
    {w : Fin 3 → Fin 5 → k} (h : Touches l w) :
    ∃ P : Fin 3 → curvePoints k E, Function.Injective P ∧ (∀ i, HasPoint (P i).1 z (w i)) ∧
      IsSection z K ((2 : ℤ) • ∑ i, Finsupp.single (P i) (1 : ℤ)) l := by
  choose P hP using fun i => exists_hasPoint hz (h.ne_zero i) (h.onBring i)
  have hinj : Function.Injective P := fun i j e => by
    obtain ⟨c, -, hc⟩ := (e ▸ hP j : HasPoint (P i).1 z (w j)).unique (P i).2.1 (P i).2.2.2 (hP i) (h.ne_zero j) (h.ne_zero i)
    exact h.eq_of_smul i j c hc
  exact ⟨P, hinj, hP, section_of_three hK (fun h0 => h.ne (hz.form_eq_zero h0)) hinj fun i => by
    obtain ⟨a, b, c, ha⟩ := exists_coeff (h.tangent i)
    exact tangent_near hz hK (h.ne_zero i) (h.onBring i) (hP i) ha⟩

/-- Half the section of a plane that touches the curve at three points is an effective theta characteristic. -/
theorem IsBring.exists_half_section (hz : IsBring k z) {K : curvePoints k E →₀ ℤ} (hK : IsCoordinateDivisor z K) {l : Fin 5 → k}
    {w : Fin 3 → Fin 5 → k} (h : Touches l w) :
    ∃ D : curvePoints k E →₀ ℤ, (∀ ν, 0 ≤ D ν) ∧ IsSection z K ((2 : ℤ) • D) l ∧ (2 : ℤ) • divCl D = divCl K := by
  obtain ⟨P, -, -, hS⟩ := hz.section_of_touches hK h
  refine ⟨_, fun ν => ?_, hS, two_smul_divCl.2 (mem_principal.2 ⟨form z l, hS.1, fun ν => ?_⟩)⟩
  · rw [Finsupp.finset_sum_apply]
    exact Finset.sum_nonneg fun i _ => Finsupp.single_nonneg.2 zero_le_one ν
  · rw [Finsupp.sub_apply, hS.2 ν]; ring

omit [IsAlgClosed k] in
/-- A plane has only one section. -/
theorem IsBring.section_eq (hz : IsBring k z) {K : curvePoints k E →₀ ℤ} {l l' : Fin 5 → k} (hl : ¬ ∃ m, ∀ i, l i = m)
    (h : plane l = plane l') {S S' : curvePoints k E →₀ ℤ} (hS : IsSection z K S l) (hS' : IsSection z K S' l') : S = S' := by
  obtain ⟨a, m, ham⟩ := exists_of_plane_eq hl h
  have hf : form z l' = algebraMap k E a * form z l := by
    have h1 := (onBring_of_isBring hz).1
    simp only [form, ham, map_add, map_mul, add_mul, Finset.sum_add_distrib, ← Finset.mul_sum, h1, mul_zero, add_zero, mul_assoc]
  have ha : algebraMap k E a ≠ 0 := fun h0 => hS'.1 (by rw [hf, h0, zero_mul])
  refine Finsupp.ext fun ν => ?_
  rw [hS.2 ν, hS'.2 ν, hf, ν.2.1.mul _ _ ha hS.1, ν.2.2.2 a ((_root_.map_ne_zero _).1 ha), zero_add]

/-- A plane is determined by its section. -/
theorem plane_eq_of_section (hz : IsBring k z) {K S : curvePoints k E →₀ ℤ} {l l' : Fin 5 → k} (hl : ¬ ∃ m, ∀ i, l i = m)
    (h : IsSection z K S l) (h' : IsSection z K S l') : plane l = plane l' := by
  obtain ⟨c, d, hcd⟩ := hz.section_unique h h'
  have hc0 : c ≠ 0 := fun h0 => hl ⟨d, fun i => by rw [hcd, h0, zero_mul, zero_add]⟩
  refine Set.ext fun x => and_congr_right fun hx => ?_
  have h4 : ∑ i, l i * x i = c * ∑ i, l' i * x i := by
    simp only [hcd, add_mul, Finset.sum_add_distrib, ← Finset.mul_sum, hx, mul_zero, add_zero, mul_assoc]
  rw [h4, mul_eq_zero, or_iff_right hc0]

/-- Over an algebraically closed field the known planes are 120 of the tritangent planes. -/
theorem knownPlanes_subset {α β γ : k} (hR : IsRoots 1 α β γ) : (knownPlanes α β γ).ncard = 120 ∧ knownPlanes α β γ ⊆ tritangents k := by
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq (-15 : k) (n := 2) (by norm_num)
  exact knownPlanes_spec hR (u := (1 + s) / 2) (v := (1 - s) / 2) (by ring) (by linear_combination -hs / 4)

/-- **The tritangent planes of Bring's curve correspond to its odd theta characteristics.** The class of half the section is a bijection
from the planes that touch the curve at three different points onto the 120 classes `x` with `2 x = [K]` and `dim L(x)` odd. -/
theorem IsBring.tritangent_theta (hz : IsBring k z) {K : curvePoints k E →₀ ℤ} (hc : IsCanonicalDivisor k 4 K)
    (hK : IsCoordinateDivisor z K) :
    (tritangents k).ncard = 120 ∧ ∃ t : Set (Fin 5 → k) → DivCl k E,
      Set.BijOn t (tritangents k)
        {x : DivCl k E | (2 : ℤ) • x = divCl K ∧ ∃ D, divCl D = x ∧ Odd (Module.finrank k (riemannSpace D))} ∧
      ∀ l D, (∃ w, Touches l w) → IsSection z K ((2 : ℤ) • D) l → t (plane l) = divCl D := by
  -- the class depends only on the plane
  have ht : ∀ p : Set (Fin 5 → k), ∃ x : DivCl k E, ∀ l D, (∃ w, Touches l w) → plane l = p → IsSection z K ((2 : ℤ) • D) l →
      x = divCl D := fun p => by
    by_cases h : ∃ l D, (∃ w, Touches l w) ∧ plane l = p ∧ IsSection z K ((2 : ℤ) • D) l
    · obtain ⟨l, D, ⟨w, hw⟩, h1, h2⟩ := h
      refine ⟨divCl D, fun l' D' _ h1' h2' => congrArg divCl ?_⟩
      have h3 := hz.section_eq hw.ne (h1.trans h1'.symm) h2 h2'
      refine Finsupp.ext fun ν => ?_
      have h4 := DFunLike.congr_fun h3 ν
      rw [Finsupp.smul_apply, Finsupp.smul_apply, smul_eq_mul, smul_eq_mul] at h4
      omega
    · exact ⟨0, fun l D h1 h2 h3 => (h ⟨l, D, h1, h2, h3⟩).elim⟩
  choose t ht using ht
  set T := {x : DivCl k E | (2 : ℤ) • x = divCl K ∧ ∃ D, divCl D = x ∧ Odd (Module.finrank k (riemannSpace D))} with hT
  have hT1 : T.ncard = 120 := (hz.theta_count hc).1
  have hTf : T.Finite := Set.finite_of_ncard_ne_zero (by rw [hT1]; norm_num)
  have hmaps : Set.MapsTo t (tritangents k) T := by
    rintro _ ⟨l, w, hw, rfl⟩
    obtain ⟨D, h1, h2, h3⟩ := hz.exists_half_section hK hw
    rw [ht _ l D ⟨w, hw⟩ rfl h2]
    exact ⟨h3, D, rfl, by rw [(hz.finrank_theta hc hK h3).1 ⟨D, h1, rfl⟩]; exact odd_one⟩
  have hinj : Set.InjOn t (tritangents k) := by
    rintro _ ⟨l, w, hw, rfl⟩ _ ⟨l', w', hw', rfl⟩ h
    obtain ⟨D, h1, h2, h3⟩ := hz.exists_half_section hK hw
    obtain ⟨D', h1', h2', h3'⟩ := hz.exists_half_section hK hw'
    rw [ht _ l D ⟨w, hw⟩ rfl h2, ht _ l' D' ⟨w', hw'⟩ rfl h2'] at h
    obtain rfl := hz.effective_unique hc hK h1 h1' h h3'
    exact plane_eq_of_section hz hw.ne h2 h2'
  obtain ⟨α, β, γ, hR⟩ := exists_isRoots (k := k)
  obtain ⟨h1, h2⟩ := knownPlanes_subset hR
  have hf : (tritangents k).Finite := Set.Finite.of_injOn hmaps hinj hTf
  have h120 : (tritangents k).ncard = 120 :=
    le_antisymm (hT1 ▸ Set.ncard_le_ncard_of_injOn t hmaps hinj hTf) (h1 ▸ Set.ncard_le_ncard h2 hf)
  refine ⟨h120, t, ⟨hmaps, hinj, ?_⟩, fun l D hl hD => ht _ l D hl rfl hD⟩
  have h3 : t '' tritangents k = T := Set.eq_of_subset_of_ncard_le hmaps.image_subset (by rw [Set.ncard_image_of_injOn hinj, h120, hT1]) hTf
  exact h3.symm.subset

/-- **A plane whose section is even is a tritangent plane.** If the section of a plane is `2 D`, then the plane touches the curve at three
different points. So no plane touches Bring's curve twice at one point. -/
theorem IsBring.mem_tritangents (hz : IsBring k z) {K : curvePoints k E →₀ ℤ} (hc : IsCanonicalDivisor k 4 K) (hK : IsCoordinateDivisor z K)
    {l : Fin 5 → k} {D : curvePoints k E →₀ ℤ} (hD : IsSection z K ((2 : ℤ) • D) l) : plane l ∈ tritangents k := by
  obtain ⟨-, t, ht, h⟩ := hz.tritangent_theta hc hK
  have h0 : ∀ ν, 0 ≤ D ν := fun ν => by
    have h1 : Near ν.1 (-K ν) (form z l) := Near.sum ν.2.1 _ _ fun i _ => by
      simpa using Near.mul ν.2.1 (Near.const ν.2.1 ν.2.2.2 (l i)) (hK.near ν i)
    have h2 := h1.resolve_left hD.1
    have := hD.2 ν
    rw [Finsupp.smul_apply, smul_eq_mul] at this
    omega
  have h1 : (2 : ℤ) • divCl D = divCl K := two_smul_divCl.2 (mem_principal.2 ⟨form z l, hD.1, fun ν => by
    rw [Finsupp.sub_apply, hD.2 ν]; ring⟩)
  obtain ⟨_, ⟨l', w, hw, rfl⟩, h2⟩ := ht.surjOn
    ⟨h1, D, rfl, by rw [(hz.finrank_theta hc hK h1).1 ⟨D, h0, rfl⟩]; exact odd_one⟩
  obtain ⟨D', h1', h2', h3'⟩ := hz.exists_half_section hK hw
  rw [h l' D' ⟨w, hw⟩ h2'] at h2
  obtain rfl := hz.effective_unique hc hK h1' h0 h2 h1
  exact ⟨l', w, hw, plane_eq_of_section hz hw.ne h2' hD⟩

/-- A plane over a subring of an algebraically closed field that touches the curve at three points of the field is a known plane. -/
theorem mem_knownPlanes_of_closed {A : Type*} [CommRing A] (f : A →+* k) (hf : Function.Injective f) {α β γ : A} (hR : IsRoots 1 α β γ)
    {l : Fin 5 → A} {w : Fin 3 → Fin 5 → k} (h : Touches (f ∘ l) w) : plane l ∈ knownPlanes α β γ := by
  obtain ⟨E, _, _, z, hz⟩ := exists_isBring k
  obtain ⟨K, hc, hd, hns, -, hdiv⟩ := exists_coordinate_divisor hz
  have hK : IsCoordinateDivisor z K := ⟨hd, fun ν => (hns ν).1, fun ν => (hns ν).2, hdiv⟩
  have h120 := (hz.tritangent_theta hc hK).1
  obtain ⟨h1, h2⟩ := knownPlanes_subset (isRoots_map f hR)
  have h3 : knownPlanes (f α) (f β) (f γ) = tritangents k :=
    Set.eq_of_subset_of_ncard_le h2 (by rw [h120, h1]) (Set.finite_of_ncard_ne_zero (by rw [h120]; norm_num))
  rw [knownPlanes_map f hf]
  exact ⟨plane (f ∘ l), h3 ▸ ⟨_, _, h, rfl⟩, Set.ext fun x => (mem_plane_map f hf l x).symm⟩

section Domain

variable {A : Type*} [CommRing A] [IsDomain A]

/-- Clearing the denominators of a vector over the field of fractions. -/
theorem _root_.BringTritangentPlanes.exists_clear (x : Fin 5 → FractionRing A) :
    ∃ (d : FractionRing A) (y : Fin 5 → A), d ≠ 0 ∧ ∀ i, algebraMap A (FractionRing A) (y i) = d * x i := by
  obtain ⟨b, hb⟩ := IsLocalization.exist_integer_multiples_of_finite (nonZeroDivisors A) x
  choose y hy using hb
  exact ⟨algebraMap A _ b, y, by simp, fun i => by rw [hy i, Algebra.smul_def]⟩

/-- Tangency over a domain is tangency over its field of fractions. -/
theorem _root_.BringTritangentPlanes.tangentAt_fraction {l p : Fin 5 → A} (h : TangentAt l p) :
    TangentAt (algebraMap A (FractionRing A) ∘ l) (algebraMap A (FractionRing A) ∘ p) := fun x h0 h1 h2 => by
  set f := algebraMap A (FractionRing A) with hf
  have hinj : Function.Injective f := IsFractionRing.injective A (FractionRing A)
  obtain ⟨d, y, hd, hy⟩ := exists_clear x
  have key : ∀ m : Fin 5 → A, ∑ i, f (m i) * x i = 0 ↔ ∑ i, m i * y i = 0 := fun m => by
    rw [← map_eq_zero_iff f hinj, map_sum, ← mul_eq_zero_iff_left (M₀ := FractionRing A) hd, Finset.mul_sum]
    refine Eq.congr_left (Finset.sum_congr rfl fun i _ => ?_)
    rw [map_mul, hy]; ring
  refine (key l).2 (h y ?_ ((key p).1 h1) ?_)
  · simpa using (key fun _ => 1).1 (by simp [h0])
  · exact (key fun i => p i ^ 2).1 (by simpa using h2)

/-- A domain embeds in an algebraically closed field over which its tangent lines remain tangent lines. -/
theorem _root_.BringTritangentPlanes.exists_closed (A : Type*) [CommRing A] [IsDomain A] : ∃ f : A →+* AlgebraicClosure (FractionRing A), Function.Injective f ∧
    ∀ {l p : Fin 5 → A}, TangentAt l p → TangentAt (f ∘ l) (f ∘ p) := by
  refine ⟨(algebraMap (FractionRing A) (AlgebraicClosure (FractionRing A))).comp (algebraMap A (FractionRing A)),
    (algebraMap (FractionRing A) _).injective.comp (IsFractionRing.injective A (FractionRing A)), fun {l p} h => ?_⟩
  exact tangentAt_map (algebraMap (FractionRing A) (AlgebraicClosure (FractionRing A))) (tangentAt_fraction h)

variable [CharZero A]

/-- **Bring's curve has no other tritangent planes.** Let `α`, `β`, `γ` be the roots of `X³ + 2X² + 3X + 4` in an integral domain `A` of
characteristic zero. A plane that contains the tangent line of the curve at three different points is one of the 120 planes `β xᵢ = γ xⱼ`,
`γ xᵢ = α xⱼ`, `α xᵢ = β xⱼ` and `h(α) xᵢ + h(β) xⱼ + h(γ) xₖ = 0` with `h(X) = (X - 1)(X + 4)`.

The orbits of these planes, and which points of contact are Weierstrass points, are in `tritangent_planes`.

Cited result: s40879-023-00706-0#proposition:5.6 -/
theorem _root_.BringTritangentPlanes.tritangent_complete {α β γ : A} (hR : IsRoots 1 α β γ) {l : Fin 5 → A} {w : Fin 3 → Fin 5 → A} (h : Touches l w) :
    plane l ∈ knownPlanes α β γ := by
  haveI : CharZero (FractionRing A) := charZero_of_injective_algebraMap (IsFractionRing.injective A (FractionRing A))
  obtain ⟨f, hf, ht⟩ := exists_closed A
  exact mem_knownPlanes_of_closed f hf hR (h.map f hf fun i => ht (h.tangent i))

/-- **The tritangent planes of Bring's curve are the 120 known ones**, over every integral domain of characteristic zero that contains the
roots `α`, `β`, `γ` of `X³ + 2X² + 3X + 4` and the roots `u`, `v` of `X² - X + 4`. -/
theorem _root_.BringTritangentPlanes.tritangents_eq {α β γ : A} (hR : IsRoots 1 α β γ) {u v : A} (huv : u + v = 1) (huv' : u * v = 4) :
    tritangents A = knownPlanes α β γ ∧ (tritangents A).ncard = 120 := by
  set f := algebraMap A (FractionRing A) with hfd
  have hf : Function.Injective f := IsFractionRing.injective A (FractionRing A)
  haveI : CharZero (FractionRing A) := charZero_of_injective_algebraMap hf
  obtain ⟨h1, h2⟩ := knownPlanes_spec (isRoots_map f hR) (u := f u) (v := f v) (by rw [← map_add, huv, map_one])
    (by rw [← map_mul, huv', map_ofNat])
  -- every known plane is the plane of a form over `A`
  have hform : ∀ p ∈ knownPlanes (f α) (f β) (f γ), ∃ l : Fin 5 → A, p = plane (f ∘ l) := by
    have e1 : ∀ a b : A, planeOne (f a) (f b) = f ∘ planeOne a b := fun a b => by funext i; fin_cases i <;> simp [planeOne]
    have e2 : planeTwo (f α) (f β) (f γ) = f ∘ planeTwo α β γ := by
      funext i; fin_cases i <;> simp [planeTwo, show f 4 = 4 from map_ofNat f 4]
    rintro _ (((⟨τ, rfl⟩ | ⟨τ, rfl⟩) | ⟨τ, rfl⟩) | ⟨τ, rfl⟩)
    · exact ⟨fun k => planeOne β γ (τ k), by simp only [e1]; rfl⟩
    · exact ⟨fun k => planeOne γ α (τ k), by simp only [e1]; rfl⟩
    · exact ⟨fun k => planeOne α β (τ k), by simp only [e1]; rfl⟩
    · exact ⟨fun k => planeTwo α β γ (τ k), by simp only [e2]; rfl⟩
  have hres : ∀ l : Fin 5 → A, {x : Fin 5 → A | f ∘ x ∈ plane (f ∘ l)} = plane l := fun l =>
    Set.ext fun x => (mem_plane_map f hf l x).symm
  -- a plane over the field of fractions is determined by its points over `A`
  have hinj : Set.InjOn (fun p : Set (Fin 5 → FractionRing A) => {x : Fin 5 → A | f ∘ x ∈ p}) (knownPlanes (f α) (f β) (f γ)) := by
    intro p hp p' hp' e
    obtain ⟨l, rfl⟩ := hform p hp
    obtain ⟨l', rfl⟩ := hform p' hp'
    refine Set.ext fun x => ?_
    obtain ⟨d, y, hd, hy⟩ := exists_clear x
    have key : ∀ l : Fin 5 → A, x ∈ plane (f ∘ l) ↔ f ∘ y ∈ plane (f ∘ l) := fun l => by
      have e1 : ∑ i, (f ∘ y) i = d * ∑ i, x i := by rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => hy i
      have e2 : ∑ i, (f ∘ l) i * (f ∘ y) i = d * ∑ i, (f ∘ l) i * x i := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => by rw [show (f ∘ y) i = d * x i from hy i]; ring
      show _ ∧ _ ↔ _ ∧ _
      rw [e1, e2, mul_eq_zero, mul_eq_zero, or_iff_right hd, or_iff_right hd]
    rw [key, key]
    exact Set.ext_iff.1 e y
  have h3 : knownPlanes α β γ ⊆ tritangents A := by
    rw [knownPlanes_map f hf]
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨l, rfl⟩ := hform p hp
    obtain ⟨l', w, hw, he⟩ := h2 hp
    choose d y hd hy using fun i => exists_clear (w i)
    have hy' : ∀ i, f ∘ y i = fun j => d i * w i j := fun i => funext (hy i)
    -- the form `l` touches the curve at the same points
    have ht : ∀ i, TangentAt (f ∘ l) (w i) := fun i x a0 a1 a2 =>
      ((he ▸ (⟨a0, hw.tangent i x a0 a1 a2⟩ : x ∈ plane l') : x ∈ plane (f ∘ l))).2
    refine ⟨l, y, ⟨?_, fun i => ⟨hf ?_, hf ?_, hf ?_⟩, fun i h0 => ?_, fun i x a0 a1 a2 => hf ?_, fun i j hij => ?_⟩, (hres l).symm⟩
    · rintro ⟨m, hm⟩
      -- a constant form gives the whole space `Σ xₖ = 0`
      refine hw.ne ⟨l' 0, fun k => ?_⟩
      have h5 : (Pi.single k 1 - Pi.single 0 1 : Fin 5 → FractionRing A) ∈ plane (f ∘ l) := by
        refine ⟨by simp, ?_⟩
        simp only [Function.comp_apply, hm]
        rw [← Finset.mul_sum]; simp
      have h6 := (he.symm ▸ h5 : (Pi.single k 1 - Pi.single 0 1 : Fin 5 → FractionRing A) ∈ plane l').2
      simpa [mul_sub, Pi.single_apply, sub_eq_zero] using h6
    · rw [map_sum, map_zero, Finset.sum_congr rfl fun j _ => hy i j, ← Finset.mul_sum, (hw.onBring i).1, mul_zero]
    · rw [map_sum, map_zero, Finset.sum_congr rfl fun j _ => (by rw [map_pow, hy i j, mul_pow] : f (y i j ^ 2) = d i ^ 2 * w i j ^ 2),
        ← Finset.mul_sum, (hw.onBring i).2.1, mul_zero]
    · rw [map_sum, map_zero, Finset.sum_congr rfl fun j _ => (by rw [map_pow, hy i j, mul_pow] : f (y i j ^ 3) = d i ^ 3 * w i j ^ 3),
        ← Finset.mul_sum, (hw.onBring i).2.2, mul_zero]
    · refine hw.ne_zero i (funext fun j => ?_)
      have := hy i j
      rw [h0, Pi.zero_apply, map_zero] at this
      exact ((mul_eq_zero.1 this.symm).resolve_left (hd i))
    · have h5 := hy' i ▸ tangentAt_smul (ht i) (hd i)
      have h6 := h5 (f ∘ x) (by simpa using congrArg f a0) (by simpa using congrArg f a1) (by simpa using congrArg f a2)
      simpa using h6
    · refine hw.distinct i j fun m n => ?_
      have h5 := congrArg f (hij m n)
      rw [map_mul, map_mul, hy, hy, hy, hy] at h5
      refine mul_left_cancel₀ (mul_ne_zero (hd i) (hd j)) ?_
      linear_combination h5
  have h4 : tritangents A = knownPlanes α β γ :=
    Set.Subset.antisymm (by rintro _ ⟨l, w, hw, rfl⟩; exact tritangent_complete hR hw) h3
  exact ⟨h4, by rw [h4, knownPlanes_map f hf, Set.ncard_image_of_injOn hinj, h1]⟩

end Domain

/-- **The 120 tritangent planes of Bring's curve**, every item of the page: over an integral domain of characteristic zero with the roots of
`X³ + 2X² + 3X + 4` there are no others, with the roots of `X² - X + 4` there are 120; over a field they form four orbits under `S₅`, and
their points of contact that are Weierstrass points are counted; over an algebraically closed field the section of a tritangent plane is
twice the sum of its three points of contact, the classes of these sums are the odd theta characteristics, and every plane whose section is
`2 D` is tritangent, so `D` is a sum of three different points. -/
theorem _root_.BringTritangentPlanes.tritangent_every_item :
    (∀ {A : Type*} [CommRing A] [IsDomain A] [CharZero A] {α β γ : A}, IsRoots 1 α β γ →
      (∀ l w, Touches l w → plane l ∈ knownPlanes α β γ) ∧
      ∀ u v : A, u + v = 1 → u * v = 4 → tritangents A = knownPlanes α β γ ∧ (tritangents A).ncard = 120) ∧
    (∀ {A : Type*} [CommRing A] [CharZero A] (hA : IsField A) {α β γ : A}, IsRoots 1 α β γ → ∀ u v : A, u + v = 1 → u * v = 4 →
      letI := hA.toField
      (∀ l ∈ ({planeOne β γ, planeOne γ α, planeOne α β} : Set (Fin 5 → A)), ∀ τ : Perm (Fin 5),
        ∃ w, IsTritangent (fun k => l (τ k)) w ∧ ∀ i, IsHyperflex (w i)) ∧
      (∀ τ : Perm (Fin 5), ∃ w, IsTritangent (fun k => planeTwo α β γ (τ k)) w ∧ ∃! i, IsHyperflex (w i)) ∧
      (orbit (planeOne β γ)).ncard = 20 ∧ (orbit (planeOne γ α)).ncard = 20 ∧
      (orbit (planeOne α β)).ncard = 20 ∧ (orbit (planeTwo α β γ)).ncard = 60) ∧
    ∀ (_ : IsBring k z) (K : curvePoints k E →₀ ℤ), IsCanonicalDivisor k 4 K → IsCoordinateDivisor z K →
      (∀ l w, Touches l w → ∃ P : Fin 3 → curvePoints k E, Function.Injective P ∧ (∀ i, HasPoint (P i).1 z (w i)) ∧
        IsSection z K ((2 : ℤ) • ∑ i, Finsupp.single (P i) (1 : ℤ)) l) ∧
      ((tritangents k).ncard = 120 ∧ ∃ t : Set (Fin 5 → k) → DivCl k E,
        Set.BijOn t (tritangents k)
          {x : DivCl k E | (2 : ℤ) • x = divCl K ∧ ∃ D, divCl D = x ∧ Odd (Module.finrank k (riemannSpace D))} ∧
        ∀ l D, (∃ w, Touches l w) → IsSection z K ((2 : ℤ) • D) l → t (plane l) = divCl D) ∧
      ∀ (l : Fin 5 → k) (D : curvePoints k E →₀ ℤ), IsSection z K ((2 : ℤ) • D) l → plane l ∈ tritangents k ∧
        ∃ P : Fin 3 → curvePoints k E, Function.Injective P ∧ D = ∑ i, Finsupp.single (P i) (1 : ℤ) := by
  refine ⟨fun hR => ⟨fun _ _ h => tritangent_complete hR h, fun u v h1 h2 => tritangents_eq hR h1 h2⟩, fun hA _ _ _ hR u v h1 h2 => ?_,
    fun hz K hc hK => ⟨fun _ _ h => hz.section_of_touches hK h, hz.tritangent_theta hc hK, fun l D hD => ?_⟩⟩
  · letI := hA.toField
    obtain ⟨a, b, c, d, e, f, -⟩ := tritangent_planes (by norm_num) hR h1 h2
    exact ⟨a, b, c, d, e, f⟩
  · have hm := hz.mem_tritangents hc hK hD
    refine ⟨hm, ?_⟩
    obtain ⟨l', w, hw, he⟩ := hm
    obtain ⟨P, hP, -, hS⟩ := hz.section_of_touches hK hw
    refine ⟨P, hP, ?_⟩
    have h2 := hz.section_eq hw.ne he hS hD
    refine Finsupp.ext fun ν => ?_
    have := DFunLike.congr_fun h2 ν
    rw [Finsupp.smul_apply, Finsupp.smul_apply, smul_eq_mul, smul_eq_mul] at this
    omega

end RiemannRoch
