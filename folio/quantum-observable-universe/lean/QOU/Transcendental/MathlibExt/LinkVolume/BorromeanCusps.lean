import QOU.Core.HyperbolicVolume.BorromeanCusps
import QOU.Core.HyperbolicVolume.BorromeanRep
import QOU.Core.HyperbolicVolume.NullVec
import QOU.Transcendental.HyperbolicVolume.Gaussian.ExistsReduced
import QOU.Transcendental.HyperbolicVolume.Gaussian.FiniteDistLe
import QOU.Transcendental.HyperbolicVolume.Gaussian.IsCompactBox
import QOU.Transcendental.HyperbolicVolume.Ideal.ParabolicFixedPoint
import QOU.Transcendental.HyperbolicVolume.Straightening

/-!
# The cusps of the Borromean block

Let the Borromean group act on `H³` by the representation over `ℤ[i]`, with its meridians placed at
their fixed points at infinity. Then there are horoballs at these points, permuted by the group, such
that `H³` is compact modulo the group outside of them. If the representation is injective, the
horoballs are disjoint and the group is discrete.

**Why.** The meridian of a strand is `par v` for a vector `v` over `ℤ[i]`, and its horoball is the set of
points at which `v` has size less than `t`. Two horoballs that meet belong to proportional vectors
(`dt_eq_zero_of_mem`), so to the same strand and to equal or inverse meridians (`borromean_cusps`); a
meridian is not conjugate to the inverse of one, by the exponent sum. The group has finite index in
`PSL₂(ℤ[i])`, so reduction in `ℤ[i]` (`exists_reduced`) gives a compact set.

Archimedean step: T3 `borromean_cusp_system`
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinkVolume

open MathlibExt.LinkVolumeClass MathlibExt.BraidBlocks QOU.HyperbolicVolume QOU.FluidDynamics
open Mat2 SLtwo

