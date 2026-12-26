import HeckeTemperleyLieb.QPartitionCombinatorics
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# QOU.Mass.PaddedShapeLevelRational — level-rationality of padded-shape q-dimensions

Lean face of the §8/§10 decisive probe of
`docs/audits/2026-07-03-parabolic-cylinder-channel-interpolation.md`
(`computations/deligne_stable_range_binding_period_probe.py`, 99/99 exact): for a fixed
shape `μ`, the padded family `n ↦ dim_q(μ[n])`, `μ[n] = (n − |μ|, μ)`, is a fixed
rational function of `(q, qⁿ)` — the per-shape restriction property of the Deligne/TL
interpolated level.

The identity factors into two inputs of different kinds, and this file formalizes the
division of labor explicitly:

* **Algebraic content (proved here, sorry-free).** The q-factorial telescope
  `[n]_q! = [n−K]_q! · ∏_{i<K} [n−i]_q` (`qFactorial_telescope`, induction on `K`) and
  its division form (`qFactorial_div_telescope`, where `[n−K]_q!` is a unit).
* **Combinatorial input — now PROVED in general (§HookSplit below).** The hook multiset
  of the padded shape splits as
  `hooks(μ[n]) = {1, …, n−|μ|−μ₁} ⊎ {n − c_j}_{j ≤ μ₁} ⊎ hooks(μ)` with
  `c_j = |μ| + j − 1 − leg_j(μ)` — equivalently `hookProd q (μ[n]) = [n−K]_q! · D` with
  `K = |μ| + μ₁` and `D` the fixed shifted-bracket × `H_q(μ)` factor. Originally
  probe-verified (99/99) and carried as the named hypothesis `hsplit` of
  `qdim_level_rational_of_hook_split`; the general combinatorial proof is
  `hookProd_cons_split` (prepending a first row leaves lower-row hooks unchanged —
  definitionally, `hookLength_cons_succ := rfl` — and the new row-0 hooks split at the
  column bound `B` into shifted brackets and a tail q-factorial). The unconditional
  closed form is `qDim_cons_level_rational`. To dodge ℕ-subtraction rewriting, the
  first row is parametrized as `B + t` (instantiate `t := r − B`); the shape hypothesis
  is only `∀ p ∈ μ, p ≤ B` — no sortedness of `μ` is needed.

Together: `qDim q (μ[n]) = ∏_{i<K} [n−i]_q / D` — numerator a fixed window of
`K = |μ|+μ₁` brackets sliding with the level, denominator level-independent. Each
`[n−i]_q` is Laurent in `qⁿ`, so the family is rational in `(q, qⁿ)` of degree bounded
by `K` — "polynomial in the level", the q-dimension face of Deligne interpolation
\cite{deligne2007-st}.

Ground ring: the combinatorics needs only a commutative product. The core (§Core below) is
stated for an arbitrary weight `f : ℕ → M` on hook lengths, `M` a commutative monoid, and
`hookWeight_level` is the identity cleared of denominators:
`[n]! · D = (∏_{i<K} f(n−i)) · H(μ[n])`. With `f` the quantum integers of the vacuum ring it
holds there with no division. The statements about `qDim` hold over a commutative ring `R`:
the only element divided out is the tail factorial `[n−K]_q!`, which is asked to be a unit.
-/

namespace QOU.Mass.PaddedShapeLevelRational

open QOU.MathlibExt.QPartitionCombinatorics

/-- Leg count of column `j` (0-indexed) in `μ`: the number of parts exceeding `j` —
exactly the `legLen` filter of `Partition.hookLength`. -/
def legCount (mu : Partition) (j : ℕ) : ℕ := (mu.filter (· > j)).length

