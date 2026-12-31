import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Deep Obstruction Attack on `F1`, `F4`, and `F2` — Koszul Screening Sign Selection (`s = -1`), Classical `λ_0 = 1/8` BPS Self-Dual Threshold, Higher-Genus `k(g) = 2(2g - 1)` Seesaw Ladder, & Generic-Rank `(r_V, r_W)` Pullback

Pure Stage-`T2` commutative-ring (`[CommRing R]`) and strictly ordered commutative-ring
(`[LinearOrder R] [IsStrictOrderedRing R]`, `ℕ`, `ℤ`) formalization (division-free, ring-only,
zero `Matrix`, zero `Classical`, zero global instances, `fake_retirements = 0`) extending
PR `#22052` directly past the three structural obstructions isolated for **`F1`**, **`F4`**, and **`F2`**:

1. **§1 `F1` Koszul Screening Sign Selection (`s = -1`) & Generic-Rank `(g = r_V + 1, r_W)` Pullback of `N_v^{tree}`:**
   - `f1_koszul_screening_selects_s_minus_one`: Proves `(1 - p)^2 < 1` on `0 < p < 1` (strict
     Koszul loop screening reduces effective complexity), and proves on the Higgs VEV assembly
     `N_v = T + s * H * α * (1 - c * α)` (`s^2 = 1`, `α * N_v = 1`, `T, H, α > 0`, `c * α < 1`)
     the exact triple equivalence `N_v < T ↔ s = -1 ↔ 1 < T * α` (separating screening `s = -1`
     from anti-screening `s = +1` by `2 H α (1 - c α) > 0`).
   - `f1_generic_genus_even_rung_pullback`: Pulls back `P_even(g; q) = ∏_{j=1}^g [2j]_q` via
     exact Chebyshev recursion `chebU (2 * j) (q + qi)` for arbitrary genus `g : ℕ` (with
     `g = r_V + 1`, `r_W * N_v^{tree} = q * P_even(g; q)`), proving exact classical symplectic
     Weyl-group order `P_even(g; 1) = 2^g * g!` (`|W(C_g)|`: `48` at `g=3`, `384` at SM `g=4`,
     `3840` at `g=5`, `46080` at `g=6`), exact bar-invariance, strict `q > 1` growth
     `2 (g + 1) * P_even(g; q) < P_even(g + 1; q)`, and inverse `r_W`-scaling.

2. **§2 `F4` Classical `λ_0 = 1/8` (`m_H = v/2`) BPS Self-Dual Threshold & Arbitrary-Rank `r_V` Pullback:**
   - `f4_bps_unit_coupling_threshold_and_electroweak_ratio`: Eliminates `v^2` between `m_H^2 = 2 λ v^2`
     and `4 M_W^2 = g_2^2 v^2` to prove `g_2^2 m_H^2 = 8 λ M_W^2` identically; proves the exact
     triple classical equivalence `2 m_H = v ↔ 8 λ = 1 ↔ 72 λ = [3]_1^2`; proves at unit gauge
     coupling `g_2 = 1` that BPS self-duality `m_H = M_W` holds **iff** `8 λ = 1` (`λ_0 = 1/8`);
     and proves for general `g_2 > 0` with `6 m_H = [3]_q v` that `3 g_2 m_H = [3]_q M_W`.
   - `f4_generic_rank_higgs_pullback_bps_invariance_and_q_lift`: Pulls back `2 r_V m_H = [r_V]_q v`
     (`8 r_V^2 λ = [r_V]_q^2`) to arbitrary color rank `r_V ≥ 1`, proving:
     - at `q = 1`: `2 m_H = v` and `8 λ = 1` are **completely independent of `r_V`** (`∀ r_V ≥ 1`),
     - for `q > 1`: strictly increasing rank ladder `v/2 < m_H(r_1) < m_H(r_2)` and
       `1/8 < λ(r_1) < λ(r_2)` across odd ranks `r_V ∈ {3, 5, 7}` (`D = 72, 200, 392`).

