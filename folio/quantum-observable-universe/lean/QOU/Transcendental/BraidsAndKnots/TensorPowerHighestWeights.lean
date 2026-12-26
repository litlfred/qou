import MathlibExt.UqSl2TensorInvariants
import BraidKnotOctonion.TwoRowSYTBallot
import QOU.Core.WenzlWeightsAreYLambda
import QOU.Nuclear.QDimNormalisation

/-!
# Every simple multiplicity of `V^{⊗n}` for `U_q(sl₂)`

`UqSl2Mod.TensorInvariants` counts the invariants of `V^{⊗2k}` (the trivial summand). This
file counts every summand. The multiplicity of the simple module of highest weight `n − 2d`
in `V^{⊗n}` is the dimension of its highest-weight space

  `HW_{n−2d} = {v : K^{1/2} v = t^{n−2d} v, E v = 0}`,

and that dimension is the ballot number `C(n,d) − C(n,d−1)` (reflection formula), which is
also the number of standard Young tableaux of the two-row shape `(n − d, d)`: the Hecke block
that pairs with that simple module under quantum Schur–Weyl duality.

The argument is the one used for the invariants, at every weight `m = n − 2d ≥ 0`:

* `F` is injective on weight `m + 2 > 0` (`eq_zero_of_f_eq_zero_of_pos`), by the commutator
  `[E, F] = (K − K⁻¹)/(q − q⁻¹)` paired with the positive invariant form;
* so `E F` is injective on weight `m + 2`, so `E : V_m → V_{m+2}` is onto;
* rank–nullity: `dim HW_m = dim V_m − dim V_{m+2} = C(n,d) − C(n,d−1)`.

On the trace side (`markov_trace_tensor_power`), the convention-D Markov trace weights the
summand of highest weight `n − 2d` by the Ocneanu weight of the shape `(n − d, d)` at
`z_D = q³/(q² + 1)`, which is `[n − 2d + 1]_q / [2]_q^n` (`ocneanuWeight_twoRow_eq_yw`). Summed
against the multiplicities proved here, the weights give `1`: the trace is normalised on the
actual decomposition of `V^{⊗n}`, not only on the formal ballot numbers.

No `sorry`, no axiom, no fitted input. The inputs are `0 < t` and `t ≠ 1` (`q = t²` real).

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VI–VII
-- Ref: [goodman-delaharpe-jones1989] Goodman, de la Harpe, Jones, "Coxeter graphs and towers
--   of algebras", §2.8
-/

namespace QOU.BraidsAndKnots.TensorPowerHighestWeights

open Module UqSl2Mod.TensorInvariants QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.TwoRowSYTBallot

variable {t s : ℝ}

namespace HRep

variable (ρ : HRep t s)

/-- The weight space `K^{1/2} = c`. -/
abbrev wt (c : ℝ) : Submodule ℝ ρ.M := Module.End.eigenspace ρ.h c

/-- The highest-weight vectors of weight `c`: `K^{1/2} v = c v` and `E v = 0`. -/
def hw (c : ℝ) : Submodule ℝ ρ.M := LinearMap.ker ρ.e ⊓ HRep.wt ρ c

theorem e_mem_wt {c : ℝ} {x : ρ.M} (hx : x ∈ HRep.wt ρ c) : ρ.e x ∈ HRep.wt ρ (c * (t * t)) := by
  rw [Module.End.mem_eigenspace_iff] at hx ⊢
  rw [ρ.he, hx, map_smul, smul_smul, mul_comm]

theorem f_mem_wt (ht : 0 < t) {c : ℝ} {x : ρ.M} (hx : x ∈ HRep.wt ρ (c * (t * t))) :
    ρ.f x ∈ HRep.wt ρ c := by
  rw [Module.End.mem_eigenspace_iff] at hx ⊢
  have h1 := ρ.hf x
  rw [hx, map_smul] at h1
  have h2 : (t * t) • ρ.h (ρ.f x) = (t * t) • (c • ρ.f x) := by
    rw [h1, smul_smul, mul_comm]
  exact smul_right_injective _ (by positivity : t * t ≠ 0) h2

theorem hi_of_wt {c : ℝ} (hc : c ≠ 0) {x : ρ.M} (hx : x ∈ HRep.wt ρ c) : ρ.hi x = c⁻¹ • x := by
  rw [Module.End.mem_eigenspace_iff] at hx
  have h1 : x = c • ρ.hi x := by
    conv_lhs => rw [← ρ.hi_h x]
    rw [hx, map_smul]
  conv_rhs => rw [h1]
  rw [smul_smul, inv_mul_cancel₀ hc, one_smul]

