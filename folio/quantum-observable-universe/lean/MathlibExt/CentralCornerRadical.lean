import Mathlib.RingTheory.Artinian.Module
import Mathlib.RingTheory.Idempotents
import Mathlib.RingTheory.Jacobson.Ideal
import Mathlib.Tactic.NoncommRing

/-!
# The radical of a block

If the block `β A` of an Artinian ring at a central idempotent `β` is not a semisimple ring, it has a nonzero ideal of nilpotent
elements, and this is an ideal of `A` (`exists_nil_ideal_of_corner`).
-/

set_option autoImplicit false

namespace QOU.MathlibExt

variable {A : Type*} [Ring A] {β : A}

/-- The projection of a ring to the block of a central idempotent. -/
def toCorner (hβ : ∀ a, β * a = a * β) (h2 : IsIdempotentElem β) : A →+* h2.Corner where
  toFun a := ⟨β * a * β, a, rfl⟩
  map_one' := Subtype.ext (by change β * 1 * β = β; rw [mul_one, h2])
  map_mul' a b := Subtype.ext (by
    change β * (a * b) * β = β * a * β * (β * b * β)
    calc β * (a * b) * β = β * a * (b * β) := by simp only [mul_assoc]
      _ = β * a * (β * b) := by rw [hβ b]
      _ = β * a * (β * β * (b * β)) := by rw [h2, ← hβ b, ← mul_assoc β β, h2]
      _ = β * a * β * (β * b * β) := by simp only [mul_assoc])
  map_zero' := Subtype.ext (by change β * 0 * β = 0; rw [mul_zero, zero_mul])
  map_add' a b := Subtype.ext (by change β * (a + b) * β = β * a * β + β * b * β; rw [mul_add, add_mul])

theorem toCorner_surjective (hβ : ∀ a, β * a = a * β) (h2 : IsIdempotentElem β) : Function.Surjective (toCorner hβ h2) := by
  rintro ⟨_, a, rfl⟩
  exact ⟨a, rfl⟩

/-- **The radical of a block.** -/
theorem exists_nil_ideal_of_corner [IsArtinianRing A] (hβ : ∀ a, β * a = a * β) (h2 : IsIdempotentElem β)
    (hB : ¬ IsSemisimpleRing h2.Corner) : ∃ N : AddSubgroup A, (∀ a, ∀ x ∈ N, a * x ∈ N) ∧ (∀ a, ∀ x ∈ N, x * a ∈ N) ∧
      (∀ x ∈ N, IsNilpotent x) ∧ (∀ x ∈ N, β * x = x) ∧ ∃ x ∈ N, x ≠ 0 := by
  haveI : IsArtinianRing h2.Corner := (toCorner_surjective hβ h2).isArtinianRing
  have hval : ∀ (a : A) (j : h2.Corner), (toCorner hβ h2 a * j).1 = a * j.1 ∧ (j * toCorner hβ h2 a).1 = j.1 * a := fun a j => by
    have hj := (Subsemigroup.mem_corner_iff h2).1 j.2
    constructor
    · change β * a * β * j.1 = _
      rw [mul_assoc, hj.1, hβ a, mul_assoc, hj.1]
    · change j.1 * (β * a * β) = _
      rw [hβ a, mul_assoc a, h2, ← hβ a, ← mul_assoc, hj.2]
  let f : h2.Corner →+ A := { toFun := fun j => j.1, map_zero' := rfl, map_add' := fun _ _ => rfl }
  let J := Ring.jacobson h2.Corner
  have hpow : ∀ (j : h2.Corner) (n : ℕ), (j ^ (n + 1)).1 = j.1 ^ (n + 1) := fun j n => by
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, pow_succ (j.1), ← ih]; rfl
  obtain ⟨m, hm⟩ := (IsSemiprimaryRing.isNilpotent : IsNilpotent (Ring.jacobson h2.Corner))
  refine ⟨J.toAddSubgroup.map f, ?_, ?_, ?_, ?_, ?_⟩
  · rintro a _ ⟨j, hj, rfl⟩
    exact ⟨toCorner hβ h2 a * j, J.mul_mem_left _ hj, (hval a j).1⟩
  · rintro a _ ⟨j, hj, rfl⟩
    exact ⟨j * toCorner hβ h2 a, J.mul_mem_right _ hj, (hval a j).2⟩
  · rintro _ ⟨j, hj, rfl⟩
    have h0 : j ^ m = 0 := by
      have : j ^ m ∈ J ^ m := Ideal.pow_mem_pow hj m
      rw [show J ^ m = 0 from hm] at this
      exact this
    refine ⟨m + 1, ?_⟩
    change j.1 ^ (m + 1) = 0
    rw [← hpow, pow_succ, h0, zero_mul]
    rfl
  · rintro _ ⟨j, -, rfl⟩
    exact ((Subsemigroup.mem_corner_iff h2).1 j.2).1
  · by_contra hcon
    push_neg at hcon
    refine hB (IsArtinianRing.isSemisimpleRing_iff_jacobson.2 ((Submodule.eq_bot_iff _).2 fun j hj => Subtype.ext ?_))
    exact hcon _ ⟨j, hj, rfl⟩

/-- A semisimple ring has no central element with square zero, except zero. -/
theorem eq_zero_of_sq_zero [IsSemisimpleRing A] {r : A} (hr : ∀ x, x * r = r * x) (h : r * r = 0) : r = 0 := by
  have hmem : r ∈ Ideal.jacobson (⊥ : Ideal A) := by
    refine Ideal.mem_jacobson_iff.2 fun y => ⟨1 - y * r, ?_⟩
    have h0 : y * r * (y * r) = 0 := by rw [mul_assoc, ← mul_assoc r, ← hr, mul_assoc y r r, h, mul_zero, mul_zero]
    have e : (1 - y * r) * y * r + (1 - y * r) - 1 = -(y * r * (y * r)) := by noncomm_ring
    rw [e, h0, neg_zero]
    exact Ideal.zero_mem _
  rw [Ideal.jacobson_bot, IsSemisimpleRing.jacobson_eq_bot] at hmem
  exact (Submodule.mem_bot _).1 hmem

/-- If a ring has a nonzero central element with square zero, its corner at `1` is not semisimple. -/
theorem not_isSemisimpleRing_corner_one {r : A} (hr : ∀ x, x * r = r * x) (h : r * r = 0) (h0 : r ≠ 0) :
    ¬ IsSemisimpleRing (IsIdempotentElem.one (M := A)).Corner := fun _ =>
  h0 (congrArg Subtype.val (eq_zero_of_sq_zero (A := (IsIdempotentElem.one (M := A)).Corner)
    (r := ⟨r, r, by change 1 * r * 1 = r; rw [one_mul, mul_one]⟩) (fun x => Subtype.ext (hr x.1)) (Subtype.ext h)))

end QOU.MathlibExt
