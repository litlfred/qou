import HeckeTemperleyLieb.TLPathRank

/-!
# The Temperley–Lieb action on the graphs `E₆` and `E₈`

Let `K` be a commutative ring and `δ ∈ K` with `[1], …, [k+1]` units and `[k+2] = 0`, where `k = 10`
for `E₆` and `k = 28` for `E₈`. Then the graph has an eigenvector of units for the eigenvalue `δ`,
so the Temperley–Lieb algebras with loop value `δ` act on its paths. The projector `p_k` acts by
zero, and with it every negligible element.

* `poly_six`, `poly_eight`: `δ` is a root of the minimal polynomial of `2 cos (π/12)`, respectively
  `2 cos (π/30)`;
* `weightSix`, `weightEight`: the edge weights;
* `jw_six`, `jw_eight`: `p_10`, respectively `p_28`, acts by zero;
* `negl_six`, `negl_eight`: every negligible element acts by zero;
* `rk_end_six`, `rk_end_eight`: the ranks of the projectors on the paths from the end of the longest
  arm. Between this end and itself only `0, 6` occur for `E₆`, and `0, 10, 18, 28` for `E₈`.

The hypotheses hold for `δ = q + q⁻¹` with `q` a primitive root of unity of order `2 (k + 2)` when
`2 (k + 2)` is a unit (`TLGluedModularRoot.qint_of_isPrimitiveRoot`).

-- Ref: [kirillov-ostrik2002] On a q-analogue of the McKay correspondence and the ADE classification
-- of sl₂ conformal field theories.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLExceptional

open Finset QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLNegligible IdempotentRankAtStalk

/-- The graph on `Fin m` with the given list of edges. -/
def Adj {m : ℕ} (L : List (ℕ × ℕ)) (a b : Fin m) : Prop :=
  (a.val, b.val) ∈ L ∨ (b.val, a.val) ∈ L

instance {m : ℕ} (L : List (ℕ × ℕ)) : DecidableRel (Adj (m := m) L) := fun a b => by
  unfold Adj; infer_instance

theorem adj_symm {m : ℕ} (L : List (ℕ × ℕ)) (a b : Fin m) (h : Adj L a b) : Adj L b a := Or.symm h

/-- The entry of a table at the projector `p_n` and the vertex `c`. -/
def entry {m : ℕ} (T : List (List ℕ)) (n : ℕ) (c : Fin m) : ℕ := (T.getD n []).getD c.val 0

/-- The edges of the graph `E₆`. -/
def edgesSix : List (ℕ × ℕ) := [(0, 1), (1, 2), (2, 3), (2, 5), (3, 4)]

/-- The numbers of paths left by `p_n` on `E₆`, all starting vertices together. -/
def allTableSix : List (List ℕ) :=
  [[1, 2, 3, 2, 1, 1], [1, 3, 4, 3, 1, 2], [2, 3, 5, 3, 2, 3], [2, 4, 5, 4, 2, 3],
   [2, 4, 6, 4, 2, 2], [2, 4, 5, 4, 2, 3], [2, 3, 5, 3, 2, 3], [1, 3, 4, 3, 1, 2],
   [1, 2, 3, 2, 1, 1], [1, 1, 1, 1, 1, 1], [0, 0, 0, 0, 0, 0]]

/-- The numbers of paths left by `p_n` on `E₆` that start at the end `0` of the longest arm: the
multiplicity of the simple object `n + 1` between the vertices `0` and `c`. -/
def endTableSix : List (List ℕ) :=
  [[0, 1, 0, 0, 0, 0], [0, 0, 1, 0, 0, 0], [0, 0, 0, 1, 0, 1], [0, 0, 1, 0, 1, 0],
   [0, 1, 0, 1, 0, 0], [1, 0, 1, 0, 0, 0], [0, 1, 0, 0, 0, 1], [0, 0, 1, 0, 0, 0],
   [0, 0, 0, 1, 0, 0], [0, 0, 0, 0, 1, 0], [0, 0, 0, 0, 0, 0]]

