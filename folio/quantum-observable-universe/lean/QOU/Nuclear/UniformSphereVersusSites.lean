import QOU.Nuclear.NuclearBindingConjectures

/-!
# The uniform charged sphere against charge on packed sites

Bean `qou-x5zq`. The conjecture gives a nucleus the Coulomb energy `(3/5)·Z(Z−1)/R` (units `αħc`), with
`R` the radius of a ball of `A` face-centred cubic cells of nearest-neighbour distance `d`:
`4π·R³·√2 = 3·A·d³`. No measured value appears. `p` stands for `π` and `s` for `√2`; only the bounds
that are used are assumed.

* `carrier_empty`: the Lean class `UniformSphereFccCharge` has no instance over any integral domain of
  characteristic zero, because its law is also asked at `A = 0`, where the radius is zero. So the
  results stated from it were vacuous. The paper's statement is about nuclei, `A ≥ 1`.
* `repaired_inhabited`: with the law asked for `A ≥ 1` only, the premises can always be met by
  defining the energy by the law. So the repaired list of premises makes no claim about the model's
  own Coulomb energy; that energy has to be a parameter.
* `sphere_gt_sites`: for `2 ≤ Z` and `A ≤ 10` the sphere energy is strictly larger than the energy of
  **any** placement of `Z` charges on sites at least `d` apart, for every pair potential that is at most
  the point value `1/r`. So the uniform sphere is not the energy of charge on packed sites there.
* `sites_gt_sphere_of_eleven`: from `A = 11` on, two point charges on neighbouring sites have more
  energy than the sphere, so the bound `10` cannot be raised.

For large `A` the averaged site sum does approach the sphere law (`prop:fcc-site-sum-ball-limit`).
-/

set_option autoImplicit false

namespace QOU.Nuclear.UniformSphereVersusSites

open Finset QOU.Nuclear.NuclearBindingConjectures

section Carrier

/-- **The class has no instance** over an integral domain of characteristic zero. -/
theorem carrier_empty (K : Type*) [CommRing K] [IsDomain K] [CharZero K] :
    IsEmpty (UniformSphereFccCharge K) := by
  refine ⟨fun h => ?_⟩
  have h0 : h.R 0 = 0 := by
    have := h.radius_cube 0
    rw [Nat.cast_zero, mul_zero] at this
    exact pow_eq_zero_iff (three_ne_zero) |>.mp this
  have h1 := h.coulomb_eq 2 0
  rw [h0] at h1
  norm_num at h1

/-- The premises of the conjecture, with every quantity a parameter and the laws asked for `A ≥ 1`. -/
structure SphereLaw {K : Type*} [CommRing K] (κ ℓ r0 s : K) (R : ℕ → K) (E : ℕ → ℕ → K) : Prop where
  sqrt2_sq : s * s = 2
  fcc_cell : κ * r0 ^ 3 * s = ℓ ^ 3
  radius_cube : ∀ A : ℕ, 1 ≤ A → R A ^ 3 = r0 ^ 3 * A
  coulomb_eq : ∀ Z A : ℕ, 1 ≤ A → 5 * (E Z A * R A) = 3 * ((Z : K) * ((Z : K) - 1))

/-- Wherever the cell radius and the cube roots exist, some energy satisfies the repaired premises. -/
theorem repaired_inhabited {K : Type*} [Field K] [CharZero K] (κ ℓ r0 s : K) (root : ℕ → K)
    (hs : s * s = 2) (hcell : κ * r0 ^ 3 * s = ℓ ^ 3) (hr0 : r0 ≠ 0)
    (hroot : ∀ A : ℕ, root A ^ 3 = A) :
    ∃ E : ℕ → ℕ → K, SphereLaw κ ℓ r0 s (fun A => r0 * root A) E := by
  refine ⟨fun Z A => 3 * ((Z : K) * (Z - 1)) / (5 * (r0 * root A)), hs, hcell, ?_, ?_⟩
  · intro A _
    rw [mul_pow, hroot]
  · intro Z A hA
    have hA0 : root A ≠ 0 := by
      intro h
      have := hroot A
      rw [h, zero_pow three_ne_zero] at this
      exact absurd this.symm (Nat.cast_ne_zero.mpr (by omega))
    field_simp

