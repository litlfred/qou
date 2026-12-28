import MathlibExt.KashaevJones.ColouredJones
import MathlibExt.KashaevJones.Mirror

/-!
# The coloured Jones polynomials of the mirror image

* `colouredJones_mirror`: the coloured Jones polynomial of a braid at `r⁻¹` is the one at `r` of the braid with every crossing changed. This holds for every
  dimension, over every commutative ring and for every unit `r`.
* `map_colouredJones`: a ring homomorphism takes the polynomials at `r` to those at the image of `r`.

*Proof.* Let `P` turn the basis of the `N`-dimensional representation around: `e_i ↦ e_{N-1-i}`. Then `(P ⊗ P) R_J(r)⁻¹ = R_J(r⁻¹) (P ⊗ P)`. Both sides are sums over
the same basis vectors, and the coefficients agree because `[N-1-j]! [i]! / ([N-1-j-n]! [i-n]! [n]!)` can be read in two ways. So `R_J(r⁻¹)` is a twist of the mirror
image of `R_J(r)`, and the open invariants, which are scalars, are equal. ∎
-/

set_option autoImplicit false

namespace MathlibExt.KashaevJones

open Finset QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance LaurentPolynomial
open Finsupp (single linearCombination linearCombination_single)

section Coefficients

variable {R : Type*} [CommRing R] (r : Rˣ) (N : ℕ)

