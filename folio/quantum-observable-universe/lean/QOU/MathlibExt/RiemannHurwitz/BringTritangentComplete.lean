/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringTritangentOrbits
import QOU.MathlibExt.BringGenus.Coordinate
import QOU.MathlibExt.RiemannHurwitz.BringThetaOrbits

/-!
# Bring's curve has exactly 120 tritangent planes

`BringTritangentPlanes.tritangent_planes` lists 120 planes that touch Bring's curve in three points. This file proves that there are no
others, over every field of characteristic zero that contains the roots of `X³ + 2X² + 3X + 4` (`tritangent_complete`,
`tritangents_eq`). It also proves that the planes correspond to the odd theta characteristics (`IsBring.tritangent_theta`).

**Why.** A plane meets the curve in six points with multiplicity. If it touches the curve at three different points, then its section is
`2 D`, where `D` is the sum of these points. So the class of `D` is a theta characteristic, and it is odd, because `D ≥ 0`. An odd class
contains only one divisor `D ≥ 0`, and the plane is determined by its section. So different planes have different classes. There are 120 odd
classes, so there are at most 120 planes.

**Why a field.** The points of contact are points of projective space, as in `BringTritangentPlanes`. The count of the theta characteristics
is made on the curve over an algebraically closed field. The theorem for a smaller field follows, because a plane over the smaller field is
determined by its extension.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Proposition 5.6 and Corollary 5.7.
-- Ref: [edge-1981] Edge, Tritangent planes of Bring's curve, J. London Math. Soc. 23 (1981).
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000

open Equiv SymmetricFive BringWeierstrassPoints BringCyclicFixedPoints

namespace BringTritangentPlanes

/-- The plane `Σ lₖ xₖ = 0` contains the tangent line of Bring's curve at the three different points `[w 0]`, `[w 1]`, `[w 2]`. -/
structure Touches {K : Type*} [Field K] (l : Fin 5 → K) (w : Fin 3 → Fin 5 → K) : Prop where
  ne : ¬ ∃ m, ∀ k, l k = m
  onBring : ∀ i, OnBring (w i)
  ne_zero : ∀ i, w i ≠ 0
  tangent : ∀ i, TangentAt l (w i)
  distinct : ∀ i j (c : K), (∀ k, w i k = c * w j k) → i = j

theorem IsTritangent.touches {K : Type*} [Field K] {l : Fin 5 → K} {w : Fin 3 → Fin 5 → K} (h : IsTritangent l w) : Touches l w :=
  ⟨h.ne, h.onBring, h.ne_zero, h.tangent, h.distinct⟩

/-- A plane contains the tangent line at `p` when its coefficients are the values of a polynomial of degree at most 2 at the coordinates
of `p`. -/
theorem TangentAt.exists_coeff {K : Type*} [Field K] {l p : Fin 5 → K} (h : TangentAt l p) :
    ∃ a b c : K, ∀ i, l i = a + b * p i + c * p i ^ 2 := by
  let f : (Fin 5 → K) → Module.Dual K (Fin 5 → K) := fun a => Fintype.linearCombination K a
  have hf : ∀ a x, f a x = ∑ k, a k * x k := fun a x => by
    simp only [f, Fintype.linearCombination_apply, smul_eq_mul, mul_comm]
  have h1 := mem_span_of_iInf_ker_le_ker (L := ![f fun _ => 1, f p, f fun k => p k ^ 2]) (K := f l) fun x hx => by
    simp only [Submodule.mem_iInf, Fin.forall_fin_succ, LinearMap.mem_ker] at hx ⊢
    rw [hf]
    refine h x ?_ ?_ ?_
    · have : f (fun _ => 1) x = 0 := hx.1; rw [hf] at this; simpa using this
    · have : f p x = 0 := hx.2.1; rw [hf] at this; exact this
    · have : f (fun k => p k ^ 2) x = 0 := hx.2.2.1; rw [hf] at this; exact this
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun K).1 h1
  refine ⟨c 0, c 1, c 2, fun i => ?_⟩
  have h2 := congrArg (fun g : Module.Dual K (Fin 5 → K) => g (Pi.single i 1)) hc
  simp only [Fin.sum_univ_three, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul] at h2
  rw [show (![f fun _ => 1, f p, f fun k => p k ^ 2] : Fin 3 → _) 0 = f fun _ => 1 from rfl,
    show (![f fun _ => 1, f p, f fun k => p k ^ 2] : Fin 3 → _) 1 = f p from rfl,
    show (![f fun _ => 1, f p, f fun k => p k ^ 2] : Fin 3 → _) 2 = f fun k => p k ^ 2 from rfl, hf, hf, hf, hf] at h2
  simp only [Pi.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true] at h2
  exact h2.symm

/-- The planes that touch the curve at three points of `K`, as sets of points. -/
def tritangents (K : Type*) [Field K] : Set (Set (Fin 5 → K)) := {p | ∃ l w, Touches l w ∧ plane l = p}

