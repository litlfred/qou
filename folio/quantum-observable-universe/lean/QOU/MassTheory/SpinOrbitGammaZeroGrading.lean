/-
Copyright (c) 2026 Frederick Leitner. Released under CC BY 4.0.

# N43: the γ⁰ grading of the corpus spinor object, and the scalar/vector split of the well

Thread "Find a γ0 grading for the N43 vector well" (2026-12-13), attack C3 of the structural-gaps
synthesis (PR 14200). Audit `docs/audits/2026-12-13-n43-gamma0-grading.md`, probe
`computations/probes/n43_gamma0_grading/` (preregistered). No measured value enters.

**Braided-monoidal setting.** In `C = Rep U_q(su(2))` (generic `q`, ribbon) the Podleś spinor
object of spin `l` is `S_l = V_l ⊗ (𝟙 ⊕ 𝟙)` (Dąbrowski–Sitarz, arXiv math/0209048: two copies of
every half-integer spin), with chirality `Γ = id ⊕ (−id)` on the multiplicity factor and the spin
rotations acting on `V_l`. Since `V_l` is simple, `End_C(V_l) = R` (Schur), so the commutant of
the spin rotations on `S_l` is the endomorphism algebra of `𝟙 ⊕ 𝟙`, and its `Γ`-even part is the
diagonal algebra `R × R`, spanned by `1` and `Γ`. The probe checks the commutant dimension 4 and
`Γ ∉ span(spin image)` for `l = 1/2, 1, 3/2` exactly. The statements below are basis-free: the
grading lives in an arbitrary `R`-algebra `E`, and the even part is the commutative ring `R × R`
(pre-transcription stage T2; no coordinate matrices).

* `grading_unique` : in any `R`-algebra, an involution `J` in the even span `R·1 + R·Γ` that
  anticommutes with a faithful odd `D` is `Γ` or `−Γ`. So the γ⁰ grading exists and is unique up
  to sign: it is the corpus `Γ`.
* `channel_split`, `channel_split_unique` : every even `W` is uniquely `V • 1 + S • Γ`, with
  `V = ½ tr W` (vector channel: ordinary trace, `tr (a, b) = a + b`) and `S = ½ str W` (scalar channel: supertrace,
  the categorical trace of the super category). Its value on the `Γ = −1` summand is
  `wellLS S V = V − S` (`lower_eq_wellLS`), the Ginocchio quantity of
  `SpinOrbitLorentzChannel`.
* `corpus_vector_part_zero` : the corpus Reeb lift `m • Γ` (audit 2026-12-07, S2: the Reeb
  derivation acts as `Γ`) has zero trace, so the corpus potential lies in the scalar channel only.
* `balanced_iff`, `balanced_eq_two_proj`, `balanced_trace`, `balanced_lower` : `S = −V` iff `W`
  vanishes on the `Γ = +1` summand, and then `W = (2V) • P₋`. At equal trace the balanced well has
  twice the vector-only lower value; the 2 is the rank ratio of the two equal summands, not `[2]_q`.

Verdict (scope a): the grading exists; the vector half of the well is absent because the corpus
builds no identity-coupled potential, not because a grading is missing.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Ring.Prod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import QOU.MassTheory.SpinOrbitLorentzChannel

namespace QOU.MassTheory.SpinOrbitGammaZeroGrading

open QOU.MassTheory.SpinOrbitLorentzChannel (wellLS)

variable {R : Type*} [CommRing R]

section Grading

variable {E : Type*} [Ring E] [Algebra R E]

/-- **Uniqueness of the grading.** In an `R`-algebra `E`, let `Γ` be an involution and `D` an odd
element (`Γ D = −D Γ`) that is faithful (`x • D = 0 → x = 0`), and let `1, Γ` be `R`-independent.
An involution `J = a • 1 + b • Γ` in the even span that anticommutes with `D` is `Γ` or `−Γ`. -/
theorem grading_unique [IsDomain R] [Invertible (2 : R)] {Γ D : E} (a b : R)
    (hΓ2 : Γ * Γ = 1) (hΓD : Γ * D = -(D * Γ))
    (hfaith : ∀ x : R, x • D = 0 → x = 0)
    (hind : ∀ x y : R, x • (1 : E) + y • Γ = 0 → x = 0 ∧ y = 0)
    (hJD : (a • (1 : E) + b • Γ) * D = -(D * (a • (1 : E) + b • Γ)))
    (hJ2 : (a • (1 : E) + b • Γ) * (a • (1 : E) + b • Γ) = 1) :
    a • (1 : E) + b • Γ = Γ ∨ a • (1 : E) + b • Γ = -Γ := by
  have hlhs : (a • (1 : E) + b • Γ) * D = a • D + b • (Γ * D) := by
    rw [add_mul, smul_mul_assoc, one_mul, smul_mul_assoc]
  have hrhs : D * (a • (1 : E) + b • Γ) = a • D - b • (Γ * D) := by
    rw [mul_add, mul_smul_comm, mul_one, mul_smul_comm, hΓD, smul_neg, sub_neg_eq_add]
  have h2a : ((2 : R) * a) • D = 0 := by
    have := hJD
    rw [hlhs, hrhs] at this
    have e : (2 * a) • D = (a • D + b • (Γ * D)) + (a • D - b • (Γ * D)) := by
      rw [mul_smul, two_smul]; abel
    rw [e, this]; abel
  have ha : a = 0 := by
    have := hfaith _ h2a
    simpa using congrArg (fun x => ⅟(2 : R) * x) this
  subst ha
  have hsq : (b * b - 1) • (1 : E) + (0 : R) • Γ = 0 := by
    have := hJ2
    simp only [zero_smul, zero_add, smul_mul_smul_comm, hΓ2] at this
    rw [sub_smul, this, one_smul, sub_self, zero_smul, add_zero]
  have hb : b * b = 1 := by
    have := (hind _ _ hsq).1
    linear_combination this
  have hpm : b = 1 ∨ b = -1 := by
    have : (b - 1) * (b + 1) = 0 := by linear_combination hb
    rcases mul_eq_zero.1 this with h | h
    · left; linear_combination h
    · right; linear_combination h
  rcases hpm with h | h
  · left; simp [h]
  · right; simp [h]

