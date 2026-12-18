import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Trace

set_option maxHeartbeats 1000000

/-!
# Conjugate weight sectors: `S_w = q^{2w} S_{−w}` on every three-strand braid

**Tier: standard.** Bean `qou-3aii` (strong CP). Carl's card (Dec 18 2026): keep `T₃` a
weight *state* of `V` (as `def:quark` and `def:labelled-mass-trace` say), and attack the
sign of `det M_u · det M_d` on that reading. `QuarkWeightStateReading.lean` shows that
single-strand weight-resolved masses depend on the strand and can change sign. This file
gives the strand-independent alternative, the **sector masses** of `def:sector-labelled-mass`:
`S_w(β) = tr(P_w K^{⊗3} ρ(β))`, where `P_w` projects onto total weight `w = #+ − #−`.

## Result

* `sect_one`, `sect_three`: for every braid word `β` on three strands,
  `S₁(β) = q² S₋₁(β)` and `S₃(β) = q⁶ S₋₃(β)` (stated times `q⁶`, so no inverse is used).
* `sect_product_nonneg`: over an ordered commutative ring with `q ≠ 0`,
  `S₁ · S₋₁ = q² S₋₁² ≥ 0`.
* `det_sector_nonneg`: for any family of generation words `β_k`, the conjugate-sector mass
  matrices `diag(S₁(β_k))` and `diag(S₋₁(β_k))` have `det · det ≥ 0`. So `arg det M = 0`
  on this reading, with no line factor and no further hypothesis.

## Why

`J` flips every weight and reverses the strand order. It sends `σ₁ ↔ σ₂`
(`t1_flip`, `t2_flip`), the sector `w` to `−w`, and `K` to `K⁻¹`. The half twist
`Δ = σ₁σ₂σ₁` undoes the swap (`dd_rho`: `Δ ρ(β) = ρ(β^refl) Δ`) and commutes with every
sector weight (`dd_comm`). Trace cyclicity then gives `S_w(β) = tr(P_{−w} K^{−1} ρ(β))`,
and on the sector `−w`, `K^{−1} = q^{2w} K`.

## Conventions

`Ř` on `V ⊗ V` (basis `++, +−, −+, −−`) is `q` on `++`, `−−` and `[[0,1],[1,q−q⁻¹]]` in the
middle. Ring-first: generators are `t = qŘ` and `tᵢ = q²t⁻¹ = t − (q²−1)` (polynomial in
`q`), and the pivotal weight is `q³K^{⊗3}` (exponents `wt + 3 ≥ 0`). Both rescalings are a
common power of `q` on every sector, so ratios and signs are unchanged. States are
`k = 4s₀ + 2s₁ + s₂`, `sᵢ = 0` for `+`. The `8 × 8` literals were generated and checked by
`sectors.py`/`gen3.py` (project files `t3-line-or-state-2026-12-18/`); every product used
is proved here entrywise.

## Scope

Three strands (the Borromean and baryon words). The identity was checked symbolically
on four strands as well, but is proved here only for three. That a quark's flavour-resolved
mass is its conjugate-sector mass is the sector reading of `def:sector-labelled-mass`.
No value of `q₀` and no measured input enters.
-/


namespace QOU.StandardModel.ConjugateSectorMass
open Matrix
variable {R : Type*} [CommRing R]

/-- Literal `t1` (see module doc). -/
def t1 (q : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q^2, 0, 0, 0, 0, 0, 0, 0;
    0, q^2, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, q, 0, 0, 0;
    0, 0, 0, 0, 0, q, 0, 0;
    0, 0, q, 0, q^2 - 1, 0, 0, 0;
    0, 0, 0, q, 0, q^2 - 1, 0, 0;
    0, 0, 0, 0, 0, 0, q^2, 0;
    0, 0, 0, 0, 0, 0, 0, q^2]

