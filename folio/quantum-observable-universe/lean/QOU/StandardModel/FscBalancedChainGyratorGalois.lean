import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.GroupTheory.Perm.Sign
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

## Main results (pure `[CommRing R]`, Stage `T2`, zero `Matrix`, zero `Field`)

* `two_smul_balChainOp_eq_sym_add_gyrator`: exact cleared split `2 • A_n^{bal} u = S_n^{(2)} u + G_n^{(2)} u`.
* `symPart2_symmetric` & `gyratorPart2_skew`: `S_n^{(2)}` is symmetric and `G_n^{(2)}` is
  skew-symmetric for the standard bilinear pairing `⟪u, v⟫ = ∑_i u_i v_i`.
* `balChainOp_bar_hermitian`, `symPart2_bar_even`, `gyratorPart2_bar_odd`: Galois conjugation
  `σ : q ↔ qi` sends `A_n^{bal}` to its transpose, fixes `S_n^{(2)}` (vacuum ring `K`), and
  negates `G_n^{(2)}` (`h · K`).
* `gyratorPart2_at_one`: `G_n^{(2)}|_{q = qi = 1} = 0` identically (proving the classical limit
  `1/90` is purely longitudinal `S_n`, not Hall/gyrator).
* `gyratorPart2_odd_ker`: explicit unimodular kernel vector `oddKerVec k` annihilated by
  `G_{2k+1}^{(2)}` for every `k : ℕ`.
* `leibnizDet_skew_odd` & `det_gyratorEntry2_nine`: the Leibniz determinant
  `∑_{σ ∈ S_n} sgn(σ) ∏_i A(σ i, i)` of ANY alternating odd-order operator — and in particular
  **`leibnizDet (gyratorEntry2 9 q qi) = 0`** — vanishes identically over **EVERY `[CommRing R]`**
  (even in characteristic `2`!), proved purely via permutation-inversion pairing + fixed-point
  existence for involutions on an odd finite set, with zero `Matrix` and zero `LinearMap`.

## Base ring (§7c)

Generic `[CommRing R]` throughout, Stage `T2`; zero `Matrix`, zero `Field`, zero `ℝ`, zero `sorry`.

-- Ref: `docs/audits/2027-01-02-fsc-phase4-bridge-synthesis.md` §5; `docs/audits/2027-01-02-fsc-phase5-synthesis.md` §5
-/

namespace QOU.StandardModel.FscBalancedChainGyratorGalois

open Finset

variable {R : Type*} [CommRing R]

/-- Upper-triangular Seifert chain operator `V_n : R^n → R^n`. -/
def seifertV (n : ℕ) (u : Fin n → R) (i : Fin n) : R :=
  u i - if h : i.val + 1 < n then u ⟨i.val + 1, h⟩ else 0

/-- Lower-triangular transpose Seifert operator `V_nᵀ : R^n → R^n`. -/
def seifertVT (n : ℕ) (u : Fin n → R) (i : Fin n) : R :=
  u i - if h : 0 < i.val then u ⟨i.val - 1, by omega⟩ else 0

/-- Balanced Bring-chain operator `A_n^{bal}(q, qi) u = qi • V_n u + q • V_nᵀ u`. -/
def balChainOp (n : ℕ) (q qi : R) (u : Fin n → R) : Fin n → R :=
  qi • seifertV n u + q • seifertVT n u

/-- Twice the symmetric part: `2 S_n u = (q + qi) • (V_n u + V_nᵀ u)` (lies in vacuum ring `K`). -/
def symPart2 (n : ℕ) (q qi : R) (u : Fin n → R) : Fin n → R :=
  (q + qi) • (seifertV n u + seifertVT n u)

/-- Twice the antisymmetric gyrator part: `2 G_n u = (q - qi) • (V_nᵀ u - V_n u)` (lies in `h · K`). -/
def gyratorPart2 (n : ℕ) (q qi : R) (u : Fin n → R) : Fin n → R :=
  (q - qi) • (seifertVT n u - seifertV n u)

/-- Standard bilinear pairing `⟪u, v⟫ = ∑_i u_i v_i` on `R^n`. -/
def pair (n : ℕ) (u v : Fin n → R) : R :=
  ∑ i : Fin n, u i * v i

/-- **Exact cleared Galois split:** `2 • A_n^{bal} u = δ(V_n + V_nᵀ) u + h(V_nᵀ - V_n) u`. -/
theorem two_smul_balChainOp_eq_sym_add_gyrator (n : ℕ) (q qi : R) (u : Fin n → R) :
    (2 : R) • balChainOp n q qi u = symPart2 n q qi u + gyratorPart2 n q qi u := by
  funext i
  simp only [balChainOp, symPart2, gyratorPart2, Pi.smul_apply, Pi.add_apply, Pi.sub_apply,
    smul_eq_mul]
  ring