/-- The edges of the graph `E₈`. -/
def edgesEight : List (ℕ × ℕ) := [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (4, 7), (5, 6)]

/-- The numbers of paths left by `p_n` on `E₈`, all starting vertices together. -/
def allTableEight : List (List ℕ) :=
  [[1, 2, 2, 2, 3, 2, 1, 1], [1, 2, 3, 4, 4, 3, 1, 2], [1, 2, 4, 5, 6, 3, 2, 3],
   [1, 3, 4, 6, 7, 5, 2, 4], [2, 3, 5, 6, 9, 6, 3, 4], [2, 4, 5, 8, 9, 7, 4, 5],
   [2, 4, 7, 8, 11, 7, 4, 5], [2, 5, 7, 10, 11, 8, 3, 6], [3, 5, 8, 10, 13, 7, 4, 6],
   [3, 6, 8, 11, 12, 9, 4, 7], [3, 6, 9, 10, 14, 9, 5, 6], [3, 6, 8, 12, 13, 10, 5, 7],
   [3, 5, 9, 11, 15, 9, 5, 7], [2, 6, 8, 12, 14, 10, 4, 8], [3, 5, 9, 11, 15, 9, 5, 7],
   [3, 6, 8, 12, 13, 10, 5, 7], [3, 6, 9, 10, 14, 9, 5, 6], [3, 6, 8, 11, 12, 9, 4, 7],
   [3, 5, 8, 10, 13, 7, 4, 6], [2, 5, 7, 10, 11, 8, 3, 6], [2, 4, 7, 8, 11, 7, 4, 5],
   [2, 4, 5, 8, 9, 7, 4, 5], [2, 3, 5, 6, 9, 6, 3, 4], [1, 3, 4, 6, 7, 5, 2, 4],
   [1, 2, 4, 5, 6, 3, 2, 3], [1, 2, 3, 4, 4, 3, 1, 2], [1, 2, 2, 2, 3, 2, 1, 1],
   [1, 1, 1, 1, 1, 1, 1, 1], [0, 0, 0, 0, 0, 0, 0, 0]]

/-- The numbers of paths left by `p_n` on `E₈` that start at the end `0` of the longest arm: the
multiplicity of the simple object `n + 1` between the vertices `0` and `c`. -/
def endTableEight : List (List ℕ) :=
  [[0, 1, 0, 0, 0, 0, 0, 0], [0, 0, 1, 0, 0, 0, 0, 0], [0, 0, 0, 1, 0, 0, 0, 0],
   [0, 0, 0, 0, 1, 0, 0, 0], [0, 0, 0, 0, 0, 1, 0, 1], [0, 0, 0, 0, 1, 0, 1, 0],
   [0, 0, 0, 1, 0, 1, 0, 0], [0, 0, 1, 0, 1, 0, 0, 0], [0, 1, 0, 1, 0, 0, 0, 1],
   [1, 0, 1, 0, 1, 0, 0, 0], [0, 1, 0, 1, 0, 1, 0, 0], [0, 0, 1, 0, 1, 0, 1, 0],
   [0, 0, 0, 1, 0, 1, 0, 1], [0, 0, 0, 0, 2, 0, 0, 0], [0, 0, 0, 1, 0, 1, 0, 1],
   [0, 0, 1, 0, 1, 0, 1, 0], [0, 1, 0, 1, 0, 1, 0, 0], [1, 0, 1, 0, 1, 0, 0, 0],
   [0, 1, 0, 1, 0, 0, 0, 1], [0, 0, 1, 0, 1, 0, 0, 0], [0, 0, 0, 1, 0, 1, 0, 0],
   [0, 0, 0, 0, 1, 0, 1, 0], [0, 0, 0, 0, 0, 1, 0, 1], [0, 0, 0, 0, 1, 0, 0, 0],
   [0, 0, 0, 1, 0, 0, 0, 0], [0, 0, 1, 0, 0, 0, 0, 0], [0, 1, 0, 0, 0, 0, 0, 0],
   [1, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0]]

