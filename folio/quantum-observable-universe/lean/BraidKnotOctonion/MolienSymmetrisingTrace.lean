import HeckeTemperleyLieb.SeminormalCharBranching
import BraidKnotOctonion.WenzlMarkovTraceInstance
import BraidKnotOctonion.WenzlRingTransfer
import HeckeTemperleyLieb.OcneanuWeightWenzl
import BraidKnotOctonion.BranchingGenericity
import HeckeTemperleyLieb.SymmetrisingTraceZeroParam

/-!
# QOU.SchurWeyl.MolienSymmetrisingTrace — the Molien weight is the symmetrising trace

The **Molien weight** of a Young diagram `μ`, with `Q = q²`, is

```
M_μ(Q) = Q^{n(μ)} · ∏_{x ∈ μ} (1 − Q) / (1 − Q^{h(x)}),
```

`n(μ) = Σ_{(i,j) ∈ μ} i` and `h(x)` the hook length.  In the balanced variable it is
`q^{−κ(μ)} / ∏_x [h(x)]_q` (`κ` = content sum) — proved in `MolienBalancedForm.molienWeight_eq_balanced`, and `f^μ · d_q(μ) · M_μ`-type products of it are
the Féray–Méliot q-Plancherel measure.  This file proves, in Lean and without citing the
literature, that

**the seminormal trace weighted by `M` is a Markov trace with parameter `z = 0`, and hence is the
symmetrising trace `τ(T_w) = δ_{w,1}`.**

## Main results

* `ocneanuWeight_zero_eq_molienWeight` — `M` is the Ocneanu weight at `z = 0`
  (any commutative ring).
* `sum_dim_molienWeight_eq_one`, `sum_addable_molienWeight` — normalisation and branching
  (any commutative domain with `IsUnit Q` and `∀ n > 0, IsUnit (1 - Q ^ n)`).
* `SeminormalRep.markov_molienWeight` — the Markov corner identity at `z = 0`.
* `SeminormalRep.molienMarkovTrace : MarkovTraceFamily K q qi 0`, over any commutative domain `K`
  with `q * qi = 1` and `GenericUnits q`.
* `SeminormalRep.molienMarkovTrace_symmetrising` — on the coset basis it is `1` at the identity
  and `0` elsewhere; `SeminormalRep.eq_molien_of_zero` — every `z = 0` Markov trace equals it.

## Method: interpolation from the Wenzl levels

Put `W_μ(a) = Q^{n(μ)} ∏_x (1 − Q)(1 − a·Q^{c(x)}) / (1 − Q^{h(x)})`, a polynomial in `a`
(`wenzlPoly`).  Then

* `W_μ(Q^r) = (1 − Q^r)^{|μ|} · wenzlWeight r Q μ` — the level-`r` Wenzl weight, rescaled;
* `W_μ(0) = M_μ`.

Each of the three weight identities the level-`r` chain proves (`sum_dim_wenzlWeight_eq_one`,
`sum_addable_wenzlWeight_all`, `markov_wenzlWeight`) becomes, after clearing the `(1 − Q^r)`
powers, an identity between two polynomials in `a` that holds at every `a = Q^r`, `r ≥ 1`.
Those are infinitely many distinct points when `Q` is a unit and `1 - Q^n` is a unit for all
`n > 0`, so over a domain the polynomials are equal, and evaluating at `a = 0` gives the identity
for `M`.  The Markov parameter `z_r = Q^r(1 − Q)/(q(1 − Q^r))` becomes the polynomial
`a(1 − Q)·Ring.inverse q` and vanishes at `a = 0`.

This is the `r → "∞ with a = Q^r → 0"` degeneration of Wenzl's family, made exact.  It avoids
the general-`z` Ocneanu corner identity, which is not proved in the corpus.

## Base ring (§7c)

Generic `[CommRing F]` (with `[IsDomain F]` for polynomial interpolation and `[Nontrivial F]` for
injectivity of powers) throughout; the seminormal representations, and hence the trace, are built
over any commutative domain `K` with `q * qi = 1` and `GenericUnits q`.  No ordering, no `ℝ`.

