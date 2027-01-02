import MathlibExt.BringTritangentPlanes

/-!
# The `S₅`-orbits of the 120 tritangent planes of Bring's curve

`BringTritangentPlanes` finds four tritangent planes. Here `S₅` acts on them by permuting the
coordinates. The four orbits have 20, 20, 20 and 60 elements and are disjoint
(`tritangent_planes`).

## Why a field

Two planes are the same when their linear forms are proportional up to a multiple of `Σ xₖ`, and
the factor is a quotient of coefficients. Over a domain that is not a field it need not exist, so
the statement needs `K` to be a field.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §5.2.
-/

set_option autoImplicit false

namespace BringTritangentPlanes

open Equiv Finset BringCyclicFixedPoints BringWeierstrassPoints

private theorem perm_apply_inv_self' {α : Type*} (σ : Equiv.Perm α) (x : α) : σ (σ⁻¹ x) = x :=
  σ.apply_symm_apply x

variable {K : Type*} [Field K]

/-- The plane `Σ lₖ xₖ = 0` in `{Σ xₖ = 0}`, as a set of vectors. -/
def plane {K : Type*} [CommRing K] (l : Fin 5 → K) : Set (Fin 5 → K) := {x | ∑ k, x k = 0 ∧ ∑ k, l k * x k = 0}

