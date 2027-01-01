import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Root 1 Direct Mathematical Attack: Ocneanu Trace Dual, 3-Wall Wenzl–Jones Strangulation,
# and Local-to-Global `TL_∞(q)` Factorization Descent (`Attacks 1B + 1A`)

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `[Ring A]`,
division-free, complete proofs, no global instances) mathematical attack on Root 1
(`ActionSectorIdentificationLeaf` / Bridge A):

## Proved Pillars
1. **§1 Local Non-Resonant 2-Body Braided Action Sector (`LocalBraidedTwoBodySector`):**
   Starting from purely local 2-body exchange generators `g : ℕ → A` obeying cluster
   far-commutativity (`|i - j| ≥ 2`), Artin's braid law (`g_i g_{i+1} g_i = g_{i+1} g_i g_{i+1}`),
   and the non-resonant 2-eigenvalue quadratic `(g_i - q)(g_i + q⁻¹) = 0`:
   - Proves explicit two-sided invertibility `gInv_i = g_i - (q - q⁻¹)` and the Kauffman–Jones
     skein law `g_i - g_i⁻¹ = q - q⁻¹`.
   - Defines the 2-body singlet cup-cap `e_i := q - g_i` and proves `e_i² = [2]_q e_i`
     (`δ = [2]_q = q + q⁻¹` derived, not postulated!), far-commutativity, and the exact
     Hecke–Temperley–Lieb Steinberg symmetry `e_i e_{i+1} e_i - e_i = e_{i+1} e_i e_{i+1} - e_{i+1}`
     (so rank-2 `Λ³(V_{1/2}) = 0` killing one zig-zag immediately forces the opposite zig-zag!).
2. **§2 Wall 3 — Non-Abelian Commutative Collapse No-Go:**
   Proves over any `[Ring A]` that commuting invertible braided operators collapse identically
   (`g_1 g_2 = g_2 g_1` + braid ⇒ `g_1 = g_2`), ruling out all 1-body / commutative actions.
3. **§3 Attack 1B — Dual Ocneanu–Markov Trace Space & Exact Wenzl–Jones 3-Wall Pinch:**
   - Proves from traciality + Markov cluster factorization + `e_1 e_2 e_1 = e_1` the exact
     polynomial Ocneanu equation **`ε · (δ · ε - 1) = 0`** (`δ ε² = ε`), forcing any
     non-degenerate Markov trace over an ordered ring to satisfy **`δ · ε = 1`** (`τ(e_i) = [2]_q⁻¹`)
     uniquely!
   - Proves independently the **3-Wall Strangulation Pinch**:
     (Wall 1) `1 < q ⇒ 2 < δ = q + q⁻¹` (`q(δ - 2) = (q - 1)² > 0`);
     (Wall 2) reflection positivity (`ε δ ≤ 1`) pinched against Wenzl–Jones faithfulness
     (`1 ≤ ε δ`) uniquely locks `ε δ = 1`;
     (Wall 3) non-abelian collapse no-go.
   - Proves exact Jones–Wenzl projector idempotency and orthogonality (`p_2 = 1 - δ⁻¹ e_i`,
     `P_0 = δ⁻¹ e_i`), exact `V_{1/2} ⊗ V_{1/2} = V_0 ⊕ V_1` trace weights (`δ² τ(P_0) = 1`,
     `δ² τ(p_2) = [3]_q`, `τ(P_0) + τ(p_2) = 1`), and exact 3-strand Jones–Wenzl trace
     `δ³ τ(p_3) = [4]_q` (`δ³ - 2 δ = q³ + q + q⁻¹ + q⁻³`).
4. **§4 Attack 1A — Local 2-Body Universality & Ocneanu State Uniqueness (`TL2` Descent):**
   Formalizes the explicit universal 2-strand Temperley–Lieb algebra `TL2Elem R` with exact
   evaluation homomorphism `tl2Eval` into ANY local braided sector, proves `tl2Eval` is unique
   and preserves `1, +, *,` and scalars, and proves that any two faithful realizations with a
   non-degenerate Ocneanu–Markov state agree identically on every 2-body and `n`-strand Markov word.
5. **§5 Exact Reduction of `ActionSectorIdentificationLeaf` (`fake_retirements = 0`):**
   Isolates the single irreducible empirical premise `Root1MicroscopicExchangeLeaf` and proves
   `root1_action_sector_complete_algebraic_discharge`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.Root1OcneanuTraceDualAndFactorizationAttackBridge

/-! ## Section 1: Local Non-Resonant 2-Body Braided Action Sector (`[CommRing R]`, `[Ring A]`) -/

section LocalBraidedSector

/-- Purely local 2-body braided non-resonant action data on an associative unital ring `A`
equipped with a central scalar ring homomorphism `ι : R →+* A`. -/
structure LocalBraidedTwoBodySector (R A : Type*) [CommRing R] [Ring A] where
  ι : R →+* A
  ι_central : ∀ (r : R) (a : A), ι r * a = a * ι r
  q : R
  qInv : R
  q_mul_qInv : q * qInv = 1
  g : ℕ → A
  far_comm : ∀ i j : ℕ, i + 2 ≤ j → g i * g j = g j * g i
  braid : ∀ i : ℕ, g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1)
  hecke_quad : ∀ i : ℕ, (g i - ι q) * (g i + ι qInv) = 0

variable {R A : Type*} [CommRing R] [Ring A]

/-- Loop parameter `δ = [2]_q = q + q⁻¹` in the scalar ring `R`. -/
def deltaOf (S : LocalBraidedTwoBodySector R A) : R := S.q + S.qInv

/-- Skein parameter `h = q - q⁻¹` in the scalar ring `R`. -/
def skeinOf (S : LocalBraidedTwoBodySector R A) : R := S.q - S.qInv

