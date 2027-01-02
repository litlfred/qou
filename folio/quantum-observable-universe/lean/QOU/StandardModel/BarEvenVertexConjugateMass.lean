/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Field.Rat
import Mathlib.Algebra.Ring.Prod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Premise B: the mass² of a Yukawa vertex is its bar norm (Stage `T2` `[CommRing R]`)

Named hypothesis class adopted by the owner on 2026-12-18 (card
`cmsg_01CLiYvjTLE97k3bqmy2GDQMYC4wdzs8kvnK8yzyuSXFK2`, verbatim *"Adopt as named hypothesis"*).

**Premise B.** The mass² of a Dirac pair is the coupling of its Yukawa vertex times the coupling
of its conjugate block, and it is bar-even: it lies in the subring fixed by the bar involution
`q ↦ q⁻¹`.

Setting: a commutative ring `R`, `q, qinv ∈ R` with `q * qinv = 1`, and a ring endomorphism
`bar : R →+* R` with `bar q = qinv`, `bar qinv = q` and `bar ∘ bar = id`. No field, no `ℝ`, no
division, no measured value.

The conjugate block has one of two couplings (D3 computation, 2026-12-18, exact over `ℚ` at four
values of `q`): at fixed leg order (the dual-weight antiparticle image of `def:antiparticle`, or
leg-order reversal alone, `QOU.BraidsAndKnots.TwoTimeReversals`) it is the bar image `bar g`; with
both the weights dualised and the legs reversed (the rigid dual `(V ⊗ W)^* = W^* ⊗ V^*`) it is `g`
again. The class records this as the field `partner`.

Results, for the Georgi–Jarlskog `45`-type double ratio `g = -q⁴ [3]_q`, `[3]_q = q² + 1 + qinv²`:

* `bar_gjVertex` — `bar g = -qinv⁴ [3]_q`;
* `gj_norm` — `g · bar g = [3]_q²`, and `bar_three_sq` — `[3]_q²` is bar-even;
* `gj_sq_bar_defect` — `g² - (bar g)² = (q⁸ - qinv⁸) [3]_q²`, so `g²` is not bar-even unless
  `(q⁸ - qinv⁸) [3]_q² = 0`;
* `conj_coupling_eq_bar` — under B (and `(q⁸ - qinv⁸) [3]_q² ≠ 0`) the conjugate block is the
  bar image: the rigid-dual partner is excluded by bar-evenness;
* `c10_eq_three_sq` — under B the charm-lock coefficient (the mass² ratio `N`) is `[3]_q²`;
* `charm_lock_norm_iff_lepton_square_lock` — with P2 and P3 in norm form, the norm-form charm
  lock `N(y_b) y_c = [3]_q² N(y_s) y_t` is equivalent to the lepton-square lock
  `N(y_τ) y_c = N(y_μ) y_t`, where `N(y) = y · y'` (vertex coupling times conjugate-block coupling);
* `charm_lock_bar_even_vertex_package` — single bundled package combining items 1–3 of
  `prop:charm-lock-coefficient-from-bar-even-mass` with each item's exact hypotheses;
* `barEvenVertexConjugateMass_consistent` — a model over `ℚ × ℚ` with `bar` the swap,
  `q = (2, 1/2)`, in which the nondegeneracy hypothesis holds.

`0` `sorry`, `0` custom axioms, `0` global instances of the class.

-- Ref: [georgi-jarlskog1979] Georgi & Jarlskog (1979), Phys. Lett. B 86(3-4), 297–300
-- Ref: [leitner2026] appendix-standard-model/bar-even-vertex-conjugate-mass — content block
-/

set_option autoImplicit false

namespace QOU.StandardModel.BarEvenVertexConjugateMass

variable {R : Type*} [CommRing R]

/-- Balanced q-integer `[3]_q = q² + 1 + q⁻²`, with `qinv` standing for `q⁻¹`. -/
def three (q qinv : R) : R := q ^ 2 + 1 + qinv ^ 2

