/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Generic `QOU` Fundamental Strands over `[CommRing R]`, Rank-2 Collapse, and Bring's Dual Covers

Companion Lean formalisation to
`docs/audits/2027-01-01-generic-qou-fundamental-strands-bring-covers.md`.
Pure commutative-ring algebra throughout: **zero division-ring assumptions**, zero trigonometry,
zero empirical values, and zero `sorry` / custom axioms.

## 3-Layer Structure

1. **Layer 1 — Generic Rank-`k` `QOU` Fundamental Strands (`ι → R`, any finite `ι`):**
   - `dualPair`, `rankOneOp`, `rankOneKernel`: trace equals the incidence pairing `⟨α, v⟩`
     (`rankOneKernel_trace`), `T ∘ T = ⟨α, v⟩ • T` (`rankOneOp_comp_self`), hence every incident
     rank-1 endomorphism (`⟨α, v⟩ = 0`, flag manifold `𝔽(1, k - 1; Y)`) is square-zero nilpotent
     (`rankOneOp_sq_zero_of_incident`) and has all `2 × 2` minors zero (`rankOneKernel_minor_zero`).
   - `segreGen` & `lrActGen`: generic multiplicative Segre `Y ⊗ Y'` has all `2 × 2` minors zero
     (`segreGen_minor_zero`) and is equivariant under arbitrary coordinate-kernel endomorphisms
     (`lrActGen_segreGen`).
   - `dualPair_sum` & `quadNorm_sum`: additive split-strand decomposition `Y = Y_p ⊕ Y_r`.
   - `cayley_sphere_gen_cleared`, `cayley_sphere_gen_unit`, `cayley_hyperboloid_gen_cleared`,
     `cayley_hyperboloid_gen_unit`: generalized rank-`(k - 1)` algebraic Cayley sphere `S^{k-1}`
     and hyperboloid `H^{k-1}` over any `[CommRing R]`.
2. **Layer 2 — Rank-2 `QOU` Specialization (`k = 2`, `V = R²` via 4-coordinate `End2 R`):**
   - `sympForm` & `symp_self_zero`: canonical skew form `ω(v, v) = 0` collapses the generic
     incidence flag directly onto the Veronese / Killing null conic `h² + e f = 0` inside
     `Ad(V) = ξ ⊕ E₊ ⊕ E₋` (`rankOne2_sympDual_eq_segre_mul_sympJ`,
     `veronese_on_killing_null_conic`).
   - `End2.segre2`, `End2.lrAct`, `End2.sympJ`, `End2.sl2Inv`: `SL₂(R) × SL₂(R)` equivariance,
     determinant invariance, triviality of `(-I, -I)`, and `sympJ` intertwining
     `(A M Bᵀ) J = A (M J) sl2Inv(B)` (recovering `g · p = g p σ(g)⁻¹` for `2I`).
   - 1D specialization (`ι = Unit`): `arctan` circle vs. `arctanh` hyperbola on
     `ℙ¹_R \ {±1, ∞}`, norm multiplicativity of `⋆₋` and `⋆₊`, and cleared partial fractions.
3. **Layer 3 — Integer-Arithmetic Degree and Jet-Class Identities at `g = 4` (`χ = -6`):**
   - Pure `ℤ` / `ℕ` arithmetic accompanying the two covers on Bring's curve:
     `3 * (-1) = -3`, `6 * (-1) = -6 = 2 * (-3) = 2 - 2 * 4`, `Nat.choose 5 2 = 10`, and the
     unique positive integer roots `n = 2` (for `d = -3`) and `n = 3` (for `d = -6`) of
     `n * (d + (n - 1) * (g - 1)) = 0` at `g = 4`.
   - Note on geometry: Bring's curve has bidegree `(3, 3)` in `ℙ¹ × ℙ¹`, so its two Segre rulings
     define two *distinct* `g¹₃` pencils satisfying `g¹₃ + (g¹₃)' = K_B` (not `2 g¹₃ = K_B`).
     Accordingly `e = -3 = -deg(π₃)` is minus the degree of a `g¹₃` line bundle, not `K_B^{-1/2}`.
-/

set_option autoImplicit false

namespace QOU.Core.GenericQOUFundamentalStrandsAndCovers

/-! ## Layer 1: Generic Rank-`k` `QOU` Fundamental Strands -/

section GenericRankKQOU

variable {R : Type*} [CommRing R]

/-- Canonical dual pairing `⟨α, v⟩ = ∑ i, α i * v i` on a fundamental strand `Y = (ι → R)`. -/
def dualPair {ι : Type*} [Fintype ι] (α v : ι → R) : R :=
  ∑ i : ι, α i * v i

