import Mathlib.Algebra.Lie.Sl2
import Mathlib.RingTheory.Artinian.Module
import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# The lemma of Morozov

Let `h ≠ 0` and `e` be elements of a complex Lie algebra of finite dimension with `[h, e] = 2 e`
and `h ∈ [e, L]`. Then there is an `f` such that `h, e, f` is an `𝔰𝔩(2)`-triple. This is
`exists_isSl2Triple`.

## References

* N. Jacobson, *Lie Algebras*, Chapter III, §11 (the lemma of Morozov).
-/

namespace MathlibExt.ThreeSymmetric

variable {L : Type*} [LieRing L] [LieAlgebra ℂ L]

/-- The commutation rule of `(ad e) ^ i` and `ad f`, when `[e, f] = h` and `[h, e] = 2 e`. -/
theorem ad_pow_comm {h e f : L} (he : ⁅h, e⁆ = (2 : ℂ) • e) (hf : ⁅e, f⁆ = h) (i : ℕ) (x : L) :
    ((LieAlgebra.ad ℂ L e) ^ (i + 1)) ⁅f, x⁆ = ⁅f, ((LieAlgebra.ad ℂ L e) ^ (i + 1)) x⁆ +
      ((i : ℂ) + 1) • (⁅h, ((LieAlgebra.ad ℂ L e) ^ i) x⁆ -
        (i : ℂ) • ((LieAlgebra.ad ℂ L e) ^ i) x) := by
  have a : ∀ y : L, ⁅e, ⁅f, y⁆⁆ = ⁅h, y⁆ + ⁅f, ⁅e, y⁆⁆ := fun y => by rw [leibniz_lie, hf]
  have b : ∀ y : L, ⁅e, ⁅h, y⁆⁆ = ⁅h, ⁅e, y⁆⁆ - (2 : ℂ) • ⁅e, y⁆ := fun y => by
    rw [leibniz_lie h e, he, smul_lie]; abel
  have p : ∀ (k : ℕ) (y : L), ((LieAlgebra.ad ℂ L e) ^ (k + 1)) y =
      ⁅e, ((LieAlgebra.ad ℂ L e) ^ k) y⁆ := fun k y => by
    rw [pow_succ', Module.End.mul_apply, LieAlgebra.ad_apply]
  induction i with
  | zero => simp [a, add_comm]
  | succ i ih =>
    rw [p (i + 1), ih, p (i + 1), p i, lie_add, lie_smul, lie_sub, lie_smul, a, b]
    push_cast
    module

/-- **Morozov's lemma.** If `[h, e] = 2 e` and `h = [e, f]`, then `e` and `h` belong to an
`𝔰𝔩(2)`-triple. -/
theorem exists_isSl2Triple [Module.Finite ℂ L] {h e f : L} (h0 : h ≠ 0)
    (he : ⁅h, e⁆ = (2 : ℂ) • e) (hf : ⁅e, f⁆ = h) : ∃ f', IsSl2Triple h e f' := by
  let A := LieAlgebra.ad ℂ L e
  -- `ad h` has no eigenvalue `-2` on the centralizer of `e`
  have key : ∀ z : L, ⁅e, z⁆ = 0 → ⁅h, z⁆ = (-2 : ℂ) • z → z = 0 := fun z z1 z2 => by
    have r : ∀ i, z ∈ LinearMap.range (A ^ i) := fun i => by
      induction i with
      | zero => exact ⟨z, by simp⟩
      | succ i ih =>
        obtain ⟨x, hx⟩ := ih
        have := ad_pow_comm he hf i x
        change (A ^ (i + 1)) ⁅f, x⁆ = ⁅f, (A ^ (i + 1)) x⁆ + _ • (⁅h, (A ^ i) x⁆ - _ • (A ^ i) x)
          at this
        have e0 : (A ^ (i + 1)) x = 0 := by
          rw [pow_succ', Module.End.mul_apply, hx]; exact z1
        rw [e0, hx, z2, lie_zero, zero_add, ← sub_smul, smul_smul] at this
        have n0 : ((i : ℂ) + 1) * (-2 - i) ≠ 0 := by
          have : ((i : ℂ) + 1) * (-2 - i) = -(((i + 1) * (i + 2) : ℕ) : ℂ) := by push_cast; ring
          rw [this, neg_ne_zero, Nat.cast_ne_zero]; positivity
        exact ⟨((i + 1) * (-2 - i) : ℂ)⁻¹ • ⁅f, x⁆, by
          rw [map_smul, this, smul_smul, inv_mul_cancel₀ n0, one_smul]⟩
    obtain ⟨n, hn⟩ := Filter.eventually_atTop.1 A.eventually_disjoint_ker_pow_range_pow
    exact (Submodule.disjoint_def.1 (hn (n + 1) (Nat.le_succ n))) z
      (by rw [LinearMap.mem_ker, pow_succ, Module.End.mul_apply]
          exact (congrArg _ z1).trans (map_zero _)) (r _)
  let Z := LinearMap.ker A
  let N : Z →ₗ[ℂ] Z := ((LieAlgebra.ad ℂ L h + (2 : ℂ) • LinearMap.id).restrict (fun z hz => by
    have hz : ⁅e, z⁆ = 0 := hz
    change ⁅e, ⁅h, z⁆ + (2 : ℂ) • z⁆ = 0
    rw [lie_add, lie_smul, leibniz_lie, hz, lie_zero, ← lie_skew e h, he, neg_lie, smul_lie, hz]
    simp))
  have hN : Function.Surjective N := LinearMap.surjective_of_injective <| by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro z hz
    refine Subtype.ext (key z z.2 ?_)
    have : ⁅h, (z : L)⁆ + (2 : ℂ) • (z : L) = 0 := congrArg Subtype.val hz
    rw [neg_smul]; exact eq_neg_of_add_eq_zero_left this
  obtain ⟨z, hz⟩ := hN ⟨⁅h, f⁆ + (2 : ℂ) • f, by
    change ⁅e, ⁅h, f⁆ + (2 : ℂ) • f⁆ = 0
    rw [lie_add, lie_smul, leibniz_lie, ← lie_skew e h, he, neg_lie, smul_lie, hf, lie_self]
    simp⟩
  have hz : ⁅h, (z : L)⁆ + (2 : ℂ) • (z : L) = ⁅h, f⁆ + (2 : ℂ) • f := congrArg Subtype.val hz
  have z1 : ⁅e, (z : L)⁆ = 0 := z.2
  refine ⟨f - z, h0, by rw [lie_sub, hf, z1, sub_zero], ?_, ?_⟩
  · rw [he, ofNat_smul_eq_nsmul]
  · rw [← ofNat_smul_eq_nsmul ℂ, lie_sub]
    linear_combination (norm := module) -hz

end MathlibExt.ThreeSymmetric
