import QOU.MassTheory.MTower.CableStabilisationWeightGeneral
import QOU.MassTheory.MTower.CableSymmetriserEq
import MathlibExt.QStep

/-!
# Square naturality, symmetriser lift, the scalar of `S * S`, and the word link (every `k`)

Pure algebra over a commutative ring `R` acting on a ring `A`; no ordering, no square root, no
division, no measured value.  Follows `CableStabilisationWeightGeneral.lean` (the weight
`tr (Z * C_k) = z^k q^(k(k-1)) tr Z`), whose `cabL_nat` is the *left* naturality
`g (l+j) * C = C * g j`.  Preregistration:
`computations/probes/colour_k_square_naturality/PREREGISTRATION.md`.

**Results** (`g : ℕ → A`, braid relation and far commutation; `C = cabL g n l`):

1. `cabL_square_nat` : `cabL g n l * g (n + j) = g j * cabL g n l` for `j + 2 ≤ l`; with
   `n = l = k` (`cabL_square`): `C * g (k+j) = g j * C` for `j + 2 ≤ k`.  Needs `cDesc_nat`.
2. `shift_sym`, `sym_cabL_lift` : `C * Sym (m+k) (k-1) = Sym m (k-1) * C` on a braided tower.
3. `sym_mul_self_scalar` : `Sym b n * Sym b n = symScalar q n • Sym b n`, where
   `symScalar q n = Π_{i=1}^{n} Σ_{j ≤ i} q^(2j)` (the `q²`-factorial of `k = n+1`);
   `symScalar_eq_qint` : `symScalar q n = q^C(n+1,2) · Π_{i<n} [i+2]` (balanced `[·]`, `q qi = 1`).
   The scalar is the `q²`-factorial `[k]!_{q²}`, i.e. `q^{k(k-1)/2} [k]!` in balanced integers;
   it is **not** the balanced `[k]!` itself (`k = 2`: `(1 + q g)² = (1 + q²)(1 + q g)`).
4. `tr_sym_cabL_sym` : `tr (y * S_A * C * S_B) = symScalar q (k-1) * z^k q^(k(k-1)) tr (y * S_A)`.
5. `probeWord_eq_cabL`, `probeWordRev_eq_cabL`, `probeNeg_mul_cabL` : the list word of the probe's
   `cable_word_k` (`probe_k.py`) is `cabL g k k`, in either composition order.

## Literature

* H. Wenzl, "On sequences of projections", C. R. Math. Rep. Acad. Sci. Canada 9 (1987) 5–9.
  Key `[wenzl1987]`.
* H. Wenzl, "Hecke algebras of type `A_n` and subfactors", Invent. Math. 92 (1988) 349–383.
  Key `[wenzl1988]`.
* A. K. Aiston and H. R. Morton, "Idempotents of Hecke algebras of type A", J. Knot Theory
  Ramifications 7 (1998) 463–487.  Key `[aiston-morton-1997]`.

-- Ref: [wenzl1988] https://doi.org/10.1007/BF01393699
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableStabilisation

open QStep (qIntSym)

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces
  QOU.MassTheory.MTower.CableSymmetriser QOU.MathlibExt.DisjointBlockTrace Finset

/-! ## 1. Square naturality -/

section Square

variable {A : Type*} [Ring A] (g : ℕ → A)
  (hbr : ∀ i, g (i + 1) * g i * g (i + 1) = g i * g (i + 1) * g i)
  (hfar : ∀ i j, i + 2 ≤ j → g j * g i = g i * g j)
include hbr hfar