/-- Rank-1 endomorphism `w ↦ ⟨α, w⟩ • v` on a fundamental strand `Y = (ι → R)`. -/
def rankOneOp {ι : Type*} [Fintype ι] (v α : ι → R) (w : ι → R) : ι → R :=
  fun i => dualPair α w * v i

/-- Coordinate kernel `(v ⊗ α)_{i, j} = v i * α j` of `rankOneOp v α`. -/
def rankOneKernel {ι : Type*} (v α : ι → R) (i j : ι) : R :=
  v i * α j

/-- The trace of `rankOneOp v α` equals the incidence pairing `⟨α, v⟩`, so
`rankOneOp v α ∈ Ad(Y) = ker(tr)` iff `⟨α, v⟩ = 0` (the incidence flag `𝔽(1, k - 1; Y)`). -/
theorem rankOneKernel_trace {ι : Type*} [Fintype ι] (v α : ι → R) :
    (∑ i : ι, rankOneKernel v α i i) = dualPair α v := by
  unfold rankOneKernel dualPair
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

/-- Self-composition of a rank-1 operator scales by the incidence pairing `⟨α, v⟩`. -/
theorem rankOneOp_comp_self {ι : Type*} [Fintype ι] (v α w : ι → R) :
    rankOneOp v α (rankOneOp v α w) = fun i => dualPair α v * rankOneOp v α w i := by
  funext i
  unfold rankOneOp dualPair
  have hpair :
      (∑ j : ι, α j * ((∑ m : ι, α m * w m) * v j)) =
        (∑ m : ι, α m * w m) * (∑ j : ι, α j * v j) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    ring
  rw [hpair]
  ring

/-- On the incidence flag locus `⟨α, v⟩ = 0`, every rank-1 endomorphism is square-zero nilpotent. -/
theorem rankOneOp_sq_zero_of_incident {ι : Type*} [Fintype ι] (v α w : ι → R)
    (hinc : dualPair α v = 0) :
    rankOneOp v α (rankOneOp v α w) = 0 := by
  rw [rankOneOp_comp_self, hinc]
  funext i
  simp

/-- Generic Segre outer product `Y ⊗ Y'` for arbitrary index types `ι, κ`. -/
def segreGen {ι κ : Type*} (x : ι → R) (y : κ → R) (i : ι) (j : κ) : R :=
  x i * y j

/-- Every `2 × 2` minor of a generic Segre tensor vanishes over any `[CommRing R]`. -/
theorem segreGen_minor_zero {ι κ : Type*} (x : ι → R) (y : κ → R)
    (i₁ i₂ : ι) (j₁ j₂ : κ) :
    segreGen x y i₁ j₁ * segreGen x y i₂ j₂ -
      segreGen x y i₁ j₂ * segreGen x y i₂ j₁ = 0 := by
  unfold segreGen
  ring

/-- Every `2 × 2` minor of `rankOneKernel v α` vanishes over any `[CommRing R]`. -/
theorem rankOneKernel_minor_zero {ι : Type*} (v α : ι → R) (i₁ i₂ j₁ j₂ : ι) :
    rankOneKernel v α i₁ j₁ * rankOneKernel v α i₂ j₂ -
      rankOneKernel v α i₁ j₂ * rankOneKernel v α i₂ j₁ = 0 :=
  segreGen_minor_zero v α i₁ i₂ j₁ j₂

/-- Action of a coordinate-kernel endomorphism `f : ι → ι → R` on `x : ι → R`. -/
def applyKernel {ι : Type*} [Fintype ι] (f : ι → ι → R) (x : ι → R) (i : ι) : R :=
  ∑ a : ι, f i a * x a

/-- Bilinear left/right action of `(f, g)` on `ι → κ → R`. -/
def lrActGen {ι κ : Type*} [Fintype ι] [Fintype κ]
    (f : ι → ι → R) (g : κ → κ → R) (t : ι → κ → R) (i : ι) (j : κ) : R :=
  ∑ a : ι, ∑ b : κ, f i a * t a b * g j b

/-- Generic Segre equivariance under arbitrary coordinate-kernel endomorphisms `(f, g)`. -/
theorem lrActGen_segreGen {ι κ : Type*} [Fintype ι] [Fintype κ]
    (f : ι → ι → R) (g : κ → κ → R) (x : ι → R) (y : κ → R) :
    lrActGen f g (segreGen x y) = segreGen (applyKernel f x) (applyKernel g y) := by
  funext i j
  unfold lrActGen segreGen applyKernel
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  ring

