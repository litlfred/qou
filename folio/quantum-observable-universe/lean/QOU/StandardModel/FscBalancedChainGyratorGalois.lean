import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Data.Fintype.BigOperators
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Bar-Hermitian Galois Split and Odd-Order Gyrator Singularity (`det G_9 = 0`)

Formalizes Test 4E-i of `docs/audits/2027-01-02-fsc-phase4-bridge-synthesis.md`
(`docs/audits/scripts/fsc_phase4_bridge_audit.py` §4E) and Test 5D item 4 of
`docs/audits/2027-01-02-fsc-phase5-synthesis.md`.

On the `n`-curve chain with `q * qi = 1`, `δ = q + qi` (bar-even vacuum-ring parameter), and
`h = q - qi` (bar-odd gyrator parameter), the balanced chain operator
`A_n^{bal} = qi • V_n + q • V_nᵀ` decomposes identically (cleared of `2`) as

    2 • A_n^{bal} = S_n^{(2)} + G_n^{(2)},
    S_n^{(2)} = δ • (V_n + V_nᵀ),      G_n^{(2)} = h • (V_nᵀ - V_n).

## Main results (pure `[CommRing R]`, zero `Matrix`, zero `Field`)

* `two_smul_balChainOp_eq_sym_add_gyrator`: exact cleared split `2 • A_n^{bal} = S_n^{(2)} + G_n^{(2)}`.
* `symPart2_symmetric` & `gyratorPart2_skew`: `S_n^{(2)}` is symmetric and `G_n^{(2)}` is
  skew-symmetric for the standard bilinear pairing `⟪u, v⟫ = ∑_i u_i v_i`.
* `balChainOp_bar_hermitian`, `symPart2_bar_even`, `gyratorPart2_bar_odd`: Galois conjugation
  `σ : q ↔ qi` sends `A_n^{bal}` to its transpose, fixes `S_n^{(2)}` (vacuum ring `K`), and
  negates `G_n^{(2)}` (`h · K`).
* `gyratorPart2_at_one`: `G_n^{(2)}|_{q = qi = 1} = 0` identically (proving the classical limit
  `1/90` is purely longitudinal `S_n`, not Hall/gyrator).
* `gyratorPart2_odd_ker` & `det_gyratorPart2_odd`: for EVERY odd order `2k + 1` (and in
  particular **`det_gyratorPart2_nine`: `LinearMap.det (gyratorPart2 9 q qi) = 0`**), the
  gyrator operator has an explicit unimodular kernel vector `oddKerVec k` and **zero determinant
  over EVERY commutative ring `R`** (no `2 ≠ 0`, no domain hypothesis, zero `Matrix`).

## Base ring (§7c)

Generic `[CommRing R]` throughout; zero `Matrix`, zero `Field`, zero `ℝ`, zero `sorry`.

-- Ref: `docs/audits/2027-01-02-fsc-phase4-bridge-synthesis.md` §5; `docs/audits/2027-01-02-fsc-phase5-synthesis.md` §5
-/

namespace QOU.StandardModel.FscBalancedChainGyratorGalois

open Finset

variable {R : Type*} [CommRing R]

/-- Upper-triangular Seifert chain operator `V_n ∈ End_R(R^n)`. -/
def seifertV (n : ℕ) : Module.End R (Fin n → R) where
  toFun u i := u i - if h : i.val + 1 < n then u ⟨i.val + 1, h⟩ else 0
  map_add' u v := by funext i; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c u := by
    funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

/-- Lower-triangular transpose Seifert operator `V_nᵀ ∈ End_R(R^n)`. -/
def seifertVT (n : ℕ) : Module.End R (Fin n → R) where
  toFun u i := u i - if h : 0 < i.val then u ⟨i.val - 1, by omega⟩ else 0
  map_add' u v := by funext i; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c u := by
    funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

/-- Balanced Bring-chain operator `A_n^{bal}(q, qi) = qi • V_n + q • V_nᵀ`. -/
def balChainOp (n : ℕ) (q qi : R) : Module.End R (Fin n → R) :=
  qi • seifertV n + q • seifertVT n

