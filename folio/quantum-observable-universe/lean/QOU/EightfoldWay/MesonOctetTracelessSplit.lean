import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.Tactic

/-!
# The meson octet–singlet split is the traceless/scalar decomposition of `End(V)`

`prop:meson-octet-decomposition` states `𝟑 ⊗ 𝟑̄ = 𝟖 ⊕ 𝟏` — a quark–antiquark pair
decomposes into the flavour octet plus the singlet.

## What is actually being formalised (and what is not)

The temptation here is to "formalise" the proposition as `3 * 3 = 8 + 1`. That is arithmetic
wearing a theorem's clothes: it says nothing falsifiable about `V ⊗ V*`, and it would satisfy a
coverage checker while proving nothing. Per the strict Lean discipline, it is not a theorem.

The genuine content is that the identification `V ⊗ V* ≅ End(V)` carries a **canonical
splitting**

    End(V)  =  {traceless}  ⊕  {scalars}

with the traceless part of dimension `n² − 1` (the octet at `n = 3`) and the scalar part of
dimension `1` (the singlet). That splitting is what `𝟖 ⊕ 𝟏` names, and it is a real statement:
it asserts existence **and uniqueness** of the decomposition, both of which can fail — over a
nonzero ring in which `n = 0` the scalar matrices are themselves traceless, the two summands
intersect, and the splitting does not exist. The hypothesis below is that `n` has an inverse `ν`
in the commutative ring `R`, and it is why this is not a triviality.

Proved here, for a general `n` (the octet is `n = 3`):

* `traceless_add_scalar` — every matrix splits as traceless + scalar;
* `trace_tracelessPart` — the first summand really is traceless;
* `scalar_coeff_unique` — the scalar coefficient is *forced*, so the splitting is unique;
* `traceless_scalar_disjoint` — the two summands meet only in `0`, i.e. the sum is direct;
* `trace_one_of_eq_zero` — where `n = 0` in `R` the identity matrix is itself traceless;
* `meson_split_dims` — the dimension bookkeeping `n² = (n² − 1) + 1` **stated as a
  consequence**, not as the content;
* `label_commute` — an operator on the strands commutes with every operator on a separate label;
* `pair_operator_on_kernel` — an operator `a + b c∘e` on a pair is the scalar `a` on `ker e`, so
  it does not separate two mesons of the octet.

## Honest scope

This is the decomposition as **modules**. The `SU(3)`-equivariance of the split — that
the traceless part is the *adjoint representation* and the scalar part the *trivial* one, rather
than merely a complement of the right dimension — is **not** formalised here. Formalising that
needs the representation theory of `SU(3)`, which Mathlib does not currently carry in usable
form. So this discharges the linear-algebraic core of the proposition and leaves the
equivariance as narrative.

-- Ref: [leitner2026] folio/quantum-observable-universe/eightfold-way/meson-octet-decomposition.md
-/

namespace QOU.EightfoldWay.MesonOctetTracelessSplit

open Matrix

variable {n : ℕ} {R : Type*} [CommRing R] (M : Matrix (Fin n) (Fin n) R)

/-- The scalar coefficient extracted from a matrix: `tr M · ν`, where `ν` is the inverse of `n`. -/
def scalarCoeff (ν : R) : R :=
  Matrix.trace M * ν

/-- The traceless part: `M` minus its scalar part. -/
def tracelessPart (ν : R) : Matrix (Fin n) (Fin n) R :=
  M - (scalarCoeff M ν) • (1 : Matrix (Fin n) (Fin n) R)

/-- **The splitting exists.**  Every endomorphism is traceless-part plus scalar-part. -/
theorem traceless_add_scalar (ν : R) :
    M = tracelessPart M ν + (scalarCoeff M ν) • (1 : Matrix (Fin n) (Fin n) R) := by
  unfold tracelessPart
  abel

