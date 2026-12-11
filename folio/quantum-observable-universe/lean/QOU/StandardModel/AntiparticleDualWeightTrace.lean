import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic

/-!
# QOU.StandardModel.AntiparticleDualWeightTrace: dual weights do not change a weighted trace

The antiparticle of a word `β` is its CP image (owner rulings 2026-12-07; `def:antiparticle`):
the mirror word with every strand weight replaced by its dual. This file is about the dual weights
alone, the charge-conjugation part; under Route A (owner card 2026-12-05, "Route A: weights flip",
superseded 2026-12-07) they were the whole antiparticle map. On the rank-two fibre `V` the Cartan
weight is `K = diag(q, q⁻¹)`, and the dual weight is `K⁻¹`.

This file proves, on three strands over any commutative ring `R`, with `q` and `qi` such that `q * qi = 1`, that the dual
weights give the same weighted trace as the particle, for every braid word:

* `trace_dual_weight`: `tr(K⁻¹⊗K⁻¹⊗K⁻¹ · ρ(β)) = tr(K⊗K⊗K · ρ(β))`;
* `trace_dual_sector`: the same with the projector onto the weight sector with `k` lowered
  strands on the particle side and the dual sector `3 - k` on the antiparticle side (the sector
  masses of `def:sector-labelled-mass`, as for the β-functional N33);

where `ρ` is the standard (Jimbo) check-`R` braiding on `V ⊗ V`. No numerical value of `q` and no
measured value enters.

**Proof.** Let `Ψ` reverse the strand order and swap the two weight lines on every strand. Then
`Ψ K Ψ⁻¹ = K⁻¹` (`psi_K`), `Ψ σ₀ Ψ⁻¹ = σ₁` and `Ψ σ₁ Ψ⁻¹ = σ₀` (`psi_g0`, `psi_g1`). So the dual
weight trace of `β` is the particle trace of the flipped word `σ₀ ↔ σ₁`. The flipped word is
conjugate to `β` by the half twist `Δ = σ₀σ₁σ₀` (braid relation), and `Δ` commutes with `K`
(weight preserving), so the trace is unchanged.

Consequence for the register: the dual weights are inert on the weighted trace, so they cannot
compensate the mirror. Under the CP image the mass of the antiparticle at `q` is the particle's
mass at `q⁻¹` (`QOU.StandardModel.AntiparticleCPImageMass.massCP_eq_bar`), and for a word with a
chiral closure, such as the electron, the two differ at every real `q ≠ ±1`. So "every
antiparticle has its particle's mass" is not a theorem: it is the named choice N32, the readout of
an antiparticle at `q⁻¹` (`QOU.MassTheory.InvariantsBeyondMassTrace.AntiparticleReadout`). Until
2026-12-07 this paragraph read N32 as retired, which held only for the Route A map.

Ref: [leitner2026] `def:antiparticle`, `def:antiparticle-mass-readout`,
`def:sector-labelled-mass`; Kassel, *Quantum Groups*, VIII.1 (the check-`R` matrix of `V ⊗ V`).
-/

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace QOU.StandardModel.AntiparticleDualWeightTrace

open Matrix

variable {R : Type*} [CommRing R] (q qi : R)

/-- Basis of `V^{⊗3}`, index `4a + 2b + c` for strand lines `(a, b, c)`; line `0` is `K = q`,
line `1` is `K = q⁻¹`. -/
abbrev M8 := Matrix (Fin 8) (Fin 8) R

