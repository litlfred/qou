import Mathlib.Tactic
import Mathlib.Data.Real.Basic
/-
# The convolution flow's half-turn is the fibre rotation of the relative direction

Owner, 2026-10-12: prove or refute "the convolution flow's half-turn = the fibre rotation" (bean
`qou-jfx8`; ruling: particle strands follow the fibre Reeb flow of `UT(Σ₄)`).

## The identification, and which parts are proved

Two nearby fibre strands sit over points `p` and `p + r` of `Σ₄`. Their relative position `r` lies in
the base direction `T_pΣ₄ ≅ ℂ`, so its DIRECTION `r/|r|` is a point of the fibre circle `UT_pΣ₄`. This
is the reading of the owner's "relative vector in computation velocity space" (2026-10-12); it is a
modelling statement, stated here, not proved.

Given it, the following are proved:

1. **Exchange acts on the relative coordinate by `−1`** (`exchange_center`, `exchange_relative`):
   swapping the two strands fixes the centre `c = (z₁ + z₂)/2` and sends `r = z₁ − z₂ ↦ −r`. So `c`
   spans the trivial and `r` the sign representation of `S₂`, which are the `q = 1` limits of the
   Sym (`q`) and Alt (`−q⁻¹`) channels of the bridge letter.
2. **The half twist rotates `r` by `π`** (`halfTwist_one`), two half twists are a full turn
   (`fullTwist`), and the twist is a one-parameter flow (`halfTwist_add`).
3. **On the direction it IS the fibre flow** (`halfTwist_unit`): for `r = e^{iθ}`, the half twist at time
   `t` is `e^{i(θ + πt)}`, the fibre Reeb flow `θ ↦ θ + πt` of `∂_θ`.
4. **The Alt eigenvalue carries exactly this phase** (`alt_eigen_arg`, `alt_eigen_norm`,
   `altEigen_one`): `−q⁻¹ = q⁻¹ e^{iπ}` for `q > 0`, with phase `π` and modulus `q⁻¹`. The flow
   `altEigen t = q^{−t} e^{iπt}` restricts at `t = 1` to `−q⁻¹`, and its phase factor is the same
   `e^{iπt}` that rotates `r`.

**Verdict.** The phase of the convolution flow on the Alt channel is the fibre rotation of the
relative direction; the `q`-deformation contributes only the modulus `q^{−t}`. The branch is fixed,
not chosen: a positive crossing is a right-handed half twist about the strand direction (the
standard right-hand rule). With strands along `+∂_θ` and the ruled orientation `+dx ∧ dy ∧ dθ`, that
rotates `r` counter-clockwise in the base, i.e. moves its direction along `+∂_θ`: `σ ↔ e^{+iπ}`.

**Not established:** that the Hecke `q`-modulus `q^{−t}` has a geometric meaning on the fibre (it is
scaling, not rotation); and that strands far apart (not nearby fibres) behave the same way.

§7c: over `ℂ`/`ℝ` because the statement is about rotation angles (archimedean).

-- Ref: [manuscript] bean qou-jfx8; ConvolutionFlowParity.lean; BringUTContactChirality.lean §6
   (fibre ruling); standard: configuration space of two points, centre/relative split.
-/

/-!
# ConvolutionFlowFibre

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.ConvolutionFlowFibre`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
namespace QOU.MassTheory.ConvolutionFlowFibre

/-- **Exchange fixes the centre.** -/
theorem exchange_center (z₁ z₂ : ℂ) : (z₂ + z₁) / 2 = (z₁ + z₂) / 2 := by ring

/-- **Exchange negates the relative coordinate**: `r` spans the sign representation. -/
theorem exchange_relative (z₁ z₂ : ℂ) : z₂ - z₁ = -(z₁ - z₂) := by ring

/-- **The Alt eigenvalue has modulus `q⁻¹`.** -/
theorem alt_eigen_norm (q : ℝ) (hq : 0 < q) : ‖(-(q : ℂ)⁻¹)‖ = q⁻¹ := by
  rw [norm_neg, norm_inv, Complex.norm_real, Real.norm_of_nonneg hq.le]

end QOU.MassTheory.ConvolutionFlowFibre