end Grading

/-! The `Γ`-even part of `End(𝟙 ⊕ 𝟙)` is the diagonal algebra `R × R`: the first entry acts on the
`Γ = +1` summand, the second on the `Γ = −1` summand. -/

/-- The chirality grading in the even algebra. -/
def Γ : R × R := (1, -1)

/-- Projector onto the `Γ = −1` summand. -/
def Pminus : R × R := (0, 1)

/-- Trace and supertrace (the categorical trace of the super category). -/
def tr (W : R × R) : R := W.1 + W.2
def str (W : R × R) : R := W.1 - W.2

/-- The vector (identity-coupled) plus scalar (`Γ`-coupled) well. -/
def well (V S : R) : R × R := V • (1 : R × R) + S • Γ

theorem Γ_sq : (Γ : R × R) * Γ = 1 := by
  ext <;> simp [Γ]

theorem well_eq (V S : R) : well V S = (V + S, V - S) := by
  ext <;> simp [well, Γ, sub_eq_add_neg]

/-- **Channel split.** Every even `W` is the well with `V = ½ tr W`, `S = ½ str W`. -/
theorem channel_split [Invertible (2 : R)] (W : R × R) :
    W = well (⅟(2 : R) * tr W) (⅟(2 : R) * str W) := by
  have h2 : ⅟(2 : R) * 2 = 1 := invOf_mul_self 2
  rw [well_eq]
  ext
  · simp only [tr, str]; linear_combination (-W.1) * h2
  · simp only [tr, str]; linear_combination (-W.2) * h2

/-- The split is unique. -/
theorem channel_split_unique [Invertible (2 : R)] (V S V' S' : R)
    (h : well V S = well V' S') : V = V' ∧ S = S' := by
  rw [well_eq, well_eq] at h
  have e0 := congrArg Prod.fst h
  have e1 := congrArg Prod.snd h
  simp only at e0 e1
  have hS : (2 : R) * S = 2 * S' := by linear_combination e0 - e1
  have hS' : S = S' := by
    simpa using congrArg (fun x => ⅟(2 : R) * x) hS
  exact ⟨by linear_combination e0 - hS', hS'⟩

/-- The value of the well on the `Γ = −1` summand is the Ginocchio quantity `V − S`. -/
theorem lower_eq_wellLS (V S : R) : (well V S).2 = wellLS S V := by
  simp [well_eq, wellLS]

/-- The corpus Reeb lift `m • Γ` has zero trace: no vector-channel part. -/
theorem corpus_vector_part_zero (m : R) : tr (m • (Γ : R × R)) = 0 := by
  simp [tr, Γ]

/-- The corpus Reeb lift is the well with `V = 0`, `S = m`. -/
theorem corpus_is_scalar_channel (m : R) : m • (Γ : R × R) = well 0 m := by
  simp [well]

/-- Balance `S = −V` iff the well vanishes on the `Γ = +1` summand. -/
theorem balanced_iff (V S : R) : (well V S).1 = 0 ↔ S = -V := by
  rw [well_eq]
  constructor <;> intro h <;> linear_combination h

/-- The balanced well is `2V` times the projector onto the `Γ = −1` summand. -/
theorem balanced_eq_two_proj (V : R) : well V (-V) = (2 * V) • Pminus := by
  rw [well_eq]; ext <;> simp [Pminus]; ring

/-- At equal trace, the balanced well and the vector-only well. -/
theorem balanced_trace (V : R) : tr (well V (-V)) = tr (well V 0) := by
  simp only [well_eq, tr]; ring

/-- ... and the balanced lower value is twice the vector-only one. -/
theorem balanced_lower (V : R) : (well V (-V)).2 = 2 * (well V 0).2 := by
  simp only [well_eq]; ring

section NaturalShift

/-! **F3: a natural (twist-built) term gives no spin-orbit source.** On an operator algebra `E`, an
element `X` that commutes with the odd `D`, the well `M` and `Γ` (any function of the ribbon twist,
which is natural, hence commutes with every equivariant morphism) commutes with the whole operator
`a • D + M * Γ`, and adding it only adds `2 X Y + X²`: the Reeb cross term `a [D, M] Γ` inside `Y²`
is unchanged and no new commutator appears. -/

variable {E : Type*} [Ring E] [Algebra R E]

theorem natural_commutes_operator {D M Γ' X : E} (a : R) (hD : X * D = D * X) (hM : X * M = M * X)
    (hΓ : X * Γ' = Γ' * X) : X * (a • D + M * Γ') = (a • D + M * Γ') * X := by
  rw [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, hD, ← mul_assoc, hM, mul_assoc, hΓ, mul_assoc]

theorem natural_shift_sq {Y X : E} (h : X * Y = Y * X) :
    (Y + X) * (Y + X) = Y * Y + 2 * (X * Y) + X * X := by
  rw [two_mul]; noncomm_ring; rw [h]; abel

end NaturalShift

end QOU.MassTheory.SpinOrbitGammaZeroGrading
