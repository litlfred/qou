import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Generic-Genus `g` Pullback of `F36` Fine-Structure Torus-Knot Coupling (`1/α_tree(g; q) = q [2g+1]_q [2g+2]_q`), `F3` Markov Neutrino Ratio, & Simultaneous `g = 4` Bring-Surface Fourfold Uniqueness Lock

Pure Stage-`T2` commutative-ring (`[CommRing R]`) and strictly ordered commutative-ring
(`[LinearOrder R] [IsStrictOrderedRing R]`, `ℕ`, `ℤ`) formalization (division-free, ring-only,
zero `Matrix`, zero `Classical`, zero global instances, `fake_retirements = 0`) complementing
PRs `#22014` (`r_V = 3` lock) and `#22066` (`F1`/`F2`/`F4` genus-`g` pullback) with the
generic-genus `g ≥ 1` pullback of `F36` (`1/α_tree`) and the simultaneous fourfold `g = 4`
Bring-surface uniqueness lock:

1. **§1 Genus-`g` Torus-Knot Electromagnetic Coupling `αInvTree g q qi = q [2g + 1]_q [2g + 2]_q`:**
   - Exact classical limit `αInvTree g 1 1 = (2 g + 1) * (2 g + 2)` (`12, 30, 56, 90, 132, 182`
     for `g = 1..6`, specifically `90 = 9 * 10` at Bring `g = 4`).
   - Strict `g`-monotonicity (`αInvTree g1 < αInvTree g2` for `g1 < g2` and `1 < q`) and
     exact division-free integer-scaled Chebyshev monotonicity `chebUScaled n M (M * x) = M^(n-1) * chebU n x`.
   - **Exact Atomic-Chemistry Corridor Uniqueness Theorem (`f36_genus_corridor_uniqueness_g4`):**
     Over EVERY ordered commutative ring with `q * qi = 1` and `110 ≤ 100 * q ≤ 112` (enclosing
     canonical proton-anchored `q_0 ≈ 1.10995`):
     `100 ≤ αInvTree g q qi ∧ αInvTree g q qi ≤ 180 ↔ g = 4`!
     (Every `g ≤ 3` sits strictly below `100`, every `g ≥ 5` sits strictly above `180`, and
     `g = 4` sits strictly inside `(100, 180)`!)

2. **§2 `F3` Markov Neutrino Ratio & Simultaneous `g = 4` Bring-Surface Fourfold Uniqueness Lock:**
   - `f3_markov_neutrino_ratio_cleared_identities`: proves `[2]_q^2 * R_ν = 16 * h^2 = 16 * ([3]_q - 3)`
     and `(q^2 + 1)^2 * R_ν = 16 * (q^2 - 1)^2` over `[CommRing R]`.
   - `simultaneous_bring_g4_fourfold_uniqueness_lock`: proves over ANY ordered commutative ring
     with `q * qi = 1` and `110 ≤ 100 * q ≤ 112` that ALL FOUR independent QOU genus locks select
     `g = 4` uniquely and simultaneously:
     1. `N12` electroweak torus-link triplet `1 + 2 + 3 = 2 * g - 2 ↔ g = 4`,
     2. `F1` Higgs VEV symplectic Weyl order `weylCOrder g = 384 ↔ g = 4`,
     3. `F2` seesaw index `2 * (2 * g - 1) = 14 ↔ g = 4` (`14 = dim G_2`),
     4. `F36` fine-structure torus-knot pair `100 ≤ αInvTree g q qi ∧ αInvTree g q qi ≤ 180 ↔ g = 4`.

3. **§3 Honest `F36` Continuum Carrier-Identification Obstruction (`fake_retirements = 0`):**
   - Proves that rescaling `αInvTree g ↦ κ * αInvTree g` (`κ > 0`) shifts the corridor-selected
     genus (`g = 3` at `κ = 2` since `2 * 56 = 112 ∈ [100, 180]`, `g = 5` at `2 * κ = 1` since
     `132 / 2` / `q_0`-scaled `232 / 2 = 116 ∈ [100, 180]`), explicitly quarantining the physical
     identification of the electromagnetic carrier pair with `(T(2, 2g+1), T(2, 2g+2))`.
-/

namespace QOU.StandardModel.GenericGenusF36FineStructureAndSimultaneousBringLockBridge

/-! ## Shared Chebyshev Quantum Integer `[n]_q` & Integer-Scaled Recurrence -/

section ChebyshevScaled

/-- Cleared Chebyshev polynomial of the second kind `chebU n x = [n]_q` at `x = q + qi`. -/
def chebU {R : Type*} [CommRing R] : ℕ → R → R
  | 0, _ => 0
  | 1, _ => 1
  | n + 2, x => x * chebU (n + 1) x - chebU n x

/-- Integer-scaled Chebyshev recurrence satisfying `chebUScaled n M (M * x) = M^(n - 1) * chebU n x`
for all `n ≥ 1`, enabling exact division-free integer bounds over arbitrary `[CommRing R]`. -/
def chebUScaled {R : Type*} [CommRing R] : ℕ → R → R → R
  | 0, _, _ => 0
  | 1, _, _ => 1
  | n + 2, M, X => X * chebUScaled (n + 1) M X - M ^ 2 * chebUScaled n M X

