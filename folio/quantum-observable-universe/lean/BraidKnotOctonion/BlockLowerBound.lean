import BraidKnotOctonion.CellFormPositive
import BraidKnotOctonion.CellModuleRowColumn
import BraidKnotOctonion.SchurWeylMarkovWeights
import BraidKnotOctonion.MarkovConventionD
import Mathlib.Order.WellFounded

/-!
# Trace-dominant and PSD-dominant blocks of a Hecke algebra element

Let `R` be a linearly ordered commutative ring, `q > 0` a unit, and `H = H_{n+1}(q²)`. Its blocks at
generic `q` are indexed by the partitions `λ` of `n + 1`; the block of `λ` acts on the cell module
`S^λ`, which carries a positive definite form `gram` with `⟨σ_i v, w⟩ = ⟨v, σ_i w⟩`
(`CellFormPositive.gram_pos`).

* `IsTraceDominant q λ`: the weight `|s_λ(q, q⁻¹)|` of the block in the Markov trace is as large as
  that of every other block. The Markov trace is `Σ_λ s_λ(q, q⁻¹)/[2]^{n+1} · χ^λ`
  (`SchurWeylMarkovWeights.markov_trace_eq_sum_schur`), so the common factor `[2]^{n+1} > 0` is left
  out.
* `LowerBound q x λ a b`: `a ⟨v, v⟩ ≤ b ⟨x v, v⟩` on `S^λ`; for `b > 0` this says that the
  symmetric part of `x` on `S^λ` is at least `a/b`.
* `IsPSDDominant q x λ`: every lower bound of the block of `λ` is a lower bound of every block.
  Over the real numbers it says that the smallest eigenvalue of the symmetric part of `x` over all
  blocks is reached on `S^λ`.

Results:

* `exists_isPSDDominant`: a PSD-dominant block exists, for every element.
* `isTraceDominant_iff`: the trace-dominant block is unique; it is the one-row partition.
* `not_isPSDDominant_rowPart`: for a product of an odd number of crossings, each a non-zero
  non-negative combination of a braid generator and its inverse, the one-row partition is not
  PSD-dominant. On one row every such crossing is a positive scalar, on one column a negative one.
* `traceOrthogonal`: so for such a product no block is dominant in both senses.

No eigenvalue, square root or division enters: the statements hold over every linearly ordered
commutative ring.

-- Ref: [mathas1999] Mathas (1999), §2.1 and §3.2, for the cell modules and their form
-/

namespace QOU.BraidKnot.BlockLowerBound

open Finset
open QOU.Hecke.IwahoriHecke
open QOU.BraidKnot.MurphyCellular
open QOU.BraidKnot.MurphyGram
open QOU.BraidKnot.CellFormPositive
open QOU.BraidKnot.CellModuleRowColumn
open QOU.Mathlib (partitionShape partitionShape_card partitionShape_injective)
open QOU.SchurWeyl.MarkovWeights (schurTwo schurTwo_eq_zero_of_three_rows schurTwo_of_two_rows)

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {n : ℕ}
  (q : R) [Invertible q]

/-! ### The two selections -/

/-- `a ⟨v, v⟩ ≤ b ⟨x v, v⟩` for every `v` in the cell module `S^λ`. -/
def LowerBound (x : QOU.Hecke.IwahoriHecke R (q ^ 2) n) (p : Nat.Partition (n + 1)) (a b : R) :
    Prop :=
  ∀ v : cellModule R (q ^ 2) p, a * gram R (q ^ 2) p v v ≤ b * gram R (q ^ 2) p (x • v) v

/-- **`λ` is PSD-dominant for `x`**: the block of `λ` has the smallest value of the symmetric part
of `x`, among all blocks. -/
def IsPSDDominant (x : QOU.Hecke.IwahoriHecke R (q ^ 2) n) (p : Nat.Partition (n + 1)) : Prop :=
  ∀ a b : R, 0 < b → LowerBound q x p a b → ∀ r, LowerBound q x r a b

/-- **`λ` is trace-dominant**: its weight in the Markov trace has the largest absolute value. -/
def IsTraceDominant (p : Nat.Partition (n + 1)) : Prop :=
  ∀ r : Nat.Partition (n + 1),
    |schurTwo q (⅟q) (partitionShape r)| ≤ |schurTwo q (⅟q) (partitionShape p)|