/-- `V_nᵀ` is the exact transpose of `V_n` under `pair n`. -/
theorem pair_seifertV_eq_pair_seifertVT (n : ℕ) (u v : Fin n → R) :
    pair n u (seifertV n v) = pair n (seifertVT n u) v := by
  unfold pair
  simp only [seifertV, seifertVT, mul_sub, sub_mul, Finset.sum_sub_distrib]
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
  simp only [symPart2, hsmulL, hsmulR, haddL, haddR, h1, h2]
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
  simp only [gyratorPart2, hsmulL, hsmulR, hsubL, hsubR, h1, h2]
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
  simp only [balChainOp, haddL, haddR, hsmulL, hsmulR, h1, h2]
  ring

/-- `S_n^{(2)}` is bar-even (fixed under `q ↔ qi`, lives in the vacuum ring `K`). -/
theorem symPart2_bar_even (n : ℕ) (q qi : R) (u : Fin n → R) :
    symPart2 n qi q u = symPart2 n q qi u := by
  simp only [symPart2, add_comm]

/-- `G_n^{(2)}` is bar-odd (negated under `q ↔ qi`, lives in `h · K`). -/
theorem gyratorPart2_bar_odd (n : ℕ) (q qi : R) (u : Fin n → R) :
    gyratorPart2 n qi q u = -gyratorPart2 n q qi u := by
  funext i
  simp only [gyratorPart2, Pi.smul_apply, Pi.neg_apply, smul_eq_mul]
  ring

/-- **Classical vanishing:** at `q = qi = 1`, the gyrator part vanishes identically (`G_n = 0`). -/
theorem gyratorPart2_at_one (n : ℕ) (u : Fin n → R) :
    gyratorPart2 n (1 : R) 1 u = 0 := by
  funext i
  simp [gyratorPart2]

/-- At `q = qi = 1`, `A_n^{bal}` is the purely symmetric resistance ladder `V_n + V_nᵀ`. -/
theorem balChainOp_at_one (n : ℕ) (u : Fin n → R) :
    balChainOp n (1 : R) 1 u = seifertV n u + seifertVT n u := by
  simp [balChainOp]

/-! ### Singular odd-order gyrator (`ker G_{2k+1} ≠ 0` and `det G_{2k+1} = 0`, in particular `det G_9 = 0`) -/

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
  simp only [gyratorPart2, Pi.smul_apply, Pi.sub_apply, Pi.zero_apply, smul_eq_mul,
    seifertVT, seifertV, oddKerVec]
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

/-- Pure Stage-`T2` Leibniz determinant `∑_{σ ∈ S_n} sgn(σ) ∏_i A(σ i, i)` of an entry table
`A : Fin n → Fin n → R` (zero `Matrix`, zero `LinearMap`). -/
def leibnizDet {n : ℕ} (A : Fin n → Fin n → R) : R :=
  ∑ σ : Equiv.Perm (Fin n), ((Equiv.Perm.sign σ : ℤ) : R) * ∏ i : Fin n, A (σ i) i

/-- Entry table of `gyratorPart2 n q qi`:
`(2 G_n)_{i, j} = (q - qi)` if `j = i + 1`, `-(q - qi)` if `i = j + 1`, else `0`. -/
def gyratorEntry2 (n : ℕ) (q qi : R) (i j : Fin n) : R :=
  if j.val = i.val + 1 then q - qi
  else if i.val = j.val + 1 then -(q - qi)
  else 0