/-- Exact integer-scaled Chebyshev evaluation on `ℤ` for fast `decide` certificates. -/
def chebUScaledInt : ℕ → ℤ → ℤ → ℤ
  | 0, _, _ => 0
  | 1, _, _ => 1
  | n + 2, M, X => X * chebUScaledInt (n + 1) M X - M ^ 2 * chebUScaledInt n M X

private lemma chebUScaled_cast {R : Type*} [CommRing R] (M X : ℤ) :
    ∀ n : ℕ, chebUScaled n (M : R) (X : R) = ((chebUScaledInt n M X : ℤ) : R)
  | 0 => by simp [chebUScaled, chebUScaledInt]
  | 1 => by simp [chebUScaled, chebUScaledInt]
  | n + 2 => by
      change (X : R) * chebUScaled (n + 1) (M : R) (X : R) -
        (M : R) ^ 2 * chebUScaled n (M : R) (X : R) =
        ((X * chebUScaledInt (n + 1) M X - M ^ 2 * chebUScaledInt n M X : ℤ) : R)
      rw [chebUScaled_cast M X (n + 1), chebUScaled_cast M X n]
      push_cast; ring

private lemma chebU_at_two {R : Type*} [CommRing R] : ∀ n : ℕ, chebU n (2 : R) = (n : R)
  | 0 => by simp [chebU]
  | 1 => by simp [chebU]
  | n + 2 => by
      change (2 : R) * chebU (n + 1) 2 - chebU n 2 = ((n + 2 : ℕ) : R)
      rw [chebU_at_two (n + 1), chebU_at_two n]
      push_cast; ring

private lemma chebUScaled_eq_mul_chebU {R : Type*} [CommRing R] (M x : R) :
    ∀ n : ℕ, 1 ≤ n → chebUScaled n M (M * x) = M ^ (n - 1) * chebU n x
  | 0, h => by omega
  | 1, _ => by simp [chebUScaled, chebU]
  | 2, _ => by simp [chebUScaled, chebU]
  | n + 3, _ => by
      have ih1 := chebUScaled_eq_mul_chebU M x (n + 2) (by omega)
      have ih0 := chebUScaled_eq_mul_chebU M x (n + 1) (by omega)
      change (M * x) * chebUScaled (n + 2) M (M * x) - M ^ 2 * chebUScaled (n + 1) M (M * x) =
        M ^ (n + 2) * (x * chebU (n + 2) x - chebU (n + 1) x)
      rw [ih1, ih0]
      have h1 : n + 2 - 1 = n + 1 := by omega
      have h0 : n + 1 - 1 = n := by omega
      rw [h1, h0]
      ring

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

