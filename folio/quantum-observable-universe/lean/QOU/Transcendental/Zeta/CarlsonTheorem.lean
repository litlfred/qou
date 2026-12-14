import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# Carlson's theorem

**Theorem** (Carlson 1914; Boas, *Entire functions*, Thm 9.2.1; Titchmarsh, *Theory of
functions*, §5.81). Let `F` be holomorphic on `Re z > 0`, continuous on `Re z ≥ 0`, with
`‖F z‖ ≤ C e^{τ‖z‖}` there for some `τ < π`, and `F n = 0` for every `n ∈ ℕ`. Then `F = 0` on
`Re z ≥ 0` (`carlson`).

Proof, from Mathlib's Phragmén–Lindelöf principle (`PhragmenLindelof.eq_zero_on_right_half_plane_of_superexponential_decay`):

1. Shift: `f w = F (w + 1)` is holomorphic on `Re w > −1`, so on a neighbourhood of the closed
   half-plane, and vanishes on `ℕ`.
2. Divide by `sin (π w)`: `quot f` is `f / sin (π ·)` with its removable values at the
   integers filled in (`differentiableAt_quot`, via `dslope`). From
   `‖sin z‖² = sin² (re z) + sinh² (im z)` (`norm_sin_sq`): for `|im w| ≥ 1`,
   `‖quot f w‖ ≤ 4C e^{τ‖w‖} e^{−π|im w|}` (`norm_quot_far`); near the real axis the maximum
   modulus principle on the rectangles `[n − ½, n + ½] × [−1, 1]`, whose boundary has
   `‖sin (π w)‖ ≥ 1`, gives `‖quot f w‖ ≤ C e^{τ(‖w‖+2)}` (`norm_quot_near`).
3. Multiply by `exp (−κ (1 + w) log (1 + w))`, `κ = 2(π − τ)/π`. On the closed half-plane its
   modulus is at most `e^{(π − τ)|im w|}` (`norm_M_le`), which cancels the decay
   `e^{−(π−τ)|y|}` of `quot f` on the imaginary axis and keeps exponential type, while on the
   positive real axis it decays like `e^{−κ x log x}`, faster than every exponential.
4. Phragmén–Lindelöf then gives zero; divide back, and pass from `Re ≥ 1` to `Re ≥ 0` by the
   identity theorem and continuity.

(uniqueness of a type-`< π` interpolation from its values on `ℕ`; proved here from
Phragmén–Lindelöf, not assumed).

Sorry-free, axiom-free.

The earlier steps of this file are a chain of modules under `CarlsonTheorem/`, one
archimedean step each (issue #12834).

Archimedean step: T3 hasDerivAt_S (the marker formerly named `carlson`, now in the chain)

The other archimedean statements of this file are one per module in the `CarlsonTheorem/` chain; import `QOU.Transcendental.Zeta.CarlsonTheorem.Carlson` for all of them.
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem

theorem S_eq_zero_iff {w : ℂ} : S w = 0 ↔ ∃ k : ℤ, w = k := by
  constructor
  · intro h
    obtain ⟨k, hk⟩ := Complex.sin_eq_zero_iff.1 h
    refine ⟨k, ?_⟩
    have hpi : (↑Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    apply mul_left_cancel₀ hpi
    rw [hk]; ring
  · rintro ⟨k, rfl⟩
    rw [S, mul_comm]; exact Complex.sin_int_mul_pi k

theorem eventually_S_ne (k : ℤ) : ∀ᶠ z in 𝓝 (k : ℂ), z ≠ (k : ℂ) → S z ≠ 0 := by
  filter_upwards [Metric.ball_mem_nhds (k : ℂ) (by norm_num : (0 : ℝ) < 1 / 2)] with z hz hzk hS
  obtain ⟨m, rfl⟩ := S_eq_zero_iff.1 hS
  rw [Metric.mem_ball, Complex.dist_eq, ← Int.cast_sub, Complex.norm_intCast] at hz
  have hmk : m - k ≠ 0 := fun h => hzk (by rw [sub_eq_zero.1 h])
  have : (1 : ℝ) ≤ |((m - k : ℤ) : ℝ)| := by
    rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hmk
  linarith

theorem hasDerivAt_S (w : ℂ) : HasDerivAt S (cos (↑Real.pi * w) * (↑Real.pi * 1)) w :=
  ((hasDerivAt_id w).const_mul (↑Real.pi : ℂ)).csin

/-- `f / sin(πz)`, with the removable values at the integers filled in. -/
noncomputable def quot (f : ℂ → ℂ) (w : ℂ) : ℂ :=
  if S w = 0 then deriv f w / (cos (↑Real.pi * w) * (↑Real.pi * 1)) else f w / S w

end QOU.Transcendental.Zeta.CarlsonTheorem

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
section Main

/-- `X w = (1 + w) log (1 + w)`. -/
noncomputable def X (w : ℂ) : ℂ := (1 + w) * log (1 + w)

end Main
end QOU.Transcendental.Zeta.CarlsonTheorem