/-- Georgi–Jarlskog `45`-type double ratio of the vertex `10 ⊗ 5̄`: `g = -q⁴ [3]_q`. -/
def gjVertex (q qinv : R) : R := -(q ^ 4) * three q qinv

/-- Its bar image: `ḡ = -q⁻⁴ [3]_q`. -/
def gjVertexBar (q qinv : R) : R := -(qinv ^ 4) * three q qinv

/-- **Premise B** (named hypothesis, owner card 2026-12-18; `0` global instances).

`g` is the coupling of a Yukawa vertex, `gC` the coupling of its conjugate block, `N` the mass²
(ratio) of the Dirac pair. -/
class BarEvenVertexConjugateMass (R : Type*) [CommRing R]
    (q qinv : R) (bar : R →+* R) (g gC N : R) : Prop where
  /-- `q` is a unit with inverse `qinv`. -/
  q_mul_qinv : q * qinv = 1
  /-- The bar involution sends `q` to `qinv`. -/
  bar_q : bar q = qinv
  /-- The bar involution sends `qinv` to `q`. -/
  bar_qinv : bar qinv = q
  /-- The bar map is an involution. -/
  bar_bar : ∀ x, bar (bar x) = x
  /-- The two readings of the conjugate block (D3): fixed leg order gives `bar g`; the rigid
  dual (weights dualised and legs reversed) gives `g`. -/
  partner : gC = bar g ∨ gC = g
  /-- B, first half: mass² is vertex coupling times conjugate-block coupling. -/
  mass_sq_eq : N = g * gC
  /-- B, second half: mass² is bar-even. -/
  mass_sq_bar_even : bar N = N

/-- `[3]_q` is bar-even. -/
theorem bar_three (bar : R →+* R) {q qinv : R} (hq : bar q = qinv) (hqi : bar qinv = q) :
    bar (three q qinv) = three q qinv := by
  have h : bar (three q qinv) = bar q ^ 2 + 1 + bar qinv ^ 2 := by
    simp only [three, map_add, map_pow, map_one]
  rw [h, hq, hqi]
  unfold three
  ring

/-- `[3]_q²` is bar-even. -/
theorem bar_three_sq (bar : R →+* R) {q qinv : R} (hq : bar q = qinv) (hqi : bar qinv = q) :
    bar (three q qinv ^ 2) = three q qinv ^ 2 := by
  rw [map_pow, bar_three bar hq hqi]

/-- The bar image of the vertex `g = -q⁴[3]_q` is `ḡ = -q⁻⁴[3]_q`. -/
theorem bar_gjVertex (bar : R →+* R) {q qinv : R} (hq : bar q = qinv) (hqi : bar qinv = q) :
    bar (gjVertex q qinv) = gjVertexBar q qinv := by
  have h : bar (gjVertex q qinv) = -(bar q ^ 4) * bar (three q qinv) := by
    simp only [gjVertex, map_mul, map_neg, map_pow]
  rw [h, bar_three bar hq hqi, hq]
  rfl

/-- Norm of the vertex: `g · ḡ = [3]_q²`.
Certificate: `g ḡ - [3]² = [3]² (q³qinv³ + q²qinv² + q qinv + 1)(q qinv - 1)`. -/
theorem gj_norm (q qinv : R) (h : q * qinv = 1) :
    gjVertex q qinv * gjVertexBar q qinv = three q qinv ^ 2 := by
  unfold gjVertex gjVertexBar
  linear_combination
    (three q qinv ^ 2 * (q ^ 3 * qinv ^ 3 + q ^ 2 * qinv ^ 2 + q * qinv + 1)) * h

/-- The square of the vertex is not bar-even: `g² - ḡ² = (q⁸ - qinv⁸) [3]_q²`. -/
theorem gj_sq_bar_defect (q qinv : R) :
    gjVertex q qinv ^ 2 - gjVertexBar q qinv ^ 2 = (q ^ 8 - qinv ^ 8) * three q qinv ^ 2 := by
  unfold gjVertex gjVertexBar
  ring

