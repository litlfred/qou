import BraidKnotOctonion.SchurWeylMarkovWeights
import BraidKnotOctonion.TLKernelEquality
import HeckeTemperleyLieb.TLRectBridge

/-!
# The Jones–Markov trace for every number of strands

`H_n(q)` below has `n` generators, so it is the Hecke algebra on `n + 1` strands. At
`z = q³/(q²+1) = q²/[2]`:

1. there is a Markov trace, and only one (`jones_markov_trace`, first clause);
2. on the block of shape `ν` it is `s_ν(q, q⁻¹)/[2]^{n+1}` times the character of the block;
3. that weight is `0` when `ν` has three or more rows, and a unit otherwise;
4. its radical consists of the elements that act as zero on every block with at most two rows;
5. dividing by the radical gives the Temperley–Lieb algebra with loop value `[2]`, the class of
   `σ_i` going to `q - e_i`, and that algebra has rank the Catalan number `C_{n+1}`;
6. `tr(e_i) = 1/[2]` for `e_i = q - σ_i` (`tr_loop`).

A positive stabilisation multiplies the trace by `q²/[2]`, a negative one by `q⁻²/[2]`
(`tr_stabilise`, `tr_stabilise_neg`). So `[2]^n q^{-2w} tr` is unchanged by both Markov moves, `w`
the exponent sum of the braid, and it satisfies the skein relation
`q² P₊ - q⁻² P₋ = (q - q⁻¹) P₀` of the Jones polynomial at `t = q⁻²`, `√t = -q⁻¹` (`tr_skein`).
That closed braids up to Markov moves are links is Markov's theorem, which is not used here.

## Base ring (§7c)

`[CommRing R]`, with the units that the seminormal blocks need: `GenericUnits q`, and
`BlockSeparation q n` for the radical. Over a field of characteristic zero both hold as soon as
`q ≠ 0` is not a root of unity (`notRootOfUnity_iff_genericUnits`, `contentPowSum_separates`).

LaTeX label: `thm:jones-markov-trace`
-/

namespace QOU.SchurWeyl.JonesMarkovTrace

open QOU.Mathlib QOU.MathlibExt.TemperleyLieb QOU.QBeta.TemperleyLiebTower
open QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.TraceQuotGeneric
open QOU.SchurWeyl.JimboKernelGeneric QOU.SchurWeyl.MarkovWeights
open QOU.IwahoriHecke.TLKernelEquality HeckeInclusion

variable {R : Type*} [CommRing R]

/-- The Schur polynomial of a shape with at most two rows is a unit at `(q, q⁻¹)`: it is the
quantum integer `[ν₁ - ν₂ + 1]`. -/
theorem isUnit_schurTwo (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q) (ν : YoungDiagram)
    (h : ν.rowLen 2 = 0) : IsUnit (schurTwo q qi ν) := by
  rw [schurTwo_of_two_rows q qi ν h, hqi, one_pow, one_mul]
  set d := ν.rowLen 0 - ν.rowLen 1
  have hgeom : (∑ i ∈ Finset.range (d + 1), q ^ (d - i) * qi ^ i) * (qi - q)
      = qi ^ (d + 1) - q ^ (d + 1) := by
    rw [← geom_sum₂_mul qi q (d + 1)]
    congr 1
    exact Finset.sum_congr rfl fun i _ => by rw [Nat.add_sub_cancel, mul_comm]
  have hu : IsUnit ((qi ^ (d + 1) - q ^ (d + 1)) * q ^ (d + 1)) := by
    have he : (qi ^ (d + 1) - q ^ (d + 1)) * q ^ (d + 1) = 1 - (q ^ 2) ^ (d + 1) := by
      rw [sub_mul, ← mul_pow, mul_comm qi q, hqi, one_pow, ← mul_pow, ← sq]
    rw [he]
    exact hgen_of_genericUnits hq2 (d + 1) (Nat.succ_pos d)
  exact isUnit_of_mul_isUnit_left (hgeom ▸ isUnit_of_mul_isUnit_left hu)

/-- `[2] = q + q⁻¹` is a unit. -/
theorem isUnit_two (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q) : IsUnit (q + qi) := by
  have h := isUnit_sq_add_one hq2
  have he : q ^ 2 + 1 = q * (q + qi) := by rw [mul_add, hqi, sq]
  rw [he] at h
  exact isUnit_of_mul_isUnit_right h

