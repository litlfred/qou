import HeckeTemperleyLieb.AistonMorton.Central

/-!
# The sum of the inverse Murphy elements on the idempotent of a Young diagram

Let `g_i` be the generators of the Hecke algebra with `g² = z g + 1`, `z = s - s⁻¹`. Then
`g⁻¹ = g - z`, and the Murphy element `L_k = g_{k-1} ⋯ g_0 g_0 ⋯ g_{k-1}` has the inverse with the
letters `g_i⁻¹` in place of `g_i`.

* `invMurphySum_mul_eLam`: `(∑_k L_k⁻¹) e_λ = (∑_c s^{-2 c}) e_λ`, where `c` runs over the contents
  of the cells of `λ`.

*Why it holds.* Modulo elements that the column factor of `e_λ` kills, the row factor of `e_λ` is an
eigenvector of `L_k` with the eigenvalue `s^{2 c}`, where `c` is the content of the `k`-th cell. So
it is an eigenvector of `L_k⁻¹` with the inverse eigenvalue. The sum of the inverses is central, and
so it can be moved from the row factor to the front of `e_λ`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.AistonMorton

open QOU.BraidKnot QOU.Hecke.TwBasis QOU.SchurWeyl Finset

variable {K : Type*} [CommRing K] {n : ℕ} {lam : YoungDiagram} (s : Kˣ)

/-- The inverse `g_i - z` of the generator `g_i`. -/
noncomputable def nb (n i : ℕ) : QOU.Hecke.IwahoriHecke K (qs s) n := br s n i - zH s n

