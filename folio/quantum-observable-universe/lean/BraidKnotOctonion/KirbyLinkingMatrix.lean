import Mathlib.LinearAlgebra.Matrix.Transvection
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic

/-!
# Kirby moves on linking matrices: `|det|` and `H₁` are invariant

Bean `rtkb` (RT-3), parent `qou-o9ge`. Companion of `KirbyModularChainSurgery`.

A framed link `L ⊂ S³` with components indexed by `ι` is recorded, at the level of detail the
corpus uses, by its **linking matrix** `A : Matrix ι ι ℤ` (framings on the diagonal, linking numbers
off it; symmetric). Surgery on `L` gives a closed 3-manifold `M_L`, and `H₁(M_L; ℤ) ≅ coker A`
(Kirby 1978, §1; Gompf–Stipsicz 1999, Prop. 5.3.11; Lickorish 1997, ch. 12). The two Kirby moves act
on linking matrices as follows (Kirby 1978; Gompf–Stipsicz 1999, §5.1):

* **`K1` blow-up** — add a `ε = ±1`-framed unknot unlinked from `L`: `A ↦ A ⊕ (ε)` (`blowUp`);
* **`K2` handle slide** of component `i` over component `j` (`i ≠ j`, orientation sign `s = ±1`):
  `A ↦ P A Pᵀ` with `P = 1 + s·E_{ij}` the integer transvection (`handleSlide`).

Reversing the orientation of a component is congruence by a diagonal `±1` matrix. All three are
congruences by unimodular integer matrices, possibly after a block sum with `(±1)`.

## What this file proves (no `sorry`, no axiom; pure `ℤ`-algebra)

* `handleSlide_isSymm`, `blowUp_isSymm`: the moves keep the matrix symmetric.
* `det_handleSlide`, `det_blowUp`, `natAbs_det_handleSlide`, `natAbs_det_blowUp`: `det` is unchanged
  by a slide and multiplied by `ε = ±1` by a blow-up, so `|det A| = |H₁(M_L)|` (when finite) is a
  Kirby invariant.
* `H1`: the cokernel `ℤ^ι / A ℤ^ι`; `H1_congrEquiv` (any unimodular congruence), `H1_handleSlideEquiv`
  and `H1_blowUpEquiv`: explicit `ℤ`-linear isomorphisms `H₁` before ≅ `H₁` after each move. Its
  rank (`b₁`) and torsion (the linking-form group) are therefore Kirby invariants.
* `chainBlowUp_congr`: the interior blow-up of a framed-unknot chain used in
  `KirbyModularChainSurgery` (framings `a, b ↦ a+1, 1, b+1`) is a `K1` followed by unimodular
  congruence — explicitly `Q (A ⊕ (1)) Qᵀ` with `det Q = 1`.
* `slamDunk_congr`: the chain `a, 0, b` is unimodularly congruent to `(a+b) ⊕ Hopf(0, b)`, and
  `Hopf(0, b)` has `det = −1` (`det_hopfZero`), so it presents `S³` homologically.

Kirby's theorem, that `K1`, `K2` generate the equivalence of framed links presenting homeomorphic
3-manifolds (Kirby 1978; Fenn–Rourke 1979), is cited and not used.

-- Ref: [kirby1978] R. Kirby, Invent. Math. 45 (1978) 35–56, https://doi.org/10.1007/BF01406222
-- Ref: [fennrourke1979] R. Fenn, C. Rourke, Topology 18 (1979) 1–15, https://doi.org/10.1016/0040-9383(79)90010-7
-- Ref: [gompfstipsicz1999] R. Gompf, A. Stipsicz, 4-manifolds and Kirby calculus, AMS GSM 20, 1999, ch. 5
-- Ref: [lickorish1997] W. B. R. Lickorish, An introduction to knot theory, Springer GTM 175, 1997, ch. 12
-/

namespace QOU.BraidKnot.Kirby.LinkingMatrix

open Matrix

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **`K1` blow-up**: add an unlinked `ε`-framed unknot, `A ↦ A ⊕ (ε)`. -/
def blowUp (A : Matrix ι ι ℤ) (ε : ℤ) : Matrix (ι ⊕ Unit) (ι ⊕ Unit) ℤ :=
  fromBlocks A 0 0 (of fun _ _ => ε)

/-- **`K2` handle slide** of component `i` over component `j` with sign `s`: `A ↦ P A Pᵀ`,
`P = 1 + s·E_{ij}`. The new framing of `i` is `A_{ii} + 2s A_{ij} + s² A_{jj}`. -/
def handleSlide (A : Matrix ι ι ℤ) (i j : ι) (s : ℤ) : Matrix ι ι ℤ :=
  transvection i j s * A * (transvection i j s)ᵀ