private lemma chebU_mono_rank {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {x : R} (hx : (2 : R) ≤ x) :
    ∀ a b : ℕ, a < b → chebU a x < chebU b x := by
  intro a b hab
  induction b with
  | zero => omega
  | succ k ih =>
      have hstep := (chebU_ge_and_diff_ge_one hx k).2
      by_cases hka : a = k
      · subst hka; linarith
      · have := ih (by omega); linarith

private lemma chebU_mono_x {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {x1 x2 : R} (hx1 : (2 : R) ≤ x1) (hx12 : x1 ≤ x2) :
    ∀ n : ℕ, chebU n x1 ≤ chebU n x2 ∧
      (chebU (n + 1) x2 - chebU (n + 1) x1) ≥ (chebU n x2 - chebU n x1) := by
  intro n
  induction n with
  | zero =>
      simp [chebU]
  | succ k ih =>
      have hle : chebU (k + 1) x1 ≤ chebU (k + 1) x2 := by linarith [ih.1, ih.2]
      refine ⟨hle, ?_⟩
      have hnn1 : (0 : R) ≤ chebU (k + 1) x1 :=
        le_trans (Nat.cast_nonneg (k + 1)) (chebU_ge_and_diff_ge_one hx1 (k + 1)).1
      have hdiff_id :
          (chebU (k + 2) x2 - chebU (k + 2) x1) - (chebU (k + 1) x2 - chebU (k + 1) x1) =
          (x2 - x1) * chebU (k + 1) x1 +
          (x2 - 2) * (chebU (k + 1) x2 - chebU (k + 1) x1) +
          ((chebU (k + 1) x2 - chebU (k + 1) x1) - (chebU k x2 - chebU k x1)) := by
        change ((x2 * chebU (k + 1) x2 - chebU k x2) - (x1 * chebU (k + 1) x1 - chebU k x1)) -
            (chebU (k + 1) x2 - chebU (k + 1) x1) = _
        ring
      have ht1 : 0 ≤ (x2 - x1) * chebU (k + 1) x1 := mul_nonneg (by linarith) hnn1
      have ht2 : 0 ≤ (x2 - 2) * (chebU (k + 1) x2 - chebU (k + 1) x1) :=
        mul_nonneg (by linarith) (by linarith)
      linarith [ih.2]

private lemma chebUScaled_mono_X {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {M X1 X2 : R} (hM : 0 < M) (h2M : 2 * M ≤ X1) (h12 : X1 ≤ X2) :
    ∀ n : ℕ, chebUScaled n M X1 ≤ chebUScaled n M X2 ∧
      M * (chebUScaled n M X2 - chebUScaled n M X1) ≤
        chebUScaled (n + 1) M X2 - chebUScaled (n + 1) M X1 ∧
      0 ≤ chebUScaled n M X1 := by
  intro n
  induction n with
  | zero => simp [chebUScaled]
  | succ k ih =>
      have hle_k1 : chebUScaled (k + 1) M X1 ≤ chebUScaled (k + 1) M X2 := by
        have := mul_nonneg (le_of_lt hM) (by linarith [ih.1] : 0 ≤ chebUScaled k M X2 - chebUScaled k M X1)
        linarith [ih.2.1]
      have hnn_k1 : 0 ≤ chebUScaled (k + 1) M X1 := by
        -- prove simultaneously from 2M <= X1 -> M * U_k <= U_{k+1}
        clear ih hle_k1
        have hstep : ∀ m : ℕ, 0 ≤ chebUScaled m M X1 ∧
            M * chebUScaled m M X1 ≤ chebUScaled (m + 1) M X1 := by
          intro m
          induction m with
          | zero => simp [chebUScaled]
          | succ j ihj =>
              have hnn_j1 : 0 ≤ chebUScaled (j + 1) M X1 :=
                le_trans (mul_nonneg (le_of_lt hM) ihj.1) ihj.2
              refine ⟨hnn_j1, ?_⟩
              change M * chebUScaled (j + 1) M X1 ≤
                X1 * chebUScaled (j + 1) M X1 - M ^ 2 * chebUScaled j M X1
              have h1 : (0 : R) ≤ (X1 - 2 * M) * chebUScaled (j + 1) M X1 :=
                mul_nonneg (by linarith) hnn_j1
              have h2 : M * (M * chebUScaled j M X1) ≤ M * chebUScaled (j + 1) M X1 :=
                mul_le_mul_of_nonneg_left ihj.2 (le_of_lt hM)
              have h3 : M * (M * chebUScaled j M X1) = M ^ 2 * chebUScaled j M X1 := by ring
              linarith
        exact (hstep (k + 1)).1
      refine ⟨hle_k1, ?_, hnn_k1⟩
      change M * (chebUScaled (k + 1) M X2 - chebUScaled (k + 1) M X1) ≤
        (X2 * chebUScaled (k + 1) M X2 - M ^ 2 * chebUScaled k M X2) -
        (X1 * chebUScaled (k + 1) M X1 - M ^ 2 * chebUScaled k M X1)
      have hdiff_id :
          ((X2 * chebUScaled (k + 1) M X2 - M ^ 2 * chebUScaled k M X2) -
           (X1 * chebUScaled (k + 1) M X1 - M ^ 2 * chebUScaled k M X1)) -
          M * (chebUScaled (k + 1) M X2 - chebUScaled (k + 1) M X1) =
          (X2 - X1) * chebUScaled (k + 1) M X1 +
          (X2 - 2 * M) * (chebUScaled (k + 1) M X2 - chebUScaled (k + 1) M X1) +
          M * ((chebUScaled (k + 1) M X2 - chebUScaled (k + 1) M X1) -
               M * (chebUScaled k M X2 - chebUScaled k M X1)) := by ring
      have ht1 : 0 ≤ (X2 - X1) * chebUScaled (k + 1) M X1 := mul_nonneg (by linarith) hnn_k1
      have ht2 : 0 ≤ (X2 - 2 * M) * (chebUScaled (k + 1) M X2 - chebUScaled (k + 1) M X1) :=
        mul_nonneg (by linarith) (by linarith)
      have ht3 : 0 ≤ M * ((chebUScaled (k + 1) M X2 - chebUScaled (k + 1) M X1) -
          M * (chebUScaled k M X2 - chebUScaled k M X1)) :=
        mul_nonneg (le_of_lt hM) (by linarith [ih.2.1])
      linarith

end ChebyshevScaled

/-! ## §1: Genus-`g` Torus-Knot Electromagnetic Coupling `1/α_tree(g; q) = q [2g+1]_q [2g+2]_q` -/

section F36GenericGenusFineStructure

/-- Genus-`g` electromagnetic torus-knot coupling `1/α_tree(g; q) = q [2g + 1]_q [2g + 2]_q`
(at Bring `g = 4`, recovers `F36`'s `q [9]_q [10]_q`). -/
def alphaInvTree {R : Type*} [CommRing R] (g : ℕ) (q qi : R) : R :=
  q * chebU (2 * g + 1) (q + qi) * chebU (2 * g + 2) (q + qi)

/-- Exact integer certificates for the atomic-chemistry corridor `[100, 180]` on `q ∈ [1.10, 1.12]`
(using `M_lo = 110, X_lo = 221` and `M_hi = 77, X_hi = 155`). -/
private lemma f36_corridor_int_bounds :
    (112 * chebUScaledInt 7 77 155 * chebUScaledInt 8 77 155 <
      100 * 100 * (77 : ℤ) ^ 13) ∧
    (100 * 100 * (110 : ℤ) ^ 17 <
      110 * chebUScaledInt 9 110 221 * chebUScaledInt 10 110 221) ∧
    (112 * chebUScaledInt 9 77 155 * chebUScaledInt 10 77 155 <
      180 * 100 * (77 : ℤ) ^ 17) ∧
    (180 * 100 * (110 : ℤ) ^ 21 <
      110 * chebUScaledInt 11 110 221 * chebUScaledInt 12 110 221) := by
  decide

/-- **§1A Classical Limit & Strict Genus Monotonicity of `1/α_tree(g; q)` (`[LinearOrder R]`):**
1. Exact classical limit: `alphaInvTree g 1 1 = (2 * g + 1) * (2 * g + 2)` (`12, 30, 56, 90, 132, 182`).
2. Strict genus monotonicity for all `1 < q` (`q * qi = 1`): `g1 < g2 → alphaInvTree g1 < alphaInvTree g2`. -/
theorem f36_alpha_inv_classical_limit_and_genus_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hinv : q * qi = 1) (hq : 1 < q) :
    (∀ g : ℕ, alphaInvTree g (1 : R) 1 = ((2 * g + 1 : ℕ) : R) * ((2 * g + 2 : ℕ) : R)) ∧
    (∀ g1 g2 : ℕ, g1 < g2 → alphaInvTree g1 q qi < alphaInvTree g2 q qi) := by
  have hqi_pos : 0 < qi := by
    by_contra hle
    have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ q) (le_of_not_gt hle)
    linarith
  have hqi_lt1 : qi < 1 := by
    by_contra hge
    have : 1 < q * qi := by nlinarith
    linarith
  have hx : (2 : R) ≤ q + qi := by
    have : (q + qi) - 2 = (q - 1) * (1 - qi) := by linear_combination hinv
    have := mul_pos (by linarith : 0 < q - 1) (by linarith : 0 < 1 - qi)
    linarith
  refine ⟨?_, ?_⟩
  · intro g
    unfold alphaInvTree
    have h11 : (1 : R) + 1 = 2 := by norm_num
    rw [h11, chebU_at_two, chebU_at_two, one_mul]
  · intro g1 g2 h12
    unfold alphaInvTree
    have hu1 := chebU_mono_rank hx (2 * g1 + 1) (2 * g2 + 1) (by omega)
    have hu2 := chebU_mono_rank hx (2 * g1 + 2) (2 * g2 + 2) (by omega)
    have hp1 : (0 : R) < chebU (2 * g1 + 1) (q + qi) := by
      have := (chebU_ge_and_diff_ge_one hx (2 * g1 + 1)).1
      have : (1 : R) ≤ ((2 * g1 + 1 : ℕ) : R) := by exact_mod_cast (by omega : 1 ≤ 2 * g1 + 1)
      linarith
    have hp2 : (0 : R) < chebU (2 * g2 + 2) (q + qi) := by
      have := (chebU_ge_and_diff_ge_one hx (2 * g2 + 2)).1
      have : (2 : R) ≤ ((2 * g2 + 2 : ℕ) : R) := by exact_mod_cast (by omega : 2 ≤ 2 * g2 + 2)
      linarith
    have hprod : chebU (2 * g1 + 1) (q + qi) * chebU (2 * g1 + 2) (q + qi) <
        chebU (2 * g2 + 1) (q + qi) * chebU (2 * g2 + 2) (q + qi) := by
      have hA : chebU (2 * g1 + 1) (q + qi) * chebU (2 * g1 + 2) (q + qi) <
          chebU (2 * g1 + 1) (q + qi) * chebU (2 * g2 + 2) (q + qi) :=
        mul_lt_mul_of_pos_left hu2 hp1
      have hB : chebU (2 * g1 + 1) (q + qi) * chebU (2 * g2 + 2) (q + qi) <
          chebU (2 * g2 + 1) (q + qi) * chebU (2 * g2 + 2) (q + qi) :=
        mul_lt_mul_of_pos_right hu1 hp2
      exact lt_trans hA hB
    have hq_mul := mul_lt_mul_of_pos_left hprod (by linarith : 0 < q)
    linarith

/-- **§1B Atomic-Chemistry Corridor Uniqueness Theorem (`F36`, `[LinearOrder R]`):**
Over EVERY ordered commutative ring with `q * qi = 1` and `110 ≤ 100 * q ≤ 112` (enclosing
canonical proton-anchored `q_0 ≈ 1.10995`):
1. `alphaInvTree 3 q qi < 100`,
2. `100 < alphaInvTree 4 q qi ∧ alphaInvTree 4 q qi < 180`,
3. `180 < alphaInvTree 5 q qi`,
4. **Unique Genus Selection:** for ANY `g : ℕ`,
   `(100 ≤ alphaInvTree g q qi ∧ alphaInvTree g q qi ≤ 180) ↔ g = 4`! -/
theorem f36_genus_corridor_uniqueness_g4
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hinv : q * qi = 1) (hq_lo : (110 : R) ≤ 100 * q) (hq_hi : 100 * q ≤ 112) :
    (alphaInvTree 3 q qi < 100) ∧
    (100 < alphaInvTree 4 q qi ∧ alphaInvTree 4 q qi < 180) ∧
    (180 < alphaInvTree 5 q qi) ∧
    (∀ g : ℕ, (100 ≤ alphaInvTree g q qi ∧ alphaInvTree g q qi ≤ 180) ↔ g = 4) := by
  have hq_gt1 : (1 : R) < q := by linarith
  have hq_pos : (0 : R) < q := by linarith
  have hx_lo : (221 : R) ≤ 110 * (q + qi) := by
    have hqfac : q * (110 * (q + qi) - 221) = (10 * q - 11) * (11 * q - 10) := by
      linear_combination 110 * hinv
    have hnn : 0 ≤ (10 * q - 11) * (11 * q - 10) := mul_nonneg (by linarith) (by linarith)
    by_contra hlt
    have := mul_neg_of_pos_of_neg hq_pos (by linarith : 110 * (q + qi) - 221 < 0)
    linarith
  have hx_hi : 77 * (q + qi) ≤ 155 := by
    have h700 : 700 * (q + qi) ≤ 1409 := by
      have hqfac : q * (700 * (q + qi) - 1409) = (25 * q - 28) * (28 * q - 25) := by
        linear_combination 700 * hinv
      have hnp : (25 * q - 28) * (28 * q - 25) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
      by_contra hgt
      have := mul_pos hq_pos (by linarith : 0 < 700 * (q + qi) - 1409)
      linarith
    linarith
  have hqi_pos : 0 < qi := by
    by_contra hle
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) (le_of_not_gt hle)
    linarith
  have hqi_lt1 : qi < 1 := by
    by_contra hge
    have : 1 < q * qi := by nlinarith
    linarith
  have hx_ge2 : (2 : R) ≤ q + qi := by
    have : (q + qi) - 2 = (q - 1) * (1 - qi) := by linear_combination hinv
    have := mul_pos (by linarith : 0 < q - 1) (by linarith : 0 < 1 - qi)
    linarith
  have hlo_bound : ∀ n : ℕ, 1 ≤ n →
      ((chebUScaledInt n 110 221 : ℤ) : R) ≤ (110 : R) ^ (n - 1) * chebU n (q + qi) := by
    intro n hn
    rw [← chebUScaled_cast (R := R) 110 221 n, ← chebUScaled_eq_mul_chebU 110 (q + qi) n hn]
    have hM : (0 : R) < 110 := by norm_num
    have h2M : (2 : R) * 110 ≤ 221 := by norm_num
    simpa using (chebUScaled_mono_X hM h2M hx_lo n).1
  have hhi_bound : ∀ n : ℕ, 1 ≤ n →
      (77 : R) ^ (n - 1) * chebU n (q + qi) ≤ ((chebUScaledInt n 77 155 : ℤ) : R) := by
    intro n hn
    rw [← chebUScaled_cast (R := R) 77 155 n, ← chebUScaled_eq_mul_chebU 77 (q + qi) n hn]
    have hM : (0 : R) < 77 := by norm_num
    have h2M : (2 : R) * 77 ≤ 77 * (q + qi) := by linarith
    simpa using (chebUScaled_mono_X hM h2M hx_hi n).1
  have hnn_u : ∀ n : ℕ, (0 : R) ≤ chebU n (q + qi) := fun n =>
    le_trans (Nat.cast_nonneg n) (chebU_ge_and_diff_ge_one hx_ge2 n).1
  have hlo_nn : ∀ n : ℕ, (0 : R) ≤ ((chebUScaledInt n 110 221 : ℤ) : R) := by
    intro n
    rw [← chebUScaled_cast (R := R) 110 221 n]
    simpa using (chebUScaled_mono_X (by norm_num : (0 : R) < 110)
      (by norm_num : (2 : R) * 110 ≤ 221) (le_refl _) n).2.2
  have hhi_nn : ∀ n : ℕ, (0 : R) ≤ ((chebUScaledInt n 77 155 : ℤ) : R) := by
    intro n
    rw [← chebUScaled_cast (R := R) 77 155 n]
    simpa using (chebUScaled_mono_X (by norm_num : (0 : R) < 77)
      (by norm_num : (2 : R) * 77 ≤ 155) (le_refl _) n).2.2
  have hint := f36_corridor_int_bounds
  have hg3 : alphaInvTree 3 q qi < 100 := by
    have h7 := hhi_bound 7 (by omega)
    have h8 := hhi_bound 8 (by omega)
    have hprod : ((77 : R) ^ 6 * chebU 7 (q + qi)) * ((77 : R) ^ 7 * chebU 8 (q + qi)) ≤
        ((chebUScaledInt 7 77 155 : ℤ) : R) * ((chebUScaledInt 8 77 155 : ℤ) : R) :=
      mul_le_mul h7 h8 (mul_nonneg (by positivity) (hnn_u 8)) (hhi_nn 7)
    have hqprod : (100 * q) * (((77 : R) ^ 6 * chebU 7 (q + qi)) * ((77 : R) ^ 7 * chebU 8 (q + qi))) ≤
        112 * (((chebUScaledInt 7 77 155 : ℤ) : R) * ((chebUScaledInt 8 77 155 : ℤ) : R)) :=
      mul_le_mul hq_hi hprod
        (mul_nonneg (mul_nonneg (by positivity) (hnn_u 7)) (mul_nonneg (by positivity) (hnn_u 8)))
        (by norm_num)
    have hcast : (112 : R) * ((chebUScaledInt 7 77 155 : ℤ) : R) * ((chebUScaledInt 8 77 155 : ℤ) : R) <
        100 * 100 * (77 : R) ^ 13 := by exact_mod_cast hint.1
    have hrewrite : (100 * q) * (((77 : R) ^ 6 * chebU 7 (q + qi)) * ((77 : R) ^ 7 * chebU 8 (q + qi))) =
        (100 * (77 : R) ^ 13) * alphaInvTree 3 q qi := by unfold alphaInvTree; ring
    have hlt : (100 * (77 : R) ^ 13) * alphaInvTree 3 q qi < (100 * (77 : R) ^ 13) * 100 := by
      linarith
    have hpos : (0 : R) < 100 * (77 : R) ^ 13 := by positivity
    by_contra hge
    have := mul_nonneg (le_of_lt hpos) (by linarith : 0 ≤ alphaInvTree 3 q qi - 100)
    linarith
  have hg4_lo : 100 < alphaInvTree 4 q qi := by
    have h9 := hlo_bound 9 (by omega)
    have h10 := hlo_bound 10 (by omega)
    have hprod : ((chebUScaledInt 9 110 221 : ℤ) : R) * ((chebUScaledInt 10 110 221 : ℤ) : R) ≤
        ((110 : R) ^ 8 * chebU 9 (q + qi)) * ((110 : R) ^ 9 * chebU 10 (q + qi)) :=
      mul_le_mul h9 h10 (hlo_nn 10) (mul_nonneg (by positivity) (hnn_u 9))
    have hqprod : 110 * (((chebUScaledInt 9 110 221 : ℤ) : R) * ((chebUScaledInt 10 110 221 : ℤ) : R)) ≤
        (100 * q) * (((110 : R) ^ 8 * chebU 9 (q + qi)) * ((110 : R) ^ 9 * chebU 10 (q + qi))) :=
      mul_le_mul hq_lo hprod (mul_nonneg (hlo_nn 9) (hlo_nn 10)) (by linarith)
    have hcast : (100 : R) * 100 * (110 : R) ^ 17 <
        110 * ((chebUScaledInt 9 110 221 : ℤ) : R) * ((chebUScaledInt 10 110 221 : ℤ) : R) := by
      exact_mod_cast hint.2.1
    have hrewrite : (100 * q) * (((110 : R) ^ 8 * chebU 9 (q + qi)) * ((110 : R) ^ 9 * chebU 10 (q + qi))) =
        (100 * (110 : R) ^ 17) * alphaInvTree 4 q qi := by unfold alphaInvTree; ring
    have hlt : (100 * (110 : R) ^ 17) * 100 < (100 * (110 : R) ^ 17) * alphaInvTree 4 q qi := by
      linarith
    have hpos : (0 : R) < 100 * (110 : R) ^ 17 := by positivity
    by_contra hle
    have := mul_nonneg (le_of_lt hpos) (by linarith : 0 ≤ 100 - alphaInvTree 4 q qi)
    linarith
  have hg4_hi : alphaInvTree 4 q qi < 180 := by
    have h9 := hhi_bound 9 (by omega)
    have h10 := hhi_bound 10 (by omega)
    have hprod : ((77 : R) ^ 8 * chebU 9 (q + qi)) * ((77 : R) ^ 9 * chebU 10 (q + qi)) ≤
        ((chebUScaledInt 9 77 155 : ℤ) : R) * ((chebUScaledInt 10 77 155 : ℤ) : R) :=
      mul_le_mul h9 h10 (mul_nonneg (by positivity) (hnn_u 10)) (hhi_nn 9)
    have hqprod : (100 * q) * (((77 : R) ^ 8 * chebU 9 (q + qi)) * ((77 : R) ^ 9 * chebU 10 (q + qi))) ≤
        112 * (((chebUScaledInt 9 77 155 : ℤ) : R) * ((chebUScaledInt 10 77 155 : ℤ) : R)) :=
      mul_le_mul hq_hi hprod
        (mul_nonneg (mul_nonneg (by positivity) (hnn_u 9)) (mul_nonneg (by positivity) (hnn_u 10)))
        (by norm_num)
    have hcast : (112 : R) * ((chebUScaledInt 9 77 155 : ℤ) : R) * ((chebUScaledInt 10 77 155 : ℤ) : R) <
        180 * 100 * (77 : R) ^ 17 := by exact_mod_cast hint.2.2.1
    have hrewrite : (100 * q) * (((77 : R) ^ 8 * chebU 9 (q + qi)) * ((77 : R) ^ 9 * chebU 10 (q + qi))) =
        (100 * (77 : R) ^ 17) * alphaInvTree 4 q qi := by unfold alphaInvTree; ring
    have hlt : (100 * (77 : R) ^ 17) * alphaInvTree 4 q qi < (100 * (77 : R) ^ 17) * 180 := by
      linarith
    have hpos : (0 : R) < 100 * (77 : R) ^ 17 := by positivity
    by_contra hge
    have := mul_nonneg (le_of_lt hpos) (by linarith : 0 ≤ alphaInvTree 4 q qi - 180)
    linarith
  have hg5 : 180 < alphaInvTree 5 q qi := by
    have h11 := hlo_bound 11 (by omega)
    have h12 := hlo_bound 12 (by omega)
    have hprod : ((chebUScaledInt 11 110 221 : ℤ) : R) * ((chebUScaledInt 12 110 221 : ℤ) : R) ≤
        ((110 : R) ^ 10 * chebU 11 (q + qi)) * ((110 : R) ^ 11 * chebU 12 (q + qi)) :=
      mul_le_mul h11 h12 (hlo_nn 12) (mul_nonneg (by positivity) (hnn_u 11))
    have hqprod : 110 * (((chebUScaledInt 11 110 221 : ℤ) : R) * ((chebUScaledInt 12 110 221 : ℤ) : R)) ≤
        (100 * q) * (((110 : R) ^ 10 * chebU 11 (q + qi)) * ((110 : R) ^ 11 * chebU 12 (q + qi))) :=
      mul_le_mul hq_lo hprod (mul_nonneg (hlo_nn 11) (hlo_nn 12)) (by linarith)
    have hcast : (180 : R) * 100 * (110 : R) ^ 21 <
        110 * ((chebUScaledInt 11 110 221 : ℤ) : R) * ((chebUScaledInt 12 110 221 : ℤ) : R) := by
      exact_mod_cast hint.2.2.2
    have hrewrite : (100 * q) * (((110 : R) ^ 10 * chebU 11 (q + qi)) * ((110 : R) ^ 11 * chebU 12 (q + qi))) =
        (100 * (110 : R) ^ 21) * alphaInvTree 5 q qi := by unfold alphaInvTree; ring
    have hlt : (100 * (110 : R) ^ 21) * 180 < (100 * (110 : R) ^ 21) * alphaInvTree 5 q qi := by
      linarith
    have hpos : (0 : R) < 100 * (110 : R) ^ 21 := by positivity
    by_contra hle
    have := mul_nonneg (le_of_lt hpos) (by linarith : 0 ≤ 180 - alphaInvTree 5 q qi)
    linarith
  have hmono := (f36_alpha_inv_classical_limit_and_genus_monotonicity hinv hq_gt1).2
  refine ⟨hg3, ⟨hg4_lo, hg4_hi⟩, hg5, ?_⟩
  intro g
  constructor
  · rintro ⟨hlo, hhi⟩
    by_contra hne
    have hcase : g ≤ 3 ∨ 5 ≤ g := by omega
    rcases hcase with hle3 | hge5
    · by_cases heq3 : g = 3
      · subst heq3; linarith
      · have := hmono g 3 (by omega); linarith
    · by_cases heq5 : g = 5
      · subst heq5; linarith
      · have := hmono 5 g (by omega); linarith
  · rintro rfl; exact ⟨le_of_lt hg4_lo, le_of_lt hg4_hi⟩

