import Mathlib.Tactic

/-!
# M_tower front F10n: the cluster ratio is normalisation-free

Probe-side Lean for `computations/probes/mtower/f10n_probe.py` (epic `qou-mfx2`).

* `kappa_norm_free`: the state-normalised fidelity is `R*_state = d^(2n−2) · R*` with `d = [k+1]`. The bound word and
  its unlinked baseline live on the same `n` strands, so `κ = R*(unlinked)/R*(bound) = R*_state(unlinked)/R*_state(bound)`.
  The Markov-invariant normalisation and the Cauchy–Schwarz (state) normalisation give the same `κ`.
* `split_union_norm`: if `J(⊔ W_i) = Π J(W_i)` and `J((⊔W_i)*(⊔W_i)) = Π J(W_i* W_i)` with `n = Σ n_i`, then
  `R*(⊔W_i) = d^(2 − 2A) · Π R*(W_i)`, stated for two pieces: `d^(2 − (a + b)) · (X Y)/(U V)² =
  d^(−2) · (d^(2 − a) X / U²) · (d^(2 − b) Y / V²)`.
-/

namespace QOU.MTowerF10n

theorem kappa_norm_free {c Ru Rb : ℝ} (hc : c ≠ 0) (hb : Rb ≠ 0) :
    (c * Ru) / (c * Rb) = Ru / Rb := by
  field_simp

theorem split_union_norm {d X Y U V : ℝ} (hd : d ≠ 0) (hU : U ≠ 0) (hV : V ≠ 0) (a b : ℤ) :
    d ^ (2 - (a + b)) * (X * Y) / (U * V) ^ 2 =
      d ^ (-2 : ℤ) * (d ^ (2 - a) * X / U ^ 2) * (d ^ (2 - b) * Y / V ^ 2) := by
  have : d ^ (2 - (a + b)) = d ^ (-2 : ℤ) * d ^ (2 - a) * d ^ (2 - b) := by
    rw [← zpow_add₀ hd, ← zpow_add₀ hd]; congr 1; ring
  rw [this]
  field_simp

end QOU.MTowerF10n

namespace QOU.MTowerF10n

/-- For a BRAID coupler `C` the bound word `W_b = W_u C` has `W_b* W_b = C⁻¹ (W_u* W_u) C` (F10m `conj_pair`), so
`J(W_b* W_b) = J(W_u* W_u) =: P`. With `R* = c · P / J(W)²` the cluster ratio is the squared linear-trace ratio:
`κ = R*(W_u)/R*(W_b) = (J(W_b)/J(W_u))²`. The paired-word content cancels; the hybrid adds nothing beyond `τ`. -/
theorem kappa_eq_trace_ratio_sq {c P Ju Jb : ℝ} (hc : c ≠ 0) (hP : P ≠ 0) (hu : Ju ≠ 0) (hb : Jb ≠ 0) :
    (c * P / Ju ^ 2) / (c * P / Jb ^ 2) = (Jb / Ju) ^ 2 := by
  field_simp

end QOU.MTowerF10n