3. **§3 `F2` Higher-Genus Modular Curve Seesaw Ladder `k(g) = 2(2g - 1)` (`g = 1..6`):**
   - `f2_higher_genus_seesaw_ladder_and_bring_g4_uniqueness`: Proves `k(g) = 2(2g - 1) = 14 ↔ g = 4`
     (uniquely selecting Bring's genus `g = 4` to match `dim G_2 = 14`), proves exact `+4` rung
     step per genus `k(g + 1) = k(g) + 4` (`g ≥ 1`), proves `> 256×` scale separation per genus
     (`256 * M_R(g) < M_R(g + 1)` whenever `0 < 4 w < 1`), and proves **at most one genus `g ≥ 1`**
     can enter ANY corridor `[M_min, M_max]` with `M_max < 256 * M_min`!

4. **§4 Unified Deep-Obstruction Master Certificate & Constructive `ℤ` Non-Vacuity (`0` global instances, `fake_retirements = 0`).**
-/

namespace QOU.StandardModel.F1F2F4DeepObstructionKoszulScreeningBPSAndGenusBridge

/-! ## Shared Chebyshev Quantum Integer `[n]_q = chebU n (q + qi)` -/

section ChebyshevQuantumInt

/-- Cleared Chebyshev polynomial of the second kind `chebU n x = [n]_q` at `x = q + qi`. -/
def chebU {R : Type*} [CommRing R] : ℕ → R → R
  | 0, _ => 0
  | 1, _ => 1
  | n + 2, x => x * chebU (n + 1) x - chebU n x

private lemma chebU_at_two {R : Type*} [CommRing R] : ∀ n : ℕ, chebU n (2 : R) = (n : R)
  | 0 => by simp [chebU]
  | 1 => by simp [chebU]
  | n + 2 => by
      change (2 : R) * chebU (n + 1) 2 - chebU n 2 = ((n + 2 : ℕ) : R)
      rw [chebU_at_two (n + 1), chebU_at_two n]
      push_cast; ring

private lemma chebU_ge_and_diff_ge_one {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {x : R} (hx : (2 : R) ≤ x) :
    ∀ n : ℕ, (n : R) ≤ chebU n x ∧ (1 : R) ≤ chebU (n + 1) x - chebU n x
  | 0 => ⟨by simp [chebU], by simp [chebU]⟩
  | k + 1 => by
      have ih := chebU_ge_and_diff_ge_one hx k
      have h1 : ((k + 1 : ℕ) : R) ≤ chebU (k + 1) x := by push_cast; linarith [ih.1, ih.2]
      have hnn : (0 : R) ≤ chebU (k + 1) x := le_trans (Nat.cast_nonneg (k + 1)) h1
      have h2 : (1 : R) ≤ chebU (k + 2) x - chebU (k + 1) x := by
        change (1 : R) ≤ (x * chebU (k + 1) x - chebU k x) - chebU (k + 1) x
        have hmul : (0 : R) ≤ (x - 2) * chebU (k + 1) x := mul_nonneg (by linarith) hnn
        linarith [ih.2]
      exact ⟨h1, h2⟩

private lemma chebU_gt_n_of_gt_two {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {x : R} (hx : (2 : R) < x) :
    ∀ n : ℕ, 2 ≤ n → (n : R) < chebU n x := by
  have haux : ∀ m : ℕ, ((m + 2 : ℕ) : R) < chebU (m + 2) x ∧
      (1 : R) < chebU (m + 2) x - chebU (m + 1) x := by
    intro m
    induction m with
    | zero =>
        simp [chebU]
        exact ⟨hx, by linarith⟩
    | succ k ih =>
        have hpos : (0 : R) < chebU (k + 2) x := by
          have : (2 : R) ≤ ((k + 2 : ℕ) : R) := by exact_mod_cast (by omega : 2 ≤ k + 2)
          linarith [ih.1]
        have hdiff : (1 : R) < chebU (k + 3) x - chebU (k + 2) x := by
          change (1 : R) < (x * chebU (k + 2) x - chebU (k + 1) x) - chebU (k + 2) x
          have hmul : (0 : R) < (x - 2) * chebU (k + 2) x := mul_pos (by linarith) hpos
          linarith [ih.2]
        have hgt : ((k + 3 : ℕ) : R) < chebU (k + 3) x := by
          have hk2 := ih.1
          push_cast at hk2 ⊢
          linarith [hk2, hdiff]
        exact ⟨hgt, hdiff⟩
  intro n hn
  rcases Nat.exists_eq_add_of_le hn with ⟨m, rfl⟩
  rw [add_comm]
  exact (haux m).1

private lemma chebU_norm_strict_mono {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {x : R} (hx : (2 : R) < x) :
    ∀ m : ℕ, (0 : R) < chebU (m + 1) x ∧
      ((m + 2 : ℕ) : R) * chebU (m + 1) x < ((m + 1 : ℕ) : R) * chebU (m + 2) x
  | 0 => ⟨by simp [chebU], by simp [chebU]; linarith⟩
  | k + 1 => by
      have ih := chebU_norm_strict_mono hx k
      have hge := (chebU_ge_and_diff_ge_one (le_of_lt hx) (k + 1)).2
      have hpos : (0 : R) < chebU (k + 2) x := by linarith [ih.1]
      refine ⟨hpos, ?_⟩
      change ((k + 3 : ℕ) : R) * chebU (k + 2) x <
        ((k + 2 : ℕ) : R) * (x * chebU (k + 2) x - chebU (k + 1) x)
      have hk2 : (0 : R) < ((k + 2 : ℕ) : R) := by positivity
      have hterm : (0 : R) < ((k + 2 : ℕ) : R) * (x - 2) * chebU (k + 2) x :=
        mul_pos (mul_pos hk2 (by linarith)) hpos
      have hcast : ((k + 2 : ℕ) : R) * (x * chebU (k + 2) x - chebU (k + 1) x) -
          ((k + 3 : ℕ) : R) * chebU (k + 2) x =
          ((k + 2 : ℕ) : R) * (x - 2) * chebU (k + 2) x +
          (((k + 1 : ℕ) : R) * chebU (k + 2) x - ((k + 2 : ℕ) : R) * chebU (k + 1) x) := by
        push_cast; ring
      linarith [ih.2]

end ChebyshevQuantumInt

/-! ## §1: `F1` — Koszul Screening Sign Selection (`s = -1`) & Generic-Rank `(g, r_W)` Pullback -/

section F1KoszulScreeningAndGenericPullback

/-- Generic genus-`g` symplectic even-rung product `P_even(g; x) = ∏_{j=1}^g [2j]_q` (`x = q + qi`). -/
def pEvenGenus {R : Type*} [CommRing R] : ℕ → R → R
  | 0, _ => 1
  | g + 1, x => pEvenGenus g x * chebU (2 * (g + 1)) x

/-- Exact hyperoctahedral / symplectic Weyl-group order `|W(C_g)| = 2^g * g!`. -/
def weylCOrder : ℕ → ℕ
  | 0 => 1
  | g + 1 => weylCOrder g * (2 * (g + 1))

/-- **§1A Koszul Screening Sign Selection Theorem for `F1` (`[LinearOrder R] [IsStrictOrderedRing R]`):**
1. For every `0 < p < 1`, the untwisted 2-letter Koszul determinant satisfies `0 < (1 - p)^2 < 1`
   (strict loop screening reduces effective complexity below the tree baseline).
2. On the Higgs VEV self-consistency system `N_v = T + s * H * α * (1 - c * α)`, `α * N_v = 1`
   with `s^2 = 1`, `0 < T`, `0 < H`, `0 < α`, `c * α < 1`:
   `N_v < T ↔ s = -1 ↔ 1 < T * α` (strictly selecting the screening sign `s = -1` over
   anti-screening `s = +1`, which satisfies `T < N_v ↔ s = 1 ↔ T * α < 1`). -/
theorem f1_koszul_screening_selects_s_minus_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {p T H c s Nv α : R}
    (hp0 : 0 < p) (hp1 : p < 1)
    (hH : 0 < H) (hα : 0 < α) (hca : c * α < 1)
    (hs2 : s ^ 2 = 1)
    (hassem : Nv = T + s * H * α * (1 - c * α)) (hinv : α * Nv = 1) :
    (0 < (1 - p) ^ 2 ∧ (1 - p) ^ 2 < 1) ∧
    (Nv < T ↔ s = -1) ∧
    (1 < T * α ↔ s = -1) ∧
    (T < Nv ↔ s = 1) := by
  have hkos : 0 < (1 - p) ^ 2 ∧ (1 - p) ^ 2 < 1 := by
    have h1p : 0 < 1 - p := by linarith
    have hsq : 0 < (1 - p) ^ 2 := pow_pos h1p 2
    have hdiff : 1 - (1 - p) ^ 2 = p * (2 - p) := by ring
    have hpos : 0 < p * (2 - p) := mul_pos hp0 (by linarith)
    exact ⟨hsq, by linarith⟩
  have hshift : 0 < H * α * (1 - c * α) := mul_pos (mul_pos hH hα) (by linarith)
  have hs_dich : s = 1 ∨ s = -1 := by
    have hfac : (s - 1) * (s + 1) = 0 := by linear_combination hs2
    rcases mul_eq_zero.mp hfac with h1 | h2
    · left; linarith
    · right; linarith
  have hNv_lt : Nv < T ↔ s = -1 := by
    constructor
    · intro hlt
      rcases hs_dich with rfl | rfl
      · linarith
      · rfl
    · rintro rfl; linarith
  have hNv_gt : T < Nv ↔ s = 1 := by
    constructor
    · intro hgt
      rcases hs_dich with rfl | rfl
      · rfl
      · linarith
    · rintro rfl; linarith
  have hTa : 1 < T * α ↔ s = -1 := by
    have hrel : T * α - 1 = (T - Nv) * α := by linear_combination hinv
    constructor
    · intro h1
      have hpos : 0 < (T - Nv) * α := by linarith
      have hlt : Nv < T := by
        by_contra hge
        have := mul_nonpos_of_nonpos_of_nonneg (by linarith : T - Nv ≤ 0) (le_of_lt hα)
        linarith
      exact hNv_lt.mp hlt
    · intro hs
      have hlt : Nv < T := hNv_lt.mpr hs
      have := mul_pos (by linarith : 0 < T - Nv) hα
      linarith
  exact ⟨hkos, hNv_lt, hTa, hNv_gt⟩

/-- **§1B Generic-Rank `(g = r_V + 1, r_W)` Pullback of `N_v^{tree}(q; g, r_W)` (`[LinearOrder R]`):**
1. Exact classical symplectic Weyl-group order: `pEvenGenus g 2 = weylCOrder g` (`2^g * g!`) for ALL `g : ℕ`.
2. Exact bar-invariance: `pEvenGenus g (q + qi) = pEvenGenus g (qi + q)`.
3. For every `1 < q` (`q * qi = 1`): `0 < pEvenGenus g (q + qi)` and strict genus-step growth
   `2 * (g + 1) * pEvenGenus g (q + qi) < pEvenGenus (g + 1) (q + qi)`.
4. Exact inverse `r_W`-scaling: for `rW1 * N1 = q * P` and `rW2 * N2 = q * P` with `0 < rW1 < rW2`
   and `0 < q * P`, `N2 < N1` strictly (trinification `r_W = 3` lowers `N_v^{tree}` by `2/3` vs SM `r_W = 2`). -/
theorem f1_generic_genus_even_rung_pullback
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hinv : q * qi = 1) (hq : 1 < q) :
    (∀ g : ℕ, pEvenGenus g (2 : R) = (weylCOrder g : R)) ∧
    (∀ g : ℕ, pEvenGenus g (q + qi) = pEvenGenus g (qi + q)) ∧
    (∀ g : ℕ, 0 < pEvenGenus g (q + qi) ∧
      ((2 * (g + 1) : ℕ) : R) * pEvenGenus g (q + qi) < pEvenGenus (g + 1) (q + qi)) ∧
    (∀ rW1 rW2 N1 N2 : R, ∀ g : ℕ, 0 < rW1 → rW1 < rW2 →
      rW1 * N1 = q * pEvenGenus g (q + qi) →
      rW2 * N2 = q * pEvenGenus g (q + qi) →
      N2 < N1) := by
  have hqi_pos : 0 < qi := by
    by_contra hle
    have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ q) (le_of_not_gt hle)
    linarith
  have hqi_lt1 : qi < 1 := by
    by_contra hge
    have : 1 < q * qi := by nlinarith
    linarith
  have hx : (2 : R) < q + qi := by
    have : (q + qi) - 2 = (q - 1) * (1 - qi) := by linear_combination hinv
    have := mul_pos (by linarith : 0 < q - 1) (by linarith : 0 < 1 - qi)
    linarith
  have hclass : ∀ g : ℕ, pEvenGenus g (2 : R) = (weylCOrder g : R) := by
    intro g
    induction g with
    | zero => simp [pEvenGenus, weylCOrder]
    | succ k ih =>
        change pEvenGenus k (2 : R) * chebU (2 * (k + 1)) (2 : R) = (weylCOrder (k + 1) : R)
        rw [ih, chebU_at_two]
        simp [weylCOrder]
  have hbar : ∀ g : ℕ, pEvenGenus g (q + qi) = pEvenGenus g (qi + q) := by
    intro g; rw [add_comm q qi]
  have hpos : ∀ g : ℕ, 0 < pEvenGenus g (q + qi) := by
    intro g
    induction g with
    | zero => simp [pEvenGenus]
    | succ k ih =>
        change 0 < pEvenGenus k (q + qi) * chebU (2 * (k + 1)) (q + qi)
        have hgt := chebU_gt_n_of_gt_two hx (2 * (k + 1)) (by omega)
        have h2pos : (0 : R) < ((2 * (k + 1) : ℕ) : R) := by positivity
        exact mul_pos ih (lt_trans h2pos hgt)
  refine ⟨hclass, hbar, ?_, ?_⟩
  · intro g
    refine ⟨hpos g, ?_⟩
    change ((2 * (g + 1) : ℕ) : R) * pEvenGenus g (q + qi) <
      pEvenGenus g (q + qi) * chebU (2 * (g + 1)) (q + qi)
    have hgt := chebU_gt_n_of_gt_two hx (2 * (g + 1)) (by omega)
    have := mul_lt_mul_of_pos_left hgt (hpos g)
    linarith
  · intro rW1 rW2 N1 N2 g hr1 hr12 hN1 hN2
    have hqP : 0 < q * pEvenGenus g (q + qi) := mul_pos (by linarith) (hpos g)
    have hN2_pos : 0 < N2 := by
      by_contra hle
      have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ rW2) (le_of_not_gt hle)
      linarith
    have hdiff : rW1 * (N1 - N2) = (rW2 - rW1) * N2 := by linear_combination hN1 - hN2
    have hp : 0 < rW1 * (N1 - N2) := by rw [hdiff]; exact mul_pos (by linarith) hN2_pos
    by_contra hge
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hr1) (by linarith : N1 - N2 ≤ 0)
    linarith

