import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring

/-!
# Odd-Dirac Factorization of the Bring Chain Operator `A_n`

Formalizes Test 4B-i of `docs/audits/2027-01-02-fsc-phase4-bridge-synthesis.md`
(`docs/audits/scripts/fsc_phase4_bridge_audit.py` §4B) and Test 5D item 3 of
`docs/audits/2027-01-02-fsc-phase5-synthesis.md`.

For every `n : ℕ` and every parameter `t : R` in an arbitrary commutative ring `R`, define the
odd-Dirac pair `(x_+, x_-)` between the `n`-curve sector `R^n` and the `(n+1)`-strand sector
`R^{n+1}`:

    (x_+ u)_k = (if k < n then u_k else 0) - (if 0 < k then t · u_{k-1} else 0)
    (x_- v)_i = v_i - v_{i+1}.

## Main results (pure `[CommRing R]`, zero `Matrix`, all `n : ℕ`)

* `odd_dirac_curve_factorization`: `x_- ∘ₗ x_+ = A_n = V_n + t • V_nᵀ` identically.
* `diracMinus_psiR` & `strandLaplacian_psiR`: `ψ_R = (1, …, 1) ∈ ker(x_-) ⊆ ker(Δ₁)`.
* `diracPlusT_psiL`: `ψ_L = (tⁿ, t^{n-1}, …, 1) ∈ ker(x_+ᵀ)`.
* `pairing_psiL_psiR`: `⟨ψ_L | ψ_R⟩ = ∑_{k=0}^n t^k = D_n(t)`.
* `chainDet_eq_qPow_mul_qIntBal`: at `t = q²` (`q * qi = 1`), `D_n(q²) = qⁿ · [n + 1]_q`.
* `cleared_boundary_shift` & `cleared_boundary_shift_eight`:
  `tⁿ · D_{n+1}(t) - t^{n+1} · D_n(t) = tⁿ`, and at `n = 8, t = q²`:
  `D_8(q²) · D_9(q²) = (q · [9]_q · [10]_q) · (q²)⁸`, the exact cleared form of
  `w_0(8) - w_0(9) = 1 / (q [9]_q [10]_q)`.

## Base ring (§7c)

Generic `[CommRing R]` throughout; zero `Matrix`, zero `Field`, zero `ℝ`, zero `sorry`.

-- Ref: `docs/audits/2027-01-02-fsc-phase4-bridge-synthesis.md` §3.1; `docs/audits/2027-01-02-fsc-phase5-synthesis.md` §5
-/

namespace QOU.StandardModel.FscOddDiracChainFactorization

open Finset

variable {R : Type*} [CommRing R]

/-- Upper-triangular Seifert chain operator `V_n : R^n → R^n`:
`(V_n u)_i = u_i - u_{i+1}` (with `u_n = 0`). -/
def seifertV (n : ℕ) : Module.End R (Fin n → R) where
  toFun u i := u i - if h : i.val + 1 < n then u ⟨i.val + 1, h⟩ else 0
  map_add' u v := by
    funext i; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c u := by
    funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

/-- Lower-triangular transpose Seifert operator `V_nᵀ : R^n → R^n`:
`(V_nᵀ u)_i = u_i - u_{i-1}` (with `u_{-1} = 0`). -/
def seifertVT (n : ℕ) : Module.End R (Fin n → R) where
  toFun u i := u i - if h : 0 < i.val then u ⟨i.val - 1, by omega⟩ else 0
  map_add' u v := by
    funext i; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c u := by
    funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

/-- Bring-chain curve operator `A_n(t) = V_n + t • V_nᵀ ∈ End_R(R^n)`. -/
def chainOp (n : ℕ) (t : R) : Module.End R (Fin n → R) :=
  seifertV n + t • seifertVT n

/-- Odd-Dirac creation map `x_+ : R^n → R^{n+1}` (from `n` curves to `n + 1` strands). -/
def diracPlus (n : ℕ) (t : R) : (Fin n → R) →ₗ[R] (Fin (n + 1) → R) where
  toFun u k :=
    (if hk : k.val < n then u ⟨k.val, hk⟩ else 0) -
      (if h0 : 0 < k.val then t * u ⟨k.val - 1, by omega⟩ else 0)
  map_add' u v := by
    funext k; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c u := by
    funext k; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

/-- Odd-Dirac annihilation map `x_- : R^{n+1} → R^n` (from `n + 1` strands to `n` curves). -/
def diracMinus (n : ℕ) : (Fin (n + 1) → R) →ₗ[R] (Fin n → R) where
  toFun v i := v ⟨i.val, by omega⟩ - v ⟨i.val + 1, by omega⟩
  map_add' u v := by funext i; simp only [Pi.add_apply]; ring
  map_smul' c u := by funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- Transpose of `x_+`: `x_+ᵀ : R^{n+1} → R^n`, `(x_+ᵀ w)_i = w_i - t · w_{i+1}`. -/