/-- **`F` is injective on a weight of the same sign as `q − q⁻¹`.** For `c = t^{m}` with
`m > 0` this is the statement that there is no lowest-weight vector of positive weight. -/
theorem eq_zero_of_f_eq_zero_of_pos {c : ℝ} (hc : c ≠ 0)
    (hpos : 0 < (t * t - s * s) * (c * c - c⁻¹ * c⁻¹)) {x : ρ.M} (hx : x ∈ HRep.wt ρ c)
    (hf : ρ.f x = 0) : x = 0 := by
  have h1 := ρ.ef x
  have hhx : ρ.h x = c • x := by rw [Module.End.mem_eigenspace_iff] at hx; exact hx
  have hhix := HRep.hi_of_wt ρ hc hx
  rw [hf, map_zero, zero_sub, hhx, map_smul, hhx, hhix, map_smul, hhix, smul_smul,
    smul_smul] at h1
  have h2 := congrArg (ρ.B x) h1
  simp only [map_smul, map_neg, map_sub, smul_eq_mul] at h2
  rw [← ρ.B_e] at h2
  have h4 := ρ.B_self_nonneg (ρ.e x)
  have h5 := ρ.B_self_nonneg x
  apply ρ.eq_zero_of_B_self
  have h6 : (t * t - s * s) * (t * t - s * s) * ρ.B (ρ.e x) (ρ.e x) =
      -((t * t - s * s) * (c * c - c⁻¹ * c⁻¹) * ρ.B x x) := by
    linear_combination -(t * t - s * s) * h2
  nlinarith [mul_self_nonneg (t * t - s * s), mul_nonneg (mul_self_nonneg (t * t - s * s)) h4]

/-- `E : V_c → V_{c t²}`. -/
noncomputable def eWt (c : ℝ) : HRep.wt ρ c →ₗ[ℝ] HRep.wt ρ (c * (t * t)) :=
  ρ.e.restrict fun _ hx => HRep.e_mem_wt ρ hx

/-- `F : V_{c t²} → V_c`. -/
noncomputable def fWt (ht : 0 < t) (c : ℝ) : HRep.wt ρ (c * (t * t)) →ₗ[ℝ] HRep.wt ρ c :=
  ρ.f.restrict fun _ hx => HRep.f_mem_wt ρ ht hx

/-- **`E : V_c → V_{c t²}` is onto** when `F` is injective on `V_{c t²}`. -/
theorem eWt_surjective (ht : 0 < t) {c : ℝ} (hc : c * (t * t) ≠ 0)
    (hpos : 0 < (t * t - s * s) * ((c * (t * t)) * (c * (t * t)) -
      (c * (t * t))⁻¹ * (c * (t * t))⁻¹)) :
    Function.Surjective (HRep.eWt ρ c) := by
  have hinj : Function.Injective ((HRep.eWt ρ c).comp (HRep.fWt ρ ht c)) := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro w hw
    have h1 : ρ.e (ρ.f (w : ρ.M)) = 0 := by
      have := congrArg Subtype.val hw
      simpa [eWt, fWt] using this
    have h2 : ρ.f (w : ρ.M) = 0 := by
      apply ρ.eq_zero_of_B_self
      rw [← ρ.B_e, h1, map_zero, LinearMap.zero_apply]
    exact Subtype.ext (HRep.eq_zero_of_f_eq_zero_of_pos ρ hc hpos w.2 h2)
  intro w
  obtain ⟨u, hu⟩ := (LinearMap.injective_iff_surjective.mp hinj) w
  exact ⟨_, hu⟩