/-- A descending layer shifts a generator one step *down* when it passes from the right:
`cDesc a len * g (a+i+1) = g (a+i) * cDesc a len` for `i + 2 ≤ len`. -/
theorem cDesc_nat (a : ℕ) : ∀ len i, i + 2 ≤ len →
    cDesc g a len * g (a + i + 1) = g (a + i) * cDesc g a len := by
  intro len
  induction len with
  | zero => intro i h; omega
  | succ len ih =>
    intro i h
    by_cases h2 : i + 2 ≤ len
    · have h1 : g (a + len) * g (a + i) = g (a + i) * g (a + len) :=
        hfar (a + i) (a + len) (by omega)
      calc cDesc g a (len + 1) * g (a + i + 1)
          = g (a + len) * (cDesc g a len * g (a + i + 1)) := by simp only [cDesc, mul_assoc]
        _ = g (a + len) * (g (a + i) * cDesc g a len) := by rw [ih i h2]
        _ = g (a + i) * (g (a + len) * cDesc g a len) := by rw [← mul_assoc, h1, mul_assoc]
        _ = g (a + i) * cDesc g a (len + 1) := by simp only [cDesc]
    · obtain rfl : len = i + 1 := by omega
      have hc : g (a + i + 1) * cDesc g a i = cDesc g a i * g (a + i + 1) :=
        comm_cDesc g hfar (a + i + 1) a i (by omega)
      have hb := hbr (a + i)
      calc cDesc g a (i + 1 + 1) * g (a + i + 1)
          = g (a + i + 1) * (g (a + i) * (cDesc g a i * g (a + i + 1))) := by
            simp only [cDesc, mul_assoc, Nat.add_assoc]
        _ = g (a + i + 1) * (g (a + i) * (g (a + i + 1) * cDesc g a i)) := by rw [← hc]
        _ = (g (a + i + 1) * g (a + i) * g (a + i + 1)) * cDesc g a i := by
            simp only [mul_assoc]
        _ = (g (a + i) * g (a + i + 1) * g (a + i)) * cDesc g a i := by rw [hb]
        _ = g (a + i) * cDesc g a (i + 1 + 1) := by
            simp only [cDesc, mul_assoc, Nat.add_assoc]

/-- **Square naturality, `n` strands across `l`:** the generators of the second block
(`n + j`, `j + 2 ≤ l`) slide through the cable to the first-block generators `j`. -/
theorem cabL_square_nat (n l : ℕ) : ∀ j, j + 2 ≤ l →
    cabL g n l * g (n + j) = g j * cabL g n l := by
  induction n with
  | zero => intro j _; simp [cabL]
  | succ n ih =>
    intro j hj
    calc cabL g (n + 1) l * g (n + 1 + j)
        = cabL g n l * (cDesc g n l * g (n + j + 1)) := by
          rw [show n + 1 + j = n + j + 1 by omega]; simp only [cabL, mul_assoc]
      _ = cabL g n l * (g (n + j) * cDesc g n l) := by rw [cDesc_nat g hbr hfar n l j hj]
      _ = (g j * cabL g n l) * cDesc g n l := by rw [← mul_assoc, ih j hj]
      _ = g j * cabL g (n + 1) l := by simp only [cabL, mul_assoc]

/-- **(1) Square naturality for the `k`-strand cable `C = cabL g k k`:**
`C * g (k + j) = g j * C` for `j + 2 ≤ k` (the other direction of `cabL_nat`). -/
theorem cabL_square (k : ℕ) (j : ℕ) (hj : j + 2 ≤ k) :
    cabL g k k * g (k + j) = g j * cabL g k k :=
  cabL_square_nat g hbr hfar k k j hj

end Square

/-! ## 2. The lift to the symmetriser -/

section Lift

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {T : MarkovTrace R A}

/-- A coset representative is carried across `C`. -/
theorem shift_asc (C : A) (s b n : ℕ)
    (hC : ∀ i, b ≤ i → i < b + n → C * T.g (i + s) = T.g i * C) :
    ∀ j, j ≤ n → C * asc T (b + s) j = asc T b j * C := by
  intro j
  induction j with
  | zero => intro _; rw [show asc T (b + s) 0 = 1 from rfl, show asc T b 0 = 1 from rfl]; simp
  | succ j ih =>
    intro hj
    have h1 : C * T.g (b + s + j) = T.g (b + j) * C := by
      rw [show b + s + j = b + j + s by omega]; exact hC (b + j) (by omega) (by omega)
    show C * (asc T (b + s) j * T.g (b + s + j)) = asc T b j * T.g (b + j) * C
    rw [← mul_assoc, ih (by omega), mul_assoc, h1, mul_assoc]

