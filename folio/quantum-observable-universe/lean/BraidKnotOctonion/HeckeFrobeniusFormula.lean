import BraidKnotOctonion.AlternantDiagram
import BraidKnotOctonion.MarkovAssembly
import HeckeTemperleyLieb.StandardYoungTableauBot
import Mathlib.Algebra.MvPolynomial.Basic

/-!
# The Frobenius formula for the characters of the Hecke algebra

Let `σ_1, …, σ_n` generate the Hecke algebra `H_{n+1}(q)`, `(σ − q)(σ + q⁻¹) = 0`, let `χ^λ` be the
character of the seminormal representation and `s_λ` the Schur polynomial in `x_1, …, x_N`. For a
product `σ_S` of distinct generators, each multiplied from the right or from the left, whose maximal
runs of consecutive generators have the lengths `μ_1 − 1, …, μ_ℓ − 1`,

`∑_{λ ⊢ n+1, ℓ(λ) ≤ N} χ^λ(σ_S) s_λ(x) = ∏_i q̃_{μ_i}(x)`,

`q̃_r(x) = ∑_{|κ| = r} q^{r − ℓ(κ)} (q − q⁻¹)^{ℓ(κ) − 1} x^κ`, `ℓ(κ)` the number of nonzero entries.

The base ring is commutative, `q` a unit with the `1 − q^m`, `m ≠ 0`, units.

* `boxSum`: `∑_λ ∑_T ρ_λ(y)_{TT} f(λ, box of the largest entry of T)`.
* `boxSum_succ`: a further generator `σ_{n+1}`, or none, becomes a sum over addable boxes. The
  diagonal entry of `σ_{n+1}` is the seminormal parameter at the axial distance.
* `boxSum_word`: with alternants at the end the sums over addable boxes are the walks of
  `AlternantDiagram`.
* `pow_mul_ramPoly`: the comparison with Ram's normalisation `(g − q²)(g + 1) = 0`.
* `frobenius_formula`, `frobenius_formula_blocks`: the theorem.

-- Ref: [ram1991-frobenius-formula] A. Ram, *A Frobenius formula for the characters of the Hecke
-- algebras*, Invent. Math. 106 (1991), Thm. 4.14.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeFrobenius

open Finset QOU.Mathlib QOU.Mathlib.Bialternant QOU.Mathlib.AlternantWalk
open QOU.Mathlib.AlternantDiagram QOU.Mathlib.RSSYTSchur
open QOU.BraidKnot.TableauContent
open QOU.SchurWeyl.TableauCells QOU.SchurWeyl.Seminormal QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.GenericParameter Hecke

variable {K : Type*} [CommRing K] {q : K} (qi : K) (hqi : q * qi = 1) (hq : GenericUnits q)

/-! ## The step weights of the seminormal form -/

/-- `1 / (1 − q^{−2t})`. -/
noncomputable def stepU (q : K) (t : ℤ) : K := Ring.inverse (1 - rzpow q (-2 * t))

theorem seminormalParam_eq (t : ℤ) : seminormalParam q t = (q - Ring.inverse q) * stepU q t := rfl

include hqi hq in
theorem stepWeight : StepWeight (stepU q) := by
  have hu : IsUnit q := isUnit_of_mul_eq_one q qi hqi
  have hi : ∀ t : ℤ, t ≠ 0 → stepU q t * (1 - rzpow q (-2 * t)) = 1 := fun t ht =>
    Ring.inverse_mul_cancel _ (hq _ (by omega))
  have hm : ∀ t : ℤ, rzpow q (-2 * t) * rzpow q (-2 * -t) = 1 := fun t => by
    rw [← rzpow_add hu, show -2 * t + -2 * -t = 0 by ring, rzpow_zero]
  have hadd : ∀ t : ℤ, t ≠ 0 → stepU q t + stepU q (-t) = 1 := by
    intro t ht
    have h1 := hi t ht
    have h2 := hi (-t) (neg_ne_zero.2 ht)
    have h3 := hm t
    generalize rzpow q (-2 * t) = a at *
    generalize rzpow q (-2 * -t) = b at *
    linear_combination h1 - stepU q t * a * h2 - stepU q (-t) * h1 - stepU q t * stepU q (-t) * h3
  refine ⟨hadd, fun s t hs ht hst => ?_⟩
  have h1 := hi s hs
  have h2 := hi t ht
  have h3 := hi (s + t) hst
  rw [show -2 * (s + t) = -2 * s + -2 * t by ring, rzpow_add hu] at h3
  have h4 := hadd t ht
  generalize rzpow q (-2 * t) = b at *
  generalize rzpow q (-2 * s) = a at *
  linear_combination stepU q (s + t) * h4 - stepU q s * stepU q t * h3
    - stepU q (s + t) * (stepU q t * (1 - b)) * h1 - stepU q (s + t) * h2
    + stepU q (s + t) * stepU q t * h1 + stepU q s * stepU q (s + t) * h2

