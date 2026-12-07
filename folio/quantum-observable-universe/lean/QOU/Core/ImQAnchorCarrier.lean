import Mathlib.Tactic

/-!
# The `Im(q)` anchor carrier: the algebraic half

Algebraic half of `QOU.Transcendental.Nuclear.ImQAnchorCarrier` (per-theorem strangler, shard
S1-nuclear). Same namespace, so every old name still resolves. The linear phase-channel
response `S = k·ε` over any commutative ring: it vanishes on the real substrate, it is odd, a
single global `ε` cannot realize two distinct targets, a per-anchor `ε` fits anything (for a
unit slope), and over an ordered ring a positive slope forces opposite-sign `ε` for
opposite-sign targets. Only the derivative `dS/dε = k` stays in the transcendental file.
-/

namespace QOU.QBeta.ImQAnchorCarrier

variable {K : Type*} [CommRing K]

/-- **Linear phase-channel response** `S = k·ε` in the substrate imaginary part
`ε = Im(q₀)`, with slope `k = (∂S/∂φ|₀)·(d arg u/dε|₀) = √3 r²/(q_r log q_r)` (probe:
`k = 0.651275` at the substrate). This is the leading form of the #4293 `nzImVolume`
under the `arg(u) ↔ Im(q₀)` linearization; nonlinear corrections do not rescue the
verdict (probe carries the exact, non-linearized comparison). -/
def phaseResponse (k ε : K) : K := k * ε

/-- **Real substrate ⇒ no signal** (`ε=0`), recovering #4293's real-ray
`nzImVolume_real_ray` in the linearized model. -/
theorem phaseResponse_real_zero (k : K) : phaseResponse k 0 = 0 := by
  simp [phaseResponse]

/-- **Odd in `ε`** — the merged parity `fig8Trace_im_odd` (`sign S = sign Im q`) at
the linear level: `S(−ε) = −S(ε)`. -/
theorem phaseResponse_odd (k ε : K) : phaseResponse k (-ε) = -phaseResponse k ε := by
  simp only [phaseResponse]; ring

/-- **FALSIFIABLE TEST — a single global `Im(q₀)` cannot realize the swing.** Both
anchors are two pins of the same `q₀`; in a *global* model they share the same
imaginary part `ε`, hence the same phase input, hence the **same** response
`phaseResponse k ε`. A single value cannot equal two distinct targets `S_p ≠ S_m`.
This is `QOU.QBeta.SRigidity.no_anchor_invariant_realizes_swing` for the `Im(q)`
channel: an anchor-invariant `Im(q₀)` is anchor-invariant DATA, and the quantitative
probe shows the residual `q_r`-difference channel is `6.6×10⁶` too weak. -/
theorem global_imq_cannot_realize_swing (k ε Sp Sm : K) (hswing : Sp ≠ Sm) :
    ¬ (Sp = phaseResponse k ε ∧ Sm = phaseResponse k ε) := by
  rintro ⟨hp, hm⟩
  exact hswing (hp.trans hm.symm)

/-- **THE FIT — per-anchor `Im(q)` fits ANY pair of residuals (unfalsifiable knob).**
For nonzero slope `k` and ANY targets `Sp, Sm`, there exist per-anchor imaginary
parts `εp, εm` with `phaseResponse k εp = Sp`, `phaseResponse k εm = Sm` (namely
`εp = k⁻¹ Sp`, `εm = k⁻¹ Sm`, for a unit `k`). Two free parameters fit two data points — the guardrail's
unfalsifiability made precise: a per-anchor `Im(q)` is a fit, never a measurement of
one substrate `Im(q₀)`. -/
theorem peranchor_imq_fits_anything (k : K) (hk : IsUnit k) (Sp Sm : K) :
    ∃ εp εm : K, phaseResponse k εp = Sp ∧ phaseResponse k εm = Sm := by
  have e := Ring.mul_inverse_cancel k hk
  refine ⟨Ring.inverse k * Sp, Ring.inverse k * Sm, ?_, ?_⟩ <;> simp only [phaseResponse]
  · linear_combination Sp * e
  · linear_combination Sm * e

/-- **Opposite-sign requirement (parity `fig8Trace_im_odd`).** With positive slope
`k>0`, realizing the observed `S_p < 0 < S_m` forces `ε_p < 0 < ε_m`: the required
`Im(q)` FLIPS SIGN between the anchors. The sign is set by *which lepton/baryon ratio
pins `q₀`* — a pinning choice with no independent predictor — which is precisely why
the per-anchor solve is a fit, not a substrate measurement. -/
theorem required_imq_opposite_sign [LinearOrder K] [IsStrictOrderedRing K] (k εp εm Sp Sm : K) (hk : 0 < k)
    (hp : phaseResponse k εp = Sp) (hm : phaseResponse k εm = Sm)
    (hSp : Sp < 0) (hSm : 0 < Sm) : εp < 0 ∧ 0 < εm := by
  simp only [phaseResponse] at hp hm
  refine ⟨?_, ?_⟩
  · have : k * εp < 0 := hp ▸ hSp
    nlinarith [this, hk]
  · have : 0 < k * εm := hm ▸ hSm
    nlinarith [this, hk]

/-- **The order-mismatch, stated structurally.** A single global `Im(q₀)=ε` feeds the
same magnitude to both anchors, so its *swing* is only the difference of the two
slopes `(k_p − k_m)·ε`. Since `k` is anchor-invariant to the `22 ppb` `q_r`
difference (`k_p = k_m` in the exact-equality idealization), that swing is exactly
zero — the residual real-part channel supplies it, and the probe measures that
channel at `6.6×10⁶` below the observed swing. -/
theorem global_imq_zero_swing_when_slopes_equal (kp km ε : K) (hk : kp = km) :
    phaseResponse kp ε - phaseResponse km ε = 0 := by
  simp only [phaseResponse, hk, sub_self]


end QOU.QBeta.ImQAnchorCarrier