def diracPlusT (n : ℕ) (t : R) : (Fin (n + 1) → R) →ₗ[R] (Fin n → R) where
  toFun w i := w ⟨i.val, by omega⟩ - t * w ⟨i.val + 1, by omega⟩
  map_add' u v := by funext i; simp only [Pi.add_apply]; ring
  map_smul' c u := by funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- Strand-sector Laplacian `Δ₁ = x_+ ∘ₗ x_- ∈ End_R(R^{n+1})`. -/
def strandLaplacian (n : ℕ) (t : R) : Module.End R (Fin (n + 1) → R) :=
  diracPlus n t ∘ₗ diracMinus n

/-- **Exact Odd-Dirac Curve Factorization (all `n : ℕ`, any `[CommRing R]`):**
`Δ₀ = x_- ∘ₗ x_+ = A_n(t) = V_n + t • V_nᵀ`. -/
theorem odd_dirac_curve_factorization (n : ℕ) (t : R) :
    diracMinus n ∘ₗ diracPlus n t = chainOp n t := by
  ext u i
  simp only [LinearMap.comp_apply, chainOp, LinearMap.add_apply, LinearMap.smul_apply,
    Pi.add_apply, Pi.smul_apply, smul_eq_mul, diracMinus, diracPlus, seifertV, seifertVT,
    LinearMap.coe_mk, AddHom.coe_mk]
  have hi : i.val < n := i.isLt
  have hi1 : 0 < i.val + 1 := Nat.succ_pos i.val
  simp only [hi, hi1, ↓reduceDIte, Nat.add_sub_cancel]
  have heq : (⟨i.val, hi⟩ : Fin n) = i := Fin.ext rfl
  rw [heq]
  split_ifs <;> ring

/-- Right chiral zero mode on the `n + 1` strands: `ψ_R = (1, 1, …, 1)`. -/
def psiR (n : ℕ) : Fin (n + 1) → R :=
  fun _ => 1

/-- Left chiral zero mode on the `n + 1` strands: `ψ_L(k) = t^{n - k}`. -/
def psiL (n : ℕ) (t : R) : Fin (n + 1) → R :=
  fun k => t ^ (n - k.val)

/-- `ψ_R ∈ ker(x_-)` for every `n : ℕ`. -/
theorem diracMinus_psiR (n : ℕ) :
    diracMinus n (psiR n : Fin (n + 1) → R) = 0 := by
  funext i
  simp [diracMinus, psiR]

/-- `ψ_R ∈ ker(Δ₁)` for every `n : ℕ`. -/
theorem strandLaplacian_psiR (n : ℕ) (t : R) :
    strandLaplacian n t (psiR n) = 0 := by
  simp [strandLaplacian, diracMinus_psiR]