theorem zp_inv_unit (k : ℤ) : zp r⁻¹ k = zp r (-k) := by rw [zp, zp, inv_zpow']

theorem sFact_inv (n : ℕ) : sFact r⁻¹ n = (-1) ^ n * sFact r n := by
  induction n with
  | zero => simp [sFact]
  | succ n ih => rw [sFact_succ, sFact_succ, ih, zp_inv_unit, zp_inv_unit]; ring_nf

theorem wp_inv (k n : ℕ) : wp r⁻¹ N k n = (-1) ^ n * wp r N k n := by
  induction n with
  | zero => simp [wp]
  | succ n ih => rw [wp_succ, wp_succ, ih, wn, wn, zp_inv_unit, zp_inv_unit]; ring_nf

theorem wp_fact {k n : ℕ} (h : k + n < N) : wp r N k n * sFact r (N - 1 - k - n) = sFact r (N - 1 - k) := by
  induction n with
  | zero => simp [wp]
  | succ n ih =>
    rw [← ih (by omega), show N - 1 - k - n = N - 1 - k - (n + 1) + 1 by omega, sFact_succ, wp_succ, wn]
    have : ((N : ℤ) - 1 - ((k + n : ℕ) : ℤ)) = ((N - 1 - k - (n + 1) : ℕ) : ℤ) + 1 := by omega
    rw [this]; ring

variable {r N}

theorem sBinom_inv (hr : ∀ n, IsRegular (sFact r n)) {n k : ℕ} (h : k ≤ n) : sBinom r⁻¹ n k = sBinom r n k := by
  have h1 := sBinom_fact r⁻¹ h
  have h2 := sBinom_fact r h
  rw [sFact_inv, sFact_inv, sFact_inv] at h1
  have e : ((-1 : R)) ^ k * (-1) ^ (n - k) = (-1) ^ n := by rw [← pow_add]; congr 1; omega
  have u : ((-1 : R)) ^ n * (-1) ^ n = 1 := by rw [← mul_pow]; simp
  refine ((hr k).mul (hr (n - k))).right ?_
  change sBinom r⁻¹ n k * (sFact r k * sFact r (n - k)) = sBinom r n k * (sFact r k * sFact r (n - k))
  linear_combination ((-1) ^ n) * h1 - h2 - ((-1) ^ n * sBinom r⁻¹ n k * sFact r k * sFact r (n - k)) * e +
    (sFact r n - sBinom r⁻¹ n k * sFact r k * sFact r (n - k)) * u

/-- The coefficients of `R_J(r⁻¹)` in the reversed basis are those of `R_J(r)⁻¹`. -/
theorem jc_inv (hr : ∀ n, IsRegular (sFact r n)) {i j n : ℕ} (hi : i < N) (h : n ≤ i) (hj : j + n < N) :
    jc r⁻¹ N (N - 1 - i) (N - 1 - j) n = jcInv r N i j n := by
  have key : sBinom r (N - 1 - j) n * wp r N (N - 1 - i) n = sBinom r i n * wp r N j n := by
    have h1 := sBinom_fact r (by omega : n ≤ N - 1 - j)
    have h2 := sBinom_fact r h
    have h3 := wp_fact r N hj
    have h4 := wp_fact r N (by omega : N - 1 - i + n < N)
    rw [show N - 1 - (N - 1 - i) = i by omega] at h4
    refine (((hr n).mul (hr (N - 1 - j - n))).mul (hr (i - n))).right ?_
    change sBinom r (N - 1 - j) n * wp r N (N - 1 - i) n * (sFact r n * sFact r (N - 1 - j - n) * sFact r (i - n)) =
      sBinom r i n * wp r N j n * (sFact r n * sFact r (N - 1 - j - n) * sFact r (i - n))
    linear_combination (wp r N (N - 1 - i) n * sFact r (i - n)) * h1 + sFact r (N - 1 - j) * h4 -
      (wp r N j n * sFact r (N - 1 - j - n)) * h2 - sFact r i * h3
  have x1 : wx N (N - 1 - i) = -wx N i := by simp only [wx]; omega
  have x2 : wx N (N - 1 - j) = -wx N j := by simp only [wx]; omega
  rw [jc, jcInv, sBinom_inv hr (by omega), wp_inv, zp_inv_unit, x1, x2]
  rw [show -(-wx N j * -wx N i + n * (-wx N j - -wx N i) - n * n - n) = -(wx N i * wx N j) - n * (wx N i - wx N j) + n * n + n by ring]
  linear_combination ((-1) ^ n * zp r (-(wx N i * wx N j) - n * (wx N i - wx N j) + n * n + n)) * key

end Coefficients

section Reverse

variable {R : Type*} [CommRing R] (N : ℕ)

variable (R) in
/-- The basis turned around. -/
noncomputable def turn : Op R (Fin N) := linearCombination R fun k : Fin N => e R N (N - 1 - k)

theorem turn_e {k : ℕ} (h : k < N) : turn R N (e R N k) = e R N (N - 1 - k) := by
  rw [show e R N k = single (⟨k, h⟩ : Fin N) 1 from dif_pos h, turn, linearCombination_single, one_smul]

theorem turn_turn : turn R N * turn R N = 1 := by
  refine op_ext fun k => ?_
  rw [← e_fin, Module.End.mul_apply, turn_e N k.2, turn_e N (by omega), show N - 1 - (N - 1 - (k : ℕ)) = k by omega]
  rfl

variable (R) in
/-- The basis turned around, as a unit. -/
noncomputable def turnU : (Op R (Fin N))ˣ := ⟨turn R N, turn R N, turn_turn N, turn_turn N⟩

theorem turn_mu (r : Rˣ) : jonesMu r⁻¹ N * turn R N = turn R N * jonesMu r N := by
  rw [jonesMu_eq, jonesMu_eq]
  refine op_ext fun k => ?_
  rw [← e_fin, Module.End.mul_apply, Module.End.mul_apply, turn_e N k.2, wt_e, wt_e, map_smul, turn_e N k.2, zp_inv_unit]
  congr 2
  simp only [wx]; omega

theorem turn_jonesOp {r : Rˣ} (hr : ∀ n, IsRegular (sFact r n)) :
    jonesOp r⁻¹ N * (ampL (turn R N) * ampR (turn R N)) = ampL (turn R N) * ampR (turn R N) * jonesInv r N := by
  refine op_ext fun ⟨i, j⟩ => ?_
  have h0 : single (i, j) (1 : R) = tp (e R N i) (e R N j) := by rw [e_fin, e_fin, tp_single, mul_one]
  have hi := i.2
  have hj := j.2
  rw [h0, Module.End.mul_apply, Module.End.mul_apply, Module.End.mul_apply, ampR_tp, ampL_tp, turn_e N hi, turn_e N hj,
    jonesInv_tp r N hi hj, jonesOp_tp r⁻¹ N (by omega : N - 1 - (j : ℕ) < N) (by omega : N - 1 - (j : ℕ) < N), map_sum]
  refine (sum_subset (range_subset_range.2 (by omega : (i : ℕ) + 1 ≤ N)) fun n _ h => ?_).symm.trans (sum_congr rfl fun n hn => ?_)
  · rw [mem_range, not_lt] at h
    rw [e_ge _ (by omega : N ≤ N - 1 - (i : ℕ) + n), map_zero, smul_zero]
  · have hn := mem_range.1 hn
    rw [map_smul, Module.End.mul_apply, ampR_tp, ampL_tp]
    by_cases h : (j : ℕ) + n < N
    · rw [turn_e N h, turn_e N (by omega), jc_inv hr hi (by omega) h, show N - 1 - (j : ℕ) - n = N - 1 - (j + n) by omega,
        show N - 1 - (i : ℕ) + n = N - 1 - (i - n) by omega]
    · rw [jc_eq_zero r⁻¹ N (by omega), e_ge _ (by omega : N ≤ (j : ℕ) + n), map_zero, map_zero, LinearMap.zero_apply, zero_smul, smul_zero]

end Reverse

variable (N : ℕ) [NeZero N]

theorem jonesPoly_mirror {n : ℕ} (M : BraidGroup n →* BraidGroup n) (hM : ∀ i, M (σ i) = (σ i)⁻¹) (b : BraidGroup n) :
    colouredJones N tU⁻¹ ⟨n, b⟩ = jonesPoly N ⟨n, M b⟩ := by
  have h := openInv_twist (S := (jonesGen N).mirror) (S' := jonesEnh N tU⁻¹) (P := turnU ℤ[T;T⁻¹] N) (D := 1) (c := 1) (μ := jonesMu tU N)
    (μ' := jonesMu tU⁻¹ N) (Commute.one_left _) (by rw [mul_one]; exact turn_mu N tU) (by rw [Units.val_one, map_one, map_one, mul_one]; exact Commute.one_left _)
    (by rw [jonesEnh_br, mul_one, Units.val_one, one_smul]; exact turn_jonesOp N tU_regular) rfl (jonesEnh_mu N _)
    (by rw [jonesEnh_al, one_mul, inv_zpow]; rfl) (jonesEnh_be N _) n b
  rw [jonesEnh_openInv, Enhanced.mirror_openInv _ M hM, jonesGen_openInv, mul_smul_comm, smul_mul_assoc, mul_one, Units.mul_inv] at h
  exact smul_one_injective (J := Strand (Fin N) 1) h

section Change

variable {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (r : Rˣ)

theorem comp_spec : φ.comp (spec r) = spec (Units.map φ.toMonoidHom r) := by
  refine RingHom.ext fun p => ?_
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq]
  | C_mul_T n a =>
    refine (congrArg φ (LaurentPolynomial.eval₂_C_mul_T _ _ a n)).trans (Eq.trans ?_ (LaurentPolynomial.eval₂_C_mul_T _ _ a n).symm)
    rw [map_mul, ← map_zpow, eq_intCast, eq_intCast, map_intCast]
    rfl

/-- **The coloured Jones polynomials are compatible with a change of the ring.** -/
theorem map_colouredJones (b : Σ n, BraidGroup n) : φ (colouredJones N r b) = colouredJones N (Units.map φ.toMonoidHom r) b := by
  rw [colouredJones, colouredJones, ← comp_spec]; rfl

/-- **The coloured Jones polynomials of the mirror image**, over every commutative ring. -/
theorem colouredJones_mirror {n : ℕ} (M : BraidGroup n →* BraidGroup n) (hM : ∀ i, M (σ i) = (σ i)⁻¹)
    (b : BraidGroup n) : colouredJones N r⁻¹ ⟨n, b⟩ = colouredJones N r ⟨n, M b⟩ := by
  refine Eq.trans ?_ (congrArg (spec r) (jonesPoly_mirror N M hM b))
  rw [map_colouredJones, map_inv, spec_tU]

end Change

end MathlibExt.KashaevJones
