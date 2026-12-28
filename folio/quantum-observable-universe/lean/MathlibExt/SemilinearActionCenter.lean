import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.GroupTheory.Subgroup.Centralizer

/-!
# A ring endomorphism that inverts generators: multiplication and conjugation

`A` is an algebra over a commutative ring `R`, `s : A →+* A` is any ring endomorphism (it need not
fix the scalars), and `g i` are units of `A`.

* `map_unit_conj`: `s` carries conjugation by `u` to conjugation by `s u`.
* Suppose `s (g i) = (g i)⁻¹`, `(g i)² = c • g i + 1` with `c` not a zero divisor on `A`, and `s` is injective.
  Then `s (g i * x) = g i * s x` holds only for `x = 0` (`mul_commutes_iff`), and
  `s (g i * x * (g i)⁻¹) = g i * s x * (g i)⁻¹` holds for all `i` exactly when `x` is central,
  if the `g i` generate `A` (`conj_commutes_iff`).
* For a central idempotent `e` and `x = e * x * e`: `x` is central iff `x = e * z` with `z` central
  (`mem_center_iff_exists`).
* `conj_commutes_of_mem_center`: any map that preserves the center commutes with conjugation at a central element.
-/

namespace SemilinearActionCenter

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- A ring homomorphism carries conjugation by `u` to conjugation by the image of `u`. -/
theorem map_unit_conj {B : Type*} [Ring B] (s : A →+* B) (u : Aˣ) (x : A) :
    s (u * x * ↑u⁻¹) = (Units.map (s : A →* B) u : B) * s x * ((Units.map (s : A →* B) u)⁻¹ : Bˣ) := by
  rw [map_mul, map_mul, ← map_inv]
  rfl

/-- For a central idempotent `e`, an element of the corner `e A e` is central exactly when it is `e`
times a central element. -/
theorem mem_center_iff_exists {e : A} (he : e ∈ Subalgebra.center R A) {x : A} (hx : e * x * e = x)
    (hee : e * e = e) :
    x ∈ Subalgebra.center R A ↔ ∃ z ∈ Subalgebra.center R A, x = e * z := by
  refine ⟨fun h => ⟨x, h, ?_⟩, ?_⟩
  · calc x = e * x * e := hx.symm
      _ = e * (e * x * e) := by rw [← mul_assoc, ← mul_assoc, hee]
      _ = e * x := by rw [hx]
  · rintro ⟨z, hz, rfl⟩
    exact mul_mem he hz

/-- The corner `e A e` of a central idempotent lies in the center exactly when it is commutative. -/
theorem corner_le_center_iff {e : A} (he : e ∈ Subalgebra.center R A) (hee : e * e = e) :
    (∀ x, e * x * e = x → x ∈ Subalgebra.center R A) ↔
      ∀ x y, e * x * e = x → e * y * e = y → x * y = y * x := by
  have hc := Subalgebra.mem_center_iff.mp he
  refine ⟨fun h x y hx _ => (Subalgebra.mem_center_iff.mp (h x hx) y).symm, fun h x hx => ?_⟩
  rw [Subalgebra.mem_center_iff]
  intro a
  have h1 : e * x = x := by
    calc e * x = e * (e * x * e) := by rw [hx]
      _ = e * x * e := by rw [← mul_assoc, ← mul_assoc, hee]
      _ = x := hx
  have h2 : x * e = x := by rw [hc x, h1]
  have h3 := h x (e * a * e) hx (by
    rw [← mul_assoc, ← mul_assoc, hee, mul_assoc, hee])
  calc a * x = a * (e * x) := by rw [h1]
    _ = e * a * e * x := by rw [h1, mul_assoc (e * a), h1, ← hc a, mul_assoc, h1]
    _ = x * (e * a * e) := h3.symm
    _ = x * a * e := by rw [← mul_assoc, ← mul_assoc, h2]
    _ = x * a := by rw [mul_assoc, hc a, ← mul_assoc, h2]

section Inverting

variable (s : A →+* A) (g : ι → Aˣ) (c : R)

/-- **Multiplication.** If `s` is injective and inverts `u`, where `u² = c • u + 1` and `c` is not a zero divisor
on `A`, then `s` commutes with multiplication by `u` only at `0`. -/
theorem mul_commutes_iff (hs : Function.Injective s) (hc : ∀ x : A, c • x = 0 → x = 0) {u : Aˣ}
    (hu : s u = ↑u⁻¹) (hq : (u : A) * u = c • (u : A) + 1) (x : A) :
    s (u * x) = u * s x ↔ x = 0 := by
  refine ⟨fun h => hs ?_, by rintro rfl; simp⟩
  rw [map_mul, hu] at h
  have h1 : s x = u * u * s x := by
    rw [mul_assoc, ← h, ← mul_assoc, Units.mul_inv, one_mul]
  rw [hq, add_mul, one_mul, smul_mul_assoc, right_eq_add] at h1
  rw [map_zero, ← Units.mul_right_eq_zero u]
  exact hc _ h1

