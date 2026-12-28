import MathlibExt.ConsecutiveWord
import HeckeTemperleyLieb.OcneanuTrace
import HeckeTemperleyLieb.HeckeSandwichReduces
import QOU.MassTheory.MTower.CableStabilisationWeight
import QOU.MassTheory.MTower.CableSymmetriser

/-!
# Markov stabilisation weight of a `k`-strand cable, every `k` (ring-first)

Pure algebra over a commutative ring `R` acting on a ring `A`; no ordering, no square root, no
division, no measured value. This generalises `CableStabilisationWeight.lean` (`k = 2`) and
`CableStabilisationWeightK3.lean` / `CableStabilisationWeightK3Neg.lean` (`k = 3`) to every `k`.

Setting: a Markov trace `T` on a braided tower, a family of consecutive generators
`g i = T.g (m + i)` (`i = 0, 1, …`), a scalar `q`, and the stabilisation parameter `T.z`.

* `desc g a len = g (a+len-1) ⋯ g a` (a descending layer), `asc g a r = g a ⋯ g (a+r-1)`.
* `cabL g n l = Π_{j<n} desc g j l` : the `n` descending layers `g(j+l-1) ⋯ g j`, `j = 0 … n-1`
  (the positive permutation braid carrying `n` strands across `l` strands).  For `n = l = k` this
  is the `k`-strand cable word of the `k = 2` (`g1 g0 g2 g1`) and `k = 3`
  (`(g2 g1 g0)(g3 g2 g1)(g4 g3 g2)`) files, in 0-based indexing.

**Results** (only the braid relation, far commutation, cyclicity of `tr`, Markov stabilisation and
absorption of an element `Z` are used; the quadratic relation is not needed for the core).

* `cabL_succ_right` : `cabL g n (l+1) = asc g l n * cabL g n l`.
* `cabL_nat` : `g (l+j) * cabL g n l = cabL g n l * g j`  for `j + 2 ≤ n`.
* **`tr_cabL_absorbed`** : if `Z ∈ H (m+n')` absorbs `g 0 … g (n'-1)` (`Z * g i = q • Z`) then
  `tr (Z * cabL g (n'+1) l) = z^l * q^(l*n') * tr Z`.  With `l = n'+1 = k`:
  `tr (Z * C_k) = z^k * q^(k(k-1)) * tr Z`, for every `k`.
* `tr_cabL_absorbed_inv` : the inverse-generator analogue, `zinv^l * qi^(l*n')`.

## Literature

* H. Wenzl, "On sequences of projections", C. R. Math. Rep. Acad. Sci. Canada 9 (1987) 5–9, and
  "Hecke algebras of type `A_n` and subfactors", Invent. Math. 92 (1988) 349–383. Keys `[wenzl1987]`,
  `[wenzl1988]`.
* A. K. Aiston and H. R. Morton, "Idempotents of Hecke algebras of type A", J. Knot Theory Ramifications
  7 (1998) 463–487. Key `[aiston-morton-1997]`.
* C. Kassel and V. Turaev, *Braid Groups*, GTM 247 (2008), chapter 4. Key `[kassel2008]`.

-- Ref: [wenzl1988] https://doi.org/10.1007/BF01393699
-- Ref: [kassel2008]
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableStabilisation

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces
open ConsecutiveWord (asc desc)

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-! ## Words -/

/-- The `n` descending layers, each of length `l`: `Π_{j<n} g (j+l-1) ⋯ g j`. -/
def cabL (g : ℕ → A) : ℕ → ℕ → A
  | 0, _ => 1
  | n + 1, l => cabL g n l * desc g n l

theorem cabL_zero_right (g : ℕ → A) : ∀ n, cabL g n 0 = 1
  | 0 => rfl
  | n + 1 => by simp [cabL, desc, cabL_zero_right g n]

/-! ## Commutation lemmas -/

section Comm

variable (g : ℕ → A) (hfar : ∀ i j, i + 2 ≤ j → g j * g i = g i * g j)
include hfar

theorem comm_cDesc (p a len : ℕ) (h : a + len + 1 ≤ p) :
    g p * desc g a len = desc g a len * g p :=
  ConsecutiveWord.commute_desc fun i _ hi => hfar i p (by omega)