/-- The Markov parameter is `q²/[2]`. -/
theorem param_eq_sq_div_two (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q) :
    q ^ 3 * Ring.inverse (q ^ 2 + 1) = q ^ 2 * Ring.inverse (q + qi) := by
  have h1 := Ring.mul_inverse_cancel _ (isUnit_sq_add_one hq2)
  have h2 := Ring.mul_inverse_cancel _ (isUnit_two q qi hqi hq2)
  refine (isUnit_sq_add_one hq2).mul_left_cancel ?_
  linear_combination q ^ 3 * h1 - q ^ 3 * h2 + (q ^ 2 * Ring.inverse (q + qi)) * hqi

section Moves

variable {q qi : R} (hqi : q * qi = 1) (hq2 : GenericUnits q)
  (T : HeckeCoset.MarkovTraceFamily R q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
include hqi hq2

/-- **Positive stabilisation** multiplies the trace by `q²/[2]`. -/
theorem tr_stabilise (n : ℕ) (x : Hecke R q qi n) :
    T.tr (n + 1) (heckeIncl R q qi n x * Hecke.σ R q qi (n + 1) (Fin.last n))
      = q ^ 2 * Ring.inverse (q + qi) * T.tr n x := by
  exact (T.tr_markov n x).trans (congrArg (· * T.tr n x) (param_eq_sq_div_two q qi hqi hq2))

/-- **Negative stabilisation** multiplies the trace by `q⁻²/[2]`; here `σ⁻¹ = σ - (q - q⁻¹)`. -/
theorem tr_stabilise_neg (n : ℕ) (x : Hecke R q qi n) :
    T.tr (n + 1) (heckeIncl R q qi n x
        * (Hecke.σ R q qi (n + 1) (Fin.last n) - (q - qi) • 1))
      = qi ^ 2 * Ring.inverse (q + qi) * T.tr n x := by
  have h2 := Ring.mul_inverse_cancel _ (isUnit_two q qi hqi hq2)
  rw [mul_sub, map_sub, tr_stabilise hqi hq2, mul_smul_comm, mul_one, map_smul, T.tr_incl,
    smul_eq_mul]
  linear_combination ((q - qi) * T.tr n x) * h2

/-- `tr(e_i) = 1/[2]` for the Temperley–Lieb generator `e = q - σ`. -/
theorem tr_loop (n : ℕ) :
    T.tr (n + 1) (q • 1 - Hecke.σ R q qi (n + 1) (Fin.last n)) = Ring.inverse (q + qi) := by
  have h2 := Ring.mul_inverse_cancel _ (isUnit_two q qi hqi hq2)
  have h := tr_stabilise hqi hq2 T n 1
  rw [map_one, one_mul, T.tr_one] at h
  rw [map_sub, map_smul, T.tr_one, h, smul_eq_mul]
  linear_combination (-q) * h2 + Ring.inverse (q + qi) * hqi

omit hq2 in
/-- **The skein relation.** With `P = q^{-2w} tr` up to the factor `[2]^n`, replacing a crossing
`σ_i` by its inverse or by nothing gives `q² P₊ - q⁻² P₋ = (q - q⁻¹) P₀`; the three exponent sums
are `w + 1`, `w - 1` and `w`, so after cancelling `q^{-2w}` it reads as below. -/
theorem tr_skein (n : ℕ) (i : Fin n) (x y : Hecke R q qi n) :
    q ^ 2 * (qi ^ 2 * T.tr n (x * Hecke.σ R q qi n i * y))
        - qi ^ 2 * (q ^ 2 * T.tr n (x * (Hecke.σ R q qi n i - (q - qi) • 1) * y))
      = (q - qi) * T.tr n (x * y) := by
  have h : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hqi, one_pow]
  rw [mul_sub, sub_mul, map_sub, mul_smul_comm, mul_one, smul_mul_assoc, map_smul, smul_eq_mul]
  linear_combination ((q - qi) * T.tr n (x * y)) * h

end Moves