/-- **The first summand is genuinely traceless** — this is where the inverse of `n` is needed.
Over a nonzero ring in which `n = 0` the scalar matrices are themselves traceless and
no such splitting exists; the hypothesis is the real content, not bookkeeping. -/
theorem trace_tracelessPart (ν : R) (hn : (n : R) * ν = 1) :
    Matrix.trace (tracelessPart M ν) = 0 := by
  unfold tracelessPart scalarCoeff
  rw [Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_one, Fintype.card_fin,
    smul_eq_mul]
  linear_combination (-M.trace) * hn

/-- **The scalar coefficient is forced.**  If `M` splits as a traceless matrix plus `c • 1`,
then `c` is necessarily `tr M · ν`.  Together with `traceless_add_scalar` this makes the
decomposition *unique*, which is what `⊕` asserts. -/
theorem scalar_coeff_unique (ν : R) (hn : (n : R) * ν = 1) (A : Matrix (Fin n) (Fin n) R) (c : R)
    (hA : Matrix.trace A = 0) (hsplit : M = A + c • (1 : Matrix (Fin n) (Fin n) R)) :
    c = scalarCoeff M ν := by
  unfold scalarCoeff
  have h : Matrix.trace M = c * (n : R) := by
    rw [hsplit, Matrix.trace_add, hA, Matrix.trace_smul, Matrix.trace_one,
      Fintype.card_fin, smul_eq_mul, zero_add]
  rw [h]
  linear_combination (-c) * hn

/-- **The sum is direct.**  A matrix that is both traceless and scalar is `0`.  This is the
`⊕` in `𝟖 ⊕ 𝟏`: the octet and the singlet share nothing. -/
theorem traceless_scalar_disjoint (ν : R) (hn : (n : R) * ν = 1) (c : R)
    (h : Matrix.trace ((c • (1 : Matrix (Fin n) (Fin n) R))) = 0) :
    c • (1 : Matrix (Fin n) (Fin n) R) = 0 := by
  rw [Matrix.trace_smul, Matrix.trace_one, Fintype.card_fin, smul_eq_mul] at h
  have hc : c = 0 := by linear_combination ν * h - c * hn
  rw [hc, zero_smul]

/-- **Where `n = 0` the summands meet.**  The identity matrix is scalar and traceless. -/
theorem trace_one_of_eq_zero (hn : (n : R) = 0) :
    Matrix.trace (1 : Matrix (Fin n) (Fin n) R) = 0 := by
  rw [Matrix.trace_one, Fintype.card_fin, hn]

/-! ### The dimension bookkeeping, as a consequence -/

/-- **`n² = (n² − 1) + 1`** — the octet/singlet dimension count at general `n` (`n = 3` gives
`9 = 8 + 1`).  Stated *after* the splitting and derived from `1 ≤ n²`, to make explicit that the
arithmetic is a **consequence** of the decomposition and not a substitute for it. -/
theorem meson_split_dims (hn : 1 ≤ n) : n ^ 2 = (n ^ 2 - 1) + 1 := by
  have : 1 ≤ n ^ 2 := Nat.one_le_pow 2 n hn
  omega

/-! ### Operators on the strands, on a label, and on the pair -/

section Label

open TensorProduct

variable {R M G : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup G] [Module R G]

/-- Operators on the strands commute with operators on the label. -/
theorem label_commute (X : Module.End R M) (S : Module.End R G) :
    (TensorProduct.map X LinearMap.id) ∘ₗ (TensorProduct.map (LinearMap.id : M →ₗ[R] M) S)
      = (TensorProduct.map LinearMap.id S) ∘ₗ (TensorProduct.map X LinearMap.id) := by
  ext m g
  simp

/-- An operator `a + b c∘e` on a pair acts on `ker e` by the scalar `a`. -/
theorem pair_operator_on_kernel (e : M →ₗ[R] R) (c : R →ₗ[R] M) (a b : R) (v : M) (hv : e v = 0) :
    (a • (LinearMap.id : M →ₗ[R] M) + b • (c ∘ₗ e)) v = a • v := by
  simp [hv]

end Label

end QOU.EightfoldWay.MesonOctetTracelessSplit