/-- `gyratorEntry2` represents `gyratorPart2` identically:
`gyratorPart2 n q qi u i = ∑ j, gyratorEntry2 n q qi i j * u j`. -/
theorem gyratorPart2_eq_sum_entry (n : ℕ) (q qi : R) (u : Fin n → R) (i : Fin n) :
    gyratorPart2 n q qi u i = ∑ j : Fin n, gyratorEntry2 n q qi i j * u j := by
  have h1 : (∑ j : Fin n, (if j.val = i.val + 1 then (q - qi) * u j else 0)) =
      if h : i.val + 1 < n then (q - qi) * u ⟨i.val + 1, h⟩ else 0 := by
    by_cases h : i.val + 1 < n
    · simp only [h, ↓reduceDIte]
      rw [Finset.sum_eq_single ⟨i.val + 1, h⟩]
      · simp
      · intro j _ hj
        have hne : j.val ≠ i.val + 1 := fun hv => hj (Fin.ext hv)
        simp [hne]
      · intro hm; exact absurd (Finset.mem_univ _) hm
    · simp only [h, ↓reduceDIte]
      refine Finset.sum_eq_zero fun j _ => ?_
      have hne : j.val ≠ i.val + 1 := by omega
      simp [hne]
  have h2 : (∑ j : Fin n, (if i.val = j.val + 1 then (q - qi) * u j else 0)) =
      if h : 0 < i.val then (q - qi) * u ⟨i.val - 1, by omega⟩ else 0 := by
    by_cases h : 0 < i.val
    · simp only [h, ↓reduceDIte]
      rw [Finset.sum_eq_single ⟨i.val - 1, by omega⟩]
      · rw [ite_eq_left (by omega : i.val = i.val - 1 + 1)]
      · intro j _ hj
        have hne : i.val ≠ j.val + 1 := fun hv => hj (Fin.ext (show j.val = i.val - 1 by omega))
        simp [hne]
      · intro hm; exact absurd (Finset.mem_univ _) hm
    · simp only [h, ↓reduceDIte]
      refine Finset.sum_eq_zero fun j _ => ?_
      have hne : i.val ≠ j.val + 1 := by omega
      simp [hne]
  have hsplit : (∑ j : Fin n, gyratorEntry2 n q qi i j * u j) =
      (∑ j : Fin n, if j.val = i.val + 1 then (q - qi) * u j else 0) -
        (∑ j : Fin n, if i.val = j.val + 1 then (q - qi) * u j else 0) := by
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    unfold gyratorEntry2
    by_cases ha : j.val = i.val + 1
    · have hb : i.val ≠ j.val + 1 := by omega
      rw [ite_eq_left ha, ite_eq_left ha, ite_eq_right hb]
      ring
    · by_cases hb : i.val = j.val + 1
      · rw [ite_eq_right ha, ite_eq_left hb, ite_eq_right ha, ite_eq_left hb]
        ring
      · rw [ite_eq_right ha, ite_eq_right hb, ite_eq_right ha, ite_eq_right hb]
        ring
  rw [hsplit, h1, h2]
  simp only [gyratorPart2, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, seifertVT, seifertV]
  split_ifs <;> ring

