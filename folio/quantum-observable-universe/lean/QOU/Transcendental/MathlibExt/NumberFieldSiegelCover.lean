import MathlibExt.NumberFieldReduction
import QOU.Transcendental.MathlibExt.UnitBalance

/-!
# Reduction theory for `GL_N` over a number field

Let `K` be a number field of degree `d`, with `E = K ⊗ ℝ` its mixed space. Every
`g ∈ GL_N(E)` lies in `S · C · GL_N(𝓞 K)` for a Siegel set `S` and a finite set `C`:
`exists_siegel_cover_log`. A frame is Siegel when its Gram–Schmidt squared lengths `d_j` are
units of `E` balanced across the places, consecutive norms satisfy `N(d_j) ≤ t N(d_{j+1})`, and its
Gram–Schmidt coefficients are bounded at every place; the balance is stated here in logarithmic
coordinates, `|log |d_j|_w - log N(d_j) / d| ≤ log ρ`.

The algebraic reduction (`exists_siegel_cover` in `MathlibExt/NumberFieldReduction.lean`) takes
balancing by units as a hypothesis. This module discharges it from Dirichlet's unit theorem in the
form `exists_unit_smul_log_le`, applied to the square-root point of `e`: its absolute values are
`|e|_w ^ (1/2)`, so a unit `u` balancing it balances `u* u e`, whose absolute values are the
squares.

Archimedean step: T3 exists_siegel_cover_log
-/

namespace NumberField.mixedEmbedding

open NumberField NumberField.InfinitePlace StarDot Module

variable {K : Type*} [Field K] [NumberField K]