variable {K : Type*} [CommRing K] {δ : K}

/-- The edge weights of a vector of units. -/
def wt {m : ℕ} (μ : Fin m → Kˣ) (a x : Fin m) : K := ((μ x * (μ a)⁻¹ : Kˣ) : K)

/-! ### The polynomials -/

theorem poly_six (hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1))) (h0 : qint δ 12 = 0) :
    δ ^ 4 - 4 * δ ^ 2 + 1 = 0 := by
  refine (hg 5 (by omega)).mul_left_eq_zero.1 ((hg 3 (by omega)).mul_left_eq_zero.1 ?_)
  have : (δ ^ 4 - 4 * δ ^ 2 + 1) * qint δ (5 + 1) * qint δ (3 + 1) = qint δ 12 * δ := by
    simp only [qint_add_two, qint_zero, qint_one, Nat.reduceAdd]; ring
  rw [this, h0, zero_mul]

theorem qint_add_succ (a : ℕ) : ∀ b, qint δ (a + b + 1) =
    qint δ (a + 1) * qint δ (b + 1) - qint δ a * qint δ b
  | 0 => by simp
  | 1 => by rw [show (1 : ℕ) + 1 = 2 from rfl, qint_two, qint_one, qint_add_two]; ring
  | b + 2 => by
    rw [show a + (b + 2) + 1 = a + b + 1 + 2 from rfl, qint_add_two, qint_add_succ a b,
      show a + b + 1 + 1 = a + (b + 1) + 1 from rfl, qint_add_succ a (b + 1), qint_add_two,
      show b + 2 + 1 = b + 1 + 2 from rfl, qint_add_two δ (b + 1), qint_add_two δ b]
    ring

theorem poly_eight (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) (h0 : qint δ 30 = 0) :
    δ ^ 8 - 7 * δ ^ 6 + 14 * δ ^ 4 - 8 * δ ^ 2 + 1 = 0 := by
  have h1 : qint δ (15 + 1) - qint δ 14 = 0 := by
    refine (hg 14 (by omega)).mul_left_eq_zero.1 ?_
    rw [show (30 : ℕ) = 15 + 14 + 1 from rfl, qint_add_succ] at h0
    linear_combination h0
  have q5 : qint δ 5 = δ ^ 4 - 3 * δ ^ 2 + 1 := by simp only [qint]; ring
  have q6 : qint δ 6 = δ ^ 5 - 4 * δ ^ 3 + 3 * δ := by
    simp only [qint]; ring
  have q10 : qint δ 10 = qint δ 5 * (qint δ 6 - (δ ^ 3 - 2 * δ)) := by
    rw [show (10 : ℕ) = 5 + 4 + 1 from rfl, qint_add_succ, show qint δ 4 = δ ^ 3 - 2 * δ by
      simp only [qint]; ring]
    ring
  have q15 : qint δ (15 + 1) - qint δ 14 = δ ^ 15 - 15 * δ ^ 13 + 90 * δ ^ 11 - 275 * δ ^ 9 +
      450 * δ ^ 7 - 378 * δ ^ 5 + 140 * δ ^ 3 - 15 * δ := by
    have e1 : qint δ (15 + 1) = _ := qint_add_succ 9 6
    have e2 : qint δ 14 = _ := qint_add_succ 7 6
    rw [e1, e2]
    simp only [qint]; ring
  refine (hg 9 (by omega)).mul_left_eq_zero.1 ((hg 5 (by omega)).mul_left_eq_zero.1 ?_)
  rw [q15] at h1
  rw [show (9 : ℕ) + 1 = 10 from rfl, show (5 : ℕ) + 1 = 6 from rfl, q10, q5, q6]
  linear_combination (δ ^ 4 - 3 * δ ^ 2 + 1) * (δ ^ 2 - 1) * δ * h1

/-! ### The edge weights -/

/-- The unit `[j + 1]`. -/
noncomputable def uq {k : ℕ} (hg : ∀ j ≤ k, IsUnit (qint δ (j + 1))) (j : ℕ) (hj : j ≤ k) : Kˣ :=
  (hg j hj).unit

