/-
# The volume-order rule for the lepton volume carriers

Thread "Derive the electron's categorical weight" (2026-11-27). Owner card: "Volume-order rule
(4₁, then 5₂)". Audit: `docs/audits/2026-11-27-electron-categorical-weight.md` §12. Probe:
`computations/probes/coloured_ladder/volume_order_rule_probe.py`.

The ruled lepton words `Δ, Δ³, Δ⁵` have `Vol = 0` (periodic braids, torus-type closures), so a
volume chart cannot come from them (`prop:vol-through-tau`). The rule tested here assigns the
generation `g ≥ 1` the `g`-th smallest hyperbolic knot volume. This order is a theorem of
hyperbolic geometry, cited and not proved here: `4₁` is the smallest (Cao–Meyerhoff 2001), and
`5₂` is the next (Gabai–Haraway–Meyerhoff–Thurston–Yarmola). On the corpus volume chart
`m_g/m_e = Vol_g/ℏ_q²` this gives, over any strictly ordered commutative ring
(division is `Ring.inverse`, with `ℏ_q` and `Vol₁` units):

* `ratio_q_free`: `m_τ/m_μ = Vol₂/Vol₁`. It does not depend on `q`, so the rule cannot be tuned
  through `q₀`.
* `ratio_gt_one`: the tau is heavier than the muon, because the volumes are ordered.
* `ratio_lt`: if `Vol₂ < c·Vol₁`, then `m_τ/m_μ < c`.

The probe gives `Vol(5₂)/Vol(4₁) = 1.39323`. The measured ratio enters only in the probe's
comparison block. No knot is chosen to match it.
-/
import Mathlib.Tactic

namespace QOU.Observations.VolumeOrderRule

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The volume-order rule: generation `1` (muon) and `2` (tau) carry the first and second
hyperbolic knot volumes, which are positive and strictly ordered. -/
structure Rule (K : Type*) [CommRing K] [LinearOrder K] where
  vol1 : K
  vol2 : K
  pos1 : 0 < vol1
  lt12 : vol1 < vol2

/-- The volume chart `m_g/m_e = Vol_g/ℏ²` (`ℏ⁻² = Ring.inverse (ℏ²)`). -/
noncomputable def massMu (R : Rule K) (h : K) : K := R.vol1 * Ring.inverse (h ^ 2)
noncomputable def massTau (R : Rule K) (h : K) : K := R.vol2 * Ring.inverse (h ^ 2)

omit [IsStrictOrderedRing K] in
/-- **`m_τ/m_μ = Vol₂/Vol₁`, independent of `ℏ_q`.** -/
theorem ratio_q_free (R : Rule K) (h : K) (hh : IsUnit h) :
    massTau R h * Ring.inverse (massMu R h) = R.vol2 * Ring.inverse R.vol1 := by
  unfold massTau massMu
  have hc := Ring.mul_inverse_cancel _ (hh.pow 2)
  have e : Ring.inverse (Ring.inverse (h ^ 2)) = h ^ 2 :=
    Ring.inverse_unit (⟨Ring.inverse (h ^ 2), h ^ 2, by rw [mul_comm]; exact hc, hc⟩ : Kˣ)
  rw [Ring.mul_inverse_rev, e]
  linear_combination R.vol2 * Ring.inverse R.vol1 * hc

private lemma inv_pos {a : K} (ha : 0 < a) (hu : IsUnit a) : 0 < Ring.inverse a :=
  (pos_iff_pos_of_mul_pos ((Ring.mul_inverse_cancel a hu).symm ▸ one_pos :
    0 < a * Ring.inverse a)).mp ha

theorem ratio_gt_one (R : Rule K) (h : K) (hh : IsUnit h) (hv : IsUnit R.vol1) :
    1 < massTau R h * Ring.inverse (massMu R h) := by
  rw [ratio_q_free R h hh, ← Ring.mul_inverse_cancel _ hv]
  exact mul_lt_mul_of_pos_right R.lt12 (inv_pos R.pos1 hv)

theorem ratio_lt (R : Rule K) (h : K) (hh : IsUnit h) (hv : IsUnit R.vol1) (c : K)
    (hc : R.vol2 < c * R.vol1) :
    massTau R h * Ring.inverse (massMu R h) < c := by
  rw [ratio_q_free R h hh]
  calc R.vol2 * Ring.inverse R.vol1 < c * R.vol1 * Ring.inverse R.vol1 :=
        mul_lt_mul_of_pos_right hc (inv_pos R.pos1 hv)
    _ = c := by rw [mul_assoc, Ring.mul_inverse_cancel _ hv, mul_one]

end QOU.Observations.VolumeOrderRule