/-- Additive split-strand decomposition of the dual pairing on `Y = Y_p ⊕ Y_r`. -/
theorem dualPair_sum {ι₁ ι₂ : Type*} [Fintype ι₁] [Fintype ι₂]
    (α v : ι₁ ⊕ ι₂ → R) :
    dualPair α v =
      dualPair (α ∘ Sum.inl) (v ∘ Sum.inl) + dualPair (α ∘ Sum.inr) (v ∘ Sum.inr) := by
  unfold dualPair
  exact Fintype.sum_sum_type (fun x => α x * v x)

/-- Quadratic norm `s = ∑ i, z i ^ 2` on an affine chart `z : ι → R` of `ℙ^{k-1}_R`. -/
def quadNorm {ι : Type*} [Fintype ι] (z : ι → R) : R :=
  ∑ i : ι, z i ^ 2

/-- Additive split-strand decomposition of the quadratic norm on `ι₁ ⊕ ι₂`. -/
theorem quadNorm_sum {ι₁ ι₂ : Type*} [Fintype ι₁] [Fintype ι₂]
    (z : ι₁ ⊕ ι₂ → R) :
    quadNorm z = quadNorm (z ∘ Sum.inl) + quadNorm (z ∘ Sum.inr) := by
  unfold quadNorm
  exact Fintype.sum_sum_type (fun x => z x ^ 2)

/-- Cleared generalized Cayley sphere identity `S^{k-1}` over any `[CommRing R]`. -/
theorem cayley_sphere_gen_cleared {ι : Type*} [Fintype ι] (z : ι → R) :
    (1 - quadNorm z) ^ 2 + (∑ i : ι, (2 * z i) ^ 2) = (1 + quadNorm z) ^ 2 := by
  have h4 : (∑ i : ι, (2 * z i) ^ 2) = 4 * quadNorm z := by
    unfold quadNorm
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  rw [h4]
  ring

/-- Cleared generalized Cayley hyperboloid identity `H^{k-1}` over any `[CommRing R]`. -/
theorem cayley_hyperboloid_gen_cleared {ι : Type*} [Fintype ι] (z : ι → R) :
    (1 + quadNorm z) ^ 2 - (∑ i : ι, (2 * z i) ^ 2) = (1 - quadNorm z) ^ 2 := by
  have h4 : (∑ i : ι, (2 * z i) ^ 2) = 4 * quadNorm z := by
    unfold quadNorm
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  rw [h4]
  ring

/-- Localized generalized Cayley sphere `S^{k-1}` whenever `1 + s ∈ Rˣ`. -/
theorem cayley_sphere_gen_unit {ι : Type*} [Fintype ι] (z : ι → R) (inv : R)
    (hinv : (1 + quadNorm z) * inv = 1) :
    ((1 - quadNorm z) * inv) ^ 2 + (∑ i : ι, (2 * z i * inv) ^ 2) = 1 := by
  have hs : (∑ i : ι, (2 * z i * inv) ^ 2) = (∑ i : ι, (2 * z i) ^ 2) * inv ^ 2 := by
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  rw [hs]
  calc
    ((1 - quadNorm z) * inv) ^ 2 + (∑ i : ι, (2 * z i) ^ 2) * inv ^ 2
        = ((1 - quadNorm z) ^ 2 + (∑ i : ι, (2 * z i) ^ 2)) * inv ^ 2 := by ring
    _ = (1 + quadNorm z) ^ 2 * inv ^ 2 := by rw [cayley_sphere_gen_cleared]
    _ = ((1 + quadNorm z) * inv) ^ 2 := by ring
    _ = 1 := by rw [hinv]; ring

/-- Localized generalized Cayley hyperboloid `H^{k-1}` whenever `1 - s ∈ Rˣ`. -/
theorem cayley_hyperboloid_gen_unit {ι : Type*} [Fintype ι] (z : ι → R) (inv : R)
    (hinv : (1 - quadNorm z) * inv = 1) :
    ((1 + quadNorm z) * inv) ^ 2 - (∑ i : ι, (2 * z i * inv) ^ 2) = 1 := by
  have hs : (∑ i : ι, (2 * z i * inv) ^ 2) = (∑ i : ι, (2 * z i) ^ 2) * inv ^ 2 := by
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  rw [hs]
  calc
    ((1 + quadNorm z) * inv) ^ 2 - (∑ i : ι, (2 * z i) ^ 2) * inv ^ 2
        = ((1 + quadNorm z) ^ 2 - (∑ i : ι, (2 * z i) ^ 2)) * inv ^ 2 := by ring
    _ = (1 - quadNorm z) ^ 2 * inv ^ 2 := by rw [cayley_hyperboloid_gen_cleared]
    _ = ((1 - quadNorm z) * inv) ^ 2 := by ring
    _ = 1 := by rw [hinv]; ring

end GenericRankKQOU