/-- **Reduction theory for `GL_N` over a number field.** There are constants `ρ ≥ 1, t, c` and a
finite set `F` of `𝓞 K`-linear automorphisms of `K^N` such that for every `g ∈ GL_N(K ⊗ ℝ)` there
are `X' ∈ F` and `γ ∈ GL_N(𝓞 K)` making the frame `g γ X' e_j` Siegel, with its torus
coordinates balanced in logarithmic form. -/
theorem exists_siegel_cover_log (N : ℕ) :
    ∃ ρ t c : ℝ, 1 ≤ ρ ∧ ∃ F : Set ((Fin N → K) ≃ₗ[𝓞 K] (Fin N → K)), F.Finite ∧
      ∀ g : (Fin N → mixedSpace K) ≃ₗ[mixedSpace K] (Fin N → mixedSpace K),
      ∃ X' ∈ F, ∃ γ : (Fin N → K) ≃ₗ[𝓞 K] (Fin N → K),
        (intLattice K N).map (γ : (Fin N → K) →ₗ[𝓞 K] (Fin N → K)) = intLattice K N ∧
        SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => mixedEmbedding K (γ (X' (Pi.single ⟨j, h⟩ 1)) i)) else 0) ∧
        ∀ j < N, ∀ w : InfinitePlace K,
          |Real.log (normAtPlace w (dot (gs (fun j => if h : j < N then
              g (fun i => mixedEmbedding K (γ (X' (Pi.single ⟨j, h⟩ 1)) i)) else 0) j)
              (gs (fun j => if h : j < N then
              g (fun i => mixedEmbedding K (γ (X' (Pi.single ⟨j, h⟩ 1)) i)) else 0) j))) -
            Real.log (mixedEmbedding.norm (dot (gs (fun j => if h : j < N then
              g (fun i => mixedEmbedding K (γ (X' (Pi.single ⟨j, h⟩ 1)) i)) else 0) j)
              (gs (fun j => if h : j < N then
              g (fun i => mixedEmbedding K (γ (X' (Pi.single ⟨j, h⟩ 1)) i)) else 0) j))) *
              (finrank ℚ K : ℝ)⁻¹| ≤ Real.log ρ := by
  set d := finrank ℚ K
  have hd : (0 : ℝ) < d := by exact_mod_cast (Module.finrank_pos (R := ℚ) (M := K))
  obtain ⟨R₀, hR₀⟩ := exists_unit_smul_log_le K
  set R := max R₀ 0
  set ρ := Real.exp (2 * d * R)
  have hρ1 : 1 ≤ ρ := Real.one_le_exp (by positivity)
  have hρ : 0 < ρ := Real.exp_pos _
  -- unit balancing, from the square-root point
  have hb : UnitBalance K ρ := by
    intro e he
    have hpos : ∀ w, 0 < normAtPlace w e := fun w =>
      (normAtPlace_nonneg w e).lt_of_ne (mixedEmbedding.norm_ne_zero_iff.mp he w).symm
    set x : mixedSpace K := (fun w => Real.sqrt (normAtPlace w.1 e),
      fun w => ((Real.sqrt (normAtPlace w.1 e) : ℝ) : ℂ))
    have hx : ∀ w, normAtPlace w x = Real.sqrt (normAtPlace w e) := by
      intro w
      rcases isReal_or_isComplex w with hw | hw
      · rw [normAtPlace_apply_of_isReal hw, Real.norm_of_nonneg (Real.sqrt_nonneg _)]
      · rw [normAtPlace_apply_of_isComplex hw, Complex.norm_real,
          Real.norm_of_nonneg (Real.sqrt_nonneg _)]
    have hxe : mixedEmbedding.norm x ^ 2 = mixedEmbedding.norm e := by
      simp only [mixedEmbedding.norm_apply, hx, ← Finset.prod_pow]
      refine Finset.prod_congr rfl fun w _ => ?_
      rw [← pow_mul, mul_comm, pow_mul, Real.sq_sqrt (normAtPlace_nonneg w e)]
    have hxn : mixedEmbedding.norm x ≠ 0 := by
      intro h
      rw [h, zero_pow two_ne_zero] at hxe
      exact he hxe.symm
    obtain ⟨u, hu⟩ := hR₀ x hxn
    refine ⟨u, fun w => ?_⟩
    set f := star (mixedEmbedding K (u : K)) * mixedEmbedding K (u : K) * e
    have hf : normAtPlace w f = normAtPlace w (u • x) ^ 2 := by
      have : normAtPlace w f = normAtPlace w (mixedEmbedding K (u : K)) ^ 2 * normAtPlace w e := by
        rw [map_mul, normAtPlace_star_mul]
      rw [this, unitSMul_smul, map_mul, hx, mul_pow, Real.sq_sqrt (normAtPlace_nonneg w e)]
    have hfn : mixedEmbedding.norm f = mixedEmbedding.norm e := by
      rw [map_mul, norm_star_mul, norm_unit, one_pow, one_mul]
    have hux : 0 < normAtPlace w (u • x) := by
      rw [unitSMul_smul, map_mul, hx]
      exact mul_pos (normAtPlace_pos_of_isUnit
        ((u.isUnit.map (algebraMap (𝓞 K) K)).map (mixedEmbedding K)) w)
        (Real.sqrt_pos.mpr (hpos w))
    have hxpos : 0 < mixedEmbedding.norm x :=
      (mixedEmbedding.norm_nonneg x).lt_of_ne hxn.symm
    have hepos : 0 < mixedEmbedding.norm e := by rw [← hxe]; positivity
    -- logarithmic form
    have hl := hu w
    have hlog_f : Real.log (normAtPlace w f) = 2 * Real.log (normAtPlace w (u • x)) := by
      rw [hf, Real.log_pow]
      norm_num
    have hlog_n : Real.log (mixedEmbedding.norm f) = 2 * Real.log (mixedEmbedding.norm x) := by
      rw [hfn, ← hxe, Real.log_pow]
      norm_num
    have hR : |Real.log (normAtPlace w (u • x)) -
        Real.log (mixedEmbedding.norm x) * (d : ℝ)⁻¹| ≤ R := hl.trans (le_max_left _ _)
    rw [abs_le] at hR
    have hfpos : 0 < normAtPlace w f := by rw [hf]; positivity
    have hfnpos : 0 < mixedEmbedding.norm f := by rw [hfn]; exact hepos
    have key1 : (d : ℝ) * Real.log (normAtPlace w f) ≤
        2 * d * R + Real.log (mixedEmbedding.norm f) := by
      rw [hlog_f, hlog_n]
      have := hR.2
      have h' : Real.log (mixedEmbedding.norm x) * (d : ℝ)⁻¹ * d =
          Real.log (mixedEmbedding.norm x) := by field_simp
      nlinarith
    have key2 : Real.log (mixedEmbedding.norm f) ≤
        2 * d * R + (d : ℝ) * Real.log (normAtPlace w f) := by
      rw [hlog_f, hlog_n]
      have := hR.1
      have h' : Real.log (mixedEmbedding.norm x) * (d : ℝ)⁻¹ * d =
          Real.log (mixedEmbedding.norm x) := by field_simp
      nlinarith
    constructor
    · calc normAtPlace w f ^ d = Real.exp (d * Real.log (normAtPlace w f)) := by
            rw [Real.exp_nat_mul, Real.exp_log hfpos]
        _ ≤ Real.exp (2 * d * R + Real.log (mixedEmbedding.norm f)) := Real.exp_le_exp.mpr key1
        _ = ρ * mixedEmbedding.norm f := by rw [Real.exp_add, Real.exp_log hfnpos]
    · calc mixedEmbedding.norm f = Real.exp (Real.log (mixedEmbedding.norm f)) :=
            (Real.exp_log hfnpos).symm
        _ ≤ Real.exp (2 * d * R + d * Real.log (normAtPlace w f)) := Real.exp_le_exp.mpr key2
        _ = ρ * normAtPlace w f ^ d := by
            rw [Real.exp_add, Real.exp_nat_mul, Real.exp_log hfpos]
  obtain ⟨t, c, F, hF, hcov⟩ := exists_siegel_cover (N := N) hρ hb
  refine ⟨ρ, t, c, hρ1, F, hF, fun g => ?_⟩
  obtain ⟨X', hX', γ, hγ, hS⟩ := hcov g
  refine ⟨X', hX', γ, hγ, hS, fun j hj w => ?_⟩
  obtain ⟨hu, hbal⟩ := hS.1 j hj
  set e := dot (gs (fun j => if h : j < N then
    g (fun i => mixedEmbedding K (γ (X' (Pi.single ⟨j, h⟩ 1)) i)) else 0) j)
    (gs (fun j => if h : j < N then
    g (fun i => mixedEmbedding K (γ (X' (Pi.single ⟨j, h⟩ 1)) i)) else 0) j)
  have ha := normAtPlace_pos_of_isUnit hu w
  have hn := norm_pos_of_isUnit hu
  have hd1 : (1 : ℝ) ≤ d := by exact_mod_cast (Module.finrank_pos (R := ℚ) (M := K))
  have hlρ : 0 ≤ Real.log ρ := Real.log_nonneg hρ1
  have h1 : (d : ℝ) * Real.log (normAtPlace w e) ≤ Real.log ρ + Real.log (mixedEmbedding.norm e) := by
    have := Real.log_le_log (by positivity) (hbal w).1
    rwa [Real.log_pow, Real.log_mul hρ.ne' hn.ne'] at this
  have h2 : Real.log (mixedEmbedding.norm e) ≤ Real.log ρ + d * Real.log (normAtPlace w e) := by
    have := Real.log_le_log hn (hbal w).2
    rwa [Real.log_mul hρ.ne' (by positivity), Real.log_pow] at this
  have hdl : (d : ℝ) * (Real.log (normAtPlace w e) - Real.log (mixedEmbedding.norm e) * (d : ℝ)⁻¹) =
      d * Real.log (normAtPlace w e) - Real.log (mixedEmbedding.norm e) := by
    field_simp
  rw [abs_le]
  constructor
  · refine le_of_mul_le_mul_left ?_ hd
    rw [hdl]
    nlinarith
  · refine le_of_mul_le_mul_left ?_ hd
    rw [hdl]
    nlinarith

end NumberField.mixedEmbedding
