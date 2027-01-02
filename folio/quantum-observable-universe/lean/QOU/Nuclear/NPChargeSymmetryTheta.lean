import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.MassTheory.TensorPowerCompression
import QOU.Nuclear.NPChargeSymmetryThetaMonoid

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A2 finish (1): explicit 8×8 charge symmetry Θ = Δ·F·ρ on V^{⊗3}

Jimbo braiding `Ř` on `V ⊗ V` (basis `uu,ud,du,dd`, `h = q − qi`), `σ0 = Ř ⊗ 1`, `σ1 = 1 ⊗ Ř`
on `V^{⊗3}` (basis index `4a+2b+c`, `0 = u`, `1 = d`), `K^{⊗3} = q^{#d − #u}`. Every operator is
an element of `Module.End R (Fin 8 → R)`: the braid generator `genEnd` of `V^{⊗3}`, its inverse, the
pivot `K^{⊗3}`, the flip and the weight projector, each read on the eight words by `compress`. The
lemmas `…_pi` give the eight coordinate functionals.
`G = F·ρ` (spin flip on every strand composed with tensor reversal), `Θ = σ0 σ1 σ0 G`.
Ring-first over any `CommRing` with `q * qi = 1`. No measured value.
-/

namespace QOU.Nuclear.NPChargeSymmetryTheta

open QOU.MassTheory.FlipSymmetryAtOne QOU.MassTheory.FlipSymmetryFirstOrder
open QOU.MassTheory.TensorPowerCompression

variable {R : Type*} [CommRing R]

/-- The eight words of `V^{⊗3}`, in lexicographic order (`false = u`, `true = d`). -/
def words : Fin 8 → St 3 :=
  ![![false, false, false],
    ![false, false, true],
    ![false, true, false],
    ![false, true, true],
    ![true, false, false],
    ![true, false, true],
    ![true, true, false],
    ![true, true, true]]

theorem words_injective : Function.Injective words := by decide

local notation "π" => LinearMap.proj (R := R) (φ := fun _ : Fin 8 => R)

/-- The diagonal endomorphism with eigenvalue `d i` on basis vector `i`. -/
def diag (d : Fin 8 → R) : Module.End R (Fin 8 → R) := LinearMap.pi fun i => d i • π i

def S0 (q qi : R) : Module.End R (Fin 8 → R) :=
  compress words (genEnd q (q - qi) 0 1)

theorem S0_pi (q qi : R) : S0 q qi =
  LinearMap.pi ![(q) • π 0,
    (q) • π 1,
    π 4,
    π 5,
    π 2 + (q - qi) • π 4,
    π 3 + (q - qi) • π 5,
    (q) • π 6,
    (q) • π 7] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [S0, compress_genEnd_apply words_injective ![0, 1, 4, 5, 2, 3, 6, 7] (by decide)]
  fin_cases a <;> simp [words] <;> ring

def S1 (q qi : R) : Module.End R (Fin 8 → R) :=
  compress words (genEnd q (q - qi) 1 2)

theorem S1_pi (q qi : R) : S1 q qi =
  LinearMap.pi ![(q) • π 0,
    π 2,
    π 1 + (q - qi) • π 2,
    (q) • π 3,
    (q) • π 4,
    π 6,
    π 5 + (q - qi) • π 6,
    (q) • π 7] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [S1, compress_genEnd_apply words_injective ![0, 2, 1, 3, 4, 6, 5, 7] (by decide)]
  fin_cases a <;> simp [words] <;> ring

def S0i (q qi : R) : Module.End R (Fin 8 → R) :=
  compress words (genEnd q (q - qi) 0 1 - (q - qi) • 1)

theorem S0i_pi (q qi : R) : S0i q qi =
  LinearMap.pi ![(qi) • π 0,
    (qi) • π 1,
    (qi - q) • π 2 + π 4,
    (qi - q) • π 3 + π 5,
    π 2,
    π 3,
    (qi) • π 6,
    (qi) • π 7] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [S0i, compress_invLetter_apply words_injective ![0, 1, 4, 5, 2, 3, 6, 7] (by decide)]
  fin_cases a <;> simp [words] <;> ring

def S1i (q qi : R) : Module.End R (Fin 8 → R) :=
  compress words (genEnd q (q - qi) 1 2 - (q - qi) • 1)

theorem S1i_pi (q qi : R) : S1i q qi =
  LinearMap.pi ![(qi) • π 0,
    (qi - q) • π 1 + π 2,
    π 1,
    (qi) • π 3,
    (qi) • π 4,
    (qi - q) • π 5 + π 6,
    π 5,
    (qi) • π 7] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [S1i, compress_invLetter_apply words_injective ![0, 2, 1, 3, 4, 6, 5, 7] (by decide)]
  fin_cases a <;> simp [words] <;> ring