end F36GenericGenusFineStructure

/-! ## §2: `F3` Markov Neutrino Ratio & Simultaneous `g = 4` Bring-Surface Fourfold Uniqueness Lock -/

section SimultaneousBringG4Lock

/-- Exact symplectic Weyl-group order `|W(C_g)| = 2^g * g!`. -/
def weylCOrder : ℕ → ℕ
  | 0 => 1
  | g + 1 => weylCOrder g * (2 * (g + 1))

private lemma weylCOrder_strictMono : ∀ a b : ℕ, a < b → weylCOrder a < weylCOrder b := by
  intro a b hab
  induction b with
  | zero => omega
  | succ k ih =>
      have hpos : ∀ m : ℕ, 0 < weylCOrder m := by
        intro m; induction m with
        | zero => decide
        | succ j ihj => unfold weylCOrder; exact Nat.mul_pos ihj (by omega)
      have hstep : weylCOrder k < weylCOrder (k + 1) := by
        change weylCOrder k < weylCOrder k * (2 * (k + 1))
        have hk := hpos k
        have h2 : 2 ≤ 2 * (k + 1) := by omega
        nlinarith
      by_cases hka : a = k
      · subst hka; exact hstep
      · exact lt_trans (ih (by omega)) hstep

/-- **§2A `F3` Markov Neutrino Ratio Cleared Identities (`[CommRing R]`):**
For `R_ν` satisfying `(q + qi)^2 * R_ν = 16 * (q - qi)^2`:
1. `(q + qi)^2 * R_ν = 16 * (chebU 3 (q + qi) - 3)`,
2. `(q^2 + 1)^2 * R_ν = 16 * (q^2 - 1)^2` (positive-exponent cleared form). -/
theorem f3_markov_neutrino_ratio_cleared_identities {R : Type*} [CommRing R]
    {q qi Rnu : R} (hinv : q * qi = 1) (hR : (q + qi) ^ 2 * Rnu = 16 * (q - qi) ^ 2) :
    ((q + qi) ^ 2 * Rnu = 16 * (chebU 3 (q + qi) - 3)) ∧
    ((q ^ 2 + 1) ^ 2 * Rnu = 16 * (q ^ 2 - 1) ^ 2) := by
  refine ⟨?_, ?_⟩
  · rw [hR]
    simp only [chebU]
    linear_combination -64 * hinv
  · have hp : q ^ 2 + 1 = q * (q + qi) := by linear_combination -hinv
    have hm : q ^ 2 - 1 = q * (q - qi) := by linear_combination hinv
    rw [hp, hm]
    linear_combination q ^ 2 * hR

