import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# The Gibbs weight of `K = q^H` as a state: spin-1/2 identities (scope a, Conditional only)

Ring-first. `R` is a commutative ring, `qi` is the inverse of `q` (`q * qi = 1`), and every
denominator is carried as an explicit inverse: `si` with `(q + qi) * si = 1` (so `si = 1/[2]`),
`t2` with `2 * t2 = 1`, `t3` with `3 * t3 = 1`, `b` with `[3] * b = 1` where `[3] = q² + 1 + qi²`.
No fraction, no field and no measured value enters.

Proved here (no instance of any class is given):
* the Gibbs weights `q·si`, `qi·si` of `K = diag(q, qi)` sum to 1, have ratio `q²`, and are exchanged by `q ↔ qi`;
* the finite-dimensional KMS relation for the flow `Ad K` on the `2×2` matrix algebra (written entrywise
  as the structure `M2`) forces `ω(E₁₁) = q²·ω(E₂₂)`, hence the Gibbs weights;
* the Haar weights `h(a*a), h(b*b)` of `SU_q(2)` at spin 1/2 (Carey–Rennie–Tong, Prop. 1 and eq. (2), `n = 1`)
  equal the Gibbs weights at the inverse parameter (the `q → 1/q` equality);
* the Markov scalar of the partial quantum trace of the braiding is `q²·si`, which equals `q³/(q²+1)`;
* the singlet carries `si²`, and `[2]² = [3] + [1]`;
* the Hecke relation `(Ř − q)(Ř + qi) = 0` for the explicit braiding on `V ⊗ V`, stated on coordinate vectors;
* the uniform-over-Gibbs ratio on the extremal vector of `V^{⊗N}` is `(1+o)^{-N}`, on the singlet `1/(1-o²)`.

The class `VertexOnExtremalLegs` is the physical dictionary (Conditional, open): the vertex amplitude sits on the extremal vector of
`N` legs and the scored value is the uniform-state value. Theorem `vertexOnExtremalLegs_iff` shows it is exactly the
`OneSidedVertexNormalised N` scaling, so the exponent is the leg count, not a consequence of the Gibbs state alone.

-- Ref: [leitner2026] docs/audits/2026-12-06-gibbs-state-as-vertex-state.md
-- Ref: Carey, Rennie, Tong, arXiv:0802.0317, Prop. 1 and eq. (2)
-/

namespace QOU.Nuclear.GibbsVertexState

variable {R : Type*} [CommRing R]

/-- Gibbs weight of the up state for `K = diag(q, qi)`; `si` is the inverse of `q + qi`. -/
def gibbsUp (q _qi si : R) : R := q * si
/-- Gibbs weight of the down state. -/
def gibbsDown (_q qi si : R) : R := qi * si

theorem gibbs_sum (q qi si : R) (hsi : (q + qi) * si = 1) :
    gibbsUp q qi si + gibbsDown q qi si = 1 := by
  unfold gibbsUp gibbsDown; linear_combination hsi

theorem gibbs_ratio (q qi si : R) (hqi : q * qi = 1) :
    gibbsUp q qi si = q ^ 2 * gibbsDown q qi si := by
  unfold gibbsUp gibbsDown; linear_combination (-(q * si)) * hqi

/-- With `t` the inverse of `q² + 1`, the up weight is `q²·t`, i.e. `q²/(q²+1)`. -/
theorem gibbsUp_eq_sq (q qi si t : R) (hqi : q * qi = 1) (hsi : (q + qi) * si = 1)
    (ht : (q ^ 2 + 1) * t = 1) :
    gibbsUp q qi si = q ^ 2 * t := by
  unfold gibbsUp
  linear_combination (-(q * si)) * ht + (q ^ 2 * t) * hsi - (q * si * t) * hqi

/-- `q ↔ 1/q` exchanges the two Gibbs weights. -/
theorem gibbs_swap (q qi si : R) :
    gibbsUp qi q si = gibbsDown q qi si ∧ gibbsDown qi q si = gibbsUp q qi si := by
  unfold gibbsUp gibbsDown; exact ⟨rfl, rfl⟩