/-- `σ₀ = c ⊗ 1` with `c = P R` the check-`R` matrix (Kassel VIII.1). -/
def g0 : M8 (R := R) := !![q, 0, 0, 0, 0, 0, 0, 0; 0, q, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 1, 0, 0, 0; 0, 0, 0, 0, 0, 1, 0, 0; 0, 0, 1, 0, (q - qi), 0, 0, 0; 0, 0, 0, 1, 0, (q - qi), 0, 0; 0, 0, 0, 0, 0, 0, q, 0; 0, 0, 0, 0, 0, 0, 0, q]
/-- `σ₁ = 1 ⊗ c`. -/
def g1 : M8 (R := R) := !![q, 0, 0, 0, 0, 0, 0, 0; 0, 0, 1, 0, 0, 0, 0, 0; 0, 1, (q - qi), 0, 0, 0, 0, 0; 0, 0, 0, q, 0, 0, 0, 0; 0, 0, 0, 0, q, 0, 0, 0; 0, 0, 0, 0, 0, 0, 1, 0; 0, 0, 0, 0, 0, 1, (q - qi), 0; 0, 0, 0, 0, 0, 0, 0, q]
def g0inv : M8 (R := R) := !![qi, 0, 0, 0, 0, 0, 0, 0; 0, qi, 0, 0, 0, 0, 0, 0; 0, 0, (qi - q), 0, 1, 0, 0, 0; 0, 0, 0, (qi - q), 0, 1, 0, 0; 0, 0, 1, 0, 0, 0, 0, 0; 0, 0, 0, 1, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, qi, 0; 0, 0, 0, 0, 0, 0, 0, qi]
def g1inv : M8 (R := R) := !![qi, 0, 0, 0, 0, 0, 0, 0; 0, (qi - q), 1, 0, 0, 0, 0, 0; 0, 1, 0, 0, 0, 0, 0, 0; 0, 0, 0, qi, 0, 0, 0, 0; 0, 0, 0, 0, qi, 0, 0, 0; 0, 0, 0, 0, 0, (qi - q), 1, 0; 0, 0, 0, 0, 0, 1, 0, 0; 0, 0, 0, 0, 0, 0, 0, qi]
/-- `K ⊗ K ⊗ K`, `K = diag(q, q⁻¹)`: the particle weights. -/
def Kp : M8 (R := R) := !![q * q * q, 0, 0, 0, 0, 0, 0, 0; 0, q * q * qi, 0, 0, 0, 0, 0, 0; 0, 0, q * qi * q, 0, 0, 0, 0, 0; 0, 0, 0, q * qi * qi, 0, 0, 0, 0; 0, 0, 0, 0, qi * q * q, 0, 0, 0; 0, 0, 0, 0, 0, qi * q * qi, 0, 0; 0, 0, 0, 0, 0, 0, qi * qi * q, 0; 0, 0, 0, 0, 0, 0, 0, qi * qi * qi]
/-- `K⁻¹ ⊗ K⁻¹ ⊗ K⁻¹`: the dual weights (the charge-conjugation part of the antiparticle). -/
def Km : M8 (R := R) := !![qi * qi * qi, 0, 0, 0, 0, 0, 0, 0; 0, qi * qi * q, 0, 0, 0, 0, 0, 0; 0, 0, qi * q * qi, 0, 0, 0, 0, 0; 0, 0, 0, qi * q * q, 0, 0, 0, 0; 0, 0, 0, 0, q * qi * qi, 0, 0, 0; 0, 0, 0, 0, 0, q * qi * q, 0, 0; 0, 0, 0, 0, 0, 0, q * q * qi, 0; 0, 0, 0, 0, 0, 0, 0, q * q * q]
/-- `Ψ`: reverse the strands and swap the two lines on each. -/
def psi : M8 (R := R) := !![0, 0, 0, 0, 0, 0, 0, 1; 0, 0, 0, 1, 0, 0, 0, 0; 0, 0, 0, 0, 0, 1, 0, 0; 0, 1, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 1, 0; 0, 0, 1, 0, 0, 0, 0, 0; 0, 0, 0, 0, 1, 0, 0, 0; 1, 0, 0, 0, 0, 0, 0, 0]
/-- Projectors onto the weight sectors with `k` strands on the `K = q⁻¹` line. -/
def sec0 : M8 (R := R) := !![1, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0]
def sec1 : M8 (R := R) := !![0, 0, 0, 0, 0, 0, 0, 0; 0, 1, 0, 0, 0, 0, 0, 0; 0, 0, 1, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 1, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0]
def sec2 : M8 (R := R) := !![0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 1, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 1, 0, 0; 0, 0, 0, 0, 0, 0, 1, 0; 0, 0, 0, 0, 0, 0, 0, 0]
def sec3 : M8 (R := R) := !![0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 0, 1]

