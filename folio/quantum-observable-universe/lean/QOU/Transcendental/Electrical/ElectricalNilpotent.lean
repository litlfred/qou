import MathlibExt.Electrical.ElectricalExpBraid
import Mathlib.Analysis.RCLike.Basic

/-!
# Bounded electrical generators are nilpotent

In a normed algebra over `ℝ` or `ℂ`, a pair of elements with the electrical Serre relations and
`t ≠ 0` consists of nilpotent elements. For `h = e f - f e` the relations give
`h eⁿ - eⁿ h = 2 t n eⁿ` (`SerrePair.comm_pow`), and the left side is at most `2 ‖h‖ ‖eⁿ‖`, so
`eⁿ = 0` as soon as `n > ‖h‖ / ‖t‖`.

For `t = 0` this fails, for example for `f = 0` and any `e`.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Section 4. [lam-pylyavskyy2015]
-/

namespace QOU.Transcendental.Electrical

open MathlibExt.Electrical.ExpBraid

/-- In a normed algebra the electrical relations with `t ≠ 0` make the generators nilpotent. -/
theorem isNilpotent_of_serrePair {𝕜 A : Type*} [RCLike 𝕜] [NormedRing A] [NormedAlgebra 𝕜 A]
    {t : 𝕜} (ht : t ≠ 0) {e f : A} (h : SerrePair t e f) : IsNilpotent e := by
  obtain ⟨n, hn⟩ := exists_nat_gt (‖e * f - f * e‖ / ‖t‖)
  refine ⟨n, ?_⟩
  by_contra he
  have hpos : 0 < ‖e ^ n‖ := norm_pos_iff.mpr he
  have htp : 0 < ‖t‖ := norm_pos_iff.mpr ht
  have h1 : ‖(2 * t * n) • e ^ n‖ ≤ 2 * ‖e * f - f * e‖ * ‖e ^ n‖ := by
    rw [← h.comm_pow n]
    calc _ ≤ ‖(e * f - f * e) * e ^ n‖ + ‖e ^ n * (e * f - f * e)‖ := norm_sub_le _ _
      _ ≤ ‖e * f - f * e‖ * ‖e ^ n‖ + ‖e ^ n‖ * ‖e * f - f * e‖ :=
        add_le_add (norm_mul_le _ _) (norm_mul_le _ _)
      _ = _ := by ring
  rw [norm_smul, norm_mul, norm_mul, RCLike.norm_natCast, RCLike.norm_ofNat] at h1
  have h2 := le_of_mul_le_mul_right h1 hpos
  rw [div_lt_iff₀ htp] at hn
  linarith

end QOU.Transcendental.Electrical