theorem handleSlide_isSymm {A : Matrix ι ι ℤ} (hA : Aᵀ = A) (i j : ι) (s : ℤ) :
    (handleSlide A i j s)ᵀ = handleSlide A i j s := by
  unfold handleSlide
  rw [transpose_mul, transpose_mul, transpose_transpose, hA, Matrix.mul_assoc]

omit [Fintype ι] [DecidableEq ι] in
theorem blowUp_isSymm {A : Matrix ι ι ℤ} (hA : Aᵀ = A) (ε : ℤ) : (blowUp A ε)ᵀ = blowUp A ε := by
  unfold blowUp
  rw [fromBlocks_transpose, hA, transpose_zero]
  rfl

/-- Congruence by a matrix of determinant `±1` keeps the determinant. -/
theorem det_congr {P A : Matrix ι ι ℤ} (hP : P.det = 1 ∨ P.det = -1) :
    (P * A * Pᵀ).det = A.det := by
  rw [det_mul, det_mul, det_transpose]
  rcases hP with h | h <;> rw [h] <;> ring

theorem det_handleSlide (A : Matrix ι ι ℤ) {i j : ι} (hij : i ≠ j) (s : ℤ) :
    (handleSlide A i j s).det = A.det :=
  det_congr (Or.inl (det_transvection_of_ne i j hij s))

theorem det_blowUp (A : Matrix ι ι ℤ) (ε : ℤ) : (blowUp A ε).det = A.det * ε := by
  unfold blowUp; rw [det_fromBlocks_zero₂₁, Matrix.det_unique (of fun _ _ => ε)]; rfl

theorem natAbs_det_handleSlide (A : Matrix ι ι ℤ) {i j : ι} (hij : i ≠ j) (s : ℤ) :
    (handleSlide A i j s).det.natAbs = A.det.natAbs := by
  rw [det_handleSlide A hij]

/-- **`|det|` is a Kirby invariant** (blow-up half). -/
theorem natAbs_det_blowUp (A : Matrix ι ι ℤ) {ε : ℤ} (hε : ε = 1 ∨ ε = -1) :
    (blowUp A ε).det.natAbs = A.det.natAbs := by
  rw [det_blowUp]; rcases hε with h | h <;> simp [h]

/-! ## `H₁` of the surgered manifold: the cokernel of the linking matrix -/

/-- `H₁(M_L; ℤ) ≅ coker A = ℤ^ι / A ℤ^ι`. -/
abbrev H1 (A : Matrix ι ι ℤ) : Type _ := (ι → ℤ) ⧸ LinearMap.range A.mulVecLin

/-- **`H₁` is invariant under unimodular congruence**: `coker(P A Pᵀ) ≅ coker A` for invertible
`P`, via `v ↦ P⁻¹ v`. -/
noncomputable def H1_congrEquiv (P A : Matrix ι ι ℤ) [Invertible P] :
    H1 (P * A * Pᵀ) ≃ₗ[ℤ] H1 A :=
  (Submodule.Quotient.equiv (LinearMap.range A.mulVecLin)
    (LinearMap.range (P * A * Pᵀ).mulVecLin)
    (LinearEquiv.ofLinear P.mulVecLin (⅟P).mulVecLin
      (by rw [← mulVecLin_mul, mul_invOf_self, mulVecLin_one])
      (by rw [← mulVecLin_mul, invOf_mul_self, mulVecLin_one]))
    (by
      have hPt : LinearMap.range (Pᵀ).mulVecLin = ⊤ := by
        refine LinearMap.range_eq_top.mpr fun v => ⟨(⅟P)ᵀ *ᵥ v, ?_⟩
        rw [mulVecLin_apply, mulVec_mulVec, ← transpose_mul, invOf_mul_self, transpose_one,
          one_mulVec]
      show Submodule.map P.mulVecLin (LinearMap.range A.mulVecLin) = _
      rw [mulVecLin_mul, mulVecLin_mul, LinearMap.range_comp_of_range_eq_top _ hPt,
        LinearMap.range_comp])).symm

/-- **`H₁` is invariant under a handle slide** (`K2`). -/
noncomputable def H1_handleSlideEquiv (A : Matrix ι ι ℤ) {i j : ι} (hij : i ≠ j) (s : ℤ) :
    H1 (handleSlide A i j s) ≃ₗ[ℤ] H1 A :=
  haveI : Invertible (transvection i j s).det := by
    rw [det_transvection_of_ne i j hij s]; exact invertibleOne
  haveI : Invertible (transvection i j s) := invertibleOfDetInvertible _
  H1_congrEquiv _ A