/-- **The cusps of the Borromean block**: horoballs with null vectors `κ c · liftB (f c)`. -/
theorem borromean_cusp_system (ρ : LinkGroup 2 borWord →* SLtwo GaussianInt)
    (hx : ∀ k, ρ (x 2 borWord k) = par (borVec k)) (hr : ρ.range = borGroup)
    (f : (mer 2 borWord).Pts → Option ℂ) (hf : ∀ c, smulB (toSL (ρ c.1)) (f c) = f c) :
    ∃ κ : (mer 2 borWord).Pts → ℝ, (∀ c, 0 < κ c) ∧
      (∀ γ c, κ (γ • c) • liftB (f (γ • c)) = hermAct (ent (toSL (ρ γ))) (κ c • liftB (f c))) ∧
      (∃ A : Set H3, IsCompact A ∧ ∀ y, (∀ c, 1 ≤ 2 * Bf (κ c • liftB (f c)) (hypVec y)) →
        ∃ γ, smulH (toSL (ρ γ)) y ∈ A) ∧
      (Function.Injective ρ →
        (∀ c c' y, 2 * Bf (κ c • liftB (f c)) (hypVec y) < 1 →
          2 * Bf (κ c' • liftB (f c')) (hypVec y) < 1 → c = c') ∧
        ∀ r : ℝ, {γ | dist (⟨0, 1, one_pos⟩ : H3) (smulH (toSL (ρ γ)) ⟨0, 1, one_pos⟩) ≤ r}.Finite) := by
  -- vectors over `ℂ`
  let C : Vec GaussianInt → Vec ℂ := fun v => ⟨GaussianInt.toComplex v.a, GaussianInt.toComplex v.b⟩
  have hCs : ∀ g v, C (g • v) = toSL g • C v := fun g v => by
    refine Vec.ext ?_ ?_
    · show GaussianInt.toComplex (g • v).a = _
      rw [smul_a, smul_a, map_add, map_mul, map_mul]; rfl
    · show GaussianInt.toComplex (g • v).b = _
      rw [smul_b, smul_b, map_add, map_mul, map_mul]; rfl
  have hCp : ∀ v, par (C v) = toSL (par v) := fun v => by
    refine SL_ext ?_ ?_ ?_ ?_ <;>
      simp only [C, par, mapSL, MonoidHom.coe_mk, OneHom.coe_mk, ent_mkSL, e00_ofE, e01_ofE, e10_ofE,
        e11_ofE, map_sub, map_add, map_mul, map_neg, map_one]
  -- the vector of a meridian
  have hmer : ∀ c : (mer 2 borWord).Pts, ∃ v : Vec GaussianInt, ∃ γ, ∃ k ≤ 2,
      v = ρ γ • borVec k ∧ ρ c.1 = par v := by
    rintro ⟨_, k, γ, rfl⟩
    have h1 : x 2 borWord k = x 2 borWord (min k 2) := by simp [x, fcol]
    refine ⟨_, γ, min k 2, min_le_right _ _, rfl, ?_⟩
    rw [par_smul, ← hx, ← h1, ← map_inv, ← map_mul, ← map_mul]
  choose vec γc kc hkc hvec hpar using hmer
  have hne : ∀ c, vec c ≠ ⟨0, 0⟩ := fun c => by rw [hvec]; exact smul_ne_zero _ (borVec_ne _)
  have hnz : ∀ z : GaussianInt, z ≠ 0 → GaussianInt.toComplex z ≠ 0 := fun z h => by
    rwa [Ne, GaussianInt.toComplex_eq_zero]
  let κ : (mer 2 borWord).Pts → ℝ := fun c => if (vec c).b = 0 then
    Complex.normSq (GaussianInt.toComplex (vec c).a) else Complex.normSq (GaussianInt.toComplex (vec c).b)
  have hκ : ∀ c, 0 < κ c := fun c => by
    simp only [κ]
    split_ifs with h
    · exact Complex.normSq_pos.2 (hnz _ fun ha => hne c (Vec.ext ha h))
    · exact Complex.normSq_pos.2 (hnz _ h)
  have hfpt : ∀ c, f c = pt (vec c) := by
    intro c
    have h1 : smulB (toSL (ρ c.1)) (pt (vec c)) = pt (vec c) := by
      rw [hpar, ← pt_smul _ (hne c)]
      exact congrArg pt (MathlibExt.CrossingChains.Colours.μ_fix (G := SLtwo GaussianInt) (vec c))
    refine (existsUnique_smulB_eq_self (toSL (ρ c.1)) ?_ ?_).unique (hf c) h1
    · rw [hpar, ← hCp]
      simp only [par, ent_mkSL, e00_ofE, e11_ofE]; ring
    · rw [hpar, ← hCp]
      simp only [par, ent_mkSL, e01_ofE, e10_ofE]
      rintro ⟨h2, h3⟩
      refine hne c (Vec.ext ?_ ?_)
      · exact GaussianInt.toComplex_eq_zero.1 (mul_self_eq_zero.1 h2)
      · exact GaussianInt.toComplex_eq_zero.1 (mul_self_eq_zero.1 (neg_eq_zero.1 h3))
  have hnull : ∀ c, κ c • liftB (f c) = nullVec (C (vec c)) := by
    intro c
    rw [hfpt, pt]
    simp only [κ, C, nullVec]
    by_cases h : (vec c).b = 0
    · rw [if_pos h, if_pos h, h]
      simp [liftB]
    · rw [if_neg h, if_neg h]
      have hb := hnz _ h
      have hb' : Complex.normSq (GaussianInt.toComplex (vec c).b) ≠ 0 := (Complex.normSq_pos.2 hb).ne'
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · show _ * ‖_ / _‖ ^ 2 = _
        rw [← Complex.normSq_eq_norm_sq, Complex.normSq_div]; field_simp
      · show ((Complex.normSq _ : ℝ) : ℝ) • (_ / _ : ℂ) = _
        rw [Complex.real_smul, ← Complex.mul_conj]; field_simp
      · show _ * (1 : ℝ) = _
        rw [mul_one]
  have hsize : ∀ v y, 2 * Bf (nullVec (C v)) (hypVec y) = (y.t)⁻¹ *
      sizeAt (GaussianInt.toComplex v.a) (GaussianInt.toComplex v.b) y.z y.t := by
    intro v y
    rw [← two_mul_Bf_nullVec (C v), hypVec, liftH, Complex.normSq_eq_norm_sq]
    simp only [Bf, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]
    ring
  have hvs : ∀ γ c, nullVec (C (vec (γ • c))) = nullVec (C (ρ γ • vec c)) := by
    intro γ c
    apply nullVec_eq
    rw [hCp, hCp, ← hpar, par_smul, ← hpar, ← map_inv, ← map_mul, ← map_mul]; rfl
  refine ⟨κ, hκ, fun γ c => ?_, ?_, fun hinj => ⟨?_, fun r => ?_⟩⟩
  · rw [hnull, hnull, hvs, hCs, nullVec_smul]
  · -- compact outside the horoballs
    let B : Set H3 := {y : H3 | Complex.normSq y.z ≤ 1 / 2 ∧ 1 / 2 ≤ y.t ^ 2 ∧ y.t ≤ 2}
    let A : Set H3 := ⋃ j ∈ Finset.range 24, (smulH (toSL (borRep j)) '' B ∪
      smulH (toSL (borRep j * negOne)) '' B)
    refine ⟨A, (Finset.range 24).isCompact_biUnion fun j _ => (isCompact_box.image
      (continuous_smulH _)).union (isCompact_box.image (continuous_smulH _)), fun y hy => ?_⟩
    obtain ⟨g, h1, h2, h3⟩ := exists_reduced y
    have ht := y.pos
    have h4 : (smulH (toSL g)⁻¹ y).t ≤ 2 := by
      refine h3 fun h => ?_
      obtain ⟨t, htn, γ', hγ', k, hk, e⟩ := exists_borGroup_smul_borVec h
      rw [← hr] at hγ'
      obtain ⟨γ, rfl⟩ := hγ'
      have h5 := hy (γ • col 2 borWord k)
      have h6 : nullVec (C (vec (γ • col 2 borWord k))) = nullVec (C (ρ γ • borVec k)) := by
        apply nullVec_eq
        rw [hCp, hCp, ← hpar, par_smul, ← hx, ← map_inv, ← map_mul, ← map_mul]; rfl
      rw [hnull, h6, ← e, hsize, le_inv_mul_iff₀ ht, mul_one] at h5
      have h7 : sizeAt (GaussianInt.toComplex (t * e00 (ent h))) (GaussianInt.toComplex (t * e10 (ent h)))
          y.z y.t = t.norm * sizeAt (GaussianInt.toComplex (e00 (ent h)))
            (GaussianInt.toComplex (e10 (ent h))) y.z y.t := by
        rw [GaussianInt.intCast_real_norm, sizeAt, sizeAt, map_mul, map_mul, mul_assoc, ← mul_sub,
          Complex.normSq_mul, Complex.normSq_mul]; ring
      refine h5.trans (h7.le.trans (mul_le_mul_of_nonneg_right (by exact_mod_cast htn) ?_))
      exact add_nonneg (Complex.normSq_nonneg _) (mul_nonneg (Complex.normSq_nonneg _) (sq_nonneg _))
    obtain ⟨γ', hγ', j, hj, e⟩ := exists_borGroup_mul_rep g
    rw [← hr] at hγ'
    obtain ⟨γ, rfl⟩ := hγ'
    refine ⟨γ⁻¹, Set.mem_biUnion (Finset.mem_coe.2 (Finset.mem_range.2 hj)) ?_⟩
    rcases e with e | e
    · refine Or.inl ⟨_, ⟨h1, h2, h4⟩, ?_⟩
      show smulH (toSL (borRep j)) (smulH (toSL g)⁻¹ y) = _
      rw [← smulH_mul, e]; congr 1
      simp only [map_mul, map_inv]; group
    · refine Or.inr ⟨_, ⟨h1, h2, h4⟩, ?_⟩
      show smulH (toSL (borRep j * negOne)) (smulH (toSL g)⁻¹ y) = _
      rw [← smulH_mul, e]; congr 1
      simp only [map_mul, map_inv]; group
  · -- disjoint horoballs
    intro c c' y h1 h2
    rw [hnull, hsize, inv_mul_lt_iff₀ y.pos, mul_one] at h1 h2
    have h3 := dt_eq_zero_of_mem h1 h2
    rw [hvec c, hvec c'] at h3
    have hb : ∀ γ, ρ γ ∈ borGroup := fun γ => hr ▸ ⟨γ, rfl⟩
    have h4 := (borromean_cusps (hb _) (hb _) (hkc c) (hkc c') h3).2
    rw [← hvec c, ← hvec c', ← hpar, ← hpar, ← map_inv] at h4
    rcases h4 with h4 | h4
    · exact Subtype.ext (hinj h4)
    · obtain ⟨δ, hδ⟩ := exists_deg borWord_valid
      have h5 := congrArg δ (hinj h4)
      rw [map_inv, hδ _ c.2, hδ _ c'.2, ← ofAdd_neg] at h5
      exact absurd (Multiplicative.ofAdd.injective h5) (by decide)
  · exact Set.Finite.preimage hinj.injOn (finite_dist_le r)

end MathlibExt.LinkVolume
