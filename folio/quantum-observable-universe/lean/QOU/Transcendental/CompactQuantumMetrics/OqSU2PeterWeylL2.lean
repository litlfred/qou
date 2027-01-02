import CompactQuantumMetrics.OqSU2PeterWeylUnitary
import Mathlib.Analysis.InnerProductSpace.l2Space

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Peter–Weyl basis of `L²(O_q(SU(2)))`

For real `q ≠ 0, 1, −1` the Haar form `⟨x, y⟩ = h(x* y)` is an inner product on `O_q(SU(2))`
(`OqSU2PeterWeylStar`). A Hilbert space completion of it is a real Hilbert space `H` with a linear
isometry `ι : O_q(SU(2)) → H` of dense range. The coefficients of the unitary corepresentations `U^n`,
each divided by its length, form a Hilbert basis of every such `H`.

Unitarity, orthogonality and completeness are algebraic: they are proved in
`CompactQuantumMetrics.OqSU2PeterWeylUnitary` over a commutative ring that contains the square roots.
This file takes the square roots in `ℝ` and passes to the completion.

Archimedean step: T3 quantum_peter_weyl

The base field is `ℝ`. The complex `L²` space is the complexification.

-- Ref: [woronowicz1987] Thm. 5.7
-- Ref: [klimyk-schmudgen1997] Ch. 11
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.SpinCorep

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

/-- A real `q` with `|q| ≠ 0, 1`. -/
structure GenericReal where
  /-- the parameter -/
  q : ℝˣ
  /-- it is not a root of unity -/
  generic : ∀ n : ℕ, 0 < n → IsUnit ((q : ℝ) ^ n - 1)

/-- Every real `q > 1` is generic. -/
noncomputable def GenericReal.ofOneLt (q : ℝ) (hq : 1 < q) : GenericReal where
  q := Units.mk0 q (by linarith)
  generic n hn := (sub_pos.2 (one_lt_pow₀ hq (by omega))).ne'.isUnit

variable (Q : GenericReal)

/-- `O_q(SU(2))` over `ℝ`, with the Haar form as inner product. -/
def HaarPre : Type := OqSU2 ℝ Q.q

noncomputable instance : AddCommGroup (HaarPre Q) := inferInstanceAs (AddCommGroup (OqSU2 ℝ Q.q))
noncomputable instance : Module ℝ (HaarPre Q) := inferInstanceAs (Module ℝ (OqSU2 ℝ Q.q))

/-- The Haar form `⟨x, y⟩ = h(x* y)`. -/
noncomputable def haarForm (x y : OqSU2 ℝ Q.q) : ℝ := haarState Q.q (compactStar Q.q x * y)

/-- The Haar form is an inner product. -/
noncomputable def haarCore : InnerProductSpace.Core ℝ (HaarPre Q) where
  inner x y := haarForm Q x y
  conj_inner_symm x y := haarState_star_mul_comm Q.q Q.generic y x
  re_inner_nonneg x := by
    show 0 ≤ haarForm Q x x
    by_cases hx : x = (0 : OqSU2 ℝ Q.q)
    · subst hx
      rw [haarForm, mul_zero, map_zero]
    · exact (haarState_star_mul_self_pos Q.q Q.generic hx).le
  add_left x y z := by
    show haarForm Q (HAdd.hAdd (α := OqSU2 ℝ Q.q) (β := OqSU2 ℝ Q.q) x y) z =
      haarForm Q x z + haarForm Q y z
    rw [haarForm, map_add, add_mul, map_add, haarForm, haarForm]
  smul_left x y r := by
    show haarForm Q (HSMul.hSMul (β := OqSU2 ℝ Q.q) r x) y = r * haarForm Q x y
    rw [haarForm, map_smul, smul_mul_assoc, map_smul, smul_eq_mul, haarForm]
  definite x h := by
    by_contra hx
    exact (haarState_star_mul_self_pos Q.q Q.generic (x := (x : OqSU2 ℝ Q.q)) hx).ne' h

noncomputable instance : NormedAddCommGroup (HaarPre Q) := (haarCore Q).toNormedAddCommGroup
noncomputable instance : InnerProductSpace ℝ (HaarPre Q) := InnerProductSpace.ofCore (haarCore Q).toCore

/-- `√m_i`, the inverse length of the `i`-th basis vector of `V_n` (and `1` for `i > n`). -/
noncomputable def len (n i : ℕ) : ℝˣ :=
  if hi : i ≤ n then Units.mk0 (Real.sqrt (norm Q.q n i)) (Real.sqrt_pos.2 (norm_pos Q.q hi)).ne' else 1

/-- The length of `U^n_ij`: the square root of `q^{n−2i} / [n+1]_q`. -/
noncomputable def coeffLength (n i : ℕ) : ℝˣ :=
  Units.mk0 (Real.sqrt (rowWeight Q.q n i)) (Real.sqrt_pos.2 (rowWeight_pos Q.q Q.generic n i)).ne'

/-- **The quantum Peter–Weyl theorem for `SU_q(2)`.** For real `q ≠ 0, ±1` and every `n` the matrix `U^n`
of size `n + 1` is a unitary corepresentation of `O_q(SU(2))`, `U^1` is the fundamental matrix
`(α, β; γ, δ)`, and