/-! ## Layer 2: Rank-2 `QOU` Specialization (`k = 2`, `V = R²`) -/

section Rank2QOUSpecialization

/-- Pure 4-coordinate endomorphism of a rank-2 fundamental strand `V = R²`. -/
@[ext]
structure End2 (R : Type*) where
  /-- Upper-left entry. -/
  a : R
  /-- Upper-right entry. -/
  b : R
  /-- Lower-left entry. -/
  c : R
  /-- Lower-right entry. -/
  d : R

variable {R : Type*} [CommRing R]

namespace End2

/-- Identity endomorphism of `R²`. -/
def one : End2 R := ⟨1, 0, 0, 1⟩

/-- Negation of an endomorphism of `R²`. -/
def neg (M : End2 R) : End2 R := ⟨-M.a, -M.b, -M.c, -M.d⟩

/-- Scalar multiplication on `End2 R`. -/
def smul (r : R) (M : End2 R) : End2 R := ⟨r * M.a, r * M.b, r * M.c, r * M.d⟩

/-- Composition product on `End2 R`. -/
def mul (M N : End2 R) : End2 R :=
  ⟨M.a * N.a + M.b * N.c, M.a * N.b + M.b * N.d,
   M.c * N.a + M.d * N.c, M.c * N.b + M.d * N.d⟩

/-- Transpose on `End2 R`. -/
def transpose (M : End2 R) : End2 R := ⟨M.a, M.c, M.b, M.d⟩

/-- Determinant quadratic form on `End2 R`. -/
def det (M : End2 R) : R := M.a * M.d - M.b * M.c

/-- Trace linear form on `End2 R`. -/
def trace (M : End2 R) : R := M.a + M.d

/-- Vector action of `End2 R` on `R × R`. -/
def applyVec (M : End2 R) (v : R × R) : R × R :=
  (M.a * v.1 + M.b * v.2, M.c * v.1 + M.d * v.2)

/-- Rank-2 Segre outer product `V ⊗ V' → End2 R`. -/
def segre2 (x y : R × R) : End2 R :=
  ⟨x.1 * y.1, x.1 * y.2, x.2 * y.1, x.2 * y.2⟩

/-- Left/right action `(A, B) · M = A M Bᵀ` on `End2 R`. -/
def lrAct (A B M : End2 R) : End2 R :=
  mul (mul A M) (transpose B)

/-- Canonical symplectic skew form `J = ⟨0, 1, -1, 0⟩`. -/
def sympJ : End2 R := ⟨0, 1, -1, 0⟩

/-- Adjugate of `B ∈ End2 R` (equals `B⁻¹` whenever `det B = 1`). -/
def sl2Inv (B : End2 R) : End2 R := ⟨B.d, -B.b, -B.c, B.a⟩

/-- Traceless adjoint element `adElem h e f ∈ W_adj = Ad(V) = ξ ⊕ E₊ ⊕ E₋`. -/
def adElem (h e f : R) : End2 R := ⟨h, e, f, -h⟩

end End2

/-- Canonical symplectic form `ω(u, v) = u₁ v₂ - u₂ v₁` on `V = R²`. -/
def sympForm (u v : R × R) : R :=
  u.1 * v.2 - u.2 * v.1

/-- Canonical symplectic isomorphism `V → V^∨`, `v ↦ ω(·, v)`. -/
def sympDual (v : R × R) : R × R :=
  (v.2, -v.1)

/-- Automatic self-incidence `ω(v, v) = 0`: the exact algebraic reason `k = 2` collapses
the generic incidence flag `𝔽(1, k - 1; Y)` onto the Veronese / Killing null conic `ℙ¹_R`. -/
theorem symp_self_zero (v : R × R) : sympForm v v = 0 := by
  unfold sympForm
  ring

/-- Compatibility of `sympForm` with `sympDual`. -/
theorem sympForm_eq_pair (u v : R × R) :
    sympForm u v = u.1 * (sympDual v).1 + u.2 * (sympDual v).2 := by
  unfold sympForm sympDual
  ring

/-- Every `End2.adElem h e f` is traceless (`∈ Ad(V)`). -/
theorem adElem_trace (h e f : R) : (End2.adElem h e f).trace = 0 := by
  unfold End2.adElem End2.trace
  ring

/-- Determinant of `End2.adElem h e f`, cutting out the Killing null conic `h² + e f = 0`. -/
theorem adElem_det (h e f : R) : (End2.adElem h e f).det = -(h ^ 2 + e * f) := by
  unfold End2.adElem End2.det
  ring

