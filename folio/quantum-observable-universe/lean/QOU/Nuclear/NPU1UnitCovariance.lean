import QOU.Nuclear.NPSplitR2Structure

/-!
# Is the U-1 unit covariant? (2026-12-07)

Owner card 19:47:02Z, *"Draft PR, then test the U-1 unit"*. Audit
`docs/audits/2026-12-07-np-u1-unit-covariance.md`; probe `computations/probes/np_u1_unit/`
(preregistered, commit `ad62a77d5`).

U-1 gives `(m_n − m_p)/m_e = ε̂ · m_e^{cl} / m_rw`. Here `ε̂` (a per-state difference of sector class
masses), `m_e^{cl}` and `m_rw` are all class masses of `def:mass-identity`.

## What is proved (ring-first; no measured value)

1. `u1_degree_one`: if every class mass is rescaled by one factor `λ`, the U-1 cell is rescaled by `λ`.
   `ratio_degree_zero`: a ratio `ε̂/X` of class masses is unchanged. So U-1 depends on the trace
   normalisation and a ratio of class masses does not.
2. `cellU3_eq`: the covariant cell with the rewrite channel, `ε̂/m_rw` with
   `m_rw = [2]·qi²(q − qi)`, is `−P/(3q³(q² + 1))`, which is `(t/3)·q³/(q² + 1)`: handedness `+2`.
   `cellU3_one`: its value at `q = 1` is `1/2` (cleared: `6·c = 3`).
3. `perStateElectron_cell`, `perStateElectron_one`: reading the electron's rewrite channel per state
   with a count `w` (`4` or `[2]²`, braid index 2) multiplies the cell by `w`; at `q = 1` it is `2`.
   Audit `docs/audits/2026-12-07-np-count-four.md`.
4. `aether_count_two`: on the aether fusion graph the two-strand state count is `[1] + [3] = [2]²`.
-/

namespace QOU.Nuclear.NPU1UnitCovariance

open QOU.Nuclear.NPSplitR2Structure

variable {R : Type*} [CommRing R]

/-- U-1 is homogeneous of degree one: if `m_rw · c = ε̂ · m_e`, then after rescaling every class
mass by `λ` the cell is `λ c`. -/
theorem u1_degree_one {e me rw c : R} (l : R) (h : rw * c = e * me) :
    (l * rw) * (l * c) = (l * e) * (l * me) := by
  linear_combination l ^ 2 * h

/-- A ratio of class masses is homogeneous of degree zero. -/
theorem ratio_degree_zero {e X r : R} (l : R) (h : X * r = e) : (l * X) * r = l * e := by
  linear_combination l * h

/-- The covariant rewrite-channel cell: `3q³(q²+1)·(ε̂·v) = −P` with `v = 1/m_rw`. -/
theorem cellU3_eq [IsDomain R] {q qi e v : R} (h : q * qi = 1) (h2 : q ^ 2 - 1 ≠ 0)
    (he : 3 * q ^ 7 * e = -((q ^ 2 - 1) * P q))
    (hv : (q + qi) * qi ^ 2 * (q - qi) * v = 1) :
    3 * q ^ 3 * (q ^ 2 + 1) * (e * v) = -P q := by
  have hD : q ^ 4 * ((q + qi) * qi ^ 2 * (q - qi)) = (q ^ 2 + 1) * (q ^ 2 - 1) := by
    linear_combination
      (q ^ 5 * qi + q ^ 4 - q ^ 3 * qi ^ 3 - q ^ 2 * qi ^ 2 - q * qi - 1) * h
  have key : (q ^ 2 - 1) * (3 * q ^ 3 * (q ^ 2 + 1) * (e * v) + P q) = 0 := by
    linear_combination (-3 * q ^ 3 * e * v) * hD + (3 * q ^ 7 * e) * hv + he
  have := (mul_eq_zero.mp key).resolve_left h2
  linear_combination this

/-- **Per-state electron count.** Reading the electron's rewrite channel per state, with a count
`w` (`4 = dim V^{⊗2}` or `[2]² = (q + qi)²`, braid index 2 of the Hopf link), multiplies the
covariant cell by `w`: `3q³(q²+1)·(ε̂·(w·v)) = −P·w`. -/
theorem perStateElectron_cell [IsDomain R] {q qi e v : R} (w : R) (h : q * qi = 1)
    (h2 : q ^ 2 - 1 ≠ 0) (he : 3 * q ^ 7 * e = -((q ^ 2 - 1) * P q))
    (hv : (q + qi) * qi ^ 2 * (q - qi) * v = 1) :
    3 * q ^ 3 * (q ^ 2 + 1) * (e * (w * v)) = -P q * w := by
  have := cellU3_eq h h2 he hv
  linear_combination w * this

/-- Both counts are `4` at `q = 1`: `(1 + 1)² = 4`. With the covariant cell's `1/2` (`6c = 3`),
the per-state electron cell is `2` at `q = 1` (`6·(4c) = 12`). -/
theorem count_one : ((1 : R) + 1) ^ 2 = 4 := by norm_num

theorem perStateElectron_one {c : R} (h : 6 * c = 3) : 6 * (4 * c) = 12 := by
  linear_combination 4 * h

/-- **The count on the aether network** (`AetherNetworkShunt`, PR #13077). The two length-2 walks
from the vacuum end at `V₀` and `V₂`, so weighting each by its amplitude counts the states of
`V^{⊗2}` as `[1] + [3] = [2]²`, the quantum count K2. -/
theorem aether_count_two {q qi : R} (h : q * qi = 1) :
    1 + (q ^ 2 + 1 + qi ^ 2) = (q + qi) ^ 2 := by
  linear_combination (-2) * h

/-- At `q = 1` the covariant cell is `1/2`: `6c = 3`. -/
theorem cellU3_one {c : R} (h : 3 * (1 : R) ^ 3 * (1 ^ 2 + 1) * c = -P 1) : 6 * c = 3 := by
  rw [P_one] at h; linear_combination h

end QOU.Nuclear.NPU1UnitCovariance