/-- `σ₀σ₁` and `σ₁σ₀`, multiplied out. -/
def g0g1L : M8 (R := R) := !![q^2, 0, 0, 0, 0, 0, 0, 0; 0, 0, q, 0, 0, 0, 0, 0; 0, 0, 0, 0, q, 0, 0, 0; 0, 0, 0, 0, 0, 0, 1, 0; 0, 1, q - qi, 0, q^2 - q*qi, 0, 0, 0; 0, 0, 0, q, 0, 0, q - qi, 0; 0, 0, 0, 0, 0, q, q^2 - q*qi, 0; 0, 0, 0, 0, 0, 0, 0, q^2]
def g1g0L : M8 (R := R) := !![q^2, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 1, 0, 0, 0; 0, q, 0, 0, q - qi, 0, 0, 0; 0, 0, 0, 0, 0, q, 0, 0; 0, 0, q, 0, q^2 - q*qi, 0, 0, 0; 0, 0, 0, 0, 0, 0, q, 0; 0, 0, 0, 1, 0, q - qi, q^2 - q*qi, 0; 0, 0, 0, 0, 0, 0, 0, q^2]

def sec : Fin 4 → M8 (R := R)
  | 0 => sec0 | 1 => sec1 | 2 => sec2 | 3 => sec3

/-! ### Generator identities, entry by entry (`h : q * qi = 1`) -/

theorem psi_psi (h : q * qi = 1) : psi (R := R) * psi = 1 := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_g0 (h : q * qi = 1) : psi * g0 q qi = g1 q qi * psi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_g1 (h : q * qi = 1) : psi * g1 q qi = g0 q qi * psi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_g0inv (h : q * qi = 1) : psi * g0inv q qi = g1inv q qi * psi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_g1inv (h : q * qi = 1) : psi * g1inv q qi = g0inv q qi * psi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_K (h : q * qi = 1) : psi * Kp q qi = Km q qi * psi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_sec0 (h : q * qi = 1) : psi * sec0 (R := R) = sec3 * psi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_sec1 (h : q * qi = 1) : psi * sec1 (R := R) = sec2 * psi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_sec2 (h : q * qi = 1) : psi * sec2 (R := R) = sec1 * psi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_sec3 (h : q * qi = 1) : psi * sec3 (R := R) = sec0 * psi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g0_g0inv (h : q * qi = 1) : g0 q qi * g0inv q qi = 1 := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g0inv_g0 (h : q * qi = 1) : g0inv q qi * g0 q qi = 1 := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g1_g1inv (h : q * qi = 1) : g1 q qi * g1inv q qi = 1 := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g1inv_g1 (h : q * qi = 1) : g1inv q qi * g1 q qi = 1 := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g0g1_eq (h : q * qi = 1) : g0 q qi * g1 q qi = g0g1L q qi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g1g0_eq (h : q * qi = 1) : g1 q qi * g0 q qi = g1g0L q qi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem braidL (h : q * qi = 1) : g0g1L q qi * g0 q qi = g1g0L q qi * g1 q qi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g0_K (h : q * qi = 1) : g0 q qi * Kp q qi = Kp q qi * g0 q qi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g1_K (h : q * qi = 1) : g1 q qi * Kp q qi = Kp q qi * g1 q qi := by
  ext i j; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, Matrix.mul_apply, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