/-- On the diagonal `V' = V`, `segre2 (u, v) (u, v) * sympJ` lands identically on the Veronese
image inside `Ad(V)`. -/
theorem rankOne2_sympDual_eq_segre_mul_sympJ (u v : R) :
    End2.mul (End2.segre2 (u, v) (u, v)) End2.sympJ =
      End2.adElem (-(u * v)) (u ^ 2) (-(v ^ 2)) := by
  ext <;> simp [End2.mul, End2.segre2, End2.sympJ, End2.adElem] <;> ring

/-- The Veronese image lies identically on the Killing null conic `det = 0`. -/
theorem veronese_on_killing_null_conic (u v : R) :
    (End2.adElem (-(u * v)) (u ^ 2) (-(v ^ 2))).det = 0 := by
  rw [adElem_det]
  ring

/-- The rank-2 Segre image lies on the quadric cone `det = 0`. -/
theorem segre2_det (x y : R × R) : (End2.segre2 x y).det = 0 := by
  unfold End2.segre2 End2.det
  ring

/-- Equivariance of `End2.segre2` under `End2.lrAct`. -/
theorem lrAct_segre2 (A B : End2 R) (x y : R × R) :
    End2.lrAct A B (End2.segre2 x y) = End2.segre2 (A.applyVec x) (B.applyVec y) := by
  ext <;> simp [End2.lrAct, End2.mul, End2.transpose, End2.segre2, End2.applyVec] <;> ring

/-- `End2.lrAct` is a left monoid action. -/
theorem lrAct_mul (A₁ A₂ B₁ B₂ M : End2 R) :
    End2.lrAct A₁ B₁ (End2.lrAct A₂ B₂ M) =
      End2.lrAct (End2.mul A₁ A₂) (End2.mul B₁ B₂) M := by
  ext <;> simp [End2.lrAct, End2.mul, End2.transpose] <;> ring

/-- Determinant scaling law under `End2.lrAct`. -/
theorem det_lrAct (A B M : End2 R) :
    (End2.lrAct A B M).det = A.det * M.det * B.det := by
  unfold End2.lrAct End2.mul End2.transpose End2.det
  ring

/-- `SL₂(R) × SL₂(R)` preserves the determinant quadratic form on `End2 R`. -/
theorem det_lrAct_sl2 {A B : End2 R} (M : End2 R) (hA : A.det = 1) (hB : B.det = 1) :
    (End2.lrAct A B M).det = M.det := by
  rw [det_lrAct, hA, hB, one_mul, mul_one]

/-- The central pair `(-I, -I)` acts trivially, so diagonal `2I` actions factor through `A₅`. -/
theorem lrAct_neg_one (M : End2 R) :
    End2.lrAct (End2.neg End2.one) (End2.neg End2.one) M = M := by
  ext <;> simp [End2.lrAct, End2.mul, End2.transpose, End2.neg, End2.one]

/-- Right adjugate identity `B * sl2Inv B = (det B) • I`. -/
theorem mul_sl2Inv (B : End2 R) :
    End2.mul B (End2.sl2Inv B) = End2.smul B.det End2.one := by
  ext <;> simp [End2.mul, End2.sl2Inv, End2.smul, End2.one, End2.det] <;> ring

/-- Left adjugate identity `sl2Inv B * B = (det B) • I`. -/
theorem sl2Inv_mul (B : End2 R) :
    End2.mul (End2.sl2Inv B) B = End2.smul B.det End2.one := by
  ext <;> simp [End2.mul, End2.sl2Inv, End2.smul, End2.one, End2.det] <;> ring

/-- Right multiplication by `sympJ` intertwines `A M Bᵀ` with `A (M J) (sl2Inv B)`,
connecting the `(2, 2)`-Segre action on `V ⊗ V'` directly to `g · p = g p σ(g)⁻¹` for `2I`. -/
theorem lrAct_mul_sympJ (A B M : End2 R) :
    End2.mul (End2.lrAct A B M) End2.sympJ =
      End2.mul (End2.mul A (End2.mul M End2.sympJ)) (End2.sl2Inv B) := by
  ext <;> simp [End2.lrAct, End2.mul, End2.transpose, End2.sympJ, End2.sl2Inv] <;> ring

/-- Rank-2 specialization (`ι = Unit`) of `quadNorm`. -/
theorem quadNorm_unit (z : R) : quadNorm (fun _ : Unit => z) = z ^ 2 := by
  simp [quadNorm]

/-- Cleared 1D Cayley circle (`SU(2)` / `arctan` branch), specialized from `S^{k-1}` at `k = 2`. -/
theorem cayley_circle_cleared (z : R) :
    (1 - z ^ 2) ^ 2 + (2 * z) ^ 2 = (1 + z ^ 2) ^ 2 := by
  simpa [quadNorm_unit] using cayley_sphere_gen_cleared (fun _ : Unit => z)