/-- The `2×2` matrix algebra over `R`, entrywise. -/
@[ext] structure M2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R

namespace M2

variable {R : Type*} [CommRing R]

/-- Matrix product. -/
def mul (x y : M2 R) : M2 R :=
  ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d, x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩

/-- Entrywise sum. -/
def add (x y : M2 R) : M2 R := ⟨x.a + y.a, x.b + y.b, x.c + y.c, x.d + y.d⟩

/-- Scalar multiple. -/
def smul (r : R) (x : M2 R) : M2 R := ⟨r * x.a, r * x.b, r * x.c, r * x.d⟩

/-- The unit. -/
def one : M2 R := ⟨1, 0, 0, 1⟩

/-- Diagonal element `diag(u, v)`. -/
def diag (u v : R) : M2 R := ⟨u, 0, 0, v⟩

/-- Matrix units. -/
def e11 : M2 R := ⟨1, 0, 0, 0⟩
def e12 : M2 R := ⟨0, 1, 0, 0⟩
def e21 : M2 R := ⟨0, 0, 1, 0⟩
def e22 : M2 R := ⟨0, 0, 0, 1⟩

end M2

/-- The KMS relation for the flow `Ad K` on `2×2` matrices forces `ω(E₁₁) = q² ω(E₂₂)`; with `ω(1) = 1` this is the
Gibbs weight. `ω` is additive and `R`-homogeneous. -/
theorem kms_forces_gibbs (q qi si : R) (hqi : q * qi = 1) (hsi : (q + qi) * si = 1)
    (ω : M2 R → R) (hadd : ∀ x y, ω (M2.add x y) = ω x + ω y)
    (hsmul : ∀ (r : R) x, ω (M2.smul r x) = r * ω x) (h1 : ω M2.one = 1)
    (hK : ∀ x y : M2 R,
      ω (M2.mul x y) = ω (M2.mul y (M2.mul (M2.mul (M2.diag q qi) x) (M2.diag qi q)))) :
    ω M2.e11 = gibbsUp q qi si := by
  have e := hK M2.e12 M2.e21
  have m1 : M2.mul (M2.e12 : M2 R) M2.e21 = M2.e11 := by
    ext <;> simp [M2.mul, M2.e12, M2.e21, M2.e11]
  have m2 : M2.mul (M2.e21 : M2 R) (M2.mul (M2.mul (M2.diag q qi) M2.e12) (M2.diag qi q))
      = M2.smul (q ^ 2) M2.e22 := by
    ext <;> simp [M2.mul, M2.e12, M2.e21, M2.e22, M2.diag, M2.smul]; ring
  rw [m1, m2, hsmul] at e
  have hsum : ω M2.e11 + ω M2.e22 = 1 := by
    have hm : M2.add (M2.e11 : M2 R) M2.e22 = M2.one := by
      ext <;> simp [M2.add, M2.e11, M2.e22, M2.one]
    rw [← hadd, hm, h1]
  unfold gibbsUp
  linear_combination (qi * si) * e + (qi * si * q ^ 2) * hsum - (ω M2.e11) * hsi
    + (q * si - si * ω M2.e11 * q) * hqi

/-- The Haar weights of `SU_q(2)` at spin 1/2 (Carey–Rennie–Tong, parameter `Q = qi`) are the Gibbs weights:
from `h(a*a) + h(b*b) = 1` and `h(b*b)(1 + Q²) = 1` one gets `h(b*b) = gibbsUp` and `h(a*a) = gibbsDown`.
Both relations are proved for every invariant functional on `O_Q(SU(2))` in
`CompactQuantumMetrics.OqSU2HaarSpinHalf` (`leftInvariant_weights`, `haar_weights`). -/
theorem haar_eq_gibbs (q qi si x y : R) (hqi : q * qi = 1) (hsi : (q + qi) * si = 1)
    (hxy : x + y = 1) (hy : y * (1 + qi ^ 2) = 1) :
    y = gibbsUp q qi si ∧ x = gibbsDown q qi si := by
  have hyU : y = gibbsUp q qi si := by
    unfold gibbsUp
    linear_combination (q * si) * hy - y * hsi - (y * qi * si) * hqi
  refine ⟨hyU, ?_⟩
  have := gibbs_sum q qi si hsi
  linear_combination hxy - hyU - this

