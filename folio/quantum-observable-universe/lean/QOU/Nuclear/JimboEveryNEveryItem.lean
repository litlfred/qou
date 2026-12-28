import QOU.Nuclear.JimboEveryNMinPoly
import HeckeTemperleyLieb.RingZpow

/-!
# The Casimir polynomial on `n` strands, every item

Content block `prop:casimir-polynomial-n-strands`. `C` is the operator of `prop:jucys-murphy-sum-is-casimir` on `V^{⊗n}`, `V = R²`, and `J`
is the sum of the Jucys–Murphy elements.
-/

set_option autoImplicit false

namespace QOU.Nuclear.JimboEveryN

open Finset Polynomial QOU.Nuclear.TwoRowSpinDuality QOU.Nuclear.BlockSimilarityInvariants

universe u

/-- **`prop:casimir-polynomial-n-strands`, every item.** Let `q` be a unit of the commutative ring `R` such that `q^a - 1` is a unit for
every integer `a ≠ 0`, and put `c_m = q^{m+1} + q^{-(m+1)}`.
1. `∏_{0 ≤ k ≤ n/2} (C - c_{n-2k}) = 0` on `V^{⊗n}`.
2. The differences `c_{n-2k} - c_{n-2l}`, `k ≠ l`, are units.
3. The operators `p_k = ∏_{l ≠ k} (C - c_{n-2l})/(c_{n-2k} - c_{n-2l})` satisfy `p_k p_l = 0` for `k ≠ l`, `p_k² = p_k` and `Σ_k p_k = 1`.
4. `C p_k = c_{n-2k} p_k`, and `J p_k = (Σ_x q^{2c(x)}) p_k`, the sum over the boxes of the two rows `n - k` and `k`. -/
theorem casimir_polynomial_every_item {R : Type u} [CommRing R] (q : Rˣ) (hg : ∀ a : ℤ, a ≠ 0 → IsUnit (((q ^ a : Rˣ) : R) - 1)) (n : ℕ) :
    let C := (tower q n).ρ.cas
    let c : ℤ → R := fun m => ((q ^ (m + 1) : Rˣ) : R) + ((q ^ (-(m + 1)) : Rˣ) : R)
    let v : Fin (n / 2 + 1) → R := fun k => c ((n : ℤ) - 2 * (k : ℕ))
    aeval C (∏ k, (X - Polynomial.C (v k))) = 0 ∧ (∀ k l, k ≠ l → IsUnit (v k - v l)) ∧
    ∃ p : Fin (n / 2 + 1) → (tower q n).A,
      (∀ k, p k = aeval C (∏ l ∈ univ.erase k, (Polynomial.C (Ring.inverse (v k - v l)) * (X - Polynomial.C (v l))))) ∧
      (∀ k l, k ≠ l → p k * p l = 0) ∧ (∀ k, p k * p k = p k) ∧ ∑ k, p k = 1 ∧
      ∀ k, C * p k = v k • p k ∧ jmJ q n * p k =
        (∑ t ∈ range (n - k), ((q ^ (2 * (t : ℤ)) : Rˣ) : R) + ∑ t ∈ range k, ((q ^ (2 * ((t : ℤ) - 1)) : Rˣ) : R)) • p k := by
  intro C c v
  have hg' : Generic q := hg
  have hv : v = casPts q n := funext fun k => (casPts_eq (q := q) n k).symm
  let D := jimboTowerGeneric (q := q) hg' n
  have hd := casPts_sub_isUnit (q := q) hg' n
  refine ⟨?_, by rw [hv]; exact hd, D.e, fun k => ?_, fun k l h => D.complete.ortho h, fun k => D.complete.idem k, D.complete.complete,
    fun k => ⟨?_, ?_⟩⟩
  · rw [hv]; exact tower_cas_nodal hg' n
  · rw [hv]
    show aeval C (lagBasis (casPts q n) k) = _
    rw [lagBasis, lagDen, Finset.prod_mul_distrib, Lagrange.nodal, ← map_prod Polynomial.C]
    congr 3
    exact QOU.QInteger.inverse_prod _ _
  · have h := spectralElement_mul_idem D.complete (fun k : Fin (n / 2 + 1) => (cas q (n - 2 * k) : R)) k
    rw [← D.C_eq] at h
    rw [hv]; exact h
  · have h := spectralElement_mul_idem D.complete (fun k : Fin (n / 2 + 1) => (jm q (n - k) k : R)) k
    rw [← D.J_eq] at h
    refine h.trans ?_
    congr 1
    rw [jm]
    congr 1
    exact sum_congr rfl fun t _ => by rw [qp]; congr 2; ring

end QOU.Nuclear.JimboEveryN