* the coefficients `U^n_ij` are orthogonal for `⟨x, y⟩ = h(x* y)`, of squared length
  `q^{n−2i} / [n+1]_q`, which depends on the row `i` alone;
* together they are a basis of `O_q(SU(2))`;
* divided by their lengths they are a Hilbert basis of every Hilbert space completion. -/
theorem quantum_peter_weyl :
    (∀ n, IsCorep Q.q (fun i j : Fin (n + 1) => unitaryCoeff Q.q (len Q) n i j) ∧
      ∀ i j : Fin (n + 1), compactStar Q.q (unitaryCoeff Q.q (len Q) n i j) =
        antipode Q.q (unitaryCoeff Q.q (len Q) n j i)) ∧
    (unitaryCoeff Q.q (len Q) 1 0 0 = α Q.q ∧ unitaryCoeff Q.q (len Q) 1 0 1 = β Q.q ∧
      unitaryCoeff Q.q (len Q) 1 1 0 = γ Q.q ∧ unitaryCoeff Q.q (len Q) 1 1 1 = δ Q.q) ∧
    (∀ (m n : ℕ) (a k : Fin (m + 1)) (l b : Fin (n + 1)),
      haarState Q.q (compactStar Q.q (unitaryCoeff Q.q (len Q) n l b) *
          unitaryCoeff Q.q (len Q) m a k) =
        if m = n ∧ (a : ℕ) = l ∧ (k : ℕ) = b then rowWeight Q.q n l else 0) ∧
    (∃ B : Module.Basis SpinIdx ℝ (OqSU2 ℝ Q.q),
      ∀ I, B I = unitaryCoeff Q.q (len Q) I.1 I.2.1 I.2.2) ∧
    (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
      (ι : HaarPre Q →ₗᵢ[ℝ] H), DenseRange ι → ∃ B : HilbertBasis SpinIdx ℝ H,
        ∀ I, B I = ι ((Real.sqrt (rowWeight Q.q I.1 I.2.1))⁻¹ •
          unitaryCoeff Q.q (len Q) I.1 I.2.1 I.2.2 : OqSU2 ℝ Q.q)) := by
  have hl : ∀ n i, i ≤ n → ((len Q n i * len Q n i : ℝˣ) : ℝ) = norm Q.q n i := fun n i hi => by
    rw [len, dif_pos hi, Units.val_mul, Units.val_mk0, Real.mul_self_sqrt (norm_pos Q.q hi).le]
  have hr : ∀ n i, i ≤ n → ((coeffLength Q n i * coeffLength Q n i : ℝˣ) : ℝ) = rowWeight Q.q n i :=
    fun n i _ => by
      rw [coeffLength, Units.val_mul, Units.val_mk0,
        Real.mul_self_sqrt (rowWeight_pos Q.q Q.generic n i).le]
  obtain ⟨h1, e00, e01, e10, e11⟩ := spinCoeff_one Q.q
  have l0 : len Q 1 0 = 1 := by
    apply Units.ext
    rw [len, dif_pos zero_le_one, Units.val_mk0, show norm Q.q 1 0 = 1 from Finset.prod_range_zero _,
      Real.sqrt_one, Units.val_one]
  have l1 : len Q 1 1 = 1 := by
    apply Units.ext
    rw [len, dif_pos le_rfl, Units.val_mk0, h1, Real.sqrt_one, Units.val_one]
  refine ⟨fun n => ⟨unitaryCoeff_isCorep Q.q (len Q) Q.generic n, fun i j =>
      compactStar_unitaryCoeff Q.q (len Q) Q.generic hl (Nat.lt_succ_iff.1 i.2) (Nat.lt_succ_iff.1 j.2)⟩,
    by simp only [unitaryCoeff, l0, l1, mul_inv_cancel, Units.val_one, one_smul, e00, e01, e10, e11,
      and_self],
    fun m n => haarState_star_unitaryCoeff Q.q (len Q) Q.generic hl,
    ⟨unitaryBasis Q.q (len Q) Q.generic, unitaryBasis_apply Q.q (len Q) Q.generic⟩, ?_⟩
  intro H _ _ _ ι hι
  let u : SpinIdx → HaarPre Q := unitBasis Q.q (len Q) Q.generic (coeffLength Q)
  have ho : Orthonormal ℝ u := orthonormal_iff_ite.2
    (haarState_star_unitBasis Q.q (len Q) Q.generic hl (coeffLength Q) hr)
  have hs : Submodule.span ℝ (Set.range u) = ⊤ :=
    (unitBasis Q.q (len Q) Q.generic (coeffLength Q)).span_eq
  have hd : Submodule.span ℝ (Set.range (ι ∘ u)) = LinearMap.range ι.toLinearMap := by
    rw [LinearMap.range_eq_map, ← hs, Submodule.map_span, ← Set.range_comp]
    rfl
  refine ⟨HilbertBasis.mk (ho.comp_linearIsometry ι) (by rw [hd]; exact fun x _ => hι x), fun I => ?_⟩
  rw [HilbertBasis.coe_mk]
  refine congrArg ι ((unitBasis_apply Q.q (len Q) Q.generic (coeffLength Q) I).trans ?_)
  rw [Units.val_inv_eq_inv_val]
  rfl

end QOU.AlgebraicSubstrate.OqSU2.SpinCorep