/-! ## Characters -/

/-- The character `χ^μ` of the seminormal representation on the module spanned by the standard
tableaux of shape `μ`. -/
noncomputable def character (n : ℕ) {μ : YoungDiagram} (hN : μ.cells.card = n + 1)
    (y : Hecke K q qi n) : K :=
  LinearMap.trace K (StandardYoungTableau μ → K) (seminormalRepEndOf q qi hqi hq n hN y)

theorem character_eq (n : ℕ) {μ : YoungDiagram} (hN : μ.cells.card = n + 1) (y : Hecke K q qi n) :
    character qi hqi hq n hN y = (seminormalRepOf q qi hqi hq n hN y).trace := by
  rw [character, LinearMap.trace_eq_matrix_trace K (Pi.basisFun K (StandardYoungTableau μ)),
    LinearMap.toMatrix_eq_toMatrix']
  exact congrArg _ (LinearMap.toMatrixAlgEquiv'.apply_symm_apply _)

theorem character_eq_sum (n : ℕ) {μ : YoungDiagram} (hN : μ.cells.card = n + 1)
    (y : Hecke K q qi n) :
    character qi hqi hq n hN y = ∑ T, seminormalRepOf q qi hqi hq n hN y T T :=
  character_eq qi hqi hq n hN y

/-! ## Sums over the box of the largest entry -/

variable {R : Type*} [CommRing R] [Algebra K R]

/-- `∑_λ ∑_T ρ_λ(y)_{TT} · f(λ, box of the largest entry of T)`. -/
noncomputable def boxSum (n : ℕ) (y : Hecke K q qi n) (f : YoungDiagram → ℕ × ℕ → R) : R :=
  ∑ L : {ρ : YoungDiagram // ρ.cells.card = n + 1}, ∑ T : StandardYoungTableau L.1,
    algebraMap K R (seminormalRepOf q qi hqi hq n L.2 y T T) * f L.1 (cellOf T (n + 1))

/-- The factor of the next generator: `σ` if `b`, else `1`. -/
noncomputable def nextGen (n : ℕ) (b : Bool) : Hecke K q qi (n + 1) :=
  if b then Hecke.σ K q qi (n + 1) (Fin.last n) else 1

/-- The sum over one more box. -/
noncomputable def boxStep (q : K) (b : Bool) (f : YoungDiagram → ℕ × ℕ → R)
    (ν : YoungDiagram) (r : ℕ × ℕ) : R :=
  ∑ s : {s : ℕ × ℕ // IsAddableCell ν s},
    (if b then algebraMap K R (seminormalParam q (axialDistance r s.1)) else 1) *
      f (addCellOrSelf ν s.1) s.1

/-- The diagonal entries after a further generator. -/
theorem diag_succ (n : ℕ) (b : Bool) (y : Hecke K q qi n) {μ : YoungDiagram}
    (hN : μ.cells.card = n + 2) (T : StandardYoungTableau μ) :
    seminormalRepOf q qi hqi hq (n + 1) hN (heckeIncl K q qi n y * nextGen qi n b) T T =
      seminormalRepOf q qi hqi hq (n + 1) hN (heckeIncl K q qi n y) T T *
        if b then seminormalParam q (axialDist T (n + 1)) else 1 := by
  cases b with
  | false => simp [nextGen]
  | true =>
    have hX := seminormalRepOf_heckeIncl_mem_blockSubalgebra qi hqi hq n hN y
    have hg : seminormalRepOf q qi hqi hq (n + 1) hN (Hecke.σ K q qi (n + 1) (Fin.last n)) =
        genMat q (n + 1) (by omega) (by omega) := by
      rw [seminormalRepOf_σ]; rfl
    simp only [nextGen, if_true]
    rw [map_mul, hg]
    refine Eq.trans (b := ∑ S, _ * _) rfl ?_
    refine (sum_eq_single T (fun S _ hST => ?_) (fun h => absurd (mem_univ T) h)).trans ?_
    · by_cases hc : cellOf S (n + 2) = cellOf T (n + 2)
      · rw [genMat_eq_zero_of_cellOf_succ_eq q (by omega) (by omega) hST hc, mul_zero]
      · rw [hX T S (Ne.symm hc), zero_mul]
    · rw [genMat_diag]

/-- The same with the generator on the left. -/
theorem diag_succ_left (n : ℕ) (b : Bool) (y : Hecke K q qi n) {μ : YoungDiagram}
    (hN : μ.cells.card = n + 2) (T : StandardYoungTableau μ) :
    seminormalRepOf q qi hqi hq (n + 1) hN (nextGen qi n b * heckeIncl K q qi n y) T T =
      seminormalRepOf q qi hqi hq (n + 1) hN (heckeIncl K q qi n y) T T *
        if b then seminormalParam q (axialDist T (n + 1)) else 1 := by
  cases b with
  | false => simp [nextGen]
  | true =>
    have hX := seminormalRepOf_heckeIncl_mem_blockSubalgebra qi hqi hq n hN y
    have hg : seminormalRepOf q qi hqi hq (n + 1) hN (Hecke.σ K q qi (n + 1) (Fin.last n)) =
        genMat q (n + 1) (by omega) (by omega) := by
      rw [seminormalRepOf_σ]; rfl
    simp only [nextGen, if_true]
    rw [map_mul, hg]
    refine Eq.trans (b := ∑ S, _ * _) rfl ?_
    refine (sum_eq_single T (fun S _ hST => ?_) (fun h => absurd (mem_univ T) h)).trans ?_
    · by_cases hc : cellOf S (n + 2) = cellOf T (n + 2)
      · rw [genMat_eq_zero_of_cellOf_succ_eq q (by omega) (by omega) hST.symm hc.symm, zero_mul]
      · rw [hX S T hc, mul_zero]
    · rw [genMat_diag, mul_comm]

/-- **One more generator is one more box.** -/
theorem boxSum_succ (n : ℕ) (b : Bool) (y : Hecke K q qi n) (z : Hecke K q qi (n + 1))
    (hz : z = heckeIncl K q qi n y * nextGen qi n b ∨ z = nextGen qi n b * heckeIncl K q qi n y)
    (f : YoungDiagram → ℕ × ℕ → R) :
    boxSum qi hqi hq (n + 1) z f =
      boxSum qi hqi hq n y (boxStep q b f) := by
  let F : {ν : YoungDiagram // ν.cells.card = n + 1} → ℕ × ℕ → R := fun ν s =>
    ∑ S : StandardYoungTableau ν.1,
      algebraMap K R (seminormalRepOf q qi hqi hq n ν.2 y S S) *
        ((if b then algebraMap K R (seminormalParam q (axialDistance (cellOf S (n + 1)) s)) else 1) *
          f (addCellOrSelf ν.1 s) s)
  have hd : ∀ (L : {ρ : YoungDiagram // ρ.cells.card = n + 2}) (T : StandardYoungTableau L.1),
      seminormalRepOf q qi hqi hq (n + 1) L.2 z T T =
        seminormalRepOf q qi hqi hq (n + 1) L.2 (heckeIncl K q qi n y) T T *
          if b then seminormalParam q (axialDist T (n + 1)) else 1 := fun L T => by
    rcases hz with rfl | rfl
    · exact diag_succ qi hqi hq n b y L.2 T
    · exact diag_succ_left qi hqi hq n b y L.2 T
  have h1 : boxSum qi hqi hq (n + 1) z f =
      ∑ L : {ρ : YoungDiagram // ρ.cells.card = n + 1 + 1},
        ∑ c : {c : ℕ × ℕ // IsCornerCell L.1 c},
          F ⟨eraseCorner L.1 c.1 c.2, by
            have := card_eraseCorner L.1 c.1 c.2
            have := L.2
            omega⟩ c.1 := by
    refine sum_congr rfl fun L _ => ?_
    have hμ : 0 < L.1.cells.card := by have := L.2; omega
    rw [← Equiv.sum_comp (branchEquiv (μ := L.1) hμ), Fintype.sum_sigma]
    refine sum_congr rfl fun c _ => sum_congr rfl fun S _ => ?_
    have hcomp := congrArg (fun M => M S S) (compress_seminormalRepOf_heckeIncl qi hqi hq n L.2 c.1 c.2
      (card_eraseCorner_of_card c.1 c.2 L.2) y)
    simp only at hcomp
    have htop : cellOf (insertMax c.1 c.2 S) (n + 1 + 1) = c.1 := by
      have := cellOf_insertMax_top c.1 c.2 S
      rwa [L.2] at this
    have hadd : addCellOrSelf (eraseCorner L.1 c.1 c.2) c.1 = L.1 := by
      rw [addCellOrSelf_of (isAddableCell_eraseCorner c.1 c.2), addCell_eraseCorner]
    rw [show (branchEquiv (μ := L.1) hμ ⟨c, S⟩) = insertMax c.1 c.2 S from rfl, hd L,
      axialDist_insertMax_top L.2 c.1 c.2 S, htop, hadd, ← hcomp, map_mul, mul_assoc]
    congr 2
    split_ifs <;> simp
  rw [h1, sum_corner_eq_sum_addable (n + 1) F]
  refine sum_congr rfl fun ν _ => ?_
  simp only [F, boxStep, mul_sum]
  exact sum_comm

/-- The sum over `λ ⊢ 1` is the sum over the boxes addable to the empty diagram. -/
theorem boxSum_one (f : YoungDiagram → ℕ × ℕ → R) (r : ℕ × ℕ) :
    boxSum qi hqi hq 0 1 f = boxStep q false f ⊥ r := by
  let F : {ν : YoungDiagram // ν.cells.card = 0} → ℕ × ℕ → R := fun ν s =>
    ∑ _S : StandardYoungTableau ν.1, f (addCellOrSelf ν.1 s) s
  have h1 : boxSum qi hqi hq 0 1 f =
      ∑ L : {ρ : YoungDiagram // ρ.cells.card = 0 + 1},
        ∑ c : {c : ℕ × ℕ // IsCornerCell L.1 c},
          F ⟨eraseCorner L.1 c.1 c.2, by
            have := card_eraseCorner L.1 c.1 c.2
            have := L.2
            omega⟩ c.1 := by
    refine sum_congr rfl fun L _ => ?_
    have hμ : 0 < L.1.cells.card := by have := L.2; omega
    rw [← Equiv.sum_comp (branchEquiv (μ := L.1) hμ), Fintype.sum_sigma]
    refine sum_congr rfl fun c _ => sum_congr rfl fun S _ => ?_
    have htop : cellOf (insertMax c.1 c.2 S) (0 + 1) = c.1 := by
      have := cellOf_insertMax_top c.1 c.2 S
      rwa [L.2] at this
    have hadd : addCellOrSelf (eraseCorner L.1 c.1 c.2) c.1 = L.1 := by
      rw [addCellOrSelf_of (isAddableCell_eraseCorner c.1 c.2), addCell_eraseCorner]
    rw [show (branchEquiv (μ := L.1) hμ ⟨c, S⟩) = insertMax c.1 c.2 S from rfl, htop, hadd, map_one]
    simp
  have hb : (⊥ : YoungDiagram).cells.card = 0 := by rw [YoungDiagram.cells_bot]; rfl
  have hcard : Fintype.card (StandardYoungTableau (⊥ : YoungDiagram)) = 1 :=
    numStandardYoungTableaux_bot
  rw [h1, sum_corner_eq_sum_addable 0 F,
    Fintype.sum_eq_single (⟨⊥, hb⟩ : {ν : YoungDiagram // ν.cells.card = 0})
      (fun ν hν => absurd (Subtype.ext (YoungDiagram.ext (by
        rw [YoungDiagram.cells_bot]; exact card_eq_zero.1 ν.2))) hν)]
  refine sum_congr rfl fun s _ => ?_
  simp only [F, sum_const, card_univ, hcard, one_smul, Bool.false_eq_true, if_false, one_mul]

/-- Only corners matter. -/
theorem boxSum_congr (n : ℕ) (y : Hecke K q qi n) {f g : YoungDiagram → ℕ × ℕ → R}
    (h : ∀ ν r, IsCornerCell ν r → f ν r = g ν r) :
    boxSum qi hqi hq n y f = boxSum qi hqi hq n y g := by
  refine sum_congr rfl fun L _ => sum_congr rfl fun T _ => ?_
  have hc := isCornerCell_cellOf_card T (by have := L.2; omega)
  rw [L.2] at hc
  rw [h _ _ hc]

theorem boxSum_smul (n : ℕ) (y : Hecke K q qi n) (c : R) (f : YoungDiagram → ℕ × ℕ → R) :
    boxSum qi hqi hq n y (fun ν r => c * f ν r) = c * boxSum qi hqi hq n y f := by
  simp only [boxSum, mul_sum]
  exact sum_congr rfl fun L _ => sum_congr rfl fun T _ => by ring

/-! ## Ram's polynomials -/

/-- `q̃_r(x) = ∑_{|κ| = r} q^{r − ℓ(κ)} (q − q⁻¹)^{ℓ(κ) − 1} x^κ`. -/
def ramPoly {N : ℕ} (q qi : R) (r : ℕ) (x : Fin N → R) : R :=
  ∑ κ ∈ piAntidiag univ r,
    q ^ (r - (supp κ).card) * (q - qi) ^ ((supp κ).card - 1) * ∏ j, x j ^ κ j

theorem hookSum_eq_ramPoly {N : ℕ} (u : ℤ → R) (a b : R) (hu : (a - b) * u 1 = a) (k : ℕ)
    (x : Fin N → R) : (a - b) ^ k * hookSum u x (k + 1) = ramPoly a b (k + 1) x := by
  rw [hookSum, ramPoly, mul_sum]
  refine sum_congr rfl fun κ hκ => ?_
  have hs : ∑ j ∈ supp κ, (κ j - 1) + (supp κ).card = k + 1 := by
    rw [← (mem_piAntidiag.1 hκ).1, card_eq_sum_ones, ← sum_add_distrib,
      ← sum_subset (subset_univ (supp κ)) (fun j _ hj => by simpa [supp] using hj)]
    refine sum_congr rfl fun j hj => ?_
    have : κ j ≠ 0 := by simpa [supp] using hj
    omega
  have hpos : 0 < (supp κ).card := by
    by_contra h0
    have h1 : supp κ = ∅ := card_eq_zero.1 (by omega)
    rw [h1] at hs
    simp at hs
  rw [rowPart, prod_pow_eq_pow_sum]
  have e1 : ∑ j ∈ supp κ, (κ j - 1) = k + 1 - (supp κ).card := by omega
  have e2 : k = (k + 1 - (supp κ).card) + ((supp κ).card - 1) := by omega
  rw [e1]
  conv_lhs => rw [e2, pow_add]
  rw [show k + 1 - (supp κ).card + ((supp κ).card - 1) + 1 - (supp κ).card
    = k + 1 - (supp κ).card by omega]
  calc _ = ((a - b) * u 1) ^ (k + 1 - (supp κ).card) * (a - b) ^ ((supp κ).card - 1) *
        ∏ j, x j ^ κ j := by rw [mul_pow]; ring
    _ = _ := by rw [hu]

/-- In Ram's normalisation `(g − Q)(g + 1) = 0`, that is `g = q σ` and `Q = q²`, the block of `r + 1`
strands is `q^r` times ours, and `q̃` is `∑ Q^{r + 1 − ℓ(κ)} (Q − 1)^{ℓ(κ) − 1} x^κ`. -/
theorem pow_mul_ramPoly {N : ℕ} {a b : R} (hab : a * b = 1) (r : ℕ) (x : Fin N → R) :
    a ^ r * ramPoly a b (r + 1) x = ∑ κ ∈ piAntidiag univ (r + 1),
      (a ^ 2) ^ (r + 1 - (supp κ).card) * (a ^ 2 - 1) ^ ((supp κ).card - 1) * ∏ j, x j ^ κ j := by
  rw [ramPoly, mul_sum]
  refine sum_congr rfl fun κ hκ => ?_
  have hle : (supp κ).card ≤ r + 1 := by
    rw [← (mem_piAntidiag.1 hκ).1, card_eq_sum_ones]
    refine (sum_le_sum fun j hj => ?_).trans (sum_le_sum_of_subset (subset_univ (supp κ)))
    exact Nat.one_le_iff_ne_zero.2 (by simpa [supp] using hj)
  have hpos : 0 < (supp κ).card := by
    refine card_pos.2 (not_not.1 fun h0 => ?_)
    have h1 : ∀ j, κ j = 0 := fun j => by
      by_contra h2
      exact h0 ⟨j, by simp [supp, h2]⟩
    have := (mem_piAntidiag.1 hκ).1
    simp [h1] at this
  have h2 : a ^ 2 - 1 = a * (a - b) := by linear_combination hab
  have h3 : a ^ r = a ^ (r + 1 - (supp κ).card) * a ^ ((supp κ).card - 1) := by
    rw [← pow_add]; congr 1; omega
  rw [h2, h3, mul_pow]
  ring

/-! ## Words of distinct generators -/

/-- A product of the generators `σ_i`, `i < n`, with `b i`: each `σ_i` is multiplied from the right
or, where `left i`, from the left. So `left = false` is the increasing order `σ_0 σ_1 ⋯` and
`left = true` the decreasing order `⋯ σ_1 σ_0`. -/
noncomputable def word (q qi : K) (left b : ℕ → Bool) : (n : ℕ) → Hecke K q qi n
  | 0 => 1
  | n + 1 => if left n then nextGen qi n (b n) * heckeIncl K q qi n (word q qi left b n)
      else heckeIncl K q qi n (word q qi left b n) * nextGen qi n (b n)

/-- The product of `q̃` over the maximal runs of `b` on `0, …, n − 1`; the last run gets `k` more
generators. A run of `m` generators contributes `q̃_{m+1}`. -/
def runProd {N : ℕ} (q qi : R) (x : Fin N → R) (b : ℕ → Bool) : ℕ → ℕ → R
  | 0, k => ramPoly q qi (k + 1) x
  | n + 1, k => if b n then runProd q qi x b n (k + 1)
      else runProd q qi x b n 0 * ramPoly q qi (k + 1) x

variable {N : ℕ} (x : Fin N → R)

/-- The walks of `k` more boxes, in the normalisation of the generators. -/
noncomputable def walkF (q qi : K) (k : ℕ) (ν : YoungDiagram) (r : ℕ × ℕ) : R :=
  algebraMap K R (q - qi) ^ k * walkAt (fun t => algebraMap K R (stepU q t)) x k ν r

include hqi hq in
theorem boxStep_true (k : ℕ) (ν : YoungDiagram) (r : ℕ × ℕ) (hr : IsCornerCell ν r) :
    boxStep q true (walkF x q qi k) ν r = walkF x q qi (k + 1) ν r := by
  have hw := (stepWeight qi hqi hq)
  have hw' : StepWeight (fun t => algebraMap K R (stepU q t)) :=
    ⟨fun t ht => by simp only [← map_add, hw.add_neg t ht, map_one],
      fun s t hs ht hst => by simp only [← map_mul, ← map_add, hw.three s t hs ht hst]⟩
  rw [walkF, ← walkAt_step x hw' k ν r hr, mul_sum]
  refine sum_congr rfl fun s _ => ?_
  have e : QOU.BraidKnot.TableauContent.axialDistance r s.1 = axialDistance r s.1 := rfl
  rw [if_pos rfl, seminormalParam_eq, inverse_eq_of_mul_eq_one hqi, walkF, map_mul, e]
  ring

include hqi hq in
theorem boxStep_false (k : ℕ) (ν : YoungDiagram) (r : ℕ × ℕ) :
    boxStep q false (walkF x q qi k) ν r =
      ramPoly (algebraMap K R q) (algebraMap K R qi) (k + 1) x * walkF x q qi 0 ν r := by
  have hw := (stepWeight qi hqi hq)
  have hw' : StepWeight (fun t => algebraMap K R (stepU q t)) :=
    ⟨fun t ht => by simp only [← map_add, hw.add_neg t ht, map_one],
      fun s t hs ht hst => by simp only [← map_mul, ← map_add, hw.three s t hs ht hst]⟩
  have h1 : (algebraMap K R q - algebraMap K R qi) * algebraMap K R (stepU q 1) =
      algebraMap K R q := by
    rw [← map_sub, ← map_mul, ← inverse_eq_of_mul_eq_one hqi, ← seminormalParam_eq,
      seminormalParam_one_of_isUnit q (isUnit_of_mul_eq_one q qi hqi) (hq _ (by norm_num))]
  rw [← hookSum_eq_ramPoly (fun t => algebraMap K R (stepU q t)) _ _ h1, walkF, pow_zero, one_mul,
    walkAt_zero, mul_assoc, mul_comm (hookSum _ _ _), ← walkAt_start x hw' k ν, mul_sum]
  refine sum_congr rfl fun s _ => ?_
  rw [if_neg (by simp), one_mul, walkF, map_sub]

/-- **Characters against alternants**, with `k` more generators in the last run. -/
theorem boxSum_word (left b : ℕ → Bool) (n k : ℕ) :
    boxSum qi hqi hq n (word q qi left b n) (walkF x q qi k) =
      alt x (stair N) * runProd (algebraMap K R q) (algebraMap K R qi) x b n k := by
  induction n generalizing k with
  | zero =>
    have h0 : ∀ i, (⊥ : YoungDiagram).rowLen i = 0 := fun i => by
      by_contra h
      have : (i, 0) ∈ (⊥ : YoungDiagram) := YoungDiagram.mem_iff_lt_rowLen.2 (by omega)
      exact YoungDiagram.notMem_bot _ this
    have h1 : expo N ⊥ = stair N := by
      funext j; rw [expo_apply, h0, zero_add]; rfl
    rw [word, boxSum_one qi hqi hq _ (0, 0), boxStep_false qi hqi hq, runProd, walkF, pow_zero,
      one_mul, walkAt_zero, altOf, if_pos (h0 N), h1, mul_comm]
  | succ n ih =>
    rw [boxSum_succ qi hqi hq n (b n) (word q qi left b n) _ (by
      rw [word]; split_ifs <;> simp), runProd]
    cases hb : b n with
    | false =>
      rw [if_neg (by simp), boxSum_congr qi hqi hq n _ (fun ν r _ => boxStep_false qi hqi hq x k ν r),
        boxSum_smul, ih]
      ring
    | true =>
      rw [if_pos rfl, boxSum_congr qi hqi hq n _ (fun ν r hr => boxStep_true qi hqi hq x k ν r hr), ih]

/-! ## Schur polynomials and specialisation -/

/-- The sum over tableaux with entries below `N` is `0` for more than `N` rows. -/
theorem bsum_eq_ite (μ : YoungDiagram) :
    bsum μ N x = if μ.rowLen N = 0 then schur N (seq N μ) x else 0 := by
  split_ifs with h
  · refine bsum_eq_schur N μ ?_ x
    by_contra hc
    have := YoungDiagram.mem_iff_lt_rowLen.1 (YoungDiagram.mem_iff_lt_colLen.2 (not_le.1 hc))
    omega
  · have hmem : (N, 0) ∈ μ.cells := (YoungDiagram.mem_cells _).2
      (YoungDiagram.mem_iff_lt_rowLen.2 (by omega))
    refine sum_eq_zero fun T hT => ?_
    exfalso
    have hT := (mem_filter.1 hT).2
    cases N with
    | zero => exact (T ⟨_, hmem⟩).elim0
    | succ M => have := val_add_row_le T hT (M + 1) 0 hmem; omega

variable {S : Type*} [CommRing S]

theorem map_bsum (φ : R →+* S) (μ : YoungDiagram) :
    φ (bsum μ N x) = bsum μ N (fun i => φ (x i)) := by
  simp only [bsum, map_sum, map_prod]

theorem map_ramPoly (φ : R →+* S) (a b : R) (r : ℕ) :
    φ (ramPoly a b r x) = ramPoly (φ a) (φ b) r (fun i => φ (x i)) := by
  simp only [ramPoly, map_sum, map_prod, map_mul, map_pow, map_sub]

theorem map_runProd (φ : R →+* S) (a b : R) (β : ℕ → Bool) (n k : ℕ) :
    φ (runProd a b x β n k) = runProd (φ a) (φ b) (fun i => φ (x i)) β n k := by
  induction n generalizing k with
  | zero => exact map_ramPoly x φ a b _
  | succ n ih =>
    simp only [runProd]
    split_ifs
    · exact ih _
    · rw [map_mul, ih, map_ramPoly]

/-- A difference of two variables is a regular element. -/
theorem isRegular_X_sub_X {i j : Fin N} (h : i ≠ j) :
    IsRegular (MvPolynomial.X i - MvPolynomial.X j : MvPolynomial (Fin N) K) := by
  let e : K → MvPolynomial (Fin N) K →ₐ[K] MvPolynomial (Fin N) K := fun c =>
    MvPolynomial.aeval (Function.update MvPolynomial.X i
      (MvPolynomial.X i + MvPolynomial.C c * MvPolynomial.X j))
  have hj : ∀ c, e c (MvPolynomial.X j) = MvPolynomial.X j := fun c => by
    simp [e, Function.update_of_ne h.symm]
  have hi : ∀ c, e c (MvPolynomial.X i) = MvPolynomial.X i + MvPolynomial.C c * MvPolynomial.X j :=
    fun c => by simp [e]
  have hinv : ∀ p, e (-1) (e 1 p) = p := by
    intro p
    have : (e (-1)).comp (e 1) = AlgHom.id K _ := by
      refine MvPolynomial.algHom_ext fun k => ?_
      rcases eq_or_ne k i with rfl | hk
      · simp [hi, hj]
      · simp [e, Function.update_of_ne hk]
    exact congrArg (fun φ => φ p) this
  have hl : IsLeftRegular (MvPolynomial.X i - MvPolynomial.X j : MvPolynomial (Fin N) K) := by
    intro a b hab
    have h1 := congrArg (e 1) hab
    simp only [map_mul, map_sub, hi, hj, map_one, one_mul, add_sub_cancel_right] at h1
    rw [← hinv a, ← hinv b, MvPolynomial.isRegular_X.left h1]
  exact ⟨hl, hl.right_of_commute (Commute.all _)⟩

/-- The Vandermonde alternant is regular if the differences of its variables are. -/
theorem isRegular_alt_stair_of {S : Type*} [CommRing S] : ∀ {N : ℕ} (x : Fin N → S),
    (∀ i j, i ≠ j → IsRegular (x i - x j)) → IsRegular (alt x (stair N))
  | 0, x, _ => by rw [alt_zero]; exact isRegular_one
  | N + 1, x, h => by
    rw [alt_stair_succ]
    exact (IsRegular.prod fun i _ => h _ _ (Fin.succ_ne_zero i)).mul
      (isRegular_alt_stair_of (Fin.tail x) fun i j hij => h _ _ fun e => hij (Fin.succ_injective _ e))

theorem isRegular_alt_stair :
    IsRegular (alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) (stair N)) :=
  isRegular_alt_stair_of _ fun _ _ => isRegular_X_sub_X

/-! ## The theorem -/

/-- **The Frobenius formula** in the polynomial ring, for the product of the `σ_i` with `b i`. -/
theorem frobenius_formula_X (N : ℕ) (left b : ℕ → Bool) (n : ℕ) :
    ∑ L : {ρ : YoungDiagram // ρ.cells.card = n + 1},
      MvPolynomial.C (character qi hqi hq n L.2 (word q qi left b n)) *
        bsum L.1 N (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) =
      runProd (MvPolynomial.C q) (MvPolynomial.C qi) MvPolynomial.X b n 0 := by
  refine isRegular_alt_stair.left ?_
  simp only
  rw [← MvPolynomial.algebraMap_eq, ← boxSum_word qi hqi hq, boxSum, mul_sum]
  refine sum_congr rfl fun L _ => ?_
  rw [character_eq_sum, map_sum, sum_mul, mul_sum]
  refine sum_congr rfl fun T _ => ?_
  rw [walkF, pow_zero, one_mul, walkAt_zero, altOf_eq, ← bsum_eq_ite]
  ring

/-- **The Frobenius formula**, for the product of the generators `σ_i` with `b i`. -/
theorem frobenius_formula (left b : ℕ → Bool) (n : ℕ) (x : Fin N → K) :
    ∑ L : {ρ : YoungDiagram // ρ.cells.card = n + 1},
        character qi hqi hq n L.2 (word q qi left b n) * bsum L.1 N x =
      runProd q qi x b n 0 := by
  have h2 := congrArg (MvPolynomial.eval x) (frobenius_formula_X qi hqi hq N left b n)
  simpa only [map_sum, map_mul, MvPolynomial.eval_C, map_bsum, map_runProd, MvPolynomial.eval_X]
    using h2

/-- The number of strands of blocks with `m_1, …, m_ℓ` generators. -/
def size (l : List ℕ) : ℕ := (l.map (· + 1)).sum

/-- The generators inside the blocks. The blocks of `l` are read from the right: the head of the
list is the last block. `σ_i`, `i = 0, 1, …`, is left out when `i + 1` strands end a block. -/
def bits : List ℕ → ℕ → Bool
  | [], _ => true
  | _ :: l, i => if i + 1 < size l then bits l i else decide (i + 1 ≠ size l)

theorem runProd_congr (a c : R) {b b' : ℕ → Bool} (n k : ℕ) (h : ∀ i < n, b i = b' i) :
    runProd a c x b n k = runProd a c x b' n k := by
  induction n generalizing k with
  | zero => rfl
  | succ n ih =>
    have := fun k => ih k fun i hi => h i (by omega)
    simp only [runProd, h n (by omega), this]

theorem runProd_bits (a c : R) (l : List ℕ) : ∀ m j k,
    runProd a c x (bits (m :: l)) (size l + j) k =
      ramPoly a c (j + k + 1) x * (l.map fun m => ramPoly a c (m + 1) x).prod := by
  induction l with
  | nil =>
    intro m j
    have h0 : size [] = 0 := rfl
    induction j with
    | zero => intro k; simp [h0, runProd]
    | succ j ihj =>
      intro k
      rw [← add_assoc, runProd, if_pos (by simp [bits, h0]), ihj]
      congr 2; omega
  | cons m' l ih =>
    intro m j
    have hs : size (m' :: l) = size l + m' + 1 := by simp [size]; omega
    induction j with
    | zero =>
      intro k
      rw [add_zero, hs, runProd, if_neg (by simp [bits, hs]),
        runProd_congr x a c (b' := bits (m' :: l)) _ _ (fun i hi => by
          rw [bits, if_pos (by omega)]), ih, List.map_cons, List.prod_cons, zero_add, add_zero]
      ring
    | succ j ihj =>
      intro k
      rw [← add_assoc, runProd, if_pos (by rw [bits, if_neg (by omega)]; simp; omega), ihj]
      congr 2; omega

theorem runProd_blocks (a c : R) (l : List ℕ) (n : ℕ) (hl : size l = n + 1) :
    runProd a c x (bits l) n 0 = (l.map fun m => ramPoly a c (m + 1) x).prod := by
  cases l with
  | nil => simp [size] at hl
  | cons m l =>
    have hs : size (m :: l) = size l + m + 1 := by simp [size]; omega
    obtain rfl : n = size l + m := by omega
    rw [runProd_bits, List.map_cons, List.prod_cons, add_zero]

/-- **The Frobenius formula for the characters of the Hecke algebra** (Ram 1991, Thm. 4.14): on
blocks with `m_1, …, m_ℓ` consecutive generators, that is with `μ_i = m_i + 1` strands,
`∑_{λ ⊢ n+1} χ^λ(γ_μ) s_λ(x) = ∏_i q̃_{μ_i}(x)`. -/
theorem frobenius_formula_blocks (left : ℕ → Bool) (l : List ℕ) (n : ℕ) (hl : size l = n + 1) (x : Fin N → K) :
    ∑ L : {ρ : YoungDiagram // ρ.cells.card = n + 1},
        character qi hqi hq n L.2 (word q qi left (bits l) n) * bsum L.1 N x =
      (l.map fun m => ramPoly q qi (m + 1) x).prod := by
  rw [frobenius_formula, runProd_blocks x q qi l n hl]

end QOU.SchurWeyl.HeckeFrobenius
