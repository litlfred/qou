import QOU.BraidsAndKnots.KnotTheory
import HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# QOU.KnotTheory.JonesPolynomial — Jones polynomial as Hecke Markov trace

The **Jones polynomial** of an oriented link `L` is the Markov trace of
the braid word `β` whose closure represents `L`, evaluated in the
Iwahori-Hecke algebra `H_n(q)`:

  J_L(q) = tr_M( ρ_{n,q}(β) )                                  (Jones 1985)

where `ρ_{n,q}` is the Hecke representation of the braid group `B_n` and
`tr_M` is the unique (up to scaling) Markov trace on `H_n(q)` satisfying
the closure-stability axioms.

## Constructive `[CommRing R]` realization (`0` opaques, `0` `Real.sqrt` / `Real.rpow`)

We evaluate any `BraidWord` directly inside the `d = 2` Ocneanu–Turaev
weighted Markov trace tower `HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower`
over `LaurentPolynomial ℤ` (`u = T 1`, `u⁻¹ = T (-1)`), divide out the
`(m + 1)` loop factors `(1 + u²)` exactly in `Polynomial ℤ` via
`Polynomial.divByMonic`, and expose both:
* the generic `[CommRing R]` evaluator `jonesAtRing β q qi : R` (`Refs: qou-w4la`), and
* the evaluation-layer wrapper `jonesAt : BraidWord → ℝ → ℝ` via integer `zpow`
  (`0` outside-boundary transcendental tokens), discharging `JonesPolynomialDef`
  (`closed_form_unknot` and `closed_form_trefoil_right` for all `q : ℝ`).

-- Ref: [jones1985] Jones polynomial via Hecke (Bull. AMS 12)
-- Ref: [jones1987] Kauffman bracket = Hecke Markov trace
-- Ref: [kauffman1987] Kauffman bracket / Skein relation
-/

namespace QOU.KnotTheory.JonesPolynomial

open QOU.KnotTheory
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

/-- Coefficient Laurent ring `ℤ[u, u⁻¹]` (`u = q^{-1/2}`) for exact algebraic Markov traces. -/
abbrev JonesLaurent : Type := LaurentPolynomial ℤ

/-- Formal parameter `u = T 1` in `ℤ[u, u⁻¹]`. -/
noncomputable def uQ : JonesLaurent := LaurentPolynomial.T 1

/-- Formal inverse parameter `u⁻¹ = T (-1)` in `ℤ[u, u⁻¹]`. -/
noncomputable def uQInv : JonesLaurent := LaurentPolynomial.T (-1)

theorem uq_mul_uqinv : uQ * uQInv = 1 := by
  unfold uQ uQInv
  rw [← LaurentPolynomial.T_add]
  simp

/-- Number of Hecke generators `m` needed to host `β` on `m + 1` strands. -/
def braidGenBound (β : BraidWord) : ℕ :=
  β.letters.foldr (fun l acc => max (l.index + 1) acc) (β.strands - 1)

/-- Map a single `BraidLetter` into `Hecke (LaurentPolynomial ℤ) uQ uQInv m`. -/
noncomputable def evalBraidLetter (m : ℕ) (l : BraidLetter) :
    QOU.SchurWeyl.Hecke JonesLaurent uQ uQInv m :=
  if h : l.index < m then
    match l.sign with
    | .positive => QOU.SchurWeyl.Hecke.σ JonesLaurent uQ uQInv m ⟨l.index, h⟩
    | .negative => QOU.SchurWeyl.Hecke.σInv JonesLaurent uQ uQInv m ⟨l.index, h⟩
  else 1

/-- Map a list of `BraidLetter`s to their product in `Hecke JonesLaurent uQ uQInv m`. -/
noncomputable def evalBraidWord (m : ℕ) (ls : List BraidLetter) :
    QOU.SchurWeyl.Hecke JonesLaurent uQ uQInv m :=
  (ls.map (evalBraidLetter m)).prod

/-- Undivided framed `d = 2` Ocneanu trace in `ℤ[u, u⁻¹]`, carrying `(1 + u²)^{m + 1}` times
the Jones Laurent polynomial in `q = u⁻²`. -/
noncomputable def rawFramedOcneanuLaurent (β : BraidWord) : JonesLaurent :=
  let m := braidGenBound β
  (uQInv * (1 + LaurentPolynomial.T 2)) ^ m * LaurentPolynomial.T (-(2 * β.writhe)) *
    ocneanuRankTrace JonesLaurent uq_mul_uqinv 2 m (evalBraidWord m β.letters)