theorem shift_coset (q : R) (C : A) (s b k : ℕ)
    (hC : ∀ i, b ≤ i → i < b + k → C * T.g (i + s) = T.g i * C) :
    C * cosetSum T q (b + s) k = cosetSum T q b k * C := by
  unfold cosetSum
  rw [mul_sum, sum_mul]
  refine sum_congr rfl fun j hj => ?_
  have hj' := mem_range.1 hj
  rw [mul_smul_comm, shift_asc C s b k hC j (by omega), smul_mul_assoc]

/-- **(2) Lift to the symmetriser:** if `C * g (i+s) = g i * C` on the window `[b, b+n)`, then
`C * Sym (b+s) n = Sym b n * C`. -/
theorem shift_sym (q : R) (C : A) (s : ℕ) :
    ∀ n b, (∀ i, b ≤ i → i < b + n → C * T.g (i + s) = T.g i * C) →
      C * Sym T q (b + s) n = Sym T q b n * C := by
  intro n
  induction n with
  | zero => intro b _; rw [show Sym T q (b + s) 0 = 1 from rfl, show Sym T q b 0 = 1 from rfl]; simp
  | succ n ih =>
    intro b hC
    have e1 : Sym T q (b + s) (n + 1)
        = Sym T q (b + 1 + s) n * cosetSum T q (b + s) (n + 1) := by
      show Sym T q (b + s + 1) n * _ = _
      rw [show b + s + 1 = b + 1 + s by omega]
    have e2 : Sym T q b (n + 1) = Sym T q (b + 1) n * cosetSum T q b (n + 1) := rfl
    rw [e1, e2, ← mul_assoc,
      ih (b + 1) (fun i h1 h2 => hC i (by omega) (by omega)), mul_assoc,
      shift_coset q C s b (n + 1) hC, mul_assoc]

variable [BraidedTower T]

/-- **The `k = r+2` cable carries the symmetriser across:**
`C_k * Sym (m + k) (k-1) = Sym m (k-1) * C_k` (`k = r + 2`; `k = 1` is `Sym _ 0 = 1`). -/
theorem sym_cabL_lift (q : R) (m r : ℕ) :
    cabL (fun i => T.g (m + i)) (r + 2) (r + 2) * Sym T q (m + (r + 2)) (r + 1)
      = Sym T q m (r + 1) * cabL (fun i => T.g (m + i)) (r + 2) (r + 2) := by
  refine shift_sym q _ (r + 2) (r + 1) m (fun i h1 h2 => ?_)
  obtain ⟨j, rfl⟩ : ∃ j, i = m + j := ⟨i - m, by omega⟩
  have := cabL_square (fun i => T.g (m + i)) (fun i => BraidedTower.braid (m + i))
    (fun i j hij => BraidedTower.far (m + j) (m + i) (by omega)) (r + 2) j (by omega)
  have e : m + j + (r + 2) = m + (r + 2 + j) := by omega
  rw [e]; exact this

end Lift

/-! ## 3. The scalar in `S * S = μ S` -/

section Scalar

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {T : MarkovTrace R A}

/-- The coset-sum scalar `Σ_{j ≤ k} q^(2j)`. -/
def sigmaQ (q : R) (k : ℕ) : R := ∑ j ∈ range (k + 1), q ^ (2 * j)

/-- The scalar of `Sym b n * Sym b n`: `Π_{i=1}^{n} Σ_{j ≤ i} q^(2j)`. -/
def symScalar (q : R) : ℕ → R
  | 0 => 1
  | n + 1 => symScalar q n * sigmaQ q (n + 1)

