import Mathlib.Order.Interval.Set.Basic
import Mathlib.Order.Monotone.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# What the two-nucleon binding LAW can and cannot change: the algebraic half

Algebraic half of `QOU.Transcendental.MassTheory.BindingLawClassInvariants` (per-theorem
strangler, shard S1-nuclear). Everything here is over an ordered commutative ring or a
commutative ring; the logarithm enters only in the transcendental file.

## Law-class invariants for `B = F(μ)`

For every `F` strictly antitone on `(0, ∞)` with `F 1 = 0` (the log law, the Mayer two-body
term `c(1 − μ)`, and every other decreasing function of the ratio vanishing at the free point):

* `pos_iff_lt_one` / `neg_iff_one_lt`: the sign of `B` is the sign of `1 − μ`;
* `lt_iff_gt_ratio`: the channel ORDER is the reverse order of `μ`;
* `projector_channels_both_bind`: under the isospin projector decomposition `μ₊ + μ₋ = 1` with
  both channels positive, **both** channels bind;
* `projector_channels_same_sign`: for `F` strictly monotone either way, the two projector
  channels have the same sign. So no law of the ratio alone splits the projector channels.

These hold over any ordered commutative ring `K` (the ratio `μ` lives in `K`), so they are
statements about the order and the ring operations only.

## The `Δ_λ`-weighted functional at `n = 2`

`Φ = Σ_λ y_λ χ^λ Δ_λ` with `Δ_(2) = +1`, `Δ_(1,1) = −1`: `Φ(P₊) = y_(2)`, `Φ(P₋) = −y_(1,1)`
and in the difference reading the signs swap (`phi_splits_channels`). Over any commutative ring
for the identities, any ordered commutative ring for the signs; the normalisation `s` of the
projectors is carried as the hypothesis `s · (q + q⁻¹) = 1`, so no division is needed.
-/

namespace QOU.Mass.BindingLawClassInvariants

open Set

/-! ## The multiplicative-to-additive property -/

section Cauchy

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The multiplicative-to-additive property on the positive elements. -/
def IsLogAdditiveOnPos (f : K → K) : Prop :=
  ∀ x y : K, 0 < x → 0 < y → f (x * y) = f x + f y

theorem map_one_eq_zero {f : K → K} (hf : IsLogAdditiveOnPos f) : f 1 = 0 := by
  have h := hf 1 1 one_pos one_pos
  rw [mul_one] at h
  linarith

end Cauchy

/-! ## Law-class invariants for `B = F(μ)` -/

section Class

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {F : K → K}

/-- The sign of the binding is the sign of `1 − μ`, for every strictly decreasing law
vanishing at the free point. -/
theorem pos_iff_lt_one (hF : StrictAntiOn F (Ioi 0)) (h1 : F 1 = 0) {μ : K} (hμ : 0 < μ) :
    0 < F μ ↔ μ < 1 := by
  have h1m : (1 : K) ∈ Ioi (0 : K) := by simp
  constructor
  · intro h
    by_contra hge
    push_neg at hge
    rcases hge.lt_or_eq with hlt | heq
    · have := hF h1m hμ hlt
      linarith
    · rw [← heq] at h; linarith
  · intro hlt
    have := hF hμ h1m hlt
    linarith

theorem neg_iff_one_lt (hF : StrictAntiOn F (Ioi 0)) (h1 : F 1 = 0) {μ : K} (hμ : 0 < μ) :
    F μ < 0 ↔ 1 < μ := by
  have h1m : (1 : K) ∈ Ioi (0 : K) := by simp
  constructor
  · intro h
    by_contra hle
    push_neg at hle
    rcases hle.lt_or_eq with hlt | heq
    · have := hF hμ h1m hlt
      linarith
    · rw [heq] at h; linarith
  · intro hlt
    have := hF h1m hμ hlt
    linarith

omit [IsStrictOrderedRing K] in
/-- **The ordering is the law's business only through `μ`.** Channel `1` binds less than
channel `2` iff its ratio is larger, for every strictly decreasing law. -/
theorem lt_iff_gt_ratio (hF : StrictAntiOn F (Ioi 0)) {μ₁ μ₂ : K} (h₁ : 0 < μ₁) (h₂ : 0 < μ₂) :
    F μ₁ < F μ₂ ↔ μ₂ < μ₁ :=
  hF.lt_iff_gt h₁ h₂

/-- **Under the projector decomposition every decreasing law binds both channels.** -/
theorem projector_channels_both_bind (hF : StrictAntiOn F (Ioi 0)) (h1 : F 1 = 0)
    {μp μm : K} (hsum : μp + μm = 1) (hp : 0 < μp) (hm : 0 < μm) :
    0 < F μp ∧ 0 < F μm :=
  ⟨(pos_iff_lt_one hF h1 hp).2 (by linarith), (pos_iff_lt_one hF h1 hm).2 (by linarith)⟩

/-- Reversing the trace→energy direction (an increasing law) unbinds both channels. -/
theorem projector_channels_both_unbound (hF : StrictMonoOn F (Ioi 0)) (h1 : F 1 = 0)
    {μp μm : K} (hsum : μp + μm = 1) (hp : 0 < μp) (hm : 0 < μm) :
    F μp < 0 ∧ F μm < 0 := by
  have h1m : (1 : K) ∈ Ioi (0 : K) := by simp
  refine ⟨?_, ?_⟩
  · have := hF hp h1m (by linarith : μp < 1); linarith
  · have := hF hm h1m (by linarith : μm < 1); linarith