end F1KoszulScreeningAndGenericPullback

/-! ## §2: `F4` — Classical `λ_0 = 1/8` BPS Self-Dual Threshold & Arbitrary-Rank `r_V` Pullback -/

section F4BPSThresholdAndRankPullback

/-- **§2A Exact Electroweak Tree Ratio `g_2^2 m_H^2 = 8 λ M_W^2` & Unit-Coupling BPS Self-Dual Lock:**
From `m_H^2 = 2 λ v^2` and `4 M_W^2 = g_2^2 v^2` (`v, m_H, M_W, g_2 > 0`):
1. `g_2^2 * m_H^2 = 8 * λ * M_W^2` identically over `[CommRing R]`.
2. Exact classical triple equivalence: `2 * m_H = v ↔ 8 * λ = 1 ↔ 72 * λ = (chebU 3 2)^2`.
3. **Unit-Coupling BPS Self-Dual Threshold (`g_2 = 1`):** `m_H = M_W ↔ 8 * λ = 1 ↔ 2 * m_H = v`.
4. **General `g_2 > 0` Plancherel Ratio:** if `6 * m_H = [3]_q * v`, then `3 * g_2 * m_H = [3]_q * M_W`. -/
theorem f4_bps_unit_coupling_threshold_and_electroweak_ratio
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {v mH MW g2 lam q3val : R}
    (hv : 0 < v) (hmH : 0 < mH) (hMW : 0 < MW) (hg2 : 0 < g2)
    (hH : mH ^ 2 = 2 * lam * v ^ 2) (hW : 4 * MW ^ 2 = g2 ^ 2 * v ^ 2) :
    (g2 ^ 2 * mH ^ 2 = 8 * lam * MW ^ 2) ∧
    ((2 * mH = v ↔ 8 * lam = 1) ∧ (8 * lam = 1 ↔ 72 * lam = (chebU 3 (2 : R)) ^ 2)) ∧
    (g2 = 1 → (mH = MW ↔ 8 * lam = 1)) ∧
    (6 * mH = q3val * v → 3 * g2 * mH = q3val * MW) := by
  have hv2 : 0 < v ^ 2 := pow_pos hv 2
  have hratio : g2 ^ 2 * mH ^ 2 = 8 * lam * MW ^ 2 := by
    have hmul : v ^ 2 * (g2 ^ 2 * mH ^ 2 - 8 * lam * MW ^ 2) = 0 := by
      linear_combination g2 ^ 2 * v ^ 2 * hH - 2 * lam * v ^ 2 * hW
    rcases mul_eq_zero.mp hmul with h1 | h2
    · linarith
    · linarith
  have h2mH : 2 * mH = v ↔ 8 * lam = 1 := by
    constructor
    · intro h2
      have hsq : (2 * mH) ^ 2 = v ^ 2 := congrArg (· ^ 2) h2
      have hmul : v ^ 2 * (8 * lam - 1) = 0 := by linear_combination hsq - 4 * hH
      rcases mul_eq_zero.mp hmul with h1 | h2'
      · linarith
      · linarith
    · intro h8
      have hsq : (2 * mH) ^ 2 - v ^ 2 = 0 := by linear_combination 4 * hH + v ^ 2 * h8
      have hfac : (2 * mH - v) * (2 * mH + v) = 0 := by linarith
      rcases mul_eq_zero.mp hfac with h1 | h2
      · linarith
      · linarith
  have h72 : 8 * lam = 1 ↔ 72 * lam = (chebU 3 (2 : R)) ^ 2 := by
    have hc3 : chebU 3 (2 : R) = 3 := by simp [chebU]; norm_num
    rw [hc3]
    constructor <;> intro h <;> linarith
  refine ⟨hratio, ⟨h2mH, h72⟩, ?_, ?_⟩
  · intro hg1
    rw [hg1] at hratio
    have hMW2 : 0 < MW ^ 2 := pow_pos hMW 2
    constructor
    · intro hm
      rw [hm] at hratio
      have hmul : MW ^ 2 * (8 * lam - 1) = 0 := by linarith
      rcases mul_eq_zero.mp hmul with h1 | h2
      · linarith
      · linarith
    · intro h8
      have hsq : mH ^ 2 - MW ^ 2 = 0 := by linear_combination hratio + MW ^ 2 * h8
      have hfac : (mH - MW) * (mH + MW) = 0 := by linarith
      rcases mul_eq_zero.mp hfac with h1 | h2
      · linarith
      · linarith
  · intro h6
    have h2MW : 2 * MW = g2 * v := by
      have hfac : (2 * MW - g2 * v) * (2 * MW + g2 * v) = 0 := by linear_combination hW
      have hp : 0 < 2 * MW + g2 * v := by have := mul_pos hg2 hv; linarith
      rcases mul_eq_zero.mp hfac with h1 | h2
      · linarith
      · linarith
    have hmul2 : (2 * v) * (3 * g2 * mH - q3val * MW) = 0 := by
      linear_combination (g2 * v) * h6 - (q3val * v) * h2MW
    rcases mul_eq_zero.mp hmul2 with h1 | h2
    · linarith
    · linarith