/-- Markov scalar: the partial quantum trace of the braiding `Ř` against `K` on the second leg is the scalar
`q²·si`, the same on both diagonal entries. -/
theorem markov_scalar_entries (q qi : R) :
    q * q + qi * 0 = q * (q - qi) + qi * q := by
  ring

/-- With `t` the inverse of `q² + 1`, the Markov scalar `q²·si` is `q³·t`, i.e. `q³/(q²+1)`. -/
theorem markov_scalar_eq (q qi si t : R) (hqi : q * qi = 1) (hsi : (q + qi) * si = 1)
    (ht : (q ^ 2 + 1) * t = 1) :
    (q * q + qi * 0) * si = q ^ 3 * t := by
  have := gibbsUp_eq_sq q qi si t hqi hsi ht
  unfold gibbsUp at this
  linear_combination q * this

/-- The singlet carries `si² = 1/(q+qi)²`, and `[2]² = [3] + [1]`. -/
theorem singlet_weight (q qi si : R) (hqi : q * qi = 1) :
    gibbsUp q qi si * gibbsDown q qi si = si ^ 2 := by
  unfold gibbsUp gibbsDown; linear_combination si ^ 2 * hqi

theorem qdim_two_sq (q qi : R) (hqi : q * qi = 1) :
    (q + qi) ^ 2 = (q ^ 2 + 1 + qi ^ 2) + 1 := by
  linear_combination 2 * hqi

/-- The braiding on `V ⊗ V` in the basis `(↑↑, ↑↓, ↓↑, ↓↓)`, acting on coordinate vectors. -/
def braid (q qi : R) (v : Fin 4 → R) : Fin 4 → R :=
  ![q * v 0, v 2, v 1 + (q - qi) * v 2, q * v 3]

/-- The Hecke relation for the braiding on `V ⊗ V`, eigenvalues `q` (three-dimensional) and `-qi` (singlet):
`(Ř − q)(Ř + qi) = 0`, i.e. `Ř² v + (qi − q) Ř v − q·qi v = 0` for every vector `v`. -/
theorem hecke_relation (q qi : R) (hqi : q * qi = 1) (v : Fin 4 → R) :
    ∀ i, braid q qi (braid q qi v) i + (qi - q) * braid q qi v i - q * qi * v i = 0 := by
  intro i
  fin_cases i <;> simp [braid] <;>
    first | ring1 | linear_combination (-(v 1)) * hqi | linear_combination (-(v 2)) * hqi

section Exponent

variable (q qi si o t2 : R)

theorem two_gibbsUp (hsi : (q + qi) * si = 1) (ho : o * (q + qi) = q - qi) :
    2 * gibbsUp q qi si = 1 + o := by
  unfold gibbsUp; linear_combination (1 + o) * hsi - si * ho

theorem two_gibbsDown (hsi : (q + qi) * si = 1) (ho : o * (q + qi) = q - qi) :
    2 * gibbsDown q qi si = 1 - o := by
  unfold gibbsDown; linear_combination (1 - o) * hsi + si * ho

/-- Extremal vector of `N` legs: uniform weight `t2^N = (1/2)^N` times `(1+o)^N` is the Gibbs weight. -/
theorem extremal_ratio (N : ℕ) (h2 : 2 * t2 = 1) (hsi : (q + qi) * si = 1)
    (ho : o * (q + qi) = q - qi) :
    t2 ^ N * (1 + o) ^ N = gibbsUp q qi si ^ N := by
  rw [← mul_pow, ← two_gibbsUp q qi si o hsi ho]
  congr 1
  linear_combination (gibbsUp q qi si) * h2