/-- `s` commutes with conjugation by `u` at `x` exactly when `u` commutes with `x`. -/
theorem conj_commutes_iff_commute (hs : Function.Injective s) (hc : ∀ x : A, c • x = 0 → x = 0) {u : Aˣ}
    (hu : s u = ↑u⁻¹) (hq : (u : A) * u = c • (u : A) + 1) (x : A) :
    s (u * x * ↑u⁻¹) = u * s x * ↑u⁻¹ ↔ Commute (u : A) x := by
  have hu' : s ↑u⁻¹ = (u : A) := by
    have h : (s ↑u⁻¹ : A) * ↑u⁻¹ = 1 := by
      calc (s ↑u⁻¹ : A) * ↑u⁻¹ = s ↑u⁻¹ * s u := by rw [hu]
        _ = 1 := by rw [← map_mul, Units.inv_mul, map_one]
    exact (Units.mul_inv_eq_one.mp h)
  constructor
  · intro h
    have h1 : s x * (u * u) = u * u * s x := by
      rw [map_mul, map_mul, hu, hu'] at h
      calc s x * (u * u) = u * (↑u⁻¹ * s x * u) * u := by simp [mul_assoc]
        _ = u * (u * s x * ↑u⁻¹) * u := by rw [h]
        _ = u * u * s x := by simp [mul_assoc]
    rw [hq, mul_add, add_mul, mul_one, one_mul, add_left_inj, mul_smul_comm, smul_mul_assoc,
      ← sub_eq_zero, ← smul_sub] at h1
    have h2 : s x * u = u * s x := sub_eq_zero.mp (hc _ h1)
    rw [← hu', ← map_mul, ← map_mul] at h2
    have h3 : Commute x (↑u⁻¹ : A) := hs h2
    exact (Commute.units_inv_right_iff.mp h3).symm
  · intro h
    have h3 : (u : A) * x * ↑u⁻¹ = x := by rw [h.eq, mul_assoc, Units.mul_inv, mul_one]
    have h4 : Commute (↑u⁻¹ : A) (s x) := by
      have := congrArg s h.eq
      rwa [map_mul, map_mul, hu] at this
    rw [h3, (Commute.units_inv_left_iff.mp h4).eq, mul_assoc, Units.mul_inv, mul_one]

/-- **Conjugation.** If moreover the `g i` generate `A` as an algebra, `s` commutes with conjugation by every
`g i` at `x` exactly when `x` is central. -/
theorem conj_commutes_iff (hs : Function.Injective s) (hc : ∀ x : A, c • x = 0 → x = 0)
    (hg : ∀ i, s (g i) = ↑(g i)⁻¹) (hq : ∀ i, (g i : A) * g i = c • (g i : A) + 1)
    (hgen : Algebra.adjoin R (Set.range fun i => (g i : A)) = ⊤) (x : A) :
    (∀ i, s (g i * x * ↑(g i)⁻¹) = g i * s x * ↑(g i)⁻¹) ↔ x ∈ Subalgebra.center R A := by
  simp only [fun i => conj_commutes_iff_commute s c hs hc (hg i) (hq i) x]
  rw [Subalgebra.mem_center_iff]
  refine ⟨fun h b => ?_, fun h i => h _⟩
  have hb : b ∈ Algebra.adjoin R (Set.range fun i => (g i : A)) := hgen ▸ Algebra.mem_top
  induction hb using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; exact h i
  | algebraMap r => exact Algebra.commutes r x
  | add a b _ _ ha hb => rw [add_mul, mul_add, ha, hb]
  | mul a b _ _ ha hb => rw [mul_assoc, hb, ← mul_assoc, ha, mul_assoc]

end Inverting

/-- A map of any kind that sends the center to the center commutes, at a central `x`, with conjugation by every unit,
because conjugation fixes every central element. -/
theorem conj_commutes_of_mem_center (s : A → A) {x : A} (hx : x ∈ Subalgebra.center R A)
    (hs : s x ∈ Subalgebra.center R A) (u : Aˣ) : s (u * x * ↑u⁻¹) = u * s x * ↑u⁻¹ := by
  rw [Subalgebra.mem_center_iff.mp hx, Subalgebra.mem_center_iff.mp hs, mul_assoc, mul_assoc,
    Units.mul_inv, mul_one, mul_one]

end SemilinearActionCenter