/-- `ψ_L ∈ ker(x_+ᵀ)` for every `n : ℕ`. -/
theorem diracPlusT_psiL (n : ℕ) (t : R) :
    diracPlusT n t (psiL n t) = 0 := by
  funext i
  simp only [diracPlusT, LinearMap.coe_mk, AddHom.coe_mk, psiL, Pi.zero_apply]
  have hexp : n - i.val = (n - (i.val + 1)) + 1 := by omega
  rw [hexp, pow_succ']
  ring

/-- `diracPlusT` is the exact bilinear adjoint of `diracPlus`: `⟨w, x_+ u⟩ = ⟨x_+ᵀ w, u⟩`. -/
theorem diracPlusT_adjoint (n : ℕ) (t : R) (w : Fin (n + 1) → R) (u : Fin n → R) :
    (∑ k : Fin (n + 1), w k * diracPlus n t u k) =
      ∑ i : Fin n, diracPlusT n t w i * u i := by
  simp only [diracPlus, diracPlusT, LinearMap.coe_mk, AddHom.coe_mk, mul_sub, sub_mul,
    Finset.sum_sub_distrib]
  congr 1
  · rw [Fin.sum_univ_castSucc]
    have hlast : w (Fin.last n) * (if hk : (Fin.last n).val < n then u ⟨(Fin.last n).val, hk⟩ else 0) = 0 := by
      simp
    rw [hlast, add_zero]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp [i.isLt]
    rfl
  · rw [Fin.sum_univ_succ]
    have hzero : w 0 * (if h0 : 0 < (0 : Fin (n + 1)).val then t * u ⟨(0 : Fin (n + 1)).val - 1, by omega⟩ else 0) = 0 := by
      simp
    rw [hzero, zero_add]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [Fin.val_succ, Nat.succ_pos, Nat.add_sub_cancel, ↓reduceDIte, Fin.eta]
    change w ⟨i.val + 1, _⟩ * (t * u i) = t * w ⟨i.val + 1, _⟩ * u i
    ring

/-- Chain determinant `D_n(t) = ∑_{k=0}^n t^k`. -/
def chainDet (n : ℕ) (t : R) : R :=
  ∑ k ∈ range (n + 1), t ^ k

/-- Balanced quantum integer `[n]_q = ∑_{k=0}^{n-1} q^{n-1-k} qi^k` over `[CommRing R]`. -/
def qIntBal (q qi : R) (n : ℕ) : R :=
  ∑ k ∈ range n, q ^ (n - 1 - k) * qi ^ k

private theorem sum_range_reflect_eq (f : ℕ → R) (m : ℕ) :
    (∑ k ∈ range m, f (m - 1 - k)) = ∑ k ∈ range m, f k := by
  refine Finset.sum_nbij (fun k => m - 1 - k) ?_ ?_ ?_ ?_
  · intro k hk; simp only [Finset.mem_range] at hk ⊢; omega
  · intro a ha b hb hab
    simp only [Finset.mem_coe, Finset.mem_range] at ha hb
    dsimp only at hab
    omega
  · intro k hk
    simp only [Finset.mem_coe, Finset.mem_range] at hk
    exact ⟨m - 1 - k, Finset.mem_coe.mpr (Finset.mem_range.mpr (by omega)), by dsimp only; omega⟩
  · intro _ _; rfl

/-- **Chiral zero-mode pairing equals the chain determinant:**
`⟨ψ_L | ψ_R⟩ = ∑_{k=0}^n t^{n-k} = D_n(t)` for every `n : ℕ`. -/
theorem pairing_psiL_psiR (n : ℕ) (t : R) :
    (∑ k : Fin (n + 1), psiL n t k * psiR n k) = chainDet n t := by
  simp only [psiL, psiR, mul_one, chainDet]
  rw [Fin.sum_univ_eq_sum_range (fun k => t ^ (n - k)) (n + 1)]
  simpa using sum_range_reflect_eq (fun k => t ^ k) (n + 1)

/-- `D_n(q²) = qⁿ · [n + 1]_q` over any `[CommRing R]` with `q * qi = 1`. -/
theorem chainDet_eq_qPow_mul_qIntBal (n : ℕ) (q qi : R) (hqi : q * qi = 1) :
    chainDet n (q ^ 2) = q ^ n * qIntBal q qi (n + 1) := by
  unfold chainDet qIntBal
  rw [Finset.mul_sum, ← sum_range_reflect_eq (fun k => (q ^ 2) ^ k) (n + 1)]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hkn : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  have h1 : n + 1 - 1 - k = n - k := by omega
  rw [h1]
  calc (q ^ 2) ^ (n - k) = q ^ (2 * (n - k)) := (pow_mul q 2 (n - k)).symm
    _ = q ^ (2 * (n - k)) * (q * qi) ^ k := by rw [hqi, one_pow, mul_one]
    _ = q ^ n * (q ^ (n - k) * qi ^ k) := by
        rw [mul_pow, ← mul_assoc, ← pow_add, ← mul_assoc, ← pow_add]
        congr 2; omega

/-- **Cleared boundary zero-mode shift (all `n : ℕ`):**
`tⁿ · D_{n+1}(t) - t^{n+1} · D_n(t) = tⁿ` (i.e. `D_n D_{n+1} (w_0(n) - w_0(n+1)) = tⁿ`). -/
theorem cleared_boundary_shift (n : ℕ) (t : R) :
    t ^ n * chainDet (n + 1) t - t ^ (n + 1) * chainDet n t = t ^ n := by
  have hstep : chainDet (n + 1) t - t * chainDet n t = 1 := by
    unfold chainDet
    rw [Finset.sum_range_succ', Finset.mul_sum]
    simp only [pow_zero, pow_succ', add_sub_cancel_left]
  calc t ^ n * chainDet (n + 1) t - t ^ (n + 1) * chainDet n t
      = t ^ n * (chainDet (n + 1) t - t * chainDet n t) := by ring
    _ = t ^ n := by rw [hstep, mul_one]

/-- **Bring 8→9 cleared shift identity (`n = 8, t = q²`):**
`D_8(q²) · D_9(q²) = (q · [9]_q · [10]_q) · (q²)⁸`, so the boundary shift
`w_0(8) - w_0(9) = t⁸ / (D_8 D_9)` equals `1 / (q · [9]_q · [10]_q)` identically. -/
theorem bring_eight_nine_cleared_denominator (q qi : R) (hqi : q * qi = 1) :
    chainDet 8 (q ^ 2) * chainDet 9 (q ^ 2) =
      (q * qIntBal q qi 9 * qIntBal q qi 10) * (q ^ 2) ^ 8 := by
  rw [chainDet_eq_qPow_mul_qIntBal 8 q qi hqi, chainDet_eq_qPow_mul_qIntBal 9 q qi hqi]
  ring

end QOU.StandardModel.FscOddDiracChainFactorization