/-- Twice the symmetric part: `2 S_n = (q + qi) • (V_n + V_nᵀ)` (lies in vacuum ring `K`). -/
def symPart2 (n : ℕ) (q qi : R) : Module.End R (Fin n → R) :=
  (q + qi) • (seifertV n + seifertVT n)

/-- Twice the antisymmetric gyrator part: `2 G_n = (q - qi) • (V_nᵀ - V_n)` (lies in `h · K`). -/
def gyratorPart2 (n : ℕ) (q qi : R) : Module.End R (Fin n → R) :=
  (q - qi) • (seifertVT n - seifertV n)

/-- Standard bilinear pairing `⟪u, v⟫ = ∑_i u_i v_i` on `R^n`. -/
def pair (n : ℕ) (u v : Fin n → R) : R :=
  ∑ i : Fin n, u i * v i

/-- **Exact cleared Galois split:** `2 • A_n^{bal} = δ(V_n + V_nᵀ) + h(V_nᵀ - V_n)`. -/
theorem two_smul_balChainOp_eq_sym_add_gyrator (n : ℕ) (q qi : R) :
    (2 : R) • balChainOp n q qi = symPart2 n q qi + gyratorPart2 n q qi := by
  refine LinearMap.ext fun u => funext fun i => ?_
  simp only [balChainOp, symPart2, gyratorPart2, LinearMap.smul_apply, LinearMap.add_apply,
    LinearMap.sub_apply, Pi.smul_apply, Pi.add_apply, Pi.sub_apply, smul_eq_mul]
  ring

/-- `V_nᵀ` is the exact transpose of `V_n` under `pair n`. -/
theorem pair_seifertV_eq_pair_seifertVT (n : ℕ) (u v : Fin n → R) :
    pair n u (seifertV n v) = pair n (seifertVT n u) v := by
  unfold pair
  simp only [seifertV, seifertVT, LinearMap.coe_mk, AddHom.coe_mk, mul_sub, sub_mul,
    Finset.sum_sub_distrib]
  congr 1
  cases n with
  | zero => simp
  | succ m =>
      rw [Fin.sum_univ_castSucc, Fin.sum_univ_succ]
      have hlast : u (Fin.last m) * (if h : (Fin.last m).val + 1 < m + 1
          then v ⟨(Fin.last m).val + 1, h⟩ else 0) = 0 := by simp
      have hfirst : (if h : 0 < (0 : Fin (m + 1)).val
          then u ⟨(0 : Fin (m + 1)).val - 1, by omega⟩ else 0) * v 0 = 0 := by simp
      rw [hlast, add_zero, hfirst, zero_add]
      refine Finset.sum_congr rfl fun i _ => ?_
      have h1 : i.val + 1 < m + 1 := Nat.succ_lt_succ i.isLt
      simp only [Fin.val_castSucc, Fin.val_succ, Nat.add_sub_cancel, h1, Nat.succ_pos, ↓reduceDIte]
      rfl

/-- `V_n` is the exact transpose of `V_nᵀ` under `pair n`. -/
theorem pair_seifertVT_eq_pair_seifertV (n : ℕ) (u v : Fin n → R) :
    pair n u (seifertVT n v) = pair n (seifertV n u) v := by
  have h := pair_seifertV_eq_pair_seifertVT n v u
  have hcomm : ∀ a b : Fin n → R, pair n a b = pair n b a := fun a b =>
    Finset.sum_congr rfl fun i _ => mul_comm _ _
  rw [hcomm u (seifertVT n v), ← h, hcomm v (seifertV n u)]