/-- Literal `t1i` (see module doc). -/
def t1i (q : R) : Matrix (Fin 8) (Fin 8) R :=
  !![1, 0, 0, 0, 0, 0, 0, 0;
    0, 1, 0, 0, 0, 0, 0, 0;
    0, 0, 1 - q^2, 0, q, 0, 0, 0;
    0, 0, 0, 1 - q^2, 0, q, 0, 0;
    0, 0, q, 0, 0, 0, 0, 0;
    0, 0, 0, q, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 1, 0;
    0, 0, 0, 0, 0, 0, 0, 1]

/-- Literal `t2` (see module doc). -/
def t2 (q : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q^2, 0, 0, 0, 0, 0, 0, 0;
    0, 0, q, 0, 0, 0, 0, 0;
    0, q, q^2 - 1, 0, 0, 0, 0, 0;
    0, 0, 0, q^2, 0, 0, 0, 0;
    0, 0, 0, 0, q^2, 0, 0, 0;
    0, 0, 0, 0, 0, 0, q, 0;
    0, 0, 0, 0, 0, q, q^2 - 1, 0;
    0, 0, 0, 0, 0, 0, 0, q^2]

/-- Literal `t2i` (see module doc). -/
def t2i (q : R) : Matrix (Fin 8) (Fin 8) R :=
  !![1, 0, 0, 0, 0, 0, 0, 0;
    0, 1 - q^2, q, 0, 0, 0, 0, 0;
    0, q, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 1, 0, 0, 0, 0;
    0, 0, 0, 0, 1, 0, 0, 0;
    0, 0, 0, 0, 0, 1 - q^2, q, 0;
    0, 0, 0, 0, 0, q, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 1]

/-- Literal `m12` (see module doc). -/
def m12 (q : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q^4, 0, 0, 0, 0, 0, 0, 0;
    0, 0, q^3, 0, 0, 0, 0, 0;
    0, 0, 0, 0, q^3, 0, 0, 0;
    0, 0, 0, 0, 0, 0, q^2, 0;
    0, q^2, q^3 - q, 0, q^4 - q^2, 0, 0, 0;
    0, 0, 0, q^3, 0, 0, q^3 - q, 0;
    0, 0, 0, 0, 0, q^3, q^4 - q^2, 0;
    0, 0, 0, 0, 0, 0, 0, q^4]

/-- Literal `m21` (see module doc). -/
def m21 (q : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q^4, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, q^2, 0, 0, 0;
    0, q^3, 0, 0, q^3 - q, 0, 0, 0;
    0, 0, 0, 0, 0, q^3, 0, 0;
    0, 0, q^3, 0, q^4 - q^2, 0, 0, 0;
    0, 0, 0, 0, 0, 0, q^3, 0;
    0, 0, 0, q^2, 0, q^3 - q, q^4 - q^2, 0;
    0, 0, 0, 0, 0, 0, 0, q^4]

/-- Literal `dd` (see module doc). -/
def dd (q : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q^6, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, q^4, 0, 0, 0;
    0, 0, q^4, 0, q^5 - q^3, 0, 0, 0;
    0, 0, 0, 0, 0, 0, q^4, 0;
    0, q^4, q^5 - q^3, 0, q^6 - q^4, 0, 0, 0;
    0, 0, 0, 0, 0, q^4, q^5 - q^3, 0;
    0, 0, 0, q^4, 0, q^5 - q^3, q^6 - q^4, 0;
    0, 0, 0, 0, 0, 0, 0, q^6]

/-- Literal `n12` (see module doc). -/
def n12 (q : R) : Matrix (Fin 8) (Fin 8) R :=
  !![1, 0, 0, 0, 0, 0, 0, 0;
    0, 1 - q^2, q, 0, 0, 0, 0, 0;
    0, (-q^3 + q), 0, 0, q, 0, 0, 0;
    0, 0, 0, 1 - q^2, 0, (-q^3 + q), q^2, 0;
    0, q^2, 0, 0, 0, 0, 0, 0;
    0, 0, 0, q, 0, 0, 0, 0;
    0, 0, 0, 0, 0, q, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 1]