/-- Monic `d = 2` quantum-loop polynomial `X² + 1 ∈ ℤ[X]`. -/
noncomputable def loopPoly : Polynomial ℤ := Polynomial.X ^ 2 + 1

theorem monic_loop_poly : loopPoly.Monic :=
  Polynomial.monic_X_pow_add_C 1 (by decide)

/-- Iterated exact polynomial division by `X² + 1`. -/
noncomputable def divLoopPolyIter : ℕ → Polynomial ℤ → Polynomial ℤ
  | 0, p => p
  | k + 1, p => divLoopPolyIter k (p /ₘ loopPoly)

theorem mul_div_by_monic_loop (g : Polynomial ℤ) :
    (g * loopPoly) /ₘ loopPoly = g := by
  have hdeg : (0 : Polynomial ℤ).degree < loopPoly.degree := by
    rw [Polynomial.degree_zero]
    exact WithBot.bot_lt_iff_ne_bot.mpr (Polynomial.degree_eq_bot.not.mpr monic_loop_poly.ne_zero)
  exact (Polynomial.div_modByMonic_unique g 0 monic_loop_poly ⟨by ring, hdeg⟩).1

theorem div_loop_poly_iter_mul_pow (k : ℕ) (g : Polynomial ℤ) :
    divLoopPolyIter k (g * loopPoly ^ k) = g := by
  induction k with
  | zero => simp [divLoopPolyIter]
  | succ k ih =>
    rw [divLoopPolyIter, pow_succ, ← mul_assoc, mul_div_by_monic_loop, ih]

/-- Nonnegative exponent shift `3 c(β) + m + 2` clearing all negative `u`-powers of
`rawFramedOcneanuLaurent β` into `ℤ[X]`. -/
def jonesShiftExp (β : BraidWord) : ℕ :=
  3 * β.crossingCount + braidGenBound β + 2

/-- Constructive Laurent-polynomial Jones invariant in `ℤ[u, u⁻¹]` (`T (-2k)` represents `q^k`). -/
noncomputable def jonesLaurent (β : BraidWord) : JonesLaurent :=
  let m := braidGenBound β
  let s := jonesShiftExp β
  let shifted := LaurentPolynomial.trunc (rawFramedOcneanuLaurent β * LaurentPolynomial.T (s : ℤ))
  Polynomial.toLaurent (divLoopPolyIter (m + 1) shifted) * LaurentPolynomial.T (-(s : ℤ))

/-- Signed power `q^k` (`k ≥ 0`) or `qi^{-k}` (`k < 0`) in any `[CommRing R]`. -/
def signedPow {R : Type*} [CommRing R] (q qi : R) (k : ℤ) : R :=
  if 0 ≤ k then q ^ k.toNat else qi ^ (-k).toNat

/-- Generic `[CommRing R]` additive evaluation `ℤ[u, u⁻¹] →+ R` sending `u^e ↦ signedPow q qi ((-e)/2)`. -/
noncomputable def evalHalfEvenLaurentRingHom {R : Type*} [CommRing R] (q qi : R) :
    JonesLaurent →+ R where
  toFun p := p.coeff.sum (fun e c => (c : R) * signedPow q qi ((-e) / 2))
  map_zero' := Finsupp.sum_zero_index
  map_add' a b := by
    rw [AddMonoidAlgebra.coeff_add]
    exact Finsupp.sum_add_index' (fun _ => by simp) (fun _ _ _ => by push_cast; ring)

theorem eval_half_even_laurent_ring_t {R : Type*} [CommRing R] (q qi : R) (n : ℤ) :
    evalHalfEvenLaurentRingHom q qi (LaurentPolynomial.T n) = signedPow q qi ((-n) / 2) := by
  change (Finsupp.single n (1 : ℤ)).sum (fun e c => (c : R) * signedPow q qi ((-e) / 2)) = _
  rw [Finsupp.sum_single_index (by simp)]
  simp

/-- **§7c Generic `[CommRing R]` Jones invariant (`Refs: qou-w4la`):** evaluates `jonesLaurent β`
over any commutative ring `R` at `(q, qi)`. -/
noncomputable def jonesAtRing {R : Type*} [CommRing R] (β : BraidWord) (q qi : R) : R :=
  evalHalfEvenLaurentRingHom q qi (jonesLaurent β)

