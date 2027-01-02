import QOU.Transcendental.InformationTheory.BraidDensity.ThreeStrands.NormSubMidLt

/-!
# exists offdiagonal tangent

**A tangent direction that is off-diagonal for the projection of a generator.** If a power of the
braid generator has eigenvalues at distance less than one and the generators `i` and `j` do not
commute, then the closed commutator subgroup has a tangent direction `X ≠ 0` with vanishing
diagonal corners for the projection of `j`.

One step of `ThreeStrands.lean`.

Archimedean step: T3 `exists_offdiagonal_tangent`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

section Braid

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

/-- **A tangent direction that is off-diagonal for the projection of a generator.** If a power of
the braid generator has eigenvalues at distance less than one and the generators `i` and `j` do not
commute, then the closed commutator subgroup has a tangent direction `X ≠ 0` with vanishing diagonal
corners for the projection of `j`. -/
theorem exists_offdiagonal_tangent {k : ℕ} (hk : B.a ^ k ≠ B.b ^ k) (hk1 : ‖B.b ^ k - B.a ^ k‖ < 1)
    {n : ℕ} {i j : Fin n} (hij : proj B n i * proj B n j ≠ proj B n j * proj B n i) :
    ∃ X ∈ cspan (Cl B (n + 1)), X ≠ 0 ∧ proj B n j * X * proj B n j = 0 ∧
      (1 - proj B n j) * X * (1 - proj B n j) = 0 := by
  set P := proj B n j with hP
  set Q := proj B n i with hQ
  have hPP : P * P = P := proj_sq B n j
  have hPs : star P = P := star_proj B n j
  set u := gate B n j ^ k with hu
  set x := gate B n i ^ k with hx
  have hu' : (u : Lev B.toData (n + 1)) = B.a ^ k • 1 + (B.b ^ k - B.a ^ k) • P := gate_pow B n k j
  have hx' : (x : Lev B.toData (n + 1)) = B.a ^ k • 1 + (B.b ^ k - B.a ^ k) • Q := gate_pow B n k i
  have hum : u ∈ Grp B (n + 1) := Subgroup.pow_mem _ (gate_mem B n j) k
  have hxm : x ∈ Grp B (n + 1) := Subgroup.pow_mem _ (gate_mem B n i) k
  have hne : (x : Lev B.toData (n + 1)) * u ≠ u * x := by
    rw [Ne, commute_two_eigenvalues (sub_ne_zero.2 (Ne.symm hk)).isUnit hu']
    intro h
    have h1 := (commute_two_eigenvalues (sub_ne_zero.2 (Ne.symm hk)).isUnit hx' P).2
    apply hij
    by_contra h2
    apply h2
    have h3 : (B.b ^ k - B.a ^ k) • (Q * P - P * Q) = 0 := by
      have h4 := sub_eq_zero.2 h
      rw [hx'] at h4
      simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one] at h4
      rw [← h4]; module
    exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h3).resolve_left (sub_ne_zero.2 (Ne.symm hk)))
  have hbk : B.b ^ k ≠ 0 := fun h => by
    have := congrArg (· ^ k) B.hb
    simp only [mul_pow, one_pow, h, mul_zero] at this
    exact zero_ne_one this
  have hak : B.a ^ k ≠ 0 := fun h => by
    have := congrArg (· ^ k) B.ha
    simp only [mul_pow, one_pow, h, mul_zero] at this
    exact zero_ne_one this
  exact exists_offdiagonal_tangent_of_mem B hum hxm hPP hPs hak hbk hk hu' hk1
    (by rw [hx']; exact norm_sub_mid_lt B (proj_sq B n i) (star_proj B n i) hk1) hne

end Braid

end QOU.PathTower