/-- The 120 planes of `BringTritangentPlanes.tritangent_planes`. -/
def knownPlanes {K : Type*} [Field K] (α β γ : K) : Set (Set (Fin 5 → K)) :=
  orbit (planeOne β γ) ∪ orbit (planeOne γ α) ∪ orbit (planeOne α β) ∪ orbit (planeTwo α β γ)

theorem knownPlanes_spec {K : Type*} [Field K] [CharZero K] {α β γ : K} (hR : IsRoots 1 α β γ) {u v : K} (huv : u + v = 1)
    (huv' : u * v = 4) : (knownPlanes α β γ).ncard = 120 ∧ knownPlanes α β γ ⊆ tritangents K := by
  obtain ⟨h1, h2, -, -, -, -, h3⟩ := tritangent_planes (K := K) (by norm_num) hR huv huv'
  refine ⟨h3, ?_⟩
  rintro _ (((⟨τ, rfl⟩ | ⟨τ, rfl⟩) | ⟨τ, rfl⟩) | ⟨τ, rfl⟩)
  · obtain ⟨w, hw, -⟩ := h1 (planeOne β γ) (by simp) τ
    exact ⟨_, w, hw.touches, rfl⟩
  · obtain ⟨w, hw, -⟩ := h1 (planeOne γ α) (by simp) τ
    exact ⟨_, w, hw.touches, rfl⟩
  · obtain ⟨w, hw, -⟩ := h1 (planeOne α β) (by simp) τ
    exact ⟨_, w, hw.touches, rfl⟩
  · obtain ⟨w, hw, -⟩ := h2 τ
    exact ⟨_, w, hw.touches, rfl⟩

end BringTritangentPlanes

namespace RiemannRoch

open BringTritangentPlanes

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E] {z : Fin 5 → E}

/-- A plane that touches the curve at three points meets it in twice the sum of these points. -/
theorem IsBring.section_of_touches (hz : IsBring k z) {K : curvePoints k E →₀ ℤ} (hK : IsCoordinateDivisor z K) {l : Fin 5 → k}
    {w : Fin 3 → Fin 5 → k} (h : Touches l w) :
    ∃ P : Fin 3 → curvePoints k E, Function.Injective P ∧ (∀ i, HasPoint (P i).1 z (w i)) ∧
      IsSection z K ((2 : ℤ) • ∑ i, Finsupp.single (P i) (1 : ℤ)) l := by
  choose P hP using fun i => exists_hasPoint hz (h.ne_zero i) (h.onBring i)
  have hinj : Function.Injective P := fun i j e => by
    obtain ⟨c, -, hc⟩ := (e ▸ hP j : HasPoint (P i).1 z (w j)).unique (P i).2.1 (P i).2.2.2 (hP i) (h.ne_zero j) (h.ne_zero i)
    exact h.distinct i j c hc
  exact ⟨P, hinj, hP, section_of_three hK (fun h0 => h.ne (hz.form_eq_zero h0)) hinj fun i => by
    obtain ⟨a, b, c, ha⟩ := (h.tangent i).exists_coeff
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

end RiemannRoch

namespace BringTritangentPlanes

open RiemannRoch

/-- **Bring's curve has no other tritangent planes.** Let `α`, `β`, `γ` be the roots of `X³ + 2X² + 3X + 4` in a field `F` of
characteristic zero. A plane that contains the tangent line of the curve at three different points is one of the 120 planes `β xᵢ = γ xⱼ`,
`γ xᵢ = α xⱼ`, `α xᵢ = β xⱼ` and `h(α) xᵢ + h(β) xⱼ + h(γ) xₖ = 0` with `h(X) = (X - 1)(X + 4)`.

The orbits of these planes, and which points of contact are Weierstrass points, are in `tritangent_planes`.