/-- Additive evaluation homomorphism `ℤ[u, u⁻¹] →+ ℝ` sending `u^e ↦ q ^ ((-e) / 2)`
via algebraic integer powers (`zpow`; zero `Real.sqrt` / `Real.rpow`). -/
noncomputable def evalHalfEvenLaurentHom (q : ℝ) : JonesLaurent →+ ℝ where
  toFun p := p.coeff.sum (fun e c => (c : ℝ) * q ^ ((-e) / 2))
  map_zero' := Finsupp.sum_zero_index
  map_add' a b := by
    rw [AddMonoidAlgebra.coeff_add]
    exact Finsupp.sum_add_index' (fun _ => by simp) (fun _ _ _ => by push_cast; ring)

theorem eval_half_even_laurent_t (n : ℤ) (q : ℝ) :
    evalHalfEvenLaurentHom q (LaurentPolynomial.T n) = q ^ ((-n) / 2) := by
  change (Finsupp.single n (1 : ℤ)).sum (fun e c => (c : ℝ) * q ^ ((-e) / 2)) = _
  rw [Finsupp.sum_single_index (by simp)]
  simp

/-- The Jones polynomial of a braid word, evaluated constructively as a real-valued
    function of the deformation parameter `q : ℝ` from the `d = 2` Ocneanu–Markov trace
    over `LaurentPolynomial ℤ` (`0` opaques, `0` axioms). -/
noncomputable def jonesAt (β : BraidWord) (q : ℝ) : ℝ :=
  evalHalfEvenLaurentHom q (jonesLaurent β)

theorem uq_sq_eq_t2 : uQ ^ 2 = LaurentPolynomial.T 2 := by
  unfold uQ
  rw [LaurentPolynomial.T_pow]
  norm_num

theorem jones_laurent_unknot : jonesLaurent unknot = 1 := by
  have hbg : braidGenBound unknot = 0 := rfl
  have hs : jonesShiftExp unknot = 2 := rfl
  have hw : unknot.writhe = 0 := rfl
  have heval : evalBraidWord 0 unknot.letters = 1 := rfl
  have htr : ocneanuRankTrace JonesLaurent uq_mul_uqinv 2 0 1 = 1 + LaurentPolynomial.T 2 := by
    rw [ocneanuRankTrace_one, (conventionD_d2_parameters JonesLaurent uQ).1, pow_one, uq_sq_eq_t2]
  have hraw : rawFramedOcneanuLaurent unknot * LaurentPolynomial.T 2 =
      Polynomial.toLaurent (Polynomial.X ^ 2 * loopPoly ^ 1) := by
    unfold rawFramedOcneanuLaurent
    rw [hbg, hw]
    dsimp only
    rw [heval, htr]
    simp only [loopPoly, pow_zero, pow_one, mul_zero, neg_zero, LaurentPolynomial.T_zero,
      one_mul, map_mul, map_add, map_one, Polynomial.toLaurent_X_pow]
    ring
  unfold jonesLaurent
  rw [hbg, hs]
  change Polynomial.toLaurent
      (divLoopPolyIter 1 (LaurentPolynomial.trunc (rawFramedOcneanuLaurent unknot * LaurentPolynomial.T 2))) *
      LaurentPolynomial.T (-2) = 1
  rw [hraw, Polynomial.trunc_toLaurent, div_loop_poly_iter_mul_pow 1 (Polynomial.X ^ 2),
    Polynomial.toLaurent_X_pow, Nat.cast_ofNat, ← LaurentPolynomial.T_add]
  norm_num

