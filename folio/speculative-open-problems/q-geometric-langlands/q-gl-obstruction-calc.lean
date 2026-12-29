import QOU.Transcendental.InformationTheory.RankOneKummer.LevelSublocus

/-!
# The perpetual obstruction in rank one

Lean sibling of `q-gl-obstruction-calc`. The level-`n` sublocus is described in
`QOU.Transcendental.InformationTheory.RankOneKummer.LevelSublocus`: a system of degree `k` has
level `n` exactly when `n` divides `k`. What is left is divisibility of integers.
-/

namespace QOU.QGeometricLanglands.RankOne

open MathlibExt.PowersUpToTwist

/-- **The perpetual obstruction in rank one.** A system of degree `k ≠ 0` has a level only for the divisors of `k`. So the set of
its levels is finite, and it fails every level above `|k|`. A system has every level exactly when its degree is `0`. -/
theorem perpetual_obstruction (q : ℂˣ) (k : ℤ) (d : systems) (hd : d ∈ exponentials) :
    (k ≠ 0 → {n : ℕ | n ≠ 0 ∧ IsPowerUpToTwist (shift q) n (coordinate ^ k * d)}.Finite ∧
      ∀ n : ℕ, k.natAbs < n → ¬ IsPowerUpToTwist (shift q) n (coordinate ^ k * d)) ∧
    ((∀ n : ℕ, n ≠ 0 → IsPowerUpToTwist (shift q) n (coordinate ^ k * d)) ↔ k = 0) := by
  have key := (level_iff_dvd q).2.1
  have big : k ≠ 0 → ∀ n : ℕ, k.natAbs < n → ¬ IsPowerUpToTwist (shift q) n (coordinate ^ k * d) := fun hk n hn h =>
    absurd (Nat.le_of_dvd (Int.natAbs_pos.2 hk) (Int.natCast_dvd.1 ((key n (by omega) k d hd).1 h))) (by omega)
  refine ⟨fun hk => ⟨(Set.finite_Iic k.natAbs).subset fun n hn => not_lt.1 fun h => big hk n h hn.2, big hk⟩,
    fun h => ?_, fun h n hn => (key n hn k d hd).2 (h ▸ dvd_zero _)⟩
  by_contra hk
  exact big hk (k.natAbs + 1) (by omega) (h _ (by omega))

end QOU.QGeometricLanglands.RankOne
