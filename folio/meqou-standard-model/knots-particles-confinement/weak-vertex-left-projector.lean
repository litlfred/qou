import QOU.Confinement.WeakVertexLeftProjector

/-!
# prop:weak-vertex-left-projector, bundled

The statement of `prop:weak-vertex-left-projector` in one declaration: over an ordered
field `K` (so that `|q|` and "modulus greater than `1`" make sense) and a `K`-algebra `A`,
for a Hecke letter `σ` (`σ² = hσ + 1`, `h = q − q⁻¹`) with `q ≠ 0` and `q + q⁻¹ ≠ 0`:

* the boxed identity `W − σ = −(q − q⁻¹) P_L` (`weakVertex_sub_letter`);
* consequence 1: `(W − σ) P_R = 0`, `(W − σ) P_L = −(q − q⁻¹) P_L`, and, when `P_L ≠ 0`,
  `W − σ = 0 ↔ q − q⁻¹ = 0`;
* consequence 2: `(a + bσ) P_R = 0 ↔ a + bσ ∈ K·P_L`;
* consequence 3: for the root `t ∈ {q, −q⁻¹}` with `|t| > 1`,
  `tσ − t⁻¹σ⁻¹ = (t − t⁻¹)(t + t⁻¹) P_L`.

All parts are proved in `QOU.Confinement.WeakVertexLeftProjector`; this file bundles them.

LaTeX: `\label{prop:weak-vertex-left-projector}`
-/

namespace QOU.QuarkState.WeakVertexLeftProjector

open QOU.QuarkState.Helicity QOU.QuarkState.OneSidedWeakVertex
  QOU.QuarkState.WeakChiralityRootLabel QOU.QuarkState.LeftLine

variable {K A : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
  [Ring A] [Algebra K A]

/-- **prop:weak-vertex-left-projector**, the boxed identity and consequences 1–3. -/
theorem weak_vertex_left_projector {q : K} {σ : A} (hq : q ≠ 0) (hq2 : q + q⁻¹ ≠ 0)
    (hs : IsLetter q σ) :
    weakVertex q σ - σ = -((q - q⁻¹) • leftLine q σ) ∧
    (weakVertex q σ - σ) * rightLine q σ = 0 ∧
    (weakVertex q σ - σ) * leftLine q σ = -((q - q⁻¹) • leftLine q σ) ∧
    (leftLine q σ ≠ 0 → (weakVertex q σ - σ = 0 ↔ q - q⁻¹ = 0)) ∧
    (∀ a b : K, (a • (1 : A) + b • σ) * rightLine q σ = 0 ↔
      ∃ c : K, a • (1 : A) + b • σ = c • leftLine q σ) ∧
    (∀ t : K, (t = q ∨ t = -q⁻¹) → 1 < |t| →
      t • σ - t⁻¹ • Helicity.flip q σ = (t - t⁻¹) • ((t + t⁻¹) • leftLine q σ)) :=
  ⟨weakVertex_sub_letter hq hq2 hs,
   insertion_mul_rightLine hq hq2 hs,
   insertion_mul_leftLine hq hq2 hs (leftLine_idem hq hq2 hs),
   fun hL => insertion_eq_zero_iff hq hq2 hs hL,
   fun a b => one_sided_iff_smul_leftLine hq hq2 hs a b,
   fun _ ht h1 => skein_dominant_root hq hq2 ht h1⟩

end QOU.QuarkState.WeakVertexLeftProjector