/-- Literal `di` (see module doc). -/
def di (q : R) : Matrix (Fin 8) (Fin 8) R :=
  !![1, 0, 0, 0, 0, 0, 0, 0;
    0, 1 - q^2, (-q^3 + q), 0, q^2, 0, 0, 0;
    0, (-q^3 + q), q^2, 0, 0, 0, 0, 0;
    0, 0, 0, 1 - q^2, 0, (-q^3 + q), q^2, 0;
    0, q^2, 0, 0, 0, 0, 0, 0;
    0, 0, 0, (-q^3 + q), 0, q^2, 0, 0;
    0, 0, 0, q^2, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, 1]

/-- Literal `dd_t1` (see module doc). -/
def dd_t1 (q : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q^8, 0, 0, 0, 0, 0, 0, 0;
    0, 0, q^5, 0, q^6 - q^4, 0, 0, 0;
    0, 0, q^6 - q^4, 0, q^7 - q^5 + q^3, 0, 0, 0;
    0, 0, 0, 0, 0, 0, q^6, 0;
    0, q^6, q^7 - q^5, 0, q^8 - q^6, 0, 0, 0;
    0, 0, 0, q^5, 0, q^6 - q^4, q^7 - q^5, 0;
    0, 0, 0, q^6 - q^4, 0, q^7 - q^5 + q^3, q^8 - q^6, 0;
    0, 0, 0, 0, 0, 0, 0, q^8]

/-- Literal `dd_t2` (see module doc). -/
def dd_t2 (q : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q^8, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, q^6, 0, 0, 0;
    0, q^5, q^6 - q^4, 0, q^7 - q^5, 0, 0, 0;
    0, 0, 0, 0, 0, q^5, q^6 - q^4, 0;
    0, q^6 - q^4, q^7 - q^5 + q^3, 0, q^8 - q^6, 0, 0, 0;
    0, 0, 0, 0, 0, q^6 - q^4, q^7 - q^5 + q^3, 0;
    0, 0, 0, q^6, 0, q^7 - q^5, q^8 - q^6, 0;
    0, 0, 0, 0, 0, 0, 0, q^8]

/-- Literal `dd_t1i` (see module doc). -/
def dd_t1i (q : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q^6, 0, 0, 0, 0, 0, 0, 0;
    0, 0, q^5, 0, 0, 0, 0, 0;
    0, 0, 0, 0, q^5, 0, 0, 0;
    0, 0, 0, 0, 0, 0, q^4, 0;
    0, q^4, q^5 - q^3, 0, q^6 - q^4, 0, 0, 0;
    0, 0, 0, q^5, 0, 0, q^5 - q^3, 0;
    0, 0, 0, 0, 0, q^5, q^6 - q^4, 0;
    0, 0, 0, 0, 0, 0, 0, q^6]

/-- Literal `dd_t2i` (see module doc). -/
def dd_t2i (q : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q^6, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, q^4, 0, 0, 0;
    0, q^5, 0, 0, q^5 - q^3, 0, 0, 0;
    0, 0, 0, 0, 0, q^5, 0, 0;
    0, 0, q^5, 0, q^6 - q^4, 0, 0, 0;
    0, 0, 0, 0, 0, 0, q^5, 0;
    0, 0, 0, q^4, 0, q^5 - q^3, q^6 - q^4, 0;
    0, 0, 0, 0, 0, 0, 0, q^6]

