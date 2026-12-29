import QOU.StandardModel.VacuumRingDescent

/-!
# Quantum integers over the vacuum ring, in one statement

`q_integers_over_vacuum_ring` states every item of the page of that name.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QOU.StandardModel.VacuumRingDescent

open Finset
open QOU.Mass.BorromeanPhotonFactorisation (HeckeH3Rel)

/-- **The quantum integers lie in the vacuum ring.** Let `q q' = 1` and `q + q' = δ ∈ k`. The numbers
`s_n` and `u_n` are given by the recursion `x_{n+2} = δ x_{n+1} - x_n` and the start values `2, δ` and
`0, 1`. (1) `q^n + q'^n = s_n`, `q^n - q'^n = h u_n` and `[n] = u_n` for `h = q - q'`.
(2) `h² = δ² - 4`. (3) `u_{n+1}² - u_n u_{n+2} = 1`. (4) `q (δ - 2) = (q - 1)²`. (5) The mixed vertex
`σ₀ σ₁⁻¹` of the Hecke relations is a root of a cubic with coefficients in `k`. -/
theorem q_integers_over_vacuum_ring {k : Type*} [CommRing k] (δ : k) :
    (chebS δ 0 = 2 ∧ chebS δ 1 = δ ∧ (∀ n, chebS δ (n + 2) = δ * chebS δ (n + 1) - chebS δ n) ∧
      chebU δ 0 = 0 ∧ chebU δ 1 = 1 ∧ ∀ n, chebU δ (n + 2) = δ * chebU δ (n + 1) - chebU δ n) ∧
    (∀ n, chebU δ (n + 1) ^ 2 - chebU δ n * chebU δ (n + 2) = 1) ∧
    ∀ {K : Type*} [CommRing K] [Algebra k K] {q q' : K}, q * q' = 1 → q + q' = algebraMap k K δ →
      (∀ n : ℕ, q ^ n + q' ^ n = algebraMap k K (chebS δ n) ∧
        q ^ n - q' ^ n = (q - q') * algebraMap k K (chebU δ n) ∧
        ∑ i ∈ range n, q ^ i * q' ^ (n - 1 - i) = algebraMap k K (chebU δ n)) ∧
      ((q - q') ^ 2 = algebraMap k K (δ ^ 2 - 4) ∧ 1 + (q - q') ^ 2 = algebraMap k K (δ ^ 2 - 3)) ∧
      (∀ n : ℕ, (∑ i ∈ range (n + 1), q ^ i * q' ^ (n + 1 - 1 - i)) ^ 2 - 1 =
        (∑ i ∈ range n, q ^ i * q' ^ (n - 1 - i)) *
          ∑ i ∈ range (n + 2), q ^ i * q' ^ (n + 2 - 1 - i)) ∧
      q * algebraMap k K (δ - 2) = (q - 1) ^ 2 ∧
      ∀ {A : Type*} [Ring A] [Algebra K A] {a b b' : A}, a * a = (q - q') • a + 1 →
        b * b = (q - q') • b + 1 → a * b * a = b * a * b → b * b' = 1 → b' * b = 1 →
        (a * b' - 1) * ((a * b') * (a * b') + algebraMap k K (δ ^ 2 - 3) • (a * b') + 1) = 0 := by
  refine ⟨⟨rfl, rfl, fun _ => rfl, rfl, rfl, fun _ => rfl⟩, chebU_cassini δ, fun {K} _ _ {q q'} hq hδ => ?_⟩
  have hi : ∀ n : ℕ, ∑ i ∈ range n, q ^ i * q' ^ (n - 1 - i) = algebraMap k K (chebU δ n) :=
    fun n => qint_eq hq hδ n
  refine ⟨fun n => ⟨pow_add_pow_eq hq hδ n, pow_sub_pow_eq hq hδ n, hi n⟩,
    ⟨h_sq_eq hq hδ, one_add_h_sq_eq hq hδ⟩, fun n => ?_, classical_point hq hδ,
    fun {A} _ _ {a b b'} h1 h2 h3 h4 h5 => ?_⟩
  · rw [hi, hi, hi, ← map_pow, ← map_mul, sub_eq_iff_eq_add, ← sub_eq_iff_eq_add', ← map_sub,
      chebU_cassini, map_one]
  · have H : HeckeH3Rel (q - q') a b := ⟨h1, h2, h3⟩
    have hb : b' = b - (q - q') • 1 := by
      have h := congrArg (b' * ·) H.mul_inv
      simpa only [← mul_assoc, h5, one_mul, mul_one] using h.symm
    subst hb
    exact vertex_cubic_vacuum hq hδ H

end QOU.StandardModel.VacuumRingDescent
