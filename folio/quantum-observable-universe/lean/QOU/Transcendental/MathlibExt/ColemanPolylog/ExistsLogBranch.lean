/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.LogSeriesMul
import QOU.Transcendental.MathlibExt.ColemanPolylog.OneUnits

/-!
# A branch of the logarithm exists

Archimedean step: T3 `exists_logBranch`

The logarithm series is a homomorphism on the group `1 + 𝔪`. It extends to all of `K^×`, because `K`
is a rational vector space, so an injective abelian group.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

variable (p K) in
include hp in
/-- Over every complete ultrametric field over `ℚ_p` there is a branch of the logarithm. -/
theorem exists_logBranch : ∃ log : K → K, IsLogBranch log := by
  haveI := charZero_of_padic p K
  have hc (x : K) : ∃ v, ‖x‖ < 1 → HasSum (fun j => logCoeff K j * x ^ j) v := by
    by_cases hx : ‖x‖ < 1
    · exact ⟨_, fun _ => ((conv_logCoeff (K := K) p).summable hx).hasSum⟩
    · exact ⟨0, fun h => absurd h hx⟩
  choose f hf using hc
  let φ : Additive (oneUnits K) →+ K := AddMonoidHom.mk'
    (fun u => f (((Additive.toMul u : oneUnits K) : Kˣ) - 1 : K)) fun a b => by
      have ha : ‖((Additive.toMul a : oneUnits K) : Kˣ) - (1 : K)‖ < 1 := (Additive.toMul a).2
      have hb : ‖((Additive.toMul b : oneUnits K) : Kˣ) - (1 : K)‖ < 1 := (Additive.toMul b).2
      rw [← logSeries_mul p hf ha hb]
      refine congrArg f ?_
      show (((Additive.toMul a : oneUnits K) : Kˣ) : K) * ((Additive.toMul b : oneUnits K) : Kˣ) -
          1 = _
      ring
  obtain ⟨g, hg⟩ := (baer_of_rat K).extension_property_addMonoidHom
    (MonoidHom.toAdditive (oneUnits K).subtype)
    (fun a b h => (Subtype.val_injective h : _)) φ
  choose u hu using fun x : K => show ∃ u : Kˣ, x ≠ 0 → (u : K) = x from by
    by_cases h : x = 0
    · exact ⟨1, fun h' => absurd h h'⟩
    · exact ⟨Units.mk0 x h, fun _ => rfl⟩
  refine ⟨fun x => g (Additive.ofMul (u x)), fun x y hx hy => ?_, fun z hz => ?_⟩
  · rw [← map_add, ← ofMul_mul]
    congr 2
    exact Units.ext (by rw [hu _ (mul_ne_zero hx hy), Units.val_mul, hu x hx, hu y hy])
  · have h1 : (1 + z) ≠ 0 := norm_ne_zero_iff.1 (by
      rw [(norm_eq_of_sub_lt (x := 1 + z) (y := 1) (by simpa using hz)).trans norm_one]
      exact one_ne_zero)
    have hm : u (1 + z) ∈ oneUnits K := by
      show ‖(u (1 + z) : K) - 1‖ < 1
      rw [hu _ h1, add_sub_cancel_left]; exact hz
    have h2 := DFunLike.congr_fun hg (Additive.ofMul ⟨u (1 + z), hm⟩)
    have h3 : g (Additive.ofMul (u (1 + z))) = f z := by
      refine h2.trans ?_
      show f ((u (1 + z) : K) - 1) = f z
      rw [hu _ h1, add_sub_cancel_left]
    show HasSum _ (g (Additive.ofMul (u (1 + z))))
    rw [h3]
    have h4 := (hasSum_nat_add_iff' 1).2 (hf z hz)
    simp only [logCoeff, range_one, sum_singleton, if_pos, zero_mul, sub_zero, Nat.add_eq_zero,
      one_ne_zero, and_false, if_false, Nat.add_sub_cancel] at h4
    convert h4 using 1
    funext j
    rw [div_eq_mul_inv]; ring

end MathlibExt.ColemanPolylog