/-- Cleared 1D Cayley hyperbola (`SL₂(ℝ)` / `arctanh` branch), specialized from `H^{k-1}` at `k = 2`. -/
theorem cayley_hyperbola_cleared (z : R) :
    (1 + z ^ 2) ^ 2 - (2 * z) ^ 2 = (1 - z ^ 2) ^ 2 := by
  simpa [quadNorm_unit] using cayley_hyperboloid_gen_cleared (fun _ : Unit => z)

/-- Homogeneous projective circle identity on `ℙ(V)`. -/
theorem cayley_circle_homog (v₁ v₂ : R) :
    (v₂ ^ 2 - v₁ ^ 2) ^ 2 + (2 * v₁ * v₂) ^ 2 = (v₂ ^ 2 + v₁ ^ 2) ^ 2 := by
  ring

/-- Homogeneous projective hyperbola identity on `ℙ(V)`. -/
theorem cayley_hyperbola_homog (v₁ v₂ : R) :
    (v₂ ^ 2 + v₁ ^ 2) ^ 2 - (2 * v₁ * v₂) ^ 2 = (v₂ ^ 2 - v₁ ^ 2) ^ 2 := by
  ring

/-- Localized Bloch/Hopf circle parameterization whenever `1 + z² ∈ Rˣ`. -/
theorem cayley_circle_unit (z inv : R) (hinv : (1 + z ^ 2) * inv = 1) :
    ((1 - z ^ 2) * inv) ^ 2 + ((2 * z) * inv) ^ 2 = 1 := by
  simpa [quadNorm_unit] using
    cayley_sphere_gen_unit (fun _ : Unit => z) inv (by simpa [quadNorm_unit] using hinv)

/-- Localized hyperbolic boost parameterization on `ℙ¹_R \ {±1, ∞}` (`1 - z² ∈ Rˣ`). -/
theorem cayley_hyperbola_unit (z inv : R) (hinv : (1 - z ^ 2) * inv = 1) :
    ((1 + z ^ 2) * inv) ^ 2 - ((2 * z) * inv) ^ 2 = 1 := by
  simpa [quadNorm_unit] using
    cayley_hyperboloid_gen_unit (fun _ : Unit => z) inv (by simpa [quadNorm_unit] using hinv)

/-- Norm multiplicativity of the projective `arctan` law `(a₁, b₁) ⋆₋ (a₂, b₂)`. -/
theorem arctan_norm_mul (a₁ b₁ a₂ b₂ : R) :
    (a₁ * b₂ + b₁ * a₂) ^ 2 + (b₁ * b₂ - a₁ * a₂) ^ 2 =
      (a₁ ^ 2 + b₁ ^ 2) * (a₂ ^ 2 + b₂ ^ 2) := by
  ring

/-- Norm multiplicativity of the projective `arctanh` law `(a₁, b₁) ⋆₊ (a₂, b₂)`. -/
theorem arctanh_norm_mul (a₁ b₁ a₂ b₂ : R) :
    (b₁ * b₂ + a₁ * a₂) ^ 2 - (a₁ * b₂ + b₁ * a₂) ^ 2 =
      (b₁ ^ 2 - a₁ ^ 2) * (b₂ ^ 2 - a₂ ^ 2) := by
  ring

/-- Cleared partial-fraction factorization for `dz / (1 - z²) = ½ (dz / (1 - z) + dz / (1 + z))`. -/
theorem arctanh_partial_fraction_cleared (z : R) :
    (1 + z) + (1 - z) = 2 ∧ (1 - z) * (1 + z) = 1 - z ^ 2 :=
  ⟨by ring, by ring⟩

end Rank2QOUSpecialization

/-! ## Layer 3: Integer-Arithmetic Degree and Jet-Class Identities at `g = 4` -/

section Genus4IntegerArithmetic

/-- Base Euler number `-1` (arithmetic constant for the Hopf `S¹`-bundle `S³ → ℙ¹`). -/
def eulerHopf : ℤ := -1

/-- Pullback Euler-number arithmetic formula `deg * eBase`. -/
def eulerPullback (deg eBase : ℤ) : ℤ := deg * eBase

/-- Topological Euler characteristic formula `2 - 2g`. -/
def surfaceEuler (g : ℤ) : ℤ := 2 - 2 * g

/-- Normalized jet-tower extension-class polynomial `n (d + (n - 1)(g - 1))`
for degree `d` and genus `g`. -/
def jetExtClass (n d g : ℤ) : ℤ := n * (d + (n - 1) * (g - 1))