/-- The eigenvector of `E₆`: `[1], [2], [3], [2], [1]` and `[3]/[2]` on the short arm. -/
noncomputable def vecSix (hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1))) : Fin 6 → Kˣ :=
  ![1, uq hg 1 (by omega), uq hg 2 (by omega), uq hg 1 (by omega), 1,
    uq hg 2 (by omega) * (uq hg 1 (by omega))⁻¹]

/-- The eigenvector of `E₈`: `[1], …, [5]`, then `[5][2]/[3], [5]/[3]`, and `[5]/[2]` on the short
arm. -/
noncomputable def vecEight (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) : Fin 8 → Kˣ :=
  ![1, uq hg 1 (by omega), uq hg 2 (by omega), uq hg 3 (by omega), uq hg 4 (by omega),
    uq hg 4 (by omega) * uq hg 1 (by omega) * (uq hg 2 (by omega))⁻¹,
    uq hg 4 (by omega) * (uq hg 2 (by omega))⁻¹, uq hg 4 (by omega) * (uq hg 1 (by omega))⁻¹]

theorem eigen_six (hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1))) (h0 : qint δ 12 = 0) (a : Fin 6) :
    ∑ x ∈ univ.filter (Adj edgesSix a), (vecSix hg x : K) = δ * vecSix hg a := by
  have hP := poly_six hg h0
  have e2 : ((uq hg 1 (by omega) : Kˣ) : K) = δ := qint_two δ
  have e3 : ((uq hg 2 (by omega) : Kˣ) : K) = δ ^ 2 - 1 := by
    show qint δ 3 = _; simp only [qint]; ring
  have i2 : δ * (((uq hg 1 (by omega))⁻¹ : Kˣ) : K) = 1 := by
    exact (congrArg (· * _) e2.symm).trans (Units.mul_inv _)
  generalize hv : (((uq hg 1 (by omega))⁻¹ : Kˣ) : K) = v at i2
  rw [sum_filter]
  fin_cases a <;> simp [Fin.sum_univ_succ, vecSix, Adj, edgesSix, e2, e3, hv]
  · ring
  · linear_combination -v * hP + (δ ^ 3 - 3 * δ) * i2
  · ring
  · linear_combination -(δ ^ 2 - 1) * i2

theorem eigen_eight (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) (h0 : qint δ 30 = 0) (a : Fin 8) :
    ∑ x ∈ univ.filter (Adj edgesEight a), (vecEight hg x : K) = δ * vecEight hg a := by
  have hP := poly_eight hg h0
  have e2 : ((uq hg 1 (by omega) : Kˣ) : K) = δ := qint_two δ
  have e3 : ((uq hg 2 (by omega) : Kˣ) : K) = δ ^ 2 - 1 := by
    show qint δ 3 = _; simp only [qint]; ring
  have e4 : ((uq hg 3 (by omega) : Kˣ) : K) = δ ^ 3 - 2 * δ := by
    show qint δ 4 = _; simp only [qint]; ring
  have e5 : ((uq hg 4 (by omega) : Kˣ) : K) = δ ^ 4 - 3 * δ ^ 2 + 1 := by
    show qint δ 5 = _; simp only [qint]; ring
  have i2 : δ * (((uq hg 1 (by omega))⁻¹ : Kˣ) : K) = 1 := by
    exact (congrArg (· * _) e2.symm).trans (Units.mul_inv _)
  have i3 : (δ ^ 2 - 1) * (((uq hg 2 (by omega))⁻¹ : Kˣ) : K) = 1 := by
    exact (congrArg (· * _) e3.symm).trans (Units.mul_inv _)
  generalize hv : (((uq hg 1 (by omega))⁻¹ : Kˣ) : K) = v at i2
  generalize hu : (((uq hg 2 (by omega))⁻¹ : Kˣ) : K) = u at i3
  rw [sum_filter]
  fin_cases a <;> simp [Fin.sum_univ_succ, vecEight, Adj, edgesEight, e2, e3, e4, e5, hv, hu]
  · ring
  · ring
  · ring
  · set f := δ ^ 4 - 3 * δ ^ 2 + 1 with hf
    have h : δ * (δ ^ 2 - 1) * (δ ^ 3 - 2 * δ + (f * δ * u + f * v) - δ * f) = 0 := by
      linear_combination -hP + f * δ ^ 2 * i3 + f * (δ ^ 2 - 1) * i2 +
        (δ ^ 2 + δ ^ 2 - 1 - δ ^ 2 * (δ ^ 2 - 1)) * hf
    linear_combination v * u * h - (δ ^ 3 - 2 * δ + (f * δ * u + f * v) - δ * f) *
      ((δ ^ 2 - 1) * u * i2 + i3)
  · linear_combination -(δ ^ 4 - 3 * δ ^ 2 + 1) * i3
  · ring
  · linear_combination -(δ ^ 4 - 3 * δ ^ 2 + 1) * i2

