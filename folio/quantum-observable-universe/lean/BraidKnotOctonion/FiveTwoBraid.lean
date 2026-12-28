import BraidKnotOctonion.FiveTwoClosure
import BraidKnotOctonion.FigureEightKashaev

/-!
# The coloured Jones polynomials of the braid `σ₁³σ₂σ₁⁻¹σ₂`

The closure of the 3-braid `σ₁³σ₂σ₁⁻¹σ₂` (`fiveTwoBraid`) is the knot `5₂`. For every colour, over every commutative ring and at every unit `r`:

* `cj_word52`: the state sum of the closed braid is `[N] Σ_{i<N} f_i ∏_{j=1}^{i} {N+j}{N-j}`, with Masbaum's coefficients `f_i` of `twistKnot 2` at `q⁻¹`;
* `cj_fiveTwo`: the state sum of `twistKnot 2` is `[N] J_N(q²)`, `J_N = coloredJones52`;
* `colouredJones_fiveTwo`: the normalised coloured Jones polynomial of the braid is `J_N(r⁻⁴)`.

-- Ref: [masbaum2003] Theorem 5.1
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.FigureEightClosure

open Finset PLDiagram LaurentPolynomial
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.LinkDiagramRing QOU.Mass.QuantumSl2.TwistKnot
open QOU.Mass.QuantumSl2.StateSumHolonomic QOU.BraidKnot.AJFiveTwo
open QCalculus.MasbaumHabiro (br)
open QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance MathlibExt.KashaevJones

/-- **The coloured Jones polynomial of the closed braid `σ₂σ₁⁻¹σ₂σ₁³`.** -/
theorem cj_word52 (m : ℕ) :
    cj ⟨_, braidClosure word52⟩ m = qintOf (T 1) (T (-1)) (m + 1) * ∑ i ∈ range (m + 1), twistCoeff qU⁻¹ 2 i * colour qU⁻¹ (m + 1) i := by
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
  have h := normValue_eq_twistCoeff (t := t⁻¹) (b := fun j => Units.mk0 _ (hne j)) (fun _ => rfl) m 2 (by simpa using hu.neg) hfact'
  have h0 := normValue_word52 (Units.mul_inv t) m hu hfact (Units.inv_mul t) hfact'
  rw [cj_spec, cjField]
  have hU : Units.map qToS.toMonoidHom qU = t ^ 2 := by
    ext; change qToS (T 1) = _
    rw [qToS_T, ht]
  rw [map_mul, map_sum, map_qintOf]
  simp only [map_mul, map_twistCoeff, map_colour, map_inv, hU]
  refine Eq.trans ?_ (h0.trans (h.trans ?_))
  · rfl
  · simp only [inv_pow, inv_inv]
    rw [qintOf_comm]
    congr 2
    · rw [qToS_T, ht]
    · rw [qToS_T, Units.val_inv_eq_inv_val, ← ht, ← zpow_neg]; rfl

theorem qintOf_T_ne_zero (m : ℕ) : (qintOf (T 1) (T (-1)) (m + 1) : ℤ[T;T⁻¹]) ≠ 0 := fun h => by
  have := qdim_eq_dbl m
  rw [h, map_zero] at this
  exact MathlibExt.KashaevJones.qdim_ne_zero (m + 1) this

