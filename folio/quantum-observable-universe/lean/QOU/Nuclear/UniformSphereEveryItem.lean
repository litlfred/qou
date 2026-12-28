import QOU.Nuclear.UniformSphereVersusSites

/-! # A uniform ball against separated point charges: the whole statement -/

set_option autoImplicit false

namespace QOU.Nuclear.UniformSphereVersusSites

open Finset

/-- **The uniform ball against separated charges, every item.** Let `d > 0`, let `A ≥ 1`, and let the
ball of radius `R > 0` have the volume of `A` lattice cells, `4 p R³ s = 3 A d³` with `s² = 2`. Of the
circle constant `p` only `3.14 < p < 3.15` is used. (a) If `A ≤ 10`, then for every finite set `P`
of at least two points with mutual distances `r i j ≥ d`, the sum of `1 / r i j` over the ordered
pairs is less than twice the Coulomb energy `E` of the ball, `5 E R = 3 Z (Z - 1)`. (b) If `A ≥ 11`,
two charges at distance `d` have more energy than the ball with `Z = 2`. -/
theorem uniform_ball_every_item {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {p s d R : K} (hp : 157 < 50 * p) (hp' : 20 * p < 63) (hs0 : 0 < s) (hs : s ^ 2 = 2)
    (hd : 0 < d) (hR0 : 0 < R) {A : ℕ} (hR : 4 * p * R ^ 3 * s = 3 * (A : K) * d ^ 3) :
    (A ≤ 10 → ∀ {ι : Type*} [DecidableEq ι] (P : Finset ι), 2 ≤ P.card →
      ∀ E : K, 5 * (E * R) = 3 * ((P.card : K) * (P.card - 1)) →
      ∀ r V : ι → ι → K, (∀ i ∈ P, ∀ j ∈ P, i ≠ j → d ≤ r i j) →
        (∀ i ∈ P, ∀ j ∈ P, i ≠ j → r i j * V i j = 1) →
        ∑ x ∈ P.offDiag, V x.1 x.2 < 2 * E) ∧
    (11 ≤ A → ∀ E v : K, 5 * (E * R) = 3 * (2 * (2 - 1)) → d * v = 1 → E < v) := by
  refine ⟨fun hA {ι} _ P hZ E hE r V hr hV => ?_, fun hA E v hE hv => ?_⟩
  · exact sphere_gt_sites hp hs0 hs hd hR0 (by exact_mod_cast hA) hR P hZ hE r V hr
      (fun i hi j hj hij => (hV i hi j hj hij).le)
  · exact sites_gt_sphere_of_eleven (by linarith) hp' hs0 hs hd hR0 (by exact_mod_cast hA) hR hE hv

end QOU.Nuclear.UniformSphereVersusSites