theorem absorb_asc (S : A) (q : R) (w N b' : ℕ) (hb : w ≤ b')
    (hS : ∀ i, w ≤ i → i < w + N → S * T.g i = q • S) :
    ∀ j, b' + j ≤ w + N → S * asc T b' j = q ^ j • S := by
  intro j
  induction j with
  | zero => intro _; rw [show asc T b' 0 = 1 from rfl]; simp
  | succ j ih =>
    intro h
    show S * (asc T b' j * T.g (b' + j)) = _
    rw [← mul_assoc, ih (by omega), smul_mul_assoc, hS (b' + j) (by omega) (by omega),
      smul_smul, pow_succ]

theorem absorb_coset (S : A) (q : R) (w N b' k : ℕ) (hb : w ≤ b') (hk : b' + k ≤ w + N)
    (hS : ∀ i, w ≤ i → i < w + N → S * T.g i = q • S) :
    S * cosetSum T q b' k = sigmaQ q k • S := by
  unfold cosetSum sigmaQ
  rw [mul_sum, sum_smul]
  refine sum_congr rfl fun j hj => ?_
  have hj' := mem_range.1 hj
  rw [mul_smul_comm, absorb_asc S q w N b' hb hS j (by omega), smul_smul, two_mul, pow_add]

theorem absorb_sym (S : A) (q : R) (w N : ℕ)
    (hS : ∀ i, w ≤ i → i < w + N → S * T.g i = q • S) :
    ∀ n b', w ≤ b' → b' + n ≤ w + N → S * Sym T q b' n = symScalar q n • S := by
  intro n
  induction n with
  | zero => intro b' _ _; rw [show Sym T q b' 0 = 1 from rfl]; simp [symScalar]
  | succ n ih =>
    intro b' hb h
    have e : Sym T q b' (n + 1) = Sym T q (b' + 1) n * cosetSum T q b' (n + 1) := rfl
    rw [e, ← mul_assoc, ih (b' + 1) (by omega) (by omega), smul_mul_assoc,
      absorb_coset S q w N b' (n + 1) hb h hS, smul_smul]
    rfl

/-- **(3) `S * S = μ S` with the explicit scalar** (the `q²`-factorial of `k = n + 1`). -/
theorem sym_mul_self_scalar [BraidedTower T] (q h : R)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q) (b n : ℕ) :
    Sym T q b n * Sym T q b n = symScalar q n • Sym T q b n :=
  absorb_sym (Sym T q b n) q b n (fun i h1 h2 => sym_mul_g q h hq hqh n b i h1 h2) n b le_rfl
    le_rfl

/-- `Σ_{j ≤ n} q^(2j) = q^n [n+1]` (balanced `q`-integer, `q qi = 1`). -/
theorem sigmaQ_eq_qint (q qi : R) (hqq : q * qi = 1) :
    ∀ n, sigmaQ q n = q ^ n * qIntSym q qi (n + 1) := by
  intro n
  induction n with
  | zero => simp [sigmaQ, qIntSym]
  | succ n ih =>
    have e : sigmaQ q (n + 1) = sigmaQ q n + q ^ (2 * (n + 1)) := by
      unfold sigmaQ; rw [sum_range_succ _ (n + 1)]
    rw [e, ih, qint_succ q qi (n + 1)]
    have : q ^ (n + 1) * (q ^ (n + 1) + qi * qIntSym q qi (n + 1))
        = q ^ (2 * (n + 1)) + q ^ n * (q * qi) * qIntSym q qi (n + 1) := by ring
    rw [this, hqq]; ring

/-- `symScalar q n = q^C(n+1,2) · Π_{i<n} [i+2]`: for `k = n + 1` strands,
`q^{k(k-1)/2} [k]!` in balanced integers. -/
theorem symScalar_eq_qint (q qi : R) (hqq : q * qi = 1) :
    ∀ n, symScalar q n = q ^ ((n + 1).choose 2) * ∏ i ∈ range n, qIntSym q qi (i + 2) := by
  intro n
  induction n with
  | zero => simp [symScalar]
  | succ n ih =>
    have hc : (n + 2).choose 2 = (n + 1).choose 2 + (n + 1) := by
      have := Nat.choose_succ_succ (n + 1) 1
      rw [Nat.choose_one_right] at this
      exact this.trans (add_comm _ _)
    rw [symScalar, ih, sigmaQ_eq_qint q qi hqq (n + 1), hc, prod_range_succ, pow_add,
      pow_add]
    ring

end Scalar

/-! ## 4. The combination -/

section Combine

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- **(4) `tr (y · S_A · C_k · S_B)`, `k = r+2`:** `S_A = Sym m (k-1)`, `S_B = Sym (m+k) (k-1)`,
`y ∈ H (m+k-1)`:
`tr (y S_A C S_B) = μ_k · z^k q^(k(k-1)) · tr (y S_A)`, `μ_k = symScalar q (k-1)`. -/
theorem tr_sym_cabL_sym (T : MarkovTrace R A) [BraidedTower T] (m r : ℕ) (q qi : R)
    (hqq : q * qi = 1) (hq : ∀ k, T.g k * T.g k = (q - qi) • T.g k + 1)
    (y : A) (hy : y ∈ T.H (m + (r + 1))) :
    T.tr (y * Sym T q m (r + 1) * cabL (fun i => T.g (m + i)) (r + 2) (r + 2)
        * Sym T q (m + (r + 2)) (r + 1))
      = symScalar q (r + 1) * (T.z ^ (r + 2) * q ^ ((r + 2) * (r + 1))
          * T.tr (y * Sym T q m (r + 1))) := by
  have hqh : q * (q - qi) + 1 = q * q := by linear_combination (-1) * hqq
  have h1 : y * Sym T q m (r + 1) * cabL (fun i => T.g (m + i)) (r + 2) (r + 2)
        * Sym T q (m + (r + 2)) (r + 1)
      = symScalar q (r + 1) •
          (y * Sym T q m (r + 1) * cabL (fun i => T.g (m + i)) (r + 2) (r + 2)) := by
    rw [mul_assoc (y * Sym T q m (r + 1)), sym_cabL_lift q m r,
      show y * Sym T q m (r + 1) * (Sym T q m (r + 1) * cabL (fun i => T.g (m + i)) (r + 2)
        (r + 2)) = y * (Sym T q m (r + 1) * Sym T q m (r + 1))
          * cabL (fun i => T.g (m + i)) (r + 2) (r + 2) by simp only [mul_assoc],
      sym_mul_self_scalar q (q - qi) hq hqh m (r + 1), mul_smul_comm, smul_mul_assoc]
  rw [h1, map_smul, tr_sym_cabL_square T m r q qi hqq hq y hy, smul_eq_mul]

end Combine

/-! ## 5. The word link to the probe's `cable_word_k` -/

section Word

variable {A : Type*} [Ring A]

/-- The index list of `probe_k.cable_word_k(1, k, +1)` (0-based): for `a = k-1, …, 0`,
for `s = 0, …, k-1`, the letter `a + s`. -/
def probeIdx (k : ℕ) : List ℕ :=
  (List.range k).reverse.flatMap (fun a => (List.range k).map (fun s => a + s))

/-- The probe word read as a product in list order. -/
def probeWord (g : ℕ → A) (k : ℕ) : A := ((probeIdx k).map g).prod

/-- The probe word read as a product in reverse list order. -/
def probeWordRev (g : ℕ → A) (k : ℕ) : A := (((probeIdx k).reverse).map g).prod

/-- The negative-sign probe word `[-g for g in reversed(w)]`, with inverse letters `ginv`. -/
def probeNeg (ginv : ℕ → A) (k : ℕ) : A := (((probeIdx k).reverse).map ginv).prod

theorem prod_range_cAsc (g : ℕ → A) (a : ℕ) :
    ∀ r, (((List.range r).map (fun s => a + s)).map g).prod = cAsc g a r := by
  intro r
  induction r with
  | zero => simp [cAsc]
  | succ r ih =>
    rw [List.range_succ, List.map_append, List.map_append, List.prod_append, ih]
    simp [cAsc]

theorem prod_range_cDesc (g : ℕ → A) (a : ℕ) :
    ∀ r, ((((List.range r).reverse).map (fun s => a + s)).map g).prod = cDesc g a r := by
  intro r
  induction r with
  | zero => simp [cDesc]
  | succ r ih =>
    rw [List.range_succ, List.reverse_append]
    simp only [List.reverse_singleton, List.singleton_append, List.map_cons, List.prod_cons, ih]
    rfl

/-- Layers `a = n-1, …, 0` of ascending words, as a product in list order, equal `cabL g k n`
(far commutation only). -/
theorem prod_layers_asc (g : ℕ → A) (k : ℕ)
    (hfar : ∀ i j, i + 2 ≤ j → g j * g i = g i * g j) :
    ∀ n, ((((List.range n).reverse).flatMap
        (fun a => (List.range k).map (fun s => a + s))).map g).prod = cabL g k n := by
  intro n
  induction n with
  | zero => simp [cabL_zero_right]
  | succ n ih =>
    rw [List.range_succ, List.reverse_append]
    simp only [List.reverse_singleton, List.singleton_append, List.flatMap_cons, List.map_append,
      List.prod_append, ih, prod_range_cAsc]
    exact (cabL_succ_right g hfar n k).symm

/-- **(5) The probe's word is the descending Lean word, as a braid:** for every `k`,
`probeWord g k = cabL g k k` (list order). Needs only the far commutations. -/
theorem probeWord_eq_cabL (g : ℕ → A) (hfar : ∀ i j, i + 2 ≤ j → g j * g i = g i * g j)
    (k : ℕ) : probeWord g k = cabL g k k :=
  prod_layers_asc g k hfar k

/-- The reverse list order gives `cabL g k k` by definition (descending layers), with no
hypothesis at all. -/
theorem probeWordRev_eq_cabL (g : ℕ → A) (k : ℕ) : probeWordRev g k = cabL g k k := by
  have key : ∀ n, ((((List.range n).flatMap
      (fun a => ((List.range k).reverse).map (fun s => a + s))).map g).prod) = cabL g n k := by
    intro n
    induction n with
    | zero => simp [cabL]
    | succ n ih =>
      rw [List.range_succ, List.flatMap_append]
      simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil, List.map_append,
        List.prod_append, ih, prod_range_cDesc]
      rfl
  have hrev : ∀ n, ((((List.range n).reverse).flatMap
      (fun a => (List.range k).map (fun s => a + s)))).reverse
        = (List.range n).flatMap (fun a => ((List.range k).reverse).map (fun s => a + s)) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [List.range_succ, List.reverse_append]
      simp only [List.reverse_singleton, List.singleton_append, List.flatMap_cons,
        List.reverse_append, ih, List.flatMap_append, List.flatMap_nil, List.append_nil,
        List.map_reverse]
  unfold probeWordRev probeIdx
  rw [hrev k, key k]

theorem list_inv_mul (g ginv : ℕ → A) (h : ∀ i, ginv i * g i = 1) :
    ∀ l : List ℕ, ((l.reverse).map ginv).prod * (l.map g).prod = 1 := by
  intro l
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.reverse_cons, List.map_append, List.prod_append, List.map_cons,
      List.map_nil, List.prod_cons, List.prod_nil, mul_one]
    calc ((l.reverse).map ginv).prod * ginv a * (g a * (l.map g).prod)
        = ((l.reverse).map ginv).prod * (ginv a * g a) * (l.map g).prod := by
          simp only [mul_assoc]
      _ = 1 := by rw [h a, mul_one]; exact ih