/-- Singlet: the Gibbs weight of the singlet is `(1-o²)/4 = (1-o²)·t2²`. -/
theorem singlet_ratio (h2 : 2 * t2 = 1) (hsi : (q + qi) * si = 1) (ho : o * (q + qi) = q - qi) :
    gibbsUp q qi si * gibbsDown q qi si = (1 - o ^ 2) * t2 ^ 2 := by
  have h1 := two_gibbsUp q qi si o hsi ho
  have hd := two_gibbsDown q qi si o hsi ho
  linear_combination (t2 ^ 2 * (2 * gibbsDown q qi si)) * h1 + (t2 ^ 2 * (1 + o)) * hd
    - (gibbsUp q qi si * gibbsDown q qi si * (2 * t2 + 1)) * h2

end Exponent

/-- **Conjecture (the physical dictionary; no instance).** The vertex amplitude sits on the extremal vector of `N` legs
and the scored value is the uniform-state value: `Q_total · (Gibbs weight)^N = Q_scored · (uniform weight)^N`,
with uniform weight `t2 = 1/2`. -/
class VertexOnExtremalLegs (N : ℕ) (q qi si t2 qTotal qScored : R) : Prop where
  scale : qTotal * gibbsUp q qi si ^ N = qScored * t2 ^ N

/-- The dictionary is exactly the `OneSidedVertexNormalised N` scaling `Q_total (2q)^N = Q_scored (q+qi)^N`:
the exponent is the leg count, and is not a consequence of the Gibbs state alone. -/
theorem vertexOnExtremalLegs_iff (N : ℕ) (q qi si t2 qTotal qScored : R) (h2 : 2 * t2 = 1)
    (hsi : (q + qi) * si = 1) :
    VertexOnExtremalLegs N q qi si t2 qTotal qScored ↔ qTotal * (2 * q) ^ N = qScored * (q + qi) ^ N := by
  have hA : ((q + qi) * si) ^ N = 1 := by rw [hsi, one_pow]
  have hB : (2 * t2) ^ N = 1 := by rw [h2, one_pow]
  constructor
  · intro h
    have e := h.scale
    unfold gibbsUp at e
    calc qTotal * (2 * q) ^ N = qTotal * (2 * q) ^ N * ((q + qi) * si) ^ N := by rw [hA, mul_one]
      _ = qTotal * (q * si) ^ N * (2 ^ N * (q + qi) ^ N) := by simp only [mul_pow]; ring
      _ = qScored * t2 ^ N * (2 ^ N * (q + qi) ^ N) := by rw [e]
      _ = qScored * (q + qi) ^ N * (2 * t2) ^ N := by simp only [mul_pow]; ring
      _ = qScored * (q + qi) ^ N := by rw [hB, mul_one]
  · intro g
    refine ⟨?_⟩
    unfold gibbsUp
    calc qTotal * (q * si) ^ N = qTotal * (q * si) ^ N * (2 * t2) ^ N := by rw [hB, mul_one]
      _ = qTotal * (2 * q) ^ N * (si ^ N * t2 ^ N) := by simp only [mul_pow]; ring
      _ = qScored * (q + qi) ^ N * (si ^ N * t2 ^ N) := by rw [g]
      _ = qScored * t2 ^ N * ((q + qi) * si) ^ N := by simp only [mul_pow]; ring
      _ = qScored * t2 ^ N := by rw [hA, mul_one]

/-- Gibbs weight of one doublet leg in the up (`true`) or down (`false`) state. -/
def legWeight (b : Bool) (q qi si : R) : R := if b then gibbsUp q qi si else gibbsDown q qi si

/-- **Conjecture (weak vertex = a doublet pair; no instance).** The weak vertex is a 2-dimensional representation, so it lives on two
doublet legs, with leg states `b1`, `b2`: `Q_total · (w b1)(w b2) = Q_scored · t2²`. The leg states are not fixed by the premise. -/
class TwoDoubletLegs (b1 b2 : Bool) (q qi si t2 qTotal qScored : R) : Prop where
  scale : qTotal * (legWeight b1 q qi si * legWeight b2 q qi si) = qScored * t2 ^ 2

