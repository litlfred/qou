import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Field.Rat
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Tactic
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.Core.QStep

/-!
# QOU.BraidsAndKnots.nsi_q_deformed_kernel — Algebraic Ordered-Field Core (`qou-dk7p`)

Content block
[`lem:nsi-q-deformed-kernel`](../../../quantum-observable-universe/climax-volume-mass/nsi-q-deformed-kernel.md):
*$q$-deformed commutator replaces $1/r^2$ with a hard kernel at $r = \hbar_q$*.

Algebraic ordered-field formulation over any strict ordered field `K` (`ℚ`, surreals, `ℝ`),
with zero topological/filter (`Filter.Tendsto`, `Continuous`) imports (`qou-dk7p`):

- `nsi_q_kernel_hard_singularity` is **derived sorry-free** over `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`:
  for `q ≠ 0`, `q ≠ 1` and every threshold `M > 0`, there is an explicit `δ > 0` such that
  `0 < |r − ℏ_q| < δ → M < |qDeformedKernel q r|`.
- `nsi_q_kernel_identification` derives `ctx.K_cat s t = qDeformedKernel ctx.q (ctx.chordSep (ctx.ϱ s - ctx.ϱ t))`
  from `NsiQDeformedKernelContext K E`.
- `canonicalNsiQDeformedKernelContext` exhibits a concrete inhabited filament model over `ℚ` at `q = 2`.

The `Filter.Tendsto ... Filter.atTop` specialisation over `ℝ` lives in
`QOU.Transcendental.BraidsAndKnots.NsiQDeformedKernelReal`.
-/

namespace QOU.BraidsAndKnots

/-- Substrate `q`-Planck constant `ℏ_q = 1 − q⁻¹` over a commutative ring `K`
(`q⁻¹` is `Ring.inverse q`; over a field this is the usual inverse). -/
noncomputable def hbarQ {K : Type*} [CommRing K] (q : K) : K := QStep.stepBwd (Ring.inverse q)

/-- The `q`-integer `[2]_q = q + q⁻¹` over a commutative ring `K`. -/
noncomputable def qInt2 {K : Type*} [CommRing K] (q : K) : K := q + Ring.inverse q