/-- **No law of the ratio alone splits the projector channels.** For `F` strictly monotone
in either direction with `F 1 = 0`, the two channels have the same sign. -/
theorem projector_channels_same_sign (hF : StrictAntiOn F (Ioi 0) ∨ StrictMonoOn F (Ioi 0))
    (h1 : F 1 = 0) {μp μm : K} (hsum : μp + μm = 1) (hp : 0 < μp) (hm : 0 < μm) :
    (0 < F μp ↔ 0 < F μm) := by
  rcases hF with hA | hM
  · obtain ⟨a, b⟩ := projector_channels_both_bind hA h1 hsum hp hm
    exact ⟨fun _ => b, fun _ => a⟩
  · obtain ⟨a, b⟩ := projector_channels_both_unbound hM h1 hsum hp hm
    exact ⟨fun h => absurd h (not_lt.mpr a.le), fun h => absurd h (not_lt.mpr b.le)⟩

/-- The Mayer two-body law `B = c(1 − μ)`, `c > 0`, is in the class. -/
theorem mayer_strictAntiOn {c : K} (hc : 0 < c) :
    StrictAntiOn (fun μ => c * (1 - μ)) (Ioi 0) := by
  intro a _ b _ hab
  simp only
  nlinarith

/-- Under the projector decomposition the Mayer two-body law binds both channels. -/
theorem mayer_projector_both_bind {c μp μm : K} (hc : 0 < c) (hsum : μp + μm = 1)
    (hp : 0 < μp) (hm : 0 < μm) : 0 < c * (1 - μp) ∧ 0 < c * (1 - μm) :=
  projector_channels_both_bind (F := fun μ => c * (1 - μ)) (mayer_strictAntiOn hc)
    (by simp) hsum hp hm

end Class

/-! ## The `Δ_λ`-weighted functional at `n = 2` -/

section Frobenius

variable {K : Type*} [CommRing K]

/-- `χ^(2)` on `a·1 + b·σ` (σ acts by `q` on the symmetric block). -/
def chiSym (q a b : K) : K := a + b * q

/-- `χ^(1,1)` on `a·1 + b·σ` (σ acts by `−q⁻¹` on the antisymmetric block). -/
def chiAlt (qi a b : K) : K := a - b * qi

/-- `Φ = Σ_λ y_λ χ^λ Δ_λ` at `n = 2`, with `Δ_(2) = +1`, `Δ_(1,1) = −1`. -/
def phi (q qi y2 y11 a b : K) : K := y2 * chiSym q a b - y11 * chiAlt qi a b

/-- `Φ(P₊) = y_(2)`, `P₊ = s(σ + q⁻¹)`. -/
theorem phi_Pplus (q qi s y2 y11 : K) (hs : s * (q + qi) = 1) :
    phi q qi y2 y11 (s * qi) s = y2 := by
  unfold phi chiSym chiAlt
  linear_combination y2 * hs

/-- `Φ(P₋) = −y_(1,1)`, `P₋ = s(q − σ)`. -/
theorem phi_Pminus (q qi s y2 y11 : K) (hs : s * (q + qi) = 1) :
    phi q qi y2 y11 (s * q) (-s) = -y11 := by
  unfold phi chiSym chiAlt
  linear_combination (-y11) * hs

/-- Difference reading, `T = 1`: `Φ(1) − Φ(P₊) = −y_(1,1)`. -/
theorem phi_one_sub_Pplus (q qi s y2 y11 : K) (hs : s * (q + qi) = 1) :
    phi q qi y2 y11 1 0 - phi q qi y2 y11 (s * qi) s = -y11 := by
  rw [phi_Pplus q qi s y2 y11 hs]
  unfold phi chiSym chiAlt
  ring

/-- Difference reading, `T = 0`: `Φ(1) − Φ(P₋) = y_(2)`. -/
theorem phi_one_sub_Pminus (q qi s y2 y11 : K) (hs : s * (q + qi) = 1) :
    phi q qi y2 y11 1 0 - phi q qi y2 y11 (s * q) (-s) = y2 := by
  rw [phi_Pminus q qi s y2 y11 hs]
  unfold phi chiSym chiAlt
  ring

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **The `Δ`-weighted functional splits the projector channels, in both readings, with the
bound channel swapped between them.** With positive Markov weights:
direct reading — `T = 1` positive, `T = 0` negative; difference reading — `T = 1` negative,
`T = 0` positive. -/
theorem phi_splits_channels (q qi s y2 y11 : K) (hs : s * (q + qi) = 1)
    (h2 : 0 < y2) (h11 : 0 < y11) :
    (0 < phi q qi y2 y11 (s * qi) s ∧ phi q qi y2 y11 (s * q) (-s) < 0) ∧
    (phi q qi y2 y11 1 0 - phi q qi y2 y11 (s * qi) s < 0 ∧
      0 < phi q qi y2 y11 1 0 - phi q qi y2 y11 (s * q) (-s)) := by
  rw [phi_one_sub_Pplus q qi s y2 y11 hs, phi_one_sub_Pminus q qi s y2 y11 hs,
    phi_Pplus q qi s y2 y11 hs, phi_Pminus q qi s y2 y11 hs]
  exact ⟨⟨h2, by linarith⟩, ⟨by linarith, h2⟩⟩

end Frobenius

end QOU.Mass.BindingLawClassInvariants