end Carrier

section Compare

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `7/5 < √2`, cleared. -/
theorem sqrt2_lower {s : K} (hs0 : 0 < s) (hs : s ^ 2 = 2) : 7 < 5 * s := by
  by_contra h
  nlinarith [not_lt.mp h]

/-- `√2 < 17/12`, cleared. -/
theorem sqrt2_upper {s : K} (hs0 : 0 < s) (hs : s ^ 2 = 2) : 12 * s < 17 := by
  by_contra h
  nlinarith [not_lt.mp h]

/-- **Up to ten cells, the ball is small against the spacing:** `5R < 6d`. -/
theorem radius_lt {p s d R A : K} (hp : 157 < 50 * p) (hs0 : 0 < s) (hs : s ^ 2 = 2) (hd : 0 < d)
    (hR0 : 0 < R) (hA : A ≤ 10) (hR : 4 * p * R ^ 3 * s = 3 * A * d ^ 3) : 5 * R < 6 * d := by
  by_contra h
  have h1 := sqrt2_lower hs0 hs
  have h3 : (6 * d) ^ 3 ≤ (5 * R) ^ 3 := pow_le_pow_left₀ (by linarith) (not_lt.mp h) 3
  have hps : 157 * 7 < 250 * (p * s) := by nlinarith
  have hR3 : 0 < R ^ 3 := pow_pos hR0 3
  have hd3 : 0 < d ^ 3 := pow_pos hd 3
  have h5 : 157 * 7 * R ^ 3 < 250 * (p * s) * R ^ 3 := mul_lt_mul_of_pos_right hps hR3
  have h6 : A * d ^ 3 ≤ 10 * d ^ 3 := mul_le_mul_of_nonneg_right hA hd3.le
  nlinarith

/-- From eleven cells on, `6d < 5R`. -/
theorem lt_radius {p s d R A : K} (hp0 : 0 < p) (hp : 20 * p < 63) (hs0 : 0 < s) (hs : s ^ 2 = 2)
    (hd : 0 < d) (hR0 : 0 < R) (hA : 11 ≤ A) (hR : 4 * p * R ^ 3 * s = 3 * A * d ^ 3) :
    6 * d < 5 * R := by
  by_contra h
  have h1 := sqrt2_upper hs0 hs
  have h3 : (5 * R) ^ 3 ≤ (6 * d) ^ 3 := pow_le_pow_left₀ (by linarith) (not_lt.mp h) 3
  have hps : 240 * (p * s) < 63 * 17 := by nlinarith
  have hR3 : 0 < R ^ 3 := pow_pos hR0 3
  have hd3 : 0 < d ^ 3 := pow_pos hd 3
  have h5 : 240 * (p * s) * R ^ 3 < 63 * 17 * R ^ 3 := mul_lt_mul_of_pos_right hps hR3
  have h6 : 11 * d ^ 3 ≤ A * d ^ 3 := mul_le_mul_of_nonneg_right hA hd3.le
  nlinarith

/-- A pair potential below the point value, `r·v ≤ 1`, at separation `r ≥ d` has `d·v ≤ 1`. -/
theorem kernel_bound {d r v : K} (hd : 0 < d) (hr : d ≤ r) (hv : r * v ≤ 1) : d * v ≤ 1 := by
  rcases le_or_gt v 0 with h | h
  · nlinarith
  · nlinarith

variable {ι : Type*} [DecidableEq ι]