/-- The braid relation. -/
theorem braid (h : q * qi = 1) : g0 q qi * g1 q qi * g0 q qi = g1 q qi * g0 q qi * g1 q qi := by
  rw [g0g1_eq q qi h, g1g0_eq q qi h, braidL q qi h]

theorem g0_sec (k : Fin 4) : g0 q qi * sec k = sec k * g0 q qi := by
  fin_cases k <;> simp only [sec] <;>
    (ext i j; fin_cases i <;> fin_cases j <;> simp [g0, sec0, sec1, sec2, sec3, Matrix.mul_apply, Fin.sum_univ_succ])

theorem g1_sec (k : Fin 4) : g1 q qi * sec k = sec k * g1 q qi := by
  fin_cases k <;> simp only [sec] <;>
    (ext i j; fin_cases i <;> fin_cases j <;> simp [g1, sec0, sec1, sec2, sec3, Matrix.mul_apply, Fin.sum_univ_succ])

theorem psi_sec (k : Fin 4) (h : q * qi = 1) : psi (R := R) * sec k = sec (Fin.rev k) * psi := by
  fin_cases k
  · exact psi_sec0 q qi h
  · exact psi_sec1 q qi h
  · exact psi_sec2 q qi h
  · exact psi_sec3 q qi h

/-! ### Words -/

/-- A three-strand braid word: generator index and sign (`true` = positive crossing). -/
abbrev Word := List (Fin 2 × Bool)

def gen (s : Fin 2 × Bool) : M8 (R := R) :=
  match s with
  | (0, true) => g0 q qi
  | (0, false) => g0inv q qi
  | (1, true) => g1 q qi
  | (1, false) => g1inv q qi

def rho : Word → M8 (R := R)
  | [] => 1
  | s :: w => gen q qi s * rho w

/-- Exchange `σ₀ ↔ σ₁`. -/
def flipW (w : Word) : Word := w.map fun s => (Fin.rev s.1, s.2)

theorem psi_gen (h : q * qi = 1) (s : Fin 2 × Bool) : psi * gen q qi s = gen q qi (Fin.rev s.1, s.2) * psi := by
  obtain ⟨i, b⟩ := s
  fin_cases i <;> cases b <;>
    simp [gen, psi_g0 q qi h, psi_g1 q qi h, psi_g0inv q qi h, psi_g1inv q qi h]

theorem psi_rho (h : q * qi = 1) (w : Word) : psi * rho q qi w = rho q qi (flipW w) * psi := by
  induction w with
  | nil => simp [rho, flipW]
  | cons s w ih =>
    simp only [rho, flipW, List.map_cons] at ih ⊢
    rw [← Matrix.mul_assoc, psi_gen q qi h, Matrix.mul_assoc, ih, ← Matrix.mul_assoc]

/-- The half twist `Δ = σ₀σ₁σ₀` and its inverse. -/
def delta : M8 (R := R) := g0 q qi * g1 q qi * g0 q qi
def deltaInv : M8 (R := R) := g0inv q qi * g1inv q qi * g0inv q qi

theorem delta_deltaInv (h : q * qi = 1) : delta q qi * deltaInv q qi = 1 := by
  simp only [delta, deltaInv, Matrix.mul_assoc]
  rw [← Matrix.mul_assoc (g0 q qi) (g0inv q qi), g0_g0inv q qi h, Matrix.one_mul,
    ← Matrix.mul_assoc (g1 q qi) (g1inv q qi), g1_g1inv q qi h, Matrix.one_mul, g0_g0inv q qi h]

theorem deltaInv_delta (h : q * qi = 1) : deltaInv q qi * delta q qi = 1 := by
  simp only [delta, deltaInv, Matrix.mul_assoc]
  rw [← Matrix.mul_assoc (g0inv q qi) (g0 q qi), g0inv_g0 q qi h, Matrix.one_mul,
    ← Matrix.mul_assoc (g1inv q qi) (g1 q qi), g1inv_g1 q qi h, Matrix.one_mul, g0inv_g0 q qi h]

