import Mathlib.Algebra.DualNumber
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.Lie.Subalgebra
import Mathlib.Data.Matrix.Basis
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import QOU.VariationalBicomplex.ObservabilityDualityH1

/-!
# The degree-two (Helmholtz) obstruction is not supplied by observability and duality

In the global inverse problem of Giachetta, Mangiarotti and Sardanashvily
(arXiv math/0006074, Theorem 21), the Helmholtz conditions are governed by a
degree-two cohomology group. `ObservabilityDualityH1` shows that, at the Lie
point, observability (trivial centre) together with an invariant non-degenerate
form gives the vanishing of the degree-one group `H¹`.

This file states the degree-two analogue as a conjecture,
`ObservabilityDualityGivesH2`: every finite-dimensional Lie algebra over `ℚ`
with an invariant non-degenerate form and trivial centre has `H²(𝔤; ℚ) = 0`.
It then refutes the conjecture.

The counterexample is `𝔤 = 𝔰𝔩₂(A)` with `A = ℚ[x, y]/(x², y²)`, which is
twelve-dimensional over `ℚ`. Here `A` is realised as
`DualNumber (DualNumber ℚ)`, with `x` the inner and `y` the outer dual unit.
The ingredients are:

* the invariant form `B(X, Y) = φ(tr XY)`, where `φ` reads the `xy`
  coefficient (`A` is a Frobenius algebra);
* the 2-cocycle `ω(X, Y) = Σᵢⱼ c(Xᵢⱼ, Yⱼᵢ)`, built from the cyclic cocycle
  `c(f, g)` = the `x dy` coefficient of `f dg` modulo exact forms, which is
  nonzero because `HC₁(A) ≠ 0` (Kassel–Loday);
* the observation that `ω` is not a coboundary: two pairs of elements have
  the same bracket but opposite values of `ω`.