/-- Degree-3 pullback arithmetic: `3 * (-1) = -3` (minus the degree of a `g¹₃` line bundle on
Bring's curve; since Bring's curve has two distinct `g¹₃` pencils with `g¹₃ + (g¹₃)' = K_B`,
`e = -3` is not `K_B^{-1/2}`). -/
theorem euler_pi3_eq : eulerPullback 3 eulerHopf = -3 := rfl

/-- Degree-6 pullback arithmetic: `6 * (-1) = -6`. -/
theorem euler_z_eq : eulerPullback 6 eulerHopf = -6 := rfl

/-- Sum of the two distinct `g¹₃` degree-3 pullback Euler numbers equals `-6` (`2 * (-3) = -6`). -/
theorem euler_pi3_two_mul_eq_z :
    2 * eulerPullback 3 eulerHopf = eulerPullback 6 eulerHopf := rfl

/-- Degree-6 pullback Euler number equals `2 - 2 * 4 = -6`. -/
theorem euler_z_eq_bring_chi : eulerPullback 6 eulerHopf = surfaceEuler 4 := rfl

/-- Number of unordered `(2, 3)` splits of five coordinates: `Nat.choose 5 2 = 10`. -/
theorem pair_split_count : Nat.choose 5 2 = 10 := by decide

/-- At `g = 4` and `d = -6`, the polynomial `jetExtClass n (-6) 4` equals `3 n (n - 3)`. -/
theorem jetExtClass_tangent_bring (n : ℤ) :
    jetExtClass n (surfaceEuler 4) 4 = 3 * n * (n - 3) := by
  unfold jetExtClass surfaceEuler
  ring

/-- Over `ℤ` with `n > 0`, `jetExtClass n (-6) 4 = 0 ↔ n = 3`. -/
theorem jetExtClass_tangent_bring_zero_iff (n : ℤ) (hn : 0 < n) :
    jetExtClass n (surfaceEuler 4) 4 = 0 ↔ n = 3 := by
  rw [jetExtClass_tangent_bring]
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h1 | h2
    · rcases mul_eq_zero.mp h1 with h3 | h4 <;> omega
    · omega
  · rintro rfl
    norm_num

/-- At `g = 4` and `d = -3`, the polynomial `jetExtClass n (-3) 4` equals `3 n (n - 2)`. -/
theorem jetExtClass_deg_neg3_g4 (n : ℤ) :
    jetExtClass n (-3) 4 = 3 * n * (n - 2) := by
  unfold jetExtClass
  ring

/-- Over `ℤ` with `n > 0`, `jetExtClass n (-3) 4 = 0 ↔ n = 2`. -/
theorem jetExtClass_deg_neg3_g4_zero_iff (n : ℤ) (hn : 0 < n) :
    jetExtClass n (-3) 4 = 0 ↔ n = 2 := by
  rw [jetExtClass_deg_neg3_g4]
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h1 | h2
    · rcases mul_eq_zero.mp h1 with h3 | h4 <;> omega
    · omega
  · rintro rfl
    norm_num

end Genus4IntegerArithmetic