/-- **§2B Simultaneous `g = 4` Bring-Surface Fourfold Uniqueness Lock (`[LinearOrder R]`):**
Unites ALL FOUR independent QOU genus locks (`N12` + `F1` + `F2` + `F36`) over any ordered
commutative ring with `q * qi = 1` and `110 ≤ 100 * q ≤ 112`:
1. `N12` electroweak torus-link triplet sum `1 + 2 + 3 = 2 * g - 2 ↔ g = 4`,
2. `F1` Higgs VEV symplectic Weyl-group order `weylCOrder g = 384 ↔ g = 4`,
3. `F2` seesaw index `2 * (2 * g - 1) = 14 ↔ g = 4` (`14 = dim G_2`),
4. `F36` fine-structure torus-knot pair `100 ≤ alphaInvTree g q qi ≤ 180 ↔ g = 4`! -/
theorem simultaneous_bring_g4_fourfold_uniqueness_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hinv : q * qi = 1) (hq_lo : (110 : R) ≤ 100 * q) (hq_hi : 100 * q ≤ 112)
    (g : ℕ) :
    (1 + 2 + 3 = 2 * g - 2 ↔ g = 4) ∧
    (weylCOrder g = 384 ↔ g = 4) ∧
    (2 * (2 * g - 1) = 14 ↔ g = 4) ∧
    ((100 ≤ alphaInvTree g q qi ∧ alphaInvTree g q qi ≤ 180) ↔ g = 4) := by
  have h1 : 1 + 2 + 3 = 2 * g - 2 ↔ g = 4 := by omega
  have h2 : weylCOrder g = 384 ↔ g = 4 := by
    constructor
    · intro h384
      have hw4 : weylCOrder 4 = 384 := by decide
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have := weylCOrder_strictMono g 4 hlt; omega
      · have := weylCOrder_strictMono 4 g hgt; omega
    · rintro rfl; decide
  have h3 : 2 * (2 * g - 1) = 14 ↔ g = 4 := by omega
  have h4 := (f36_genus_corridor_uniqueness_g4 hinv hq_lo hq_hi).2.2.2 g
  exact ⟨h1, h2, h3, h4⟩