/-- The edge weights of `E₆`. -/
noncomputable abbrev weightSix (hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1))) : Fin 6 → Fin 6 → K :=
  wt (vecSix hg)

/-- The edge weights of `E₈`. -/
noncomputable abbrev weightEight (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) : Fin 8 → Fin 8 → K :=
  wt (vecEight hg)

/-- The Temperley–Lieb algebras act on the paths of `E₆`. -/
noncomputable def repSix (hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1))) (h0 : qint δ 12 = 0) (n : ℕ) :
    TLFin K δ n →ₐ[K] Module.End K (Path (Adj (m := 6) edgesSix) n → K) :=
  wRepE (adj_symm _) (w := weightSix hg) (weight_of_eigenvector _ (eigen_six hg h0)).1
    (weight_of_eigenvector _ (eigen_six hg h0)).2 n

/-- The Temperley–Lieb algebras act on the paths of `E₈`. -/
noncomputable def repEight (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) (h0 : qint δ 30 = 0) (n : ℕ) :
    TLFin K δ n →ₐ[K] Module.End K (Path (Adj (m := 8) edgesEight) n → K) :=
  wRepE (adj_symm _) (w := weightEight hg) (weight_of_eigenvector _ (eigen_eight hg h0)).1
    (weight_of_eigenvector _ (eigen_eight hg h0)).2 n

/-! ### The top projector -/

/-- **`p_10` acts by zero on the paths of `E₆`.** -/
theorem jw_six (hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1))) (h0 : qint δ 12 = 0) :
    repSix hg h0 10 (jw δ 10) = 0 := by
  refine wRepE_jw_eq_zero _ _ _ hg (entry allTableSix) (by decide) (fun _ => by decide) ?_
    (by decide)
  intro n hn
  have : ∀ n < 9, ∀ c : Fin 6, entry allTableSix (n + 2) c + entry allTableSix n c =
    ∑ b ∈ univ.filter (Adj edgesSix · c), entry allTableSix (n + 1) b := by decide
  exact this n (by omega)

/-- **`p_28` acts by zero on the paths of `E₈`.** -/
theorem jw_eight (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) (h0 : qint δ 30 = 0) :
    repEight hg h0 28 (jw δ 28) = 0 := by
  refine wRepE_jw_eq_zero _ _ _ hg (entry allTableEight) (by decide) (fun _ => by decide) ?_
    (by decide)
  intro n hn
  have : ∀ n < 27, ∀ c : Fin 8, entry allTableEight (n + 2) c + entry allTableEight n c =
    ∑ b ∈ univ.filter (Adj edgesEight · c), entry allTableEight (n + 1) b := by decide
  exact this n (by omega)

