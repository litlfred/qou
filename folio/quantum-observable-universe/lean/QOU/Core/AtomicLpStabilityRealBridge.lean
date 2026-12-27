/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Confinement.atomic_lp_stability
import QOU.Confinement.AtomicAndHadronicLpStabilityCommRing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Constructive `H₂(q)` Realization of `QOU.ParticleInteractions.atomic_lp_stability` (`qou-k6ub`)

**Moved out of `QOU.Transcendental.Confinement.AtomicLpStabilityRealBridge`** (per-theorem strangler, `skills/local/qou-lean-rules.md` §7e):
every statement here is algebraic. Declaration names and namespace are unchanged.

Bridges the pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems of
`QOU.Confinement.AtomicAndHadronicLpStabilityCommRing` to the archimedean signature of
`QOU.ParticleInteractions.atomic_lp_stability` (`QOU/Confinement/atomic_lp_stability.lean`)
without modifying `atomic_lp_stability.lean`:

- Replaces the `Unit` junk-data witness (`atomic_lp_stability_of_junk_data`) with a genuine
  two-channel `H₂(q)` Wedderburn eigenchannel space `ℝ × ℝ` at every `q ≥ 1` (in particular at
  the proton-pinned aether deformation parameter `q_0^(p)`):
  - `normalised (x_s, x_a) := 0 ≤ x_s ∧ 0 ≤ x_a ∧ w_s * x_s + w_a * x_a = w_s * w_a * (q^2 + 1)`
    (with Convention-D channel weights `w_s > 0`, `w_a > 0`);
  - `bareVolume` = cleared Markov pairing with `[e, p] = σ₀⁻¹` (eigenvalues `+q⁻¹` and `-q` on
    the symmetric and antisymmetric channels);
  - `dressedVolume` = cleared `𝓑₃`-dressed pairing with positive eigenvalue ratio `q⁻¹⁰`.
- Proves `h2_wedderburn_atomic_lp_stability`, constructively firing both
  `QOU.ParticleInteractions.bare_is_lp_unstable` and
  `QOU.ParticleInteractions.dressed_is_lp_stable` (`0 sorry`, `0` custom axioms).
-/

set_option autoImplicit false

namespace QOU.Transcendental.Confinement.AtomicLpStabilityRealBridge

open QOU.ParticleInteractions
open QOU.Confinement.AtomicAndHadronicLpStabilityCommRing

/-- **Constructive `H₂(q)` Wedderburn realization of `atomic_lp_stability` (`qou-k6ub`).**
For every `q : ℝ` with `1 ≤ q` and positive channel Markov weights `0 < w_s`, `0 < w_a`,
the genuine two-channel `H₂(q)` candidate space `ℝ × ℝ` satisfies `atomic_lp_stability`. -/
theorem h2_wedderburn_atomic_lp_stability
    (q w_s w_a : ℝ) (hq : 1 ≤ q) (hws : 0 < w_s) (hwa : 0 < w_a) :
    atomic_lp_stability
      (h2WedderburnNormalised w_s w_a (w_s * w_a * (q ^ 2 + 1)))
      (h2WedderburnBareVolume q w_s w_a)
      (h2WedderburnDressedVolume q w_s w_a) :=
  h2_wedderburn_bare_unstable_and_dressed_stable q w_s w_a hq hws hwa

/-- **Bare hydrogen is LP-unstable on genuine `H₂(q)` Wedderburn candidates (`qou-k6ub`).** -/
theorem h2_wedderburn_bare_is_lp_unstable
    (q w_s w_a : ℝ) (hq : 1 ≤ q) (hws : 0 < w_s) (hwa : 0 < w_a) :
    ∃ X : ℝ × ℝ,
      h2WedderburnNormalised w_s w_a (w_s * w_a * (q ^ 2 + 1)) X ∧
        h2WedderburnBareVolume q w_s w_a X = 0 :=
  bare_is_lp_unstable (h2_wedderburn_atomic_lp_stability q w_s w_a hq hws hwa)

/-- **`𝓑₃`-dressed hydrogen is LP-stable on genuine `H₂(q)` Wedderburn candidates (`qou-k6ub`).** -/
theorem h2_wedderburn_dressed_is_lp_stable
    (q w_s w_a : ℝ) (hq : 1 ≤ q) (hws : 0 < w_s) (hwa : 0 < w_a) :
    ¬ ∃ X : ℝ × ℝ,
      h2WedderburnNormalised w_s w_a (w_s * w_a * (q ^ 2 + 1)) X ∧
        h2WedderburnDressedVolume q w_s w_a X = 0 :=
  dressed_is_lp_stable (h2_wedderburn_atomic_lp_stability q w_s w_a hq hws hwa)

end QOU.Transcendental.Confinement.AtomicLpStabilityRealBridge