theorem delta_g0 (h : q * qi = 1) : delta q qi * g0 q qi = g1 q qi * delta q qi := by
  simp only [delta]
  calc g0 q qi * g1 q qi * g0 q qi * g0 q qi = g1 q qi * g0 q qi * g1 q qi * g0 q qi := by
        rw [braid q qi h]
    _ = g1 q qi * (g0 q qi * g1 q qi * g0 q qi) := by simp only [Matrix.mul_assoc]

theorem delta_g1 (h : q * qi = 1) : delta q qi * g1 q qi = g0 q qi * delta q qi := by
  simp only [delta]
  calc g0 q qi * g1 q qi * g0 q qi * g1 q qi = g0 q qi * (g1 q qi * g0 q qi * g1 q qi) := by
        simp only [Matrix.mul_assoc]
    _ = g0 q qi * (g0 q qi * g1 q qi * g0 q qi) := by rw [← braid q qi h]

theorem delta_g0inv (h : q * qi = 1) : delta q qi * g0inv q qi = g1inv q qi * delta q qi := by
  calc delta q qi * g0inv q qi = g1inv q qi * (g1 q qi * delta q qi) * g0inv q qi := by
        rw [← Matrix.mul_assoc (g1inv q qi), g1inv_g1 q qi h, Matrix.one_mul]
    _ = g1inv q qi * (delta q qi * g0 q qi) * g0inv q qi := by rw [delta_g0 q qi h]
    _ = g1inv q qi * delta q qi := by
        rw [Matrix.mul_assoc, Matrix.mul_assoc, g0_g0inv q qi h, Matrix.mul_one]

theorem delta_g1inv (h : q * qi = 1) : delta q qi * g1inv q qi = g0inv q qi * delta q qi := by
  calc delta q qi * g1inv q qi = g0inv q qi * (g0 q qi * delta q qi) * g1inv q qi := by
        rw [← Matrix.mul_assoc (g0inv q qi), g0inv_g0 q qi h, Matrix.one_mul]
    _ = g0inv q qi * (delta q qi * g1 q qi) * g1inv q qi := by rw [delta_g1 q qi h]
    _ = g0inv q qi * delta q qi := by
        rw [Matrix.mul_assoc, Matrix.mul_assoc, g1_g1inv q qi h, Matrix.mul_one]

theorem delta_gen (h : q * qi = 1) (s : Fin 2 × Bool) :
    delta q qi * gen q qi s = gen q qi (Fin.rev s.1, s.2) * delta q qi := by
  obtain ⟨i, b⟩ := s
  fin_cases i <;> cases b <;>
    simp [gen, delta_g0 q qi h, delta_g1 q qi h, delta_g0inv q qi h, delta_g1inv q qi h]

theorem delta_rho (h : q * qi = 1) (w : Word) : delta q qi * rho q qi w = rho q qi (flipW w) * delta q qi := by
  induction w with
  | nil => simp [rho, flipW]
  | cons s w ih =>
    simp only [rho, flipW, List.map_cons] at ih ⊢
    rw [← Matrix.mul_assoc, delta_gen q qi h, Matrix.mul_assoc, ih, ← Matrix.mul_assoc]

/-- A flipped word has the trace of the word against any `D` commuting with `Δ`. -/
theorem trace_flip (h : q * qi = 1) (D : M8 (R := R)) (hD : delta q qi * D = D * delta q qi) (w : Word) :
    trace (D * rho q qi (flipW w)) = trace (D * rho q qi w) := by
  have e : rho q qi (flipW w) = delta q qi * rho q qi w * deltaInv q qi := by
    rw [delta_rho q qi h, Matrix.mul_assoc, delta_deltaInv q qi h, Matrix.mul_one]
  rw [e, ← Matrix.mul_assoc, ← Matrix.mul_assoc, Matrix.trace_mul_comm, ← Matrix.mul_assoc,
    ← Matrix.mul_assoc, Matrix.mul_assoc (deltaInv q qi) D, ← hD, ← Matrix.mul_assoc,
    deltaInv_delta q qi h, Matrix.one_mul]