/-- **The state sum of the diagram of `5₂` is `[N] J_N(q²)`** over `ℤ[q^{±1}]`. -/
theorem cj_fiveTwo (m : ℕ) : cj (twistKnot 2) m = qintOf (T 1) (T (-1)) (m + 1) * coloredJones52 ((T 1 : ℤ[T;T⁻¹]) ^ 2) (m + 1) := by
  have hid : ∀ P : ℤ[T;T⁻¹], eval₂ (Int.castRingHom ℤ[T;T⁻¹]) qU P = P := fun P => by
    induction P using LaurentPolynomial.induction_on' with
    | add p q hp hq => rw [map_add, hp, hq]
    | C_mul_T n b =>
      rw [map_mul, eval₂_C, eval₂_T]
      have e : ((qU ^ n : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T n := by
        have : ∀ k : ℕ, ((qU ^ (k : ℤ) : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T k := fun k => by
          rw [zpow_natCast, Units.val_pow_eq_pow_val, show (qU : ℤ[T;T⁻¹]) = T 1 from rfl, T_pow, mul_one]
        obtain ⟨k, rfl | rfl⟩ := n.eq_nat_or_neg
        · exact this k
        · rw [zpow_neg, ← inv_zpow, zpow_natCast, Units.val_pow_eq_pow_val, show ((qU⁻¹ : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T (-1) from rfl, T_pow, mul_neg_one]
      rw [e]; congr 1
  have h := eval_cj_fiveTwo (qU) m
  rw [hid] at h
  rw [h, coloredJones52_eq_sum]
  have hi : Ring.inverse ((qU : ℤ[T;T⁻¹]) ^ 2) = ((qU⁻¹ : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) ^ 2 := by
    rw [← Units.val_pow_eq_pow_val, Ring.inverse_unit, ← Units.val_pow_eq_pow_val, inv_pow]
  change _ = _ * ∑ n ∈ range (m + 1), ((qU : ℤ[T;T⁻¹]) ^ 2) ^ n * masbaumU ((qU : ℤ[T;T⁻¹]) ^ 2) n *
    ∏ j ∈ range n, ((1 - ((qU : ℤ[T;T⁻¹]) ^ 2) ^ (m + 1) * ((qU : ℤ[T;T⁻¹]) ^ 2) ^ (j + 1)) *
      (1 - Ring.inverse ((qU : ℤ[T;T⁻¹]) ^ 2) ^ (m + 1) * ((qU : ℤ[T;T⁻¹]) ^ 2) ^ (j + 1)))
  rw [hi]; rfl

/-- The braid `σ₁³σ₂σ₁⁻¹σ₂`; its closure is the knot `5₂` (cited, [rolfsen]). -/
def fiveTwoBraid : BraidGroup 2 := σ 0 ^ 3 * σ 1 * (σ 0)⁻¹ * σ 1

theorem markov_word52 : MarkovEquiv ⟨2, spell word52⟩ ⟨2, fiveTwoBraid⟩ := by
  have h : σ 0 ^ 3 * spell word52 * (σ 0 ^ 3 : BraidGroup 2)⁻¹ = fiveTwoBraid := by
    have e : spell word52 = σ 1 * (σ 0)⁻¹ * σ 1 * σ 0 ^ 3 := by
      simp [spell, word52, pow_succ, mul_assoc]
    rw [e, fiveTwoBraid]; group
  rw [← h]
  exact Relation.EqvGen.rel _ _ (.conj 2 _ _)

variable {R : Type*} [CommRing R]

/-- **The coloured Jones polynomials of the closed braid `σ₁³σ₂σ₁⁻¹σ₂`**, over every commutative ring and at every unit `r`: `J_N(r⁻⁴)`, for the
polynomial `J_N` of the diagram of `5₂`. -/
theorem colouredJones_fiveTwo (d : ℕ) (r : Rˣ) :
    colouredJones (d + 1) r ⟨2, fiveTwoBraid⟩ = coloredJones52 (((r⁻¹ : Rˣ) : R) ^ 4) (d + 1) := by
  have key : ∑ i ∈ range (d + 1), twistCoeff qU 2 i * colour qU (d + 1) i = coloredJones52 ((T 1 : ℤ[T;T⁻¹]) ^ 2) (d + 1) :=
    mul_left_cancel₀ (qintOf_T_ne_zero d) ((cj_twistKnot 2 d).symm.trans (cj_fiveTwo d))
  have hev : ∀ a : Rˣ, ∑ i ∈ range (d + 1), twistCoeff a 2 i * colour a (d + 1) i = coloredJones52 ((a : R) ^ 2) (d + 1) := fun a => by
    have hU : Units.map (eval₂ (Int.castRingHom R) a).toMonoidHom qU = a := by
      ext; change eval₂ (Int.castRingHom R) a (T 1) = _
      rw [eval₂_T, zpow_one]
    have h := congrArg (eval₂ (Int.castRingHom R) a) key
    rw [map_sum, map_coloredJones52 _ (show IsUnit ((T 1 : ℤ[T;T⁻¹]) ^ 2) from (qU ^ 2).isUnit), map_pow, eval₂_T, zpow_one] at h
    simpa only [map_mul, map_twistCoeff, map_colour, hU] using h
  rw [← colouredJones_markov _ _ markov_word52, colouredJones_of_cj r d word52 (cj_word52 d), map_sum]
  have hU : Units.map (eval₂ (Int.castRingHom R) (r ^ 2)).toMonoidHom qU = r ^ 2 := by
    ext; change eval₂ (Int.castRingHom R) (r ^ 2) (T 1) = _
    rw [eval₂_T, zpow_one]
  simp only [map_mul, map_twistCoeff, map_colour, map_inv, hU]
  rw [hev]
  congr 1
  rw [← inv_pow, Units.val_pow_eq_pow_val, ← pow_mul]

/-- **The closed braid `σ₁³σ₂σ₁⁻¹σ₂` has the coloured Jones polynomials of the mirror image of the diagram `twistKnot 2` of `5₂`.** The state sum of the
diagram is `[N] J_N(q²)`, and the coloured Jones polynomial of the braid is `J_N(r⁻⁴)`, over every commutative ring and at every unit `r`. -/
theorem fiveTwo_braid_diagram :
    (∀ m : ℕ, cj (twistKnot 2) m = qintOf (T 1) (T (-1)) (m + 1) * coloredJones52 ((T 1 : ℤ[T;T⁻¹]) ^ 2) (m + 1)) ∧
    ∀ {R : Type*} [CommRing R] (d : ℕ) (r : Rˣ), colouredJones (d + 1) r ⟨2, fiveTwoBraid⟩ = coloredJones52 (((r⁻¹ : Rˣ) : R) ^ 4) (d + 1) :=
  ⟨cj_fiveTwo, fun d r => colouredJones_fiveTwo d r⟩

end QOU.Mass.QuantumSl2.FigureEightClosure