/-- **`dim HW_c + dim V_{c t²} = dim V_c`.** -/
theorem finrank_hw_add (ht : 0 < t) {c : ℝ} (hc : c * (t * t) ≠ 0)
    (hpos : 0 < (t * t - s * s) * ((c * (t * t)) * (c * (t * t)) -
      (c * (t * t))⁻¹ * (c * (t * t))⁻¹)) :
    finrank ℝ (HRep.hw ρ c) + finrank ℝ (HRep.wt ρ (c * (t * t))) = finrank ℝ (HRep.wt ρ c) := by
  have h1 := LinearMap.finrank_range_add_finrank_ker (HRep.eWt ρ c)
  rw [LinearMap.range_eq_top.mpr (HRep.eWt_surjective ρ ht hc hpos), finrank_top] at h1
  have h2 : HRep.hw ρ c = (LinearMap.ker (HRep.eWt ρ c)).map (HRep.wt ρ c).subtype := by
    ext v
    simp only [hw, Submodule.mem_inf, LinearMap.mem_ker, Submodule.mem_map,
      Submodule.subtype_apply]
    constructor
    · rintro ⟨he, hv⟩
      exact ⟨⟨v, hv⟩, Subtype.ext (by simpa [eWt] using he), rfl⟩
    · rintro ⟨w, hw, rfl⟩
      exact ⟨by simpa [eWt] using congrArg Subtype.val hw, w.2⟩
  have h3 : finrank ℝ (HRep.hw ρ c) = finrank ℝ (LinearMap.ker (HRep.eWt ρ c)) := by
    rw [h2]
    exact (Submodule.equivMapOfInjective _ (Submodule.injective_subtype _) _).finrank_eq.symm
  rw [h3]
  omega

end HRep

/-- For `t > 0`, `t ≠ 1`, `s = t⁻¹` and `p ≥ 1`, the numbers `t² − s²` and `c² − c⁻²` with
`c = t^p` have the same sign. -/
theorem sign_pos (hts : t * s = 1) (ht : 0 < t) (ht1 : t ≠ 1) {p : ℕ} (hp : 1 ≤ p) :
    0 < (t * t - s * s) * (t ^ p * t ^ p - (t ^ p)⁻¹ * (t ^ p)⁻¹) := by
  have hs : s = t⁻¹ := eq_inv_of_mul_eq_one_right hts
  subst hs
  have hc : 0 < t ^ p := pow_pos ht p
  rcases lt_or_gt_of_ne ht1 with h | h
  · have hcl : t ^ p < 1 := pow_lt_one₀ ht.le h (by omega)
    have hti : 1 < t⁻¹ := one_lt_inv₀ ht |>.2 h
    have hci : 1 < (t ^ p)⁻¹ := one_lt_inv₀ hc |>.2 hcl
    have a : t * t - t⁻¹ * t⁻¹ < 0 := by nlinarith
    have b : t ^ p * t ^ p - (t ^ p)⁻¹ * (t ^ p)⁻¹ < 0 := by nlinarith
    exact mul_pos_of_neg_of_neg a b
  · have hcl : 1 < t ^ p := one_lt_pow₀ h (by omega)
    have hti : t⁻¹ < 1 := inv_lt_one_of_one_lt₀ h
    have hci : (t ^ p)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hcl
    have hti0 : 0 < t⁻¹ := inv_pos.2 ht
    have hci0 : 0 < (t ^ p)⁻¹ := inv_pos.2 hc
    have a : 0 < t * t - t⁻¹ * t⁻¹ := by nlinarith
    have b : 0 < t ^ p * t ^ p - (t ^ p)⁻¹ * (t ^ p)⁻¹ := by nlinarith
    exact mul_pos a b