/-- **Trace and PSD orthogonality** of an element `x`: both kinds of dominant block exist, and no
block is dominant in both senses. -/
def TraceOrthogonal (x : QOU.Hecke.IwahoriHecke R (q ^ 2) n) : Prop :=
  (∃ p : Nat.Partition (n + 1), IsTraceDominant q p) ∧
    (∃ p : Nat.Partition (n + 1), IsPSDDominant q x p) ∧
      ∀ p : Nat.Partition (n + 1), ¬ (IsTraceDominant q p ∧ IsPSDDominant q x p)

variable {q}

/-! ### A PSD-dominant block exists -/

theorem LowerBound.mono (hq : 0 < q) {x : QOU.Hecke.IwahoriHecke R (q ^ 2) n}
    {p : Nat.Partition (n + 1)} {a b c d : R} (hb : 0 < b) (hd : 0 < d)
    (h : LowerBound q x p a b) (hc : c * b ≤ a * d) : LowerBound q x p c d := by
  intro v
  have hg := gram_nonneg R (q ^ 2) (pow_pos hq 2) p v
  refine le_of_mul_le_mul_left ?_ hb
  calc b * (c * gram R (q ^ 2) p v v) = c * b * gram R (q ^ 2) p v v := by ring
    _ ≤ a * d * gram R (q ^ 2) p v v := mul_le_mul_of_nonneg_right hc hg
    _ = d * (a * gram R (q ^ 2) p v v) := by ring
    _ ≤ d * (b * gram R (q ^ 2) p (x • v) v) := mul_le_mul_of_nonneg_left (h v) hd.le
    _ = b * (d * gram R (q ^ 2) p (x • v) v) := by ring

/-- The lower bounds of two blocks are nested. -/
theorem lowerBound_total (hq : 0 < q) (x : QOU.Hecke.IwahoriHecke R (q ^ 2) n)
    (p r : Nat.Partition (n + 1)) :
    (∀ a b : R, 0 < b → LowerBound q x p a b → LowerBound q x r a b) ∨
      (∀ a b : R, 0 < b → LowerBound q x r a b → LowerBound q x p a b) := by
  refine or_iff_not_imp_left.2 fun hn c d hd hr => ?_
  push_neg at hn
  obtain ⟨a, b, hb, hp, hnr⟩ := hn
  rcases le_total (c * b) (a * d) with h | h
  · exact hp.mono hq hb hd h
  · exact absurd (hr.mono hq hd hb h) hnr

/-- **A PSD-dominant block exists.** -/
theorem exists_isPSDDominant (hq : 0 < q) (x : QOU.Hecke.IwahoriHecke R (q ^ 2) n) :
    ∃ p : Nat.Partition (n + 1), IsPSDDominant q x p := by
  let le : Nat.Partition (n + 1) → Nat.Partition (n + 1) → Prop := fun p r =>
    ∀ a b : R, 0 < b → LowerBound q x p a b → LowerBound q x r a b
  have total : ∀ p r, le p r ∨ le r p := lowerBound_total hq x
  have trans : ∀ {p r s}, le p r → le r s → le p s := fun h k a b hb hp => k a b hb (h a b hb hp)
  haveI : IsTrans (Nat.Partition (n + 1)) fun p r => ¬ le r p :=
    ⟨fun p r s h k hs => h (trans ((total s r).resolve_left k |> fun hrs => hrs) hs)⟩
  haveI : Std.Irrefl (α := Nat.Partition (n + 1)) fun p r => ¬ le r p :=
    ⟨fun p h => h fun _ _ _ hp => hp⟩
  have wf : WellFounded fun p r : Nat.Partition (n + 1) => ¬ le r p :=
    Finite.wellFounded_of_trans_of_irrefl _
  obtain ⟨p, -, hp⟩ := wf.has_min Set.univ ⟨rowPart n, trivial⟩
  exact ⟨p, fun a b hb h r => not_not.1 (hp r trivial) a b hb h⟩

/-! ### The trace-dominant block is the one-row partition -/

/-- `Σ_{i ≤ m} q^{m−i} q^{−i}`, the quantum integer `[m+1]`. -/
def bracket (q : R) [Invertible q] (m : ℕ) : R := ∑ i ∈ range (m + 1), q ^ (m - i) * ⅟q ^ i

theorem invOf_pos' (hq : 0 < q) : 0 < ⅟q :=
  (mul_pos_iff_of_pos_left hq).1 (by rw [mul_invOf_self]; exact one_pos)