/-- The rank of `p_n` on the paths of `E₆` from the end of the longest arm to `c`. -/
theorem rk_end_six (hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1))) (h0 : qint δ 12 = 0) (n : ℕ)
    (hn : n ≤ 10) (c : Fin 6) : rk (cutE (adj_symm _) (· = 0) c
      (weight_of_eigenvector _ (eigen_six hg h0)).1 (weight_of_eigenvector _ (eigen_six hg h0)).2 n
      (jw δ n)) = fun _ => entry endTableSix n c := by
  refine rk_jw _ _ _ _ hg (entry endTableSix) (by decide) (fun _ => by decide) ?_ n hn c
  intro n hn
  have : ∀ n < 9, ∀ c : Fin 6, entry endTableSix (n + 2) c + entry endTableSix n c =
    ∑ b ∈ univ.filter (Adj edgesSix · c), entry endTableSix (n + 1) b := by decide
  exact this n (by omega)

/-- The rank of `p_n` on the paths of `E₈` from the end of the longest arm to `c`. -/
theorem rk_end_eight (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) (h0 : qint δ 30 = 0) (n : ℕ)
    (hn : n ≤ 28) (c : Fin 8) : rk (cutE (adj_symm _) (· = 0) c
      (weight_of_eigenvector _ (eigen_eight hg h0)).1
      (weight_of_eigenvector _ (eigen_eight hg h0)).2 n (jw δ n)) =
      fun _ => entry endTableEight n c := by
  refine rk_jw _ _ _ _ hg (entry endTableEight) (by decide) (fun _ => by decide) ?_ n hn c
  intro n hn
  have : ∀ n < 27, ∀ c : Fin 8, entry endTableEight (n + 2) c + entry endTableEight n c =
    ∑ b ∈ univ.filter (Adj edgesEight · c), entry endTableEight (n + 1) b := by decide
  exact this n (by omega)

/-- Between the end of the longest arm of `E₆` and itself only `p_5` occurs, with rank `1`; with the
unit object this is the list `0, 6`. -/
theorem ends_six : ∀ n < 11, entry endTableSix n (0 : Fin 6) = if n = 5 then 1 else 0 := by decide

/-- Between the end of the longest arm of `E₈` and itself only `p_9`, `p_17` and `p_27` occur, each
with rank `1`; with the unit object this is the list `0, 10, 18, 28`. -/
theorem ends_eight : ∀ n < 29, entry endTableEight n (0 : Fin 8) =
    if n = 9 ∨ n = 17 ∨ n = 27 then 1 else 0 := by decide

/-! ### The negligible elements -/

section Negl

variable {ε : K} (T : MarkovTower δ ε) (hε : δ * ε = 1)
include hε

theorem isUnit_tau {k : ℕ} (hg : ∀ j ≤ k, IsUnit (qint δ (j + 1))) (m : ℕ) (hm : m < k) :
    IsUnit (T.τ m (jw δ m)) := by
  rw [tau_jw_of_isUnit T hε m (fun j hj => hg j (by omega))
    (fun i hi => jw_spec_of_isUnit δ i fun j hj => hg j (by omega))]
  exact (hg (m + 1) hm).mul ((IsUnit.of_mul_eq_one (a := ε) δ (by rw [mul_comm, hε])).pow _)

/-- **Every negligible element acts by zero on the paths of `E₆`.** -/
theorem negl_six (hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1))) (h0 : qint δ 12 = 0) (N : ℕ)
    (x : TLFin K δ N) (hx : Negl T N x) : repSix hg h0 N x = 0 :=
  wRepE_eq_zero_of_negl _ _ _ T hε (k := 10)
    (fun m hm => jw_spec_of_isUnit δ m fun j hj => hg j (by omega))
    (isUnit_tau T hε hg) (jw_six hg h0) N x hx

/-- **Every negligible element acts by zero on the paths of `E₈`.** -/
theorem negl_eight (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) (h0 : qint δ 30 = 0) (N : ℕ)
    (x : TLFin K δ N) (hx : Negl T N x) : repEight hg h0 N x = 0 :=
  wRepE_eq_zero_of_negl _ _ _ T hε (k := 28)
    (fun m hm => jw_spec_of_isUnit δ m fun j hj => hg j (by omega))
    (isUnit_tau T hε hg) (jw_eight hg h0) N x hx

end Negl

end QOU.HeckeTemperleyLieb.TLExceptional