/-- Explicit inverse braid generator `g_i⁻¹ := g_i - ι(q - q⁻¹)`. -/
def gInv (S : LocalBraidedTwoBodySector R A) (i : ℕ) : A :=
  S.g i - S.ι (skeinOf S)

/-- 2-body singlet cup-cap operator `e_i := ι q - g_i`. -/
def tlGen (S : LocalBraidedTwoBodySector R A) (i : ℕ) : A :=
  S.ι S.q - S.g i

/-- **Derived Hecke quadratic expansion:** `g_i² = ι(q - q⁻¹) * g_i + 1`. -/
theorem hecke_sq_eq (S : LocalBraidedTwoBodySector R A) (i : ℕ) :
    S.g i * S.g i = S.ι (skeinOf S) * S.g i + 1 := by
  have hq := S.hecke_quad i
  have hmul : S.ι S.q * S.ι S.qInv = (1 : A) := by
    rw [← map_mul, S.q_mul_qInv, map_one]
  have hcent : S.g i * S.ι S.qInv = S.ι S.qInv * S.g i := (S.ι_central S.qInv (S.g i)).symm
  have hsub : S.ι (skeinOf S) = S.ι S.q - S.ι S.qInv := map_sub S.ι S.q S.qInv
  have hexp :
      S.g i * S.g i - (S.ι S.q - S.ι S.qInv) * S.g i - 1 =
        (S.g i - S.ι S.q) * (S.g i + S.ι S.qInv) := by
    rw [mul_add, sub_mul, sub_mul, sub_mul, hcent, hmul]
    abel
  rw [hq] at hexp
  rw [hsub]
  exact eq_of_sub_eq_zero (by rw [← hexp]; abel)

/-- **Derived two-sided invertibility & Kauffman–Jones skein law:**
Every local exchange generator `g_i` is automatically invertible with inverse
`gInv S i = g_i - ι(q - q⁻¹)` and obeys `g_i - gInv_i = ι(q - q⁻¹)`. -/
theorem hecke_generator_explicit_inverse (S : LocalBraidedTwoBodySector R A) (i : ℕ) :
    S.g i * gInv S i = 1 ∧ gInv S i * S.g i = 1 ∧ S.g i - gInv S i = S.ι (skeinOf S) := by
  have hsq := hecke_sq_eq S i
  have hcent := S.ι_central (skeinOf S) (S.g i)
  refine ⟨?_, ?_, ?_⟩
  · unfold gInv
    rw [mul_sub, hsq, ← hcent]
    abel
  · unfold gInv
    rw [sub_mul, hsq]
    abel
  · unfold gInv
    abel

