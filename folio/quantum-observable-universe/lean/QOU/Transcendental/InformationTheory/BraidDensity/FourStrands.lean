import QOU.Transcendental.InformationTheory.BraidDensity.FourStrands.UnitMem

/-!
# Four strands: a start of the induction from the full twist

On four strands the block at the vertex `2` of the linear graph has three paths `X`, `Y`, `Z`; the
first two are at the vertex `1` before the last step and `Z` is at the vertex `3`. The full twist on
the first three strands is one scalar on `X`, `Y` and another on `Z`. If some power of it has two
eigenvalues at distance less than one, the tangent directions of the closed commutator subgroup
contain all off-diagonal units (`offDiag_four`). This gives the density for `r = 10`, where the
braid group on three strands has a finite image up to scalars.

Archimedean step: T3 `offDiag_four`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

/-- **Four strands.** On the linear graph with at least four vertices, if a power of the full twist
has two eigenvalues at distance less than one, the tangent directions contain all off-diagonal units
at the vertex `2` on level `4`. -/
theorem offDiag_four {m : ℕ} (hm : 4 ≤ m) (B : Braiding (Fin m))
    (hA : ∀ a b : Fin m, B.A a b ↔ a.val + 1 = b.val ∨ b.val + 1 = a.val) (h0 : B.base.val = 0)
    (hB : (B.b - B.a) ^ 2 * B.δ⁻¹ ^ 2 = -(B.a * B.b))
    {k : ℕ} (hk : (xc B ^ 6) ^ k ≠ (B.a ^ 6) ^ k) (hk1 : ‖(B.a ^ 6) ^ k - (xc B ^ 6) ^ k‖ < 1) :
    OffDiag (tanSpan B) 4 ⟨2, by omega⟩ := by
  have hx0 := (mul_ne_zero (sub_ne_zero.2 (Ne.symm B.hab)) (inv_ne_zero B.δ_ne) : xc B ≠ 0)
  have ha0 : B.a ≠ 0 := fun h => by
    have := B.ha; rw [h, mul_zero] at this; exact zero_ne_one this
  set C := (xc B ^ 6) ^ k with hC
  set D := (B.a ^ 6) ^ k with hD
  -- the full twist on level four
  set R : Lev B.toData 3 := (toAlg B.toData 3).symm (away B.toData) with hR
  have hRR : R * R = R := by
    rw [hR, ← map_mul]; congr 1; funext d
    show (if d.val = 1 then 0 else 1 : Module.End ℂ _) * (if d.val = 1 then 0 else 1) = _
    simp only [away]; split_ifs <;> simp
  have hRs : star R = R := by
    funext d
    let r : EuclideanSpace ℂ (P B.toData 3 d) →L[ℂ] EuclideanSpace ℂ (P B.toData 3 d) := R d
    have hr : r = if d.val = 1 then 0 else 1 := by
      refine ContinuousLinearMap.ext fun x => ?_
      change WithLp.toLp 2 ((if d.val = 1 then 0 else 1 : Module.End ℂ (P B.toData 3 d → ℂ))
        (WithLp.ofLp x)) = _
      split_ifs <;> rfl
    change star r = r
    rw [hr]
    split_ifs
    · exact star_zero (EuclideanSpace ℂ (P B.toData 3 d) →L[ℂ] EuclideanSpace ℂ (P B.toData 3 d))
    · exact star_one _
  have htw : ((twist B ^ k : unitary (Lev B.toData 3)) : Lev B.toData 3) = C • 1 + (D - C) • R := by
    have h1 : (twist B : Lev B.toData 3) = xc B ^ 6 • 1 + (B.a ^ 6 - xc B ^ 6) • R := by
      apply (toAlg B.toData 3).injective
      rw [twist_eq B (by omega) hA h0 hB, map_add, map_smul, map_smul, map_one, hR,
        AlgEquiv.apply_symm_apply]
    rw [SubmonoidClass.coe_pow, h1, pow_two_eigenvalues hRR]
  set u := extU B 3 (twist B ^ k) with hu
  set Q : Lev B.toData 4 := extR 3 R with hQ
  have hu' : (u : Lev B.toData 4) = C • 1 + (D - C) • Q := by
    rw [hu, extU_coe, htw, map_add, map_smul, map_smul, map_one]
  have hQQ : Q * Q = Q := by rw [hQ, ← map_mul, hRR]
  have hQs : star Q = Q := by rw [hQ, ← map_star, hRs]
  have hum : u ∈ Grp B 4 := extU_mem_Grp B 3 (Subgroup.pow_mem _ (twist_mem B) k)
  set h := gate B 3 (Fin.last 2) with hh
  have hhm : h ∈ Grp B 4 := gate_mem B 3 _
  set x := h * u * h⁻¹ with hx
  have hxm : x ∈ Grp B 4 := mul_mem (mul_mem hhm hum) (inv_mem hhm)
  have hdist : ‖(x : Lev B.toData 4) - ((C + D) / 2) • 1‖ < 1 := by
    rw [hx, norm_conj_sub, hu']; exact norm_sub_mid_lt B hQQ hQs hk1
  have hC0 : C ≠ 0 := pow_ne_zero _ (pow_ne_zero _ hx0)
  have hD0 : D ≠ 0 := pow_ne_zero _ (pow_ne_zero _ ha0)
  obtain ⟨X, Y, Z, α, β, γ, ε, H⟩ := exists_fourPaths B hm hA h0
  have hQa : toAlg B.toData 4 Q = ext 3 (away B.toData) := rfl
  obtain ⟨T, hT, hT0, hd1, hd2⟩ := exists_offdiagonal_tangent_of_mem B hum hxm hQQ hQs hC0 hD0 hk hu'
    hk1 hdist (H.not_commute hk hQa hu' hh)
  obtain ⟨gcor, key⟩ := H.unit_mem hA
  have key := @key Q hQa
  have hCs : star C * C = 1 := by
    have h1 : star (xc B) * xc B = 1 := by
      have h2 : star (xc B) * (xc B) = (star B.b - star B.a) * (B.b - B.a) * B.δ⁻¹ ^ 2 := by
        rw [xc, star_mul', star_inv₀, star_δ, star_sub]; ring
      rw [h2]
      have h3 : (star B.b - star B.a) * (B.a * B.b) = -(B.b - B.a) := by
        linear_combination B.a * B.hb - B.b * B.ha
      have h4 : (B.a * B.b) ≠ 0 := mul_ne_zero ha0 fun h => by
        have := B.hb; rw [h, mul_zero] at this; exact zero_ne_one this
      apply mul_right_cancel₀ h4
      linear_combination (B.b - B.a) * B.δ⁻¹ ^ 2 * h3 - hB
    rw [hC, star_pow, star_pow, ← mul_pow, ← mul_pow, h1, one_pow, one_pow]
  have hDs : star D * D = 1 := by
    rw [hD, star_pow, star_pow, ← mul_pow, ← mul_pow, B.ha, one_pow, one_pow]
  have hCD : C ≠ -D := by
    intro h
    have h1 : ‖D‖ = 1 := by
      have h2 := congrArg norm hDs
      rw [norm_mul, norm_star, norm_one] at h2
      nlinarith [norm_nonneg D]
    rw [h, sub_neg_eq_add, ← two_mul, norm_mul, h1, Complex.norm_ofNat] at hk1
    norm_num at hk1
  have hcor := corner_mem_span hQs hk hCD hCs hDs hu'
    (fun g hg => conj_mem_Cl B hum hg)
    (fun g hg => by
      have := conj_mem_Cl B ((Grp B 4).inv_mem hum) hg
      rwa [inv_inv] at this) hT
  have q1 : (1 - Q) * Q = 0 := by rw [sub_mul, one_mul, hQQ, sub_self]
  have q2 : Q * (1 - Q) = 0 := by rw [mul_sub, mul_one, hQQ, sub_self]
  have hXZm : E X Z ∈ tanSpan B 4 := by
    by_cases h1 : (1 - Q) * T * Q = 0
    · have h2 : Q * T * (1 - Q) ≠ 0 := fun h2 => hT0 (by
        calc T = Q * T * Q + Q * T * (1 - Q) + (1 - Q) * T * Q + (1 - Q) * T * (1 - Q) := by
              noncomm_ring
          _ = 0 := by rw [hd1, hd2, h1, h2]; simp)
      have hs : star (Q * T * (1 - Q)) = (1 - Q) * star T * Q := by
        rw [star_mul, star_mul, star_sub, star_one, hQs, mul_assoc]
      refine key _ (star_mem_cspan B hcor.1) ?_ ?_ (star_ne_zero.2 h2)
      · rw [hs, ← mul_assoc, ← mul_assoc, q2, zero_mul, zero_mul]
      · rw [hs, mul_assoc, hQQ]
    · refine key _ hcor.2 ?_ ?_ h1
      · rw [← mul_assoc, ← mul_assoc, q2, zero_mul, zero_mul]
      · rw [mul_assoc, hQQ]
  have hYZm : E Y Z ∈ tanSpan B 4 := by
    have h1 := gcor 1 0 (by simpa using hXZm) (by simpa using H.hα0)
    have h2 := Submodule.sub_mem _ h1 (Submodule.smul_mem _ α hXZm)
    rw [add_sub_cancel_left] at h2
    exact (Submodule.smul_mem_iff _ H.hβ0).1 h2
  have hXYm : E X Y ∈ tanSpan B 4 := by
    have h1 := (closed_tower B).lie hXZm (star_mem_tanSpan B hYZm)
    rwa [E_mul_E, E_mul_E, if_pos rfl, if_neg (Ne.symm H.XY), sub_zero] at h1
  intro y z hyz
  rcases H.all y with rfl | rfl | rfl <;> rcases H.all z with rfl | rfl | rfl
  · exact absurd rfl hyz
  · exact hXYm
  · exact hXZm
  · exact star_mem_tanSpan B hXYm
  · exact absurd rfl hyz
  · exact hYZm
  · exact star_mem_tanSpan B hXZm
  · exact star_mem_tanSpan B hYZm
  · exact absurd rfl hyz

end QOU.PathTower
