/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic
import QOU.MassTheory.QTetrahedronAlgebraBridge

/-!
# The balanced Racah sum: integrality, and the q-Schulten–Gordon recursion

Human statement (semantic equivalent, see
`docs/audits/2026-12-04-racah-schulten-gordon.md`):

* **§1 Integrality (proved).** Let `R` be any commutative ring and `q` a unit of `R`. Put
  `[n] = q^(n-1) + q^(n-3) + ⋯ + q^(-(n-1))` (the balanced quantum integer) and
  `[n]! = [1][2]⋯[n]`. For integer spins `j₁ … j₆` (edges `j₁ j₄`, `j₂ j₅`, `j₃ j₆` opposite),
  every term `(-1)^z [z+1]! / Π [part]!` of the Racah sum of the quantum 6j symbol is the
  element `(-1)^z [z+1] · (balanced q-multinomial)` of `R`: we prove the clearing identity
  `racahTermB · Π [part]! = [z+1]!`. Taking `R = ℤ[q, q⁻¹]` this says the Racah sum lies in
  `ℤ[q, q⁻¹]`. Over a field in which no `[n]!` vanishes, `racahSumB` *equals* the classical
  Racah sum of quotients (`racahSumB_eq_quotients`).
* **§2 The recursion (cited, named hypothesis).** `QSchultenGordon q` is Taylor–Woodward,
  Prop. 4.1.1, rewritten for the Racah sum (the triangle coefficients `Δ` cancel the square
  roots of TW's `Q`, leaving coefficients that are products of balanced quantum integers).
* **§3 Leonard column (proved from §2).** Under the recursion, over a field where every
  `[n]`, `n ≥ 1`, is non-zero, the Racah-sum column in one edge is its bottom value times the
  overlap column `overlapColumn` of the tridiagonal data — the same object whose rows obey
  `ChannelLeonardDuality.row_three_term`.
* **§4 Why the recursion does not prove integrality (proved).** The leading coefficient of
  the recursion contains `[2j]` with `2j ≥ 2`, which is not a unit of any ring that has a ring
  map to `ℤ` sending `q ↦ 1` (for example `ℤ[q, q⁻¹]`). So stepping the recursion divides by
  non-units: it gives integrality only over `ℤ[q, q⁻¹][1/[n] : n ≥ 1]`. The term-wise
  q-multinomial argument of §1 is the uniform proof over `ℤ[q, q⁻¹]` itself.

No `sorry`, no axiom, no `ℝ`/`ℂ`, no empirical value.
-/

set_option autoImplicit false

namespace QOU.MassTheory.RacahSchultenGordon

open Finset QOU.MassEndomorphism

variable {R : Type*} [CommRing R]

/-! ## §1. Balanced quantum integers and the Racah sum -/

/-- Balanced quantum integer `[n] = q^(n-1) + q^(n-3) + ⋯ + q^(-(n-1))`, by the rule
`[n+1] = q^n + q⁻¹ [n]`. -/
def qintB (q : Rˣ) : ℕ → R
  | 0 => 0
  | n + 1 => (q : R) ^ n + ((q⁻¹ : Rˣ) : R) * qintB q n

/-- Balanced `q`-additivity: `[m+n] = q^(-n) [m] + q^m [n]`. -/
theorem qintB_add (q : Rˣ) (m : ℕ) : ∀ n : ℕ,
    qintB q (m + n) = ((q⁻¹ : Rˣ) : R) ^ n * qintB q m + (q : R) ^ m * qintB q n
  | 0 => by simp [qintB]
  | n + 1 => by
    have ih := qintB_add q m n
    show (q : R) ^ (m + n) + ((q⁻¹ : Rˣ) : R) * qintB q (m + n) = _
    rw [ih]
    simp only [qintB]
    ring

/-- Balanced quantum factorial `[n]! = [1][2]⋯[n]`. -/
def qfactB (q : Rˣ) : ℕ → R
  | 0 => 1
  | n + 1 => qintB q (n + 1) * qfactB q n

theorem qfactB_succ (q : Rˣ) (n : ℕ) : qfactB q (n + 1) = qintB q (n + 1) * qfactB q n := rfl

/-- Balanced Gaussian binomial `[a+b choose a]`, by the balanced `q`-Pascal rule. -/
def gaussB (q : Rˣ) : ℕ → ℕ → R
  | 0, _ => 1
  | _ + 1, 0 => 1
  | a + 1, b + 1 => ((q⁻¹ : Rˣ) : R) ^ (b + 1) * gaussB q a (b + 1)
      + (q : R) ^ (a + 1) * gaussB q (a + 1) b

/-- The balanced Gaussian binomial clears the factorials: `G a b · [a]! · [b]! = [a+b]!`. -/
theorem gaussB_mul_qfactB (q : Rˣ) : ∀ a b : ℕ,
    gaussB q a b * qfactB q a * qfactB q b = qfactB q (a + b)
  | 0, b => by simp [gaussB, qfactB]
  | a + 1, 0 => by simp [gaussB, qfactB]
  | a + 1, b + 1 => by
    have h1 := gaussB_mul_qfactB q a (b + 1)
    have h2 := gaussB_mul_qfactB q (a + 1) b
    have hq : ((q⁻¹ : Rˣ) : R) ^ (b + 1) * qintB q (a + 1) + (q : R) ^ (a + 1) * qintB q (b + 1)
        = qintB q (a + b + 1 + 1) := by
      rw [show a + b + 1 + 1 = (a + 1) + (b + 1) by omega]
      exact (qintB_add q (a + 1) (b + 1)).symm
    rw [show a + (b + 1) = a + b + 1 by omega] at h1
    rw [show a + 1 + b = a + b + 1 by omega] at h2
    calc gaussB q (a + 1) (b + 1) * qfactB q (a + 1) * qfactB q (b + 1)
        = ((q⁻¹ : Rˣ) : R) ^ (b + 1) * qintB q (a + 1)
            * (gaussB q a (b + 1) * qfactB q a * qfactB q (b + 1))
          + (q : R) ^ (a + 1) * qintB q (b + 1)
            * (gaussB q (a + 1) b * qfactB q (a + 1) * qfactB q b) := by
            simp only [gaussB, qfactB_succ]; ring
      _ = (((q⁻¹ : Rˣ) : R) ^ (b + 1) * qintB q (a + 1)
            + (q : R) ^ (a + 1) * qintB q (b + 1)) * qfactB q (a + b + 1) := by
            rw [h1, h2]; ring
      _ = qfactB q (a + 1 + (b + 1)) := by
            rw [hq, show a + 1 + (b + 1) = (a + b + 1) + 1 by omega]; rfl

/-- Balanced `q`-multinomial of a list of parts. -/
def qmultB (q : Rˣ) : List ℕ → R
  | [] => 1
  | p :: ps => gaussB q p ps.sum * qmultB q ps

theorem qmultB_mul_prod (q : Rˣ) : ∀ ps : List ℕ,
    qmultB q ps * (ps.map (qfactB q)).prod = qfactB q ps.sum
  | [] => by simp [qmultB, qfactB]
  | p :: ps => by
    have ih := qmultB_mul_prod q ps
    simp only [qmultB, List.map_cons, List.prod_cons, List.sum_cons]
    calc gaussB q p ps.sum * qmultB q ps * (qfactB q p * (ps.map (qfactB q)).prod)
        = gaussB q p ps.sum * qfactB q p * (qmultB q ps * (ps.map (qfactB q)).prod) := by ring
      _ = qfactB q (p + ps.sum) := by rw [ih, gaussB_mul_qfactB]

/-- The seven factorial arguments of the Racah term at index `z`: the four face excesses
`z - a_i` and the three opposite-pair deficits `b_k - z`. -/
def parts (j₁ j₂ j₃ j₄ j₅ j₆ z : ℕ) : List ℕ :=
  [z - (j₁ + j₂ + j₃), z - (j₁ + j₅ + j₆), z - (j₂ + j₄ + j₆), z - (j₃ + j₄ + j₅),
   (j₁ + j₂ + j₄ + j₅) - z, (j₁ + j₃ + j₄ + j₆) - z, (j₂ + j₃ + j₅ + j₆) - z]

/-- Lower end of the Racah range: the largest face sum. -/
def lo (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ) : ℕ :=
  max (max (j₁ + j₂ + j₃) (j₁ + j₅ + j₆)) (max (j₂ + j₄ + j₆) (j₃ + j₄ + j₅))

/-- Upper end of the Racah range: the smallest opposite-pair sum. -/
def hi (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ) : ℕ :=
  min (min (j₁ + j₂ + j₄ + j₅) (j₁ + j₃ + j₄ + j₆)) (j₂ + j₃ + j₅ + j₆)

/-- On the Racah range the parts sum to `z` (each edge lies in two faces and two pairs). -/
theorem parts_sum (j₁ j₂ j₃ j₄ j₅ j₆ z : ℕ)
    (hz : z ∈ Icc (lo j₁ j₂ j₃ j₄ j₅ j₆) (hi j₁ j₂ j₃ j₄ j₅ j₆)) :
    (parts j₁ j₂ j₃ j₄ j₅ j₆ z).sum = z := by
  simp only [lo, hi, Finset.mem_Icc, max_le_iff, le_min_iff] at hz
  simp only [parts, List.sum_cons, List.sum_nil]
  omega

/-- The balanced Racah term without its sign: `[z+1] · (balanced q-multinomial of the parts)`. -/
def racahTermB (q : Rˣ) (j₁ j₂ j₃ j₄ j₅ j₆ z : ℕ) : R :=
  qintB q (z + 1) * qmultB q (parts j₁ j₂ j₃ j₄ j₅ j₆ z)

/-- **Racah integrality (balanced).** On the Racah range,
`racahTermB · Π [part]! = [z+1]!`. -/
theorem racahTermB_mul_denominators (q : Rˣ) (j₁ j₂ j₃ j₄ j₅ j₆ z : ℕ)
    (hz : z ∈ Icc (lo j₁ j₂ j₃ j₄ j₅ j₆) (hi j₁ j₂ j₃ j₄ j₅ j₆)) :
    racahTermB q j₁ j₂ j₃ j₄ j₅ j₆ z * ((parts j₁ j₂ j₃ j₄ j₅ j₆ z).map (qfactB q)).prod
      = qfactB q (z + 1) := by
  unfold racahTermB
  rw [mul_assoc, qmultB_mul_prod, parts_sum _ _ _ _ _ _ _ hz, qfactB_succ]

/-- The balanced Racah sum `Σ_z (-1)^z [z+1]! / Π [part]!`, written division-free. -/
def racahSumB (q : Rˣ) (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ) : R :=
  ∑ z ∈ Icc (lo j₁ j₂ j₃ j₄ j₅ j₆) (hi j₁ j₂ j₃ j₄ j₅ j₆),
    (-1 : R) ^ z * racahTermB q j₁ j₂ j₃ j₄ j₅ j₆ z

private theorem isUnit_list_prod_map {f : ℕ → R} (hf : ∀ n, IsUnit (f n)) :
    ∀ l : List ℕ, IsUnit (l.map f).prod
  | [] => by simp
  | a :: l => by
    rw [List.map_cons, List.prod_cons]
    exact (hf a).mul (isUnit_list_prod_map hf l)

/-- **Semantic bridge.** When every balanced quantum factorial is a unit (over a field: none
vanishes), `racahSumB` is the classical Racah sum of quotients of quantum factorials
(`Ring.inverse` for division). -/
theorem racahSumB_eq_quotients (q : Rˣ)
    (hq : ∀ n, IsUnit (qfactB q n)) (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ) :
    racahSumB q j₁ j₂ j₃ j₄ j₅ j₆ =
      ∑ z ∈ Icc (lo j₁ j₂ j₃ j₄ j₅ j₆) (hi j₁ j₂ j₃ j₄ j₅ j₆),
        (-1 : R) ^ z * (qfactB q (z + 1)
          * Ring.inverse ((parts j₁ j₂ j₃ j₄ j₅ j₆ z).map (qfactB q)).prod) := by
  unfold racahSumB
  refine Finset.sum_congr rfl fun z hz => ?_
  have hu := isUnit_list_prod_map hq (parts j₁ j₂ j₃ j₄ j₅ j₆ z)
  have e := Ring.mul_inverse_cancel _ hu
  have h := racahTermB_mul_denominators q _ _ _ _ _ _ _ hz
  rw [← h]
  linear_combination (-(-1 : R) ^ z * racahTermB q j₁ j₂ j₃ j₄ j₅ j₆ z) * e

/-! ## §2. The q-Schulten–Gordon recursion (Taylor–Woodward Prop. 4.1.1), Racah form -/

/-- Triangle condition. -/
def Tri (a b c : ℕ) : Prop := a ≤ b + c ∧ b ≤ a + c ∧ c ≤ a + b

instance (a b c : ℕ) : Decidable (Tri a b c) := by unfold Tri; infer_instance

/-- Racah sum as a function of the edge `j = j₁`, set to `0` when a face through `j` fails
the triangle condition (the convention `Δ = 0` of the 6j symbol). -/
def racahCol (q : Rˣ) (j₂ j₃ j₄ j₅ j₆ : ℕ) (j : ℕ) : R :=
  if Tri j j₂ j₃ ∧ Tri j j₅ j₆ then racahSumB q j j₂ j₃ j₄ j₅ j₆ else 0

/-- Upward factor of a face `(j, b, c)`: `[j+1+b-c][j+1-b+c]`. -/
def upF (q : Rˣ) (j b c : ℕ) : R := qintB q (j + 1 + b - c) * qintB q (j + 1 + c - b)

/-- Downward factor of a face `(j, b, c)`: `[b+c+1-j][b+c+1+j]`. -/
def dnF (q : Rˣ) (j b c : ℕ) : R := qintB q (b + c + 1 - j) * qintB q (b + c + 1 + j)

/-- Taylor–Woodward's middle coefficient `P(j₂₃)` in our labels
(`j₂₃ = j`, `j₁₂ = j₂`, `j₁₃ = j₃`, `j₁₄ = j₄`, `j₃₄ = j₅`, `j₂₄ = j₆`). -/
def midP (q : Rˣ) (j j₂ j₃ j₄ j₅ j₆ : ℕ) : R :=
  qintB q (2 * j) * qintB q (2 * j + 1) * qintB q (2 * j + 2)
      * qintB q (j₄ + j₃ + j₅ + 1) * qintB q (j₃ + j₅ - j₄)
    - qintB q (2 * j) * qintB q (j₂ + j₃ - j) * qintB q (j₂ + j - j₃ + 1)
      * qintB q (j₆ + j₅ - j) * qintB q (j₆ + j - j₅ + 1)
    - qintB q (2 * j + 2) * qintB q (j₂ + j + j₃ + 1) * qintB q (j₃ + j - j₂)
      * qintB q (j₆ + j₅ + j + 1) * qintB q (j₅ + j - j₆)

/-- Leading (upward) coefficient of the recursion: `[2j] · up(j,j₂,j₃) · up(j,j₅,j₆)`. -/
def coefUp (q : Rˣ) (j j₂ j₃ j₅ j₆ : ℕ) : R :=
  qintB q (2 * j) * upF q j j₂ j₃ * upF q j j₅ j₆

/-- Trailing (downward) coefficient: `[2j+2] · dn(j,j₂,j₃) · dn(j,j₅,j₆)`. -/
def coefDn (q : Rˣ) (j j₂ j₃ j₅ j₆ : ℕ) : R :=
  qintB q (2 * j + 2) * dnF q j j₂ j₃ * dnF q j j₅ j₆

/-- **Named hypothesis: the q-Schulten–Gordon recursion in Racah form.**

Cited result: arxiv-math-0305113v3#proposition:4.1.1

Taylor–Woodward (2005), Prop. 4.1.1, states the recursion for the unitary 6j symbol
`Δ(j,j₂,j₃) Δ(j,j₅,j₆) Δ(j₂,j₄,j₆) Δ(j₃,j₄,j₅) · S(j)`. Dividing by the `Δ` product, the
ratios `Q(j) Δ(j-1)/Δ(j)` and `Q(j+1) Δ(j+1)/Δ(j)` are the products `dnF·dnF` and
`upF·upF` (square roots cancel), giving the statement below. TW print the second face of
`Q` as `[j₂₄+j₃₄−j₂₃+1][j₂₄+j₃₄−j₂₃]`; the form consistent with face symmetry (and with the
exact checks in the audit) is `[j₂₄+j₂₃−j₃₄][j₂₄+j₃₄−j₂₃+1]`, used here.
Status: the rows with `j ≥ 1` and plain Racah sums at `j ± 1` are proved in
`RacahSchultenGordonProof.lean` (`qSchultenGordon_proved`, q-Zeilberger certificate); the
Leonard column follows unconditionally (`racahCol_eq_overlap_proved`). This `Δ = 0` form is
proved in full in `RacahSchultenGordonBoundary.lean` (`qSchultenGordon_holds`): above the top
the Racah window is empty. -/
def QSchultenGordon (q : Rˣ) : Prop :=
  ∀ j j₂ j₃ j₄ j₅ j₆ : ℕ, Tri j₂ j₄ j₆ → Tri j₃ j₄ j₅ → Tri j j₂ j₃ → Tri j j₅ j₆ →
    coefUp q j j₂ j₃ j₅ j₆ * racahCol q j₂ j₃ j₄ j₅ j₆ (j + 1)
      + midP q j j₂ j₃ j₄ j₅ j₆ * racahCol q j₂ j₃ j₄ j₅ j₆ j
      + coefDn q j j₂ j₃ j₅ j₆ * (if j = 0 then 0 else racahCol q j₂ j₃ j₄ j₅ j₆ (j - 1)) = 0

/-! ## §3. Leonard column: the recursion makes the Racah column an overlap column -/

/-- The recursion data started at the bottom edge `j₀`, as units (every `[n]`, `n ≥ 1`, a unit;
over a field: non-zero). -/
noncomputable def colA (q : Rˣ) (hq : ∀ n, 0 < n → IsUnit (qintB q n))
    (j₀ j₂ j₃ j₅ j₆ : ℕ) (hj₀ : 1 ≤ j₀) (h23 : j₃ ≤ j₀ + j₂ ∧ j₂ ≤ j₀ + j₃)
    (h56 : j₆ ≤ j₀ + j₅ ∧ j₅ ≤ j₀ + j₆) : ℕ → Rˣ :=
  fun n => IsUnit.unit (a := coefUp q (j₀ + n) j₂ j₃ j₅ j₆) (by
    unfold coefUp upF
    exact ((hq _ (by omega)).mul ((hq _ (by omega)).mul (hq _ (by omega)))).mul
      ((hq _ (by omega)).mul (hq _ (by omega))))

/-- **Leonard column theorem (conditional on `QSchultenGordon`).** Fix the edges
`j₂ … j₆` (faces `(j₂,j₄,j₆)`, `(j₃,j₄,j₅)` admissible) and let `j₀ ≥ 1` be the bottom of
the admissible range of the edge `j`. Over a commutative ring where every `[n]`, `n ≥ 1`, is a
unit (over a field: non-zero),
each admissible value `S(j₀+n)` of the Racah column equals `S(j₀)` times the overlap
column `overlapColumn a b c 0 n` of the tridiagonal data
`a n = coefUp(j₀+n)`, `b n = midP(j₀+n)`, `c n = coefDn(j₀+n)`. -/
theorem racahCol_eq_overlap {K : Type*} [CommRing K] (q : Kˣ)
    (hSG : QSchultenGordon q) (hq : ∀ n, 0 < n → IsUnit (qintB q n))
    (j₀ j₂ j₃ j₄ j₅ j₆ : ℕ) (h246 : Tri j₂ j₄ j₆) (h345 : Tri j₃ j₄ j₅)
    (hj₀ : 1 ≤ j₀) (hbot : Tri j₀ j₂ j₃ ∧ Tri j₀ j₅ j₆)
    (hbelow : ¬ (Tri (j₀ - 1) j₂ j₃ ∧ Tri (j₀ - 1) j₅ j₆)) :
    ∀ n, (Tri (j₀ + n) j₂ j₃ ∧ Tri (j₀ + n) j₅ j₆) →
      racahCol q j₂ j₃ j₄ j₅ j₆ (j₀ + n) = racahCol q j₂ j₃ j₄ j₅ j₆ j₀ *
        overlapColumn
          (colA q hq j₀ j₂ j₃ j₅ j₆ hj₀ ⟨hbot.1.2.2.trans (by omega), hbot.1.2.1⟩
            ⟨hbot.2.2.2.trans (by omega), hbot.2.2.1⟩)
          (fun n => midP q (j₀ + n) j₂ j₃ j₄ j₅ j₆)
          (fun n => coefDn q (j₀ + n) j₂ j₃ j₅ j₆) 0 n := by
  set S := racahCol q j₂ j₃ j₄ j₅ j₆ with hS
  set A := colA q hq j₀ j₂ j₃ j₅ j₆ hj₀ ⟨hbot.1.2.2.trans (by omega), hbot.1.2.1⟩
    ⟨hbot.2.2.2.trans (by omega), hbot.2.2.1⟩ with hA
  set p := overlapColumn A (fun n => midP q (j₀ + n) j₂ j₃ j₄ j₅ j₆)
    (fun n => coefDn q (j₀ + n) j₂ j₃ j₅ j₆) 0 with hp
  have hAval : ∀ n, (A n : K) = coefUp q (j₀ + n) j₂ j₃ j₅ j₆ := fun n => rfl
  -- admissibility of the edge is an interval containing `j₀`
  have hint : ∀ m, (Tri (j₀ + m + 1) j₂ j₃ ∧ Tri (j₀ + m + 1) j₅ j₆) →
      (Tri (j₀ + m) j₂ j₃ ∧ Tri (j₀ + m) j₅ j₆) := by
    intro m hm
    obtain ⟨⟨a1, a2, a3⟩, ⟨b1, b2, b3⟩⟩ := hbot
    obtain ⟨⟨c1, c2, c3⟩, ⟨d1, d2, d3⟩⟩ := hm
    exact ⟨⟨by omega, by omega, by omega⟩, ⟨by omega, by omega, by omega⟩⟩
  have hS0 : S (j₀ - 1) = 0 := by
    simp only [hS, racahCol, if_neg hbelow]
  -- row of the recursion at `j₀ + m`
  have row : ∀ m, (Tri (j₀ + m) j₂ j₃ ∧ Tri (j₀ + m) j₅ j₆) →
      coefUp q (j₀ + m) j₂ j₃ j₅ j₆ * S (j₀ + m + 1)
        + midP q (j₀ + m) j₂ j₃ j₄ j₅ j₆ * S (j₀ + m)
        + coefDn q (j₀ + m) j₂ j₃ j₅ j₆ * (if j₀ + m = 0 then 0 else S (j₀ + m - 1)) = 0 :=
    fun m hm => hSG (j₀ + m) j₂ j₃ j₄ j₅ j₆ h246 h345 hm.1 hm.2
  have key : ∀ m, (Tri (j₀ + m + 1) j₂ j₃ ∧ Tri (j₀ + m + 1) j₅ j₆) →
      S (j₀ + m) = S j₀ * p m ∧ S (j₀ + m + 1) = S j₀ * p (m + 1) := by
    intro m
    induction m with
    | zero =>
      intro _
      refine ⟨by simp [hp, overlapColumn], ?_⟩
      have r := row 0 (by simpa using hbot)
      simp only [if_neg (by omega : j₀ ≠ 0), hS0, mul_zero, add_zero] at r
      have hu : (A 0 : K) * S (j₀ + 1) = (A 0 : K) * (S j₀ * p 1) := by
        have : (A 0 : K) * (S j₀ * p 1) = S j₀ * (0 - midP q (j₀ + 0) j₂ j₃ j₄ j₅ j₆) := by
          simp only [hp, overlapColumn]
          rw [show ∀ u v : K, (A 0 : K) * (u * (((A 0)⁻¹ : Kˣ) * v))
              = ((A 0 : K) * ((A 0)⁻¹ : Kˣ)) * (u * v) from fun u v => by ring,
            Units.mul_inv, one_mul]
        rw [this, hAval]
        simp only [Nat.add_zero]
        linear_combination r
      simpa using (Units.mul_right_inj (A 0)).mp hu
    | succ k ih =>
      intro hk
      have hk' := hint (k + 1) (by simpa [Nat.add_assoc] using hk)
      have ih' := ih (by simpa [Nat.add_assoc] using hk')
      refine ⟨by simpa [Nat.add_assoc] using ih'.2, ?_⟩
      have r := row (k + 1) (by simpa [Nat.add_assoc] using hk')
      rw [if_neg (by omega : j₀ + (k + 1) ≠ 0),
        show j₀ + (k + 1) - 1 = j₀ + k by omega,
        show j₀ + (k + 1) + 1 = j₀ + (k + 1 + 1) by omega] at r
      have hu : (A (k + 1) : K) * S (j₀ + (k + 1) + 1)
          = (A (k + 1) : K) * (S j₀ * p (k + 1 + 1)) := by
        have : (A (k + 1) : K) * (S j₀ * p (k + 2)) =
            S j₀ * ((0 - midP q (j₀ + (k + 1)) j₂ j₃ j₄ j₅ j₆) * p (k + 1)
              - coefDn q (j₀ + (k + 1)) j₂ j₃ j₅ j₆ * p k) := by
          simp only [hp, overlapColumn]
          rw [show ∀ u v : K, (A (k + 1) : K) * (u * (((A (k + 1))⁻¹ : Kˣ) * v))
              = ((A (k + 1) : K) * ((A (k + 1))⁻¹ : Kˣ)) * (u * v) from fun u v => by ring,
            Units.mul_inv, one_mul]
        rw [show k + 1 + 1 = k + 2 by omega, this, hAval,
          show j₀ + (k + 1) + 1 = j₀ + (k + 1 + 1) by omega]
        have e1 : S (j₀ + (k + 1)) = S j₀ * p (k + 1) := by simpa [Nat.add_assoc] using ih'.2
        have e0 : S (j₀ + k) = S j₀ * p k := ih'.1
        linear_combination r - midP q (j₀ + (k + 1)) j₂ j₃ j₄ j₅ j₆ * e1
          - coefDn q (j₀ + (k + 1)) j₂ j₃ j₅ j₆ * e0
      exact (Units.mul_right_inj (A (k + 1))).mp hu
  intro n hn
  cases n with
  | zero => simp [hp, overlapColumn]
  | succ m => exact (key m (by simpa [Nat.add_assoc] using hn)).2.trans (by rfl)

/-! ## §4. The recursion alone does not give integrality over `ℤ[q, q⁻¹]` -/

/-- Under any ring map to `ℤ` sending `q ↦ 1`, the balanced `[n]` goes to `n`. -/
theorem map_qintB_of_q_one (q : Rˣ) (φ : R →+* ℤ) (hφ : φ (q : R) = 1) :
    ∀ n, φ (qintB q n) = n
  | 0 => by simp [qintB]
  | n + 1 => by
    have hinv : φ ((q⁻¹ : Rˣ) : R) = 1 := by
      have h := congrArg φ (Units.mul_inv q)
      rw [map_mul, map_one, hφ, one_mul] at h
      exact h
    simp only [qintB, map_add, map_mul, map_pow, hφ, hinv, one_pow, one_mul,
      map_qintB_of_q_one q φ hφ n]
    push_cast; ring

/-- `[n]` with `n ≥ 2` is not a unit in any ring with a ring map to `ℤ` sending `q ↦ 1`
(e.g. `ℤ[q, q⁻¹]`, evaluation at `q = 1`). -/
theorem qintB_not_isUnit (q : Rˣ) (φ : R →+* ℤ) (hφ : φ (q : R) = 1) {n : ℕ} (hn : 2 ≤ n) :
    ¬ IsUnit (qintB q n) := by
  intro hu
  have h := hu.map φ
  rw [map_qintB_of_q_one q φ hφ n, Int.isUnit_iff] at h
  omega

/-- **The leading coefficient of the recursion is never a unit of `ℤ[q, q⁻¹]`** for an
edge `j ≥ 1`: it contains the factor `[2j]`. So the recursion determines the column only after
inverting quantum integers; integrality over `ℤ[q, q⁻¹]` comes from §1, not from §2. -/
theorem coefUp_not_isUnit (q : Rˣ) (φ : R →+* ℤ) (hφ : φ (q : R) = 1)
    {j : ℕ} (hj : 1 ≤ j) (j₂ j₃ j₅ j₆ : ℕ) :
    ¬ IsUnit (coefUp q j j₂ j₃ j₅ j₆) := by
  intro hu
  unfold coefUp at hu
  exact qintB_not_isUnit q φ hφ (by omega : 2 ≤ 2 * j)
    (isUnit_of_mul_isUnit_left (isUnit_of_mul_isUnit_left hu))

end QOU.MassTheory.RacahSchultenGordon
