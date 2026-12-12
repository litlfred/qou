import QOU.Transcendental.EightfoldWay.UqSl3FundamentalGenerators
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Tactic.Module

/-!
# Ribbon twist of `U_q(sl₃)` on the fundamental module (candidate, scope (a), nothing wired)

Over a commutative ring `R` containing `t, ti` with `t * ti = 1`, put `q = t³`, `qi = ti³`
(so `q^{1/3} = t` is a genuine ring element and the cube-root normalisation is *proved*,
not stated).  On `W ⊗ W`, `W = R³`, the Jimbo braiding is
`Ř = ti • Ř₀` with `Ř₀ e_aa = q e_aa`, `Ř₀ e_ab = e_ba` (`a < b`),
`Ř₀ e_ba = e_ab + (q - qi) e_ba` (`a < b`).

Proved here, by explicit entrywise computation:

* `Ř₀` commutes with `Δ(K_i) = K_i ⊗ K_i`, `Δ(E_i) = E_i ⊗ K_i + 1 ⊗ E_i`,
  `Δ(F_i) = F_i ⊗ 1 + K_i⁻¹ ⊗ F_i` (so it is the `U_q(sl₃)`-braiding in that coproduct
  convention), the Hecke relation `Ř₀² = (q - qi) Ř₀ + 1`, hence `(Ř - t²)(Ř + ti⁴) = 0`.
* `K_{2ρ} = K₁² K₂² = diag(q², 1, qi²)`, `tr K_{2ρ} = q² + 1 + qi²`, and
  `(q - qi)(q² + 1 + qi²) = q³ - qi³`, i.e. `dim_q W = [3]_q`.
* The quantum partial trace `(id ⊗ tr_q)(Ř₀) = q³ · 1`, therefore
  `(id ⊗ tr_q)(Ř) = t⁸ · 1` and `(id ⊗ tr_q)(Ř⁻¹) = ti⁸ · 1`: the ribbon twist of `W` is the
  scalar `t⁸ = q^{8/3} = q^{(ω₁, ω₁ + 2ρ)}`.  The exponent `(λ, λ + 2ρ)` is tabulated in
  thirds (`casThirds`) and its consistency with the eigenvalues of `Ř²` on `Sym²`/`Λ²` is proved.

Not proved here (no abstract Hopf algebra is built): that `(id ⊗ tr_q)(Ř)` *is* the action of
the Drinfeld element `u K_{2ρ}⁻¹`; this is the standard ribbon-category identity and is the
interpretation, not a theorem of this file.  No measured value enters; no real numbers.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.UqSl3

open Matrix
open scoped Kronecker

variable {R : Type*} [CommRing R]

/-- Endomorphisms of `W ⊗ W`, `W = R³`. -/
abbrev W2 (R : Type*) := Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) R

/-- The unnormalised braiding `Ř₀` (Jimbo, `gl₃` fundamental). -/
def braid0 (q qi : R) : W2 R :=
  Matrix.of fun x y =>
    if y.1 = y.2 then (if x = y then q else 0)
    else if y.1 < y.2 then (if x = (y.2, y.1) then 1 else 0)
    else (if x = (y.2, y.1) then 1 else 0) + (if x = y then q - qi else 0)

/-- The normalised braiding `Ř = ti • Ř₀`, with `q = t³`. -/
def braid (t ti : R) : W2 R := ti • braid0 (t ^ 3) (ti ^ 3)

/-- Coproduct images on `W ⊗ W`. -/
def dK1 (q qi : R) : W2 R := K1 q qi ⊗ₖ K1 q qi
def dK2 (q qi : R) : W2 R := K2 q qi ⊗ₖ K2 q qi
def dE1 (q qi : R) : W2 R := (E1 : Matrix (Fin 3) (Fin 3) R) ⊗ₖ K1 q qi + (1 : Matrix (Fin 3) (Fin 3) R) ⊗ₖ E1
def dE2 (q qi : R) : W2 R := (E2 : Matrix (Fin 3) (Fin 3) R) ⊗ₖ K2 q qi + (1 : Matrix (Fin 3) (Fin 3) R) ⊗ₖ E2
def dF1 (q qi : R) : W2 R := (F1 : Matrix (Fin 3) (Fin 3) R) ⊗ₖ (1 : Matrix (Fin 3) (Fin 3) R) + K1 qi q ⊗ₖ F1
def dF2 (q qi : R) : W2 R := (F2 : Matrix (Fin 3) (Fin 3) R) ⊗ₖ (1 : Matrix (Fin 3) (Fin 3) R) + K2 qi q ⊗ₖ F2

