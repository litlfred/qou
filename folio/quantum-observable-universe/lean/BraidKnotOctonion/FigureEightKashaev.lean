import BraidKnotOctonion.FigureEightClosure
import BraidKnotOctonion.ColouredJonesClosedBraid
import MathlibExt.KashaevJones.KashaevInvariant
import HeckeTemperleyLieb.BraidedTensorPowerAction
import QOU.BraidsAndKnots.KashaevLHopitalFigureEight

/-!
# The Kashaev invariant of the figure-eight knot

The figure-eight knot is the closure of the 3-braid `(σ₁σ₂⁻¹)²` (`figureEightBraid`; cited, [rolfsen]). For every colour, over every commutative
ring:

* `cj_word`: the coloured Jones polynomial of the closed braid diagram is `[N] Σ_{i<N} ∏_{j=1}^{i} {N+j}{N-j}`;
* `colouredJones_figureEight`: the normalised coloured Jones polynomial of the braid is that sum without the factor `[N]`
  (Habiro's cyclotomic expansion of `4₁`);
* `kashaev_figureEight`: at a root `r` of `Φ_{4N}`, `N` invertible, Kashaev's invariant of the braid is
  `Σ_{k<N} ∏_{j=1}^{k} (1 - q^j)(1 - q^{-j})`, `q = r⁴`.

-- Ref: [kashaev1997], [murakami-murakami2001], [habiro2008]
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.FigureEightClosure

open Finset PLDiagram LaurentPolynomial
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.LinkDiagramRing QOU.Mass.QuantumSl2.TwistKnot
open QOU.Mass.QuantumSl2.StateSumHolonomic
open QCalculus.MasbaumHabiro (br)
open QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance MathlibExt.KashaevJones

/-! ### Over `ℤ[q^{±1}]` -/

section Brackets

variable {R : Type*} [CommRing R]

theorem br_inv (a : Rˣ) (n : ℕ) : br a⁻¹ n = -br a n := by simp only [br, inv_inv]; ring

theorem colour_inv (a : Rˣ) (N i : ℕ) : colour a⁻¹ N i = colour a N i :=
  prod_congr rfl fun j _ => by rw [br_inv, br_inv]; ring

theorem twistCoeff_neg_one (a : Rˣ) (i : ℕ) : twistCoeff a (-1) i = 1 := rfl

end Brackets

/-- **The coloured Jones polynomial of the closed braid `(σ₂σ₁⁻¹)²`.** -/
theorem cj_word (m : ℕ) :
    cj ⟨_, braidClosure word⟩ m = qintOf (T 1) (T (-1)) (m + 1) * ∑ i ∈ range (m + 1), colour qU (m + 1) i := by
  apply qToS_injective
  let t : Qsˣ := Units.mk0 sq nr_sq.1
  have ht : StateSumHolonomic.sq ^ ((2 : ℤ) * 1) = ((t ^ 2 : Qsˣ) : Qs) := by
    rw [mul_one, Units.val_pow_eq_pow_val]; exact zpow_ofNat _ 2
  have hne : ∀ j : ℕ, br (t⁻¹ ^ 2) (j + 1) ≠ 0 := fun j h => by
    refine nr_sq.2 (4 * ((j : ℤ) + 1)) (by omega) ?_
    rw [inv_pow, br_inv, neg_eq_zero] at h
    have h1 : ((t ^ 2 : Qsˣ) : Qs) ^ (j + 1) = (((t ^ 2)⁻¹ : Qsˣ) : Qs) ^ (j + 1) := sub_eq_zero.1 h
    have h2 : ((t ^ 2 : Qsˣ) : Qs) = sq ^ 2 := rfl
    rw [Units.val_inv_eq_inv_val, h2, inv_pow] at h1
    have h3 : (sq ^ 2) ^ (j + 1) ≠ 0 := pow_ne_zero _ (pow_ne_zero _ nr_sq.1)
    have h4 : (StateSumHolonomic.sq ^ 2) ^ (j + 1) * (StateSumHolonomic.sq ^ 2) ^ (j + 1) = 1 := by
      nth_rewrite 2 [h1]; exact mul_inv_cancel₀ h3
    rw [← pow_mul, ← pow_add] at h4
    rw [show (4 : ℤ) * (j + 1) = ((2 * (j + 1) + 2 * (j + 1) : ℕ) : ℤ) by push_cast; ring, zpow_natCast]
    exact h4
  have hu := isUnit_hu (Units.mul_inv t) (genericUnits nr_sq)
  have hfact := isUnit_qfactOf (Units.mul_inv t) (genericUnits nr_sq) (2 * m)
  have hfact' : IsUnit (qfactOf (((t⁻¹ : Qsˣ) : Qs) ^ 2) ((t : Qs) ^ 2) (2 * m)) := by
    rw [show qfactOf (((t⁻¹ : Qsˣ) : Qs) ^ 2) ((t : Qs) ^ 2) (2 * m) = qfactOf ((t : Qs) ^ 2) (((t⁻¹ : Qsˣ) : Qs) ^ 2) (2 * m) from
      prod_congr rfl fun _ _ => qintOf_comm _ _ _]
    exact hfact
  have h := normValue_eq_twistCoeff (t := t⁻¹) (b := fun j => Units.mk0 _ (hne j)) (fun _ => rfl) m (-1)
    (by simpa using hu.neg) hfact'
  have h0 := normValue_word_eq (Units.mul_inv t) m hu hfact (Units.inv_mul t) hfact'
  rw [cj_spec, cjField]
  have hU : Units.map qToS.toMonoidHom qU = t ^ 2 := by
    ext; change qToS (T 1) = _
    rw [qToS_T, ht]
  rw [map_mul, map_sum, map_qintOf]
  simp only [map_colour, hU]
  refine Eq.trans ?_ (h0.trans (h.trans ?_))
  · rfl
  · simp only [twistCoeff_neg_one, one_mul, inv_pow, colour_inv, inv_inv]
    rw [qintOf_comm]
    congr 2
    · rw [qToS_T, ht]
    · rw [qToS_T, Units.val_inv_eq_inv_val, ← ht, ← zpow_neg]; rfl

/-! ### The normalised polynomial of a braid from its diagram -/

section Normalise

variable {R : Type*} [CommRing R] (r : Rˣ)

theorem dbl_T (n : ℤ) : dbl (T n) = T (2 * n) := AddMonoidAlgebra.mapDomain_single

theorem spec_dbl (p : Zq) : spec r (dbl p) = eval₂ (Int.castRingHom R) (r ^ 2) p := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => simp only [map_add, hp, hq]
  | C_mul_T n a =>
    have hC : dbl (C a) = C a := by
      change dbl (AddMonoidAlgebra.single 0 a) = AddMonoidAlgebra.single 0 a
      exact (AddMonoidAlgebra.mapDomain_single).trans (by simp)
    rw [map_mul, map_mul, map_mul, hC, dbl_T, spec, eval₂_C, eval₂_C, eval₂_T, eval₂_T, zpow_mul]
    norm_cast

theorem qdim_eq_dbl (d : ℕ) : qdim (d + 1) = dbl (qintOf (T 1) (T (-1)) (d + 1)) := by
  rw [qdim_eq, qintOf, map_sum]
  refine sum_congr rfl fun i hi => ?_
  have := mem_range.1 hi
  rw [T_pow, T_pow, ← T_add, dbl_T]
  congr 1
  rw [Nat.add_sub_cancel, Nat.cast_sub (by omega)]
  push_cast
  ring

/-- If the state sum of the closed diagram is `[d+1] S`, the normalised coloured Jones polynomial of the braid is `S`. -/
theorem colouredJones_of_cj (d : ℕ) {m : ℕ} (ℓs : List (Fin m × Bool)) {S : Zq}
    (h : cj ⟨_, braidClosure ℓs⟩ d = qintOf (T 1) (T (-1)) (d + 1) * S) :
    colouredJones (d + 1) r ⟨m, spell ℓs⟩ = eval₂ (Int.castRingHom R) (r ^ 2) S := by
  have h1 := unnorm_eq_cj d ℓs
  rw [unnorm_eq, h, map_mul, ← qdim_eq_dbl, mul_comm] at h1
  rw [colouredJones, mul_left_cancel₀ (qdim_ne_zero (d + 1)) h1, spec_dbl]

end Normalise

/-! ### The figure-eight knot -/

/-- The braid `(σ₁σ₂⁻¹)²`; its closure is the figure-eight knot (cited). -/
def figureEightBraid : BraidGroup 2 := (σ 0 * (σ 1)⁻¹) ^ 2

theorem markov_word : MarkovEquiv ⟨2, spell word⟩ ⟨2, figureEightBraid⟩ := by
  have hb : σ 0 * σ 1 * σ 0 = σ 1 * σ 0 * (σ 1 : BraidGroup 2) :=
    QOU.HeckeTemperleyLieb.BraidedTensorPowerAction.σ_braid (i := 0) (j := 1) rfl
  have h0 : (σ 0 * σ 1 * σ 0) * σ 0 * (σ 0 * σ 1 * σ 0 : BraidGroup 2)⁻¹ = σ 1 := by
    rw [mul_inv_eq_iff_eq_mul]; nth_rewrite 1 [hb]; simp only [mul_assoc]
  have h1 : (σ 0 * σ 1 * σ 0) * σ 1 * (σ 0 * σ 1 * σ 0 : BraidGroup 2)⁻¹ = σ 0 := by
    rw [mul_inv_eq_iff_eq_mul]; nth_rewrite 2 [hb]; simp only [mul_assoc]
  have h : (σ 0 * σ 1 * σ 0) * spell word * (σ 0 * σ 1 * σ 0 : BraidGroup 2)⁻¹ = figureEightBraid := by
    have e : spell word = (σ 1 * (σ 0)⁻¹) ^ 2 := by
      simp [spell, word, pow_two, mul_assoc]
    rw [e, figureEightBraid, ← MulAut.conj_apply, map_pow, map_mul, map_inv, MulAut.conj_apply, MulAut.conj_apply, h0, h1]
  rw [← h]
  exact Relation.EqvGen.rel _ _ (.conj 2 _ _)

variable {R : Type*} [CommRing R]

/-- **Habiro's cyclotomic expansion of the coloured Jones polynomial of the figure-eight knot**, over every commutative ring
and for every unit `r`, `s = r²`: `J_N(4₁) = Σ_{i<N} ∏_{j=1}^{i} {N+j}{N-j}`, `{k} = sᵏ - s⁻ᵏ`. -/
theorem colouredJones_figureEight (d : ℕ) (r : Rˣ) :
    colouredJones (d + 1) r ⟨2, figureEightBraid⟩
      = ∑ i ∈ range (d + 1), ∏ j ∈ range i, br (r ^ 2) (d + 1 + (j + 1)) * br (r ^ 2) (d + 1 - (j + 1)) := by
  rw [← colouredJones_markov _ _ markov_word, colouredJones_of_cj r d word (cj_word d), map_sum]
  refine sum_congr rfl fun i _ => ?_
  have hU : Units.map (eval₂ (Int.castRingHom R) (r ^ 2)).toMonoidHom qU = r ^ 2 := by
    ext; change eval₂ (Int.castRingHom R) (r ^ 2) (T 1) = _
    rw [eval₂_T, zpow_one]
  rw [map_colour, hU]; rfl

open QOU.BraidsAndKnots.KashaevLHopitalFigureEight in
/-- **The coloured Jones polynomial of the figure-eight knot at `s^N = -1`**, `s = r²`, over every commutative ring, is the
sum `Σ_{k<N} ∏_{j=1}^{k} (1 - qʲ)(1 - q⁻ʲ)`, `q = r⁴`. -/
theorem colouredJones_figureEight_root {N : ℕ} [NeZero N] {r : Rˣ} (hr : (r : R) ^ (2 * N) = -1) :
    colouredJones N r ⟨2, figureEightBraid⟩ = kashaevFigureEight ((r : R) ^ 4) (((r⁻¹ : Rˣ) : R) ^ 4) N := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (NeZero.ne N)
  have hs : (r : R) ^ 2 * ((r⁻¹ : Rˣ) : R) ^ 2 = 1 := by rw [← mul_pow, Units.mul_inv, one_pow]
  have h := figureEight_cyclotomic_eq_kashaev hs (d + 1) (by rw [← pow_mul]; exact hr)
  rw [← pow_mul, ← pow_mul] at h
  rw [← h]
  refine (colouredJones_figureEight d r).trans ?_
  refine sum_congr rfl fun i _ => prod_congr rfl fun j _ => ?_
  have hb : ∀ n : ℕ, QCalculus.MasbaumHabiro.br (r ^ 2) n
      = QOU.BraidsAndKnots.KashaevLHopitalFigureEight.br ((r : R) ^ 2) (((r⁻¹ : Rˣ) : R) ^ 2) n := fun n => by
    rw [QCalculus.MasbaumHabiro.br, QOU.BraidsAndKnots.KashaevLHopitalFigureEight.br, ← inv_pow, Units.val_pow_eq_pow_val,
      Units.val_pow_eq_pow_val]
  rw [hb, hb]

open QOU.BraidsAndKnots.KashaevLHopitalFigureEight in
/-- **Kashaev's invariant of the figure-eight knot.** At a root `r` of `Φ_{4N}`, with `N` invertible, the invariant of
Kashaev's enhanced operator on the braid `(σ₁σ₂⁻¹)²` is the sum `Σ_{k<N} ∏_{j=1}^{k} (1 - qʲ)(1 - q⁻ʲ)`, `q = r⁴`. -/
theorem kashaev_figureEight {N : ℕ} [NeZero N] [Invertible (N : R)] {r : Rˣ}
    (hr : (Polynomial.cyclotomic (4 * N) R).IsRoot (r : R)) :
    (kashaevEnh hr).openInv 2 figureEightBraid
      = kashaevFigureEight ((r : R) ^ 4) (((r⁻¹ : Rˣ) : R) ^ 4) N • 1 := by
  have h := half hr
  rw [show (2 * (N : ℤ)) = ((2 * N : ℕ) : ℤ) by push_cast; ring, zp_natCast] at h
  rw [kashaevEnh_openInv, ← colouredJones_figureEight_root h]

end QOU.Mass.QuantumSl2.FigureEightClosure