theorem comm_cabL (l p : ℕ) :
    ∀ n, n + l ≤ p → g p * cabL g n l = cabL g n l * g p := by
  intro n
  induction n with
  | zero => intro _; simp [cabL]
  | succ n ih =>
    intro h
    calc g p * cabL g (n + 1) l = (g p * cabL g n l) * desc g n l := by
          simp only [cabL, mul_assoc]
      _ = cabL g n l * (g p * desc g n l) := by rw [ih (by omega), mul_assoc]
      _ = cabL g n l * (desc g n l * g p) := by
          rw [comm_cDesc g hfar p n l (by omega)]
      _ = cabL g (n + 1) l * g p := by simp only [cabL, mul_assoc]

end Comm

/-! ## The recursion on the cable length, and the naturality of the cable -/

section Nat

variable (g : ℕ → A) (hbr : ∀ i, g (i + 1) * g i * g (i + 1) = g i * g (i + 1) * g i)
  (hfar : ∀ i j, i + 2 ≤ j → g j * g i = g i * g j)
include hbr hfar

omit hbr in
/-- `cabL g n (l+1) = (g l ⋯ g (l+n-1)) * cabL g n l`. -/
theorem cabL_succ_right (l : ℕ) : ∀ n, cabL g n (l + 1) = asc g l n * cabL g n l := by
  intro n
  induction n with
  | zero => simp [cabL, asc]
  | succ n ih =>
    have hc := comm_cabL g hfar l (l + n) n (by omega)
    calc cabL g (n + 1) (l + 1) = cabL g n (l + 1) * (g (n + l) * desc g n l) := by
          simp only [cabL, desc]
      _ = asc g l n * cabL g n l * (g (n + l) * desc g n l) := by rw [ih]
      _ = asc g l n * (cabL g n l * g (l + n)) * desc g n l := by
          rw [Nat.add_comm n l]; simp only [mul_assoc]
      _ = asc g l n * (g (l + n) * cabL g n l) * desc g n l := by rw [hc]
      _ = asc g l (n + 1) * cabL g (n + 1) l := by
          simp only [asc, cabL, mul_assoc]

/-- A generator one step up moves past an ascending word. -/
theorem cAsc_nat (p n i : ℕ) (h : i + 2 ≤ n) :
    g (p + i + 1) * asc g p n = asc g p n * g (p + i) :=
  ConsecutiveWord.gen_mul_asc (Nat.le_add_right p i) (by omega) (hbr (p + i)).symm
    (fun j _ hj => hfar j (p + i + 1) (by omega)) fun j hj _ => (hfar (p + i) j hj).symm

/-- **Naturality of the cable:** `g (l+j) * cabL g n l = cabL g n l * g j` for `j + 2 ≤ n`. -/
theorem cabL_nat (n : ℕ) : ∀ l j, j + 2 ≤ n →
    g (l + j) * cabL g n l = cabL g n l * g j := by
  intro l
  induction l with
  | zero => intro j _; simp [cabL_zero_right]
  | succ l ih =>
    intro j hj
    calc g (l + 1 + j) * cabL g n (l + 1)
        = (g (l + j + 1) * asc g l n) * cabL g n l := by
          rw [cabL_succ_right g hfar l n, Nat.add_right_comm, mul_assoc]
      _ = (asc g l n * g (l + j)) * cabL g n l := by
          rw [cAsc_nat g hbr hfar l n j hj]
      _ = asc g l n * (cabL g n l * g j) := by rw [mul_assoc, ih j hj]
      _ = cabL g n (l + 1) * g j := by
          rw [cabL_succ_right g hfar l n, mul_assoc]

/-- An ascending word on shifted generators passes the cable. -/
theorem cAsc_cabL (n l s r : ℕ) (h : s + r + 1 ≤ n) :
    asc g (l + s) r * cabL g n l = cabL g n l * asc g s r := by
  rw [← ConsecutiveWord.asc_shift]
  exact (ConsecutiveWord.mul_asc_of_semiconj fun i _ hi =>
    (cabL_nat g hbr hfar n l i (by omega)).symm).symm

end Nat

/-! ## Membership in the tower -/

section Mem

variable (T : MarkovTrace R A) (m : ℕ) (g : ℕ → A) (hg : ∀ i, g i ∈ T.H (m + i + 1))
include hg