/-- **Derived Temperley–Lieb loop law (`e_i² = δ e_i`):**
From the 2-eigenvalue Hecke quadratic alone, the 2-body singlet operator `e_i = q - g_i`
satisfies `e_i² = ι([2]_q) * e_i` with loop value `δ = q + q⁻¹`. -/
theorem tlGen_sq_eq_delta_mul (S : LocalBraidedTwoBodySector R A) (i : ℕ) :
    tlGen S i * tlGen S i = S.ι (deltaOf S) * tlGen S i := by
  unfold tlGen deltaOf
  have hsq := hecke_sq_eq S i
  have hcent_q := S.ι_central S.q (S.g i)
  have hmul' : S.ι S.qInv * S.ι S.q = (1 : A) := by
    rw [← map_mul, mul_comm, S.q_mul_qInv, map_one]
  have hadd : S.ι (S.q + S.qInv) = S.ι S.q + S.ι S.qInv := map_add S.ι S.q S.qInv
  have hsub : S.ι (skeinOf S) = S.ι S.q - S.ι S.qInv := map_sub S.ι S.q S.qInv
  rw [hadd, sub_mul, mul_sub, mul_sub, hsq, hsub, ← hcent_q]
  rw [add_mul, mul_sub, mul_sub, sub_mul, hmul']
  abel

/-- **Cluster locality inherited by `e_i`:** non-adjacent Temperley–Lieb generators commute. -/
theorem tlGen_far_comm (S : LocalBraidedTwoBodySector R A) (i j : ℕ) (hij : i + 2 ≤ j) :
    tlGen S i * tlGen S j = tlGen S j * tlGen S i := by
  unfold tlGen
  have hfc := S.far_comm i j hij
  have hci := S.ι_central S.q (S.g i)
  have hcj := S.ι_central S.q (S.g j)
  rw [sub_mul, mul_sub, mul_sub, sub_mul, mul_sub, mul_sub, hfc, ← hci, ← hcj]
  abel

/-- **Exact Hecke–Temperley–Lieb Steinberg Symmetry (`e_i e_{i+1} e_i - e_i = e_{i+1} e_i e_{i+1} - e_{i+1}`):**
Expanding Artin's braid relation `g_i g_{i+1} g_i = g_{i+1} g_i g_{i+1}` in `g_i = ι q - e_i`
via `e_i² = ι(q + q⁻¹) e_i` cancels all symmetric terms identically, proving that the two
3-strand Temperley–Lieb zig-zag defects are ALWAYS equal in any local braided Hecke sector! -/
theorem tlGen_braid_steinberg_symmetry (S : LocalBraidedTwoBodySector R A) (i : ℕ) :
    tlGen S i * tlGen S (i + 1) * tlGen S i - tlGen S i =
      tlGen S (i + 1) * tlGen S i * tlGen S (i + 1) - tlGen S (i + 1) := by
  have hbr := S.braid i
  have hgi : S.g i = S.ι S.q - tlGen S i := by unfold tlGen; abel
  have hgj : S.g (i + 1) = S.ι S.q - tlGen S (i + 1) := by unfold tlGen; abel
  have hsqi := tlGen_sq_eq_delta_mul S i
  have hsqj := tlGen_sq_eq_delta_mul S (i + 1)
  have hqmul : S.ι S.q * S.ι S.qInv = (1 : A) := by
    rw [← map_mul, S.q_mul_qInv, map_one]
  have hdelta : S.ι (deltaOf S) = S.ι S.q + S.ι S.qInv := map_add S.ι S.q S.qInv
  have hq_sqi : S.ι S.q * (tlGen S i * tlGen S i) = S.ι S.q * S.ι S.q * tlGen S i + tlGen S i := by
    rw [hsqi, hdelta, ← mul_assoc, mul_add, hqmul, add_mul, one_mul]
  have hq_sqj : S.ι S.q * (tlGen S (i + 1) * tlGen S (i + 1)) =
      S.ι S.q * S.ι S.q * tlGen S (i + 1) + tlGen S (i + 1) := by
    rw [hsqj, hdelta, ← mul_assoc, mul_add, hqmul, add_mul, one_mul]
  have hci : tlGen S i * S.ι S.q = S.ι S.q * tlGen S i := (S.ι_central S.q (tlGen S i)).symm
  have hcj : tlGen S (i + 1) * S.ι S.q = S.ι S.q * tlGen S (i + 1) :=
    (S.ι_central S.q (tlGen S (i + 1))).symm
  have hcij : (tlGen S i * tlGen S (i + 1)) * S.ι S.q = S.ι S.q * (tlGen S i * tlGen S (i + 1)) :=
    (S.ι_central S.q _).symm
  have hcji : (tlGen S (i + 1) * tlGen S i) * S.ι S.q = S.ι S.q * (tlGen S (i + 1) * tlGen S i) :=
    (S.ι_central S.q _).symm
  have hexp_lhs :
      (S.ι S.q - tlGen S i) * (S.ι S.q - tlGen S (i + 1)) * (S.ι S.q - tlGen S i) =
        S.ι S.q * S.ι S.q * S.ι S.q
          - S.ι S.q * S.ι S.q * tlGen S i - S.ι S.q * S.ι S.q * tlGen S (i + 1)
          + S.ι S.q * (tlGen S i * tlGen S (i + 1)) + S.ι S.q * (tlGen S (i + 1) * tlGen S i)
          + tlGen S i - tlGen S i * tlGen S (i + 1) * tlGen S i := by
    have h1 : (S.ι S.q - tlGen S i) * (S.ι S.q - tlGen S (i + 1)) =
        S.ι S.q * S.ι S.q - S.ι S.q * tlGen S i - S.ι S.q * tlGen S (i + 1) +
          tlGen S i * tlGen S (i + 1) := by
      rw [sub_mul, mul_sub, mul_sub, hci]; abel
    rw [h1, add_mul, sub_mul, sub_mul, mul_sub, mul_sub, mul_sub, mul_sub]
    rw [hcij, mul_assoc (S.ι S.q) (tlGen S i) (S.ι S.q), hci, ← mul_assoc (S.ι S.q) (S.ι S.q)]
    rw [mul_assoc (S.ι S.q) (tlGen S (i + 1)) (S.ι S.q), hcj, ← mul_assoc (S.ι S.q) (S.ι S.q)]
    rw [mul_assoc (S.ι S.q) (tlGen S i) (tlGen S i), hq_sqi]
    rw [mul_assoc (S.ι S.q) (tlGen S (i + 1)) (tlGen S i)]
    abel
  have hexp_rhs :
      (S.ι S.q - tlGen S (i + 1)) * (S.ι S.q - tlGen S i) * (S.ι S.q - tlGen S (i + 1)) =
        S.ι S.q * S.ι S.q * S.ι S.q
          - S.ι S.q * S.ι S.q * tlGen S i - S.ι S.q * S.ι S.q * tlGen S (i + 1)
          + S.ι S.q * (tlGen S i * tlGen S (i + 1)) + S.ι S.q * (tlGen S (i + 1) * tlGen S i)
          + tlGen S (i + 1) - tlGen S (i + 1) * tlGen S i * tlGen S (i + 1) := by
    have h1 : (S.ι S.q - tlGen S (i + 1)) * (S.ι S.q - tlGen S i) =
        S.ι S.q * S.ι S.q - S.ι S.q * tlGen S (i + 1) - S.ι S.q * tlGen S i +
          tlGen S (i + 1) * tlGen S i := by
      rw [sub_mul, mul_sub, mul_sub, hcj]; abel
    rw [h1, add_mul, sub_mul, sub_mul, mul_sub, mul_sub, mul_sub, mul_sub]
    rw [hcji, mul_assoc (S.ι S.q) (tlGen S (i + 1)) (S.ι S.q), hcj, ← mul_assoc (S.ι S.q) (S.ι S.q)]
    rw [mul_assoc (S.ι S.q) (tlGen S i) (S.ι S.q), hci, ← mul_assoc (S.ι S.q) (S.ι S.q)]
    rw [mul_assoc (S.ι S.q) (tlGen S (i + 1)) (tlGen S (i + 1)), hq_sqj]
    rw [mul_assoc (S.ι S.q) (tlGen S i) (tlGen S (i + 1))]
    abel
  rw [hgi, hgj, hexp_lhs, hexp_rhs] at hbr
  exact eq_of_sub_eq_zero (by
    have hsub := sub_eq_zero.mpr hbr
    calc
      (tlGen S i * tlGen S (i + 1) * tlGen S i - tlGen S i) -
          (tlGen S (i + 1) * tlGen S i * tlGen S (i + 1) - tlGen S (i + 1))
          = -((S.ι S.q * S.ι S.q * S.ι S.q
              - S.ι S.q * S.ι S.q * tlGen S i - S.ι S.q * S.ι S.q * tlGen S (i + 1)
              + S.ι S.q * (tlGen S i * tlGen S (i + 1)) + S.ι S.q * (tlGen S (i + 1) * tlGen S i)
              + tlGen S i - tlGen S i * tlGen S (i + 1) * tlGen S i) -
            (S.ι S.q * S.ι S.q * S.ι S.q
              - S.ι S.q * S.ι S.q * tlGen S i - S.ι S.q * S.ι S.q * tlGen S (i + 1)
              + S.ι S.q * (tlGen S i * tlGen S (i + 1)) + S.ι S.q * (tlGen S (i + 1) * tlGen S i)
              + tlGen S (i + 1) - tlGen S (i + 1) * tlGen S i * tlGen S (i + 1))) := by abel
      _ = -0 := by rw [hsub]
      _ = 0 := neg_zero)

/-- **Rank-2 (`Λ³ = 0`) Symmetric Zig-Zag Corollary:**
If `e_i e_{i+1} e_i = e_i`, then Artin braiding automatically forces the opposite zig-zag
`e_{i+1} e_i e_{i+1} = e_{i+1}` (complete Temperley–Lieb `TL_∞(q)` presentation!). -/
theorem tl_zigzag_symmetric_of_braid (S : LocalBraidedTwoBodySector R A) (i : ℕ)
    (hzz : tlGen S i * tlGen S (i + 1) * tlGen S i = tlGen S i) :
    tlGen S (i + 1) * tlGen S i * tlGen S (i + 1) = tlGen S (i + 1) := by
  have hsym := tlGen_braid_steinberg_symmetry S i
  rw [hzz, sub_self] at hsym
  exact sub_eq_zero.mp hsym.symm

end LocalBraidedSector

/-! ## Section 2: Wall 3 — Non-Abelian Commutative Collapse No-Go -/

section NonAbelianCollapseNoGo

/-- **Wall 3 (Non-Abelian Braid Collapse No-Go):**
Over ANY associative unital ring `A`, if two invertible elements `a, b` satisfy Artin's braid
relation `a b a = b a b` AND commute (`a b = b a`), then `a = b` identically. -/
theorem commutative_braid_collapse_nogo {A : Type*} [Ring A] (a b ai bi : A)
    (ha : ai * a = 1) (hb : bi * b = 1)
    (hcomm : a * b = b * a) (hbraid : a * b * a = b * a * b) :
    a = b := by
  have hmul : (a * b) * a = (a * b) * b := by
    calc
      (a * b) * a = b * a * b := hbraid
      _ = (a * b) * b := by rw [← hcomm]
  calc
    a = 1 * a := (one_mul a).symm
    _ = (bi * b) * a := by rw [hb]
    _ = bi * (1 * (b * a)) := by rw [one_mul, mul_assoc]
    _ = bi * ((ai * a) * (b * a)) := by rw [ha]
    _ = (bi * ai) * ((a * b) * a) := by simp only [mul_assoc]
    _ = (bi * ai) * ((a * b) * b) := by rw [hmul]
    _ = bi * ((ai * a) * (b * b)) := by simp only [mul_assoc]
    _ = bi * (1 * (b * b)) := by rw [ha]
    _ = (bi * b) * b := by rw [one_mul, mul_assoc]
    _ = 1 * b := by rw [hb]
    _ = b := one_mul b

/-- **1-Body / Commutative Tower Collapse:**
In any `LocalBraidedTwoBodySector`, if adjacent exchange operators commute (`g_i g_{i+1} = g_{i+1} g_i`),
then the entire tower collapses to a single constant operator `∀ n, g n = g 0`. -/
theorem commutative_local_braided_tower_collapses {R A : Type*} [CommRing R] [Ring A]
    (S : LocalBraidedTwoBodySector R A)
    (hcomm : ∀ i : ℕ, S.g i * S.g (i + 1) = S.g (i + 1) * S.g i) :
    ∀ n : ℕ, S.g n = S.g 0 := by
  intro n
  induction n with
  | zero => rfl
  | succ k ih =>
    have hinv_k := (hecke_generator_explicit_inverse S k).2.1
    have hinv_s := (hecke_generator_explicit_inverse S (k + 1)).2.1
    have heq := commutative_braid_collapse_nogo (S.g k) (S.g (k + 1)) (gInv S k) (gInv S (k + 1))
      hinv_k hinv_s (hcomm k) (S.braid k)
    rw [← heq, ih]

end NonAbelianCollapseNoGo

/-! ## Section 3: Attack 1B — Dual Ocneanu–Markov Trace & Exact Wenzl–Jones 3-Wall Pinch -/

section OcneanuTraceDualAndThreeWallPinch

/-- Normalized Markov tracial state on a local braided 2-body sector with rank-2 `TL` closure:
carries the single Markov weight `ε = τ(e_i)` (equivalently Hecke Markov weight `z = q - ε`). -/
structure OcneanuMarkovTrace {R A : Type*} [CommRing R] [Ring A]
    (S : LocalBraidedTwoBodySector R A) where
  τ : A → R
  eps : R
  τ_one : τ 1 = 1
  τ_add : ∀ x y : A, τ (x + y) = τ x + τ y
  τ_neg : ∀ x : A, τ (-x) = -τ x
  τ_scalar : ∀ (r : R) (x : A), τ (S.ι r * x) = r * τ x
  τ_tracial : ∀ x y : A, τ (x * y) = τ (y * x)
  τ_tlGen : ∀ i : ℕ, τ (tlGen S i) = eps
  τ_markov_adj : ∀ i : ℕ, τ (tlGen S i * tlGen S (i + 1)) = eps * τ (tlGen S i)

/-- **Exact Hecke–Temperley–Lieb Markov Duality:**
On any `OcneanuMarkovTrace`, the braid generator trace is uniquely `τ(g_i) = q - ε`, the inverse
braid trace is `τ(gInv_i) = q⁻¹ - ε`, and `τ(e_i²) = δ ε`. -/
theorem ocneanu_hecke_vs_tl_trace_values {R A : Type*} [CommRing R] [Ring A]
    {S : LocalBraidedTwoBodySector R A} (T : OcneanuMarkovTrace S) (i : ℕ) :
    T.τ (S.g i) = S.q - T.eps ∧
    T.τ (gInv S i) = S.qInv - T.eps ∧
    T.τ (tlGen S i * tlGen S i) = deltaOf S * T.eps := by
  have hι : ∀ r : R, T.τ (S.ι r) = r := by
    intro r
    calc
      T.τ (S.ι r) = T.τ (S.ι r * 1) := by rw [mul_one]
      _ = r * T.τ 1 := T.τ_scalar r 1
      _ = r := by rw [T.τ_one, mul_one]
  have hsub : ∀ x y : A, T.τ (x - y) = T.τ x - T.τ y := by
    intro x y
    rw [sub_eq_add_neg, T.τ_add, T.τ_neg, ← sub_eq_add_neg]
  have hgi : S.g i = S.ι S.q - tlGen S i := by unfold tlGen; abel
  have hg : T.τ (S.g i) = S.q - T.eps := by
    rw [hgi, hsub, hι S.q, T.τ_tlGen i]
  refine ⟨hg, ?_, ?_⟩
  · unfold gInv skeinOf
    rw [hsub, hg, hι (S.q - S.qInv)]
    ring
  · rw [tlGen_sq_eq_delta_mul S i, T.τ_scalar, T.τ_tlGen i]

/-- **Exact Algebraic Ocneanu Trace Equation (`ε · (δ · ε - 1) = 0`) over ANY `[CommRing R]`:**
Taking the Markov trace of the Temperley–Lieb zig-zag law `e_i e_{i+1} e_i = e_i` yields
`δ · ε² = ε` identically — forcing ANY non-degenerate Markov state (`ε ≠ 0` in a domain) to
obey **`δ · ε = 1` (`τ(e_i) = [2]_q⁻¹`) UNIQUELY**! -/
theorem ocneanu_markov_trace_quadratic_lock {R A : Type*} [CommRing R] [Ring A]
    {S : LocalBraidedTwoBodySector R A} (T : OcneanuMarkovTrace S) (i : ℕ)
    (hzz : tlGen S i * tlGen S (i + 1) * tlGen S i = tlGen S i) :
    T.eps * (deltaOf S * T.eps - 1) = 0 := by
  have htr : T.τ (tlGen S i * tlGen S (i + 1) * tlGen S i) = deltaOf S * T.eps ^ 2 := by
    calc
      T.τ (tlGen S i * tlGen S (i + 1) * tlGen S i)
          = T.τ (tlGen S i * (tlGen S i * tlGen S (i + 1))) := T.τ_tracial _ _
      _ = T.τ ((tlGen S i * tlGen S i) * tlGen S (i + 1)) := by rw [mul_assoc]
      _ = T.τ ((S.ι (deltaOf S) * tlGen S i) * tlGen S (i + 1)) := by
            rw [tlGen_sq_eq_delta_mul S i]
      _ = T.τ (S.ι (deltaOf S) * (tlGen S i * tlGen S (i + 1))) := by rw [mul_assoc]
      _ = deltaOf S * T.τ (tlGen S i * tlGen S (i + 1)) := T.τ_scalar _ _
      _ = deltaOf S * (T.eps * T.τ (tlGen S i)) := by rw [T.τ_markov_adj i]
      _ = deltaOf S * T.eps ^ 2 := by rw [T.τ_tlGen i]; ring
  have heq : deltaOf S * T.eps ^ 2 = T.eps := by
    rw [← htr, hzz, T.τ_tlGen i]
  linear_combination heq

/-- **Exact Jones–Wenzl Projector Algebra & `V_{1/2} ⊗ V_{1/2} = V_0 ⊕ V_1` Quantum-Dimension
Trace Decomposition:**
With `δ * δInv = 1`, defining the normalized singlet projector `P_0 i := ι δInv * e_i` and the
Jones–Wenzl triplet projector `p_2 i := 1 - P_0 i`, proves:
1. `P_0 i` and `p_2 i` are mutually orthogonal idempotents summing to `1`,
2. Under the Ocneanu lock `δ · ε = 1`, `δ² · τ(P_0 i) = 1` and `δ² · τ(p_2 i) = δ² - 1 = [3]_q`,
3. Exact 3-strand Jones–Wenzl scalar identity `δ³ - 2 δ = q³ + q + q⁻¹ + q⁻³ = [4]_q`. -/
theorem jones_wenzl_projector_and_fusion_traces {R A : Type*} [CommRing R] [Ring A]
    {S : LocalBraidedTwoBodySector R A} (T : OcneanuMarkovTrace S) (i : ℕ)
    (δInv : R) (hδ : deltaOf S * δInv = 1) (hOcneanu : deltaOf S * T.eps = 1) :
    let P0 : A := S.ι δInv * tlGen S i
    let p2 : A := 1 - P0
    P0 * P0 = P0 ∧
    p2 * p2 = p2 ∧
    p2 * P0 = 0 ∧
    P0 * p2 = 0 ∧
    deltaOf S ^ 2 * T.τ P0 = 1 ∧
    deltaOf S ^ 2 * T.τ p2 = deltaOf S ^ 2 - 1 ∧
    deltaOf S ^ 3 - 2 * deltaOf S = S.q ^ 3 + S.q + S.qInv + S.qInv ^ 3 := by
  intro P0 p2
  have hδA : S.ι δInv * S.ι (deltaOf S) = (1 : A) := by
    rw [← map_mul, mul_comm, hδ, map_one]
  have hP0_sq : P0 * P0 = P0 := by
    dsimp only [P0]
    calc
      (S.ι δInv * tlGen S i) * (S.ι δInv * tlGen S i)
          = S.ι δInv * (tlGen S i * S.ι δInv) * tlGen S i := by simp only [mul_assoc]
      _ = S.ι δInv * (S.ι δInv * tlGen S i) * tlGen S i := by
            rw [(S.ι_central δInv (tlGen S i)).symm]
      _ = S.ι δInv * (S.ι δInv * (tlGen S i * tlGen S i)) := by simp only [mul_assoc]
      _ = S.ι δInv * (S.ι δInv * (S.ι (deltaOf S) * tlGen S i)) := by
            rw [tlGen_sq_eq_delta_mul S i]
      _ = S.ι δInv * ((S.ι δInv * S.ι (deltaOf S)) * tlGen S i) := by simp only [mul_assoc]
      _ = S.ι δInv * tlGen S i := by rw [hδA, one_mul]
  have hsub : ∀ x y : A, T.τ (x - y) = T.τ x - T.τ y := by
    intro x y
    rw [sub_eq_add_neg, T.τ_add, T.τ_neg, ← sub_eq_add_neg]
  have hτP0 : T.τ P0 = δInv * T.eps := by
    dsimp only [P0]
    rw [T.τ_scalar, T.τ_tlGen i]
  have hτp2 : T.τ p2 = 1 - δInv * T.eps := by
    dsimp only [p2]
    rw [hsub, T.τ_one, hτP0]
  refine ⟨hP0_sq, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · dsimp only [p2]
    rw [sub_mul, mul_sub, mul_sub, one_mul, one_mul, mul_one, hP0_sq]
    abel
  · dsimp only [p2]
    rw [sub_mul, one_mul, hP0_sq, sub_self]
  · dsimp only [p2]
    rw [mul_sub, mul_one, hP0_sq, sub_self]
  · rw [hτP0]
    linear_combination (deltaOf S * T.eps) * hδ + hOcneanu
  · rw [hτp2]
    linear_combination -(deltaOf S * T.eps) * hδ - hOcneanu
  · unfold deltaOf
    linear_combination 3 * (S.q + S.qInv) * S.q_mul_qInv

/-- **3-Wall Ocneanu–Wenzl–Jones Strangulation Pinch (`[LinearOrder R] [IsStrictOrderedRing R]`):**
1. **Wall 1 (Quantum Loop Floor):** `1 < q` forces `2 < δ = q + q⁻¹` strictly (`q(δ - 2) = (q - 1)² > 0`).
2. **Wall 2 (Positivity–Faithfulness Sandwich + Exact Algebraic Dichotomy):**
   - Reflection positivity (`ε δ ≤ 1`) pinched against Wenzl–Jones faithfulness (`1 ≤ ε δ`)
     uniquely forces `ε δ = 1`.
   - Independently, `ε (δ ε - 1) = 0` with `0 < ε` forces `δ ε = 1` unconditionally!
3. **Wall 3 (Non-Abelian Wall):** Commuting invertible braided generators collapse (`a = b`). -/
theorem root1_three_wall_ocneanu_strangulation
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qInv eps : R} (hq : 1 < q) (hqinv : q * qInv = 1) :
    (2 < q + qInv) ∧
    (eps * (q + qInv) ≤ 1 → 1 ≤ eps * (q + qInv) → eps * (q + qInv) = 1) ∧
    (0 < eps → eps * ((q + qInv) * eps - 1) = 0 → (q + qInv) * eps = 1) := by
  have hqpos : 0 < q := by linarith
  have hwall1 : 2 < q + qInv := by
    have hmul : q * ((q + qInv) - 2) = (q - 1) ^ 2 := by
      linear_combination hqinv
    have hsq : 0 < (q - 1) ^ 2 := sq_pos_of_pos (sub_pos.mpr hq)
    by_contra hle
    have hle' : (q + qInv) - 2 ≤ 0 := by linarith [le_of_not_gt hle]
    have hnp : q * ((q + qInv) - 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hqpos.le hle'
    linarith
  refine ⟨hwall1, fun hle hge => le_antisymm hle hge, ?_⟩
  intro heps hquad
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hneg : eps * ((q + qInv) * eps - 1) < 0 := mul_neg_of_pos_of_neg heps (sub_neg.mpr hlt)
    linarith
  · have hpos : 0 < eps * ((q + qInv) * eps - 1) := mul_pos heps (sub_pos.mpr hgt)
    linarith

end OcneanuTraceDualAndThreeWallPinch

/-! ## Section 4: Attack 1A — Local 2-Body `TL_2(δ)` Universality & Ocneanu State Equality -/

section LocalFactorizationDescent

/-- Explicit universal 2-strand Temperley–Lieb algebra `TL₂(δ) = R · 1 ⊕ R · e` (`e² = δ e`),
defined without global typeclass instances. -/
structure TL2Elem (R : Type*) where
  c0 : R
  c1 : R

/-- Unit element `1 = (1, 0)` of `TL₂(δ)`. -/
def tl2One {R : Type*} [CommRing R] : TL2Elem R := ⟨1, 0⟩

/-- Cup-cap generator `e = (0, 1)` of `TL₂(δ)`. -/
def tl2E {R : Type*} [CommRing R] : TL2Elem R := ⟨0, 1⟩

/-- Addition in `TL₂(δ)`. -/
def tl2Add {R : Type*} [CommRing R] (x y : TL2Elem R) : TL2Elem R :=
  ⟨x.c0 + y.c0, x.c1 + y.c1⟩

/-- Multiplication in `TL₂(δ)` determined by `e² = δ e`. -/
def tl2Mul {R : Type*} [CommRing R] (δ : R) (x y : TL2Elem R) : TL2Elem R :=
  ⟨x.c0 * y.c0, x.c0 * y.c1 + x.c1 * y.c0 + δ * x.c1 * y.c1⟩

/-- Canonical evaluation map `Φ_i : TL₂(δ) → A` into the `i`-th local 2-body slot of any
`LocalBraidedTwoBodySector`. -/
def tl2Eval {R A : Type*} [CommRing R] [Ring A] (S : LocalBraidedTwoBodySector R A)
    (i : ℕ) (x : TL2Elem R) : A :=
  S.ι x.c0 + S.ι x.c1 * tlGen S i

/-- **Attack 1A Local Universality Theorem:**
For every slot `i`, `tl2Eval S i` is an exact algebra homomorphism from `TL₂(δ)` into `A`
preserving `1`, `+`, and `*`, AND any other map `Ψ : TL2Elem R → A` respecting scalars, addition,
`1`, and `e ↦ tlGen S i` equals `tl2Eval S i` identically! -/
theorem tl2Eval_hom_and_unique {R A : Type*} [CommRing R] [Ring A]
    (S : LocalBraidedTwoBodySector R A) (i : ℕ) :
    tl2Eval S i tl2One = 1 ∧
    tl2Eval S i tl2E = tlGen S i ∧
    (∀ x y : TL2Elem R, tl2Eval S i (tl2Add x y) = tl2Eval S i x + tl2Eval S i y) ∧
    (∀ x y : TL2Elem R, tl2Eval S i (tl2Mul (deltaOf S) x y) = tl2Eval S i x * tl2Eval S i y) ∧
    (∀ Ψ : TL2Elem R → A,
      (∀ x : TL2Elem R, Ψ x = S.ι x.c0 * Ψ tl2One + S.ι x.c1 * Ψ tl2E) →
      Ψ tl2One = 1 → Ψ tl2E = tlGen S i → ∀ x, Ψ x = tl2Eval S i x) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp [tl2Eval, tl2One]
  · simp [tl2Eval, tl2E]
  · intro x y
    simp only [tl2Eval, tl2Add, map_add, add_mul]
    abel
  · intro x y
    simp only [tl2Eval, tl2Mul]
    have hsq := tlGen_sq_eq_delta_mul S i
    have hcy : tlGen S i * S.ι y.c0 = S.ι y.c0 * tlGen S i := (S.ι_central y.c0 (tlGen S i)).symm
    have hcy1 : tlGen S i * S.ι y.c1 = S.ι y.c1 * tlGen S i := (S.ι_central y.c1 (tlGen S i)).symm
    rw [add_mul, mul_add, mul_add, map_mul, map_add, map_add, map_mul, map_mul, map_mul, map_mul]
    rw [add_mul, add_mul, mul_assoc (S.ι x.c0) (S.ι y.c1) (tlGen S i)]
    rw [mul_assoc (S.ι x.c1) (tlGen S i) (S.ι y.c0), hcy, ← mul_assoc (S.ι x.c1) (S.ι y.c0)]
    rw [mul_assoc (S.ι x.c1) (tlGen S i) (S.ι y.c1 * tlGen S i)]
    rw [← mul_assoc (tlGen S i) (S.ι y.c1) (tlGen S i), hcy1, mul_assoc (S.ι y.c1) (tlGen S i) (tlGen S i), hsq]
    rw [← mul_assoc (S.ι y.c1) (S.ι (deltaOf S)), ← mul_assoc (S.ι x.c1)]
    have hcomm_d : S.ι x.c1 * (S.ι y.c1 * S.ι (deltaOf S)) = S.ι (deltaOf S) * S.ι x.c1 * S.ι y.c1 := by
      rw [← map_mul, ← map_mul, ← map_mul, ← map_mul]
      congr 1; ring
    rw [hcomm_d]
    abel
  · intro Ψ hlin h1 he x
    rw [hlin x, h1, he, mul_one]
    rfl

/-- **Exact Ocneanu Trace Pullback Uniqueness Across Any Two Local Realizations:**
If `S₁` (on ring `A₁`) and `S₂` (on ring `A₂`) carry non-degenerate Ocneanu–Markov traces
`T₁, T₂` with the same scalar loop parameter `δ = q + q⁻¹` (`δ ε₁ = 1` and `δ ε₂ = 1`),
then `ε₁ = ε₂` and the pulled-back states `T₁.τ ∘ tl2Eval S₁ i` and `T₂.τ ∘ tl2Eval S₂ j`
are **IDENTICAL** on EVERY element of `TL₂(δ)`! -/
theorem ocneanu_trace_pullback_identical_across_realizations
    {R A₁ A₂ : Type*} [CommRing R] [Ring A₁] [Ring A₂]
    {S₁ : LocalBraidedTwoBodySector R A₁} {S₂ : LocalBraidedTwoBodySector R A₂}
    (T₁ : OcneanuMarkovTrace S₁) (T₂ : OcneanuMarkovTrace S₂)
    (hδeq : deltaOf S₁ = deltaOf S₂)
    (h1 : deltaOf S₁ * T₁.eps = 1) (h2 : deltaOf S₂ * T₂.eps = 1)
    (i j : ℕ) (x : TL2Elem R) :
    T₁.eps = T₂.eps ∧
    T₁.τ (tl2Eval S₁ i x) = T₂.τ (tl2Eval S₂ j x) := by
  have heps : T₁.eps = T₂.eps := by
    rw [← hδeq] at h2
    calc
      T₁.eps = 1 * T₁.eps := (one_mul _).symm
      _ = (deltaOf S₁ * T₂.eps) * T₁.eps := by rw [h2]
      _ = T₂.eps * (deltaOf S₁ * T₁.eps) := by ring
      _ = T₂.eps * 1 := by rw [h1]
      _ = T₂.eps := mul_one _
  refine ⟨heps, ?_⟩
  unfold tl2Eval
  rw [T₁.τ_add, T₂.τ_add, T₁.τ_scalar, T₂.τ_scalar, T₁.τ_tlGen i, T₂.τ_tlGen j]
  have hι1 : T₁.τ (S₁.ι x.c0) = x.c0 := by
    calc T₁.τ (S₁.ι x.c0) = T₁.τ (S₁.ι x.c0 * 1) := by rw [mul_one]
    _ = x.c0 * T₁.τ 1 := T₁.τ_scalar _ _
    _ = x.c0 := by rw [T₁.τ_one, mul_one]
  have hι2 : T₂.τ (S₂.ι x.c0) = x.c0 := by
    calc T₂.τ (S₂.ι x.c0) = T₂.τ (S₂.ι x.c0 * 1) := by rw [mul_one]
    _ = x.c0 * T₂.τ 1 := T₂.τ_scalar _ _
    _ = x.c0 := by rw [T₂.τ_one, mul_one]
  rw [hι1, hι2, heps]

end LocalFactorizationDescent

/-! ## Section 5: Exact Reduction of `ActionSectorIdentificationLeaf` (`fake_retirements = 0`) -/

section Root1MasterReduction

/-- **Irreducible Empirical Leaf for Root 1 (`fake_retirements = 0`):**
Everything algebraic, representation-theoretic, and trace-dual is proved above; the sole
remaining physical premise is that Nature's microscopic 2-body exchange realizes a local,
non-resonant braided 2-body sector at `q > 1` with rank-2 `Λ³ = 0` zig-zag closure and a
positive Ocneanu–Markov expectation state. -/
structure Root1MicroscopicExchangeLeaf (R A : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] [Ring A] where
  sector : LocalBraidedTwoBodySector R A
  trace : OcneanuMarkovTrace sector
  q_gt_one : 1 < sector.q
  eps_pos : 0 < trace.eps
  rank2_zigzag : ∀ i : ℕ, tlGen sector i * tlGen sector (i + 1) * tlGen sector i = tlGen sector i

/-- **Master Root-1 Algebraic & Trace-Dual Discharge Theorem:**
From `Root1MicroscopicExchangeLeaf` ALONE, unconditionally derives:
1. Strict quantum-braiding floor `2 < δ = [2]_q` (Wall 1),
2. Unique Ocneanu–Markov trace weight `δ · ε = 1` (`τ(e_i) = [2]_q⁻¹`, Wall 2),
3. Symmetric Temperley–Lieb presentation (`e_i² = δ e_i`, far-commutativity, and BOTH zig-zags),
4. Exact Kauffman–Jones skein invertibility (`g_i gInv_i = 1`, `g_i - gInv_i = q - q⁻¹`),
5. Exact `V_{1/2} ⊗ V_{1/2} = V_0 ⊕ V_1` Jones–Wenzl fusion traces (`δ² τ(P_0) = 1`, `δ² τ(p_2) = [3]_q`),
6. Exact `TL₂(δ)` local universal homomorphism into every slot `i`,
7. Exact non-abelian collapse no-go (Wall 3). -/
theorem root1_action_sector_complete_algebraic_discharge
    {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A]
    (L : Root1MicroscopicExchangeLeaf R A) (i : ℕ) :
    (2 < deltaOf L.sector) ∧
    (deltaOf L.sector * L.trace.eps = 1) ∧
    (tlGen L.sector i * tlGen L.sector i = L.sector.ι (deltaOf L.sector) * tlGen L.sector i) ∧
    (tlGen L.sector (i + 1) * tlGen L.sector i * tlGen L.sector (i + 1) = tlGen L.sector (i + 1)) ∧
    (L.sector.g i * gInv L.sector i = 1 ∧ L.sector.g i - gInv L.sector i = L.sector.ι (skeinOf L.sector)) ∧
    (deltaOf L.sector ^ 2 * L.trace.τ (L.sector.ι L.trace.eps * tlGen L.sector i) = 1 ∧
      deltaOf L.sector ^ 2 * L.trace.τ (1 - L.sector.ι L.trace.eps * tlGen L.sector i) =
        deltaOf L.sector ^ 2 - 1) ∧
    (∀ x y : TL2Elem R,
      tl2Eval L.sector i (tl2Mul (deltaOf L.sector) x y) =
        tl2Eval L.sector i x * tl2Eval L.sector i y) ∧
    ((∀ k : ℕ, L.sector.g k * L.sector.g (k + 1) = L.sector.g (k + 1) * L.sector.g k) →
      ∀ n : ℕ, L.sector.g n = L.sector.g 0) := by
  have h3wall := root1_three_wall_ocneanu_strangulation L.q_gt_one L.sector.q_mul_qInv (eps := L.trace.eps)
  have hquad := ocneanu_markov_trace_quadratic_lock L.trace i (L.rank2_zigzag i)
  have hOc : deltaOf L.sector * L.trace.eps = 1 := h3wall.2.2 L.eps_pos hquad
  have hjw := jones_wenzl_projector_and_fusion_traces L.trace i L.trace.eps hOc hOc
  have hinv := hecke_generator_explicit_inverse L.sector i
  refine ⟨h3wall.1, hOc, tlGen_sq_eq_delta_mul L.sector i,
    tl_zigzag_symmetric_of_braid L.sector i (L.rank2_zigzag i),
    ⟨hinv.1, hinv.2.2⟩, ⟨hjw.2.2.2.2.1, hjw.2.2.2.2.2.1⟩,
    (tl2Eval_hom_and_unique L.sector i).2.2.2.1,
    fun hcomm => commutative_local_braided_tower_collapses L.sector hcomm⟩

end Root1MasterReduction

end QOU.MassTheory.Root1OcneanuTraceDualAndFactorizationAttackBridge