def K3 (q qi : R) : Module.End R (Fin 8 → R) := compress words (pivotalOp qi q)

theorem K3_pi (q qi : R) : K3 q qi = diag ![qi ^ 3, qi * qi * q, qi * q * qi, qi * q * q,
    q * qi * qi, q * qi * q, q * q * qi, q ^ 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [K3, pivotalOp, compress_diagOp_apply words_injective]
  fin_cases a <;> simp [words, diag, Fin.prod_univ_three] <;> ring

def K3i (q qi : R) : Module.End R (Fin 8 → R) := compress words (pivotalOp q qi)

theorem K3i_pi (q qi : R) : K3i q qi = diag ![q ^ 3, q * q * qi, q * qi * q, q * qi * qi,
    qi * q * q, qi * q * qi, qi * qi * q, qi ^ 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [K3i, pivotalOp, compress_diagOp_apply words_injective]
  fin_cases a <;> simp [words, diag, Fin.prod_univ_three] <;> ring

/-- The spin flip on every strand composed with the reversal of the strands. -/
def G : Module.End R (Fin 8 → R) :=
  compress words (LinearMap.funLeft R R fun s => flip (s ∘ Fin.rev))

theorem G_pi : (G : Module.End R (Fin 8 → R)) =
  LinearMap.pi ![π 7,
    π 3,
    π 5,
    π 1,
    π 6,
    π 2,
    π 4,
    π 0] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [G, compress_funLeft_apply words_injective ![7, 3, 5, 1, 6, 2, 4, 0] (by decide)]
  fin_cases a <;> rfl

def A01 (q qi : R) : Module.End R (Fin 8 → R) :=
  LinearMap.pi ![(q^2) • π 0,
    (q) • π 2,
    (q) • π 4,
    π 6,
    π 1 + (q - qi) • π 2 + (q^2 - q*qi) • π 4,
    (q) • π 3 + (q - qi) • π 6,
    (q) • π 5 + (q^2 - q*qi) • π 6,
    (q^2) • π 7]

def B10 (q qi : R) : Module.End R (Fin 8 → R) :=
  LinearMap.pi ![(q^2) • π 0,
    π 4,
    (q) • π 1 + (q - qi) • π 4,
    (q) • π 5,
    (q) • π 2 + (q^2 - q*qi) • π 4,
    (q) • π 6,
    π 3 + (q - qi) • π 5 + (q^2 - q*qi) • π 6,
    (q^2) • π 7]

def Dl (q qi : R) : Module.End R (Fin 8 → R) :=
  LinearMap.pi ![(q^3) • π 0,
    (q) • π 4,
    (q) • π 2 + (q^2 - q*qi) • π 4,
    (q) • π 6,
    (q) • π 1 + (q^2 - q*qi) • π 2 + (q^3 - 2*q^2*qi + q*qi^2 + q - qi) • π 4,
    (q) • π 5 + (q^2 - q*qi) • π 6,
    (q) • π 3 + (q^2 - q*qi) • π 5 + (q^3 - q^2*qi) • π 6,
    (q^3) • π 7]

/-- Weight `2·#d − 3` of basis vector `i` (the `K^{⊗3}` exponent). -/
def wt : Fin 8 → ℤ := ![-3, -1, -1, 1, -1, 1, 1, 3]

/-- Weight-space projector `P_μ` onto `W_μ`. -/
def P (μ : ℤ) : Module.End R (Fin 8 → R) :=
  compress words (diagOp fun s => if 3 - 2 * (uCount s : ℤ) = μ then 1 else 0)

theorem P_pi (μ : ℤ) :
    (P μ : Module.End R (Fin 8 → R)) = diag fun i => if wt i = μ then 1 else 0 := by
  have h : ∀ i, 3 - 2 * (uCount (words i) : ℤ) = wt i := by decide
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [P, compress_diagOp_apply words_injective, h]; rfl

/-! ### Explicit entrywise identities (one matrix product per lemma). -/

/-- Coordinate evaluation: apply both sides to a vector and compare its eight coordinates. -/
macro "mat_eval" : tactic => `(tactic|
  (try simp only [S0_pi, S1_pi, S0i_pi, S1i_pi, G_pi, K3_pi, K3i_pi, P_pi]
   refine LinearMap.ext fun v => funext fun i => ?_
   fin_cases i <;> dsimp [A01, B10, Dl, diag, wt]))

set_option hygiene false in
/-- Coordinate evaluation for identities that use `q * qi = 1` (the hypothesis must be `hq`):
each coordinate closes by `ring1` or by a multiple of `hq` linear in the coordinates of `v`. -/
macro "mat_eval_hq" : tactic => `(tactic|
  (try simp only [S0_pi, S1_pi, S0i_pi, S1i_pi, G_pi, K3_pi, K3i_pi, P_pi]
   refine LinearMap.ext fun v => funext fun i => ?_
   fin_cases i <;> dsimp [A01, B10, Dl, diag, wt] <;>
    first
    | ring1
    | linear_combination v 0 * hq
    | linear_combination (-v 0) * hq
    | linear_combination ((q - qi) * v 0) * hq
    | linear_combination ((qi - q) * v 0) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 0) * hq
    | linear_combination v 1 * hq
    | linear_combination (-v 1) * hq
    | linear_combination ((q - qi) * v 1) * hq
    | linear_combination ((qi - q) * v 1) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 1) * hq
    | linear_combination v 2 * hq
    | linear_combination (-v 2) * hq
    | linear_combination ((q - qi) * v 2) * hq
    | linear_combination ((qi - q) * v 2) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 2) * hq
    | linear_combination v 3 * hq
    | linear_combination (-v 3) * hq
    | linear_combination ((q - qi) * v 3) * hq
    | linear_combination ((qi - q) * v 3) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 3) * hq
    | linear_combination v 4 * hq
    | linear_combination (-v 4) * hq
    | linear_combination ((q - qi) * v 4) * hq
    | linear_combination ((qi - q) * v 4) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 4) * hq
    | linear_combination v 5 * hq
    | linear_combination (-v 5) * hq
    | linear_combination ((q - qi) * v 5) * hq
    | linear_combination ((qi - q) * v 5) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 5) * hq
    | linear_combination v 6 * hq
    | linear_combination (-v 6) * hq
    | linear_combination ((q - qi) * v 6) * hq
    | linear_combination ((qi - q) * v 6) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 6) * hq
    | linear_combination v 7 * hq
    | linear_combination (-v 7) * hq
    | linear_combination ((q - qi) * v 7) * hq
    | linear_combination ((qi - q) * v 7) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 7) * hq))