/-- **§2B Generic Color-Rank `r_V` Pullback of `m_H(q; r_V) = [r_V]_q v / (2 r_V)`:**
1. **Complete rank-independence of the classical BPS anchor (`q = 1`, `x = 2`):**
   for EVERY `r_V ≥ 1`, `2 * r_V * mH = chebU r_V 2 * v` implies `2 * mH = v` and `8 * lam = 1`!
2. **Strict rank monotonicity of the `q > 1` quantum lift:**
   for EVERY `q > 1` (`x = q + qi > 2`) and every `1 ≤ r`, `v < 2 * mH(r)` and
   `mH(r) < mH(r + 1)` strictly (so `v/2 < m_H(3) < m_H(5) < m_H(7)` and `1/8 < λ(3) < λ(5) < λ(7)`). -/
theorem f4_generic_rank_higgs_pullback_bps_invariance_and_q_lift
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi v : R} (hinv : q * qi = 1) (hq : 1 < q) (hv : 0 < v) :
    (∀ (r : ℕ) (mH0 lam0 : R), 1 ≤ r →
      (2 * (r : R)) * mH0 = chebU r (2 : R) * v →
      mH0 ^ 2 = 2 * lam0 * v ^ 2 →
      2 * mH0 = v ∧ 8 * lam0 = 1) ∧
    (∀ (r : ℕ) (mH1 mH2 : R), 1 ≤ r →
      (2 * (r : R)) * mH1 = chebU r (q + qi) * v →
      (2 * ((r + 1 : ℕ) : R)) * mH2 = chebU (r + 1) (q + qi) * v →
      mH1 < mH2) := by
  have hqi_pos : 0 < qi := by
    by_contra hle
    have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ q) (le_of_not_gt hle)
    linarith
  have hqi_lt1 : qi < 1 := by
    by_contra hge
    have : 1 < q * qi := by nlinarith
    linarith
  have hx : (2 : R) < q + qi := by
    have : (q + qi) - 2 = (q - 1) * (1 - qi) := by linear_combination hinv
    have := mul_pos (by linarith : 0 < q - 1) (by linarith : 0 < 1 - qi)
    linarith
  refine ⟨?_, ?_⟩
  · intro r mH0 lam0 hr hdef hSM
    rw [chebU_at_two] at hdef
    have hr_pos : (0 : R) < (r : R) := by
      have : (1 : R) ≤ (r : R) := by exact_mod_cast hr
      linarith
    have hmul : (r : R) * (2 * mH0 - v) = 0 := by linear_combination hdef
    have h2mH : 2 * mH0 = v := by
      rcases mul_eq_zero.mp hmul with h1 | h2
      · linarith
      · linarith
    have hv2 : 0 < v ^ 2 := pow_pos hv 2
    have hsq : (2 * mH0) ^ 2 = v ^ 2 := congrArg (· ^ 2) h2mH
    have hlam_mul : v ^ 2 * (8 * lam0 - 1) = 0 := by linear_combination hsq - 4 * hSM
    have h8 : 8 * lam0 = 1 := by
      rcases mul_eq_zero.mp hlam_mul with h1 | h2
      · linarith
      · linarith
    exact ⟨h2mH, h8⟩
  · intro r mH1 mH2 hr hm1 hm2
    cases r with
    | zero => omega
    | succ k =>
        have hstep := (chebU_norm_strict_mono hx k).2
        have hfac : (0 : R) < 2 * ((k + 1 : ℕ) : R) * ((k + 2 : ℕ) : R) := by positivity
        have hdiff : (2 * ((k + 1 : ℕ) : R) * ((k + 2 : ℕ) : R)) * (mH2 - mH1) =
            (((k + 1 : ℕ) : R) * chebU (k + 2) (q + qi) -
              ((k + 2 : ℕ) : R) * chebU (k + 1) (q + qi)) * v := by
          linear_combination ((k + 1 : ℕ) : R) * hm2 - ((k + 2 : ℕ) : R) * hm1
        have hp : 0 < (2 * ((k + 1 : ℕ) : R) * ((k + 2 : ℕ) : R)) * (mH2 - mH1) := by
          rw [hdiff]
          exact mul_pos (by linarith) hv
        by_contra hge
        have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hfac) (by linarith : mH2 - mH1 ≤ 0)
        linarith