/-- **Symmetry of `S_n^{(2)}`:** `⟪u, S_n^{(2)} v⟫ = ⟪S_n^{(2)} u, v⟫`. -/
theorem symPart2_symmetric (n : ℕ) (q qi : R) (u v : Fin n → R) :
    pair n u (symPart2 n q qi v) = pair n (symPart2 n q qi u) v := by
  have h1 := pair_seifertV_eq_pair_seifertVT n u v
  have h2 := pair_seifertVT_eq_pair_seifertV n u v
  have haddL : ∀ a b c : Fin n → R, pair n (a + b) c = pair n a c + pair n b c := fun a b c => by
    simp only [pair, Pi.add_apply, add_mul, Finset.sum_add_distrib]
  have haddR : ∀ a b c : Fin n → R, pair n a (b + c) = pair n a b + pair n a c := fun a b c => by
    simp only [pair, Pi.add_apply, mul_add, Finset.sum_add_distrib]
  have hsmulL : ∀ (c : R) (a b : Fin n → R), pair n (c • a) b = c * pair n a b := fun c a b => by
    simp only [pair, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => by ring
  have hsmulR : ∀ (c : R) (a b : Fin n → R), pair n a (c • b) = c * pair n a b := fun c a b => by
    simp only [pair, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => by ring
  simp only [symPart2, LinearMap.smul_apply, LinearMap.add_apply, hsmulL, hsmulR, haddL, haddR,
    h1, h2]
  ring

/-- **Skew-symmetry of `G_n^{(2)}`:** `⟪u, G_n^{(2)} v⟫ = -⟪G_n^{(2)} u, v⟫`. -/
theorem gyratorPart2_skew (n : ℕ) (q qi : R) (u v : Fin n → R) :
    pair n u (gyratorPart2 n q qi v) = -pair n (gyratorPart2 n q qi u) v := by
  have h1 := pair_seifertV_eq_pair_seifertVT n u v
  have h2 := pair_seifertVT_eq_pair_seifertV n u v
  have hsubL : ∀ a b c : Fin n → R, pair n (a - b) c = pair n a c - pair n b c := fun a b c => by
    simp only [pair, Pi.sub_apply, sub_mul, Finset.sum_sub_distrib]
  have hsubR : ∀ a b c : Fin n → R, pair n a (b - c) = pair n a b - pair n a c := fun a b c => by
    simp only [pair, Pi.sub_apply, mul_sub, Finset.sum_sub_distrib]
  have hsmulL : ∀ (c : R) (a b : Fin n → R), pair n (c • a) b = c * pair n a b := fun c a b => by
    simp only [pair, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => by ring
  have hsmulR : ∀ (c : R) (a b : Fin n → R), pair n a (c • b) = c * pair n a b := fun c a b => by
    simp only [pair, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => by ring
  simp only [gyratorPart2, LinearMap.smul_apply, LinearMap.sub_apply, hsmulL, hsmulR, hsubL, hsubR,
    h1, h2]
  ring

/-- **Bar-Hermitian Galois property:** swapping `q ↔ qi` is transposition of `A_n^{bal}`:
`⟪u, A_n^{bal}(qi, q) v⟫ = ⟪A_n^{bal}(q, qi) u, v⟫`. -/
theorem balChainOp_bar_hermitian (n : ℕ) (q qi : R) (u v : Fin n → R) :
    pair n u (balChainOp n qi q v) = pair n (balChainOp n q qi u) v := by
  have h1 := pair_seifertV_eq_pair_seifertVT n u v
  have h2 := pair_seifertVT_eq_pair_seifertV n u v
  have haddL : ∀ a b c : Fin n → R, pair n (a + b) c = pair n a c + pair n b c := fun a b c => by
    simp only [pair, Pi.add_apply, add_mul, Finset.sum_add_distrib]
  have haddR : ∀ a b c : Fin n → R, pair n a (b + c) = pair n a b + pair n a c := fun a b c => by
    simp only [pair, Pi.add_apply, mul_add, Finset.sum_add_distrib]
  have hsmulL : ∀ (c : R) (a b : Fin n → R), pair n (c • a) b = c * pair n a b := fun c a b => by
    simp only [pair, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => by ring
  have hsmulR : ∀ (c : R) (a b : Fin n → R), pair n a (c • b) = c * pair n a b := fun c a b => by
    simp only [pair, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => by ring
  simp only [balChainOp, LinearMap.add_apply, LinearMap.smul_apply, haddL, haddR, hsmulL, hsmulR,
    h1, h2]
  ring

/-- `S_n^{(2)}` is bar-even (fixed under `q ↔ qi`, lives in the vacuum ring `K`). -/
theorem symPart2_bar_even (n : ℕ) (q qi : R) :
    symPart2 n qi q = symPart2 n q qi := by
  simp only [symPart2, add_comm]

/-- `G_n^{(2)}` is bar-odd (negated under `q ↔ qi`, lives in `h · K`). -/
theorem gyratorPart2_bar_odd (n : ℕ) (q qi : R) :
    gyratorPart2 n qi q = -gyratorPart2 n q qi := by
  refine LinearMap.ext fun u => funext fun i => ?_
  simp only [gyratorPart2, LinearMap.smul_apply, LinearMap.neg_apply, Pi.smul_apply, Pi.neg_apply,
    smul_eq_mul]
  ring

/-- **Classical vanishing:** at `q = qi = 1`, the gyrator part vanishes identically (`G_n = 0`). -/
theorem gyratorPart2_at_one (n : ℕ) :
    gyratorPart2 n (1 : R) 1 = 0 := by
  simp [gyratorPart2]

/-- At `q = qi = 1`, `A_n^{bal}` is the purely symmetric resistance ladder `V_n + V_nᵀ`. -/
theorem balChainOp_at_one (n : ℕ) :
    balChainOp n (1 : R) 1 = seifertV n + seifertVT n := by
  simp [balChainOp]

/-! ### Singular odd-order gyrator (`det G_{2k+1} = 0`, in particular `det G_9 = 0`) -/

/-- Explicit unimodular kernel vector of `G_{2k+1}`: `1` on even indices, `0` on odd indices. -/
def oddKerVec (k : ℕ) : Fin (2 * k + 1) → R :=
  fun i => if i.val % 2 = 0 then 1 else 0

theorem oddKerVec_zero (k : ℕ) :
    oddKerVec (R := R) k ⟨0, Nat.succ_pos _⟩ = 1 := by
  simp [oddKerVec]

/-- `oddKerVec k` is annihilated by `V_{2k+1}ᵀ - V_{2k+1}` (and hence by `G_{2k+1}`) for every
`k : ℕ` over EVERY `[CommRing R]`. -/
theorem gyratorPart2_odd_ker (k : ℕ) (q qi : R) :
    gyratorPart2 (2 * k + 1) q qi (oddKerVec k) = 0 := by
  funext i
  simp only [gyratorPart2, LinearMap.smul_apply, LinearMap.sub_apply, Pi.smul_apply, Pi.sub_apply,
    Pi.zero_apply, smul_eq_mul, seifertVT, seifertV, LinearMap.coe_mk, AddHom.coe_mk, oddKerVec]
  have hdiff : (if h : i.val + 1 < 2 * k + 1 then
        (if (i.val + 1) % 2 = 0 then (1 : R) else 0) else 0)
      - (if h : 0 < i.val then
        (if (i.val - 1) % 2 = 0 then (1 : R) else 0) else 0) = 0 := by
    by_cases heven : i.val % 2 = 0
    · have h1 : (i.val + 1) % 2 ≠ 0 := by omega
      have h2 : ∀ (h : 0 < i.val), (i.val - 1) % 2 ≠ 0 := fun _ => by omega
      split_ifs with hlt hpos <;> simp_all
    · have hlt : i.val + 1 < 2 * k + 1 := by omega
      have hpos : 0 < i.val := by omega
      have h1 : (i.val + 1) % 2 = 0 := by omega
      have h2 : (i.val - 1) % 2 = 0 := by omega
      simp [hlt, hpos, h1, h2]
  linear_combination (q - qi) * hdiff

/-- Unimodular triangular change of basis on `R^{2k+1}` sending `e_0 ↦ oddKerVec k`. -/
private def oddKerBasisEquiv (k : ℕ) : (Fin (2 * k + 1) → R) ≃ₗ[R] (Fin (2 * k + 1) → R) where
  toFun v i := if i.val = 0 then v i else if i.val % 2 = 0 then v i + v ⟨0, Nat.succ_pos _⟩ else v i
  invFun w i := if i.val = 0 then w i else if i.val % 2 = 0 then w i - w ⟨0, Nat.succ_pos _⟩ else w i
  map_add' u v := by funext i; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c v := by
    funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring
  left_inv v := by
    funext i
    dsimp only
    by_cases h0 : i.val = 0
    · simp [h0]
    · by_cases hev : i.val % 2 = 0 <;> simp [h0, hev]
  right_inv w := by
    funext i
    dsimp only
    by_cases h0 : i.val = 0
    · simp [h0]
    · by_cases hev : i.val % 2 = 0 <;> simp [h0, hev]

/-- Projection killing coordinate `0` on `R^{2k+1}` (as a `LinearMap.pi` of 1D maps). -/
private def killZeroProj (k : ℕ) : Module.End R (Fin (2 * k + 1) → R) :=
  LinearMap.pi fun i =>
    (if i.val = 0 then (0 : R →ₗ[R] R) else LinearMap.id).comp (LinearMap.proj i)

private theorem det_killZeroProj (k : ℕ) :
    LinearMap.det (killZeroProj (R := R) k) = 0 := by
  unfold killZeroProj
  rw [LinearMap.det_pi]
  refine Finset.prod_eq_zero (Finset.mem_univ (⟨0, Nat.succ_pos _⟩ : Fin (2 * k + 1))) ?_
  simp

/-- **Singular Odd-Order Gyrator Theorem (all `k : ℕ`, EVERY `[CommRing R]`, zero `Matrix`):**
`LinearMap.det (gyratorPart2 (2 * k + 1) q qi) = 0` identically. -/
theorem det_gyratorPart2_odd (k : ℕ) (q qi : R) :
    LinearMap.det (gyratorPart2 (2 * k + 1) q qi) = 0 := by
  let e := oddKerBasisEquiv (R := R) k
  let g : Module.End R (Fin (2 * k + 1) → R) :=
    e.symm.toLinearMap ∘ₗ gyratorPart2 (2 * k + 1) q qi ∘ₗ e.toLinearMap
  have hg_conj : LinearMap.det g = LinearMap.det (gyratorPart2 (2 * k + 1) q qi) := by
    change LinearMap.det (e.symm.conj (gyratorPart2 (2 * k + 1) q qi)) = _
    exact LinearMap.det_conj (gyratorPart2 (2 * k + 1) q qi) e.symm
  have hkill : g ∘ₗ killZeroProj k = g := by
    refine LinearMap.ext fun v => funext fun i => ?_
    simp only [g, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap]
    have hdiff : e (v - killZeroProj k v) = v ⟨0, Nat.succ_pos _⟩ • oddKerVec k := by
      funext j
      simp only [e, oddKerBasisEquiv, LinearEquiv.coe_mk, LinearMap.coe_mk, AddHom.coe_mk,
        Pi.sub_apply, Pi.smul_apply, smul_eq_mul, oddKerVec, killZeroProj, LinearMap.pi_apply,
        LinearMap.comp_apply, LinearMap.proj_apply]
      by_cases hj : j.val = 0
      · have hjeq : j = ⟨0, Nat.succ_pos _⟩ := Fin.ext hj
        subst hjeq
        simp
      · simp only [hj, ↓reduceIte, LinearMap.id_apply, sub_self, zero_add]
        split_ifs <;> simp
    have hsub : gyratorPart2 (2 * k + 1) q qi (e v) -
        gyratorPart2 (2 * k + 1) q qi (e (killZeroProj k v)) = 0 := by
      rw [← map_sub, ← map_sub, hdiff, map_smul, gyratorPart2_odd_ker, smul_zero]
    exact congrArg (fun w => e.symm w i) (sub_eq_zero.mp hsub).symm
  rw [← hg_conj, ← hkill, LinearMap.det_comp, det_killZeroProj, mul_zero]

/-- **Bring 9-curve gyrator determinant vanishes identically over EVERY `[CommRing R]`:**
`det(2 G_9) = 0`. -/
theorem det_gyratorPart2_nine (q qi : R) :
    LinearMap.det (gyratorPart2 9 q qi) = 0 :=
  det_gyratorPart2_odd 4 q qi

end QOU.StandardModel.FscBalancedChainGyratorGalois