/-- **Jones (1987), for every number of strands.** At `z = q³/(q²+1)` the Markov trace on the
Hecke tower exists and is unique; on the block of shape `ν` it is `s_ν(q, q⁻¹)/[2]^{n+1}` times
the character, which vanishes when `ν` has three or more rows and is a unit otherwise; its radical
is what acts as zero on all blocks with at most two rows; and the quotient by the radical is the
Temperley–Lieb algebra at `δ = [2]`, of rank `C_{n+1}`, through `σ_i ↦ q - e_i`. -/
theorem jones_markov_trace [Nontrivial R] (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q) :
    ∃ T : HeckeCoset.MarkovTraceFamily R q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1)),
      (∀ (S : HeckeCoset.MarkovTraceFamily R q qi (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
        (n : ℕ) (x : Hecke R q qi n), S.tr n x = T.tr n x) ∧
      (∀ (n : ℕ) (x : Hecke R q qi n),
        T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
          schurTwo q qi ν.1 * Ring.inverse ((q + qi) ^ (n + 1))
            * (SeminormalRep.seminormalRepOf q qi hqi hq2 n ν.2 x).trace) ∧
      (∀ (n : ℕ) (ν : YoungDiagram),
        (0 < ν.rowLen 2 → schurTwo q qi ν * Ring.inverse ((q + qi) ^ (n + 1)) = 0) ∧
        (ν.rowLen 2 = 0 → IsUnit (schurTwo q qi ν * Ring.inverse ((q + qi) ^ (n + 1))))) ∧
      (∀ n : ℕ, BlockSeparation q n →
        (∀ x : Hecke R q qi n, (∀ b, T.tr n (x * b) = 0) ↔
          ∀ (ν : YoungDiagram) (hν : ν.cells.card = n + 1), ν.rowLen 2 = 0 →
            SeminormalRep.seminormalRepOf q qi hqi hq2 n hν x = 0) ∧
        ∃ Φ : Hecke R q qi n →ₐ[R] TLFin R (q + qi) n, Function.Surjective Φ ∧
          (∀ i, Φ (Hecke.σ R q qi n i) = algebraMap R _ q - e R (q + qi) adjFin i) ∧
          (∀ x, Φ x = 0 ↔ ∀ b, T.tr n (x * b) = 0) ∧
          Module.finrank R (TLFin R (q + qi) n) = catalan (n + 1)) := by
  obtain ⟨T⟩ := exists_markovTraceFamily q qi hqi hq2
  have hT : ∀ (n : ℕ) (x : Hecke R q qi n),
      T.tr n x = SeminormalRep.wtraceOf q qi hqi hq2 n x :=
    SeminormalRep.eq_wtraceOf_of_markov q qi hqi hq2 (hq21_of_genericUnits hq2)
      (hgen_of_genericUnits hq2) T
  refine ⟨T, fun S n x => HeckeCoset.markovTrace_unique S T n x,
    markov_trace_eq_sum_schur q qi hqi hq2 T, fun n ν => ⟨fun h => ?_, fun h => ?_⟩,
    fun n hsep => ⟨fun x => ?_, heckeToTLGenericOf hqi hq2 n hsep, ?_,
      heckeToTLGenericOf_σ hqi hq2 n hsep, fun x => ?_, QOU.HeckeTemperleyLieb.TLRect.finrank_eq_catalan _ n⟩⟩
  · rw [schurTwo_eq_zero_of_three_rows q qi ν h, zero_mul]
  · exact (isUnit_schurTwo q qi hqi hq2 ν h).mul
      (((isUnit_two q qi hqi hq2).pow (n + 1)).ringInverse)
  · simp only [hT]
    rw [mem_rad_iff_twoRow_blocks_vanishOf q qi hqi hq2 n hsep x]
    constructor
    · intro h ν hν h2
      obtain ⟨lam, rfl⟩ := exists_partitionShape_eq ν hν
      exact h ⟨lam, h2⟩
    · exact fun h lam => h _ _ lam.2
  · exact (traceQuotTLEquivOf hqi hq2 n hsep).surjective.comp (projOf_surjective hqi hq2 n)
  · simp only [hT]
    exact heckeToTLGenericOf_eq_zero_iff hqi hq2 n hsep x

end QOU.SchurWeyl.JonesMarkovTrace