Cited result: s40879-023-00706-0#proposition:5.6 -/
theorem tritangent_complete {F : Type*} [Field F] [CharZero F] {α β γ : F} (hR : IsRoots 1 α β γ) {l : Fin 5 → F} {w : Fin 3 → Fin 5 → F}
    (h : Touches l w) : plane l ∈ knownPlanes α β γ := by
  let k := AlgebraicClosure F
  let f : F →+* k := algebraMap F k
  have hR' : IsRoots 1 (f α) (f β) (f γ) :=
    ⟨by simpa using congrArg f hR.e1, by simpa using congrArg f hR.e2, by simpa using congrArg f hR.e3⟩
  -- the plane over the algebraic closure
  have hB : ∀ {x : Fin 5 → F}, OnBring x → OnBring (f ∘ x) := fun {x} hx =>
    ⟨by simpa using congrArg f hx.1, by simpa using congrArg f hx.2.1, by simpa using congrArg f hx.2.2⟩
  have h' : Touches (f ∘ l) fun i => f ∘ w i := by
    refine ⟨fun ⟨m, hm⟩ => h.ne ⟨l 0, fun i => f.injective ((hm i).trans (hm 0).symm)⟩, fun i => hB (h.onBring i),
      fun i h0 => h.ne_zero i (funext fun j => f.injective ((congrFun h0 j).trans (map_zero f).symm)), fun i x h0 h1 h2 => ?_,
      fun i j c hc => ?_⟩
    · obtain ⟨a, b, c, ha⟩ := (h.tangent i).exists_coeff
      have h3 : ∀ j, (f ∘ l) j * x j = f a * x j + f b * ((f ∘ w i) j * x j) + f c * ((f ∘ w i) j ^ 2 * x j) := fun j => by
        simp only [Function.comp_apply, ha, map_add, map_mul, map_pow]; ring
      rw [Finset.sum_congr rfl fun j _ => h3 j, Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
        ← Finset.mul_sum, h0, h1, h2, mul_zero, mul_zero, mul_zero, add_zero, add_zero]
    · obtain ⟨m, hm⟩ := Function.ne_iff.1 (h.ne_zero j)
      have hm' : f (w j m) ≠ 0 := (map_ne_zero f).2 hm
      have hc' : c = f (w i m / w j m) := by
        rw [map_div₀, eq_div_iff hm']; exact (hc m).symm
      exact h.distinct i j (w i m / w j m) fun n => f.injective (by rw [map_mul, ← hc']; exact hc n)
  -- there are no other planes over the algebraic closure
  obtain ⟨E, _, _, z, hz⟩ := exists_isBring k
  obtain ⟨K, hc, hd, hns, -, hdiv⟩ := exists_coordinate_divisor hz
  have hK : IsCoordinateDivisor z K := ⟨hd, fun ν => (hns ν).1, fun ν => (hns ν).2, hdiv⟩
  have h120 := (hz.tritangent_theta hc hK).1
  obtain ⟨h1, h2⟩ := knownPlanes_subset hR'
  have h3 : knownPlanes (f α) (f β) (f γ) = tritangents k :=
    Set.eq_of_subset_of_ncard_le h2 (by rw [h120, h1]) (Set.finite_of_ncard_ne_zero (by rw [h120]; norm_num))
  have h4 : plane (f ∘ l) ∈ knownPlanes (f α) (f β) (f γ) := h3 ▸ ⟨_, _, h', rfl⟩
  -- back to the field `F`
  have hp : ∀ {a b : Fin 5 → F}, plane (f ∘ a) = plane (f ∘ b) → plane a = plane b := fun {a b} e => by
    have key : ∀ (a x : Fin 5 → F), x ∈ plane a ↔ f ∘ x ∈ plane (f ∘ a) := fun a x => by
      refine and_congr ?_ ?_ <;> rw [← map_eq_zero_iff f f.injective] <;> simp
    exact Set.ext fun x => by rw [key, key, e]
  have h1' : ∀ (a b : F) (τ : Perm (Fin 5)), (fun i => planeOne (f a) (f b) (τ i)) = f ∘ fun i => planeOne a b (τ i) := fun a b τ => by
    have : planeOne (f a) (f b) = f ∘ planeOne a b := by funext i; fin_cases i <;> simp [planeOne]
    rw [this]; rfl
  have h2' : ∀ τ : Perm (Fin 5), (fun i => planeTwo (f α) (f β) (f γ) (τ i)) = f ∘ fun i => planeTwo α β γ (τ i) := fun τ => by
    have : planeTwo (f α) (f β) (f γ) = f ∘ planeTwo α β γ := by funext i; fin_cases i <;> simp [planeTwo, show f 4 = 4 from map_ofNat f 4]
    rw [this]; rfl
  rcases h4 with ((⟨τ, e⟩ | ⟨τ, e⟩) | ⟨τ, e⟩) | ⟨τ, e⟩
  · exact .inl (.inl (.inl ⟨τ, hp (by rw [← h1']; exact e)⟩))
  · exact .inl (.inl (.inr ⟨τ, hp (by rw [← h1']; exact e)⟩))
  · exact .inl (.inr ⟨τ, hp (by rw [← h1']; exact e)⟩)
  · exact .inr ⟨τ, hp (by rw [← h2']; exact e)⟩

/-- **The tritangent planes of Bring's curve are the 120 known ones**, over every field of characteristic zero that contains the roots
`α`, `β`, `γ` of `X³ + 2X² + 3X + 4` and the roots `u`, `v` of `X² - X + 4`. -/
theorem tritangents_eq {F : Type*} [Field F] [CharZero F] {α β γ : F} (hR : IsRoots 1 α β γ) {u v : F} (huv : u + v = 1)
    (huv' : u * v = 4) : tritangents F = knownPlanes α β γ ∧ (tritangents F).ncard = 120 := by
  obtain ⟨h1, h2⟩ := knownPlanes_spec hR huv huv'
  have h : tritangents F = knownPlanes α β γ :=
    Set.Subset.antisymm (by rintro _ ⟨l, w, hw, rfl⟩; exact tritangent_complete hR hw) h2
  exact ⟨h, h ▸ h1⟩

end BringTritangentPlanes