theorem mul_t1_t2 (q : R) : t1 q * t2 q = m12 q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [t1, t2, m12, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_m12_t1 (q : R) : m12 q * t1 q = dd q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [m12, t1, dd, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_t2_t1 (q : R) : t2 q * t1 q = m21 q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [t2, t1, m21, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_m21_t2 (q : R) : m21 q * t2 q = dd q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [m21, t2, dd, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_t1i_t2i (q : R) : t1i q * t2i q = n12 q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [t1i, t2i, n12, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_n12_t1i (q : R) : n12 q * t1i q = di q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [n12, t1i, di, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_dd_t1 (q : R) : dd q * t1 q = dd_t1 q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [dd, t1, dd_t1, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_t2_dd (q : R) : t2 q * dd q = dd_t1 q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [t2, dd, dd_t1, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_dd_t2 (q : R) : dd q * t2 q = dd_t2 q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [dd, t2, dd_t2, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_t1_dd (q : R) : t1 q * dd q = dd_t2 q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [t1, dd, dd_t2, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_dd_t1i (q : R) : dd q * t1i q = dd_t1i q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [dd, t1i, dd_t1i, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_t2i_dd (q : R) : t2i q * dd q = dd_t1i q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [t2i, dd, dd_t1i, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_dd_t2i (q : R) : dd q * t2i q = dd_t2i q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [dd, t2i, dd_t2i, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_t1i_dd (q : R) : t1i q * dd q = dd_t2i q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [t1i, dd, dd_t2i, Matrix.mul_apply, Fin.sum_univ_eight] <;> ring_nf

theorem mul_dd_di (q : R) : dd q * di q = q ^ 6 • (1 : Matrix (Fin 8) (Fin 8) R) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [dd, di, Matrix.mul_apply, Fin.sum_univ_eight, Matrix.one_apply] <;> ring_nf

theorem mul_di_dd (q : R) : di q * dd q = q ^ 6 • (1 : Matrix (Fin 8) (Fin 8) R) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [di, dd, Matrix.mul_apply, Fin.sum_univ_eight, Matrix.one_apply] <;> ring_nf

/-! ### Weight flip with order reversal -/

/-- `k ↦ J k`: flip every weight and reverse the strand order (`k = 4s₀+2s₁+s₂`). -/
def fl : Fin 8 → Fin 8 := ![7, 3, 5, 1, 6, 2, 4, 0]

/-- `J` as a permutation (an involution). -/
def flipJ : Equiv.Perm (Fin 8) := ⟨fl, fl, by decide, by decide⟩

theorem t1_flip (q : R) : (t1 q).submatrix flipJ flipJ = t2 q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [flipJ, fl, t1, t2]

theorem t2_flip (q : R) : (t2 q).submatrix flipJ flipJ = t1 q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [flipJ, fl, t1, t2]

theorem t1i_flip (q : R) : (t1i q).submatrix flipJ flipJ = t2i q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [flipJ, fl, t1i, t2i]

theorem t2i_flip (q : R) : (t2i q).submatrix flipJ flipJ = t1i q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [flipJ, fl, t1i, t2i]

/-! ### Braid words -/

/-- Generator `(i, true) = σᵢ`, `(i, false) = σᵢ⁻¹` (Hecke-normalised: `qŘ`, `q²(qŘ)⁻¹`). -/
def gen (q : R) : Fin 2 × Bool → Matrix (Fin 8) (Fin 8) R
  | (0, true) => t1 q
  | (0, false) => t1i q
  | (1, true) => t2 q
  | (1, false) => t2i q

/-- `σᵢ ↦ σ_{1−i}`. -/
def refl (g : Fin 2 × Bool) : Fin 2 × Bool := (g.1.rev, g.2)

/-- The (normalised) braid action of a word. -/
def rho (q : R) (w : List (Fin 2 × Bool)) : Matrix (Fin 8) (Fin 8) R := (w.map (gen q)).prod

theorem gen_flip (q : R) (g : Fin 2 × Bool) :
    (gen q g).submatrix flipJ flipJ = gen q (refl g) := by
  rcases g with ⟨i, b⟩; fin_cases i <;> cases b <;>
    simp [gen, refl, t1_flip, t2_flip, t1i_flip, t2i_flip]

theorem dd_gen (q : R) (g : Fin 2 × Bool) : dd q * gen q g = gen q (refl g) * dd q := by
  rcases g with ⟨i, b⟩; fin_cases i <;> cases b <;>
    simp [gen, refl, mul_dd_t1, mul_t2_dd, mul_dd_t2, mul_t1_dd, mul_dd_t1i, mul_t2i_dd,
      mul_dd_t2i, mul_t1i_dd]

theorem rho_flip (q : R) (w : List (Fin 2 × Bool)) :
    (rho q w).submatrix flipJ flipJ = rho q (w.map refl) := by
  induction w with
  | nil => simp [rho]
  | cons g w ih =>
    simp only [rho, List.map_cons, List.prod_cons] at ih ⊢
    rw [← Matrix.submatrix_mul_equiv _ _ _ flipJ, gen_flip, ih, List.map_map]

theorem dd_rho (q : R) (w : List (Fin 2 × Bool)) :
    dd q * rho q w = rho q (w.map refl) * dd q := by
  induction w with
  | nil => simp [rho]
  | cons g w ih =>
    simp only [rho, List.map_cons, List.prod_cons, List.map_map] at ih ⊢
    rw [← mul_assoc, dd_gen, mul_assoc, ih, mul_assoc]

/-! ### Sector masses -/

/-- Total weight `#+ − #−` of a state. -/
def wt : Fin 8 → ℤ := ![3, 1, 1, -1, 1, -1, -1, -3]

/-- Pivotal exponent `wt + 3` (so `K^{⊗3}` scaled by `q³` has no inverse). -/
def ex : Fin 8 → ℕ := ![6, 4, 4, 2, 4, 2, 2, 0]

/-- Pivotal weight restricted to the sector of total weight `w`. -/
def dsec (q : R) (w : ℤ) (k : Fin 8) : R := if wt k = w then q ^ ex k else 0

/-- **Sector mass** `S_w(X) = tr(P_w K^{⊗3} X)` (up to the common factor `q³`). -/
def sect (q : R) (w : ℤ) (X : Matrix (Fin 8) (Fin 8) R) : R := (diagonal (dsec q w) * X).trace

theorem t1_comm (q : R) (w : ℤ) : t1 q * diagonal (dsec q w) = diagonal (dsec q w) * t1 q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [t1, dsec, wt, ex] <;> ring_nf

theorem t2_comm (q : R) (w : ℤ) : t2 q * diagonal (dsec q w) = diagonal (dsec q w) * t2 q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [t2, dsec, wt, ex] <;> ring_nf

theorem dd_comm (q : R) (w : ℤ) : dd q * diagonal (dsec q w) = diagonal (dsec q w) * dd q := by
  rw [← mul_m12_t1, ← mul_t1_t2, mul_assoc, mul_assoc, t1_comm, ← mul_assoc (t2 q),
    t2_comm, mul_assoc, ← mul_assoc (t1 q), t1_comm]
  simp only [mul_assoc]

theorem dsec_flip_one (q : R) : (fun k => dsec q 1 (flipJ k)) = fun k => q ^ 2 * dsec q (-1) k := by
  funext k; fin_cases k <;> simp [flipJ, fl, dsec, wt, ex] <;> ring_nf

theorem dsec_flip_three (q : R) :
    (fun k => dsec q 3 (flipJ k)) = fun k => q ^ 6 * dsec q (-3) k := by
  funext k; fin_cases k <;> simp [flipJ, fl, dsec, wt, ex] <;> ring_nf

theorem trace_flip (X : Matrix (Fin 8) (Fin 8) R) : (X.submatrix flipJ flipJ).trace = X.trace := by
  simp only [Matrix.trace, Matrix.diag, Matrix.submatrix_apply]
  exact Equiv.sum_comp flipJ (fun i => X i i)

/-- **Conjugate sectors, general form.** If flipping sends the `a`-sector weight to `c`
    times the `b`-sector weight, then `q⁶ S_a = c q⁶ S_b` on every braid word. -/
theorem sect_conj (q : R) (a b : ℤ) (c : R)
    (h : (fun k => dsec q a (flipJ k)) = fun k => c * dsec q b k) (w : List (Fin 2 × Bool)) :
    q ^ 6 * sect q a (rho q w) = c * (q ^ 6 * sect q b (rho q w)) := by
  have e1 : sect q a (rho q w) = c * sect q b (rho q (w.map refl)) := by
    unfold sect
    rw [← trace_flip, ← Matrix.submatrix_mul_equiv _ _ _ flipJ, Matrix.submatrix_diagonal_equiv,
      rho_flip]
    have : (fun k => dsec q a (flipJ k)) = (dsec q a ∘ flipJ) := rfl
    rw [← this, h, show (diagonal fun k => c * dsec q b k) = c • diagonal (dsec q b) by
      ext i j; simp [diagonal_apply], smul_mul_assoc, trace_smul, smul_eq_mul]
  have e2 : q ^ 6 * sect q b (rho q (w.map refl)) = q ^ 6 * sect q b (rho q w) := by
    unfold sect
    have key : (diagonal (dsec q b) * rho q (w.map refl)) * (dd q * di q) =
        dd q * (diagonal (dsec q b) * rho q w * di q) := by
      rw [← mul_assoc, mul_assoc (diagonal _), ← dd_rho, ← mul_assoc, ← dd_comm, mul_assoc,
        mul_assoc]
      simp only [mul_assoc]
    have h1 := congrArg Matrix.trace key
    rw [mul_dd_di, Matrix.mul_smul, mul_one, trace_smul, smul_eq_mul, Matrix.trace_mul_comm (dd q),
      mul_assoc, mul_di_dd, Matrix.mul_smul, mul_one, trace_smul, smul_eq_mul] at h1
    exact h1
  rw [e1, mul_left_comm, e2]

/-- **`S₁ = q² S₋₁`** (times `q⁶`): the `uud`-type and `udd`-type sector masses of any
    three-strand braid. -/
theorem sect_one (q : R) (w : List (Fin 2 × Bool)) :
    q ^ 6 * sect q 1 (rho q w) = q ^ 2 * (q ^ 6 * sect q (-1) (rho q w)) :=
  sect_conj q 1 (-1) _ (dsec_flip_one q) w

/-- **`S₃ = q⁶ S₋₃`** (times `q⁶`). -/
theorem sect_three (q : R) (w : List (Fin 2 × Bool)) :
    q ^ 6 * sect q 3 (rho q w) = q ^ 6 * (q ^ 6 * sect q (-3) (rho q w)) :=
  sect_conj q 3 (-3) _ (dsec_flip_three q) w

section Ordered
variable {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]

/-- **The conjugate-sector product is a square times `q²`**, so never negative. -/
theorem sect_product_nonneg (q : S) (hq : q ≠ 0) (w : List (Fin 2 × Bool)) :
    0 ≤ sect q 1 (rho q w) * sect q (-1) (rho q w) := by
  have h := sect_one q w
  have h6 : q ^ 6 ≠ 0 := pow_ne_zero _ hq
  have : sect q 1 (rho q w) = q ^ 2 * sect q (-1) (rho q w) := by
    apply mul_left_cancel₀ h6; rw [h]; ring
  rw [this]; nlinarith [sq_nonneg (q * sect q (-1) (rho q w))]

/-- **`det M_u · det M_d ≥ 0` on the conjugate-sector reading**, for any family of
    generation words. -/
theorem det_sector_nonneg {n : ℕ} (q : S) (hq : q ≠ 0) (β : Fin n → List (Fin 2 × Bool)) :
    0 ≤ (diagonal fun k => sect q 1 (rho q (β k))).det *
      (diagonal fun k => sect q (-1) (rho q (β k))).det := by
  rw [det_diagonal, det_diagonal, ← Finset.prod_mul_distrib]
  exact Finset.prod_nonneg fun k _ => sect_product_nonneg q hq (β k)

end Ordered

end QOU.StandardModel.ConjugateSectorMass