theorem mem_cDesc (a len N : ℕ) (h : a + len ≤ N) : desc g a len ∈ T.H (m + N) :=
  ConsecutiveWord.desc_mem fun i _ _ => T.H_mono (by omega : m + i + 1 ≤ m + N) (hg i)

theorem mem_cAsc (a r N : ℕ) (h : a + r ≤ N) : asc g a r ∈ T.H (m + N) :=
  ConsecutiveWord.asc_mem fun i _ _ => T.H_mono (by omega : m + i + 1 ≤ m + N) (hg i)

theorem mem_cabL (l : ℕ) : ∀ n N, (∀ j < n, j + l ≤ N) → cabL g n l ∈ T.H (m + N) := by
  intro n
  induction n with
  | zero => intro N _; exact Subalgebra.one_mem _
  | succ n ih =>
    intro N h
    exact Subalgebra.mul_mem _ (ih N (fun j hj => h j (by omega)))
      (mem_cDesc T m g hg n l N (h n (by omega)))

end Mem

/-! ## Words in the absorbed generators -/

/-- Words `g i₁ g i₂ ⋯` in the generators `g 0 … g (n'-1)`, with their length. -/
inductive QWord (g : ℕ → A) (n' : ℕ) : A → ℕ → Prop
  | one : QWord g n' 1 0
  | cons (i : ℕ) (hi : i < n') {u : A} {d : ℕ} : QWord g n' u d → QWord g n' (g i * u) (d + 1)

theorem QWord.mem (T : MarkovTrace R A) (m : ℕ) (g : ℕ → A)
    (hg : ∀ i, g i ∈ T.H (m + i + 1)) {n' : ℕ} {u : A} {d : ℕ} (h : QWord g n' u d) :
    u ∈ T.H (m + n') := by
  induction h with
  | one => exact Subalgebra.one_mem _
  | cons i hi _ ih =>
    exact Subalgebra.mul_mem _ (T.H_mono (by omega : m + i + 1 ≤ m + n') (hg i)) ih

theorem QWord.cAsc_mul (g : ℕ → A) (n' : ℕ) (s : ℕ) :
    ∀ r (u : A) (d : ℕ), s + r ≤ n' → QWord g n' u d → QWord g n' (asc g s r * u) (r + d) := by
  intro r
  induction r with
  | zero => intro u d _ hu; simpa [asc] using hu
  | succ r ih =>
    intro u d h hu
    have := ih (g (s + r) * u) (d + 1) (by omega) (QWord.cons (s + r) (by omega) hu)
    have e : asc g s (r + 1) * u = asc g s r * (g (s + r) * u) := by
      simp only [asc, mul_assoc]
    rw [e, show r + 1 + d = r + (d + 1) by omega]
    exact this

theorem tr_absorbed_word (T : MarkovTrace R A) (g : ℕ → A) (q : R) (n' : ℕ) (Z : A)
    (hZa : ∀ i < n', Z * g i = q • Z) {u : A} {d : ℕ} (h : QWord g n' u d) :
    T.tr (Z * u) = q ^ d * T.tr Z := by
  induction h with
  | one => simp
  | @cons i hi u d _ ih =>
    have : Z * (g i * u) = q • (Z * u) := by rw [← mul_assoc, hZa i hi, smul_mul_assoc]
    rw [this, map_smul, ih, smul_eq_mul, pow_succ]
    ring

/-! ## The core theorem -/

/-- **Stabilisation weight of the cable, every size.**  Let `Z ∈ H (m+n')` absorb the generators
`g 0 … g (n'-1)` (`Z * g i = q • Z`), and `u` be a word in them of length `d`.  Then
`tr (Z * cabL g (n'+1) l * u) = z^l * q^(l*n') * q^d * tr Z`. -/
theorem tr_cabL_word (T : MarkovTrace R A) (m : ℕ) (g : ℕ → A) (q : R)
    (hg : ∀ i, g i ∈ T.H (m + i + 1))
    (hM : ∀ i, ∀ x ∈ T.H (m + i), T.tr (x * g i) = T.z * T.tr x)
    (hbr : ∀ i, g (i + 1) * g i * g (i + 1) = g i * g (i + 1) * g i)
    (hfar : ∀ i j, i + 2 ≤ j → g j * g i = g i * g j)
    (n' : ℕ) (Z : A) (hZ : Z ∈ T.H (m + n')) (hZa : ∀ i < n', Z * g i = q • Z) :
    ∀ (l : ℕ) (u : A) (d : ℕ), QWord g n' u d →
      T.tr (Z * cabL g (n' + 1) l * u) = T.z ^ l * q ^ (l * n') * q ^ d * T.tr Z := by
  intro l
  induction l with
  | zero =>
    intro u d hu
    rw [cabL_zero_right, mul_one, tr_absorbed_word T g q n' Z hZa hu]
    simp
  | succ l ih =>
    intro u d hu
    have hle : T.H (m + n') ≤ T.H (m + (l + n')) := T.H_mono (by omega)
    have hZ' : Z ∈ T.H (m + (l + n')) := hle hZ
    have hAs : asc g l n' ∈ T.H (m + (l + n')) := mem_cAsc T m g hg l n' (l + n') le_rfl
    have hQ : cabL g (n' + 1) l ∈ T.H (m + (l + n')) :=
      mem_cabL T m g hg l (n' + 1) (l + n') (fun j hj => by omega)
    have hu' : u ∈ T.H (m + (l + n')) := hle (hu.mem T m g hg)
    have hshape : Z * cabL g (n' + 1) (l + 1) * u
        = (Z * asc g l n') * g (l + n') * (cabL g (n' + 1) l * u) := by
      rw [cabL_succ_right g hfar l (n' + 1)]
      simp only [asc, mul_assoc]
    rw [hshape]
    have hmem : (cabL g (n' + 1) l * u) * (Z * asc g l n') ∈ T.H (m + (l + n')) :=
      Subalgebra.mul_mem _ (Subalgebra.mul_mem _ hQ hu') (Subalgebra.mul_mem _ hZ' hAs)
    have hs1 : T.tr ((Z * asc g l n') * g (l + n') * (cabL g (n' + 1) l * u))
        = T.z * T.tr ((Z * asc g l n') * (cabL g (n' + 1) l * u)) := by
      rw [T.tr_mul_comm, ← mul_assoc, hM (l + n') _ hmem, T.tr_mul_comm]
    have hnat := cAsc_cabL g hbr hfar (n' + 1) l 0 n' (by omega)
    have hrw : (Z * asc g l n') * (cabL g (n' + 1) l * u)
        = Z * cabL g (n' + 1) l * (asc g 0 n' * u) := by
      have hnat' : asc g l n' * cabL g (n' + 1) l = cabL g (n' + 1) l * asc g 0 n' := by
        simpa using hnat
      calc (Z * asc g l n') * (cabL g (n' + 1) l * u)
          = Z * (asc g l n' * cabL g (n' + 1) l) * u := by simp only [mul_assoc]
        _ = Z * cabL g (n' + 1) l * (asc g 0 n' * u) := by rw [hnat']; simp only [mul_assoc]
    rw [hs1, hrw, ih _ _ (QWord.cAsc_mul g n' 0 n' u d (by omega) hu)]
    ring

/-- **`tr (Z * C_k) = z^k q^(k(k-1)) tr Z`, for every `k = n'+1`** (`C_k = cabL g k k`, the
`k`-strand cable word). -/
theorem tr_cabL_absorbed (T : MarkovTrace R A) (m : ℕ) (g : ℕ → A) (q : R)
    (hg : ∀ i, g i ∈ T.H (m + i + 1))
    (hM : ∀ i, ∀ x ∈ T.H (m + i), T.tr (x * g i) = T.z * T.tr x)
    (hbr : ∀ i, g (i + 1) * g i * g (i + 1) = g i * g (i + 1) * g i)
    (hfar : ∀ i j, i + 2 ≤ j → g j * g i = g i * g j)
    (n' : ℕ) (Z : A) (hZ : Z ∈ T.H (m + n')) (hZa : ∀ i < n', Z * g i = q • Z) (l : ℕ) :
    T.tr (Z * cabL g (n' + 1) l) = T.z ^ l * q ^ (l * n') * T.tr Z := by
  have := tr_cabL_word T m g q hg hM hbr hfar n' Z hZ hZa l 1 0 QWord.one
  simpa using this

/-- The square cable `l = k = n' + 1`. -/
theorem tr_cabL_square (T : MarkovTrace R A) (m : ℕ) (g : ℕ → A) (q : R)
    (hg : ∀ i, g i ∈ T.H (m + i + 1))
    (hM : ∀ i, ∀ x ∈ T.H (m + i), T.tr (x * g i) = T.z * T.tr x)
    (hbr : ∀ i, g (i + 1) * g i * g (i + 1) = g i * g (i + 1) * g i)
    (hfar : ∀ i j, i + 2 ≤ j → g j * g i = g i * g j)
    (n' : ℕ) (Z : A) (hZ : Z ∈ T.H (m + n')) (hZa : ∀ i < n', Z * g i = q • Z) :
    T.tr (Z * cabL g (n' + 1) (n' + 1)) = T.z ^ (n' + 1) * q ^ ((n' + 1) * n') * T.tr Z :=
  tr_cabL_absorbed T m g q hg hM hbr hfar n' Z hZ hZa (n' + 1)

/-! ## The tower instances -/

/-- The positive generators of a braided tower, from level `m`. -/
theorem tr_cabL_tower (T : MarkovTrace R A) [BraidedTower T] (m : ℕ) (q : R) (n' : ℕ) (Z : A)
    (hZ : Z ∈ T.H (m + n')) (hZa : ∀ i < n', Z * T.g (m + i) = q • Z) (l : ℕ) :
    T.tr (Z * cabL (fun i => T.g (m + i)) (n' + 1) l)
      = T.z ^ l * q ^ (l * n') * T.tr Z :=
  tr_cabL_absorbed T m (fun i => T.g (m + i)) q (fun i => T.g_mem (m + i))
    (fun i => T.markov (m + i))
    (fun i => BraidedTower.braid (m + i))
    (fun i j hij => BraidedTower.far (m + j) (m + i) (by omega)) n' Z hZ hZa l

/-- **The inverse cable.**  With `ginv` in place of `g`: `zinv^l * qi^(l*n')`, where `Z`
absorbs the inverse generators as `qi` (for `Z = y * S` with `S g = q S` and `g⁻¹ = g - (q - qi)`
this is automatic: `Z g⁻¹ = qi Z`). -/
theorem tr_cabL_tower_inv (T : MarkovTrace R A) [BraidedTower T] (m : ℕ) (qi : R) (n' : ℕ)
    (Z : A) (hZ : Z ∈ T.H (m + n')) (hZa : ∀ i < n', Z * T.ginv (m + i) = qi • Z) (l : ℕ) :
    T.tr (Z * cabL (fun i => T.ginv (m + i)) (n' + 1) l)
      = T.zinv ^ l * qi ^ (l * n') * T.tr Z :=
  tr_cabL_absorbed (swapTrace T) m (fun i => T.ginv (m + i)) qi
    (fun i => T.ginv_mem (m + i))
    (fun i => T.markov_inv (m + i))
    (fun i => by
      obtain ⟨c, hc⟩ := BraidedTower.quad (T := T) (m + i)
      exact inv_braid (T.mul_ginv (m + i)) (T.ginv_mul (m + i)) (T.mul_ginv (m + i + 1))
        (T.ginv_mul (m + i + 1)) (BraidedTower.braid (m + i)))
    (fun i j hij => by
      have hf := BraidedTower.far (T := T) (m + j) (m + i) (by omega)
      obtain ⟨c, hc⟩ := BraidedTower.quad (T := T) (m + i)
      obtain ⟨c', hc'⟩ := BraidedTower.quad (T := T) (m + j)
      show T.ginv (m + j) * T.ginv (m + i) = T.ginv (m + i) * T.ginv (m + j)
      rw [T.gen_inv_eq_of_quadratic (m + i) c hc, T.gen_inv_eq_of_quadratic (m + j) c' hc']
      simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, hf]
      module)
    n' Z hZ hZa l

/-! ## Controls: `k = 2` and `k = 3` are the words of the existing files -/

/-- `cabL g 2 2` is the `k = 2` cable word `b a c b` (`a = g 0, b = g 1, c = g 2`). -/
theorem cabL_two (g : ℕ → A) : cabL g 2 2 = g 1 * g 0 * g 2 * g 1 := by
  simp [cabL, desc, mul_assoc]

/-- `cabL g 3 3` is the `k = 3` cable word `(g3 g2 g1)(g4 g3 g2)(g5 g4 g3)` of
`CableStabilisationWeightK3.lean` (there 1-based: here shifted by one). -/
theorem cabL_three (g : ℕ → A) :
    cabL g 3 3 = (g 2 * g 1 * g 0) * (g 3 * g 2 * g 1) * (g 4 * g 3 * g 2) := by
  simp [cabL, desc, mul_assoc]

/-- The `k = 2` weight `z² q²` from the general theorem. -/
theorem tr_cable_two_from_general (T : MarkovTrace R A) [BraidedTower T] (m : ℕ) (q : R) (Z : A)
    (hZ : Z ∈ T.H (m + 1)) (hZa : Z * T.g m = q • Z) :
    T.tr (Z * (T.g (m + 1) * T.g m * T.g (m + 2) * T.g (m + 1)))
      = T.z ^ 2 * q ^ 2 * T.tr Z := by
  have h := tr_cabL_tower T m q 1 Z hZ (fun i hi => by
    obtain rfl : i = 0 := by omega
    simpa using hZa) 2
  have e : cabL (fun i => T.g (m + i)) (1 + 1) 2
      = T.g (m + 1) * T.g m * T.g (m + 2) * T.g (m + 1) := by
    simpa using cabL_two (fun i => T.g (m + i))
  rw [e] at h
  simpa using h

/-- The `k = 3` weight `z³ q⁶` from the general theorem. -/
theorem tr_cable_three_from_general (T : MarkovTrace R A) [BraidedTower T] (m : ℕ) (q : R)
    (Z : A) (hZ : Z ∈ T.H (m + 2)) (hZa : ∀ i < 2, Z * T.g (m + i) = q • Z) :
    T.tr (Z * ((T.g (m + 2) * T.g (m + 1) * T.g m) * (T.g (m + 3) * T.g (m + 2) * T.g (m + 1))
        * (T.g (m + 4) * T.g (m + 3) * T.g (m + 2))))
      = T.z ^ 3 * q ^ 6 * T.tr Z := by
  have h := tr_cabL_tower T m q 2 Z hZ hZa 3
  have e : cabL (fun i => T.g (m + i)) (2 + 1) 3
      = (T.g (m + 2) * T.g (m + 1) * T.g m) * (T.g (m + 3) * T.g (m + 2) * T.g (m + 1))
        * (T.g (m + 4) * T.g (m + 3) * T.g (m + 2)) := by
    simpa using cabL_three (fun i => T.g (m + i))
  rw [e] at h
  simpa using h

/-! ## With the repository's colour-`k` symmetriser `Sym` -/

open QOU.MassTheory.MTower.CableSymmetriser QOU.MathlibExt.DisjointBlockTrace in
/-- **Weight of the `k = r+2` cable against its own symmetriser, every `k`.**  With
`Sym T q m (r+1)` the `q`-symmetriser of the `r+2` strands at `m, …, m+r+1` (it absorbs
`g m, …, g (m+r)` as `q`), any `y ∈ H (m+r+1)`, and `C_k = cabL g (r+2) (r+2)`:
`tr (y * Sym * C_k) = z^(r+2) * q^((r+2)(r+1)) * tr (y * Sym)`. -/
theorem tr_sym_cabL_square (T : MarkovTrace R A) [BraidedTower T] (m r : ℕ) (q qi : R)
    (hqq : q * qi = 1) (hq : ∀ k, T.g k * T.g k = (q - qi) • T.g k + 1)
    (y : A) (hy : y ∈ T.H (m + (r + 1))) :
    T.tr (y * Sym T q m (r + 1) * cabL (fun i => T.g (m + i)) (r + 2) (r + 2))
      = T.z ^ (r + 2) * q ^ ((r + 2) * (r + 1)) * T.tr (y * Sym T q m (r + 1)) := by
  have hqh : q * (q - qi) + 1 = q * q := by linear_combination (-1) * hqq
  have hS : Sym T q m (r + 1) ∈ T.H (m + (r + 1)) :=
    shiftedUpTo_le T m (m + r) (sym_mem q (r + 1) m (m + r) (by omega))
  exact tr_cabL_tower T m q (r + 1) (y * Sym T q m (r + 1))
    (Subalgebra.mul_mem _ hy hS)
    (fun i hi => by
      rw [mul_assoc, sym_mul_g q (q - qi) hq hqh (r + 1) m (m + i) (by omega) (by omega),
        mul_smul_comm]) (r + 2)

end QOU.MassTheory.MTower.CableStabilisation
