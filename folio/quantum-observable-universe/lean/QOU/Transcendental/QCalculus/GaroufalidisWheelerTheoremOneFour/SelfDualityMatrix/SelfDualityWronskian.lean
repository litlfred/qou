/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.Separated
import MathlibExt.QDifferenceModule.RecursionPairing
import QOU.Core.GaroufalidisWheeler.NegatedPeriod

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `selfDuality_wronskian`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `selfDuality_wronskian`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval aeval_eq_sum_range')

open MathlibExt.QPochhammerTheta

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open MathlibExt.QDifference Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

variable {n : ℕ}

section Dual

variable {R K : Type} [CommRing R] [CommRing K] [Algebra R K] (σ : K ≃ₐ[R] K)

/-- **Equation (119)** for the solution matrices, up to a constant. -/
theorem selfDuality_wronskian {z τ : ℂ} {p : Param n} (hτ : 0 < τ.im) (hr : RegularStrip z p τ)
    (hE : PrefactorRegular z p τ) {q : Rˣ} {t : K} (hσ : σ t = q • t) {α : Fin (n + 1) → R}
    {β : Fin n → R} {Q : Fin (n + 1) → Fin (n + 1) → K} (hQ : MovesSolutions σ q t α β Q)
    (hQ2 : ∀ i j, ∑ k, companionRow (hypCoeff (q • t) α β q⁻¹) k i * Q k j
      = ∑ k, σ (Q i k) * companionRow (hypCoeff t α β q) k j)
    (ht : IsUnit t) (h1 : ∀ k : ℤ, IsUnit (1 - algebraMap R K ↑(q ^ k) * t))
    (hl : ∀ k : ℤ, IsUnit (algebraMap R K (∏ j, β j)
      - t * algebraMap R K (↑(q ^ k) * ∏ i, α i)))
    {ρ : R →+* ℂ} {ψ : K →+* ℂ} (hψ : ∀ r, ψ (algebraMap R K r) = ρ r) (hρq : ρ q = e τ)
    (hρα : ∀ i, ρ (α i) = a p i) (hρβ : ∀ i, ρ (β i) = e (p.2 i)) (hψt : ψ t = e z)
    (j j' : Fin (n + 1)) :
    (∏ m, (1 - ρ (β m))) * ∑ i, entry (lowerWronsk z p (-τ)) i j *
        ∑ l, ψ (Q i l) * entry (wronskCont z p τ) l j'
      = (∏ m, (1 - ρ (α m))) * if j = j' then dualitySign ℂ j else 0 := by
  have hn : (-τ).im < 0 := by rw [Complex.neg_im]; linarith
  have hq0 : e τ ≠ 0 := e_ne_zero _
  have hbs : (Fin.cons (ρ q) fun i => ρ (β i) : Fin (n + 1) → ℂ) = b τ p := by
    rw [hρq]; simp only [hρβ]; rfl
  have hαs : (fun i => ρ (α i)) = a p := funext hρα
  have hs := hr.nr.separated hτ
  obtain ⟨N, hN⟩ : ∃ N : ℕ, ‖ρ q ^ N * ψ t‖ < 1 := by
    have h2 : Filter.Tendsto (fun N : ℕ => ‖e τ‖ ^ N * ‖e z‖) Filter.atTop (nhds (0 * ‖e z‖)) :=
      (tendsto_pow_atTop_nhds_zero_of_lt_one (norm_nonneg _) hs.q1).mul_const _
    rw [zero_mul] at h2
    obtain ⟨N, hN⟩ := (h2.eventually (gt_mem_nhds one_pos)).exists
    exact ⟨N, by rw [norm_mul, norm_pow, hρq, hψt]; exact hN⟩
  have hQU := fun i => movesSolutions_all σ ρ hσ hQ hQ2 (by rw [hbs, hαs, hρq]; exact hs)
    (fun i => by rw [hρα]; exact a_ne p i) ht h1 hl j' N ψ hψ hN i
  rw [hbs, hαs] at hQU
  -- the solution matrices
  have eU : ∀ l j, entry (wronskCont z p τ) l j
      = nodeSol (a p) (b τ p) (ρ q) j (ρ q ^ (l : ℕ) * ψ t) := fun l j => by
    rw [wronskCont_row hτ, contSolution_eq_nodeSol, hρq, hψt, e_add, e_nat_mul, mul_comm]
  set W := inverseWronsk z p (-τ) with hW
  have eW : ∀ l j, entry W l j = nodeSol (fun i => ρ q * ρ (α i))
      (Fin.cons (ρ q) fun i => ρ q * (ρ q * ρ (β i))) (ρ q) j (ρ q ^ (l : ℕ) * ψ t) := fun l j => by
    have hτ' : 0 < (- -τ).im := by rwa [neg_neg]
    have e1 : a (inverseParam (-τ) p) = fun i => ρ q * ρ (α i) := by
      funext i; rw [a_inverseParam, e_neg_inv, inv_inv, hρq, hρα]
    have e2 : b (- -τ) (inverseParam (-τ) p)
        = Fin.cons (ρ q) fun i => ρ q * (ρ q * ρ (β i)) := by
      funext i
      rw [b_inverseParam, e_neg_inv, hρq]
      refine Fin.cases ?_ (fun i => ?_) i
      · simp only [b, Fin.cons_zero, e_neg_inv]; field_simp
      · simp only [b, Fin.cons_succ, hρβ]; field_simp
    rw [hW, inverseWronsk, wronskCont_row hτ', contSolution_eq_nodeSol, e1, e2, neg_neg, hρq, hψt,
      e_add, e_nat_mul, mul_comm]
  -- the matrix of rational functions inverts the pairing
  let P : Module.End ℂ (Fin (n + 1) → ℂ) := ofEntries fun i l =>
    ψ (pairing q⁻¹ t (numPoly α).coeff (denPoly q⁻¹ β).coeff i l)
  have hRP : inverseRat z p (-τ) * P = 1 := by
    refine ext_entry fun i l => ?_
    have h3 : ∀ k, entry (inverseRat z p (-τ)) i k = ratValue (n + 1)
        (diffCoef (a p) (b (-τ) p) (e (-τ))) (e (-τ)) (e τ ^ (i : ℕ) * e z) (k + i) := fun k => by
      have h4 := congrArg (fun M => entry M k i) (inverseRat_transp hn hr.neg)
      simp only [entry_transp] at h4
      rw [inverseRat, ratMatrix, h4, prodMatrix, entry_ofEntries, e_neg_inv, inv_pow, inv_inv]
    have hB0 : ρ ((denPoly q⁻¹ β).coeff 0) = 1 := by
      rw [denPoly_eq]; exact (congrArg ρ (prod_coeff_zero _ _)).trans (map_one ρ)
    have hA0 : ρ ((numPoly α).coeff 0) = 1 :=
      (congrArg ρ (prod_coeff_zero _ _)).trans (map_one ρ)
    have hc : ∀ s y, diffCoef (a p) (b (-τ) p) (e (-τ)) s y
        = ρ ((denPoly q⁻¹ β).coeff s) - y * ρ ((numPoly α).coeff s) := fun s y => by
      rw [diffCoef, coeff_numPoly_map, hαs, coeff_denPoly_map, hρq, e_neg_inv, inv_inv]
      congr 1
      rw [mul_comm, ← prodPoly_smul, mul_comm, ← prodPoly_smul]
      congr 2; refine congrArg prodPoly (funext fun i => ?_)
      refine Fin.cases ?_ (fun i => ?_) i
      · simp only [b, Fin.cons_zero, e_neg_inv]; field_simp
      · simp only [b, Fin.cons_succ, hρβ]; field_simp
    have h5 : ∀ k : ℕ, 1 - e τ ^ k * e z ≠ 0 := fun k => by
      have := ((h1 k).map ψ).ne_zero
      rwa [map_sub, map_one, map_mul, hψ, zpow_natCast, Units.val_pow_eq_pow_val, map_pow, hρq,
        hψt] at this
    rw [entry_mul]
    simp only [h3, P, entry_ofEntries]
    set v := ratValue (n + 1) (diffCoef (a p) (b (-τ) p) (e (-τ))) (e (-τ))
      (e τ ^ (i : ℕ) * e z) with hv
    have hv0 : v 0 = (1 - e τ ^ (i : ℕ) * e z)⁻¹ := by
      rw [hv, ratValue, dif_pos (by omega), if_pos rfl]
    have h6 := recursion_mul_pairing (n := n) (fun s => ρ ((numPoly α).coeff s))
      (fun s => ρ ((denPoly q⁻¹ β).coeff s)) v (e τ) (e z) (i := i) (l := l) (by omega) (by omega)
      hA0 hB0
      (fun k hk => by
        rw [Polynomial.coeff_eq_zero_of_natDegree_lt ((natDegree_num α).trans_le hk), map_zero])
      (fun k hk => by
        rw [Polynomial.coeff_eq_zero_of_natDegree_lt ((natDegree_den q⁻¹ β).trans_le hk), map_zero])
      (by rw [hv0, inv_mul_cancel₀ (h5 _)])
      (fun m hm hm' => by rw [hv, ratValue, dif_pos (by omega), if_neg (by omega)])
      (fun d hd => by
        have e3 : e (-τ) ^ d * (e τ ^ (i : ℕ) * e z) = e τ ^ ((i : ℕ) - d) * e z := by
          rw [e_neg_inv, inv_pow, ← mul_assoc, show e τ ^ (i : ℕ) = e τ ^ d * e τ ^ ((i : ℕ) - d) by
            rw [← pow_add]; congr 1; omega, inv_mul_cancel_left₀ (pow_ne_zero _ hq0)]
        have h8 : diffCoef (a p) (b (-τ) p) (e (-τ)) (n + 1) (e τ ^ ((i : ℕ) - d) * e z) ≠ 0 := by
          have h9 := ((isUnit_lead (n := n) hl n (((i : ℕ) - d : ℕ) : ℤ)).map ψ).ne_zero
          rw [hc, coeff_num, coeff_den]
          convert h9 using 1
          simp only [map_sub, map_mul, hψ, hψt, zpow_natCast, Units.val_pow_eq_pow_val, map_pow,
            hρq, inv_inv]
          ring
        have h7 : v (n + 1 + d) = -(∑ s : Fin (n + 1), diffCoef (a p) (b (-τ) p) (e (-τ)) s
            (e (-τ) ^ (n + 1 + d - (n + 1)) * (e τ ^ (i : ℕ) * e z)) *
              v (n + 1 + d - (n + 1) + s)) /
            diffCoef (a p) (b (-τ) p) (e (-τ)) (n + 1)
              (e (-τ) ^ (n + 1 + d - (n + 1)) * (e τ ^ (i : ℕ) * e z)) := by
          rw [hv, ratValue, dif_neg (by omega)]
        rw [show n + 1 + d - (n + 1) = d by omega, e3, eq_div_iff h8, eq_neg_iff_add_eq_zero] at h7
        rw [sum_range_succ, ← Fin.sum_univ_eq_sum_range (fun s => (ρ ((denPoly q⁻¹ β).coeff s) -
          e τ ^ ((i : ℕ) - d) * e z * ρ ((numPoly α).coeff s)) * v (d + s)),
          show d + (n + 1) = n + 1 + d by omega]
        simp only [hc] at h7
        rw [add_comm, ← h7]
        ring)
    rw [← Fin.sum_univ_eq_sum_range (fun k => v (k + i) * _)] at h6
    have h7 : entry (1 : Module.End ℂ (Fin (n + 1) → ℂ)) i l = if (i : ℕ) = l then 1 else 0 := by
      rw [entry, Module.End.one_apply, Pi.single_apply]; simp only [Fin.ext_iff]
    rw [h7, ← h6]
    refine sum_congr rfl fun k _ => ?_
    congr 1
    have hq1 : ∀ k : ℕ, ρ ↑(q⁻¹⁻¹ ^ k) = e τ ^ k := fun k => by
      rw [inv_inv, Units.val_pow_eq_pow_val, map_pow, hρq]
    unfold pairing
    split_ifs <;> simp only [map_sub, map_neg, map_mul, map_one, map_zero, hψ, hψt, hq1]
  have hWu : IsUnit W := inverseWronsk_unit hn hr.neg hE.neg
  have hc2 : (∏ m, (1 - ρ q * ρ (β m))) ≠ 0 := prod_ne_zero_iff.2 fun m _ h2 => by
    refine hs.bb m.succ 0 (Fin.succ_ne_zero m) (-2) ?_
    change e (p.2 m) = e τ * _
    rw [hρq, hρβ] at h2
    rw [show (-2 : ℤ) = -((2 : ℕ) : ℤ) from rfl, zpow_neg, zpow_natCast]
    field_simp
    linear_combination -h2
  have hw : (nodeWeight (b (-τ) p) 0)⁻¹ = ∏ m, (1 - ρ q * ρ (β m)) := by
    rw [nodeWeight, Fin.prod_univ_succ, if_pos rfl, one_mul, ← prod_inv_distrib]
    refine prod_congr rfl fun m _ => ?_
    rw [if_neg (Fin.succ_ne_zero m), inv_inv, hρq, hρβ]
    change 1 - e (p.2 m) / e (-τ) = _
    rw [e_neg_inv, div_inv_eq_mul, mul_comm]
  have eL : ∀ i, entry (lowerWronsk z p (-τ)) i j
      = entry (Ring.inverse W * inverseRat z p (-τ)) j i * (dualitySign ℂ j *
        ∏ m, (1 - ρ q * ρ (β m))) := fun i => by
    rw [lowerWronsk_dual hn hr.neg hE.neg, entry_mul_scale, entry_transp, div_eq_mul_inv, hw]
  have hfin : ∑ i, entry (Ring.inverse W * inverseRat z p (-τ)) j i *
      ∑ l, entry P i l * entry W l j' = if j = j' then 1 else 0 := by
    simp only [← entry_mul]
    rw [mul_assoc, ← mul_assoc _ P W, hRP, one_mul, Ring.inverse_mul_cancel _ hWu, entry,
      Module.End.one_apply, Pi.single_apply]
  refine mul_right_cancel₀ hc2 ?_
  have h9 : ∀ i, (∏ m, (1 - ρ (β m))) * (∏ m, (1 - ρ q * ρ (β m))) *
      ∑ l, ψ (Q i l) * entry (wronskCont z p τ) l j'
        = (∏ m, (1 - ρ (α m))) * ∑ l, entry P i l * entry W l j' := fun i => by
    simp only [eU, eW, P, entry_ofEntries]
    exact hQU i
  calc _ = dualitySign ℂ j * (∏ m, (1 - ρ q * ρ (β m))) *
        ∑ i, entry (Ring.inverse W * inverseRat z p (-τ)) j i *
          ((∏ m, (1 - ρ (β m))) * (∏ m, (1 - ρ q * ρ (β m))) *
            ∑ l, ψ (Q i l) * entry (wronskCont z p τ) l j') := by
        simp only [eL, mul_sum, sum_mul]
        refine sum_congr rfl fun i _ => sum_congr rfl fun l _ => ?_
        ring
    _ = dualitySign ℂ j * (∏ m, (1 - ρ q * ρ (β m))) * (∏ m, (1 - ρ (α m))) *
        ∑ i, entry (Ring.inverse W * inverseRat z p (-τ)) j i *
          ∑ l, entry P i l * entry W l j' := by
        simp only [h9, mul_left_comm _ (∏ m, (1 - ρ (α m)))]
        rw [← mul_sum]; ring
    _ = _ := by rw [hfin]; split_ifs <;> ring

end Dual

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