theorem jones_laurent_trefoil :
    jonesLaurent trefoil =
      LaurentPolynomial.T (-2) + LaurentPolynomial.T (-6) - LaurentPolynomial.T (-8) := by
  have hbg : braidGenBound trefoil = 1 := rfl
  have hs : jonesShiftExp trefoil = 12 := rfl
  have hw : trefoil.writhe = 3 := rfl
  let σ0 : QOU.SchurWeyl.Hecke JonesLaurent uQ uQInv 1 :=
    QOU.SchurWeyl.Hecke.σ JonesLaurent uQ uQInv 1 ⟨0, by decide⟩
  have heval : evalBraidWord 1 trefoil.letters = σ0 * (σ0 * σ0) := by
    change σ0 * (σ0 * (σ0 * 1)) = σ0 * (σ0 * σ0)
    rw [mul_one]
  have hquad : σ0 * σ0 = (uQ - uQInv) • σ0 + 1 :=
    QOU.SchurWeyl.Hecke.σ_quadratic_qou JonesLaurent uQ uQInv 1 uq_mul_uqinv ⟨0, by decide⟩
  have hcube : σ0 * (σ0 * σ0) = ((uQ - uQInv) ^ 2 + 1) • σ0 + (uQ - uQInv) • 1 := by
    calc σ0 * (σ0 * σ0)
        = σ0 * ((uQ - uQInv) • σ0 + 1) := by rw [hquad]
      _ = (uQ - uQInv) • (σ0 * σ0) + σ0 := by rw [mul_add, mul_smul_comm, mul_one]
      _ = (uQ - uQInv) • ((uQ - uQInv) • σ0 + 1) + σ0 := by rw [hquad]
      _ = ((uQ - uQInv) ^ 2 + 1) • σ0 + (uQ - uQInv) • 1 := by
        rw [smul_add, smul_smul, add_smul, one_smul, sq]
        abel
  have htr_one : ocneanuRankTrace JonesLaurent uq_mul_uqinv 2 1 1 = (1 + uQ ^ 2) ^ 2 := by
    rw [ocneanuRankTrace_one, (conventionD_d2_parameters JonesLaurent uQ).1]
  have htr_σ0 : ocneanuRankTrace JonesLaurent uq_mul_uqinv 2 1 σ0 = uQ ^ 3 * (1 + uQ ^ 2) := by
    have hσ0_emb : σ0 =
        heckeEmbed JonesLaurent uQ uQInv 0 1 *
          QOU.SchurWeyl.Hecke.σ JonesLaurent uQ uQInv (0 + 1) (Fin.last 0) := by
      rw [map_one, one_mul]
      rfl
    rw [hσ0_emb, ocneanuRankTrace_markov_pos JonesLaurent uq_mul_uqinv (by decide : 1 ≤ 2) 0 1,
      ocneanuRankTrace_one, (conventionD_d2_parameters JonesLaurent uQ).1, pow_one,
      (conventionD_d2_parameters JonesLaurent uQ).2]
  have htr_cube : ocneanuRankTrace JonesLaurent uq_mul_uqinv 2 1 (evalBraidWord 1 trefoil.letters) =
      (1 + uQ ^ 2) * (uQ ^ 5 + uQ - uQInv) := by
    rw [heval, hcube, map_add, map_smul, map_smul, htr_σ0, htr_one, smul_eq_mul, smul_eq_mul]
    calc ((uQ - uQInv) ^ 2 + 1) * (uQ ^ 3 * (1 + uQ ^ 2)) + (uQ - uQInv) * (1 + uQ ^ 2) ^ 2
        = (1 + uQ ^ 2) *
            (uQ ^ 5 - 2 * (uQ * uQInv) * uQ ^ 3 + (uQ * uQInv) ^ 2 * uQ +
              2 * uQ ^ 3 + uQ - uQInv - (uQ * uQInv) * uQ) := by ring
      _ = (1 + uQ ^ 2) * (uQ ^ 5 + uQ - uQInv) := by
        rw [uq_mul_uqinv]
        ring
  have htneg6 : LaurentPolynomial.T (-(2 * (3 : ℤ))) = uQInv ^ 6 := by
    unfold uQInv
    rw [LaurentPolynomial.T_pow]
    norm_num
  have ht12 : (LaurentPolynomial.T 12 : JonesLaurent) = uQ ^ 12 := by
    unfold uQ
    rw [LaurentPolynomial.T_pow]
    norm_num
  have hraw : rawFramedOcneanuLaurent trefoil * LaurentPolynomial.T 12 =
      Polynomial.toLaurent ((Polynomial.X ^ 10 + Polynomial.X ^ 6 - Polynomial.X ^ 4) * loopPoly ^ 2) := by
    unfold rawFramedOcneanuLaurent
    rw [hbg, hw]
    dsimp only
    rw [htr_cube, htneg6, ht12, ← uq_sq_eq_t2]
    have hpoly : Polynomial.toLaurent
        ((Polynomial.X ^ 10 + Polynomial.X ^ 6 - Polynomial.X ^ 4) * loopPoly ^ 2) =
        (uQ ^ 10 + uQ ^ 6 - uQ ^ 4) * (1 + uQ ^ 2) ^ 2 := by
      unfold loopPoly uQ
      simp only [map_mul, map_add, map_sub, map_pow, map_one, Polynomial.toLaurent_X]
      ring
    rw [hpoly]
    calc (uQInv * (1 + uQ ^ 2)) ^ 1 * uQInv ^ 6 * ((1 + uQ ^ 2) * (uQ ^ 5 + uQ - uQInv)) * uQ ^ 12
        = ((uQ * uQInv) ^ 7 * uQ ^ 10 + (uQ * uQInv) ^ 7 * uQ ^ 6 -
            (uQ * uQInv) ^ 8 * uQ ^ 4) * (1 + uQ ^ 2) ^ 2 := by ring
      _ = (uQ ^ 10 + uQ ^ 6 - uQ ^ 4) * (1 + uQ ^ 2) ^ 2 := by
        rw [uq_mul_uqinv]
        ring
  unfold jonesLaurent
  rw [hbg, hs]
  change Polynomial.toLaurent
      (divLoopPolyIter 2 (LaurentPolynomial.trunc (rawFramedOcneanuLaurent trefoil * LaurentPolynomial.T 12))) *
      LaurentPolynomial.T (-12) = _
  rw [hraw, Polynomial.trunc_toLaurent,
    div_loop_poly_iter_mul_pow 2 (Polynomial.X ^ 10 + Polynomial.X ^ 6 - Polynomial.X ^ 4)]
  simp only [map_sub, map_add, Polynomial.toLaurent_X_pow, sub_mul, add_mul, ← LaurentPolynomial.T_add]
  norm_num