/-- Row action of `Ř₀`: the rows of `Ř₀` are sparse, so `Ř₀ * M` is computed from `M` directly. -/
theorem braid0_mul_apply (q qi : R) (M : W2 R) (a b : Fin 3) (y : Fin 3 × Fin 3) :
    (braid0 q qi * M) (a, b) y =
      if a = b then q * M (a, b) y
      else if a < b then M (b, a) y else M (b, a) y + (q - qi) * M (a, b) y := by
  fin_cases a <;> fin_cases b <;>
    simp [braid0, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_three]

/-- Column action of `Ř₀`. -/
theorem mul_braid0_apply (q qi : R) (M : W2 R) (x : Fin 3 × Fin 3) (c d : Fin 3) :
    (M * braid0 q qi) x (c, d) =
      if c = d then q * M x (c, d)
      else if c < d then M x (d, c) else M x (d, c) + (q - qi) * M x (c, d) := by
  fin_cases c <;> fin_cases d <;>
    simp [braid0, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_three] <;> ring

section intertwine
variable (q qi : R) (hq : q * qi = 1)
include hq

theorem braid0_comm_dK1 : braid0 q qi * dK1 q qi = dK1 q qi * braid0 q qi := by
  ext ⟨a, b⟩ ⟨c, d⟩
  rw [braid0_mul_apply, mul_braid0_apply]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [dK1, K1, Matrix.kroneckerMap_apply] <;> grind

theorem braid0_comm_dK2 : braid0 q qi * dK2 q qi = dK2 q qi * braid0 q qi := by
  ext ⟨a, b⟩ ⟨c, d⟩
  rw [braid0_mul_apply, mul_braid0_apply]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [dK2, K2, Matrix.kroneckerMap_apply] <;> grind

theorem braid0_comm_dE1 : braid0 q qi * dE1 q qi = dE1 q qi * braid0 q qi := by
  ext ⟨a, b⟩ ⟨c, d⟩
  rw [braid0_mul_apply, mul_braid0_apply]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [dE1, K1, E1, Matrix.kroneckerMap_apply, Matrix.one_apply] <;> grind

theorem braid0_comm_dE2 : braid0 q qi * dE2 q qi = dE2 q qi * braid0 q qi := by
  ext ⟨a, b⟩ ⟨c, d⟩
  rw [braid0_mul_apply, mul_braid0_apply]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [dE2, K2, E2, Matrix.kroneckerMap_apply, Matrix.one_apply] <;> grind

theorem braid0_comm_dF1 : braid0 q qi * dF1 q qi = dF1 q qi * braid0 q qi := by
  ext ⟨a, b⟩ ⟨c, d⟩
  rw [braid0_mul_apply, mul_braid0_apply]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [dF1, K1, F1, Matrix.kroneckerMap_apply, Matrix.one_apply] <;> grind

theorem braid0_comm_dF2 : braid0 q qi * dF2 q qi = dF2 q qi * braid0 q qi := by
  ext ⟨a, b⟩ ⟨c, d⟩
  rw [braid0_mul_apply, mul_braid0_apply]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [dF2, K2, F2, Matrix.kroneckerMap_apply, Matrix.one_apply] <;> grind

set_option maxHeartbeats 1600000 in
/-- Hecke relation `Ř₀² = (q - qi) Ř₀ + 1`, i.e. `(Ř₀ - q)(Ř₀ + qi) = 0`. -/
theorem braid0_hecke :
    braid0 q qi * braid0 q qi = (q - qi) • braid0 q qi + (1 : W2 R) := by
  ext ⟨a, b⟩ ⟨c, d⟩
  rw [braid0_mul_apply]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [braid0, Matrix.one_apply] <;> grind

