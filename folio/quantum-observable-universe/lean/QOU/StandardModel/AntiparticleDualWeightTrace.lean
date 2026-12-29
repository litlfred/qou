import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Trace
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

Since the owner card of 2026-12-29 the antiparticle is the dual process and the CP image is its
mirror picture; the equality of masses is proved in `QOU.StandardModel.AntiparticleDual`.

Ref: [leitner2026] `def:antiparticle`, `def:antiparticle-mass-readout`,
`def:sector-labelled-mass`; Kassel, *Quantum Groups*, VIII.1 (the check-`R` matrix of `V ⊗ V`).
-/

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace QOU.StandardModel.AntiparticleDualWeightTrace

open Finset

variable {R : Type*} [CommRing R] (q qi : R)

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M : (n → R) →ₗ[R] (m → R)`;
`ent X i j` reads an entry back.  -/

section Kernel

set_option linter.unusedSectionVars false

variable {m n p m' n' : Type*} [Fintype n] [Fintype p] [Fintype n']

/-- The operator with kernel `M`: `(kop M v) a = Σ_b M a b · v b`. -/
def kop (M : m → n → R) : (n → R) →ₗ[R] (m → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem kop_apply (M : m → n → R) (v : n → R) (a : m) : kop M v a = ∑ b, M a b * v b := by
  simp [kop, LinearMap.sum_apply]

variable [DecidableEq n] [DecidableEq p] [DecidableEq n']

/-- The `(i, j)` entry of an operator on coordinate spaces: the `i`-th coordinate of `X eⱼ`. -/
def ent (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : R := X (Pi.single j 1) i

theorem ent_kop (M : m → n → R) (i : m) (j : n) : ent (kop M) i j = M i j := by
  simp [ent, kop_apply, Pi.single_apply]

theorem single_eq_smul (k : n) (c : R) :
    (Pi.single k c : n → R) = c • (Pi.single k (1 : R) : n → R) := by
  ext i; simp [Pi.single_apply]

/-- Every operator is the operator of its entries. -/
theorem apply_eq_sum (X : (n → R) →ₗ[R] (m → R)) (v : n → R) (i : m) :
    X v i = ∑ k, ent X i k * v k := by
  conv_lhs => rw [← Finset.univ_sum_single v, map_sum]
  rw [Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [single_eq_smul, LinearMap.map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ent]

/-- Two operators with the same entries are equal. -/
theorem ext_ent {X Y : (n → R) →ₗ[R] (m → R)} (h : ∀ i j, ent X i j = ent Y i j) : X = Y :=
  LinearMap.ext fun v => funext fun i => by rw [apply_eq_sum, apply_eq_sum]; simp only [h]

theorem ent_comp (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R)) (i : m) (j : p) :
    ent (X ∘ₗ Y) i j = ∑ k, ent X i k * ent Y k j := by
  rw [ent, LinearMap.comp_apply, apply_eq_sum]; rfl

theorem ent_add (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X + Y) i j = ent X i j + ent Y i j := rfl

theorem ent_sub (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X - Y) i j = ent X i j - ent Y i j := rfl

theorem ent_neg (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (-X) i j = -ent X i j := rfl

theorem ent_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (c • X) i j = c * ent X i j := rfl

theorem ent_zero (i : m) (j : n) : ent (0 : (n → R) →ₗ[R] (m → R)) i j = 0 := rfl

theorem ent_one (i j : n) : ent (1 : Module.End R (n → R)) i j = if i = j then 1 else 0 := by
  simp [ent, Pi.single_apply]

theorem ent_mul (X Y : Module.End R (n → R)) (i j : n) :
    ent (X * Y) i j = ∑ k, ent X i k * ent Y k j :=
  ent_comp X Y i j

/-- The trace is the sum of the diagonal entries. -/
theorem trace_eq_sum (X : Module.End R (n → R)) : LinearMap.trace R _ X = ∑ i, ent X i i := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R n), LinearMap.toMatrix_eq_toMatrix']
  change ∑ i, LinearMap.toMatrix' X i i = _
  refine Finset.sum_congr rfl fun i _ => ?_
  have hs : (fun j' => if j' = i then (1 : R) else 0) = Pi.single i 1 := by
    funext j; simp [Pi.single_apply]
  rw [LinearMap.toMatrix'_apply, ent]

end Kernel

/-- The trace of an operator on `V^{⊗3}`. -/
noncomputable def trace (X : Module.End R (Fin 8 → R)) : R := LinearMap.trace R (Fin 8 → R) X

theorem trace_mul_comm (X Y : Module.End R (Fin 8 → R)) : trace (X * Y) = trace (Y * X) :=
  LinearMap.trace_mul_comm R X Y

theorem trace_add (X Y : Module.End R (Fin 8 → R)) : trace (X + Y) = trace X + trace Y :=
  map_add _ X Y

theorem trace_smul (c : R) (X : Module.End R (Fin 8 → R)) : trace (c • X) = c • trace X :=
  LinearMap.map_smul _ c X

theorem trace_eq_sum_ent (X : Module.End R (Fin 8 → R)) : trace X = ∑ i, ent X i i :=
  trace_eq_sum X


/-- Basis of `V^{⊗3}`, index `4a + 2b + c` for strand lines `(a, b, c)`; line `0` is `K = q`,
line `1` is `K = q⁻¹`. -/
abbrev M8 := Module.End R (Fin 8 → R)

/-- `σ₀ = c ⊗ 1` with `c = P R` the check-`R` matrix (Kassel VIII.1). -/
def g0 : M8 (R := R) := kop ![![q, 0, 0, 0, 0, 0, 0, 0], ![0, q, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 1, 0, 0, 0], ![0, 0, 0, 0, 0, 1, 0, 0], ![0, 0, 1, 0, (q - qi), 0, 0, 0], ![0, 0, 0, 1, 0, (q - qi), 0, 0], ![0, 0, 0, 0, 0, 0, q, 0], ![0, 0, 0, 0, 0, 0, 0, q]]
/-- `σ₁ = 1 ⊗ c`. -/
def g1 : M8 (R := R) := kop ![![q, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0, 0, 0], ![0, 1, (q - qi), 0, 0, 0, 0, 0], ![0, 0, 0, q, 0, 0, 0, 0], ![0, 0, 0, 0, q, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 1, 0], ![0, 0, 0, 0, 0, 1, (q - qi), 0], ![0, 0, 0, 0, 0, 0, 0, q]]
def g0inv : M8 (R := R) := kop ![![qi, 0, 0, 0, 0, 0, 0, 0], ![0, qi, 0, 0, 0, 0, 0, 0], ![0, 0, (qi - q), 0, 1, 0, 0, 0], ![0, 0, 0, (qi - q), 0, 1, 0, 0], ![0, 0, 1, 0, 0, 0, 0, 0], ![0, 0, 0, 1, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, qi, 0], ![0, 0, 0, 0, 0, 0, 0, qi]]
def g1inv : M8 (R := R) := kop ![![qi, 0, 0, 0, 0, 0, 0, 0], ![0, (qi - q), 1, 0, 0, 0, 0, 0], ![0, 1, 0, 0, 0, 0, 0, 0], ![0, 0, 0, qi, 0, 0, 0, 0], ![0, 0, 0, 0, qi, 0, 0, 0], ![0, 0, 0, 0, 0, (qi - q), 1, 0], ![0, 0, 0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 0, 0, 0, qi]]
/-- `K ⊗ K ⊗ K`, `K = diag(q, q⁻¹)`: the particle weights. -/
def Kp : M8 (R := R) := kop ![![q * q * q, 0, 0, 0, 0, 0, 0, 0], ![0, q * q * qi, 0, 0, 0, 0, 0, 0], ![0, 0, q * qi * q, 0, 0, 0, 0, 0], ![0, 0, 0, q * qi * qi, 0, 0, 0, 0], ![0, 0, 0, 0, qi * q * q, 0, 0, 0], ![0, 0, 0, 0, 0, qi * q * qi, 0, 0], ![0, 0, 0, 0, 0, 0, qi * qi * q, 0], ![0, 0, 0, 0, 0, 0, 0, qi * qi * qi]]
/-- `K⁻¹ ⊗ K⁻¹ ⊗ K⁻¹`: the dual weights (the charge-conjugation part of the antiparticle). -/
def Km : M8 (R := R) := kop ![![qi * qi * qi, 0, 0, 0, 0, 0, 0, 0], ![0, qi * qi * q, 0, 0, 0, 0, 0, 0], ![0, 0, qi * q * qi, 0, 0, 0, 0, 0], ![0, 0, 0, qi * q * q, 0, 0, 0, 0], ![0, 0, 0, 0, q * qi * qi, 0, 0, 0], ![0, 0, 0, 0, 0, q * qi * q, 0, 0], ![0, 0, 0, 0, 0, 0, q * q * qi, 0], ![0, 0, 0, 0, 0, 0, 0, q * q * q]]
/-- `Ψ`: reverse the strands and swap the two lines on each. -/
def psi : M8 (R := R) := kop ![![0, 0, 0, 0, 0, 0, 0, 1], ![0, 0, 0, 1, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 1, 0, 0], ![0, 1, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 1, 0], ![0, 0, 1, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 1, 0, 0, 0], ![1, 0, 0, 0, 0, 0, 0, 0]]
/-- Projectors onto the weight sectors with `k` strands on the `K = q⁻¹` line. -/
def sec0 : M8 (R := R) := kop ![![1, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0]]
def sec1 : M8 (R := R) := kop ![![0, 0, 0, 0, 0, 0, 0, 0], ![0, 1, 0, 0, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 1, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0]]
def sec2 : M8 (R := R) := kop ![![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 1, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 0, 0, 1, 0], ![0, 0, 0, 0, 0, 0, 0, 0]]
def sec3 : M8 (R := R) := kop ![![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0, 1]]

/-- `σ₀σ₁` and `σ₁σ₀`, multiplied out. -/
def g0g1L : M8 (R := R) := kop ![![q^2, 0, 0, 0, 0, 0, 0, 0], ![0, 0, q, 0, 0, 0, 0, 0], ![0, 0, 0, 0, q, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 1, 0], ![0, 1, q - qi, 0, q^2 - q*qi, 0, 0, 0], ![0, 0, 0, q, 0, 0, q - qi, 0], ![0, 0, 0, 0, 0, q, q^2 - q*qi, 0], ![0, 0, 0, 0, 0, 0, 0, q^2]]
def g1g0L : M8 (R := R) := kop ![![q^2, 0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 1, 0, 0, 0], ![0, q, 0, 0, q - qi, 0, 0, 0], ![0, 0, 0, 0, 0, q, 0, 0], ![0, 0, q, 0, q^2 - q*qi, 0, 0, 0], ![0, 0, 0, 0, 0, 0, q, 0], ![0, 0, 0, 1, 0, q - qi, q^2 - q*qi, 0], ![0, 0, 0, 0, 0, 0, 0, q^2]]

def sec : Fin 4 → M8 (R := R)
  | 0 => sec0 | 1 => sec1 | 2 => sec2 | 3 => sec3

/-! ### Generator identities, entry by entry (`h : q * qi = 1`) -/

theorem psi_psi (h : q * qi = 1) : psi (R := R) * psi = 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_g0 (h : q * qi = 1) : psi * g0 q qi = g1 q qi * psi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_g1 (h : q * qi = 1) : psi * g1 q qi = g0 q qi * psi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_g0inv (h : q * qi = 1) : psi * g0inv q qi = g1inv q qi * psi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_g1inv (h : q * qi = 1) : psi * g1inv q qi = g0inv q qi * psi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_K (h : q * qi = 1) : psi * Kp q qi = Km q qi * psi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_sec0 (h : q * qi = 1) : psi * sec0 (R := R) = sec3 * psi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_sec1 (h : q * qi = 1) : psi * sec1 (R := R) = sec2 * psi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_sec2 (h : q * qi = 1) : psi * sec2 (R := R) = sec1 * psi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem psi_sec3 (h : q * qi = 1) : psi * sec3 (R := R) = sec0 * psi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g0_g0inv (h : q * qi = 1) : g0 q qi * g0inv q qi = 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g0inv_g0 (h : q * qi = 1) : g0inv q qi * g0 q qi = 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g1_g1inv (h : q * qi = 1) : g1 q qi * g1inv q qi = 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g1inv_g1 (h : q * qi = 1) : g1inv q qi * g1 q qi = 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g0g1_eq (h : q * qi = 1) : g0 q qi * g1 q qi = g0g1L q qi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g1g0_eq (h : q * qi = 1) : g1 q qi * g0 q qi = g1g0L q qi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem braidL (h : q * qi = 1) : g0g1L q qi * g0 q qi = g1g0L q qi * g1 q qi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g0_K (h : q * qi = 1) : g0 q qi * Kp q qi = Kp q qi * g0 q qi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

theorem g1_K (h : q * qi = 1) : g1 q qi * Kp q qi = Kp q qi * g1 q qi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [psi, g0, g1, g0inv, g1inv, Kp, Km, sec0, sec1, sec2, sec3, g0g1L, g1g0L, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h | linear_combination (q - qi) * h | linear_combination (qi - q) * h)

/-- The braid relation. -/
theorem braid (h : q * qi = 1) : g0 q qi * g1 q qi * g0 q qi = g1 q qi * g0 q qi * g1 q qi := by
  rw [g0g1_eq q qi h, g1g0_eq q qi h, braidL q qi h]

theorem g0_sec (k : Fin 4) : g0 q qi * sec k = sec k * g0 q qi := by
  fin_cases k <;> simp only [sec] <;>
    (refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [g0, sec0, sec1, sec2, sec3, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ])

theorem g1_sec (k : Fin 4) : g1 q qi * sec k = sec k * g1 q qi := by
  fin_cases k <;> simp only [sec] <;>
    (refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [g1, sec0, sec1, sec2, sec3, ent_mul, ent_kop, ent_one, Fin.sum_univ_succ])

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
    rw [← mul_assoc, psi_gen q qi h, mul_assoc, ih, ← mul_assoc]

/-- The half twist `Δ = σ₀σ₁σ₀` and its inverse. -/
def delta : M8 (R := R) := g0 q qi * g1 q qi * g0 q qi
def deltaInv : M8 (R := R) := g0inv q qi * g1inv q qi * g0inv q qi

theorem delta_deltaInv (h : q * qi = 1) : delta q qi * deltaInv q qi = 1 := by
  simp only [delta, deltaInv, mul_assoc]
  rw [← mul_assoc (g0 q qi) (g0inv q qi), g0_g0inv q qi h, one_mul,
    ← mul_assoc (g1 q qi) (g1inv q qi), g1_g1inv q qi h, one_mul, g0_g0inv q qi h]

theorem deltaInv_delta (h : q * qi = 1) : deltaInv q qi * delta q qi = 1 := by
  simp only [delta, deltaInv, mul_assoc]
  rw [← mul_assoc (g0inv q qi) (g0 q qi), g0inv_g0 q qi h, one_mul,
    ← mul_assoc (g1inv q qi) (g1 q qi), g1inv_g1 q qi h, one_mul, g0inv_g0 q qi h]

theorem delta_g0 (h : q * qi = 1) : delta q qi * g0 q qi = g1 q qi * delta q qi := by
  simp only [delta]
  calc g0 q qi * g1 q qi * g0 q qi * g0 q qi = g1 q qi * g0 q qi * g1 q qi * g0 q qi := by
        rw [braid q qi h]
    _ = g1 q qi * (g0 q qi * g1 q qi * g0 q qi) := by simp only [mul_assoc]

theorem delta_g1 (h : q * qi = 1) : delta q qi * g1 q qi = g0 q qi * delta q qi := by
  simp only [delta]
  calc g0 q qi * g1 q qi * g0 q qi * g1 q qi = g0 q qi * (g1 q qi * g0 q qi * g1 q qi) := by
        simp only [mul_assoc]
    _ = g0 q qi * (g0 q qi * g1 q qi * g0 q qi) := by rw [← braid q qi h]

theorem delta_g0inv (h : q * qi = 1) : delta q qi * g0inv q qi = g1inv q qi * delta q qi := by
  calc delta q qi * g0inv q qi = g1inv q qi * (g1 q qi * delta q qi) * g0inv q qi := by
        rw [← mul_assoc (g1inv q qi), g1inv_g1 q qi h, one_mul]
    _ = g1inv q qi * (delta q qi * g0 q qi) * g0inv q qi := by rw [delta_g0 q qi h]
    _ = g1inv q qi * delta q qi := by
        rw [mul_assoc, mul_assoc, g0_g0inv q qi h, mul_one]

theorem delta_g1inv (h : q * qi = 1) : delta q qi * g1inv q qi = g0inv q qi * delta q qi := by
  calc delta q qi * g1inv q qi = g0inv q qi * (g0 q qi * delta q qi) * g1inv q qi := by
        rw [← mul_assoc (g0inv q qi), g0inv_g0 q qi h, one_mul]
    _ = g0inv q qi * (delta q qi * g1 q qi) * g1inv q qi := by rw [delta_g1 q qi h]
    _ = g0inv q qi * delta q qi := by
        rw [mul_assoc, mul_assoc, g1_g1inv q qi h, mul_one]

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
    rw [← mul_assoc, delta_gen q qi h, mul_assoc, ih, ← mul_assoc]

/-- A flipped word has the trace of the word against any `D` commuting with `Δ`. -/
theorem trace_flip (h : q * qi = 1) (D : M8 (R := R)) (hD : delta q qi * D = D * delta q qi) (w : Word) :
    trace (D * rho q qi (flipW w)) = trace (D * rho q qi w) := by
  have e : rho q qi (flipW w) = delta q qi * rho q qi w * deltaInv q qi := by
    rw [delta_rho q qi h, mul_assoc, delta_deltaInv q qi h, mul_one]
  rw [e, ← mul_assoc, ← mul_assoc, trace_mul_comm, ← mul_assoc,
    ← mul_assoc, mul_assoc (deltaInv q qi) D, ← hD, ← mul_assoc,
    deltaInv_delta q qi h, one_mul]

/-- Conjugating by `Ψ` (an involution) inside a trace. -/
theorem trace_conj_psi (h : q * qi = 1) (X : M8 (R := R)) : trace (psi * X * psi) = trace X := by
  rw [trace_mul_comm, ← mul_assoc, psi_psi q qi h, one_mul]

theorem delta_K (h : q * qi = 1) : delta q qi * Kp q qi = Kp q qi * delta q qi := by
  simp only [delta, mul_assoc, g0_K q qi h, g1_K q qi h]
  simp only [← mul_assoc, g0_K q qi h, g1_K q qi h]

theorem delta_sec (h : q * qi = 1) (k : Fin 4) : delta q qi * sec k = sec k * delta q qi := by
  simp only [delta, mul_assoc, g0_sec q qi, g1_sec q qi]
  simp only [← mul_assoc, g0_sec q qi, g1_sec q qi]

/-- From `Ψ A = B Ψ` and `Ψ² = 1`: `Ψ A Ψ = B`. -/
theorem conj_of (h : q * qi = 1) {A B : M8 (R := R)} (hAB : psi * A = B * psi) :
    psi * A * psi = B := by
  rw [hAB, mul_assoc, psi_psi q qi h, mul_one]

/-- `tr((Ψ D Ψ) X) = tr(D (Ψ X Ψ))`. -/
theorem trace_psi_conj (D X : M8 (R := R)) :
    trace (psi * D * psi * X) = trace (D * (psi * X * psi)) := by
  rw [mul_assoc psi D psi, mul_assoc psi, trace_mul_comm psi]
  simp only [mul_assoc]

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
    rw [← mul_assoc, psi_sec q qi k h, mul_assoc, psi_K q qi h, mul_assoc]
  have hD : delta q qi * (sec k * Kp q qi) = (sec k * Kp q qi) * delta q qi := by
    rw [← mul_assoc, delta_sec q qi h, mul_assoc, delta_K q qi h, mul_assoc]
  rw [← conj_of q qi h hc, trace_psi_conj, psi_rho_psi q qi h, trace_flip q qi h _ hD]

end QOU.StandardModel.AntiparticleDualWeightTrace