/-- Two forms that give the same plane differ by a scalar and a multiple of `Σ xₖ`. -/
theorem exists_of_plane_eq {l l' : Fin 5 → K} (hl : ¬ ∃ m, ∀ k, l k = m)
    (h : plane l = plane l') : ∃ a m : K, ∀ k, l' k = a * l k + m := by
  obtain ⟨j, hj⟩ : ∃ j, l j ≠ l 0 := by
    by_contra hn
    push_neg at hn
    exact hl ⟨l 0, hn⟩
  have hd : l j - l 0 ≠ 0 := sub_ne_zero.2 hj
  have key : ∀ (m : Fin 5 → K) (k : Fin 5) (a b c : K),
      ∑ i, m i * ((Pi.single 0 a + Pi.single j b + Pi.single k c : Fin 5 → K) i) =
        m 0 * a + m j * b + m k * c := fun m k a b c => by
    simp only [Pi.add_apply, mul_add, sum_add_distrib, Pi.single_apply, mul_ite, mul_zero,
      sum_ite_eq', mem_univ, if_true]
  refine ⟨(l' j - l' 0) / (l j - l 0), l' 0 - (l' j - l' 0) / (l j - l 0) * l 0, fun k => ?_⟩
  have hx : (Pi.single 0 (l j - l k) + Pi.single j (l k - l 0) + Pi.single k (l 0 - l j) :
      Fin 5 → K) ∈ plane l := by
    refine ⟨?_, ?_⟩
    · have := key 1 k (l j - l k) (l k - l 0) (l 0 - l j)
      simp only [Pi.one_apply, one_mul] at this
      rw [this]; ring
    · rw [key]; ring
  rw [h] at hx
  have := hx.2
  rw [key] at this
  have hr : (l' j - l' 0) / (l j - l 0) * (l j - l 0) = l' j - l' 0 := div_mul_cancel₀ _ hd
  apply mul_right_cancel₀ hd
  linear_combination -this - (l k - l 0) * hr

/-- The position of the coefficients of `planeOne`. -/
def slotOne : Fin 5 → Fin 3 := ![0, 0, 0, 1, 2]

/-- The coefficients of `planeOne`. -/
def valuesOne (β γ : K) : Fin 3 → K := ![0, β, -γ]

/-- The coefficients of `planeTwo`. -/
def valuesTwo (α β γ : K) : Fin 4 → K :=
  ![0, (α - 1) * (α + 4), (β - 1) * (β + 4), (γ - 1) * (γ + 4)]

theorem planeOne_eq (β γ : K) (k : Fin 5) : planeOne β γ k = valuesOne β γ (slotOne k) := by
  fin_cases k <;> rfl

theorem planeTwo_eq (α β γ : K) (k : Fin 5) :
    planeTwo α β γ k = valuesTwo α β γ (slot k) := by
  fin_cases k <;> rfl

set_option maxRecDepth 100000 in
theorem card_slotOne :
    (univ.image fun (τ : Perm (Fin 5)) (k : Fin 5) => slotOne (τ k)).card = 20 := by
  decide +kernel

theorem slotOne_eq : ∀ i, slotOne i = 0 ↔ i = 0 ∨ i = 1 ∨ i = 2 := by decide

theorem slot_eq : ∀ i, slot i = 0 ↔ i = 0 ∨ i = 1 := by decide

/-- Two permutations have a common place among the first three. -/
theorem exists_common (τ τ' : Perm (Fin 5)) : ∃ k, slotOne (τ k) = 0 ∧ slotOne (τ' k) = 0 := by
  have : ∀ σ : Perm (Fin 5), ∃ k, slotOne k = 0 ∧ slotOne (σ k) = 0 := by decide +kernel
  obtain ⟨k, h1, h2⟩ := this (τ' * τ⁻¹)
  exact ⟨τ⁻¹ k, by simpa using h1, h2⟩

/-- Three different places cannot have the same coefficient in `planeTwo`. -/
theorem slot_three : ∀ i j k : Fin 5, i ≠ j → i ≠ k → j ≠ k → slot i = slot j → slot i = slot k →
    False := by decide

variable (h30 : (30 : K) ≠ 0) {α β γ : K} (h : IsRoots 1 α β γ)
include h30 h

theorem planeOne_ne (τ : Perm (Fin 5)) : ¬ ∃ m, ∀ k, planeOne β γ (τ k) = m :=
  ((isTritangent_planeOne h30 h (root_ne h30 (IsRoots.rotate (IsRoots.rotate h))).1.isUnit).comp τ).ne

theorem valuesOne_injective : Function.Injective (valuesOne β γ) := by
  obtain ⟨b0, -⟩ := root_ne h30 (IsRoots.rotate h)
  obtain ⟨c0, -⟩ := root_ne h30 (IsRoots.rotate (IsRoots.rotate h))
  obtain ⟨-, r, s⟩ := IsRoots.root h
  have n : β ≠ -γ := fun e => root_ne h30 h |>.1 (by
    have a : α = -2 := by linear_combination h.e1 - e
    have := (IsRoots.root h).1
    rw [a] at this
    exact absurd (by linear_combination -this) (two_ne h30))
  have key : ∀ i j : Fin 3, i < j → valuesOne β γ i ≠ valuesOne β γ j := by
    intro i j hij
    match i, j, hij with
    | 0, 1, _ => exact b0.symm
    | 0, 2, _ => exact (neg_ne_zero.2 c0).symm
    | 1, 2, _ => exact n
    | 0, 0, g => exact absurd g (by decide)
    | 1, 0, g => exact absurd g (by decide)
    | 1, 1, g => exact absurd g (by decide)
    | 2, 0, g => exact absurd g (by decide)
    | 2, 1, g => exact absurd g (by decide)
    | 2, 2, g => exact absurd g (by decide)
  intro i j e
  rcases lt_trichotomy i j with g | g | g
  · exact (key i j g e).elim
  · exact g
  · exact (key j i g e.symm).elim

theorem valuesTwo_injective : Function.Injective (valuesTwo α β γ) := by
  obtain ⟨n1, n2, n3⟩ := h.ne (ten_ne h30) one_ne_zero
  have z : ∀ {α β γ : K}, IsRoots 1 α β γ → (α - 1) * (α + 4) ≠ 0 := fun {α β γ} h => by
    refine mul_ne_zero (sub_ne_zero.2 (root_ne h30 h).2) fun e => ?_
    have a : α = -4 := by linear_combination e
    have := (IsRoots.root h).1
    rw [a] at this
    exact mul_ne_zero (four_ne h30) (ten_ne h30) (by linear_combination -this)
  have d : ∀ {α β γ : K}, IsRoots 1 α β γ → α ≠ β →
      (α - 1) * (α + 4) ≠ (β - 1) * (β + 4) := fun {α β γ} h n e => by
    have : (α - β) * (α + β + 3) = 0 := by linear_combination e
    have c : γ = 1 := by
      linear_combination h.e1 - (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 n)
    exact (root_ne h30 (IsRoots.rotate (IsRoots.rotate h))).2 c
  have key : ∀ i j : Fin 4, i < j → valuesTwo α β γ i ≠ valuesTwo α β γ j := by
    intro i j hij
    match i, j, hij with
    | 0, 1, _ => exact (z h).symm
    | 0, 2, _ => exact (z (IsRoots.rotate h)).symm
    | 0, 3, _ => exact (z (IsRoots.rotate (IsRoots.rotate h))).symm
    | 1, 2, _ => exact d h n1
    | 1, 3, _ => exact fun e => d (IsRoots.rotate (IsRoots.rotate h)) n2.symm e.symm
    | 2, 3, _ => exact d (IsRoots.rotate h) n3
    | 0, 0, g => exact absurd g (by decide)
    | 1, 0, g => exact absurd g (by decide)
    | 1, 1, g => exact absurd g (by decide)
    | 2, 0, g => exact absurd g (by decide)
    | 2, 1, g => exact absurd g (by decide)
    | 2, 2, g => exact absurd g (by decide)
    | 3, 0, g => exact absurd g (by decide)
    | 3, 1, g => exact absurd g (by decide)
    | 3, 2, g => exact absurd g (by decide)
    | 3, 3, g => exact absurd g (by decide)
  intro i j e
  rcases lt_trichotomy i j with g | g | g
  · exact (key i j g e).elim
  · exact g
  · exact (key j i g e.symm).elim

/-- Equal planes of the first kind have proportional forms. -/
theorem planeOne_scale {β' γ' : K} {τ τ' : Perm (Fin 5)}
    (e : plane (fun k => planeOne β γ (τ k)) = plane fun k => planeOne β' γ' (τ' k)) :
    ∃ a, ∀ k, planeOne β' γ' (τ' k) = a * planeOne β γ (τ k) := by
  obtain ⟨a, m, ham⟩ := exists_of_plane_eq (planeOne_ne h30 h τ) e
  obtain ⟨k, h1, h2⟩ := exists_common τ τ'
  have := ham k
  rw [planeOne_eq, planeOne_eq, h1, h2] at this
  have m0 : m = 0 := by
    have t : (0 : K) = a * 0 + m := this
    linear_combination -t
  exact ⟨a, fun k => by rw [ham k, m0, add_zero]⟩

theorem planeOne_iff (τ τ' : Perm (Fin 5)) :
    plane (fun k => planeOne β γ (τ k)) = plane (fun k => planeOne β γ (τ' k)) ↔
      (fun k => slotOne (τ k)) = fun k => slotOne (τ' k) := by
  constructor
  · intro e
    obtain ⟨a, ha⟩ := planeOne_scale h30 h e
    have hs : β - γ = a * (β - γ) := by
      have hsum : ∑ k, planeOne β γ k = β - γ := by
        simp [Fin.sum_univ_five, planeOne, sub_eq_add_neg]
      have s := Finset.sum_congr rfl fun k (_ : k ∈ univ) => ha k
      rw [← mul_sum, Equiv.sum_comp τ', Equiv.sum_comp τ, hsum] at s
      exact s
    have a1 : a = 1 := mul_right_cancel₀
      (sub_ne_zero.2 (h.ne (ten_ne h30) one_ne_zero).2.2) (by rw [← hs, one_mul])
    funext k
    have := ha k
    rw [a1, one_mul, planeOne_eq, planeOne_eq] at this
    exact (valuesOne_injective h30 h this).symm
  · intro e
    congr 1
    funext k
    rw [planeOne_eq, planeOne_eq, congrFun e k]

theorem planeTwo_iff (τ τ' : Perm (Fin 5)) :
    plane (fun k => planeTwo α β γ (τ k)) = plane (fun k => planeTwo α β γ (τ' k)) ↔
      (fun k => slot (τ k)) = fun k => slot (τ' k) := by
  constructor
  · intro e
    have ne : ¬ ∃ m, ∀ k, planeTwo α β γ (τ k) = m := fun ⟨m, hm⟩ => by
      have := (hm (τ⁻¹ 0)).trans (hm (τ⁻¹ 2)).symm
      rw [planeTwo_eq, planeTwo_eq, perm_apply_inv_self', perm_apply_inv_self'] at this
      exact absurd (valuesTwo_injective h30 h this) (by decide)
    obtain ⟨a, m, ham⟩ := exists_of_plane_eq ne e
    have hi := valuesTwo_injective h30 h
    have z : valuesTwo α β γ (slot (τ' (τ⁻¹ 0))) = m := by
      have := ham (τ⁻¹ 0)
      rw [planeTwo_eq, planeTwo_eq, perm_apply_inv_self'] at this
      have t : _ = a * 0 + m := this
      rw [t, mul_zero, zero_add]
    have z' : valuesTwo α β γ (slot (τ' (τ⁻¹ 1))) = m := by
      have := ham (τ⁻¹ 1)
      rw [planeTwo_eq, planeTwo_eq, perm_apply_inv_self'] at this
      have t : _ = a * 0 + m := this
      rw [t, mul_zero, zero_add]
    have s0 := slot_pair _ _ (τ'.injective.ne (τ⁻¹.injective.ne (by decide : (0 : Fin 5) ≠ 1)))
      (hi (z.trans z'.symm))
    rw [s0] at z
    have m0 : m = 0 := z.symm
    have hs : (-20 : K) = a * -20 := by
      have hsum : ∑ k, planeTwo α β γ k = -20 := by
        rw [← (IsRoots.identities h).2.2.2.2.2]
        simp [Fin.sum_univ_five, planeTwo]
      have s := Finset.sum_congr rfl fun k (_ : k ∈ univ) => ham k
      simp only [m0, add_zero] at s
      rw [← mul_sum, Equiv.sum_comp τ', Equiv.sum_comp τ, hsum] at s
      exact s
    have n20 : (-20 : K) ≠ 0 := fun e => mul_ne_zero (two_ne h30) (ten_ne h30) (by
      linear_combination -e)
    have a1 : a = 1 := mul_right_cancel₀ n20 (by rw [← hs, one_mul])
    funext k
    have := ham k
    rw [a1, one_mul, m0, add_zero, planeTwo_eq, planeTwo_eq] at this
    exact (hi this).symm
  · intro e
    congr 1
    funext k
    rw [planeTwo_eq, planeTwo_eq, congrFun e k]

/-- Planes of the first kind for two different choices of the roots are different. -/
theorem planeOne_ne_rotate (τ τ' : Perm (Fin 5)) :
    plane (fun k => planeOne β γ (τ k)) ≠ plane fun k => planeOne γ α (τ' k) := by
  intro e
  obtain ⟨a, ha⟩ := planeOne_scale h30 h e
  obtain ⟨n1, n2, n3⟩ := h.ne (ten_ne h30) one_ne_zero
  obtain ⟨a0, -⟩ := root_ne h30 h
  obtain ⟨b0, -⟩ := root_ne h30 (IsRoots.rotate h)
  obtain ⟨c0, -⟩ := root_ne h30 (IsRoots.rotate (IsRoots.rotate h))
  have hs : γ - α = a * (β - γ) := by
    have hsum : ∀ x y : K, ∑ k, planeOne x y k = x - y := fun x y => by
      simp [Fin.sum_univ_five, planeOne, sub_eq_add_neg]
    have s := Finset.sum_congr rfl fun k (_ : k ∈ univ) => ha k
    rw [← mul_sum, Equiv.sum_comp τ', Equiv.sum_comp τ, hsum, hsum] at s
    exact s
  have hq : γ ^ 2 + α ^ 2 = a ^ 2 * (β ^ 2 + γ ^ 2) := by
    have hsum : ∀ x y : K, ∑ k, planeOne x y k ^ 2 = x ^ 2 + y ^ 2 := fun x y => by
      simp [Fin.sum_univ_five, planeOne]
    have s := Finset.sum_congr rfl fun k (_ : k ∈ univ) => congrArg (· ^ 2) (ha k)
    simp only [mul_pow] at s
    rw [← mul_sum, Equiv.sum_comp τ' fun k => planeOne γ α k ^ 2,
      Equiv.sum_comp τ fun k => planeOne β γ k ^ 2, hsum, hsum] at s
    exact s
  have hp : α = a ^ 2 * β := by
    apply mul_left_cancel₀ (mul_ne_zero (two_ne h30) c0)
    linear_combination hq - (γ - α + a * (β - γ)) * hs
  have hm : (γ - a * β) * (γ * (1 + a)) = 0 := by linear_combination γ * hs + γ * hp
  rcases mul_eq_zero.1 hm with g | g
  · have r := (IsRoots.root h).2.2
    have t : γ ^ 3 = -4 := by linear_combination γ * (γ + a * β) * g - β * γ * hp + h.e3
    have t' : 2 * γ = -3 := by
      apply mul_left_cancel₀ c0
      linear_combination r - t
    exact five_ne h30 (by
      linear_combination 8 * t - (4 * γ ^ 2 - 6 * γ + 9) * t')
  · have a1 : a = -1 := by linear_combination (mul_eq_zero.1 g).resolve_left c0
    exact n1 (by rw [hp, a1]; ring)

/-- A plane of the first kind is not a plane of the second kind. -/
theorem planeOne_ne_planeTwo (τ τ' : Perm (Fin 5)) :
    plane (fun k => planeOne β γ (τ k)) ≠ plane fun k => planeTwo α β γ (τ' k) := by
  intro e
  obtain ⟨a, m, ham⟩ := exists_of_plane_eq (planeOne_ne h30 h τ) e
  have hi := valuesTwo_injective h30 h
  have z : ∀ i, slotOne i = 0 → valuesTwo α β γ (slot (τ' (τ⁻¹ i))) = m := fun i hi => by
    have := ham (τ⁻¹ i)
    rw [planeTwo_eq, planeOne_eq, perm_apply_inv_self', hi] at this
    have t : _ = a * 0 + m := this
    rw [t, mul_zero, zero_add]
  have n : ∀ {i j : Fin 5}, i ≠ j → τ' (τ⁻¹ i) ≠ τ' (τ⁻¹ j) := fun h =>
    τ'.injective.ne (τ⁻¹.injective.ne h)
  exact slot_three _ _ _ (n (by decide : (0 : Fin 5) ≠ 1)) (n (by decide : (0 : Fin 5) ≠ 2))
    (n (by decide)) (hi ((z 0 rfl).trans (z 1 rfl).symm)) (hi ((z 0 rfl).trans (z 2 rfl).symm))

omit h30 h in
/-- The planes that `S₅` obtains from the plane of `l`. -/
def orbit {K : Type*} [CommRing K] (l : Fin 5 → K) : Set (Set (Fin 5 → K)) :=
  Set.range fun τ : Perm (Fin 5) => plane fun k => l (τ k)

omit h30 h in
theorem ncard_orbit {l : Fin 5 → K} {B : Type*} [DecidableEq B] {f : Fin 5 → B}
    (hl : ∀ τ τ' : Perm (Fin 5), plane (fun k => l (τ k)) = plane (fun k => l (τ' k)) ↔
      (fun k => f (τ k)) = fun k => f (τ' k)) :
    (orbit l).ncard = (univ.image fun (τ : Perm (Fin 5)) (k : Fin 5) => f (τ k)).card := by
  have e : Setoid.ker (fun τ : Perm (Fin 5) => plane fun k => l (τ k)) =
      Setoid.ker fun (τ : Perm (Fin 5)) (k : Fin 5) => f (τ k) := Setoid.ext hl
  rw [← Set.ncard_coe_finset, coe_image, coe_univ, Set.image_univ, orbit,
    ← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq,
    ← Nat.card_congr (Setoid.quotientKerEquivRange _),
    ← Nat.card_congr (Setoid.quotientKerEquivRange _), e]

theorem ncard_orbit_one : (orbit (planeOne β γ)).ncard = 20 :=
  (ncard_orbit (planeOne_iff h30 h)).trans card_slotOne

theorem ncard_orbit_two : (orbit (planeTwo α β γ)).ncard = 60 :=
  (ncard_orbit (planeTwo_iff h30 h)).trans card_slot

theorem disjoint_rotate : Disjoint (orbit (planeOne β γ)) (orbit (planeOne γ α)) := by
  rw [Set.disjoint_left]
  rintro _ ⟨τ, rfl⟩ ⟨τ', e⟩
  exact planeOne_ne_rotate h30 h τ τ' e.symm

theorem disjoint_two : Disjoint (orbit (planeOne β γ)) (orbit (planeTwo α β γ)) := by
  rw [Set.disjoint_left]
  rintro _ ⟨τ, rfl⟩ ⟨τ', e⟩
  exact planeOne_ne_planeTwo h30 h τ τ' e.symm

omit h30 h in
theorem orbit_planeTwo_rotate (α β γ : K) : orbit (planeTwo β γ α) = orbit (planeTwo α β γ) := by
  have key : ∀ α β γ : K, ∃ σ : Perm (Fin 5), ∀ k, planeTwo β γ α k = planeTwo α β γ (σ k) :=
    fun α β γ => ⟨swap 2 3 * swap 3 4, forall_five rfl rfl rfl rfl rfl⟩
  have sub : ∀ α β γ : K, orbit (planeTwo β γ α) ⊆ orbit (planeTwo α β γ) := by
    rintro α β γ _ ⟨τ, rfl⟩
    obtain ⟨σ, hσ⟩ := key α β γ
    exact ⟨σ * τ, by simp only [hσ, Perm.mul_apply]⟩
  exact (sub α β γ).antisymm ((sub γ α β).trans (sub β γ α))

/-- The coordinates of the second and the third point of contact of `planeTwo` are different. -/
theorem contact_injective {u v : K} (huv : u + v = 1) (huv' : u * v = 4) :
    Function.Injective
      (![u, v, α ^ 2 + α + 1, β ^ 2 + β + 1, γ ^ 2 + γ + 1] : Fin 5 → K) := by
  obtain ⟨n1, n2, n3⟩ := h.ne (ten_ne h30) one_ne_zero
  obtain ⟨ra, rb, rc⟩ := IsRoots.root h
  have n : u ≠ v := fun e => mul_ne_zero (three_ne h30) (five_ne h30) (by
    linear_combination -(u - v) * e + (u + v + 1) * huv - 4 * huv')
  have ru : u ^ 2 - u + 4 = 0 := by linear_combination u * huv - huv'
  have rv : v ^ 2 - v + 4 = 0 := by linear_combination v * huv - huv'
  have hz : ∀ i : Fin 4, i ≠ 0 → valuesTwo α β γ i ≠ 0 := fun i hi e =>
    hi (valuesTwo_injective h30 h (e.trans (rfl : (0 : K) = valuesTwo α β γ 0)))
  have a : ∀ {w x : K}, w ^ 2 - w + 4 = 0 → x ^ 3 + 2 * x ^ 2 + 3 * x + 4 = 0 →
      (x - 1) * (x + 4) ≠ 0 → w ≠ x ^ 2 + x + 1 := fun {w x} hw hx h0 e => h0 (by
    have t := tangent_value hx
    rw [← e] at t
    linear_combination t - hw)
  have d : ∀ {α β γ : K}, IsRoots 1 α β γ → α ≠ β → α ^ 2 + α + 1 ≠ β ^ 2 + β + 1 :=
    fun {α β γ} h n e => by
      have : (α - β) * (α + β + 1) = 0 := by linear_combination e
      have c : γ = -1 := by
        linear_combination h.e1 - (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 n)
      have r := (IsRoots.root h).2.2
      rw [c] at r
      exact two_ne h30 (by linear_combination r)
  have a1 := hz 1 (by decide)
  have a2 := hz 2 (by decide)
  have a3 := hz 3 (by decide)
  have key : ∀ i j : Fin 5, i < j →
      (![u, v, α ^ 2 + α + 1, β ^ 2 + β + 1, γ ^ 2 + γ + 1] : Fin 5 → K) i ≠
        (![u, v, α ^ 2 + α + 1, β ^ 2 + β + 1, γ ^ 2 + γ + 1] : Fin 5 → K) j := by
    intro i j hij
    match i, j, hij with
    | 0, 1, _ => exact n
    | 0, 2, _ => exact a ru ra a1
    | 0, 3, _ => exact a ru rb a2
    | 0, 4, _ => exact a ru rc a3
    | 1, 2, _ => exact a rv ra a1
    | 1, 3, _ => exact a rv rb a2
    | 1, 4, _ => exact a rv rc a3
    | 2, 3, _ => exact d h n1
    | 2, 4, _ => exact fun e => d (IsRoots.rotate (IsRoots.rotate h)) n2.symm e.symm
    | 3, 4, _ => exact d (IsRoots.rotate h) n3
    | 0, 0, g => exact absurd g (by decide)
    | 1, 0, g => exact absurd g (by decide)
    | 1, 1, g => exact absurd g (by decide)
    | 2, 0, g => exact absurd g (by decide)
    | 2, 1, g => exact absurd g (by decide)
    | 2, 2, g => exact absurd g (by decide)
    | 3, 0, g => exact absurd g (by decide)
    | 3, 1, g => exact absurd g (by decide)
    | 3, 2, g => exact absurd g (by decide)
    | 3, 3, g => exact absurd g (by decide)
    | 4, 0, g => exact absurd g (by decide)
    | 4, 1, g => exact absurd g (by decide)
    | 4, 2, g => exact absurd g (by decide)
    | 4, 3, g => exact absurd g (by decide)
    | 4, 4, g => exact absurd g (by decide)
  intro i j e
  rcases lt_trichotomy i j with g | g | g
  · exact (key i j g e).elim
  · exact g
  · exact (key j i g e.symm).elim

/-- **120 tritangent planes of Bring's curve.** With `α`, `β`, `γ` the roots of
`X³ + 2X² + 3X + 4`, all planes `β xᵢ = γ xⱼ`, `γ xᵢ = α xⱼ`, `α xᵢ = β xⱼ` are tritangent and
their three points of contact are Weierstrass points; all planes
`h(α) xᵢ + h(β) xⱼ + h(γ) xₖ = 0` with `h(X) = (X - 1)(X + 4)` are tritangent and exactly one of
their points of contact is a Weierstrass point. These are orbits of `S₅` with 20, 20, 20 and 60
elements, which are disjoint, so there are 120 planes.

Cited result: s40879-023-00706-0#proposition:5.6 (part; the rest, that there are no other
tritangent planes, is `BringTritangentPlanes.tritangents_eq` in `QOU/MathlibExt/RiemannHurwitz/BringTritangentComplete.lean`)

Cited result: s40879-023-00706-0#corollary:5.7 (part; the rest, that the odd theta
characteristics correspond to these planes, is `RiemannRoch.IsBring.tritangent_theta` in the same file) -/
theorem tritangent_planes {u v : K} (huv : u + v = 1) (huv' : u * v = 4) :
    (∀ l ∈ ({planeOne β γ, planeOne γ α, planeOne α β} : Set (Fin 5 → K)), ∀ τ : Perm (Fin 5),
      ∃ w, IsTritangent (fun k => l (τ k)) w ∧ ∀ i, IsHyperflex (w i)) ∧
    (∀ τ : Perm (Fin 5), ∃ w, IsTritangent (fun k => planeTwo α β γ (τ k)) w ∧
      ∃! i, IsHyperflex (w i)) ∧
    (orbit (planeOne β γ)).ncard = 20 ∧ (orbit (planeOne γ α)).ncard = 20 ∧
    (orbit (planeOne α β)).ncard = 20 ∧ (orbit (planeTwo α β γ)).ncard = 60 ∧
    (orbit (planeOne β γ) ∪ orbit (planeOne γ α) ∪ orbit (planeOne α β) ∪
      orbit (planeTwo α β γ)).ncard = 120 := by
  have h' := IsRoots.rotate h
  have h'' := IsRoots.rotate h'
  have one : ∀ {α β γ : K}, IsRoots 1 α β γ → ∀ τ : Perm (Fin 5),
      ∃ w, IsTritangent (fun k => planeOne β γ (τ k)) w ∧ ∀ i, IsHyperflex (w i) := by
    intro α β γ h τ
    have t := (isTritangent_planeOne h30 h
      (root_ne h30 (IsRoots.rotate (IsRoots.rotate h))).1.isUnit).comp τ
    refine ⟨_, t, fun i => (isHyperflex_iff h30 (t.ne_zero i) (t.onBring i)).2 ?_⟩
    have n : ∀ {i j : Fin 5}, i ≠ j → τ⁻¹ i ≠ τ⁻¹ j := fun h => τ⁻¹.injective.ne h
    match i with
    | 0 => exact ⟨τ⁻¹ 0, τ⁻¹ 1, n (by decide), by rw [perm_apply_inv_self', perm_apply_inv_self']; rfl⟩
    | 1 => exact ⟨τ⁻¹ 0, τ⁻¹ 2, n (by decide), by rw [perm_apply_inv_self', perm_apply_inv_self']; rfl⟩
    | 2 => exact ⟨τ⁻¹ 1, τ⁻¹ 2, n (by decide), by rw [perm_apply_inv_self', perm_apply_inv_self']; rfl⟩
  have c1 := ncard_orbit_one h30 h
  have c2 := ncard_orbit_one h30 h'
  have c3 := ncard_orbit_one h30 h''
  have c4 := ncard_orbit_two h30 h
  have fin : ∀ l : Fin 5 → K, (orbit l).Finite := fun l => Set.finite_range _
  refine ⟨?_, fun τ => ?_, c1, c2, c3, c4, ?_⟩
  · rintro l (rfl | rfl | rfl)
    · exact one h
    · exact one h'
    · exact one h''
  · have hDU : IsUnit ((β - α) * (α * β - 1)) := by
      obtain ⟨hab, -, -⟩ := h.ne (ten_ne h30) one_ne_zero
      obtain ⟨-, -, rc⟩ := IsRoots.root h
      refine (mul_ne_zero (sub_ne_zero.2 hab.symm) fun e => ?_).isUnit
      have : γ = -4 := by linear_combination h.e3 - γ * e
      rw [this] at rc
      exact mul_ne_zero (four_ne h30) (ten_ne h30) (by linear_combination -rc)
    have t := (isTritangent_planeTwo h30 h hDU huv huv').comp τ
    refine ⟨_, t, 0, (isHyperflex_iff h30 (t.ne_zero 0) (t.onBring 0)).2
      ⟨τ⁻¹ 0, τ⁻¹ 1, τ⁻¹.injective.ne (by decide),
        by rw [perm_apply_inv_self', perm_apply_inv_self']; rfl⟩, fun i hi => ?_⟩
    obtain ⟨i', j', hij, e⟩ := (isHyperflex_iff h30 (t.ne_zero i) (t.onBring i)).1 hi
    match i, e with
    | 0, _ => rfl
    | 1, e => exact (hij (τ.injective (contact_injective h30 h huv huv' e))).elim
    | 2, e =>
      exact (hij (τ.injective (contact_injective h30 h (by rw [add_comm]; exact huv)
        (by rw [mul_comm]; exact huv') e))).elim
  · have d1 := disjoint_two h30 h
    have d2 := disjoint_two h30 h'
    have d3 := disjoint_two h30 h''
    rw [orbit_planeTwo_rotate] at d2
    rw [orbit_planeTwo_rotate, orbit_planeTwo_rotate] at d3
    rw [Set.ncard_union_eq _ (((fin _).union (fin _)).union (fin _)) (fin _),
      Set.ncard_union_eq _ ((fin _).union (fin _)) (fin _),
      Set.ncard_union_eq (disjoint_rotate h30 h) (fin _) (fin _), c1, c2, c3, c4]
    · exact Set.disjoint_union_left.2 ⟨(disjoint_rotate h30 h'').symm, disjoint_rotate h30 h'⟩
    · exact Set.disjoint_union_left.2 ⟨Set.disjoint_union_left.2 ⟨d1, d2⟩, d3⟩

end BringTritangentPlanes