/-- **Reflection formula.** For `2d ≤ n`, the highest-weight space of weight `n − 2d` in
`V^{⊗n}` has dimension `C(n,d) − C(n,d−1)`: this is the multiplicity of the simple module of
highest weight `n − 2d`. -/
theorem finrank_hw_tpow (hts : t * s = 1) (ht : 0 < t) (ht1 : t ≠ 1) {n d : ℕ}
    (hd : 2 * d ≤ n) :
    (finrank ℝ (HRep.hw (tpow hts ht n) (t ^ ((n : ℤ) - 2 * d))) : ℤ) = ballot n d := by
  set ρ := tpow hts ht n
  set p := n - 2 * d + 2 with hp
  have hc : t ^ ((n : ℤ) - 2 * d) * (t * t) = t ^ p := by
    rw [← zpow_natCast, hp, ← zpow_two, ← zpow_add₀ ht.ne']
    congr 1; push_cast [hd]; omega
  have hpos := sign_pos hts ht ht1 (p := p) (by omega)
  have key := HRep.finrank_hw_add ρ ht (c := t ^ ((n : ℤ) - 2 * d)) (by rw [hc]; positivity)
    (by rw [hc]; exact hpos)
  have w0 := finrank_weight hts ht ht1 n d
  have w2 := finrank_weight hts ht ht1 n ((d : ℤ) - 1)
  have e2 : t ^ ((n : ℤ) - 2 * ((d : ℤ) - 1)) = t ^ ((n : ℤ) - 2 * d) * (t * t) := by
    rw [hc, ← zpow_natCast, hp]; congr 1; push_cast [hd]; omega
  rw [e2] at w2
  have hb0 : binom n (d : ℤ) = n.choose d := by simp [binom]
  rw [w0, w2, hb0] at key
  cases d with
  | zero =>
      have hb1 : binom n (((0 : ℕ) : ℤ) - 1) = 0 := by simp [binom]
      rw [hb1, Nat.choose_zero_right] at key
      rw [ballot_zero]
      exact_mod_cast (by omega : finrank ℝ (HRep.hw ρ (t ^ ((n : ℤ) - 2 * ((0 : ℕ) : ℤ)))) = 1)
  | succ j =>
      have hb1 : binom n (((j + 1 : ℕ) : ℤ) - 1) = n.choose j := by
        simp only [binom]; rw [if_neg (by omega)]; congr 1; omega
      rw [hb1] at key
      rw [ballot_succ]
      omega

/-- **Module side = Hecke side, for every simple summand.** The multiplicity of the simple
module of highest weight `n − 2d` in `V^{⊗n}` is the number of standard Young tableaux of the
two-row shape `(n − d, d)`. -/
theorem finrank_hw_tpow_eq_numSYT (hts : t * s = 1) (ht : 0 < t) (ht1 : t ≠ 1) {n d : ℕ}
    (hd : 2 * d ≤ n) :
    (finrank ℝ (HRep.hw (tpow hts ht n) (t ^ ((n : ℤ) - 2 * d))) : ℤ) =
      numStandardYoungTableaux (twoRow (n - d) d (by omega)) := by
  rw [finrank_hw_tpow hts ht ht1 hd, numSYT_twoRow_eq_ballot,
    show n - d + d = n by omega]

/-- **The convention-D Markov trace is normalised on `V^{⊗n}`.** Weighting the multiplicity of
each simple summand (highest weight `n − 2d`) by the Ocneanu weight of the shape `(n − d, d)`
at `z_D = q³/(q² + 1)`, `q = t²`, gives total `1`. Indices `2d > n` carry no shape and are
set to `0`. -/
theorem markov_trace_tensor_power (hts : t * s = 1) (ht : 0 < t) (ht1 : t ≠ 1) (n : ℕ) :
    ∑ d ∈ Finset.range (n + 1),
      (if h : 2 * d ≤ n then
        (finrank ℝ (HRep.hw (tpow hts ht n) (t ^ ((n : ℤ) - 2 * d))) : ℝ) *
          ocneanuWeight (t * t) ((t * t) ^ 3 / ((t * t) ^ 2 + 1))
            (twoRow (n - d) d (by omega))
      else 0) = 1 := by
  set q := t * t with hq
  have hq0 : 0 < q := by positivity
  have hq1 : q ≠ 1 := by
    intro h
    have : (t - 1) * (t + 1) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h' | h'
    · exact ht1 (by linarith)
    · linarith
  have hq' : q - q⁻¹ ≠ 0 := by
    intro h
    have hq2 : q * q = 1 := by
      field_simp at h
      linear_combination h
    have : (q - 1) * (q + 1) = 0 := by linear_combination hq2
    rcases mul_eq_zero.mp this with h' | h'
    · exact hq1 (by linarith)
    · linarith
  have hs : q + q⁻¹ ≠ 0 := by positivity
  have hL := QOU.QBeta.TwoRowNormalisation.levelSum_eq_one q hq0.ne' hq' hs n
  rw [QOU.QBeta.TwoRowNormalisation.levelSum] at hL
  refine (Finset.sum_congr rfl fun d hd => ?_).trans hL
  by_cases h2 : 2 * d ≤ n
  · rw [dif_pos h2, QOU.Core.WenzlWeightsAreYLambda.ocneanuWeight_twoRow_eq_yw q hq0 hq1,
      show n - d + d = n by omega, show n - d - d + 1 = n + 1 - 2 * d by omega]
    congr 1
    rw [← QOU.QBeta.QDimNormalisation.ballot_cast]
    exact_mod_cast finrank_hw_tpow hts ht ht1 h2
  · rw [dif_neg h2]
    rcases Nat.lt_or_ge (n + 1) (2 * d) with h3 | h3
    · rw [show n + 1 - 2 * d = 0 by omega, QOU.QBeta.TwoRowNormalisation.yw_zero, mul_zero]
    · rw [QOU.QBeta.TwoRowNormalisation.ballot_eq_zero_of_two_mul_eq_succ n d (by omega),
        zero_mul]

end QOU.BraidsAndKnots.TensorPowerHighestWeights