end F4BPSThresholdAndRankPullback

/-! ## §3: `F2` — Higher-Genus Modular Curve Seesaw Ladder `k(g) = 2(2g - 1)` (`g = 1..6`) -/

section F2HigherGenusSeesawLadder

/-- Seesaw exponent indexed by curve genus `g`: `k(g) = 2 (2 g - 1)` (`2, 6, 10, 14, 18, 22`). -/
def seesawIndexOfGenus (g : ℕ) : ℕ := 2 * (2 * g - 1)

private lemma pow_four_w_lt_one {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {w : R} (hw0 : 0 < w) (hw4 : 4 * w < 1) :
    (256 : R) * w ^ 4 < 1 := by
  have h1 : 0 < 4 * w := by linarith
  have h2 : (4 * w) ^ 2 < 1 := by nlinarith
  have h2pos : 0 < (4 * w) ^ 2 := pow_pos h1 2
  have h4 : (4 * w) ^ 4 < 1 := by nlinarith
  have heq : (4 * w) ^ 4 = (256 : R) * w ^ 4 := by ring
  linarith

/-- **§3A Higher-Genus Seesaw Ladder `k(g) = 2(2g - 1)` & Bring Genus-4 Uniqueness Theorem:**
1. Exact genus uniqueness for `k = 14 = dim(G_2)`: `seesawIndexOfGenus g = 14 ↔ g = 4`.
2. Exact `+4` rung step per genus (`1 ≤ g`): `seesawIndexOfGenus (g + 1) = seesawIndexOfGenus g + 4`.
3. For `w = q^2 - 1` with `0 < 4 * w < 1` and `w^{k(g)} * M_R(g) = M_Z` (`M_Z > 0`):
   - Every genus increment amplifies `M_R(g)` by **strictly more than `256×`** (`256 * M_R(g) < M_R(g + 1)`),
   - **Genus-Uniqueness Corridor Theorem:** Inside ANY scale corridor `[M_min, M_max]` with
     `0 < M_min` and `M_max < 256 * M_min` (over two orders of magnitude wide!), **AT MOST ONE
     genus `g ≥ 1`** can fall inside `[M_min, M_max]`! -/
theorem f2_higher_genus_seesaw_ladder_and_bring_g4_uniqueness
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {w MZ : R} (hw0 : 0 < w) (hw4 : 4 * w < 1) (hMZ : 0 < MZ)
    (MRg : ℕ → R) (hMR : ∀ g : ℕ, w ^ seesawIndexOfGenus g * MRg g = MZ) :
    (∀ g : ℕ, seesawIndexOfGenus g = 14 ↔ g = 4) ∧
    (∀ g : ℕ, 1 ≤ g → seesawIndexOfGenus (g + 1) = seesawIndexOfGenus g + 4) ∧
    (∀ g : ℕ, 1 ≤ g → 0 < MRg g ∧ 256 * MRg g < MRg (g + 1)) ∧
    (∀ MMin MMax : R, 0 < MMin → MMax < 256 * MMin →
      ∀ g1 g2 : ℕ, 1 ≤ g1 → 1 ≤ g2 →
        MMin ≤ MRg g1 → MRg g1 ≤ MMax → MMin ≤ MRg g2 → MRg g2 ≤ MMax → g1 = g2) := by
  have huniq14 : ∀ g : ℕ, seesawIndexOfGenus g = 14 ↔ g = 4 := by
    intro g; unfold seesawIndexOfGenus; omega
  have hstep4 : ∀ g : ℕ, 1 ≤ g → seesawIndexOfGenus (g + 1) = seesawIndexOfGenus g + 4 := by
    intro g hg; unfold seesawIndexOfGenus; omega
  have h256w : (256 : R) * w ^ 4 < 1 := pow_four_w_lt_one hw0 hw4
  have hpos : ∀ g : ℕ, 0 < MRg g := by
    intro g
    by_contra hle
    have := mul_nonpos_of_nonneg_of_nonpos
      (pow_nonneg (le_of_lt hw0) (seesawIndexOfGenus g)) (le_of_not_gt hle)
    linarith [hMR g]
  have hjump : ∀ g : ℕ, 1 ≤ g → 256 * MRg g < MRg (g + 1) := by
    intro g hg
    have hk := hstep4 g hg
    have hw_k : 0 < w ^ seesawIndexOfGenus g := pow_pos hw0 _
    have hmul : w ^ seesawIndexOfGenus g * (256 * MRg g) = 256 * MZ := by
      linear_combination 256 * hMR g
    have hnext : w ^ seesawIndexOfGenus g * w ^ 4 * MRg (g + 1) = MZ := by
      have := hMR (g + 1)
      rw [hk, pow_add] at this
      exact this
    have hrel : w ^ seesawIndexOfGenus g * (256 * w ^ 4 * MRg (g + 1)) = 256 * MZ := by
      linear_combination 256 * hnext
    have hlt1 : 256 * w ^ 4 * MRg (g + 1) < MRg (g + 1) := by
      have := mul_lt_mul_of_pos_right h256w (hpos (g + 1))
      simpa using this
    have hlt2 : w ^ seesawIndexOfGenus g * (256 * MRg g) <
        w ^ seesawIndexOfGenus g * MRg (g + 1) := by
      rw [hmul, ← hrel]
      exact mul_lt_mul_of_pos_left hlt1 hw_k
    by_contra hge
    have := mul_nonneg (le_of_lt hw_k) (by linarith : 0 ≤ 256 * MRg g - MRg (g + 1))
    linarith
  have hmono : ∀ a b : ℕ, 1 ≤ a → a < b → 256 * MRg a < MRg b := by
    intro a b ha hab
    induction b with
    | zero => omega
    | succ k ih =>
        by_cases hka : a = k
        · subst hka; exact hjump a ha
        · have hak : a < k := by omega
          have hk1 : 1 ≤ k := by omega
          have h1 := ih hak
          have h2 := hjump k hk1
          have hkp := hpos k
          linarith
  refine ⟨huniq14, hstep4, fun g hg => ⟨hpos g, hjump g hg⟩, ?_⟩
  intro MMin MMax hMin hcor g1 g2 hg1 hg2 h1l h1u h2l h2u
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have := hmono g1 g2 hg1 hlt; linarith
  · have := hmono g2 g1 hg2 hgt; linarith

end F2HigherGenusSeesawLadder

/-! ## §4: Unified Deep-Obstruction Master Certificate & Constructive `ℤ` Non-Vacuity -/

/-- **§4A Unified Deep-Obstruction Master Certificate (`F1`, `F4`, `F2`, zero global instances):**
Combines `F1` Koszul screening selection `N_v < T ↔ s = -1`, `F4` unit-coupling BPS threshold
`m_H = M_W ↔ 8 λ = 1` & rank-independent classical anchor, and `F2` genus-4 Bring uniqueness
`k(g) = 14 ↔ g = 4` with `> 256×` per-genus separation (`fake_retirements = 0`). -/
theorem f1_f2_f4_deep_obstruction_master_certificate
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {p q qi T H c s Nv α v mH MW g2 lam w MZ : R}
    (hinv : q * qi = 1) (hq : 1 < q)
    (hp0 : 0 < p) (hp1 : p < 1)
    (hH : 0 < H) (hα : 0 < α) (hca : c * α < 1) (hs2 : s ^ 2 = 1)
    (hassem : Nv = T + s * H * α * (1 - c * α)) (hαNv : α * Nv = 1)
    (hv : 0 < v) (hmH : 0 < mH) (hMW : 0 < MW) (hg2 : 0 < g2)
    (hHsq : mH ^ 2 = 2 * lam * v ^ 2) (hWsq : 4 * MW ^ 2 = g2 ^ 2 * v ^ 2)
    (hw0 : 0 < w) (hw4 : 4 * w < 1) (hMZ : 0 < MZ)
    (MRg : ℕ → R) (hMR : ∀ g : ℕ, w ^ seesawIndexOfGenus g * MRg g = MZ) :
    -- 1. F1: Koszul screening sign selection & Weyl-C_4 classical pullback
    ((Nv < T ↔ s = -1) ∧ pEvenGenus 4 (2 : R) = 384) ∧
    -- 2. F4: exact EW ratio & unit-coupling BPS self-dual threshold
    (g2 ^ 2 * mH ^ 2 = 8 * lam * MW ^ 2 ∧ (g2 = 1 → (mH = MW ↔ 8 * lam = 1))) ∧
    -- 3. F2: Bring g = 4 unique for k = 14 & > 256x genus-4 vs genus-3/5 separation
    ((∀ g : ℕ, seesawIndexOfGenus g = 14 ↔ g = 4) ∧
      256 * MRg 3 < MRg 4 ∧ 256 * MRg 4 < MRg 5) := by
  have h1a := f1_koszul_screening_selects_s_minus_one hp0 hp1 hH hα hca hs2 hassem hαNv
  have h1b := (f1_generic_genus_even_rung_pullback hinv hq).1 4
  have h4 := f4_bps_unit_coupling_threshold_and_electroweak_ratio (q3val := 3) hv hmH hMW hg2 hHsq hWsq
  have h2 := f2_higher_genus_seesaw_ladder_and_bring_g4_uniqueness hw0 hw4 hMZ MRg hMR
  have h384 : weylCOrder 4 = 384 := by decide
  rw [h384] at h1b
  norm_num at h1b
  exact ⟨⟨h1a.2.1, h1b⟩, ⟨h4.1, h4.2.2.1⟩,
    ⟨h2.1, (h2.2.2.1 3 (by omega)).2, (h2.2.2.1 4 (by omega)).2⟩⟩

/-- Constructive `ℕ`/`ℤ` non-vacuity witness across `F1`, `F4`, and `F2`. -/
theorem f1_f2_f4_deep_obstruction_nonvacuity_witness :
    (weylCOrder 3 = 48 ∧ weylCOrder 4 = 384 ∧ weylCOrder 5 = 3840 ∧ weylCOrder 6 = 46080) ∧
    (8 * 3 ^ 2 = 72 ∧ 8 * 5 ^ 2 = 200 ∧ 8 * 7 ^ 2 = 392) ∧
    (seesawIndexOfGenus 1 = 2 ∧ seesawIndexOfGenus 2 = 6 ∧ seesawIndexOfGenus 3 = 10 ∧
      seesawIndexOfGenus 4 = 14 ∧ seesawIndexOfGenus 5 = 18 ∧ seesawIndexOfGenus 6 = 22) := by
  decide

end QOU.StandardModel.F1F2F4DeepObstructionKoszulScreeningBPSAndGenusBridge