LaTeX label: `thm:molien-symmetrising-trace`
-/

namespace QOU.SchurWeyl

open YoungDiagram Finset Polynomial QOU.QBeta.WenzlWeight QOU.Mathlib _root_.LagrangeCoeffSum _root_.VandermondeUpdateRatio

section Generic

variable {F : Type*} [CommRing F]

private theorem ringZpow_eq_units_zpow (u : Fˣ) (k : ℤ) :
    QOU.QInteger.ringZpow (u : F) k = ((u ^ k : Fˣ) : F) := by
  unfold QOU.QInteger.ringZpow
  split_ifs with h
  · rw [← Units.val_pow_eq_pow_val, ← zpow_natCast, Int.toNat_of_nonneg h]
  · rw [Ring.inverse_unit, ← Units.val_pow_eq_pow_val, ← zpow_natCast,
      Int.toNat_of_nonneg (by omega), inv_zpow', neg_neg]

private theorem ringZpow_mul_pow {Q : F} (hQ0 : IsUnit Q) (c : ℤ) (r : ℕ) :
    QOU.QInteger.ringZpow Q c * Q ^ r = QOU.QInteger.ringZpow Q ((r : ℤ) + c) := by
  obtain ⟨u, rfl⟩ := hQ0
  rw [ringZpow_eq_units_zpow, ringZpow_eq_units_zpow, ← Units.val_pow_eq_pow_val, ← Units.val_mul,
    ← zpow_natCast, ← zpow_add, add_comm]

/-- The **Molien weight** `M_μ(Q) = Q^{n(μ)} ∏_x (1 − Q)·(1 − Q^{h(x)})⁻¹`. -/
noncomputable def molienWeight (Q : F) (μ : YoungDiagram) : F :=
  Q ^ nPart μ * ∏ x ∈ μ.cells, (1 - Q) * Ring.inverse (1 - Q ^ hook μ x)

/-- **The Molien weight is the Ocneanu weight at Markov parameter `z = 0`.** -/
theorem ocneanuWeight_zero_eq_molienWeight (q : F) (μ : YoungDiagram) :
    ocneanuWeight q 0 μ = molienWeight (q ^ 2) μ := by
  unfold ocneanuWeight molienWeight nPart
  simp only [mul_zero, sub_zero, add_zero, QOU.QInteger.inverse_prod]
  rw [← Finset.prod_pow_eq_pow_sum, ← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun x hx => ?_
  rw [hookLength_eq_hook hx, ← pow_mul, ← pow_mul, ← neg_sub (1 : F) (q ^ 2),
    ← neg_sub (1 : F) (q ^ (2 * hook μ x)), QOU.QInteger.inverse_neg]
  ring

/-- The **interpolating polynomial** `W_μ(a)`: level `r` at `a = Q^r`, Molien at `a = 0`. -/
noncomputable def wenzlPoly (Q : F) (μ : YoungDiagram) : F[X] :=
  C (Q ^ nPart μ) * ∏ x ∈ μ.cells,
    (C ((1 - Q) * Ring.inverse (1 - Q ^ hook μ x)) * (1 - C (QOU.QInteger.ringZpow Q (content x)) * X))

theorem eval_wenzlPoly (Q a : F) (μ : YoungDiagram) :
    (wenzlPoly Q μ).eval a
      = Q ^ nPart μ * ∏ x ∈ μ.cells,
          ((1 - Q) * Ring.inverse (1 - Q ^ hook μ x) * (1 - QOU.QInteger.ringZpow Q (content x) * a)) := by
  simp [wenzlPoly, eval_prod]

theorem eval_zero_wenzlPoly (Q : F) (μ : YoungDiagram) :
    (wenzlPoly Q μ).eval 0 = molienWeight Q μ := by
  rw [eval_wenzlPoly]
  simp [molienWeight]

theorem eval_pow_wenzlPoly (Q : F) (hQ0 : IsUnit Q) {r : ℕ} (hbr : IsUnit (levelBracket r Q))
    (μ : YoungDiagram) :
    (wenzlPoly Q μ).eval (Q ^ r) = (1 - Q ^ r) ^ μ.cells.card * wenzlWeight r Q μ := by
  rw [eval_wenzlPoly, wenzlWeight, schurPrincipal, one_sub_pow_eq_mul_levelBracket r Q, mul_pow]
  have key : ∀ x ∈ μ.cells,
      (1 - Q) * Ring.inverse (1 - Q ^ hook μ x) * (1 - QOU.QInteger.ringZpow Q (content x) * Q ^ r)
        = (1 - Q) * ((1 - QOU.QInteger.ringZpow Q ((r : ℤ) + content x))
            * Ring.inverse (1 - Q ^ hook μ x)) := by
    intro x _
    rw [ringZpow_mul_pow hQ0]
    ring
  rw [Finset.prod_congr rfl key, Finset.prod_mul_distrib, Finset.prod_const]
  have hcancel : levelBracket r Q ^ μ.cells.card * Ring.inverse (levelBracket r Q ^ μ.cells.card) = 1 :=
    Ring.mul_inverse_cancel _ (hbr.pow _)
  linear_combination
    (-(Q ^ nPart μ * (1 - Q) ^ μ.cells.card
      * ∏ x ∈ μ.cells, (1 - QOU.QInteger.ringZpow Q ((r : ℤ) + content x))
          * Ring.inverse (1 - Q ^ hook μ x))) * hcancel

/-- Powers `Q^{r+1}` of a non-root-of-unity are pairwise distinct. -/
theorem pow_succ_injective [Nontrivial F] (Q : F) (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) :
    Function.Injective (fun r : ℕ => Q ^ (r + 1)) := by
  intro a b h
  simp only at h
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have h0 : Q ^ (a + 1) * (1 - Q ^ (b - a)) = 0 := by
      rw [mul_sub, mul_one, ← pow_add, show a + 1 + (b - a) = b + 1 by omega, h, sub_self]
    exact ((hQ0.pow (a + 1)).mul (hgen (b - a) (by omega))).ne_zero h0
  · have h0 : Q ^ (b + 1) * (1 - Q ^ (a - b)) = 0 := by
      rw [mul_sub, mul_one, ← pow_add, show b + 1 + (a - b) = a + 1 by omega, h, sub_self]
    exact ((hQ0.pow (b + 1)).mul (hgen (a - b) (by omega))).ne_zero h0

/-- **Interpolation.**  Two polynomials agreeing at every `Q^r`, `r ≥ 1`, agree at `0`. -/
theorem eval_zero_eq_of_eval_pow [IsDomain F] (Q : F) (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n))
    (p₁ p₂ : F[X]) (h : ∀ r : ℕ, r ≠ 0 → p₁.eval (Q ^ r) = p₂.eval (Q ^ r)) :
    p₁.eval 0 = p₂.eval 0 := by
  have hp : p₁ - p₂ = 0 := by
    apply Polynomial.eq_zero_of_infinite_isRoot
    refine Set.Infinite.mono ?_
      (Set.infinite_range_of_injective (pow_succ_injective Q hQ0 hgen))
    rintro _ ⟨r, rfl⟩
    show IsRoot (p₁ - p₂) (Q ^ (r + 1))
    rw [IsRoot.def, eval_sub, h (r + 1) (Nat.succ_ne_zero r), sub_self]
  have h0 := congrArg (eval 0) hp
  rwa [eval_sub, eval_zero, sub_eq_zero] at h0

/-- **Normalisation**: `Σ_{|ν| = n} f^ν M_ν = 1`. -/
theorem sum_dim_molienWeight_eq_one [IsDomain F] (Q : F) (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (n : ℕ) :
    (∑ ν : {ν : YoungDiagram // ν.cells.card = n},
        (numStandardYoungTableaux ν.1 : F) * molienWeight Q ν.1) = 1 := by
  have h := eval_zero_eq_of_eval_pow Q hQ0 hgen
    (∑ ν : {ν : YoungDiagram // ν.cells.card = n},
      C (numStandardYoungTableaux ν.1 : F) * wenzlPoly Q ν.1) ((1 - X) ^ n) (fun r hr => by
        have hbru := isUnit_levelBracket_of_gen hgen hr
        simp only [eval_finsetSum, eval_mul, eval_C, eval_pow, eval_sub, eval_one, eval_X,
          eval_pow_wenzlPoly Q hQ0 hbru]
        have hs := sum_dim_wenzlWeight_eq_one Q hQ0 hgen hbru n
        have e : ∑ ν : {ν : YoungDiagram // ν.cells.card = n},
            (numStandardYoungTableaux ν.1 : F) * ((1 - Q ^ r) ^ ν.1.cells.card * wenzlWeight r Q ν.1)
              = (1 - Q ^ r) ^ n * ∑ ν : {ν : YoungDiagram // ν.cells.card = n},
                  (numStandardYoungTableaux ν.1 : F) * wenzlWeight r Q ν.1 := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun ν _ => ?_
          rw [ν.2]
          ring
        rw [e, hs, mul_one])
  simpa [eval_finsetSum, eval_zero_wenzlPoly] using h

/-- **Branching**: `Σ_{s addable} M_{ν+s} = M_ν`. -/
theorem sum_addable_molienWeight [IsDomain F] (Q : F) (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) (ν : YoungDiagram) :
    (∑ s : {s : ℕ × ℕ // IsAddableCell ν s}, molienWeight Q (addCellOrSelf ν s.1))
      = molienWeight Q ν := by
  have h := eval_zero_eq_of_eval_pow Q hQ0 hgen
    (∑ s : {s : ℕ × ℕ // IsAddableCell ν s}, wenzlPoly Q (addCellOrSelf ν s.1))
    ((1 - X) * wenzlPoly Q ν) (fun r hr => by
      have hbru := isUnit_levelBracket_of_gen hgen hr
      simp only [eval_finsetSum, eval_mul, eval_sub, eval_one, eval_X,
        eval_pow_wenzlPoly Q hQ0 hbru]
      rw [← sum_addable_wenzlWeight_all Q hQ0 hgen hbru ν, Finset.mul_sum,
        Finset.mul_sum]
      refine Finset.sum_congr rfl fun s _ => ?_
      rw [addCellOrSelf_of s.2, card_addCell s.2]
      ring)
  simpa [eval_finsetSum, eval_zero_wenzlPoly] using h

/-- **The Markov corner at `z = 0`, abstractly.**  If, at every level `r ≥ 1`, a pair of
`F`-valued data `t, t'` satisfies the level-`r` Markov identity with parameter
`Q^r·(q·[r]_Q)⁻¹`, then the Molien-weighted sum of `t` vanishes. -/
theorem sum_molienWeight_mul_eq_zero [IsDomain F] (Q q : F) (hQ0 : IsUnit Q)
    (hgen : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n)) {m : ℕ}
    (t : {ρ : YoungDiagram // ρ.cells.card = m + 2} → F)
    (t' : {ν : YoungDiagram // ν.cells.card = m + 1} → F)
    (hw : ∀ r : ℕ, r ≠ 0 →
      ∑ L : {ρ : YoungDiagram // ρ.cells.card = m + 2}, wenzlWeight r Q L.1 * t L
        = Q ^ r * Ring.inverse (q * levelBracket r Q)
          * ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1}, wenzlWeight r Q ν.1 * t' ν) :
    ∑ L : {ρ : YoungDiagram // ρ.cells.card = m + 2}, molienWeight Q L.1 * t L = 0 := by
  have h := eval_zero_eq_of_eval_pow Q hQ0 hgen
    (∑ L : {ρ : YoungDiagram // ρ.cells.card = m + 2}, C (t L) * wenzlPoly Q L.1)
    (X * C ((1 - Q) * Ring.inverse q) * ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1},
      C (t' ν) * wenzlPoly Q ν.1) (fun r hr => by
      have hbru := isUnit_levelBracket_of_gen hgen hr
      simp only [eval_finsetSum, eval_mul, eval_C, eval_X, eval_pow_wenzlPoly Q hQ0 hbru]
      have e1 : ∑ L : {ρ : YoungDiagram // ρ.cells.card = m + 2},
          t L * ((1 - Q ^ r) ^ L.1.cells.card * wenzlWeight r Q L.1)
            = (1 - Q ^ r) ^ (m + 2) * ∑ L : {ρ : YoungDiagram // ρ.cells.card = m + 2},
                wenzlWeight r Q L.1 * t L := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun L _ => ?_
        rw [L.2]; ring
      have e2 : ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1},
          t' ν * ((1 - Q ^ r) ^ ν.1.cells.card * wenzlWeight r Q ν.1)
            = (1 - Q ^ r) ^ (m + 1) * ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1},
                wenzlWeight r Q ν.1 * t' ν := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun ν _ => ?_
        rw [ν.2]; ring
      rw [e1, e2, hw r hr, one_sub_pow_eq_mul_levelBracket r Q, Ring.mul_inverse_rev]
      linear_combination (((1 - Q) * levelBracket r Q) ^ (m + 1) * (1 - Q) * Q ^ r * Ring.inverse q
        * ∑ ν, wenzlWeight r Q ν.1 * t' ν) * Ring.mul_inverse_cancel _ hbru)
  simp only [eval_finsetSum, eval_mul, eval_C, eval_X, eval_zero_wenzlPoly, zero_mul] at h
  calc ∑ L : {ρ : YoungDiagram // ρ.cells.card = m + 2}, molienWeight Q L.1 * t L
      = ∑ L : {ρ : YoungDiagram // ρ.cells.card = m + 2}, t L * molienWeight Q L.1 :=
        Finset.sum_congr rfl fun L _ => mul_comm _ _
    _ = 0 := h

end Generic

namespace SeminormalRep

variable {K : Type*} [CommRing K] [IsDomain K]

open QOU.SchurWeyl.TableauCells QOU.SchurWeyl.Seminormal QOU.SchurWeyl.HeckeInclusion

/-- The matrix-entry form of the corner identity, the step the End statement reads off. -/
private theorem markov_molienWeight_entries (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {m : ℕ} (y : Hecke K q qi m) :
    ∑ L : {ρ : YoungDiagram // ρ.cells.card = m + 2},
        molienWeight (q ^ 2) L.1
          * ((seminormalRepOf q qi hqi hq2 (m + 1) L.2 (heckeIncl K q qi m y))
              * genMat q (m + 1) (by omega) L.2.ge).trace
      = 0 * ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1},
          molienWeight (q ^ 2) ν.1 * (seminormalRepOf q qi hqi hq2 m ν.2 y).trace := by
  rw [zero_mul]
  exact sum_molienWeight_mul_eq_zero (q ^ 2) q ((IsUnit.of_mul_eq_one qi hqi).pow 2)
    (gen_of_genericUnits hq2)
    (fun L => ((seminormalRepOf q qi hqi hq2 (m + 1) L.2 (heckeIncl K q qi m y))
      * genMat q (m + 1) (by omega) L.2.ge).trace)
    (fun ν => (seminormalRepOf q qi hqi hq2 m ν.2 y).trace)
    (fun r hr => markov_wenzlWeight q qi hqi hq2 hr y)

/-- **The Markov corner identity for the Molien weight, at `z = 0`.** -/
theorem markov_molienWeight (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {m : ℕ} (y : Hecke K q qi m) :
    ∑ L : {ρ : YoungDiagram // ρ.cells.card = m + 2},
        molienWeight (q ^ 2) L.1
          * LinearMap.trace K (QOU.Mathlib.StandardYoungTableau L.1 → K)
              (seminormalRepEndOf q qi hqi hq2 (m + 1) L.2
                (heckeIncl K q qi m y * Hecke.σ K q qi (m + 1) (Fin.last m)))
      = 0 * ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1},
          molienWeight (q ^ 2) ν.1 * LinearMap.trace K (QOU.Mathlib.StandardYoungTableau ν.1 → K)
            (seminormalRepEndOf q qi hqi hq2 m ν.2 y) := by
  simp only [trace_seminormalRepEnd]
  simp only [map_mul, seminormalRepOf_last]
  exact markov_molienWeight_entries q qi hqi hq2 y

/-- **The Molien Markov trace**: the seminormal trace weighted by `M_μ(q²)`, a Markov trace with
parameter `z = 0`. -/
noncomputable def molienMarkovTrace (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) : HeckeCoset.MarkovTraceFamily K q qi 0 where
  tr := WenzlRingTransfer.SeminormalRep.wtraceWOf q qi hqi hq2 (molienWeight (q ^ 2))
  tr_one := WenzlRingTransfer.SeminormalRep.wtraceWOf_one q qi hqi hq2 (molienWeight (q ^ 2))
    (fun n => sum_dim_molienWeight_eq_one (q ^ 2) ((IsUnit.of_mul_eq_one qi hqi).pow 2)
      (gen_of_genericUnits hq2) n)
  tr_cyclic := WenzlRingTransfer.SeminormalRep.wtraceWOf_cyclic q qi hqi hq2 (molienWeight (q ^ 2))
  tr_incl := WenzlRingTransfer.SeminormalRep.wtraceWOf_incl q qi hqi hq2 (molienWeight (q ^ 2))
    (fun ν => sum_addable_molienWeight (q ^ 2) ((IsUnit.of_mul_eq_one qi hqi).pow 2)
      (gen_of_genericUnits hq2) ν)
  tr_markov := fun m y => by
    rw [WenzlRingTransfer.SeminormalRep.wtraceWOf_apply,
      WenzlRingTransfer.SeminormalRep.wtraceWOf_apply]
    have h := markov_molienWeight_entries q qi hqi hq2 y
    rw [← h]
    refine Finset.sum_congr rfl fun L _ => ?_
    rw [map_mul, seminormalRepOf_last q qi hqi hq2 L.2]

theorem molienMarkovTrace_tr (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) :
    (molienMarkovTrace q qi hqi hq2).tr
      = WenzlRingTransfer.SeminormalRep.wtraceWOf q qi hqi hq2 (molienWeight (q ^ 2)) := rfl

/-- **Molien equals the symmetrising trace.**  On the coset basis of every `H_n(q)`, the
Molien-weighted seminormal trace is `1` at the identity and `0` at every other element. -/
theorem molienMarkovTrace_symmetrising (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ) (p : HeckeCoset.cosetIndex m) :
    (p = HeckeCoset.cosetOne m →
        WenzlRingTransfer.SeminormalRep.wtraceWOf q qi hqi hq2 (molienWeight (q ^ 2)) m
          (HeckeCoset.cosetFam m p) = 1) ∧
      (p ≠ HeckeCoset.cosetOne m →
        WenzlRingTransfer.SeminormalRep.wtraceWOf q qi hqi hq2 (molienWeight (q ^ 2)) m
          (HeckeCoset.cosetFam m p) = 0) :=
  (molienMarkovTrace q qi hqi hq2).tr_cosetFam_eq_delta m p

/-- **Every `z = 0` Markov trace is the Molien-weighted seminormal trace.** -/
theorem eq_molien_of_zero (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q)
    (T : HeckeCoset.MarkovTraceFamily K q qi 0) (n : ℕ) (x : Hecke K q qi n) :
    T.tr n x
      = WenzlRingTransfer.SeminormalRep.wtraceWOf q qi hqi hq2 (molienWeight (q ^ 2)) n x :=
  HeckeCoset.markovTrace_unique T (molienMarkovTrace q qi hqi hq2) n x

omit [IsDomain K] in
/-- **Molien is the `z = 0` Ocneanu trace** — the same statement read through
`ocneanuWeight_zero_eq_molienWeight`. -/
theorem wtraceW_ocneanu_zero_eq_molien (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) :
    WenzlRingTransfer.SeminormalRep.wtraceWOf q qi hqi hq2 (ocneanuWeight q 0)
      = WenzlRingTransfer.SeminormalRep.wtraceWOf q qi hqi hq2 (molienWeight (q ^ 2)) := by
  congr 1
  funext μ
  exact ocneanuWeight_zero_eq_molienWeight q μ

end SeminormalRep
end QOU.SchurWeyl
