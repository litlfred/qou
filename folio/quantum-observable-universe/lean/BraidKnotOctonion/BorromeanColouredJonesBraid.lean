import BraidKnotOctonion.BorromeanCableChebyshev
import BraidKnotOctonion.BorromeanClosedBraidTrace
import BraidKnotOctonion.FigureEightKashaev
import HeckeTemperleyLieb.BorromeanKashaevPoint

/-!
# The coloured Jones polynomial of the braid `(σ₁σ₂⁻¹)³`

The normalised `N`-coloured Jones polynomial of a braid is defined by the enhanced `R`-matrix of quantum `sl₂` in dimension `N`.
The Kauffman bracket defines it by cables: colour each component by a Chebyshev polynomial and divide by the unknot. For the
braid `(σ₁σ₂⁻¹)³`, whose closure is the Borromean rings (cited, [rolfsen]), the two agree:

* `value_borWord`: the state sum of the closed braid in dimension `d + 1` is `[d+1]` times `borJones`, the value computed from cables;
* `colouredJones_borromean`: over every commutative ring and for every unit `r`, the `R`-matrix polynomial of the braid is
  `borJones r (d + 1) = Σ_{i≤d} (-1)^i [d+1+i choose 2i+1]² (a - a⁻¹)^{4i} [i]!² ∏_{j=1}^{i} [d+1+j][d+1-j]`, `a = r²`;
* `kashaev_borromean`: at a root `r` of `Φ_{4N}`, with `N` invertible, this is Kashaev's invariant of the braid.

Three variables occur: `r = A` is the variable of the Kauffman bracket, `a = r²` is the parameter `q` of `U_q(sl₂)`, and `r⁴` is the variable
of the Jones polynomial, equal to `e^{2πi/N}` in the volume conjecture.

**Why.** Over `ℚ(T)` a cable of `n` strands carries `V_1^{⊗n}`, the crossing of two cables is the braiding of these modules, and
closing the strands is a quantum trace. The quantum trace is additive, and the Chebyshev polynomial `S_d` picks out `V_d` in
`V_1^{⊗d}`. Both sides are Laurent polynomials with integer coefficients, so the identity descends to `ℤ[T, T⁻¹]` and then
holds over every commutative ring.

-- Ref: [habiro2000] §7, [murakami-murakami2001], [kirbymelvin1991]
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.FigureEightClosure

open Finset PLDiagram LaurentPolynomial
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.LinkDiagramRing
open QOU.Mass.QuantumSl2.StateSumHolonomic
open QOU.HeckeTemperleyLieb.TLRect
open QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance MathlibExt.KashaevJones

theorem unitGeneric_sU : UnitGeneric ((sU : Qsˣ) : Qs) := fun n hn => by
  refine (sub_ne_zero.2 fun h => nr_sq.2 ((2 * n : ℕ) : ℤ) (by omega) ?_).isUnit
  rw [zpow_natCast, pow_mul]; exact h

/-- **The state sum of the closed braid `(σ₂⁻¹σ₁)³`** in dimension `d + 1`. -/
theorem value_borWord (d : ℕ) :
    value (rModelOf sq sq⁻¹ sq_mul_inv d) (braidClosure borWord) = aInt sU (d + 1) * borJones sU (d + 1) := by
  have h1 := bor_chebyshev_eq_borTr sU unitGeneric_sU d d d
  have h2 := bor_chebyshevS sU (δ := QOU.HeckeTemperleyLieb.TLRectFibre.δS sU) rfl d
  have h3 : borTr (irrepWt sU.mul_inv d) (irrepWt sU.mul_inv d) (irrepWt sU.mul_inv d) =
      value (rModelOf sq sq⁻¹ sq_mul_inv d) (braidClosure borWord) := borTr_eq_value sU.mul_inv d
  rw [h1, h3, eval_chebyshevS sU (δ := QOU.HeckeTemperleyLieb.TLRectFibre.δS sU) rfl] at h2
  have hs : ((-1 : Qs) ^ d) * (-1) ^ d = 1 := by rw [← mul_pow]; norm_num
  rw [pow_add, pow_add, hs, one_mul, mul_assoc] at h2
  have h4 := congrArg (fun x => (-1 : Qs) ^ d * x) h2
  simpa only [← mul_assoc, hs, one_mul] using h4