theorem list_mul_inv (g ginv : ℕ → A) (h : ∀ i, g i * ginv i = 1) :
    ∀ l : List ℕ, (l.map g).prod * ((l.reverse).map ginv).prod = 1 := by
  intro l
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.reverse_cons, List.map_append, List.prod_append, List.map_cons,
      List.map_nil, List.prod_cons, List.prod_nil, mul_one]
    calc g a * (l.map g).prod * (((l.reverse).map ginv).prod * ginv a)
        = g a * ((l.map g).prod * ((l.reverse).map ginv).prod) * ginv a := by
          simp only [mul_assoc]
      _ = 1 := by rw [ih, mul_one]; exact h a

/-- The negative-sign probe word is the two-sided inverse of the cable word. -/
theorem probeNeg_mul_cabL (g ginv : ℕ → A) (hfar : ∀ i j, i + 2 ≤ j → g j * g i = g i * g j)
    (hl : ∀ i, ginv i * g i = 1) (hr : ∀ i, g i * ginv i = 1) (k : ℕ) :
    probeNeg ginv k * cabL g k k = 1 ∧ cabL g k k * probeNeg ginv k = 1 := by
  rw [← probeWord_eq_cabL g hfar k]
  exact ⟨list_inv_mul g ginv hl _, list_mul_inv g ginv hr _⟩

end Word

end QOU.MassTheory.MTower.CableStabilisation