theorem braid0_mul_inv : braid0 q qi * (braid0 q qi - (q - qi) • (1 : W2 R)) = 1 := by
  rw [Matrix.mul_sub, braid0_hecke q qi hq, Matrix.mul_smul, Matrix.mul_one]
  abel

end intertwine

/-! ### The braid relation on `W ⊗ W ⊗ W` -/

/-- `Ř₀` acting on tensor factors 1,2 of `W ⊗ W ⊗ W`. -/
def braid1 (q qi : R) : Matrix (Fin 3 × Fin 3 × Fin 3) (Fin 3 × Fin 3 × Fin 3) R :=
  Matrix.of fun x y => if x.2.2 = y.2.2 then braid0 q qi (x.1, x.2.1) (y.1, y.2.1) else 0

/-- `Ř₀` acting on tensor factors 2,3. -/
def braid2 (q qi : R) : Matrix (Fin 3 × Fin 3 × Fin 3) (Fin 3 × Fin 3 × Fin 3) R :=
  Matrix.of fun x y => if x.1 = y.1 then braid0 q qi x.2 y.2 else 0

theorem braid1_mul_apply (q qi : R) (M : Matrix (Fin 3 × Fin 3 × Fin 3) (Fin 3 × Fin 3 × Fin 3) R)
    (a b c : Fin 3) (y : Fin 3 × Fin 3 × Fin 3) :
    (braid1 q qi * M) (a, b, c) y =
      if a = b then q * M (a, b, c) y
      else if a < b then M (b, a, c) y else M (b, a, c) y + (q - qi) * M (a, b, c) y := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp [braid1, braid0, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_three] <;> ring

theorem braid2_mul_apply (q qi : R) (M : Matrix (Fin 3 × Fin 3 × Fin 3) (Fin 3 × Fin 3 × Fin 3) R)
    (a b c : Fin 3) (y : Fin 3 × Fin 3 × Fin 3) :
    (braid2 q qi * M) (a, b, c) y =
      if b = c then q * M (a, b, c) y
      else if b < c then M (a, c, b) y else M (a, c, b) y + (q - qi) * M (a, b, c) y := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp [braid2, braid0, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_three] <;> ring

set_option maxHeartbeats 16000000 in
/-- The braid relation `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂` on `W ⊗ W ⊗ W`. -/
theorem braid0_braid_relation (q qi : R) (hq : q * qi = 1) :
    braid1 q qi * braid2 q qi * braid1 q qi = braid2 q qi * braid1 q qi * braid2 q qi := by
  rw [mul_assoc, mul_assoc]
  ext ⟨a, b, c⟩ ⟨d, e, f⟩
  simp only [braid1_mul_apply, braid2_mul_apply]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;> fin_cases e <;> fin_cases f <;>
    simp [braid1, braid2, braid0] <;> grind

section ribbon
variable (q qi : R)

/-- `K_{2ρ} = K₁² K₂²`, in closed form. -/
def K2rho (q qi : R) : Matrix (Fin 3) (Fin 3) R := !![q ^ 2, 0, 0; 0, 1, 0; 0, 0, qi ^ 2]

theorem K2rho_eq (hq : q * qi = 1) : K1 q qi * K1 q qi * (K2 q qi * K2 q qi) = K2rho q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [K1, K2, K2rho, Matrix.mul_apply, Fin.sum_univ_three] <;> grind

/-- The quantum dimension `tr K_{2ρ} = q² + 1 + qi²`. -/
theorem trace_K2rho : (K2rho q qi).trace = q ^ 2 + 1 + qi ^ 2 := by
  simp [K2rho, Matrix.trace, Fin.sum_univ_three]

/-- `[3]_q = (q³ - qi³)/(q - qi)`, cleared. -/
theorem qdim_is_q3 (hq : q * qi = 1) : (q - qi) * (q ^ 2 + 1 + qi ^ 2) = q ^ 3 - qi ^ 3 := by
  grind