/-- The same evaluation, for the identities with a diagonal factor. -/
macro "diag_eval" : tactic => `(tactic| mat_eval)

section Explicit
variable (q qi : R)

set_option maxHeartbeats 4000000 in
theorem S0_S1 : S0 q qi * S1 q qi = A01 q qi := by
  mat_eval <;> ring1

set_option maxHeartbeats 4000000 in
theorem S1_S0 : S1 q qi * S0 q qi = B10 q qi := by
  mat_eval <;> ring1

set_option maxHeartbeats 4000000 in
theorem A01_S0 : A01 q qi * S0 q qi = Dl q qi := by
  mat_eval <;> ring1

set_option maxHeartbeats 4000000 in
theorem B10_S1 (hq : q * qi = 1) : B10 q qi * S1 q qi = Dl q qi := by
  mat_eval_hq

/-- Braid relation on `V^{⊗3}` (uses `q * qi = 1`). -/
theorem braid (hq : q * qi = 1) :
    S0 q qi * S1 q qi * S0 q qi = S1 q qi * S0 q qi * S1 q qi := by
  rw [S0_S1, A01_S0, S1_S0, B10_S1 q qi hq]

set_option maxHeartbeats 4000000 in
theorem S0_S0i (hq : q * qi = 1) : S0 q qi * S0i q qi = 1 := by
  mat_eval_hq

set_option maxHeartbeats 4000000 in
theorem S0i_S0 (hq : q * qi = 1) : S0i q qi * S0 q qi = 1 := by
  mat_eval_hq

set_option maxHeartbeats 4000000 in
theorem S1_S1i (hq : q * qi = 1) : S1 q qi * S1i q qi = 1 := by
  mat_eval_hq

set_option maxHeartbeats 4000000 in
theorem S1i_S1 (hq : q * qi = 1) : S1i q qi * S1 q qi = 1 := by
  mat_eval_hq

set_option maxHeartbeats 4000000 in
/-- `F·ρ` conjugates `σ0` to `σ1` (2-strand `(F⊗F)Ř(F⊗F) = PŘP`, lifted). -/
theorem G_S0 : G * S0 q qi = S1 q qi * G := by
  mat_eval

set_option maxHeartbeats 4000000 in
theorem G_S1 : G * S1 q qi = S0 q qi * G := by
  mat_eval

set_option maxHeartbeats 4000000 in
theorem G_G : (G : Module.End R (Fin 8 → R)) * G = 1 := by
  mat_eval

set_option maxHeartbeats 4000000 in
theorem S0_K : S0 q qi * K3 q qi = K3 q qi * S0 q qi := by
  diag_eval <;> ring1

set_option maxHeartbeats 4000000 in
theorem S1_K : S1 q qi * K3 q qi = K3 q qi * S1 q qi := by
  diag_eval <;> ring1

set_option maxHeartbeats 4000000 in
theorem S0_Ki : S0 q qi * K3i q qi = K3i q qi * S0 q qi := by
  diag_eval <;> ring1

set_option maxHeartbeats 4000000 in
theorem S1_Ki : S1 q qi * K3i q qi = K3i q qi * S1 q qi := by
  diag_eval <;> ring1

set_option maxHeartbeats 4000000 in
/-- Spin flip ∘ reversal inverts the charge grading. -/
theorem G_K : G * K3 q qi = K3i q qi * G := by
  diag_eval <;> ring1

theorem K_Ki (hq : q * qi = 1) : K3 q qi * K3i q qi = 1 := by
  mat_eval <;> rename_i v <;> first
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 0) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 1) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 2) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 3) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 4) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 5) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 6) * hq
    | linear_combination ((q ^ 2 * qi ^ 2 + q * qi + 1) * v 7) * hq

set_option maxHeartbeats 4000000 in
theorem S0_P (μ : ℤ) : S0 q qi * P μ = P μ * S0 q qi := by
  diag_eval <;> first | rfl | ring1

set_option maxHeartbeats 4000000 in
theorem S1_P (μ : ℤ) : S1 q qi * P μ = P μ * S1 q qi := by
  diag_eval <;> first | rfl | ring1

set_option maxHeartbeats 4000000 in
theorem G_P (μ : ℤ) : G * P μ = (P (-μ) : Module.End R (Fin 8 → R)) * G := by
  diag_eval <;> first | rfl | ring1 | (split_ifs <;> first | rfl | ring1 | (exfalso; omega))

end Explicit

/-! ### Θ = Δ·F·ρ: assembled statements (instances of `NPChargeSymmetryThetaMonoid`). -/

section Theta
variable (q qi : R)
open QOU.Nuclear.NPChargeSymmetryThetaMonoid

/-- `Θ = σ0 σ1 σ0 · (F ρ)`. -/
def Θ : Module.End R (Fin 8 → R) := S0 q qi * S1 q qi * S0 q qi * G
/-- Its inverse `(F ρ) · σ0⁻¹ σ1⁻¹ σ0⁻¹`. -/
def Θi : Module.End R (Fin 8 → R) := G * S0i q qi * S1i q qi * S0i q qi

theorem Θ_Θi (hq : q * qi = 1) : Θ q qi * Θi q qi = 1 :=
  theta_mul_inv _ _ _ _ _ (S0_S0i q qi hq) (S1_S1i q qi hq) G_G

theorem Θi_Θ (hq : q * qi = 1) : Θi q qi * Θ q qi = 1 :=
  theta_inv_mul _ _ _ _ _ (S0i_S0 q qi hq) (S1i_S1 q qi hq) G_G

/-- **Θ commutes with σ0.** -/
theorem Θ_S0 (hq : q * qi = 1) : Θ q qi * S0 q qi = S0 q qi * Θ q qi :=
  theta_s0 _ _ _ (braid q qi hq) (G_S0 q qi)

/-- **Θ commutes with σ1.** -/
theorem Θ_S1 (hq : q * qi = 1) : Θ q qi * S1 q qi = S1 q qi * Θ q qi :=
  theta_s1 _ _ _ (braid q qi hq) (G_S1 q qi)

/-- **Θ maps `W_μ` onto `W_{−μ}`:** `Θ P_μ = P_{−μ} Θ` (so `Θ P_μ Θ⁻¹ = P_{−μ}`). -/
theorem Θ_P (μ : ℤ) : Θ q qi * P μ = P (-μ) * Θ q qi :=
  theta_twist _ _ _ _ _ (G_P μ) (S0_P q qi (-μ)) (S1_P q qi (-μ))

theorem Θ_P_conj (hq : q * qi = 1) (μ : ℤ) : Θ q qi * P μ * Θi q qi = P (-μ) :=
  theta_twist_conj _ _ _ _ _ _ (G_P μ) (S0_P q qi (-μ)) (S1_P q qi (-μ)) (Θ_Θi q qi hq)

/-- **Θ inverts `K^{⊗3}`:** `Θ K = K⁻¹ Θ`. -/
theorem Θ_K : Θ q qi * K3 q qi = K3i q qi * Θ q qi :=
  theta_twist _ _ _ _ _ (G_K q qi) (S0_Ki q qi) (S1_Ki q qi)

/-- `Θ K^{⊗3} Θ⁻¹ = (K^{⊗3})⁻¹`, with `K3i` the two-sided inverse of `K3`. -/
theorem Θ_K_conj (hq : q * qi = 1) :
    Θ q qi * K3 q qi * Θi q qi = K3i q qi ∧ K3 q qi * K3i q qi = 1 :=
  ⟨theta_twist_conj _ _ _ _ _ _ (G_K q qi) (S0_Ki q qi) (S1_Ki q qi) (Θ_Θi q qi hq),
    K_Ki q qi hq⟩

end Theta
end QOU.Nuclear.NPChargeSymmetryTheta