/-- The restriction `ℤ^{ι ⊕ 1} → ℤ^ι → coker A`. -/
noncomputable def blowUpRestrict (A : Matrix ι ι ℤ) :
    ((ι ⊕ Unit) → ℤ) →ₗ[ℤ] H1 A :=
  (LinearMap.range A.mulVecLin).mkQ ∘ₗ LinearMap.funLeft ℤ ℤ Sum.inl

omit [DecidableEq ι] in
theorem blowUpRestrict_surjective (A : Matrix ι ι ℤ) :
    Function.Surjective (blowUpRestrict A) := by
  intro x
  obtain ⟨v, rfl⟩ := Submodule.mkQ_surjective _ x
  exact ⟨Sum.elim v 0, rfl⟩

omit [DecidableEq ι] in
theorem ker_blowUpRestrict (A : Matrix ι ι ℤ) {ε : ℤ} (hε : ε = 1 ∨ ε = -1) :
    LinearMap.ker (blowUpRestrict A) = LinearMap.range (blowUp A ε).mulVecLin := by
  have hεε : ε * ε = 1 := by rcases hε with h | h <;> simp [h]
  ext v
  simp only [blowUpRestrict, LinearMap.mem_ker, LinearMap.coe_comp, Function.comp_apply,
    Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, LinearMap.mem_range,
    mulVecLin_apply]
  constructor
  · rintro ⟨x, hx⟩
    refine ⟨Sum.elim x (fun _ => ε * v (Sum.inr ())), ?_⟩
    funext t
    rcases t with t | t
    · have := congrFun hx t
      simp only [blowUp, fromBlocks_mulVec, Sum.elim_inl, zero_mulVec, add_zero] at this ⊢
      simpa [Function.comp_def] using this
    · cases t
      simp [blowUp, mulVec, dotProduct, ← mul_assoc, hεε]
  · rintro ⟨w, rfl⟩
    refine ⟨w ∘ Sum.inl, ?_⟩
    funext t
    simp [blowUp, fromBlocks_mulVec, Function.comp_def]

/-- **`H₁` is invariant under a blow-up** (`K1`, `ε = ±1`). -/
noncomputable def H1_blowUpEquiv (A : Matrix ι ι ℤ) {ε : ℤ} (hε : ε = 1 ∨ ε = -1) :
    H1 (blowUp A ε) ≃ₗ[ℤ] H1 A :=
  (Submodule.quotEquivOfEq _ _ (ker_blowUpRestrict A hε).symm).trans
    (LinearMap.quotKerEquivOfSurjective _ (blowUpRestrict_surjective A))

/-! ## The chain moves of `KirbyModularChainSurgery` as linking-matrix congruences -/

/-- **Interior blow-up of a chain = `K1` + unimodular congruence.** For the 2-chain
`[[a,1],[1,b]]` blown up by an unlinked `+1`-framed unknot (`[[a,1,0],[1,b,0],[0,0,1]]`), the
unimodular `Q` (`det Q = 1`; slides of both components over the new unknot, then a reorientation
and reordering) carries it to the chain `a+1, 1, b+1`. -/
theorem chainBlowUp_congr (a b : ℤ) :
    let Q : Matrix (Fin 3) (Fin 3) ℤ := !![1, 0, 1; 0, 0, 1; 0, -1, 1]
    Q.det = 1 ∧
      Q * !![a, 1, 0; 1, b, 0; 0, 0, 1] * Qᵀ = !![a + 1, 1, 0; 1, 1, 1; 0, 1, b + 1] := by
  refine ⟨by simp [det_fin_three], ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_three, Matrix.transpose_apply]

/-- **Slam-dunk as a congruence.** The chain `a, 0, b` is unimodularly congruent (`det Q = 1`) to
`(a+b) ⊕ Hopf(0, b)`. -/
theorem slamDunk_congr (a b : ℤ) :
    let Q : Matrix (Fin 3) (Fin 3) ℤ := !![1, b, -1; 0, 1, 0; 0, 0, 1]
    Q.det = 1 ∧
      Q * !![a, 1, 0; 1, 0, 1; 0, 1, b] * Qᵀ = !![a + b, 0, 0; 0, 0, 1; 0, 1, b] := by
  refine ⟨by simp [det_fin_three], ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_three, Matrix.transpose_apply]

/-- The Hopf link with framings `0, b` has `det = −1`: surgery on it is a homology sphere (it is
`S³`, by blow-downs). -/
theorem det_hopfZero (b : ℤ) : (!![0, 1; 1, b] : Matrix (Fin 2) (Fin 2) ℤ).det = -1 := by
  simp [det_fin_two]

end QOU.BraidKnot.Kirby.LinkingMatrix