/-- Combined packaging theorem referenced by `prop:generic-fundamental-strand-incidence-and-cayley`:
bundles the `[CommRing R]` algebraic identities of Layers 1–2 (rank-1 trace/self-composition/minors,
Segre minors & equivariance, additive split, generalized Cayley sphere/hyperboloid, rank-2
symplectic collapse & Killing null conic, `lrAct` determinant & `sympJ` intertwining, 1D circle/
hyperbola & composition norms) together with the Layer 3 `ℤ`/`ℕ` integer-arithmetic identities
at `g = 4`. -/
theorem generic_fundamental_strand_incidence_and_cayley_package
    {R : Type*} [CommRing R]
    {ι κ ι₁ ι₂ : Type*} [Fintype ι] [Fintype κ] [Fintype ι₁] [Fintype ι₂]
    (v α w z : ι → R) (x : ι → R) (y : κ → R)
    (f : ι → ι → R) (g : κ → κ → R)
    (αs vs zs : ι₁ ⊕ ι₂ → R)
    (u₁ v₁ : R) (A B M : End2 R) (z₁ a₁ b₁ a₂ b₂ : R) :
    ((∑ i : ι, rankOneKernel v α i i) = dualPair α v ∧
      rankOneOp v α (rankOneOp v α w) = (fun i => dualPair α v * rankOneOp v α w i) ∧
      (∀ i₁ i₂ j₁ j₂ : ι,
        rankOneKernel v α i₁ j₁ * rankOneKernel v α i₂ j₂ -
          rankOneKernel v α i₁ j₂ * rankOneKernel v α i₂ j₁ = 0) ∧
      (∀ i₁ i₂ : ι, ∀ j₁ j₂ : κ,
        segreGen x y i₁ j₁ * segreGen x y i₂ j₂ -
          segreGen x y i₁ j₂ * segreGen x y i₂ j₁ = 0) ∧
      lrActGen f g (segreGen x y) = segreGen (applyKernel f x) (applyKernel g y) ∧
      dualPair αs vs =
        dualPair (αs ∘ Sum.inl) (vs ∘ Sum.inl) + dualPair (αs ∘ Sum.inr) (vs ∘ Sum.inr) ∧
      quadNorm zs = quadNorm (zs ∘ Sum.inl) + quadNorm (zs ∘ Sum.inr) ∧
      (1 - quadNorm z) ^ 2 + (∑ i : ι, (2 * z i) ^ 2) = (1 + quadNorm z) ^ 2 ∧
      (1 + quadNorm z) ^ 2 - (∑ i : ι, (2 * z i) ^ 2) = (1 - quadNorm z) ^ 2) ∧
    (sympForm (u₁, v₁) (u₁, v₁) = 0 ∧
      End2.mul (End2.segre2 (u₁, v₁) (u₁, v₁)) End2.sympJ =
        End2.adElem (-(u₁ * v₁)) (u₁ ^ 2) (-(v₁ ^ 2)) ∧
      (End2.adElem (-(u₁ * v₁)) (u₁ ^ 2) (-(v₁ ^ 2))).det = 0 ∧
      (End2.lrAct A B M).det = A.det * M.det * B.det ∧
      End2.lrAct (End2.neg End2.one) (End2.neg End2.one) M = M ∧
      End2.mul (End2.lrAct A B M) End2.sympJ =
        End2.mul (End2.mul A (End2.mul M End2.sympJ)) (End2.sl2Inv B) ∧
      (1 - z₁ ^ 2) ^ 2 + (2 * z₁) ^ 2 = (1 + z₁ ^ 2) ^ 2 ∧
      (1 + z₁ ^ 2) ^ 2 - (2 * z₁) ^ 2 = (1 - z₁ ^ 2) ^ 2 ∧
      (a₁ * b₂ + b₁ * a₂) ^ 2 + (b₁ * b₂ - a₁ * a₂) ^ 2 =
        (a₁ ^ 2 + b₁ ^ 2) * (a₂ ^ 2 + b₂ ^ 2) ∧
      (b₁ * b₂ + a₁ * a₂) ^ 2 - (a₁ * b₂ + b₁ * a₂) ^ 2 =
        (b₁ ^ 2 - a₁ ^ 2) * (b₂ ^ 2 - a₂ ^ 2) ∧
      ((1 + z₁) + (1 - z₁) = 2 ∧ (1 - z₁) * (1 + z₁) = 1 - z₁ ^ 2)) ∧
    (eulerPullback 3 eulerHopf = -3 ∧
      eulerPullback 6 eulerHopf = -6 ∧
      2 * eulerPullback 3 eulerHopf = eulerPullback 6 eulerHopf ∧
      eulerPullback 6 eulerHopf = surfaceEuler 4 ∧
      Nat.choose 5 2 = 10 ∧
      (∀ n : ℤ, 0 < n → (jetExtClass n (-3) 4 = 0 ↔ n = 2)) ∧
      (∀ n : ℤ, 0 < n → (jetExtClass n (surfaceEuler 4) 4 = 0 ↔ n = 3))) :=
  ⟨⟨rankOneKernel_trace v α,
    rankOneOp_comp_self v α w,
    rankOneKernel_minor_zero v α,
    segreGen_minor_zero x y,
    lrActGen_segreGen f g x y,
    dualPair_sum αs vs,
    quadNorm_sum zs,
    cayley_sphere_gen_cleared z,
    cayley_hyperboloid_gen_cleared z⟩,
   ⟨symp_self_zero (u₁, v₁),
    rankOne2_sympDual_eq_segre_mul_sympJ u₁ v₁,
    veronese_on_killing_null_conic u₁ v₁,
    det_lrAct A B M,
    lrAct_neg_one M,
    lrAct_mul_sympJ A B M,
    cayley_circle_cleared z₁,
    cayley_hyperbola_cleared z₁,
    arctan_norm_mul a₁ b₁ a₂ b₂,
    arctanh_norm_mul a₁ b₁ a₂ b₂,
    arctanh_partial_fraction_cleared z₁⟩,
   ⟨euler_pi3_eq,
    euler_z_eq,
    euler_pi3_two_mul_eq_z,
    euler_z_eq_bring_chi,
    pair_split_count,
    jetExtClass_deg_neg3_g4_zero_iff,
    jetExtClass_tangent_bring_zero_iff⟩⟩

end QOU.Core.GenericQOUFundamentalStrandsAndCovers