theorem qdim_eq_aInt (d : ℕ) : qdim (d + 1) = aInt tU (d + 1) := by
  rw [qdim_eq, aInt, ← sum_range_reflect]
  refine sum_congr rfl fun i hi => ?_
  have hi := mem_range.1 hi
  have e1 : ((tU : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T 1 := rfl
  have e2 : ((tU⁻¹ : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T (-1) := rfl
  rw [e1, e2, T_pow, T_pow, ← T_add]
  congr 1
  omega

theorem jonesPoly_borWord (d : ℕ) : jonesPoly (d + 1) ⟨2, spell borWord⟩ = borJones tU (d + 1) := by
  have h := unnorm_eq_cj d borWord
  have hinj := IsFractionRing.injective Zq Qs
  have h1 : algebraMap Zq Qs (dbl (cj ⟨_, braidClosure borWord⟩ d)) = cjField ⟨_, braidClosure borWord⟩ d := cj_spec _ d
  have hw : writhe (braidClosure borWord) = 0 := by
    rw [QOU.SchurWeyl.JonesPolynomialClosure.writhe_braidClosure]; rfl
  have hU : Units.map (algebraMap Zq Qs).toMonoidHom tU = sU := by ext; rfl
  rw [cjField, normValue, hw, zpow_zero, Units.val_one, one_mul, value_borWord, ← hU, ← map_aInt, ← map_borJones, ← map_mul] at h1
  have h2 := hinj h1
  rw [← h, unnorm_eq, qdim_eq_aInt, mul_comm] at h2
  exact mul_left_cancel₀ (aInt_tU_ne_zero d) h2

/-- The braid `(σ₁σ₂⁻¹)³`; its closure is the Borromean rings (cited). -/
def borromeanBraid : BraidGroup 2 := (σ 0 * (σ 1)⁻¹) ^ 3

theorem markov_borWord : MarkovEquiv ⟨2, spell borWord⟩ ⟨2, borromeanBraid⟩ := by
  have h : σ 1 * spell borWord * (σ 1 : BraidGroup 2)⁻¹ = borromeanBraid := by
    have e : spell borWord = ((σ 1)⁻¹ * σ 0 : BraidGroup 2) ^ 3 := by
      simp [spell, borWord, pow_succ, mul_assoc]
    rw [e, borromeanBraid]; simp only [pow_succ, pow_zero, one_mul, mul_assoc, mul_inv_cancel_left]
  rw [← h]
  exact Relation.EqvGen.rel _ _ (.conj 2 _ _)

variable {R : Type*} [CommRing R]

/-- **The coloured Jones polynomial of the Borromean rings.** Over every commutative ring and for every unit `r`, the normalised
`(d+1)`-coloured Jones polynomial of the braid `(σ₁σ₂⁻¹)³` is `borJones r (d + 1)`. -/
theorem colouredJones_borromean (d : ℕ) (r : Rˣ) :
    colouredJones (d + 1) r ⟨2, borromeanBraid⟩ = borJones r (d + 1) := by
  rw [← colouredJones_markov _ _ markov_borWord, colouredJones, jonesPoly_borWord, map_borJones, spec_tU]

/-- **Kashaev's invariant of the Borromean rings.** -/
theorem kashaev_borromean {N : ℕ} [NeZero N] [Invertible (N : R)] {r : Rˣ}
    (hr : (Polynomial.cyclotomic (4 * N) R).IsRoot (r : R)) :
    (kashaevEnh hr).openInv 2 borromeanBraid = borJones r N • 1 := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (NeZero.ne N)
  rw [kashaevEnh_openInv]
  exact congrArg (· • 1) (colouredJones_borromean d r)

end QOU.Mass.QuantumSl2.FigureEightClosure