theorem bracket_pos (hq : 0 < q) (m : ℕ) : 0 < bracket q m :=
  sum_pos (fun i _ => mul_pos (pow_pos hq _) (pow_pos (invOf_pos' hq) _)) ⟨0, by simp⟩

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- `[m+3] = [m+1] + q^{m+2} + q^{−(m+2)}`. -/
theorem bracket_add_two (m : ℕ) :
    bracket q (m + 2) = bracket q m + q ^ (m + 2) + ⅟q ^ (m + 2) := by
  rw [bracket, sum_range_succ, sum_range_succ', bracket]
  have h : ∀ i ∈ range (m + 1), q ^ (m + 2 - (i + 1)) * ⅟q ^ (i + 1) = q ^ (m - i) * ⅟q ^ i := by
    intro i hi
    have hi' : m + 2 - (i + 1) = m - i + 1 := by have := mem_range.1 hi; omega
    rw [hi', pow_succ, pow_succ]
    linear_combination (q ^ (m - i) * ⅟q ^ i) * mul_invOf_self q
  rw [sum_congr rfl h]
  simp

theorem bracket_lt (hq : 0 < q) (m k : ℕ) : bracket q m < bracket q (m + 2 * (k + 1)) := by
  have step : ∀ l, bracket q l < bracket q (l + 2) := fun l => by
    rw [bracket_add_two, add_assoc]
    exact lt_add_of_pos_right _ (add_pos (pow_pos hq _) (pow_pos (invOf_pos' hq) _))
  induction k with
  | zero => exact step m
  | succ k ih => exact ih.trans (step _)

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem schurTwo_rowPart : schurTwo q (⅟q) (partitionShape (rowPart n)) = bracket q (n + 1) := by
  rw [schurTwo_of_two_rows _ _ _ (by rw [rowLen_rowPart]; simp), rowLen_rowPart, rowLen_rowPart,
    if_pos rfl, if_neg one_ne_zero, pow_zero, one_mul, Nat.sub_zero, bracket]

theorem rowLen_add_rowLen {p : Nat.Partition (n + 1)} (h : (partitionShape p).rowLen 2 = 0) :
    (partitionShape p).rowLen 0 + (partitionShape p).rowLen 1 = n + 1 := by
  have e := congrArg (fun μ : YoungDiagram => μ.cells.card)
    (QOU.SchurWeyl.eq_twoRow_of_rowLen_two_eq_zero _ h)
  simp only [partitionShape_card, QOU.SchurWeyl.card_twoRow] at e
  exact e.symm

/-- A partition with an empty second row is the one-row partition. -/
theorem eq_rowPart {p : Nat.Partition (n + 1)} (h : (partitionShape p).rowLen 1 = 0) :
    p = rowPart n := by
  apply partitionShape_injective
  have h' : ∀ i, 0 < i → (partitionShape p).rowLen i = 0 := fun i hi =>
    Nat.le_zero.1 (h ▸ (partitionShape p).rowLen_anti 1 i hi)
  have h0 : (partitionShape p).rowLen 0 = n + 1 := by
    have e := rowLen_add_rowLen (h' 2 two_pos)
    rwa [h, add_zero] at e
  ext c
  obtain ⟨i, j⟩ := c
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen,
    YoungDiagram.mem_iff_lt_rowLen, rowLen_rowPart]
  by_cases hi : i = 0
  · rw [hi, h0, if_pos rfl]
  · rw [h' i (Nat.pos_of_ne_zero hi), if_neg hi]

/-- Every other block has a strictly smaller weight in the Markov trace. -/
theorem weight_lt (hq : 0 < q) {p : Nat.Partition (n + 1)} (hp : p ≠ rowPart n) :
    |schurTwo q (⅟q) (partitionShape p)| < |schurTwo q (⅟q) (partitionShape (rowPart n))| := by
  rw [schurTwo_rowPart, abs_of_pos (bracket_pos hq _)]
  rcases Nat.eq_zero_or_pos ((partitionShape p).rowLen 2) with h2 | h2
  · have h1 : (partitionShape p).rowLen 1 ≠ 0 := fun h => hp (eq_rowPart h)
    rw [schurTwo_of_two_rows _ _ _ h2, mul_invOf_self, one_pow, one_mul]
    change |bracket q ((partitionShape p).rowLen 0 - (partitionShape p).rowLen 1)| < _
    rw [abs_of_pos (bracket_pos hq _)]
    have hs : (partitionShape p).rowLen 0 + (partitionShape p).rowLen 1 = n + 1 :=
      rowLen_add_rowLen h2
    have ha := (partitionShape p).rowLen_anti 0 1 (by omega)
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h1
    have e : n + 1 = (partitionShape p).rowLen 0 - (partitionShape p).rowLen 1 + 2 * (k + 1) := by
      omega
    have hlt := bracket_lt hq ((partitionShape p).rowLen 0 - (partitionShape p).rowLen 1) k
    rwa [← e] at hlt
  · rw [schurTwo_eq_zero_of_three_rows _ _ _ h2, abs_zero]
    exact bracket_pos hq _

/-- **The trace-dominant block is the one-row partition**, and no other. -/
theorem isTraceDominant_iff (hq : 0 < q) (p : Nat.Partition (n + 1)) :
    IsTraceDominant q p ↔ p = rowPart n := by
  constructor
  · intro h
    by_contra hp
    exact absurd (h (rowPart n)) (not_le.2 (weight_lt hq hp))
  · rintro rfl r
    by_cases hr : r = rowPart n
    · rw [hr]
    · exact (weight_lt hq hr).le

/-! ### Words of weighted crossings -/

/-- A weighted crossing: `pos` times a braid generator plus `neg` times its inverse. -/
structure Crossing (R : Type*) where
  /-- The coefficient of the generator. -/
  pos : R
  /-- The coefficient of the inverse of the generator. -/
  neg : R

/-- A crossing is proper if its two weights are non-negative and not both zero. -/
def Crossing.Proper (c : Crossing R) : Prop := 0 ≤ c.pos ∧ 0 ≤ c.neg ∧ 0 < c.pos + c.neg

/-- The weighted crossing `pos g_i + neg g_i⁻¹` at the place `i`, where `g_i = q⁻¹ σ_i` is the
generator with eigenvalues `q` and `−q⁻¹`. -/
def Crossing.elt (q : R) [Invertible q] (c : Crossing R) (i : Fin n) :
    QOU.Hecke.IwahoriHecke R (q ^ 2) n :=
  c.pos • (⅟q • σ R (q ^ 2) n i) + c.neg • (q • σInv R (q ^ 2) n i)

/-- The product of a word of weighted crossings. -/
def wordElt (q : R) [Invertible q] (w : List (Crossing R × Fin n)) :
    QOU.Hecke.IwahoriHecke R (q ^ 2) n :=
  (w.map fun c => c.1.elt q c.2).prod

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- If every `σ_i` acts on a module by the scalar `e` with inverse `e'`, a word acts by the product
of the values of its crossings. -/
theorem wordElt_smul {M : Type*} [AddCommGroup M] [Module R M]
    [Module (QOU.Hecke.IwahoriHecke R (q ^ 2) n) M]
    [IsScalarTower R (QOU.Hecke.IwahoriHecke R (q ^ 2) n) M] (e e' : R) (he : e * e' = 1)
    (h : ∀ i (v : M), σ R (q ^ 2) n i • v = e • v) (w : List (Crossing R × Fin n)) (v : M) :
    wordElt q w • v
      = (w.map fun c => c.1.pos * (⅟q * e) + c.1.neg * (q * e')).prod • v := by
  have hinv : ∀ i (v : M), σInv R (q ^ 2) n i • v = e' • v := by
    intro i v
    have h1 : σInv R (q ^ 2) n i • (σ R (q ^ 2) n i • (e' • v)) = e' • v := by
      rw [← mul_smul, σInv_mul_σ, one_smul]
    rwa [h, smul_smul, he, one_smul] at h1
  induction w with
  | nil => rw [wordElt, List.map_nil, List.prod_nil, one_smul, List.map_nil, List.prod_nil,
      one_smul]
  | cons c w ih =>
    rw [wordElt, List.map_cons, List.prod_cons, mul_smul, List.map_cons, List.prod_cons, mul_smul]
    change c.1.elt q c.2 • (wordElt q w • v) = _
    rw [ih, Crossing.elt, add_smul, smul_assoc, smul_assoc, smul_assoc, smul_assoc, h, hinv,
      add_smul]
    simp only [mul_smul]

theorem prod_pos_of_proper {f : Crossing R × Fin n → R} (w : List (Crossing R × Fin n))
    (h : ∀ c ∈ w, 0 < f c) : 0 < (w.map f).prod := by
  induction w with
  | nil => simp
  | cons c w ih =>
    rw [List.map_cons, List.prod_cons]
    exact mul_pos (h c List.mem_cons_self) (ih fun d hd => h d (List.mem_cons_of_mem _ hd))

theorem combination_pos {c : Crossing R} (hc : c.Proper) {a b : R} (ha : 0 < a) (hb : 0 < b) :
    0 < c.pos * a + c.neg * b := by
  obtain ⟨h1, h2, h3⟩ := hc
  rcases h1.eq_or_lt with h | h
  · rw [← h, zero_add] at h3
    rw [← h, zero_mul, zero_add]
    exact mul_pos h3 hb
  · exact add_pos_of_pos_of_nonneg (mul_pos h ha) (mul_nonneg h2 hb.le)

/-- **The one-row partition is not PSD-dominant** for a product of an odd number of proper
crossings: the one-column partition has a negative value, the one-row partition a positive one. -/
theorem not_isPSDDominant_rowPart (hq : 0 < q) (w : List (Crossing R × Fin n))
    (hw : ∀ c ∈ w, c.1.Proper) (hodd : Odd w.length) :
    ¬ IsPSDDominant q (wordElt q w) (rowPart n) := by
  intro h
  have hqi := invOf_pos' hq
  have hrow : LowerBound q (wordElt q w) (rowPart n) 0 1 := by
    intro v
    rw [zero_mul, one_mul, wordElt_smul (M := cellModule R (q ^ 2) (rowPart n)) (q ^ 2) (⅟q ^ 2)
      (by rw [← mul_pow, mul_invOf_self, one_pow]) (σ_smul_row R (q ^ 2)), map_smul,
      LinearMap.smul_apply, smul_eq_mul]
    refine mul_nonneg (prod_pos_of_proper w fun c hc => ?_).le
      (gram_nonneg R (q ^ 2) (pow_pos hq 2) _ v)
    exact combination_pos (hw c hc) (mul_pos hqi (pow_pos hq 2)) (mul_pos hq (pow_pos hqi 2))
  have hcol := h 0 1 one_pos hrow (colPart n) (cellBasis R (q ^ 2) (colPart n) (refSYT _))
  set v := cellBasis R (q ^ 2) (colPart n) (refSYT _) with hv
  have hv0 : v ≠ 0 := (cellBasis R (q ^ 2) (colPart n)).ne_zero _
  rw [zero_mul, one_mul, wordElt_smul (M := cellModule R (q ^ 2) (colPart n)) (-1) (-1) (by ring)
    (σ_smul_col R (q ^ 2)),
    map_smul, LinearMap.smul_apply, smul_eq_mul] at hcol
  have hneg : (w.map fun c => c.1.pos * (⅟q * -1) + c.1.neg * (q * -1)).prod
      = -(w.map fun c => c.1.pos * ⅟q + c.1.neg * q).prod := by
    have e : (fun c : Crossing R × Fin n => c.1.pos * (⅟q * -1) + c.1.neg * (q * -1))
        = fun c => -(c.1.pos * ⅟q + c.1.neg * q) := by funext c; ring
    have gen : ∀ (l : List (Crossing R × Fin n)) (f : Crossing R × Fin n → R),
        (l.map fun c => -f c).prod = (-1) ^ l.length * (l.map f).prod := by
      intro l f
      induction l with
      | nil => simp
      | cons c l ih => rw [List.map_cons, List.prod_cons, ih, List.map_cons, List.prod_cons,
          List.length_cons, pow_succ]; ring
    rw [e, gen, hodd.neg_one_pow, neg_one_mul]
  rw [hneg, neg_mul] at hcol
  have hpos := mul_pos (prod_pos_of_proper w fun c hc => combination_pos (hw c hc) hqi hq)
    (gram_pos R (q ^ 2) (pow_pos hq 2) (colPart n) v hv0)
  exact absurd hcol (not_le.2 (neg_lt_zero.2 hpos))

/-- **Trace and PSD orthogonality** for every product of an odd number of proper crossings, over
every linearly ordered commutative ring and at every unit `q > 0`. -/
theorem traceOrthogonal (hq : 0 < q) (w : List (Crossing R × Fin n))
    (hw : ∀ c ∈ w, c.1.Proper) (hodd : Odd w.length) : TraceOrthogonal q (wordElt q w) :=
  ⟨⟨rowPart n, (isTraceDominant_iff hq _).2 rfl⟩, exists_isPSDDominant hq _, fun p hp =>
    not_isPSDDominant_rowPart hq w hw hodd ((isTraceDominant_iff hq p).1 hp.1 ▸ hp.2)⟩

end QOU.BraidKnot.BlockLowerBound