/-- Both legs up (the highest-weight, one-sided choice) is the extremal-vector dictionary with `N = 2`. -/
theorem twoDoublet_up_up_iff (q qi si t2 qTotal qScored : R) :
    TwoDoubletLegs true true q qi si t2 qTotal qScored ↔
      VertexOnExtremalLegs 2 q qi si t2 qTotal qScored := by
  constructor
  · intro h; refine ⟨?_⟩; have := h.scale; simp only [legWeight, if_true] at this; rw [← sq] at this; exact this
  · intro h; refine ⟨?_⟩; have := h.scale; simp only [legWeight, if_true]; rw [← sq]; exact this

/-- Both legs down is the same dictionary at the exchanged parameter `q ↔ qi`. -/
theorem twoDoublet_down_down_iff (q qi si t2 qTotal qScored : R) :
    TwoDoubletLegs false false q qi si t2 qTotal qScored ↔
      VertexOnExtremalLegs 2 qi q si t2 qTotal qScored := by
  have h := (gibbs_swap q qi si).1
  constructor
  · intro hh; refine ⟨?_⟩; have := hh.scale; simp only [legWeight, Bool.false_eq_true, if_false] at this
    rw [← sq] at this; rw [h]; exact this
  · intro hh; refine ⟨?_⟩; have := hh.scale; rw [h] at this
    simp only [legWeight, Bool.false_eq_true, if_false]; rw [← sq]; exact this

/-- One leg up and one down (the `m = 0` sector, including the singlet): the scaling is bar-even,
`4 Q_total = Q_scored (q+qi)²`, with no handed factor. -/
theorem twoDoublet_mixed_iff (q qi si t2 qTotal qScored : R) (hqi : q * qi = 1) (h2 : 2 * t2 = 1)
    (hsi : (q + qi) * si = 1) :
    TwoDoubletLegs true false q qi si t2 qTotal qScored ↔ qTotal * 4 = qScored * (q + qi) ^ 2 := by
  have hw : legWeight true q qi si * legWeight false q qi si = si ^ 2 := by
    simp only [legWeight, if_true, Bool.false_eq_true, if_false]; exact singlet_weight q qi si hqi
  constructor
  · intro h
    have e := h.scale
    rw [hw] at e
    linear_combination (4 * (q + qi) ^ 2) * e + (-(4 * qTotal) * ((q + qi) * si + 1)) * hsi
      + (qScored * (q + qi) ^ 2 * (2 * t2 + 1)) * h2
  · intro g
    refine ⟨?_⟩
    rw [hw]
    linear_combination (si ^ 2 * t2 ^ 2) * g - (qTotal * si ^ 2 * (2 * t2 + 1)) * h2
      + (qScored * t2 ^ 2 * ((q + qi) * si + 1)) * hsi

/-- K-weight (in units where one doublet leg has weight `±1`) of a pair of leg states. -/
def pairWeight (b1 b2 : Bool) : ℤ := (if b1 then 1 else -1) + (if b2 then 1 else -1)

/-- In `V ⊗ V` the only basis vectors of non-zero weight are the two extremal ones (both legs equal). So a vertex that
carries charge (non-zero weight) is automatically extremal: this is the combinatorial content of the premise that closes D1. -/
theorem charged_pair_extremal (b1 b2 : Bool) : pairWeight b1 b2 ≠ 0 ↔ b1 = b2 := by
  cases b1 <;> cases b2 <;> simp [pairWeight]

/-- The Gibbs weight of a leg pair depends only on its total weight: `q^m·si²`. -/
theorem pair_gibbs_up_up (q qi si : R) :
    legWeight true q qi si * legWeight true q qi si = q ^ 2 * si ^ 2 := by
  simp only [legWeight, if_true, gibbsUp]; ring

theorem pair_gibbs_down_down (q qi si : R) :
    legWeight false q qi si * legWeight false q qi si = qi ^ 2 * si ^ 2 := by
  simp only [legWeight, Bool.false_eq_true, if_false, gibbsDown]; ring

theorem pair_gibbs_mixed_comm (q qi si : R) :
    legWeight true q qi si * legWeight false q qi si =
      legWeight false q qi si * legWeight true q qi si := mul_comm _ _