/-- Bar-evenness of `g · bar g` for any involutive ring endomorphism. -/
theorem norm_bar_even (bar : R →+* R) (hinv : ∀ x, bar (bar x) = x) (g : R) :
    bar (g * bar g) = g * bar g := by
  rw [map_mul, hinv]
  exact mul_comm _ _

/-- **Under B the conjugate block is the bar image.** If the vertex is the Georgi–Jarlskog
`g = -q⁴[3]_q` and `(q⁸ - qinv⁸)[3]_q² ≠ 0`, the rigid-dual partner `gC = g` would make the mass²
`g²` bar-odd, so `gC = ḡ`. -/
theorem conj_coupling_eq_bar {q qinv : R} {bar : R →+* R} {g gC N : R}
    [inst : BarEvenVertexConjugateMass R q qinv bar g gC N]
    (hg : g = gjVertex q qinv) (hreg : (q ^ 8 - qinv ^ 8) * three q qinv ^ 2 ≠ 0) :
    gC = gjVertexBar q qinv := by
  have hbg : bar g = gjVertexBar q qinv := by
    rw [hg]
    exact bar_gjVertex bar inst.bar_q inst.bar_qinv
  rcases inst.partner with h | h
  · rw [h, hbg]
  · exfalso
    apply hreg
    have hN := inst.mass_sq_bar_even
    rw [inst.mass_sq_eq, map_mul, h, hbg] at hN
    rw [hg] at hN
    have hd := gj_sq_bar_defect q qinv
    linear_combination (-1 : R) * hd - hN

/-- **c10 = [3]_q² is derived from B.** The mass² ratio `N` of the second-generation
Georgi–Jarlskog pair, which is the charm-lock coefficient `c10`, equals `[3]_q²`. -/
theorem c10_eq_three_sq {q qinv : R} {bar : R →+* R} {g gC N : R}
    [inst : BarEvenVertexConjugateMass R q qinv bar g gC N]
    (hg : g = gjVertex q qinv) (hreg : (q ^ 8 - qinv ^ 8) * three q qinv ^ 2 ≠ 0) :
    N = three q qinv ^ 2 := by
  have hC := conj_coupling_eq_bar (inst := inst) hg hreg
  rw [inst.mass_sq_eq, hC, hg]
  exact gj_norm q qinv inst.q_mul_qinv

/-- The derived coefficient is bar-even, as B requires. -/
theorem c10_bar_even {q qinv : R} {bar : R →+* R} {g gC N : R}
    [inst : BarEvenVertexConjugateMass R q qinv bar g gC N] :
    bar N = N ∧ bar (three q qinv ^ 2) = three q qinv ^ 2 := by
  refine ⟨inst.mass_sq_bar_even, ?_⟩
  exact bar_three_sq bar inst.bar_q inst.bar_qinv

/-- **Charm lock ⇔ lepton-square lock under B** (norm form). Primed variables are the couplings
of the conjugate block. With P2 in norm form (`y_b y_b' = y_τ y_τ'`) and P3 in norm form
(`y_μ y_μ' = g gC y_s y_s'`), the charm lock with `c10 = [3]_q²` is equivalent to the
lepton-square lock `y_τ y_τ' y_c = y_μ y_μ' y_t`. -/
theorem charm_lock_norm_iff_lepton_square_lock {q qinv : R} {bar : R →+* R} {g gC N : R}
    [inst : BarEvenVertexConjugateMass R q qinv bar g gC N]
    (hg : g = gjVertex q qinv) (hreg : (q ^ 8 - qinv ^ 8) * three q qinv ^ 2 ≠ 0)
    (yb yb' ytau ytau' ys ys' ymu ymu' yc yt : R)
    (hP2 : yb * yb' = ytau * ytau')
    (hP3 : ymu * ymu' = g * gC * (ys * ys')) :
    (yb * yb' * yc = three q qinv ^ 2 * (ys * ys') * yt) ↔
      (ytau * ytau' * yc = ymu * ymu' * yt) := by
  have hN : N = three q qinv ^ 2 := c10_eq_three_sq (inst := inst) hg hreg
  have hm : N = g * gC := inst.mass_sq_eq
  constructor
  · intro h
    linear_combination h - yc * hP2 - yt * hP3 + ys * ys' * yt * hm - ys * ys' * yt * hN
  · intro h
    linear_combination h + yc * hP2 + yt * hP3 - ys * ys' * yt * hm + ys * ys' * yt * hN