/-- Twice the energy of charges on `P`, no self term, is at most `Z(Z−1)/d`. -/
theorem sites_le (P : Finset ι) (r V : ι → ι → K) {d : K} (hd : 0 < d)
    (hr : ∀ i ∈ P, ∀ j ∈ P, i ≠ j → d ≤ r i j)
    (hV : ∀ i ∈ P, ∀ j ∈ P, i ≠ j → r i j * V i j ≤ 1) :
    d * ∑ x ∈ P.offDiag, V x.1 x.2 ≤ (P.card : K) * (P.card - 1) := by
  rw [mul_sum]
  calc ∑ x ∈ P.offDiag, d * V x.1 x.2 ≤ ∑ _x ∈ P.offDiag, (1 : K) := by
        refine sum_le_sum fun x hx => ?_
        obtain ⟨h1, h2, h3⟩ := mem_offDiag.mp hx
        exact kernel_bound hd (hr _ h1 _ h2 h3) (hV _ h1 _ h2 h3)
    _ = (P.card : K) * (P.card - 1) := by
        rw [sum_const, offDiag_card, nsmul_eq_mul, mul_one, Nat.cast_sub (Nat.le_mul_self _)]
        push_cast; ring

/-- **The sphere has more energy than any placement on packed sites, for `Z ≥ 2` and `A ≤ 10`.**
`E` is the sphere energy; the site energy is half of the sum over ordered pairs. -/
theorem sphere_gt_sites {p s d R A E : K} (hp : 157 < 50 * p) (hs0 : 0 < s) (hs : s ^ 2 = 2)
    (hd : 0 < d) (hR0 : 0 < R) (hA : A ≤ 10) (hR : 4 * p * R ^ 3 * s = 3 * A * d ^ 3)
    (P : Finset ι) (hZ : 2 ≤ P.card) (hE : 5 * (E * R) = 3 * ((P.card : K) * (P.card - 1)))
    (r V : ι → ι → K) (hr : ∀ i ∈ P, ∀ j ∈ P, i ≠ j → d ≤ r i j)
    (hV : ∀ i ∈ P, ∀ j ∈ P, i ≠ j → r i j * V i j ≤ 1) :
    ∑ x ∈ P.offDiag, V x.1 x.2 < 2 * E := by
  have h1 := radius_lt hp hs0 hs hd hR0 hA hR
  have h2 := sites_le P r V hd hr hV
  have hZ' : (2 : K) ≤ P.card := by exact_mod_cast hZ
  have hq : 0 < (P.card : K) * (P.card - 1) := by nlinarith
  have hE0 : 0 < E := by
    by_contra h
    nlinarith [mul_nonneg (neg_nonneg.mpr (not_lt.mp h)) hR0.le]
  have h3 : 5 * R * E < 6 * d * E := mul_lt_mul_of_pos_right h1 hE0
  by_contra h
  have h4 : d * (2 * E) ≤ d * ∑ x ∈ P.offDiag, V x.1 x.2 :=
    mul_le_mul_of_nonneg_left (not_lt.mp h) hd.le
  nlinarith

/-- **The bound is sharp:** for `A ≥ 11`, two point charges on neighbouring sites (energy `v`,
`d·v = 1`) have more energy than the sphere with `Z = 2`. -/
theorem sites_gt_sphere_of_eleven {p s d R A E v : K} (hp0 : 0 < p) (hp : 20 * p < 63) (hs0 : 0 < s)
    (hs : s ^ 2 = 2) (hd : 0 < d) (hR0 : 0 < R) (hA : 11 ≤ A)
    (hR : 4 * p * R ^ 3 * s = 3 * A * d ^ 3) (hE : 5 * (E * R) = 3 * (2 * (2 - 1)))
    (hv : d * v = 1) : E < v := by
  have h1 := lt_radius hp0 hp hs0 hs hd hR0 hA hR
  have hE0 : 0 < E := by
    by_contra h
    nlinarith [mul_nonneg (neg_nonneg.mpr (not_lt.mp h)) hR0.le]
  have h3 : 6 * d * E < 5 * R * E := mul_lt_mul_of_pos_right h1 hE0
  by_contra h
  have h4 : d * v ≤ d * E := mul_le_mul_of_nonneg_left (not_lt.mp h) hd.le
  nlinarith

end Compare

end QOU.Nuclear.UniformSphereVersusSites
