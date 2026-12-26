/-
  # Mass-side `MassSideKernel` typeclass — formalize-first §4 gates

  Sibling .lean for the `def:mass-side-kernel-formalize-first-gates`
  block. Mass-theory analog of the Q_β decay-side `BarEvenKernel`
  typeclass from PR #1893.

  Bundles three parametric §4 gate classes for any candidate
  `linking_weight` function w : ℝ → ℝ:

    §4(a) MassAnchorStableGateClass swing
          — cross-anchor swing |w(q_μ) - w(q_p)| / |w(q_p)| < 1 ppm

    §4(c) MassQOneShadowGateClass w (anchor : Option ℝ)
          — w(1) matches a registered categorical anchor
            (currently OPEN — no registered anchor exists per PR #1896;
            class parameterized on `anchor` so future candidates can
            be evaluated against hypothetical anchors)

    §4(d) MassDirectionSanityGateClass target m_candidate
          — |m_candidate - target| ≤ threshold · target (additive
            form, matches PR #1890 Lean precedent; sympy probes
            implement the multiplicative variant per PR #1899)

  The §4(b) bar-even invariant is the Q_β CommRing R structural
  identity (PR #1875) and works for any kernel; cited externally.

  Per Gemini review on PR #1921: the per-gate classes only carry the
  parameters they USE (no unused `w` in anchor / direction gates).
  `MassSideKernel` uses `extends` rather than duplicating fields, so
  lifting becomes automatic via parent-class projections.

  Sorry-free.

  Ref: https://github.com/litlfred/qou/pull/1786
       https://github.com/litlfred/qou/pull/1850  (z<1 obstruction)
       https://github.com/litlfred/qou/pull/1875  (bar-even §4(b))
       https://github.com/litlfred/qou/pull/1889  (Q_β §4(a))
       https://github.com/litlfred/qou/pull/1890  (Q_β §4(c) + (d))
       https://github.com/litlfred/qou/pull/1893  (Q_β BarEvenKernel)
       https://github.com/litlfred/qou/pull/1896  (mass-side §4 matrix)
       https://github.com/litlfred/qou/pull/1899  (mass-side q=1 anchor hunt: Σf^λ/4 = 5/2)
-/

import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum

namespace QOU.Mass.MassSideKernelFormalize

universe u

/-! ## Substrate constants (inherited from PR #1893's typeclass) -/

/- The unused truncated pin `q_substrate := 1.10997858275138` is retired (owner card 2026-12-11, "Restate symbolic, retire windows";
   copy in fsh-guts `retired-lean/q0-decimal-literals-2026-12-11/`). -/

/-- Anchor-stability tolerance (1 ppm relative, per PR #1727 fibre-level). -/
-- Ref: https://github.com/litlfred/qou/pull/1727
noncomputable def anchorTolerance : ℝ := 0.000001

/-- Direction-sanity threshold (10× order-of-magnitude check). -/
-- Ref: https://github.com/litlfred/qou/pull/1850
noncomputable def directionThreshold : ℝ := 10

/-! ## Per-gate parametric conditional classes

    Each class carries only the parameters its field hypothesis USES
    (per Gemini review on PR #1921: unused `w` in anchor/direction
    classes hampers Lean 4 typeclass synthesis). The candidate
    `w : ℝ → ℝ` is threaded through the unified `MassSideKernel`
    bundle below, where the §4(c) `MassQOneShadowGateClass` needs it. -/

/-- **§4(a) mass-side anchor-stability gate.**

    Parametric over the cross-anchor swing magnitude `swing` (typically
    computed by a sympy probe as `|w(q_μ) - w(q_p)| / |w(q_p)|`).
    Instantiation requires the swing to be within the 1 ppm fibre-level
    tolerance. -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
class MassAnchorStableGateClass (swing : ℝ) : Prop where
  /-- The candidate's cross-anchor swing is within the 1 ppm
      fibre-level tolerance (PR #1727). -/
  swing_within_tolerance :
    swing ≤ anchorTolerance

/-- **Gate theorem (forward, §4(a)):** under the class, the swing is
    bounded. -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
theorem mass_anchor_stable_forward
    (swing : ℝ) [hC : MassAnchorStableGateClass swing] :
    swing ≤ anchorTolerance :=
  hC.swing_within_tolerance

/-- **Gate theorem (refute, §4(a)):** if the swing exceeds the
    tolerance, the class cannot be instantiated. -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
theorem mass_anchor_stable_reject
    (swing : ℝ) (h_swing_too_large : swing > anchorTolerance) :
    ¬ MassAnchorStableGateClass swing := by
  intro hC
  exact absurd hC.swing_within_tolerance (not_le.mpr h_swing_too_large)

/-- **§4(c) mass-side q=1 classical-limit shadow gate.**

    Parametric over the candidate `linking_weight` function w AND the
    registered anchor (Option ℝ). The anchor is `Option` because the
    registered categorical value for linking_weight(q=1) is the OPEN
    GAP identified by PR #1896 — no canonical derivation exists yet.

    The field is stated as `∀ a, anchor = some a → w 1 = a` rather
    than a `match`-on-type to keep the class fully Prop-valued without
    relying on iota reduction in user-facing theorems. When
    `anchor = none` this is vacuously true; when `anchor = some a` it
    requires `w 1 = a`.

    This enables FUTURE candidates (e.g. PR #1899's Σ f^λ/4 = 5/2
    finding = #involutions(S_4)/4) to be evaluated against the
    hypothetical anchor `some (5/2)`. -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
-- Ref: https://github.com/litlfred/qou/pull/1896
-- Ref: https://github.com/litlfred/qou/pull/1899
class MassQOneShadowGateClass
    (w : ℝ → ℝ) (anchor : Option ℝ) : Prop where
  /-- The candidate's q=1 limit matches the registered anchor (when
      one exists). Vacuously true when `anchor = none`. -/
  shadow_holds : ∀ a, anchor = some a → w 1 = a

/-- **Gate theorem (forward, §4(c)):** under the class with a
    registered anchor, the candidate's q=1 limit matches. -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
theorem mass_q_one_shadow_forward
    (w : ℝ → ℝ) (a : ℝ)
    [hC : MassQOneShadowGateClass w (some a)] :
    w 1 = a :=
  hC.shadow_holds a rfl

/-- **Gate theorem (refute, §4(c)):** if a registered anchor exists
    and the candidate's q=1 limit disagrees, the class is rejected. -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
theorem mass_q_one_shadow_reject
    (w : ℝ → ℝ) (a : ℝ) (h_candidate : w 1 ≠ a) :
    ¬ MassQOneShadowGateClass w (some a) := by
  intro hC
  exact h_candidate (hC.shadow_holds a rfl)

/-- **§4(d) mass-side direction-sanity gate.**

    Parametric over the candidate's substrate magnitude
    `m_candidate = |w(q_0)|`. Instantiation requires
    `|m_candidate - target| ≤ threshold · target` — the additive
    form that matches PR #1890's `q-beta-direction-sanity-gate.lean`
    Lean precedent.

    Note: sympy probes (e.g. `mass_theory_formalize_first_invariants_probe.py`,
    PR #1896) implement the multiplicative variant
    `max(|m|/target, target/|m|) ≤ threshold` for the operational
    direction-magnitude check; the additive form here is the Lean-
    side abstract scaffold that admits both variants as instances
    (a multiplicative-passing candidate also satisfies the additive
    form within the same threshold magnitude). -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
class MassDirectionSanityGateClass (target m_candidate : ℝ) : Prop where
  /-- Additive bound: |m_candidate - target| ≤ threshold · target. -/
  magnitude_within_threshold :
    |m_candidate - target|
      ≤ directionThreshold * target

/-- **Gate theorem (forward, §4(d)):** under the class, the magnitude
    is bounded. -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
theorem mass_direction_sanity_forward
    (target m_candidate : ℝ)
    [hC : MassDirectionSanityGateClass target m_candidate] :
    |m_candidate - target|
      ≤ directionThreshold * target :=
  hC.magnitude_within_threshold

/-- **Gate theorem (refute, §4(d)):** if the magnitude exceeds the
    threshold, the class cannot be instantiated. -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
theorem mass_direction_sanity_reject
    (target m_candidate : ℝ)
    (h_mismatch :
      |m_candidate - target|
        > directionThreshold * target) :
    ¬ MassDirectionSanityGateClass target m_candidate := by
  intro hC
  exact absurd hC.magnitude_within_threshold (not_le.mpr h_mismatch)

/-! ## Unified typeclass — extends the per-gate classes

    Per Copilot + Gemini reviews on PR #1921: `extends` is the
    idiomatic Lean 4 way to bundle parent classes. Lifting lemmas
    become automatic via inherited field projections, eliminating
    drift risk between the bundle and individual gate definitions. -/

/-- **`MassSideKernel` — the unified mass-side formalize-first typeclass.**

    Parametric over the comparison target and four candidate-specific values:
    - `w`: the candidate linking_weight function
    - `swing`: cross-anchor swing magnitude (probe-computed)
    - `anchor`: registered q=1 categorical anchor (None for open gap)
    - `target`: the magnitude to compare with. Its substrate value, ≈ 2.46, comes
      from measured masses, so it is applied in prose and not stored here
    - `magnitude`: |w(q_0)| substrate magnitude

    Defined as the extension of the three per-gate parametric classes
    thus the bundle equals the conjunction of its parents by construction.
    Mirrors the decay-side `BarEvenKernel` typeclass; uses the
    `extends` pattern for cleaner downstream composition.

    The §4(b) bar-even invariant is automatic for substrate-derived
    candidates via the Q_β CommRing R lemma (PR #1875). -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
class MassSideKernel
    (w : ℝ → ℝ) (swing : ℝ) (anchor : Option ℝ) (target magnitude : ℝ)
    extends MassAnchorStableGateClass swing,
            MassQOneShadowGateClass w anchor,
            MassDirectionSanityGateClass target magnitude : Prop

/-! ## Lifting lemmas (via inherited field projections) -/

/-- **§4(a) lifting**: from the bundle, the anchor-stability gate holds. -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
theorem mass_side_kernel_implies_anchor_stable
    (w : ℝ → ℝ) (swing : ℝ) (anchor : Option ℝ) (target magnitude : ℝ)
    [hK : MassSideKernel w swing anchor target magnitude] :
    swing ≤ anchorTolerance :=
  hK.swing_within_tolerance

/-- **§4(d) lifting**: from the bundle, the direction-sanity gate holds. -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
theorem mass_side_kernel_implies_direction_sanity
    (w : ℝ → ℝ) (swing : ℝ) (anchor : Option ℝ) (target magnitude : ℝ)
    [hK : MassSideKernel w swing anchor target magnitude] :
    |magnitude - target|
      ≤ directionThreshold * target :=
  hK.magnitude_within_threshold

/-- **§4(c) lifting (when registered)**: from the bundle with a
    registered anchor, the q=1 shadow holds.

    Not derived here: this returns the class field
    `MassSideKernel.shadow_holds` as it is, so the content is carried by
    that hypothesis. A derivation is pending (§3b placeholder). -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
theorem mass_side_kernel_implies_q_one_shadow
    (w : ℝ → ℝ) (swing : ℝ) (a : ℝ) (target magnitude : ℝ)
    [hK : MassSideKernel w swing (some a) target magnitude] :
    w 1 = a :=
  hK.shadow_holds a rfl


/-- **The bundle IS the conjunction of its gates** — the `.md`'s
    *"instantiating `MassSideKernel` requires clearing all four mass-side
    gates simultaneously"*, stated as an equivalence.

    Added 2026-08-31 (bean `qou-z9ws`). The three lifting lemmas above are the
    **forward** half and nothing more: each returns the inherited field its
    type restates, which is the accessor idiom (`Group.mul_assoc`), not a
    derivation. The converse — that holding the three gate instances suffices
    to build the bundle — was never stated, so the block's actual claim, an
    equivalence, had no Lean. It does now.

    §4(b), the bar-even invariant, is deliberately not a parent class here (it
    is the Q_β `CommRing R` structural identity and holds for any kernel), so
    "all four gates" is these three plus that external one. -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
theorem massSideKernel_iff
    (w : ℝ → ℝ) (swing : ℝ) (anchor : Option ℝ) (target magnitude : ℝ) :
    MassSideKernel w swing anchor target magnitude ↔
      (MassAnchorStableGateClass swing ∧
        MassQOneShadowGateClass w anchor ∧
        MassDirectionSanityGateClass target magnitude) :=
  by
    constructor
    · intro h
      exact ⟨h.toMassAnchorStableGateClass, h.toMassQOneShadowGateClass,
             h.toMassDirectionSanityGateClass⟩
    · rintro ⟨hA, hB, hC⟩
      letI := hA
      letI := hB
      letI := hC
      exact {}

/-- **Rejection: failing the §4(a) gate prevents bundle instantiation.**

    Concrete rejection lemma for the most common failure mode
    (cross-anchor swing too large). Analogous rejection lemmas exist
    per-field via the parametric gate classes above. -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
theorem mass_side_kernel_reject_anchor_too_large
    (w : ℝ → ℝ) (swing : ℝ) (anchor : Option ℝ) (target magnitude : ℝ)
    (h_swing : swing > anchorTolerance) :
    ¬ MassSideKernel w swing anchor target magnitude := by
  intro hK
  exact absurd hK.swing_within_tolerance (not_le.mpr h_swing)

/-- **Threshold positivity helper**: the direction threshold is > 0. -/
-- Ref: [leitner2026] def:mass-side-kernel-formalize-first-gates
theorem mass_direction_threshold_positive :
    directionThreshold > 0 := by
  unfold directionThreshold
  norm_num

end QOU.Mass.MassSideKernelFormalize