/-- `[CommRing R]` closed form of the unknot Jones polynomial (`jonesAtRing unknot q qi = 1`). -/
theorem jones_at_ring_unknot {R : Type*} [CommRing R] (q qi : R) :
    jonesAtRing unknot q qi = 1 := by
  unfold jonesAtRing
  rw [jones_laurent_unknot, ← LaurentPolynomial.T_zero, eval_half_even_laurent_ring_t]
  simp [signedPow]

/-- `[CommRing R]` closed form of the right-handed trefoil Jones polynomial
(`jonesAtRing trefoil q qi = -(q ^ 4) + (q ^ 3) + q`). -/
theorem jones_at_ring_trefoil {R : Type*} [CommRing R] (q qi : R) :
    jonesAtRing trefoil q qi = -(q ^ 4) + (q ^ 3) + q := by
  unfold jonesAtRing
  rw [jones_laurent_trefoil, map_sub, map_add,
    eval_half_even_laurent_ring_t q qi (-2),
    eval_half_even_laurent_ring_t q qi (-6),
    eval_half_even_laurent_ring_t q qi (-8)]
  have s1 : signedPow q qi ((-(-2 : ℤ)) / 2) = q ^ 1 := by simp [signedPow]
  have s3 : signedPow q qi ((-(-6 : ℤ)) / 2) = q ^ 3 := by simp [signedPow]
  have s4 : signedPow q qi ((-(-8 : ℤ)) / 2) = q ^ 4 := by simp [signedPow]
  rw [s1, s3, s4]
  ring

/-- **§3b-cond witness** (now constructively discharged) for the Jones-polynomial framework. -/
class JonesPolynomialDef where
  /-- `jonesAt (unknot, q) = 1` for all q.  Normalisation convention. -/
  closed_form_unknot : ∀ q : ℝ, jonesAt unknot q = 1
  /-- Trefoil 3_1 (right-handed): `QOU.KnotTheory.trefoil`, the closed
      braid `σ_0^3` in `B_2`. -/
  closed_form_trefoil_right : ∀ q : ℝ,
    jonesAt trefoil q = -(q ^ 4) + (q ^ 3) + q

/-- Constructive instance discharging `JonesPolynomialDef` from the `d = 2` Ocneanu–Markov trace. -/
noncomputable instance : JonesPolynomialDef where
  closed_form_unknot q := by
    unfold jonesAt
    rw [jones_laurent_unknot, ← LaurentPolynomial.T_zero, eval_half_even_laurent_t]
    norm_num
  closed_form_trefoil_right q := by
    unfold jonesAt
    rw [jones_laurent_trefoil, map_sub, map_add,
      eval_half_even_laurent_t (-2) q,
      eval_half_even_laurent_t (-6) q,
      eval_half_even_laurent_t (-8) q]
    have h1 : ((-(-2 : ℤ)) / 2 : ℤ) = 1 := by decide
    have h3 : ((-(-6 : ℤ)) / 2 : ℤ) = (3 : ℕ) := by decide
    have h4 : ((-(-8 : ℤ)) / 2 : ℤ) = (4 : ℕ) := by decide
    rw [h1, h3, h4, zpow_one, zpow_natCast, zpow_natCast]
    ring

end QOU.KnotTheory.JonesPolynomial