/-- Every involution `σ = σ⁻¹` on an odd finite set `Fin (2 * k + 1)` has a fixed point. -/
private theorem exists_fixed_of_involution_odd {k : ℕ} (σ : Equiv.Perm (Fin (2 * k + 1)))
    (hinv : σ⁻¹ = σ) : ∃ i : Fin (2 * k + 1), σ i = i := by
  by_contra hno
  push Not at hno
  -- Partition `Fin (2 * k + 1)` into `S_< = {i | i < σ i}` and `S_> = {i | σ i < i}`.
  -- Since `σ` is an involution without fixed points, `σ` bijects `S_<` onto `S_>`, so
  -- `2 * k + 1 = |S_<| + |S_>| = 2 * |S_<|`, impossible!
  have hσ2 : ∀ i, σ (σ i) = i := fun i => by
    calc σ (σ i) = σ (σ⁻¹ i) := by rw [hinv]
      _ = i := σ.apply_symm_apply i
  let Slt := Finset.univ.filter (fun i : Fin (2 * k + 1) => i < σ i)
  let Sgt := Finset.univ.filter (fun i : Fin (2 * k + 1) => σ i < i)
  have hdisj : Disjoint Slt Sgt := by
    rw [Finset.disjoint_filter]
    intro i _ h1 h2; exact lt_asymm h1 h2
  have hunion : Slt ∪ Sgt = Finset.univ := by
    ext i
    simp only [Slt, Sgt, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
    exact lt_or_gt_of_ne (Ne.symm (hno i))
  have hcard_eq : Slt.card = Sgt.card := by
    refine Finset.card_bij (fun i _ => σ i) ?_ ?_ ?_
    · intro i hi
      simp only [Slt, Sgt, Finset.mem_filter, Finset.mem_univ, true_and] at hi ⊢
      rwa [hσ2 i]
    · intro a _ b _ hab
      exact σ.injective hab
    · intro j hj
      simp only [Sgt, Finset.mem_filter, Finset.mem_univ, true_and] at hj
      exact ⟨σ j, by simp only [Slt, Finset.mem_filter, Finset.mem_univ, true_and, hσ2 j]; exact hj,
        hσ2 j⟩
  have htot : (Finset.univ : Finset (Fin (2 * k + 1))).card = Slt.card + Sgt.card := by
    rw [← hunion, Finset.card_union_of_disjoint hdisj]
  rw [Finset.card_univ, Fintype.card_fin, hcard_eq] at htot
  omega

/-- Constructive radix-`B` encoding of a tuple `Fin n → ℕ`, avoiding `classical`. -/
private def finTupleCode : ∀ {n : ℕ} (_B : ℕ), (Fin n → ℕ) → ℕ
  | 0, _, _ => 0
  | n + 1, B, f => f 0 + B * finTupleCode B (fun i : Fin n => f i.succ)

private theorem finTupleCode_injective {n B : ℕ} (hB : 0 < B)
    {f g : Fin n → ℕ} (hf : ∀ i, f i < B) (hg : ∀ i, g i < B)
    (heq : finTupleCode B f = finTupleCode B g) : f = g := by
  induction n with
  | zero => funext i; exact Fin.elim0 i
  | succ n ih =>
    simp only [finTupleCode] at heq
    have h0 : f 0 = g 0 := by
      have hm := congrArg (· % B) heq
      rw [Nat.add_mul_mod_self_left, Nat.add_mul_mod_self_left,
          Nat.mod_eq_of_lt (hf 0), Nat.mod_eq_of_lt (hg 0)] at hm
      exact hm
    have htail : finTupleCode B (fun i : Fin n => f i.succ) =
        finTupleCode B (fun i : Fin n => g i.succ) := by
      have hd := congrArg (· / B) heq
      rw [Nat.add_mul_div_left _ _ hB, Nat.add_mul_div_left _ _ hB,
          Nat.div_eq_of_lt (hf 0), Nat.div_eq_of_lt (hg 0), zero_add, zero_add] at hd
      exact hd
    have hsucc := ih (fun i => hf i.succ) (fun i => hg i.succ) htail
    funext i
    exact Fin.cases h0 (fun j => congrFun hsucc j) i

/-- **Alternating odd-order determinant vanishes over EVERY `[CommRing R]`** (even characteristic `2`!,
zero `Matrix`, zero `LinearMap`, zero `classical`): for every `k : ℕ` and every
`A : Fin (2*k+1) → Fin (2*k+1) → R` with `A i i = 0` and `A j i = -A i j`, `leibnizDet A = 0`. -/
theorem leibnizDet_skew_odd {k : ℕ} (A : Fin (2 * k + 1) → Fin (2 * k + 1) → R)
    (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A j i = -A i j) :
    leibnizDet A = 0 := by
  let term : Equiv.Perm (Fin (2 * k + 1)) → R :=
    fun σ => ((Equiv.Perm.sign σ : ℤ) : R) * ∏ i : Fin (2 * k + 1), A (σ i) i
  have hinv_neg : ∀ σ : Equiv.Perm (Fin (2 * k + 1)), term σ⁻¹ = -term σ := by
    intro σ
    have hsign : ((Equiv.Perm.sign σ⁻¹ : ℤ) : R) = ((Equiv.Perm.sign σ : ℤ) : R) := by
      rw [map_inv]
      rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h | h <;> simp [h]
    have hprod : (∏ i : Fin (2 * k + 1), A (σ⁻¹ i) i) = -(∏ i : Fin (2 * k + 1), A (σ i) i) := by
      have hreindex : (∏ i : Fin (2 * k + 1), A (σ⁻¹ i) i) =
          ∏ j : Fin (2 * k + 1), A j (σ j) := by
        refine Fintype.prod_equiv σ⁻¹ _ _ fun i => ?_
        simp
      rw [hreindex]
      have hneg : (∏ j : Fin (2 * k + 1), A j (σ j)) =
          ∏ j : Fin (2 * k + 1), (-A (σ j) j) :=
        Finset.prod_congr rfl fun j _ => hskew (σ j) j
      rw [hneg, Finset.prod_neg, Finset.card_univ, Fintype.card_fin]
      simp [pow_succ, pow_mul]
    simp only [term]
    rw [hsign, hprod]
    ring
  have hfixed_zero : ∀ σ : Equiv.Perm (Fin (2 * k + 1)), σ⁻¹ = σ → term σ = 0 := by
    intro σ hinv
    obtain ⟨i, hi⟩ := exists_fixed_of_involution_odd σ hinv
    simp only [term]
    rw [Finset.prod_eq_zero (Finset.mem_univ i) (by rw [hi, hdiag]), mul_zero]
  -- Constructive total order key on `Perm (Fin (2 * k + 1))` via radix-`(2*k+1)` encoding.
  let code : Equiv.Perm (Fin (2 * k + 1)) → ℕ :=
    fun σ => finTupleCode (2 * k + 1) (fun i => (σ i).val)
  have hcode_inj : Function.Injective code := by
    intro σ τ h
    have hfun := finTupleCode_injective (Nat.succ_pos (2 * k))
      (fun i => (σ i).isLt) (fun i => (τ i).isLt) h
    exact Equiv.ext fun i => Fin.ext (congrFun hfun i)
  let S0 := Finset.univ.filter (fun σ : Equiv.Perm (Fin (2 * k + 1)) => σ⁻¹ = σ)
  let Slt := Finset.univ.filter (fun σ : Equiv.Perm (Fin (2 * k + 1)) => code σ < code σ⁻¹)
  let Sgt := Finset.univ.filter (fun σ : Equiv.Perm (Fin (2 * k + 1)) => code σ⁻¹ < code σ)
  have hd01 : Disjoint S0 Slt := by
    rw [Finset.disjoint_filter]; intro σ _ h0 h1; rw [h0] at h1; exact lt_irrefl _ h1
  have hd02 : Disjoint S0 Sgt := by
    rw [Finset.disjoint_filter]; intro σ _ h0 h2; rw [h0] at h2; exact lt_irrefl _ h2
  have hd12 : Disjoint Slt Sgt := by
    rw [Finset.disjoint_filter]; intro σ _ h1 h2; exact lt_asymm h1 h2
  have hunion : S0 ∪ (Slt ∪ Sgt) = Finset.univ := by
    ext σ
    simp only [S0, Slt, Sgt, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
    rcases lt_trichotomy (code σ) (code σ⁻¹) with h | h | h
    · exact Or.inr (Or.inl h)
    · exact Or.inl (hcode_inj h.symm)
    · exact Or.inr (Or.inr h)
  have hsum_gt : (∑ σ ∈ Sgt, term σ) = -(∑ σ ∈ Slt, term σ) := by
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_nbij (fun σ => σ⁻¹) ?_ ?_ ?_ ?_
    · intro σ hσ
      simp only [Slt, Sgt, Finset.mem_filter, Finset.mem_univ, true_and] at hσ ⊢
      simpa using hσ
    · intro a _ b _ hab
      dsimp only at hab
      exact inv_injective hab
    · intro τ hτ
      simp only [Slt, Finset.mem_coe, Finset.mem_filter, Finset.mem_univ, true_and] at hτ
      exact ⟨τ⁻¹, Finset.mem_coe.mpr (by simp [Sgt, hτ]), inv_inv τ⟩
    · intro σ _
      simpa [inv_inv] using hinv_neg σ⁻¹
  show ∑ σ : Equiv.Perm (Fin (2 * k + 1)), term σ = 0
  rw [← hunion, Finset.sum_union (Finset.disjoint_union_right.mpr ⟨hd01, hd02⟩),
    Finset.sum_union hd12, hsum_gt, add_neg_cancel, add_zero]
  exact Finset.sum_eq_zero fun σ hσ => hfixed_zero σ (Finset.mem_filter.mp hσ).2

/-- **Singular Odd-Order Gyrator Determinant Theorem (all `k : ℕ`, EVERY `[CommRing R]`):**
`leibnizDet (gyratorEntry2 (2 * k + 1) q qi) = 0` identically. -/
theorem det_gyratorEntry2_odd (k : ℕ) (q qi : R) :
    leibnizDet (gyratorEntry2 (2 * k + 1) q qi) = 0 := by
  refine leibnizDet_skew_odd (gyratorEntry2 (2 * k + 1) q qi) ?_ ?_
  · intro i
    unfold gyratorEntry2
    rw [ite_eq_right (by omega), ite_eq_right (by omega)]
  · intro i j
    unfold gyratorEntry2
    by_cases h1 : i.val = j.val + 1
    · have h2 : j.val ≠ i.val + 1 := by omega
      rw [ite_eq_left h1, ite_eq_right h2, ite_eq_left h1]
      ring
    · by_cases h2 : j.val = i.val + 1
      · rw [ite_eq_right h1, ite_eq_left h2, ite_eq_left h2]
      · rw [ite_eq_right h1, ite_eq_right h2, ite_eq_right h2, ite_eq_right h1]
        ring

/-- **Bring 9-curve gyrator determinant vanishes identically over EVERY `[CommRing R]`:**
`det(2 G_9) = 0`. -/
theorem det_gyratorEntry2_nine (q qi : R) :
    leibnizDet (gyratorEntry2 9 q qi) = 0 :=
  det_gyratorEntry2_odd 4 q qi

end QOU.StandardModel.FscBalancedChainGyratorGalois