/-- **Conjecture (singlet projected out; no instance).** The vertex lives on the highest-weight vector of the `q`-symmetric
triplet block (the `q`-antisymmetric singlet is removed), with the uniform reference uniform over that 3-dimensional block:
`Q_total · q²·b = Q_scored · t3`, with `b` the inverse of `[3] = q² + 1 + qi²` and `t3` the inverse of `3`. -/
class SymmetricBlockVertex (q qi b t3 qTotal qScored : R) : Prop where
  scale : qTotal * (q ^ 2 * b) = qScored * t3

theorem symmetricBlockVertex_iff (q qi b t3 qTotal qScored : R) (h3 : 3 * t3 = 1)
    (hb : (q ^ 2 + 1 + qi ^ 2) * b = 1) :
    SymmetricBlockVertex q qi b t3 qTotal qScored ↔
      qTotal * (3 * q ^ 2) = qScored * (q ^ 2 + 1 + qi ^ 2) := by
  constructor
  · intro h
    have e := h.scale
    linear_combination (3 * (q ^ 2 + 1 + qi ^ 2)) * e - (3 * qTotal * q ^ 2) * hb
      + (qScored * (q ^ 2 + 1 + qi ^ 2)) * h3
  · intro g
    refine ⟨?_⟩
    linear_combination (b * t3) * g - (qTotal * q ^ 2 * b) * h3 + (qScored * t3) * hb

/-- The block factor is the product reading times a bar-even correction:
`[3]/(3q²) = ((q+qi)²/(4q²)) · (4[3]/(3(q+qi)²))`, written with the inverses `qi = 1/q`, `t2 = 1/2`, `t3 = 1/3`, `si = 1/[2]`. -/
theorem block_factor_eq_product_times_correction (q qi si t2 t3 : R) (h2 : 2 * t2 = 1)
    (hsi : (q + qi) * si = 1) :
    (q ^ 2 + 1 + qi ^ 2) * (t3 * qi ^ 2) =
      ((q + qi) ^ 2 * (t2 ^ 2 * qi ^ 2)) * (4 * (q ^ 2 + 1 + qi ^ 2) * (t3 * si ^ 2)) := by
  linear_combination (-(q ^ 2 + 1 + qi ^ 2) * t3 * qi ^ 2 * (1 + 2 * t2)) * h2
    + (-(q ^ 2 + 1 + qi ^ 2) * t3 * qi ^ 2 * (4 * t2 ^ 2) * (1 + (q + qi) * si)) * hsi

/-- **Conjecture (flat classical limit of the weak fibre; no instance).** The fibre has dimension `n`, and at `q = 1` the braiding is
the flip, so the antisymmetric channel has rank `n(n-1)/2`; axiom W2 (`Λ²V = 1`) makes that rank `1`. The content is the rank count
`n(n-1) = 2`, carried as a hypothesis. Without flatness an `n = 3` fibre with a rank-1 antisymmetric channel exists (PR 12550). -/
class FlatDoubletPremise (n : ℕ) : Prop where
  antisymRank : n * (n - 1) = 2

/-- Under the flat-limit premise the fibre is the doublet. -/
theorem flatDoublet_dim_two (n : ℕ) [h : FlatDoubletPremise n] : n = 2 := by
  have e := h.antisymRank
  have hn : n ≤ 2 := by
    by_contra hc
    have h3 : 3 ≤ n := by omega
    have : 3 * 2 ≤ n * (n - 1) := Nat.mul_le_mul h3 (by omega)
    omega
  have hc : n = 0 ∨ n = 1 ∨ n = 2 := by omega
  rcases hc with rfl | rfl | rfl
  · simp at e
  · simp at e
  · rfl

/-- Conversely `n = 2` satisfies the premise, so the class is consistent and not vacuous. -/
theorem flatDoublet_two : FlatDoubletPremise 2 := ⟨by norm_num⟩

/-- Rank-3 fibre violates it: antisymmetric rank would be `3`, not `1`. -/
theorem flatDoublet_not_three : ¬ FlatDoubletPremise 3 := fun h => by
  have := h.antisymRank; omega

end QOU.Nuclear.GibbsVertexState