So any condition that forces Helmholtz exactness on a truncation must come
from outside observability and duality. Semisimplicity is one such condition
(Whitehead's second lemma).

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.VariationalBicomplex

section Conjecture

variable {L : Type*} [LieRing L] [LieAlgebra ℚ L]

/-- An alternating Chevalley–Eilenberg 2-cocycle with trivial coefficients. -/
def IsCE2Cocycle (ω : L →ₗ[ℚ] Module.Dual ℚ L) : Prop :=
  (∀ X, ω X X = 0) ∧ ∀ X Y Z, ω ⁅X, Y⁆ Z + ω ⁅Y, Z⁆ X + ω ⁅Z, X⁆ Y = 0

/-- A 2-coboundary: `ω(X, Y) = μ([X, Y])` for some linear functional `μ`. -/
def IsCE2Coboundary (ω : L →ₗ[ℚ] Module.Dual ℚ L) : Prop :=
  ∃ μ : Module.Dual ℚ L, ∀ X Y, ω X Y = μ ⁅X, Y⁆

end Conjecture

/-- **Conjecture (refuted below).** Observability and duality supply the
degree-two (Helmholtz) condition at the Lie point: a finite-dimensional Lie
algebra over `ℚ` with an invariant non-degenerate form and trivial centre has
`H²(𝔤; ℚ) = 0`. -/
class ObservabilityDualityGivesH2 : Prop where
  h2_vanishes : ∀ (L : Type) [LieRing L] [LieAlgebra ℚ L] [FiniteDimensional ℚ L]
    (B : L →ₗ[ℚ] Module.Dual ℚ L), Function.Injective B → IsAdInvariant B →
    AdObservable L → ∀ ω : L →ₗ[ℚ] Module.Dual ℚ L, IsCE2Cocycle ω → IsCE2Coboundary ω

namespace HelmholtzCounterexample

abbrev A := DualNumber (DualNumber ℚ)

def c0 (f : A) : ℚ := f.fst.fst
def cx (f : A) : ℚ := f.fst.snd
def cy (f : A) : ℚ := f.snd.fst
def cxy (f : A) : ℚ := f.snd.snd

@[simp] lemma c0_mul (f g : A) : c0 (f*g) = c0 f * c0 g := by simp [c0]
@[simp] lemma cx_mul (f g : A) : cx (f*g) = c0 f * cx g + cx f * c0 g := by
  simp [cx, c0, TrivSqZeroExt.snd_mul]; try ring
@[simp] lemma cy_mul (f g : A) : cy (f*g) = c0 f * cy g + cy f * c0 g := by
  simp [cy, c0, TrivSqZeroExt.snd_mul]; try ring
@[simp] lemma cxy_mul (f g : A) :
    cxy (f*g) = c0 f * cxy g + cx f * cy g + cy f * cx g + cxy f * c0 g := by
  simp [cxy, cx, cy, c0, TrivSqZeroExt.snd_mul]; try ring
@[simp] lemma c0_add (f g : A) : c0 (f+g) = c0 f + c0 g := by simp [c0]
@[simp] lemma cx_add (f g : A) : cx (f+g) = cx f + cx g := by simp [cx]
@[simp] lemma cy_add (f g : A) : cy (f+g) = cy f + cy g := by simp [cy]
@[simp] lemma cxy_add (f g : A) : cxy (f+g) = cxy f + cxy g := by simp [cxy]
@[simp] lemma c0_sub (f g : A) : c0 (f-g) = c0 f - c0 g := by simp [c0]
@[simp] lemma cx_sub (f g : A) : cx (f-g) = cx f - cx g := by simp [cx]
@[simp] lemma cy_sub (f g : A) : cy (f-g) = cy f - cy g := by simp [cy]
@[simp] lemma cxy_sub (f g : A) : cxy (f-g) = cxy f - cxy g := by simp [cxy]
@[simp] lemma c0_neg (f : A) : c0 (-f) = - c0 f := by simp [c0]
@[simp] lemma cx_neg (f : A) : cx (-f) = - cx f := by simp [cx]
@[simp] lemma cy_neg (f : A) : cy (-f) = - cy f := by simp [cy]
@[simp] lemma cxy_neg (f : A) : cxy (-f) = - cxy f := by simp [cxy]
@[simp] lemma c0_smul (r : ℚ) (f : A) : c0 (r • f) = r * c0 f := by simp [c0]
@[simp] lemma cx_smul (r : ℚ) (f : A) : cx (r • f) = r * cx f := by simp [cx]
@[simp] lemma cy_smul (r : ℚ) (f : A) : cy (r • f) = r * cy f := by simp [cy]
@[simp] lemma cxy_smul (r : ℚ) (f : A) : cxy (r • f) = r * cxy f := by simp [cxy]
@[simp] lemma c0_zero : c0 0 = 0 := rfl
@[simp] lemma cx_zero : cx 0 = 0 := rfl
@[simp] lemma cy_zero : cy 0 = 0 := rfl
@[simp] lemma cxy_zero : cxy 0 = 0 := rfl

lemma ext_coord {f : A} (h0 : c0 f = 0) (hx : cx f = 0) (hy : cy f = 0) (hxy : cxy f = 0) :
    f = 0 := by
  apply TrivSqZeroExt.ext <;> apply TrivSqZeroExt.ext <;> assumption

/-- The four basis elements `1, x, y, xy` of `A = ℚ[x,y]/(x², y²)`. -/
def e1 : A := 1
def ex : A := TrivSqZeroExt.inl (TrivSqZeroExt.inr 1)
def ey : A := TrivSqZeroExt.inr 1
def exy : A := TrivSqZeroExt.inr (TrivSqZeroExt.inr 1)

@[simp] lemma coords_e1 : c0 e1 = 1 ∧ cx e1 = 0 ∧ cy e1 = 0 ∧ cxy e1 = 0 := by
  simp [e1, c0, cx, cy, cxy]
@[simp] lemma coords_ex : c0 ex = 0 ∧ cx ex = 1 ∧ cy ex = 0 ∧ cxy ex = 0 := by
  simp [ex, c0, cx, cy, cxy]
@[simp] lemma coords_ey : c0 ey = 0 ∧ cx ey = 0 ∧ cy ey = 1 ∧ cxy ey = 0 := by
  simp [ey, c0, cx, cy, cxy]
@[simp] lemma coords_exy : c0 exy = 0 ∧ cx exy = 0 ∧ cy exy = 0 ∧ cxy exy = 1 := by
  simp [exy, c0, cx, cy, cxy]


open Matrix

instance : Module.Finite ℚ (DualNumber ℚ) := inferInstanceAs (Module.Finite ℚ (ℚ × ℚ))
instance : Module.Finite ℚ A := inferInstanceAs (Module.Finite ℚ (DualNumber ℚ × DualNumber ℚ))

abbrev M := Matrix (Fin 2) (Fin 2) A

/-- `𝔰𝔩₂(A)`, the traceless `2 × 2` matrices over `A`, as a Lie algebra over `ℚ`. -/
def sl2A : LieSubalgebra ℚ M where
  carrier := {X | X.trace = 0}
  add_mem' := by intro a b ha hb; simp_all [Matrix.trace_add]
  zero_mem' := by simp
  smul_mem' := by intro c X hX; simp_all [Matrix.trace_smul]
  lie_mem' := by
    intro X Y _ _
    simp [Ring.lie_def, Matrix.trace_sub, Matrix.trace_mul_comm X Y]

abbrev L := ↥sl2A

lemma mem_sl2A {X : M} : X ∈ sl2A ↔ X 0 0 + X 1 1 = 0 := by
  show X.trace = 0 ↔ _
  simp [Matrix.trace_fin_two]

instance : FiniteDimensional ℚ L := inferInstance

/-- The cyclic 1-cocycle of `A`: `c(f, g)` is the coefficient of `x dy` in `f dg` modulo exact forms. -/
def ccyc (f g : A) : ℚ := cx f * cy g - cy f * cx g

/-- The candidate 2-cocycle `ω(X, Y) = Σᵢⱼ c(Xᵢⱼ, Yⱼᵢ)`. -/
def omegaFun (X Y : L) : ℚ :=
  ∑ i : Fin 2, ∑ j : Fin 2, ccyc ((X : M) i j) ((Y : M) j i)

/-- The invariant form `B(X, Y) = φ(tr(XY))`, `φ` = the coefficient of `xy`. -/
def bFun (X Y : L) : ℚ := ∑ i : Fin 2, ∑ j : Fin 2, cxy ((X : M) i j * (Y : M) j i)

def omega : L →ₗ[ℚ] Module.Dual ℚ L :=
  LinearMap.mk₂ ℚ omegaFun
    (by intros; simp [omegaFun, ccyc, Fin.sum_univ_two]; ring)
    (by intros; simp [omegaFun, ccyc, Fin.sum_univ_two]; ring)
    (by intros; simp [omegaFun, ccyc, Fin.sum_univ_two]; ring)
    (by intros; simp [omegaFun, ccyc, Fin.sum_univ_two]; ring)

def bForm : L →ₗ[ℚ] Module.Dual ℚ L :=
  LinearMap.mk₂ ℚ bFun
    (by intros; simp [bFun, add_mul, Fin.sum_univ_two]; ring)
    (by intros; simp [bFun, Fin.sum_univ_two]; ring)
    (by intros; simp [bFun, mul_add, Fin.sum_univ_two]; ring)
    (by intros; simp [bFun, Fin.sum_univ_two]; ring)

@[simp] lemma omega_apply (X Y : L) : omega X Y = omegaFun X Y := rfl
@[simp] lemma bForm_apply (X Y : L) : bForm X Y = bFun X Y := rfl

lemma coe_lie (X Y : L) : ((⁅X, Y⁆ : L) : M) = (X : M) * Y - Y * X := by
  rw [LieSubalgebra.coe_bracket, Ring.lie_def]

theorem omega_self (X : L) : omega X X = 0 := by
  simp [omegaFun, ccyc, Fin.sum_univ_two]; ring

theorem omega_cocycle (X Y Z : L) :
    omega ⁅X, Y⁆ Z + omega ⁅Y, Z⁆ X + omega ⁅Z, X⁆ Y = 0 := by
  simp only [omega_apply, omegaFun, coe_lie]
  simp [Matrix.mul_apply, Fin.sum_univ_two, ccyc]
  ring

theorem bForm_invariant (X Y Z : L) : bForm ⁅X, Y⁆ Z = - bForm Y ⁅X, Z⁆ := by
  simp only [bForm_apply, bFun, coe_lie]
  simp [Matrix.mul_apply, Fin.sum_univ_two]
  ring

/-- Off-diagonal and diagonal test elements of `sl2A`. -/
def e12 (u : A) : L := ⟨!![0, u; 0, 0], mem_sl2A.2 (by simp)⟩
def e21 (u : A) : L := ⟨!![0, 0; u, 0], mem_sl2A.2 (by simp)⟩
def hd (u : A) : L := ⟨!![u, 0; 0, -u], mem_sl2A.2 (by simp)⟩

lemma coords_zero_of_pairing {f : A}
    (h : ∀ u : A, cxy (f * u) = 0) : f = 0 := by
  have h1 := h e1; have h2 := h ex; have h3 := h ey; have h4 := h exy
  simp at h1 h2 h3 h4
  apply ext_coord <;> linarith

theorem bForm_injective : Function.Injective bForm := by
  rw [injective_iff_map_eq_zero]
  intro X hX
  have hB : ∀ Y : L, bFun X Y = 0 := fun Y => by
    have := LinearMap.congr_fun hX Y; simpa using this
  have htr := mem_sl2A.1 X.2
  have h01 : (X : M) 0 1 = 0 := coords_zero_of_pairing fun u => by
    have := hB (e21 u); simpa [bFun, e21, Fin.sum_univ_two] using this
  have h10 : (X : M) 1 0 = 0 := coords_zero_of_pairing fun u => by
    have := hB (e12 u); simpa [bFun, e12, Fin.sum_univ_two] using this
  have h11 : (X : M) 1 1 = - (X : M) 0 0 := eq_neg_of_add_eq_zero_right htr
  have h00 : (X : M) 0 0 = 0 := coords_zero_of_pairing fun u => by
    have := hB (hd u)
    simp [bFun, hd, Fin.sum_univ_two, h11] at this
    rw [cxy_mul]; linarith
  apply Subtype.ext
  refine Matrix.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;> simp [h00, h01, h10, h11]

theorem sl2A_observable : AdObservable L := by
  intro z hz
  have htr := mem_sl2A.1 z.2
  have hE := congrArg (fun W : L => (W : M)) (hz (e12 1))
  have hF := congrArg (fun W : L => (W : M)) (hz (e21 1))
  simp only [coe_lie] at hE hF
  have a := congrFun (congrFun hE 0) 0
  have b := congrFun (congrFun hE 0) 1
  have c := congrFun (congrFun hF 1) 1
  simp [e12, e21, Matrix.mul_apply, Fin.sum_univ_two, Matrix.vecMul, dotProduct] at a b c
  have h11 : (z : M) 1 1 = (z : M) 0 0 := sub_eq_zero.mp b
  have h00 : (z : M) 0 0 = 0 := by
    rw [h11] at htr
    apply ext_coord
    · have := congrArg c0 htr; simp at this; linarith
    · have := congrArg cx htr; simp at this; linarith
    · have := congrArg cy htr; simp at this; linarith
    · have := congrArg cxy htr; simp at this; linarith
  apply Subtype.ext
  refine Matrix.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;> simp [h00, h11, a, c]

theorem omega_not_coboundary :
    ¬ ∃ μ : Module.Dual ℚ L, ∀ X Y : L, omega X Y = μ ⁅X, Y⁆ := by
  rintro ⟨μ, hμ⟩
  have hb : (⁅e12 ex, e21 ey⁆ : L) = ⁅e12 ey, e21 ex⁆ := by
    apply Subtype.ext
    simp only [coe_lie]
    refine Matrix.ext fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp [e12, e21] <;> exact mul_comm (G := A) _ _
  have h1 := hμ (e12 ex) (e21 ey)
  have h2 := hμ (e12 ey) (e21 ex)
  rw [hb, ← h2] at h1
  simp [omegaFun, ccyc, e12, e21, Fin.sum_univ_two] at h1
  norm_num at h1

end HelmholtzCounterexample

open HelmholtzCounterexample in
/-- Observability and duality do not supply the degree-two condition:
`𝔰𝔩₂(ℚ[x, y]/(x², y²))` satisfies both hypotheses and has `H² ≠ 0`. -/
theorem not_observabilityDualityGivesH2 : ¬ ObservabilityDualityGivesH2 := by
  intro h
  exact omega_not_coboundary (h.h2_vanishes L bForm bForm_injective
    (fun X Y Z => bForm_invariant X Y Z) sl2A_observable omega
    ⟨omega_self, omega_cocycle⟩)

end QOU.VariationalBicomplex