/-- P2 and P3 in each block give them in norm form. -/
theorem norm_forms_of_blocks (g gC yb yb' ytau ytau' ys ys' ymu ymu' : R)
    (hb : yb = ytau) (hb' : yb' = ytau') (hmu : ymu = g * ys) (hmu' : ymu' = gC * ys') :
    yb * yb' = ytau * ytau' ∧ ymu * ymu' = g * gC * (ys * ys') := by
  constructor
  · linear_combination yb' * hb + ytau * hb'
  · linear_combination ymu' * hmu + g * ys * hmu'

/-- **Bundled package for `prop:charm-lock-coefficient-from-bar-even-mass`**: combines all three
numbered items of the proposition with each item's exact hypotheses:

1. **Norm of the vertex:** `bar g = -qinv⁴ [3]_q`, `g · bar g = [3]_q²`, `g · bar g` and `[3]_q²`
   are bar-even, and `g² - (bar g)² = (q⁸ - qinv⁸) [3]_q²`.
2. **The coefficient:** under premise B (`BarEvenVertexConjugateMass`) and
   `(q⁸ - qinv⁸) [3]_q² ≠ 0`, `gC = gjVertexBar q qinv` and `N = [3]_q²`.
3. **Charm lock and lepton-square lock:** under the hypotheses of item 2, if `y_b y_b' = y_τ y_τ'`
   and `y_μ y_μ' = g gC (y_s y_s')`, then
   `y_b y_b' y_c = [3]_q² (y_s y_s') y_t ↔ y_τ y_τ' y_c = y_μ y_μ' y_t`; moreover, the per-block
   relations `y_b = y_τ`, `y_b' = y_τ'`, `y_μ = g y_s`, `y_μ' = gC y_s'` imply their norm forms. -/