/-- **Bridge to the canonical bracket.** -/
theorem qInt2_eq_canonical {K : Type*} [Field K] (q : K) (h : q - q⁻¹ ≠ 0) :
    qInt2 q = QOU.QInteger.qIntBal q 2 := by
  rw [qInt2, Ring.inverse_eq_inv']
  exact (QOU.QInteger.qIntBal_two q h).symm

/-- The `q`-deformed Möbius kernel `[2]_q / (r² − ℏ_q²)` over a commutative ring `K`. -/
noncomputable def qDeformedKernel {K : Type*} [CommRing K] (q r : K) : K :=
  qInt2 q * Ring.inverse (r ^ 2 - hbarQ q ^ 2)

/-- For `q ≠ 1`, `ℏ_q = 1 − q⁻¹` is nonzero over any nontrivial commutative ring `K`. -/
theorem hbarQ_ne_zero {K : Type*} [CommRing K] [Nontrivial K] {q : K} (hq1 : q ≠ 1) :
    hbarQ q ≠ 0 := by
  unfold hbarQ QStep.stepBwd
  rw [sub_ne_zero]
  intro h
  by_cases hu : IsUnit q
  · apply hq1
    have e := Ring.mul_inverse_cancel q hu
    rwa [← h, mul_one] at e
  · rw [Ring.inverse_non_unit q hu] at h
    exact one_ne_zero h

/-- Over any strict ordered commutative ring `K`, `[2]_q = q + q⁻¹ ≠ 0` for `q ≠ 0`:
for a unit `q`, `q · (q + q⁻¹) = q² + 1 > 0`; otherwise `q⁻¹ = 0`. -/
theorem qInt2_ne_zero {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq0 : q ≠ 0) : qInt2 q ≠ 0 := by
  unfold qInt2
  by_cases hu : IsUnit q
  · intro h
    have hc : q * (q + Ring.inverse q) = q ^ 2 + 1 := by
      rw [mul_add, Ring.mul_inverse_cancel q hu]; ring
    have h2 : q ^ 2 + 1 = 0 := by rw [← hc, h, mul_zero]
    linarith [sq_nonneg q]
  · rwa [Ring.inverse_non_unit q hu, add_zero]

/-- **Hard singularity at `r = ℏ_q`** — derived sorry-free over any strict ordered field `K`.
For `q ≠ 0`, `q ≠ 1`, and every threshold `M > 0`, there exists `δ > 0` such that
every `r ≠ ℏ_q` with `|r − ℏ_q| < δ` satisfies `M < |qDeformedKernel q r|`. -/
-- Ref: [leitner2026] lem:nsi-q-deformed-kernel, quantum-observable-universe/climax-volume-mass/nsi-q-deformed-kernel.md
theorem nsi_q_kernel_hard_singularity
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq0 : q ≠ 0) (hq1 : q ≠ 1) (M : K) (hM : 0 < M) :
    ∃ δ : K, 0 < δ ∧
      ∀ r : K, r ≠ hbarQ q → |r - hbarQ q| < δ → M < |qDeformedKernel q r| := by
  set b : K := hbarQ q
  set a : K := qInt2 q
  have hb : 0 < |b| := abs_pos.mpr (hbarQ_ne_zero hq1)
  have ha : 0 < |a| := abs_pos.mpr (qInt2_ne_zero hq0)
  have hM1 : 0 < M + 1 := by linarith
  have hden_pos : 0 < 3 * |b| * (M + 1) := by positivity
  set δ : K := Min.min |b| (|a| / (3 * |b| * (M + 1)))
  have hδ : 0 < δ := lt_min hb (div_pos ha hden_pos)
  refine ⟨δ, hδ, fun r hrne hrlt => ?_⟩
  have hr_pos : 0 < |r - b| := abs_pos.mpr (sub_ne_zero.mpr hrne)
  have hr_b : |r - b| < |b| := lt_of_lt_of_le hrlt (min_le_left _ _)
  have hr_cap : |r - b| < |a| / (3 * |b| * (M + 1)) := lt_of_lt_of_le hrlt (min_le_right _ _)
  -- Lower and upper bounds on |r + b| via triangle inequality
  have h2b : 2 * |b| ≤ |r + b| + |r - b| := by
    have heq : (2 : K) * b = (r + b) - (r - b) := by ring
    have htri := abs_sub (r + b) (r - b)
    have habs2 : |(2 : K) * b| = 2 * |b| := by
      rw [abs_mul, abs_of_pos (by norm_num : (0 : K) < 2)]
    linarith [heq ▸ habs2, htri]
  have hrplus_pos : 0 < |r + b| := by linarith
  have hrplus_lt : |r + b| < 3 * |b| := by
    have heq : r + b = (r - b) + 2 * b := by ring
    have htri := abs_add_le (r - b) (2 * b)
    have habs2 : |(2 : K) * b| = 2 * |b| := by
      rw [abs_mul, abs_of_pos (by norm_num : (0 : K) < 2)]
    linarith [heq ▸ htri, habs2]
  have hprod_pos : 0 < |r ^ 2 - b ^ 2| := by
    have hfac : r ^ 2 - b ^ 2 = (r - b) * (r + b) := by ring
    rw [hfac, abs_mul]
    exact mul_pos hr_pos hrplus_pos
  have hprod_lt : |r ^ 2 - b ^ 2| < |a| / (M + 1) := by
    have hfac : r ^ 2 - b ^ 2 = (r - b) * (r + b) := by ring
    rw [hfac, abs_mul]
    calc |r - b| * |r + b|
        < (|a| / (3 * |b| * (M + 1))) * (3 * |b|) :=
          mul_lt_mul'' hr_cap hrplus_lt (le_of_lt hr_pos) (le_of_lt hrplus_pos)
      _ = |a| / (M + 1) := by
          have hbne : (3 : K) * |b| ≠ 0 := ne_of_gt (by positivity)
          rw [mul_comm (3 * |b|) (M + 1), ← div_div, div_mul_cancel₀ _ hbne]
  have hker : |qDeformedKernel q r| = |a| / |r ^ 2 - b ^ 2| := by
    show |a * Ring.inverse (r ^ 2 - b ^ 2)| = |a| / |r ^ 2 - b ^ 2|
    rw [Ring.inverse_eq_inv', ← div_eq_mul_inv]
    exact abs_div a (r ^ 2 - b ^ 2)
  rw [hker, lt_div_iff₀ hprod_pos]
  have hlt1 : (M + 1) * |r ^ 2 - b ^ 2| < |a| := (lt_div_iff₀' hM1).mp hprod_lt
  nlinarith

/-- Ordered-field data of the NSI `q`-deformed-kernel claim ([`lem:nsi-q-deformed-kernel`]). -/
class NsiQDeformedKernelContext
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (E : Type*) [AddCommGroup E] where
  /-- Substrate deformation parameter `q`. -/
  q : K
  /-- Vortex filament curve `ϱ : K → E`. -/
  ϱ : K → E
  /-- Chord separation `chordSep (x - y)` on the ambient space `E`. -/
  chordSep : E → K
  /-- Trace-side kernel `K_cat s t` inherited by the categorical mass of the filament. -/
  K_cat : K → K → K
  /-- The `q`-deformed commutator. -/
  qDeformedCommutator : K → K → K
  /-- The categorical kernel is the `q`-deformed commutator evaluated at chord separation. -/
  K_cat_eq : ∀ s t, K_cat s t = qDeformedCommutator q (chordSep (ϱ s - ϱ t))
  /-- The `q`-deformed commutator matches `qDeformedKernel q r` for `q ≠ 1`. -/
  qDeformedCommutator_eq : ∀ r, q ≠ 1 → qDeformedCommutator q r = qDeformedKernel q r

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Identification of the inherited kernel** (§3b-conditional on `NsiQDeformedKernelContext`). -/
-- Ref: [leitner2026] lem:nsi-q-deformed-kernel, quantum-observable-universe/climax-volume-mass/nsi-q-deformed-kernel.md
theorem nsi_q_kernel_identification
    {E : Type*} [AddCommGroup E]
    [ctx : NsiQDeformedKernelContext K E] (s t : K) (hq1 : ctx.q ≠ 1) :
    ctx.K_cat s t = qDeformedKernel ctx.q (ctx.chordSep (ctx.ϱ s - ctx.ϱ t)) := by
  rw [ctx.K_cat_eq, ctx.qDeformedCommutator_eq _ hq1]

/-- **Hard singularity at the distance `r = |ℏ_q|`.**  A distance is
non-negative, and for `q < 1` the parameter `ℏ_q = 1 − q⁻¹` is negative, so
the pole a distance reaches is `|ℏ_q|`.  For every `M > 0` there is `δ > 0`
with `M < |[2]_q / (r² − ℏ_q²)|` whenever `0 < |r − |ℏ_q|| < δ`. -/
-- Ref: [leitner2026] lem:nsi-q-deformed-kernel, quantum-observable-universe/climax-volume-mass/nsi-q-deformed-kernel.md
theorem nsi_q_kernel_hard_singularity_abs
    {q : K} (hq0 : q ≠ 0) (hq1 : q ≠ 1) (M : K) (hM : 0 < M) :
    ∃ δ : K, 0 < δ ∧
      ∀ r : K, r ≠ |hbarQ q| → abs (r - |hbarQ q|) < δ → M < |qDeformedKernel q r| := by
  obtain ⟨δ, hδ, hb⟩ := nsi_q_kernel_hard_singularity hq0 hq1 M hM
  refine ⟨δ, hδ, fun r hr hlt => ?_⟩
  rcases abs_choice (hbarQ q) with h | h
  · rw [h] at hr hlt
    exact hb r hr hlt
  · rw [h] at hr hlt
    have hneg : qDeformedKernel q (-r) = qDeformedKernel q r := by
      unfold qDeformedKernel; rw [neg_sq]
    rw [← hneg]
    refine hb (-r) (fun hc => hr (by rw [← hc, neg_neg])) ?_
    rwa [show -r - hbarQ q = -(r - -hbarQ q) by ring, abs_neg]

/-- **Lemma (`lem:nsi-q-deformed-kernel`).**  Let `q` be an element of an
ordered field (real `q` is the case of interest) with `q ≠ 0, 1`.  Assume the
kernel hypothesis (K): the two-point kernel `K_cat s t` of the categorical
mass of the filament `ϱ` is the `q`-deformed kernel
`[2]_q / (r² − ℏ_q²)` at the chord separation `r = |ϱ(s) − ϱ(t)|`.  Then the
categorical-mass kernel has a hard singularity at separation `|ℏ_q|`: for every
`M > 0` there is `δ > 0` such that `M < |K_cat s t|` whenever the separation
is within `δ` of `|ℏ_q|` and different from it. -/
-- Ref: [leitner2026] lem:nsi-q-deformed-kernel, quantum-observable-universe/climax-volume-mass/nsi-q-deformed-kernel.md
theorem nsi_q_deformed_kernel
    {E : Type*} [AddCommGroup E]
    {q : K} (ϱ : K → E) (chordSep : E → K) (K_cat : K → K → K)
    (hq0 : q ≠ 0) (hq1 : q ≠ 1)
    (hK : ∀ s t, K_cat s t = qDeformedKernel q (chordSep (ϱ s - ϱ t))) :
    ∀ M : K, 0 < M → ∃ δ : K, 0 < δ ∧
      ∀ s t : K, chordSep (ϱ s - ϱ t) ≠ |hbarQ q| →
        abs (chordSep (ϱ s - ϱ t) - |hbarQ q|) < δ → M < |K_cat s t| := by
  intro M hM
  obtain ⟨δ, hδ, hb⟩ := nsi_q_kernel_hard_singularity_abs hq0 hq1 M hM
  exact ⟨δ, hδ, fun s t hne hlt => (hK s t) ▸ hb _ hne hlt⟩

/-- The same statement with (K) supplied by a `NsiQDeformedKernelContext`. -/
theorem nsi_q_deformed_kernel_of_context
    {E : Type*} [AddCommGroup E]
    [ctx : NsiQDeformedKernelContext K E] (hq0 : ctx.q ≠ 0) (hq1 : ctx.q ≠ 1) :
    ∀ M : K, 0 < M → ∃ δ : K, 0 < δ ∧
      ∀ s t : K, ctx.chordSep (ctx.ϱ s - ctx.ϱ t) ≠ |hbarQ ctx.q| →
        abs (ctx.chordSep (ctx.ϱ s - ctx.ϱ t) - |hbarQ ctx.q|) < δ → M < |ctx.K_cat s t| :=
  nsi_q_deformed_kernel ctx.ϱ ctx.chordSep ctx.K_cat hq0 hq1
    (fun s t => nsi_q_kernel_identification s t hq1)

/-- **Non-self-intersection from a divergent lower bound** (`cor:non-self-intersection`).
    The proof of the corollary shows that, near the closest pair of two
    non-adjacent arcs, the kernel `[2]_q/(r² − ħ_q²)` contributes a quantity
    `g d` that exceeds every bound as the closest separation `d` decreases to
    `h = |ħ_q|` (it grows like `log (1/(d − h))`), and (B) bounds the rest of
    the two-point integral below by `B₀`. Given `g d + B₀ ≤ m d` for every
    `d > h`, the categorical mass `m` exceeds every bound as `d ↓ h`. Stated
    with bounds rather than limits, over an ordered field. -/
-- Ref: [leitner2026] climax-volume-mass/non-self-intersection-proof.md
theorem non_self_intersection_of_divergent_bound (h B₀ : K) (m g : K → K)
    (hg : ∀ M : K, ∃ δ : K, 0 < δ ∧ ∀ d, h < d → d < h + δ → M ≤ g d)
    (hm : ∀ d, h < d → g d + B₀ ≤ m d) :
    ∀ M : K, ∃ δ : K, 0 < δ ∧ ∀ d, h < d → d < h + δ → M ≤ m d := by
  intro M
  obtain ⟨δ, hδ, hb⟩ := hg (M - B₀)
  refine ⟨δ, hδ, fun d h1 h2 => ?_⟩
  have := hb d h1 h2
  have := hm d h1
  linarith

end OrderedField

/-- At `q = 1`, `ℏ_1 = 0`. -/
theorem hbarQ_one {K : Type*} [CommRing K] : hbarQ (1 : K) = 0 := by
  unfold hbarQ QStep.stepBwd; rw [Ring.inverse_one, sub_self]

/-- At `q = 1`, `[2]_1 = 2`. -/
theorem qInt2_one {K : Type*} [CommRing K] : qInt2 (1 : K) = 2 := by
  unfold qInt2; rw [Ring.inverse_one]; norm_num

/-- **Classical inverse-square recovery at `q = 1`** over a commutative ring:
`qDeformedKernel 1 r = 2 · (r²)⁻¹`. -/
theorem qDeformedKernel_one_ring {K : Type*} [CommRing K] (r : K) :
    qDeformedKernel 1 r = 2 * Ring.inverse (r ^ 2) := by
  unfold qDeformedKernel
  rw [qInt2_one, hbarQ_one]
  ring_nf

/-- **Classical inverse-square recovery at `q = 1`**: `qDeformedKernel 1 r = 2 / r²`. -/
theorem qDeformedKernel_one {K : Type*} [Field K] (r : K) :
    qDeformedKernel 1 r = 2 / r ^ 2 := by
  rw [qDeformedKernel_one_ring, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- Concrete inhabited witness over `ℚ` at `q = 2`. -/
noncomputable def canonicalNsiQDeformedKernelContext :
    NsiQDeformedKernelContext ℚ ℚ where
  q := 2
  ϱ := id
  chordSep x := |x|
  K_cat := fun s t => qDeformedKernel 2 |s - t|
  qDeformedCommutator := qDeformedKernel
  K_cat_eq := fun _ _ => rfl
  qDeformedCommutator_eq := fun _ _ => rfl

/-- `NsiQDeformedKernelContext ℚ ℚ` is inhabited. -/
theorem nonempty_nsiQDeformedKernelContext :
    Nonempty (NsiQDeformedKernelContext ℚ ℚ) :=
  ⟨canonicalNsiQDeformedKernelContext⟩

end QOU.BraidsAndKnots