/-- Legs vanish beyond a column bound: if every part of `μ` is `≤ B` and `B ≤ j`,
column `j` has no legs. -/
theorem legCount_eq_zero {B j : ℕ} (hj : B ≤ j) :
    ∀ mu : Partition, (∀ p ∈ mu, p ≤ B) → legCount mu j = 0 := by
  intro mu
  induction mu with
  | nil => intro _; rfl
  | cons p l ih =>
    intro hB
    have hp : ¬(p > j) := by
      have := hB p List.mem_cons_self
      omega
    simp only [legCount, List.filter_cons]
    rw [if_neg (by simpa using hp)]
    exact ih fun p' hp' => hB p' (List.mem_cons_of_mem _ hp')

/-- **Prepending a first row leaves lower-row hooks unchanged** — definitionally:
`get?` and `drop` on a cons reduce structurally, and legs only count rows below. -/
theorem hookLength_cons_succ (r : ℕ) (mu : Partition) (i j : ℕ) :
    Partition.hookLength (r :: mu) (i + 1) j = Partition.hookLength mu i j := rfl

/-- Row-0 hook of the padded shape at column `j < r`:
`arm + leg + 1 = (r − j − 1) + leg_j(μ) + 1`. -/
theorem hookLength_cons_zero (r : ℕ) (mu : Partition) (j : ℕ) (hj : j < r) :
    Partition.hookLength (r :: mu) 0 j = (r - j - 1) + legCount mu j + 1 := by
  show (if j < r then (r - j - 1) + (mu.filter (· > j)).length + 1 else 0) = _
  rw [if_pos hj]
  rfl

/-! ## Core — hook products of an arbitrary weight -/

section Core

variable {M : Type*} [CommMonoid M]

/-- `f(1) f(2) ⋯ f(N)`: the factorial of the weight `f`. -/
def weightFactorial (f : ℕ → M) (N : ℕ) : M := ∏ j ∈ Finset.range N, f (j + 1)

/-- The product of `f` over the hook lengths of `λ`. -/
def hookWeight (f : ℕ → M) (lam : Partition) : M :=
  ∏ i ∈ Finset.range lam.length,
    ∏ j ∈ Finset.range ((lam[i]?).getD 0), f (Partition.hookLength lam i j)

/-- The last `k` factors of a factorial form a window sliding with `n`. -/
theorem weightFactorial_telescope (f : ℕ → M) (n : ℕ) :
    ∀ k : ℕ, k ≤ n →
      weightFactorial f n = weightFactorial f (n - k) * ∏ i ∈ Finset.range k, f (n - i) := by
  intro k
  induction k with
  | zero => intro _; simp
  | succ k ih =>
    intro h
    rw [ih (Nat.le_of_succ_le h), Finset.prod_range_succ,
      show n - k = n - (k + 1) + 1 from by omega, weightFactorial, Finset.prod_range_succ,
      ← weightFactorial, mul_assoc, mul_comm (∏ i ∈ Finset.range k, f (n - i))]

/-- The descending product is the factorial. -/
theorem prod_desc_eq_weightFactorial (f : ℕ → M) (T : ℕ) :
    (∏ j ∈ Finset.range T, f (T - j)) = weightFactorial f T := by
  rw [weightFactorial, ← Finset.prod_range_reflect]
  refine Finset.prod_congr rfl fun j hj => ?_
  have hjT : j < T := Finset.mem_range.mp hj
  congr 1
  omega