/-- Quantum partial trace over the second factor: `tr₂(X (1 ⊗ K))`. -/
def ptr2 (K : Matrix (Fin 3) (Fin 3) R) (X : W2 R) : Matrix (Fin 3) (Fin 3) R :=
  Matrix.of fun a a' => ∑ b : Fin 3, ∑ c : Fin 3, X (a, b) (a', c) * K c b

/-- `(id ⊗ tr_q)(Ř₀) = q³ · 1`. -/
theorem ptr2_braid0 (hq : q * qi = 1) :
    ptr2 (K2rho q qi) (braid0 q qi) = (q ^ 3) • (1 : Matrix (Fin 3) (Fin 3) R) := by
  ext a a'
  fin_cases a <;> fin_cases a' <;>
    simp [ptr2, braid0, K2rho, Fin.sum_univ_three, Matrix.one_apply] <;> grind

/-- `(id ⊗ tr_q)(Ř₀⁻¹) = qi³ · 1`. -/
theorem ptr2_braid0_inv (hq : q * qi = 1) :
    ptr2 (K2rho q qi) (braid0 q qi - (q - qi) • (1 : W2 R)) = (qi ^ 3) • (1 : Matrix (Fin 3) (Fin 3) R) := by
  ext a a'
  fin_cases a <;> fin_cases a' <;>
    simp [ptr2, braid0, K2rho, Fin.sum_univ_three, Matrix.one_apply] <;> grind

end ribbon

section twist
variable (t ti : R) (ht : t * ti = 1)
include ht

/-- The cube-root normalisation is PROVED: `q = t³`, `qi = ti³` satisfy `q * qi = 1`. -/
theorem cube_root_pair : t ^ 3 * ti ^ 3 = 1 := by
  rw [← mul_pow, ht, one_pow]

/-- `(Ř - t²)(Ř + ti⁴) = 0`: eigenvalues `q^{2/3}` on `Sym²`, `-q^{-4/3}` on `Λ²`. -/
theorem braid_hecke_eigen :
    (braid t ti - (t ^ 2) • (1 : W2 R)) * (braid t ti + (ti ^ 4) • (1 : W2 R)) = 0 := by
  have h0 := braid0_hecke (t ^ 3) (ti ^ 3) (cube_root_pair t ti ht)
  unfold braid
  have key : (ti • braid0 (t ^ 3) (ti ^ 3) - (t ^ 2) • (1 : W2 R)) *
      (ti • braid0 (t ^ 3) (ti ^ 3) + (ti ^ 4) • (1 : W2 R)) =
      (ti ^ 2) • (braid0 (t ^ 3) (ti ^ 3) * braid0 (t ^ 3) (ti ^ 3)) +
      (ti * ti ^ 4 - ti * t ^ 2) • braid0 (t ^ 3) (ti ^ 3) - (t ^ 2 * ti ^ 4) • (1 : W2 R) := by
    simp only [Matrix.sub_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul,
      Matrix.mul_one, smul_smul, smul_add, smul_sub, sub_smul, add_smul]
    module
  rw [key, h0]
  have a1 : ti ^ 2 * (t ^ 3 - ti ^ 3) + (ti * ti ^ 4 - ti * t ^ 2) = 0 := by grind
  have a2 : ti ^ 2 - t ^ 2 * ti ^ 4 = 0 := by grind
  have e : (ti ^ 2) • ((t ^ 3 - ti ^ 3) • braid0 (t ^ 3) (ti ^ 3) + (1 : W2 R)) +
      (ti * ti ^ 4 - ti * t ^ 2) • braid0 (t ^ 3) (ti ^ 3) - (t ^ 2 * ti ^ 4) • (1 : W2 R) =
      (ti ^ 2 * (t ^ 3 - ti ^ 3) + (ti * ti ^ 4 - ti * t ^ 2)) • braid0 (t ^ 3) (ti ^ 3) +
      (ti ^ 2 - t ^ 2 * ti ^ 4) • (1 : W2 R) := by module
  rw [e, a1, a2]; simp

