/-
  The Temperley–Lieb invariant counts in `FibreCoamenabilityBraided` come from the
  representation theory, not from a definition.

  `FibreCoamenabilityBraided.tl_FPdim` states `FPdimData 2 2 catalan`: it takes the counts
  `m k = dim Hom(𝟙, V^{⊗2k})` to be the Catalan numbers. This file supplies that input. For the
  2-dimensional module `V` of `U_q(sl₂)` at a real `q = t²`, `t > 0`, `t ≠ 1`, the counts
  `tlHom k = finrank ℝ (V^{⊗2k})^{U_q}` are the dimensions of the invariant spaces built in
  `MathlibExt.UqSl2TensorInvariants`, where they are proved equal to `catalan k`
  (`finrank_inv_tpow_eq_catalan`). The invariants are exactly the module maps out of the trivial
  module (`finrank_hom_trivial_eq_catalan`), so `tlHom k = dim Hom(𝟙, V^{⊗2k})`.

  Results:
  * `tlHom_eq_catalan`: the representation-theoretic count is `catalan`;
  * `tl_FPdim_rep`: `FPdimData 2 2 tlHom`, the FPdim of `V` is 2, from the representation;
  * `tl_coamenable_iff_eq_two_rep`: N46 as co-amenability on the representation-theoretic
    counts: a rank-`n` fibre functor (`n ≥ 2`) is co-amenable iff `n = 2`;
  * `coamenable_iff_gkFinite`: given the Hilbert identity of the cup algebra (`CupHilbert`, the
    named Koszulity hypothesis), co-amenability of a rank-`n` fibre functor is equivalent to finite
    Gelfand–Kirillov dimension of its vacuum ring. So the Kesten/FPdim principle
    (`conj:fibre-preserves-fpdim`) is not a separate premise: it is equivalent to the
    vacuum-ring condition 3(b) of the quantum observable universe, through `n = 2`.

  Co-amenability itself is still a premise, as in `FibreCoamenabilityBraided`.
  -- Ref: [goodman-delaharpe-jones1989] Coxeter graphs and towers of algebras, §2.8.
  -- Ref: [kassel1995] Quantum Groups, Ch. VII.
-/
import QOU.BraidsAndKnots.FibreCoamenabilityBraided
import MathlibExt.UqSl2TensorInvariants
import QOU.BraidsAndKnots.VacuumRingCupHilbert

namespace QOU.BraidsAndKnots.FibreCoamenabilityTL

open QOU.BraidsAndKnots.FibreCoamenabilityBraided QOU.BraidsAndKnots.VacuumRingCupHilbert
  UqSl2Mod.TensorInvariants Module

variable {t s : ℝ} (hts : t * s = 1) (ht : 0 < t)

/-- `dim Hom(𝟙, V^{⊗2k})` for the 2-dimensional `U_q(sl₂)` module, `q = t²`: the dimension of
the invariant space of the `2k`-th tensor power. -/
noncomputable def tlHom (k : ℕ) : ℕ := finrank ℝ (tpow hts ht (2 * k)).inv

variable (ht1 : t ≠ 1)

include ht1 in
/-- The representation-theoretic count is the Catalan number. -/
theorem tlHom_eq_catalan : tlHom hts ht = catalan :=
  funext fun k => finrank_inv_tpow_eq_catalan hts ht ht1 k

include ht1 in
/-- **FPdim of the Temperley–Lieb generator is 2**, on the counts computed from `U_q(sl₂)`. -/
theorem tl_FPdim_rep : FPdimData 2 2 (tlHom hts ht) := by
  rw [tlHom_eq_catalan hts ht ht1]; exact tl_FPdim

include ht1 in
/-- Every rank `n ≥ 2` fits the representation-theoretic counts. -/
theorem tl_invariantsFit_rep {n : ℕ} (hn : 2 ≤ n) : InvariantsFit 2 n (tlHom hts ht) := by
  rw [tlHom_eq_catalan hts ht ht1]; exact tl_invariantsFit hn

include ht1 in
/-- **N46 as co-amenability, on the representation-theoretic counts.** A rank-`n` fibre functor
(`n ≥ 2`) whose invariants are those of `V^{⊗2k}` is co-amenable iff `n = 2`. -/
theorem tl_coamenable_iff_eq_two_rep {n : ℕ} (hn : 2 ≤ n) :
    Coamenable 2 n (tlHom hts ht) ↔ n = 2 :=
  coamenable_iff_eq_FPdim (by norm_num) (tl_FPdim_rep hts ht ht1)
    (tl_invariantsFit_rep hts ht ht1 hn)

include ht1 in
/-- **The Kesten/FPdim principle is the vacuum-ring condition.** For a rank-`n` fibre functor
(`n ≥ 2`) whose vacuum ring satisfies the cup Hilbert identity with ranks `a`, co-amenability on
the `U_q(sl₂)` invariant counts holds iff the vacuum ring has finite GK dimension. Both sides are
`n = 2`. -/
theorem coamenable_iff_gkFinite {n : ℕ} (hn : 2 ≤ n) {a : ℕ → ℤ} (h : CupHilbert (n : ℤ) a)
    (ha : ∀ k, 0 ≤ a k) : Coamenable 2 n (tlHom hts ht) ↔ GKFinite a := by
  rw [tl_coamenable_iff_eq_two_rep hts ht ht1 hn, gkFinite_iff_eq_two h ha]
  omega

end QOU.BraidsAndKnots.FibreCoamenabilityTL