theorem nb_mul_br (i : ℕ) (hi : i < n) : nb s n i * br s n i = 1 := by
  rw [nb, sub_mul, br_quad' s i hi]; abel

theorem br_mul_nb (i : ℕ) (hi : i < n) : br s n i * nb s n i = 1 := by
  rw [nb, mul_sub, br_quad' s i hi, (zH_comm s _).eq]; abel

theorem nb_quad (i : ℕ) (hi : i < n) : nb s n i * nb s n i = -zH s n * nb s n i + 1 := by
  have h := nb_mul_br s i hi
  calc nb s n i * nb s n i = nb s n i * br s n i - nb s n i * zH s n := by rw [← mul_sub]; rfl
    _ = _ := by rw [h, ← (zH_comm s (nb s n i)).eq]; noncomm_ring

theorem nb_far (i j : ℕ) (hij : i + 2 ≤ j) (hj : j < n) :
    nb s n i * nb s n j = nb s n j * nb s n i := by
  have h := br_far s i j hij hj
  have h1 := (zH_comm s (br s n i)).eq
  have h2 := (zH_comm s (br s n j)).eq
  simp only [nb, sub_mul, mul_sub, h, h1, h2]; abel

theorem nb_braid (i : ℕ) (hi : i + 1 < n) :
    nb s n i * nb s n (i + 1) * nb s n i = nb s n (i + 1) * nb s n i * nb s n (i + 1) := by
  have a1 := nb_mul_br s i (by omega : i < n)
  have a2 := br_mul_nb s i (by omega : i < n)
  have b1 := nb_mul_br s (i + 1) hi
  have b2 := br_mul_nb s (i + 1) hi
  refine left_inv_eq_right_inv (a := br s n i * br s n (i + 1) * br s n i) ?_ ?_
  · calc _ = nb s n i * (nb s n (i + 1) * (nb s n i * br s n i) * br s n (i + 1)) * br s n i := by
          noncomm_ring
      _ = 1 := by rw [a1, mul_one, b1, mul_one, a1]
  · rw [br_braid s i hi]
    calc _ = br s n (i + 1) * (br s n i * (br s n (i + 1) * nb s n (i + 1)) * nb s n i)
          * nb s n (i + 1) := by noncomm_ring
      _ = 1 := by rw [b2, mul_one, a2, mul_one, b2]

/-- `L_k⁻¹ L_k = 1` and `L_k L_k⁻¹ = 1`. -/
theorem murphy_nb (k : ℕ) (hk : k ≤ n) :
    BraidMonoidTwist.murphy (nb s n) k * BraidMonoidTwist.murphy (br s n) k = 1 ∧
      BraidMonoidTwist.murphy (br s n) k * BraidMonoidTwist.murphy (nb s n) k = 1 := by
  induction k with
  | zero => simp [BraidMonoidTwist.murphy]
  | succ k ih =>
    obtain ⟨h1, h2⟩ := ih (by omega)
    have a1 := nb_mul_br s k (by omega : k < n)
    have a2 := br_mul_nb s k (by omega : k < n)
    simp only [BraidMonoidTwist.murphy]
    set L := BraidMonoidTwist.murphy (br s n) k
    set L' := BraidMonoidTwist.murphy (nb s n) k
    constructor
    · calc _ = nb s n k * (L' * (nb s n k * br s n k) * L) * br s n k := by noncomm_ring
        _ = 1 := by rw [a1, mul_one, h1, mul_one, a1]
    · calc _ = br s n k * (L * (br s n k * nb s n k) * L') * nb s n k := by noncomm_ring
        _ = 1 := by rw [a2, mul_one, h2, mul_one, a2]

/-- The sum `∑_{k ≤ n} L_k⁻¹` of the inverse Murphy elements. -/
noncomputable def invMurphySum (n : ℕ) : QOU.Hecke.IwahoriHecke K (qs s) n :=
  ∑ k ∈ range (n + 1), BraidMonoidTwist.murphy (nb s n) k

theorem invMurphySum_central (a : QOU.Hecke.IwahoriHecke K (qs s) n) :
    invMurphySum s n * a = a * invMurphySum s n := by
  have hz : ∀ k, Commute (-zH s n) (nb s n k) := fun k => (zH_comm s _).neg_left
  refine central_of_gen s (fun i hi => ?_) a
  have h1 := RowStep.comm_sum hz (nb_quad s) (nb_braid s) (nb_far s) i hi
  have h2 : invMurphySum s n
      = ((n + 1 : ℕ) : QOU.Hecke.IwahoriHecke K (qs s) n)
        + -zH s n * ∑ k ∈ range (n + 1), RowStep.murphyAdd (nb s n) k := by
    rw [invMurphySum, sum_congr rfl fun k hk =>
      RowStep.murphy_eq (nb_quad s) hz k (by have := mem_range.mp hk; omega), sum_add_distrib,
      ← mul_sum]
    simp
  have h3 : nb s n i * invMurphySum s n = invMurphySum s n * nb s n i := by
    rw [h2, mul_add, add_mul, (Nat.cast_commute _ _).eq, ← mul_assoc, ← (hz i).eq, mul_assoc, h1,
      mul_assoc]
  have h4 : br s n i = nb s n i + zH s n := by rw [nb]; abel
  rw [h4, add_mul, mul_add, h3, (zH_comm s _).eq]

/-- The row factor of `e_λ` is an eigenvector of `L_k`, up to elements that the column factor
kills. -/
theorem rowSum_murphyMul_mem (h : Specht.nOf lam = n + 1) (x : Fin (n + 1)) :
    rowSum K (qs s) h * BraidMonoidTwist.murphy (br s n) x
      - ((s ^ (2 * contentF h x) : Kˣ) : K) • rowSum K (qs s) h ∈ annCol s h := by
  have h1 := (annCol s h).smul_mem ((s : K) - ((s⁻¹ : Kˣ) : K)) (rowSum_murphy_mem s h x)
  have h2 := sub_mul_contentVal s (contentF h x)
  rw [RowStep.murphy_eq (br_quad' s) (fun k => zH_comm s _) x (by omega)]
  have h3 : ((s ^ (2 * contentF h x) : Kˣ) : K)
      = ((s : K) - ((s⁻¹ : Kˣ) : K)) * contentVal s (contentF h x) + 1 := by rw [h2]; ring
  convert h1 using 1
  rw [h3, zH, ← Algebra.smul_def, mul_add, mul_one, mul_smul_comm]
  module

theorem rowSum_invMurphy_mem (h : Specht.nOf lam = n + 1) (x : Fin (n + 1)) :
    rowSum K (qs s) h * BraidMonoidTwist.murphy (nb s n) x
      - ((s ^ (-2 * contentF h x) : Kˣ) : K) • rowSum K (qs s) h ∈ annCol s h := by
  have h1 := annCol_mul s h (rowSum_murphyMul_mem s h x) (BraidMonoidTwist.murphy (nb s n) x)
  rw [sub_mul, mul_assoc, (murphy_nb s x (by omega)).2, mul_one, smul_mul_assoc] at h1
  have h2 := (annCol s h).smul_mem (-((s ^ (-2 * contentF h x) : Kˣ) : K)) h1
  have h3 : ((s ^ (-2 * contentF h x) : Kˣ) : K) * ((s ^ (2 * contentF h x) : Kˣ) : K) = 1 := by
    rw [← Units.val_mul, ← zpow_add, show -2 * contentF h x + 2 * contentF h x = 0 by ring,
      zpow_zero, Units.val_one]
  convert h2 using 1
  rw [smul_sub, smul_smul, neg_mul ((s ^ _ : Kˣ) : K), h3]
  module

/-- **The sum of the inverse Murphy elements on `e_λ`**: the eigenvalue is `∑ s^{-2 c}`, over the
contents `c` of the cells of `λ`. -/
theorem invMurphySum_mul_eLam (h : Specht.nOf lam = n + 1) :
    invMurphySum s n * eLam K (qs s) h
      = (∑ c ∈ lam.cells, ((s ^ (-2 * ((c.2 : ℤ) - c.1)) : Kˣ) : K)) • eLam K (qs s) h := by
  refine central_mul_eLam s h (invMurphySum_central s) ?_
  rw [invMurphySum, ← sum_contentF h (fun c => ((s ^ (-2 * c) : Kˣ) : K)), Finset.sum_smul,
    Finset.mul_sum, ← Fin.sum_univ_eq_sum_range
      (fun k => rowSum K (qs s) h * BraidMonoidTwist.murphy (nb s n) k), ← Finset.sum_sub_distrib]
  exact Submodule.sum_mem _ fun x _ => rowSum_invMurphy_mem s h x

end QOU.BraidKnot.AistonMorton