theorem charm_lock_bar_even_vertex_package
    (q qinv : R) (bar : R →+* R)
    (hq_inv : q * qinv = 1) (hbar_q : bar q = qinv) (hbar_inv : ∀ x, bar (bar x) = x) :
    (bar (gjVertex q qinv) = gjVertexBar q qinv ∧
      gjVertex q qinv * gjVertexBar q qinv = three q qinv ^ 2 ∧
      bar (gjVertex q qinv * gjVertexBar q qinv) = gjVertex q qinv * gjVertexBar q qinv ∧
      bar (three q qinv ^ 2) = three q qinv ^ 2 ∧
      gjVertex q qinv ^ 2 - gjVertexBar q qinv ^ 2 = (q ^ 8 - qinv ^ 8) * three q qinv ^ 2) ∧
    (∀ (g gC N : R) [BarEvenVertexConjugateMass R q qinv bar g gC N],
      g = gjVertex q qinv → (q ^ 8 - qinv ^ 8) * three q qinv ^ 2 ≠ 0 →
        gC = gjVertexBar q qinv ∧ N = three q qinv ^ 2) ∧
    (∀ (g gC N : R) [BarEvenVertexConjugateMass R q qinv bar g gC N],
      g = gjVertex q qinv → (q ^ 8 - qinv ^ 8) * three q qinv ^ 2 ≠ 0 →
      ∀ (yb yb' ytau ytau' ys ys' ymu ymu' yc yt : R),
        ((yb * yb' = ytau * ytau' → ymu * ymu' = g * gC * (ys * ys') →
          ((yb * yb' * yc = three q qinv ^ 2 * (ys * ys') * yt) ↔
            (ytau * ytau' * yc = ymu * ymu' * yt))) ∧
         (yb = ytau → yb' = ytau' → ymu = g * ys → ymu' = gC * ys' →
          yb * yb' = ytau * ytau' ∧ ymu * ymu' = g * gC * (ys * ys')))) := by
  have hbar_qi : bar qinv = q := by
    rw [← hbar_q, hbar_inv]
  have hbar_gj : bar (gjVertex q qinv) = gjVertexBar q qinv :=
    bar_gjVertex bar hbar_q hbar_qi
  refine ⟨⟨hbar_gj, gj_norm q qinv hq_inv, ?_, bar_three_sq bar hbar_q hbar_qi,
    gj_sq_bar_defect q qinv⟩, ?_, ?_⟩
  · rw [← hbar_gj]
    exact norm_bar_even bar hbar_inv (gjVertex q qinv)
  · intro g gC N inst hg hreg
    exact ⟨conj_coupling_eq_bar (inst := inst) hg hreg,
      c10_eq_three_sq (inst := inst) hg hreg⟩
  · intro g gC N inst hg hreg yb yb' ytau ytau' ys ys' ymu ymu' yc yt
    refine ⟨fun hP2 hP3 => charm_lock_norm_iff_lepton_square_lock (inst := inst) hg hreg
        yb yb' ytau ytau' ys ys' ymu ymu' yc yt hP2 hP3,
      fun hb hb' hmu hmu' => norm_forms_of_blocks g gC yb yb' ytau ytau' ys ys' ymu ymu'
        hb hb' hmu hmu'⟩

/-! ## Consistency: a model with `q ≠ qinv` -/

/-- The swap of `ℚ × ℚ`, a ring involution. -/
def swapHom : ℚ × ℚ →+* ℚ × ℚ where
  toFun x := (x.2, x.1)
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

/-- Non-vacuity: over `ℚ × ℚ` with `bar` the swap and `q = (2, 1/2)`, premise B holds with
`g` the Georgi–Jarlskog vertex, `gC = bar g`, `N = g · bar g`, and the nondegeneracy hypothesis of
`c10_eq_three_sq` holds. -/
theorem barEvenVertexConjugateMass_consistent :
    ∃ (q qinv g gC N : ℚ × ℚ) (bar : ℚ × ℚ →+* ℚ × ℚ),
      g = gjVertex q qinv ∧ (q ^ 8 - qinv ^ 8) * three q qinv ^ 2 ≠ 0 ∧
      BarEvenVertexConjugateMass (ℚ × ℚ) q qinv bar g gC N := by
  refine ⟨((2 : ℚ), (1 / 2 : ℚ)), ((1 / 2 : ℚ), (2 : ℚ)),
    gjVertex ((2 : ℚ), (1 / 2 : ℚ)) ((1 / 2 : ℚ), (2 : ℚ)),
    swapHom (gjVertex ((2 : ℚ), (1 / 2 : ℚ)) ((1 / 2 : ℚ), (2 : ℚ))),
    gjVertex ((2 : ℚ), (1 / 2 : ℚ)) ((1 / 2 : ℚ), (2 : ℚ)) *
      swapHom (gjVertex ((2 : ℚ), (1 / 2 : ℚ)) ((1 / 2 : ℚ), (2 : ℚ))),
    swapHom, rfl, ?_, ?_⟩
  · intro h
    have h1 := congrArg Prod.fst h
    norm_num [three] at h1
  · exact {
      q_mul_qinv := Prod.ext (by norm_num) (by norm_num)
      bar_q := rfl
      bar_qinv := rfl
      bar_bar := fun _ => rfl
      partner := Or.inl rfl
      mass_sq_eq := rfl
      mass_sq_bar_even := norm_bar_even swapHom (fun _ => rfl) _ }

end QOU.StandardModel.BarEvenVertexConjugateMass