/-- `(id ⊗ tr_q)(Ř) = t⁸ · 1`: the ribbon twist of `W` is the scalar `t⁸ = q^{8/3}`. -/
theorem ribbon_twist :
    ptr2 (K2rho (t ^ 3) (ti ^ 3)) (braid t ti) = (t ^ 8) • (1 : Matrix (Fin 3) (Fin 3) R) := by
  have := ptr2_braid0 (t ^ 3) (ti ^ 3) (cube_root_pair t ti ht)
  unfold braid
  have h : ptr2 (K2rho (t ^ 3) (ti ^ 3)) (ti • braid0 (t ^ 3) (ti ^ 3)) =
      ti • ptr2 (K2rho (t ^ 3) (ti ^ 3)) (braid0 (t ^ 3) (ti ^ 3)) := by
    ext a a'; simp [ptr2, Finset.mul_sum, mul_assoc]
  rw [h, this, smul_smul]
  congr 1
  grind

end twist


/-- `(id ⊗ tr_q)` is `R`-linear. -/
theorem ptr2_smul (c : R) (K : Matrix (Fin 3) (Fin 3) R) (X : W2 R) :
    ptr2 K (c • X) = c • ptr2 K X := by
  ext a a'; simp [ptr2, Finset.mul_sum, mul_assoc]

/-- The inverse braiding `Ř⁻¹ = t • (Ř₀ - (q - qi))`. -/
def braidInv (t ti : R) : W2 R := t • (braid0 (t ^ 3) (ti ^ 3) - (t ^ 3 - ti ^ 3) • (1 : W2 R))

section twist_inv
variable (t ti : R) (ht : t * ti = 1)
include ht

theorem braid_mul_braidInv : braid t ti * braidInv t ti = 1 := by
  unfold braid braidInv
  rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, braid0_mul_inv _ _ (cube_root_pair t ti ht),
    mul_comm ti t, ht, one_smul]

/-- `(id ⊗ tr_q)(Ř⁻¹) = ti⁸ · 1`. -/
theorem ribbon_twist_inv :
    ptr2 (K2rho (t ^ 3) (ti ^ 3)) (braidInv t ti) = (ti ^ 8) • (1 : Matrix (Fin 3) (Fin 3) R) := by
  unfold braidInv
  rw [ptr2_smul, ptr2_braid0_inv _ _ (cube_root_pair t ti ht), smul_smul]
  congr 1
  grind

end twist_inv

/-! ### The exponent `(λ, λ + 2ρ)` and its consistency with `Ř²` -/

/-- `3 (λ, λ + 2ρ)` for `λ = a ω₁ + b ω₂` (`(ω₁,ω₁) = (ω₂,ω₂) = 2/3`, `(ω₁,ω₂) = 1/3`,
`(ρ, ω_i) = 1`): `2(a² + ab + b²) + 6(a + b)`. The twist is `t^{casThirds a b}`, `q = t³`. -/
def casThirds (a b : ℕ) : ℕ := 2 * (a ^ 2 + a * b + b ^ 2) + 6 * (a + b)

theorem casThirds_omega1 : casThirds 1 0 = 8 := by decide
theorem casThirds_omega2 : casThirds 0 1 = 8 := by decide
theorem casThirds_sym : casThirds 2 0 = 20 := by decide
theorem casThirds_adjoint : casThirds 1 1 = 18 := by decide

section consistency
variable (t ti : R) (ht : t * ti = 1)
include ht

/-- The ribbon axiom `θ_{V⊗V} = Ř² (θ ⊗ θ)` on the two simple summands, with the eigenvalues of
`Ř` from `braid_hecke_eigen`: `θ_{2ω₁} = θ_{ω₁}² · (t²)²` and `θ_{ω₂} = θ_{ω₁}² · (ti⁴)²`. -/
theorem twist_consistency :
    t ^ casThirds 2 0 = (t ^ casThirds 1 0) ^ 2 * (t ^ 2) ^ 2 ∧
    t ^ casThirds 0 1 = (t ^ casThirds 1 0) ^ 2 * (ti ^ 4) ^ 2 := by
  refine ⟨by simp [casThirds]; ring, ?_⟩
  simp only [casThirds]
  have : (t ^ 8) ^ 2 * (ti ^ 4) ^ 2 = t ^ 8 := by grind
  simpa using this.symm

end consistency

end QOU.EightfoldWay.UqSl3