/-- Conjugating by `Ψ` (an involution) inside a trace. -/
theorem trace_conj_psi (h : q * qi = 1) (X : M8 (R := R)) : trace (psi * X * psi) = trace X := by
  rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc, psi_psi q qi h, Matrix.one_mul]

theorem delta_K (h : q * qi = 1) : delta q qi * Kp q qi = Kp q qi * delta q qi := by
  simp only [delta, Matrix.mul_assoc, g0_K q qi h, g1_K q qi h]
  simp only [← Matrix.mul_assoc, g0_K q qi h, g1_K q qi h]

theorem delta_sec (h : q * qi = 1) (k : Fin 4) : delta q qi * sec k = sec k * delta q qi := by
  simp only [delta, Matrix.mul_assoc, g0_sec q qi, g1_sec q qi]
  simp only [← Matrix.mul_assoc, g0_sec q qi, g1_sec q qi]

/-- From `Ψ A = B Ψ` and `Ψ² = 1`: `Ψ A Ψ = B`. -/
theorem conj_of (h : q * qi = 1) {A B : M8 (R := R)} (hAB : psi * A = B * psi) :
    psi * A * psi = B := by
  rw [hAB, Matrix.mul_assoc, psi_psi q qi h, Matrix.mul_one]

/-- `tr((Ψ D Ψ) X) = tr(D (Ψ X Ψ))`. -/
theorem trace_psi_conj (D X : M8 (R := R)) :
    trace (psi * D * psi * X) = trace (D * (psi * X * psi)) := by
  rw [Matrix.mul_assoc psi D psi, Matrix.mul_assoc psi, Matrix.trace_mul_comm psi]
  simp only [Matrix.mul_assoc]

theorem psi_rho_psi (h : q * qi = 1) (w : Word) : psi * rho q qi w * psi = rho q qi (flipW w) :=
  conj_of q qi h (psi_rho q qi h w)

/-- **Dual weights leave the weighted trace unchanged.** For every three-strand word `β`,
`tr(K⁻¹⊗K⁻¹⊗K⁻¹ ρ(β)) = tr(K⊗K⊗K ρ(β))`. -/
theorem trace_dual_weight (h : q * qi = 1) (w : Word) :
    trace (Km q qi * rho q qi w) = trace (Kp q qi * rho q qi w) := by
  rw [← conj_of q qi h (psi_K q qi h), trace_psi_conj, psi_rho_psi q qi h,
    trace_flip q qi h _ (delta_K q qi h)]

/-- **Sector version.** The antiparticle sector (dual weights, `3 - k` strands on the lowered
line) has the trace of the particle sector (`k` strands), for every word. -/
theorem trace_dual_sector (h : q * qi = 1) (k : Fin 4) (w : Word) :
    trace (sec (Fin.rev k) * Km q qi * rho q qi w) = trace (sec k * Kp q qi * rho q qi w) := by
  have hc : psi * (sec k * Kp q qi) = (sec (Fin.rev k) * Km q qi) * psi := by
    rw [← Matrix.mul_assoc, psi_sec q qi k h, Matrix.mul_assoc, psi_K q qi h, Matrix.mul_assoc]
  have hD : delta q qi * (sec k * Kp q qi) = (sec k * Kp q qi) * delta q qi := by
    rw [← Matrix.mul_assoc, delta_sec q qi h, Matrix.mul_assoc, delta_K q qi h, Matrix.mul_assoc]
  rw [← conj_of q qi h hc, trace_psi_conj, psi_rho_psi q qi h, trace_flip q qi h _ hD]

end QOU.StandardModel.AntiparticleDualWeightTrace