/-- **The hook split for any weight.** For `μ` with all parts `≤ B` and first row `B + t`, the
hook product of `(B+t) :: μ` is the product over the first `B` columns of row 0, times the
factorial of `t`, times the hook product of `μ`. The first row is written `B + t` so that no
subtraction in `ℕ` is needed, and `μ` need not be sorted. -/
theorem hookWeight_cons_split (f : ℕ → M) (mu : Partition) (B t : ℕ)
    (hB : ∀ p ∈ mu, p ≤ B) :
    hookWeight f ((B + t) :: mu) =
      ((∏ j ∈ Finset.range B, f (Partition.hookLength ((B + t) :: mu) 0 j)) *
        weightFactorial f t) * hookWeight f mu := by
  unfold hookWeight
  have hlen : Partition.length ((B + t) :: mu) = mu.length + 1 := rfl
  rw [hlen, Finset.prod_range_succ', mul_comm]
  congr 1
  show (∏ j ∈ Finset.range (B + t), f (Partition.hookLength ((B + t) :: mu) 0 j)) = _
  rw [Finset.prod_range_add]
  congr 1
  rw [← prod_desc_eq_weightFactorial f t]
  refine Finset.prod_congr rfl fun k hk => ?_
  have hk' : k < t := Finset.mem_range.mp hk
  rw [hookLength_cons_zero (B + t) mu (B + k) (by omega),
    legCount_eq_zero (by omega : B ≤ B + k) mu hB]
  congr 1
  omega

/-- **Level-rationality with denominators cleared.** For `λ = (B+t) :: μ` of size `n` and
`K = |μ| + B`, the factorial of `n` times the level-independent factor equals the window
`∏_{i<K} f(n−i)` times the hook product of `λ`. -/
theorem hookWeight_level (f : ℕ → M) (mu : Partition) (B t : ℕ) (hB : ∀ p ∈ mu, p ≤ B) :
    weightFactorial f (Partition.size ((B + t) :: mu)) *
        ((∏ j ∈ Finset.range B, f (Partition.hookLength ((B + t) :: mu) 0 j)) *
          hookWeight f mu) =
      (∏ i ∈ Finset.range (mu.sum + B), f (Partition.size ((B + t) :: mu) - i)) *
        hookWeight f ((B + t) :: mu) := by
  have hsize : Partition.size ((B + t) :: mu) = (B + t) + mu.sum := by simp [Partition.size]
  rw [hookWeight_cons_split f mu B t hB,
    weightFactorial_telescope f _ (mu.sum + B) (by rw [hsize]; omega),
    show Partition.size ((B + t) :: mu) - (mu.sum + B) = t by rw [hsize]; omega]
  ac_rfl

end Core

/-! ## The q-dimension -/

variable {R : Type*} [CommRing R]

/-- The hook product `∏_{x ∈ λ} [h_x]_q` — the denominator fold of `qDim`, named. -/
noncomputable def hookProd (q : R) (lam : Partition) : R :=
  (List.range lam.length).foldl
    (fun acc i =>
      acc * (List.range ((lam[i]?).getD 0)).foldl
        (fun a j => a * qBracket q (Partition.hookLength lam i j))
        1)
    1

/-- `qDim` is definitionally the q-factorial over the named hook product. -/
theorem qDim_eq_fact_mul_inverse_hookProd (q : R) (lam : Partition) :
    qDim q lam = qFactorial q lam.size * Ring.inverse (hookProd q lam) := rfl

/-- `[N]_q!` as a range product of brackets. -/
theorem qFactorial_eq_prod_range (q : R) (N : ℕ) :
    qFactorial q N = ∏ j ∈ Finset.range N, qBracket q (j + 1) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [qFactorial_succ, ih, Finset.prod_range_succ]
    ring

/-- **q-factorial telescope**: `[n]_q! = [n−k]_q! · ∏_{i<k} [n−i]_q` for `k ≤ n`.
The algebraic heart of padded-shape level-rationality: the last `k` brackets of the
q-factorial form a fixed-size window sliding with `n`. -/
theorem qFactorial_telescope (q : R) (n : ℕ) :
    ∀ k : ℕ, k ≤ n →
      qFactorial q n = qFactorial q (n - k) * ∏ i ∈ Finset.range k, qBracket q (n - i) := by
  intro k h
  rw [qFactorial_eq_prod_range q n, qFactorial_eq_prod_range q (n - k)]
  exact weightFactorial_telescope (qBracket q) n k h

/-- Division-free form of the telescope, for downstream `rw` without nonzero
hypotheses. -/
theorem qFactorial_mul_telescope (q : R) (n K : ℕ) (h : K ≤ n) (D : R) :
    qFactorial q n * D =
      qFactorial q (n - K) * ((∏ i ∈ Finset.range K, qBracket q (n - i)) * D) := by
  rw [qFactorial_telescope q n K h]; ring

/-- Division form where `[n−K]_q!` is a unit:
`[n]_q! / ([n−K]_q! · D) = ∏_{i<K} [n−i]_q / D`. -/
theorem qFactorial_div_telescope {q : R} (n K : ℕ) (hu : IsUnit (qFactorial q (n - K)))
    (h : K ≤ n) (D : R) :
    qFactorial q n * Ring.inverse (qFactorial q (n - K) * D) =
      (∏ i ∈ Finset.range K, qBracket q (n - i)) * Ring.inverse D := by
  rw [qFactorial_telescope q n K h, Ring.mul_inverse_rev]
  linear_combination (∏ i ∈ Finset.range K, qBracket q (n - i)) * Ring.inverse D
    * Ring.mul_inverse_cancel _ hu

/-- **Level-rationality of the padded q-dimension** (conditional on the hook split).
If the hook product of `λ = μ[n]` splits off the tail q-factorial —
`hookProd q λ = [|λ|−K]_q! · D` with `K = |μ|+μ₁` and `D` the level-independent
shifted-bracket × `H_q(μ)` factor (the probe-verified combinatorial input, 99/99 exact
for `|μ| ≤ 4`, `n ≤ 12`) — then

  `qDim q λ = ∏_{i<K} [|λ|−i]_q / D`,

a fixed rational function of `(q, q^{|λ|})`: the per-shape Deligne/TL restriction
property. The interpolation-vs-feasibility verdict (audit §10): this per-shape
rationality is exact, while the *sum* over the growing shape set escapes it — the
stable truncation captures a collapsing fraction of `T_q(n)` at `q₀`. -/
theorem qdim_level_rational_of_hook_split {q : R} (lam : Partition) (K : ℕ)
    (hu : IsUnit (qFactorial q (lam.size - K))) (hK : K ≤ lam.size) (D : R)
    (hsplit : hookProd q lam = qFactorial q (lam.size - K) * D) :
    qDim q lam = (∏ i ∈ Finset.range K, qBracket q (lam.size - i)) * Ring.inverse D := by
  rw [qDim_eq_fact_mul_inverse_hookProd, hsplit, qFactorial_div_telescope lam.size K hu hK D]

/-! ## HookSplit — the general combinatorial hook decomposition, proved

Discharges the `hsplit` hypothesis of `qdim_level_rational_of_hook_split` for every
padded shape `(B + t) :: μ` with all parts of `μ` bounded by `B`. Structure:

* prepending a row leaves lower-row hooks untouched (`hookLength_cons_succ`, a `rfl` —
  legs count rows *below*, and `get?`/`drop` on a cons reduce structurally);
* row-0 hooks are `(first − j − 1) + leg_j(μ) + 1` (`hookLength_cons_zero`), and the
  legs vanish beyond the column bound `B` (`legCount_eq_zero`), so columns `≥ B`
  contribute the tail q-factorial `[t]_q!` (`prod_desc_eq_qFactorial`);
* fold-to-product plumbing (`foldl_mul_eq_prod`, `hookProd_eq_prod`) converts the
  `hookProd` fold into `Finset.prod` form where the range splits
  (`Finset.prod_range_succ'`, `Finset.prod_range_add`) apply. -/

/-- Fold-to-product bridge: the multiplicative `List.range` fold is a `Finset.prod`. -/
theorem foldl_mul_eq_prod (f : ℕ → R) :
    ∀ (N : ℕ) (a : R),
      (List.range N).foldl (fun acc j => acc * f j) a = a * ∏ j ∈ Finset.range N, f j := by
  intro N
  induction N with
  | zero => intro a; simp
  | succ N ih =>
    intro a
    rw [List.range_succ, List.foldl_append, ih a]
    show (a * ∏ j ∈ Finset.range N, f j) * f N = _
    rw [Finset.prod_range_succ, mul_assoc]

/-- `hookProd` in `Finset.prod` form. -/
theorem hookProd_eq_prod (q : R) (lam : Partition) :
    hookProd q lam =
      ∏ i ∈ Finset.range lam.length,
        ∏ j ∈ Finset.range ((lam[i]?).getD 0),
          qBracket q (Partition.hookLength lam i j) := by
  unfold hookProd
  rw [foldl_mul_eq_prod (fun i =>
      (List.range ((lam[i]?).getD 0)).foldl
        (fun a j => a * qBracket q (Partition.hookLength lam i j)) 1) lam.length 1,
    one_mul]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [foldl_mul_eq_prod (fun j => qBracket q (Partition.hookLength lam i j))
      ((lam[i]?).getD 0) 1, one_mul]

/-- The descending bracket product is the q-factorial:
`∏_{j<T} [T−j]_q = [T]_q!`. -/
theorem prod_desc_eq_qFactorial (q : R) (T : ℕ) :
    (∏ j ∈ Finset.range T, qBracket q (T - j)) = qFactorial q T := by
  rw [qFactorial_eq_prod_range]
  exact prod_desc_eq_weightFactorial (qBracket q) T

/-- **The general hook split** (the §10 probe's 99/99 fact, proved for every shape):
for `μ` with all parts `≤ B` and first row `B + t`,

  `hookProd q ((B+t) :: μ) = (∏_{j<B} [hook₀(j)]_q · [t]_q!) · hookProd q μ`,

where `hook₀(j)` is the row-0 hook. The first row is parametrized as `B + t` (rather
than `r` with `B ≤ r`) so no ℕ-subtraction rewriting is needed; no sortedness of `μ`
is assumed. -/
theorem hookProd_cons_split (q : R) (mu : Partition) (B t : ℕ)
    (hB : ∀ p ∈ mu, p ≤ B) :
    hookProd q ((B + t) :: mu) =
      ((∏ j ∈ Finset.range B, qBracket q (Partition.hookLength ((B + t) :: mu) 0 j)) *
        qFactorial q t) * hookProd q mu := by
  rw [hookProd_eq_prod q ((B + t) :: mu), hookProd_eq_prod q mu, qFactorial_eq_prod_range]
  exact hookWeight_cons_split (qBracket q) mu B t hB

/-- **Unconditional level-rationality of the padded q-dimension**: for every `μ` with
parts `≤ B` and first row `B + t` (i.e. `μ[n]` at level `n = |μ| + B + t`),

  `qDim q ((B+t) :: μ) = ∏_{i<K} [n − i]_q / D`,   `K = |μ| + B`,

with `D` the level-independent row-0-window × `hookProd μ` factor. The hook-split
hypothesis of `qdim_level_rational_of_hook_split` is discharged by
`hookProd_cons_split` — no conditional input remains. -/
theorem qDim_cons_level_rational {q : R} (mu : Partition) (B t : ℕ)
    (hu : IsUnit (qFactorial q t)) (hB : ∀ p ∈ mu, p ≤ B) :
    qDim q ((B + t) :: mu) =
      (∏ i ∈ Finset.range (mu.sum + B),
        qBracket q (Partition.size ((B + t) :: mu) - i)) *
      Ring.inverse ((∏ j ∈ Finset.range B, qBracket q (Partition.hookLength ((B + t) :: mu) 0 j)) *
        hookProd q mu) := by
  have hsize : Partition.size ((B + t) :: mu) = (B + t) + mu.sum := by
    simp [Partition.size]
  have hK : mu.sum + B ≤ Partition.size ((B + t) :: mu) := by
    rw [hsize]; omega
  have hsub : Partition.size ((B + t) :: mu) - (mu.sum + B) = t := by rw [hsize]; omega
  have hsplit : hookProd q ((B + t) :: mu) =
      qFactorial q (Partition.size ((B + t) :: mu) - (mu.sum + B)) *
        ((∏ j ∈ Finset.range B, qBracket q (Partition.hookLength ((B + t) :: mu) 0 j)) *
          hookProd q mu) := by
    rw [hookProd_cons_split q mu B t hB]
    rw [hsub]
    ring
  exact qdim_level_rational_of_hook_split ((B + t) :: mu) (mu.sum + B) (by rwa [hsub]) hK _ hsplit

end QOU.Mass.PaddedShapeLevelRational