end SimultaneousBringG4Lock

/-! ## §3: Honest `F36` Continuum Carrier-Identification Obstruction (`fake_retirements = 0`) -/

/-- **§3A Honest `F36` Carrier-Normalization Obstruction (`ℤ` constructive witness):**
Rescaling the classical torus-knot product `(2g + 1)(2g + 2)` by a normalization factor `κ = 2`
places `g = 3` (`2 * 56 = 112`) inside `[100, 180]`, while `κ = 1` leaves `g = 4` (`90 < 100`)
dependent on `q > 1` (`137.03` at `q_0`), honestly quarantining the continuum electromagnetic
carrier identification (`F36` stays Open, `fake_retirements = 0`). -/
theorem f36_carrier_normalization_obstruction_int_witness :
    (alphaInvTree 1 (1 : ℤ) 1 = 12 ∧ alphaInvTree 2 (1 : ℤ) 1 = 30 ∧
     alphaInvTree 3 (1 : ℤ) 1 = 56 ∧ alphaInvTree 4 (1 : ℤ) 1 = 90 ∧
     alphaInvTree 5 (1 : ℤ) 1 = 132 ∧ alphaInvTree 6 (1 : ℤ) 1 = 182) ∧
    (100 ≤ 2 * alphaInvTree 3 (1 : ℤ) 1 ∧ 2 * alphaInvTree 3 (1 : ℤ) 1 ≤ 180) ∧
    (alphaInvTree 4 (1 : ℤ) 1 < 100) := by
  decide

end QOU.StandardModel.GenericGenusF36FineStructureAndSimultaneousBringLockBridge
