/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.LinearAlgebra.Dimension.Localization
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.RingTheory.Finiteness.Finsupp
import Mathlib.RingTheory.Finiteness.Prod
import Mathlib.LinearAlgebra.FreeModule.Basic
import QOU.MathlibExt.ConformalEOM

/-!
# Equations of motion as a graded quotient: the rank count

Tier A (`MathlibExt`) staging file; no `QOU.*` physics import and no physical input.
Post-transcription (stage `T3`: ranks of graded pieces). The ring-level part is
`QOU.MathlibExt.ConformalEOM`.

Over any integral domain `K`, for a nonzero weighted-homogeneous `f` of weight `e`:

* `mulMap`, `mulMap_injective`: multiplication by `f` from weight `m` to weight `m + e` is
  injective;
* `mem_range_mulMap_iff`: its range is exactly the multiples of `f` of weight `m + e`, so the
  quotient below is the weight-`(m + e)` piece of `K[σ] ⧸ (f)`;
* `finrank_quotient_add`, `finrank_quotient_add_ncard`: that piece has rank
  `N(m + e) − N(m)`, written additively, with `N` the monomial count;
* `transSq_quotient_count`: for the wave operator, derivatives of a free scalar modulo the
  equation of motion number `N(k + 2) − N(k)` at each Lorentz weight;
* `weyl_quotient_count`: derivatives of a Weyl spinor modulo its equation of motion number
  `N(U) + N(V) − N(A) − N(B)` at each weight.
-/

set_option autoImplicit false

namespace ConformalEOM

open MvPolynomial

variable {K : Type*} [CommRing K] [IsDomain K] {σ : Type*} {M : Type*} [AddCommMonoid M]

/-- Multiplication by a weighted-homogeneous `f` of weight `e`, from weight `m` to `m + e`. -/
noncomputable def mulMap (w : σ → M) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (m : M) :
    weightedHomogeneousSubmodule K w m →ₗ[K] weightedHomogeneousSubmodule K w (m + e) where
  toFun x := ⟨x * f, x.2.mul hf⟩
  map_add' x y := by ext1; simp [add_mul]
  map_smul' c x := by ext1; simp

omit [IsDomain K] in
theorem mulMap_apply (w : σ → M) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (m : M) (x : weightedHomogeneousSubmodule K w m) :
    ((mulMap w hf m x : weightedHomogeneousSubmodule K w (m + e)) : MvPolynomial σ K) =
      x * f := rfl

/-- Multiplication by a nonzero polynomial is injective. -/
theorem mulMap_injective (w : σ → M) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (hf0 : f ≠ 0) (m : M) :
    Function.Injective (mulMap w hf m) := by
  intro x y hxy
  have h : (x : MvPolynomial σ K) * f = y * f := congrArg Subtype.val hxy
  exact Subtype.ext (mul_right_cancel₀ hf0 h)

omit [IsDomain K] in
/-- A weighted piece with a finite monomial fibre is finite-dimensional. -/
theorem finite_of_fibre (w : σ → M) (m : M)
    (hfin : {d : σ →₀ ℕ | Finsupp.weight w d = m}.Finite) :
    Module.Finite K (weightedHomogeneousSubmodule K w m) := by
  let S : Set (σ →₀ ℕ) := {d | Finsupp.weight w d = m}
  haveI : Finite S := hfin.to_subtype
  haveI : Module.Finite K (S →₀ K) := Module.Finite.finsupp
  haveI : Module.Finite K (AddMonoidAlgebra.supported K K S) :=
    Module.Finite.equiv (AddMonoidAlgebra.supportedEquivFinsupp (R := K) (S := K) S).symm
  exact Module.Finite.equiv (R := K) (M := AddMonoidAlgebra.supported K K S) (LinearEquiv.ofEq _ _
    (weightedHomogeneousSubmodule_eq_finsupp_supported (R := K) w m).symm)

omit [IsDomain K] in
/-- A weighted piece is a free module (it is spanned by its monomials). -/
theorem free_of_fibre (w : σ → M) (m : M) :
    Module.Free K (weightedHomogeneousSubmodule K w m) := by
  let S : Set (σ →₀ ℕ) := {d | Finsupp.weight w d = m}
  haveI : Module.Free K (AddMonoidAlgebra.supported K K S) :=
    Module.Free.of_equiv (AddMonoidAlgebra.supportedEquivFinsupp (R := K) (S := K) S).symm
  exact Module.Free.of_equiv (R := K) (M := AddMonoidAlgebra.supported K K S) (LinearEquiv.ofEq _ _
    (weightedHomogeneousSubmodule_eq_finsupp_supported (R := K) w m).symm)

/-- **The `∂`-quotient count.** Modulo `f · (weight m)`, the weight-`(m + e)` piece has rank
`rank(m + e) − rank(m)`. -/
theorem finrank_quotient_add (w : σ → M) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (hf0 : f ≠ 0) (m : M)
    (hfin : {d : σ →₀ ℕ | Finsupp.weight w d = m + e}.Finite) :
    Module.finrank K (weightedHomogeneousSubmodule K w (m + e) ⧸
        LinearMap.range (mulMap w hf m)) +
      Module.finrank K (weightedHomogeneousSubmodule K w m) =
      Module.finrank K (weightedHomogeneousSubmodule K w (m + e)) := by
  haveI := finite_of_fibre (K := K) w (m + e) hfin
  rw [← LinearMap.finrank_range_of_inj (mulMap_injective w hf hf0 m)]
  exact Submodule.finrank_quotient_add_finrank _

/-- The `∂`-quotient count in monomials: rank of the quotient plus the number of weight-`m`
monomials equals the number of weight-`(m + e)` monomials. -/
theorem finrank_quotient_add_ncard (w : σ → M) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (hf0 : f ≠ 0) (m : M)
    (hfin : {d : σ →₀ ℕ | Finsupp.weight w d = m}.Finite)
    (hfin' : {d : σ →₀ ℕ | Finsupp.weight w d = m + e}.Finite) :
    Module.finrank K (weightedHomogeneousSubmodule K w (m + e) ⧸
        LinearMap.range (mulMap w hf m)) +
      {d : σ →₀ ℕ | Finsupp.weight w d = m}.ncard =
      {d : σ →₀ ℕ | Finsupp.weight w d = m + e}.ncard := by
  rw [← WeightedMonomialInvariants.finrank_weightedHomogeneousSubmodule_eq_ncard
      K w m hfin,
    ← WeightedMonomialInvariants.finrank_weightedHomogeneousSubmodule_eq_ncard
      K w (m + e) hfin']
  exact finrank_quotient_add w hf hf0 m hfin'

omit [IsDomain K] in
/-- The weight-`(m + e)` multiples of `f` are exactly `f` times the weight-`m` piece: the
quotient in `finrank_quotient_add` is the weight-`(m + e)` piece of `K[σ] ⧸ (f)`. -/
theorem mem_range_mulMap_iff [IsRightCancelAdd M] (w : σ → M) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (m : M) (g : weightedHomogeneousSubmodule K w (m + e)) :
    g ∈ LinearMap.range (mulMap w hf m) ↔ f ∣ (g : MvPolynomial σ K) := by
  constructor
  · rintro ⟨x, rfl⟩
    exact Dvd.intro_left _ rfl
  · rintro ⟨h, hh⟩
    refine ⟨⟨weightedHomogeneousComponent w m h, weightedHomogeneousComponent_mem w h m⟩, ?_⟩
    apply Subtype.ext
    rw [mulMap_apply, ← weightedHomogeneousComponent_mul_homogeneous w hf m h, mul_comm h f,
      ← hh]
    exact (mem_weightedHomogeneousSubmodule _ _ _ _).1 g.2 |>.weightedHomogeneousComponent_same

/-- **Scalar equation of motion, counted.** At degree `k + 2` and Lorentz weight `(a, b)`,
the derivative monomials modulo `P² · (degree k)` number `N(k + 2) − N(k)`:
`dim (quotient) + N(k, a, b) = N(k + 2, a, b)`, with `N` the monomial count. -/
theorem transSq_quotient_count (k : ℕ) (a b : ℤ) :
    Module.finrank K (weightedHomogeneousSubmodule K wt ((k, (a, b)) + (2, (0, 0))) ⧸
        LinearMap.range (mulMap wt (transSq_isWeightedHomogeneous (K := K)) (k, (a, b)))) +
      {d : Fin 4 →₀ ℕ | Finsupp.weight wt d = (k, (a, b))}.ncard =
      {d : Fin 4 →₀ ℕ | Finsupp.weight wt d = (k, (a, b)) + (2, (0, 0))}.ncard :=
  finrank_quotient_add_ncard wt transSq_isWeightedHomogeneous transSq_ne_zero _
    (wt_fibre_finite _) (wt_fibre_finite _)


/-! ### The Weyl operator, counted -/

/-- Rank-nullity for an injective map: the quotient of the target by the image has rank
`rank(target) − rank(source)`. -/
theorem finrank_quotient_range_add {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W]
    [Module K W] [Module.Finite K W] (f : V →ₗ[K] W) (hf : Function.Injective f) :
    Module.finrank K (W ⧸ LinearMap.range f) + Module.finrank K V = Module.finrank K W := by
  rw [← LinearMap.finrank_range_of_inj hf]
  exact Submodule.finrank_quotient_add_finrank _

omit [IsDomain K] in
theorem isWeightedHomogeneous_cast {w : σ → M} {p : MvPolynomial σ K} {m m' : M}
    (h : IsWeightedHomogeneous w p m) (e : m = m') : IsWeightedHomogeneous w p m' := e ▸ h

/-- Weights of the two left-handed spinor components and of the two right-handed images. -/
def wA (k : ℕ) (x y : ℤ) : ℕ × (ℤ × ℤ) := (k, (x, y))
/-- Weight of the second spinor component. -/
def wB (k : ℕ) (x y : ℤ) : ℕ × (ℤ × ℤ) := (k, (x + 2, y))
/-- Weight of the first image component. -/
def wU (k : ℕ) (x y : ℤ) : ℕ × (ℤ × ℤ) := (k + 1, (x + 1, y + 1))
/-- Weight of the second image component. -/
def wV (k : ℕ) (x y : ℤ) : ℕ × (ℤ × ℤ) := (k + 1, (x + 1, y - 1))

omit [IsDomain K] in
theorem weyl_fst_mem (k : ℕ) (x y : ℤ) {a b : MvPolynomial (Fin 4) K}
    (ha : IsWeightedHomogeneous wt a (wA k x y)) (hb : IsWeightedHomogeneous wt b (wB k x y)) :
    IsWeightedHomogeneous wt (X 0 * a + X 2 * b) (wU k x y) := by
  refine IsWeightedHomogeneous.add ?_ ?_
  · exact isWeightedHomogeneous_cast ((isWeightedHomogeneous_X K wt 0).mul ha)
      (Prod.ext (by simp [wt, wA, wU]; omega)
        (Prod.ext (by simp [wt, lorentz, wA, wU]; omega)
          (by simp [wt, lorentz, wA, wU]; omega)))
  · exact isWeightedHomogeneous_cast ((isWeightedHomogeneous_X K wt 2).mul hb)
      (Prod.ext (by simp [wt, wB, wU]; omega)
        (Prod.ext (by simp [wt, lorentz, wB, wU]; omega)
          (by simp [wt, lorentz, wB, wU]; omega)))

omit [IsDomain K] in
theorem weyl_snd_mem (k : ℕ) (x y : ℤ) {a b : MvPolynomial (Fin 4) K}
    (ha : IsWeightedHomogeneous wt a (wA k x y)) (hb : IsWeightedHomogeneous wt b (wB k x y)) :
    IsWeightedHomogeneous wt (X 1 * a + X 3 * b) (wV k x y) := by
  refine IsWeightedHomogeneous.add ?_ ?_
  · exact isWeightedHomogeneous_cast ((isWeightedHomogeneous_X K wt 1).mul ha)
      (Prod.ext (by simp [wt, wA, wV]; omega)
        (Prod.ext (by simp [wt, lorentz, wA, wV]; omega)
          (by simp [wt, lorentz, wA, wV]; omega)))
  · exact isWeightedHomogeneous_cast ((isWeightedHomogeneous_X K wt 3).mul hb)
      (Prod.ext (by simp [wt, wB, wV]; omega)
        (Prod.ext (by simp [wt, lorentz, wB, wV]; omega)
          (by simp [wt, lorentz, wB, wV]; omega)))

/-- The Weyl operator between weighted pieces. -/
noncomputable def weylMap (k : ℕ) (x y : ℤ) :
    (weightedHomogeneousSubmodule K wt (wA k x y) × weightedHomogeneousSubmodule K wt (wB k x y))
      →ₗ[K]
    (weightedHomogeneousSubmodule K wt (wU k x y) × weightedHomogeneousSubmodule K wt (wV k x y))
    where
  toFun p :=
    (⟨X 0 * (p.1 : MvPolynomial (Fin 4) K) + X 2 * (p.2 : MvPolynomial (Fin 4) K),
      weyl_fst_mem k x y p.1.2 p.2.2⟩,
    ⟨X 1 * (p.1 : MvPolynomial (Fin 4) K) + X 3 * (p.2 : MvPolynomial (Fin 4) K),
      weyl_snd_mem k x y p.1.2 p.2.2⟩)
  map_add' p q := by
    refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_) <;>
      simp only [Prod.fst_add, Prod.snd_add, Submodule.coe_add, Prod.mk_add_mk] <;> ring
  map_smul' c p := by
    refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_) <;>
      simp only [Prod.smul_fst, Prod.smul_snd, Submodule.coe_smul, RingHom.id_apply,
        Prod.smul_mk, smul_eq_C_mul] <;> ring

theorem weylMap_injective (k : ℕ) (x y : ℤ) : Function.Injective (weylMap (K := K) k x y) := by
  intro p q h
  have h1 := congrArg (fun r => (r.1 : MvPolynomial (Fin 4) K)) h
  have h2 := congrArg (fun r => (r.2 : MvPolynomial (Fin 4) K)) h
  have hw : weyl (p.1 : MvPolynomial (Fin 4) K) p.2 = weyl q.1 q.2 := Prod.ext h1 h2
  obtain ⟨e1, e2⟩ := weyl_injective hw
  exact Prod.ext (Subtype.ext e1) (Subtype.ext e2)

/-- **Weyl-fermion equation of motion, counted.** At each weight, the derivatives of a
right-handed spinor modulo the derivatives of its equation of motion `σ·P χ̄ = 0` have rank
`N(U) + N(V) − N(A) − N(B)`, written additively (`U, V` the spinor components, `A, B` the
relation components). The left-handed spinor is the mirror case. -/
theorem weyl_quotient_count (k : ℕ) (x y : ℤ) :
    Module.finrank K ((weightedHomogeneousSubmodule K wt (wU k x y) ×
        weightedHomogeneousSubmodule K wt (wV k x y)) ⧸ LinearMap.range (weylMap (K := K) k x y)) +
      ({d : Fin 4 →₀ ℕ | Finsupp.weight wt d = wA k x y}.ncard +
        {d : Fin 4 →₀ ℕ | Finsupp.weight wt d = wB k x y}.ncard) =
      {d : Fin 4 →₀ ℕ | Finsupp.weight wt d = wU k x y}.ncard +
        {d : Fin 4 →₀ ℕ | Finsupp.weight wt d = wV k x y}.ncard := by
  haveI := finite_of_fibre (K := K) wt (wA k x y) (wt_fibre_finite _)
  haveI := finite_of_fibre (K := K) wt (wB k x y) (wt_fibre_finite _)
  haveI := finite_of_fibre (K := K) wt (wU k x y) (wt_fibre_finite _)
  haveI := finite_of_fibre (K := K) wt (wV k x y) (wt_fibre_finite _)
  haveI := free_of_fibre (K := K) wt (wA k x y)
  haveI := free_of_fibre (K := K) wt (wB k x y)
  haveI := free_of_fibre (K := K) wt (wU k x y)
  haveI := free_of_fibre (K := K) wt (wV k x y)
  have h := finrank_quotient_range_add _ (weylMap_injective (K := K) k x y)
  rw [Module.finrank_prod, Module.finrank_prod] at h
  simp only [WeightedMonomialInvariants.finrank_weightedHomogeneousSubmodule_eq_ncard
    K wt _ (wt_fibre_finite _)] at h
  exact h

/-! ### The field-strength operator, counted

Weights at total `(k, x, y)`: field components `F₁₁, F₁₂, F₂₂` at `wE₁₁, wE₁₂, wE₂₂`
(degree `k + 2`), relation components `r₁₁, r₁₂, r₂₁, r₂₂` at degree `k + 1`, and the
divergence syzygy at `wS = (k, (x, y))`. -/

/-- Weight of the field component `F₁₁`. -/
def wE₁₁ (k : ℕ) (x y : ℤ) : ℕ × (ℤ × ℤ) := (k + 2, (x + 2, y))
/-- Weight of the field component `F₁₂`. -/
def wE₁₂ (k : ℕ) (x y : ℤ) : ℕ × (ℤ × ℤ) := (k + 2, (x, y))
/-- Weight of the field component `F₂₂`. -/
def wE₂₂ (k : ℕ) (x y : ℤ) : ℕ × (ℤ × ℤ) := (k + 2, (x - 2, y))
/-- Weight of the relation component `r₁₁`. -/
def wR₁₁ (k : ℕ) (x y : ℤ) : ℕ × (ℤ × ℤ) := (k + 1, (x + 1, y - 1))
/-- Weight of the relation component `r₁₂`. -/
def wR₁₂ (k : ℕ) (x y : ℤ) : ℕ × (ℤ × ℤ) := (k + 1, (x + 1, y + 1))
/-- Weight of the relation component `r₂₁`. -/
def wR₂₁ (k : ℕ) (x y : ℤ) : ℕ × (ℤ × ℤ) := (k + 1, (x - 1, y - 1))
/-- Weight of the relation component `r₂₂`. -/
def wR₂₂ (k : ℕ) (x y : ℤ) : ℕ × (ℤ × ℤ) := (k + 1, (x - 1, y + 1))
/-- Weight of the divergence syzygy. -/
def wS (k : ℕ) (x y : ℤ) : ℕ × (ℤ × ℤ) := (k, (x, y))

omit [IsDomain K] in
/-- Multiplying by a momentum variable shifts the weight by `wt i`. -/
theorem X_mul_mem (i : Fin 4) {p : MvPolynomial (Fin 4) K} {m m' : ℕ × (ℤ × ℤ)}
    (h : IsWeightedHomogeneous wt p m) (e : wt i + m = m') :
    IsWeightedHomogeneous wt (X i * p) m' :=
  isWeightedHomogeneous_cast ((isWeightedHomogeneous_X K wt i).mul h) e

omit [IsDomain K] in
theorem isWeightedHomogeneous_neg {w : σ → M} {p : MvPolynomial σ K} {m : M}
    (h : IsWeightedHomogeneous w p m) : IsWeightedHomogeneous w (-p) m :=
  fun d hd => h (by simpa [coeff_neg] using hd)

/-- Close a weight equation `wt i + w = w'` between the weights above. -/
local macro "wt_eq" : tactic =>
  `(tactic| (refine Prod.ext ?_ (Prod.ext ?_ ?_) <;>
    simp [wt, lorentz, wE₁₁, wE₁₂, wE₂₂, wR₁₁, wR₁₂, wR₂₁, wR₂₂, wS] <;> omega))

/-- Shorthand for a weighted piece of the momentum ring. -/
local notation "Pc" m => weightedHomogeneousSubmodule K wt m

/-- The field-strength relation map between weighted pieces. -/
noncomputable def maxwellMap (k : ℕ) (x y : ℤ) :
    (((Pc wR₁₁ k x y) × (Pc wR₁₂ k x y)) × ((Pc wR₂₁ k x y) × (Pc wR₂₂ k x y))) →ₗ[K]
      ((Pc wE₁₁ k x y) × (Pc wE₁₂ k x y) × (Pc wE₂₂ k x y)) where
  toFun r :=
    (⟨X 0 * (r.1.1 : MvPolynomial (Fin 4) K) + X 1 * (r.1.2 : MvPolynomial (Fin 4) K),
      (X_mul_mem 0 r.1.1.2 (by wt_eq)).add (X_mul_mem 1 r.1.2.2 (by wt_eq))⟩,
     ⟨X 2 * (r.1.1 : MvPolynomial (Fin 4) K) + X 3 * (r.1.2 : MvPolynomial (Fin 4) K) +
        X 0 * (r.2.1 : MvPolynomial (Fin 4) K) + X 1 * (r.2.2 : MvPolynomial (Fin 4) K),
      (((X_mul_mem 2 r.1.1.2 (by wt_eq)).add (X_mul_mem 3 r.1.2.2 (by wt_eq))).add
        (X_mul_mem 0 r.2.1.2 (by wt_eq))).add (X_mul_mem 1 r.2.2.2 (by wt_eq))⟩,
     ⟨X 2 * (r.2.1 : MvPolynomial (Fin 4) K) + X 3 * (r.2.2 : MvPolynomial (Fin 4) K),
      (X_mul_mem 2 r.2.1.2 (by wt_eq)).add (X_mul_mem 3 r.2.2.2 (by wt_eq))⟩)
  map_add' r r' := by
    refine Prod.ext (Subtype.ext ?_) (Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)) <;>
      simp only [Prod.fst_add, Prod.snd_add, Submodule.coe_add, Prod.mk_add_mk] <;> ring
  map_smul' c r := by
    refine Prod.ext (Subtype.ext ?_) (Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)) <;>
      simp only [Prod.smul_fst, Prod.smul_snd, Submodule.coe_smul, RingHom.id_apply,
        Prod.smul_mk, smul_eq_C_mul] <;> ring

/-- The divergence syzygy between weighted pieces. -/
noncomputable def maxwellSyzMap (k : ℕ) (x y : ℤ) :
    (Pc wS k x y) →ₗ[K]
      (((Pc wR₁₁ k x y) × (Pc wR₁₂ k x y)) × ((Pc wR₂₁ k x y) × (Pc wR₂₂ k x y))) where
  toFun s :=
    ((⟨X 1 * (s : MvPolynomial (Fin 4) K), X_mul_mem 1 s.2 (by wt_eq)⟩,
      ⟨-(X 0 * (s : MvPolynomial (Fin 4) K)),
        isWeightedHomogeneous_neg (X_mul_mem 0 s.2 (m' := wR₁₂ k x y) (by wt_eq))⟩),
     (⟨X 3 * (s : MvPolynomial (Fin 4) K), X_mul_mem 3 s.2 (by wt_eq)⟩,
      ⟨-(X 2 * (s : MvPolynomial (Fin 4) K)),
        isWeightedHomogeneous_neg (X_mul_mem 2 s.2 (m' := wR₂₂ k x y) (by wt_eq))⟩))
  map_add' s s' := by
    refine Prod.ext (Prod.ext (Subtype.ext ?_) (Subtype.ext ?_))
      (Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)) <;>
      simp only [Submodule.coe_add, Prod.fst_add, Prod.snd_add] <;> ring
  map_smul' c s := by
    refine Prod.ext (Prod.ext (Subtype.ext ?_) (Subtype.ext ?_))
      (Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)) <;>
      simp only [Submodule.coe_smul, RingHom.id_apply, Prod.smul_fst, Prod.smul_snd,
        smul_eq_C_mul] <;> ring

theorem maxwellSyzMap_injective (k : ℕ) (x y : ℤ) :
    Function.Injective (maxwellSyzMap (K := K) k x y) := by
  intro s s' h
  have h1 := congrArg (fun r => (r.1.1 : MvPolynomial (Fin 4) K)) h
  exact Subtype.ext (mul_left_cancel₀ (X_ne_zero 1) h1)

/-- Exactness on weighted pieces: the kernel of the relation map is the divergence syzygy. -/
theorem ker_maxwellMap (k : ℕ) (x y : ℤ) :
    LinearMap.ker (maxwellMap (K := K) k x y) = LinearMap.range (maxwellSyzMap k x y) := by
  ext r
  rw [LinearMap.mem_ker, LinearMap.mem_range]
  constructor
  · intro h
    have h0 : maxwell (r.1.1 : MvPolynomial (Fin 4) K) r.1.2 r.2.1 r.2.2 = 0 := by
      have e1 := congrArg (fun r => (r.1 : MvPolynomial (Fin 4) K)) h
      have e2 := congrArg (fun r => (r.2.1 : MvPolynomial (Fin 4) K)) h
      have e3 := congrArg (fun r => (r.2.2 : MvPolynomial (Fin 4) K)) h
      exact Prod.ext e1 (Prod.ext e2 e3)
    obtain ⟨s, h11, h12, h21, h22⟩ := maxwell_eq_zero_iff.1 h0
    -- the cofactor `s` is homogeneous of weight `wS`
    obtain ⟨t, ht, hts⟩ := exists_homogeneous_cofactor wt (isWeightedHomogeneous_X K wt 1)
      (wS k x y) (isWeightedHomogeneous_cast r.1.1.2 (by wt_eq)) ⟨s, h11⟩
    have hst : s = t := mul_left_cancel₀ (X_ne_zero 1) (by rw [← h11, hts, mul_comm])
    subst hst
    refine ⟨⟨s, ht⟩, ?_⟩
    exact Prod.ext (Prod.ext (Subtype.ext h11.symm) (Subtype.ext h12.symm))
      (Prod.ext (Subtype.ext h21.symm) (Subtype.ext h22.symm))
  · rintro ⟨s, rfl⟩
    have h0 := maxwell_syz (s : MvPolynomial (Fin 4) K)
    simp only [maxwell, Prod.mk_eq_zero] at h0
    exact Prod.ext (Subtype.ext h0.1) (Prod.ext (Subtype.ext h0.2.1) (Subtype.ext h0.2.2))

/-- **Field-strength equation of motion, counted.** At each weight, the derivatives of a
self-dual field strength modulo the derivatives of Maxwell's equation and the Bianchi identity
have rank `N(E) − N(R) + N(S)`, written additively: the three field components, minus the four
relation components, plus the one divergence syzygy.  This is the alternating sum of the
conformal character of the `(1, 0)` field; the anti-self-dual case is the mirror. -/
theorem maxwell_quotient_count (k : ℕ) (x y : ℤ) :
    Module.finrank K (((Pc wE₁₁ k x y) × (Pc wE₁₂ k x y) × (Pc wE₂₂ k x y)) ⧸
        LinearMap.range (maxwellMap (K := K) k x y)) +
      (({d : Fin 4 →₀ ℕ | Finsupp.weight wt d = wR₁₁ k x y}.ncard +
          {d : Fin 4 →₀ ℕ | Finsupp.weight wt d = wR₁₂ k x y}.ncard) +
        ({d : Fin 4 →₀ ℕ | Finsupp.weight wt d = wR₂₁ k x y}.ncard +
          {d : Fin 4 →₀ ℕ | Finsupp.weight wt d = wR₂₂ k x y}.ncard)) =
      ({d : Fin 4 →₀ ℕ | Finsupp.weight wt d = wE₁₁ k x y}.ncard +
        ({d : Fin 4 →₀ ℕ | Finsupp.weight wt d = wE₁₂ k x y}.ncard +
          {d : Fin 4 →₀ ℕ | Finsupp.weight wt d = wE₂₂ k x y}.ncard)) +
      {d : Fin 4 →₀ ℕ | Finsupp.weight wt d = wS k x y}.ncard := by
  haveI := finite_of_fibre (K := K) wt (wE₁₁ k x y) (wt_fibre_finite _)
  haveI := finite_of_fibre (K := K) wt (wE₁₂ k x y) (wt_fibre_finite _)
  haveI := finite_of_fibre (K := K) wt (wE₂₂ k x y) (wt_fibre_finite _)
  haveI := finite_of_fibre (K := K) wt (wR₁₁ k x y) (wt_fibre_finite _)
  haveI := finite_of_fibre (K := K) wt (wR₁₂ k x y) (wt_fibre_finite _)
  haveI := finite_of_fibre (K := K) wt (wR₂₁ k x y) (wt_fibre_finite _)
  haveI := finite_of_fibre (K := K) wt (wR₂₂ k x y) (wt_fibre_finite _)
  haveI := finite_of_fibre (K := K) wt (wS k x y) (wt_fibre_finite _)
  haveI := free_of_fibre (K := K) wt (wE₁₁ k x y)
  haveI := free_of_fibre (K := K) wt (wE₁₂ k x y)
  haveI := free_of_fibre (K := K) wt (wE₂₂ k x y)
  haveI := free_of_fibre (K := K) wt (wR₁₁ k x y)
  haveI := free_of_fibre (K := K) wt (wR₁₂ k x y)
  haveI := free_of_fibre (K := K) wt (wR₂₁ k x y)
  haveI := free_of_fibre (K := K) wt (wR₂₂ k x y)
  haveI := free_of_fibre (K := K) wt (wS k x y)
  have hq := Submodule.finrank_quotient_add_finrank (LinearMap.range (maxwellMap (K := K) k x y))
  have hrn := Submodule.finrank_quotient_add_finrank (LinearMap.ker (maxwellMap (K := K) k x y))
  rw [(LinearMap.quotKerEquivRange (maxwellMap (K := K) k x y)).finrank_eq] at hrn
  have hk : Module.finrank K (LinearMap.ker (maxwellMap (K := K) k x y)) =
      Module.finrank K (Pc wS k x y) := by
    rw [ker_maxwellMap, LinearMap.finrank_range_of_inj (maxwellSyzMap_injective k x y)]
  simp only [Module.finrank_prod] at hq hrn
  simp only [WeightedMonomialInvariants.finrank_weightedHomogeneousSubmodule_eq_ncard
    K wt _ (wt_fibre_finite _)] at hq hrn hk
  omega

/-! ### Integration by parts: one regular element, counted

Integration by parts removes total derivatives, which is the quotient by the ideal generated by
the four total momenta.  When those form a regular sequence, the count of the quotient is the
alternating (Koszul) sum, the factor `1/P = ∏ (1 − Pᵢ)` of Henning–Lu–Melia–Murayama.  The step
that makes this work is one regular element: if `f` is homogeneous of weight `e` and a
nonzerodivisor modulo a homogeneous ideal `J`, then adding `f` to `J` lowers the weight-`(m + e)`
codimension by the weight-`m` codimension. -/

/-- An ideal is weighted-homogeneous if it contains every weighted component of its elements. -/
def IsWeightedHomogeneousIdeal (w : σ → M) (J : Ideal (MvPolynomial σ K)) : Prop :=
  ∀ j ∈ J, ∀ m, weightedHomogeneousComponent w m j ∈ J

/-- The weight-`m` piece of an ideal, as a `K`-submodule. -/
noncomputable def idealPiece (w : σ → M) (J : Ideal (MvPolynomial σ K)) (m : M) :
    Submodule K (MvPolynomial σ K) :=
  J.restrictScalars K ⊓ weightedHomogeneousSubmodule K w m

omit [IsDomain K] in
theorem mem_idealPiece {w : σ → M} {J : Ideal (MvPolynomial σ K)} {m : M}
    {g : MvPolynomial σ K} :
    g ∈ idealPiece w J m ↔ g ∈ J ∧ IsWeightedHomogeneous w g m := by
  simp only [idealPiece, Submodule.mem_inf, Submodule.restrictScalars_mem,
    mem_weightedHomogeneousSubmodule]

omit [IsDomain K] in
/-- The weight-`(m + e)` piece of `J + (f)` is the piece of `J` plus `f` times weight `m`. -/
theorem idealPiece_sup_span [IsRightCancelAdd M] (w : σ → M) {J : Ideal (MvPolynomial σ K)}
    (hJ : IsWeightedHomogeneousIdeal w J) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (m : M) :
    idealPiece w (J ⊔ Ideal.span {f}) (m + e) =
      idealPiece w J (m + e) ⊔
        (weightedHomogeneousSubmodule K w m).map (LinearMap.mulRight K f) := by
  ext g
  rw [mem_idealPiece]
  constructor
  · rintro ⟨hg, hgw⟩
    obtain ⟨j, hj, z, hz, rfl⟩ := Submodule.mem_sup.1 hg
    obtain ⟨a, rfl⟩ := Ideal.mem_span_singleton'.1 hz
    refine Submodule.mem_sup.2 ⟨weightedHomogeneousComponent w (m + e) j,
      mem_idealPiece.2 ⟨hJ j hj _, weightedHomogeneousComponent_isWeightedHomogeneous _ _⟩,
      weightedHomogeneousComponent w m a * f,
      ⟨weightedHomogeneousComponent w m a,
        weightedHomogeneousComponent_isWeightedHomogeneous _ _, rfl⟩, ?_⟩
    rw [← weightedHomogeneousComponent_mul_homogeneous w hf m a, ← map_add]
    exact hgw.weightedHomogeneousComponent_same
  · intro hg
    obtain ⟨y, hy, z, ⟨a, ha, rfl⟩, rfl⟩ := Submodule.mem_sup.1 hg
    obtain ⟨hyJ, hyw⟩ := mem_idealPiece.1 hy
    refine ⟨Submodule.add_mem _ (Submodule.mem_sup_left hyJ)
      (Submodule.mem_sup_right (Ideal.mem_span_singleton'.2 ⟨a, rfl⟩)), hyw.add ?_⟩
    exact (mem_weightedHomogeneousSubmodule _ _ _ _).1 ha |>.mul hf

omit [IsDomain K] in
/-- If `f` is a nonzerodivisor modulo `J`, the overlap of the piece of `J` with `f` times
weight `m` is `f` times the weight-`m` piece of `J`. -/
theorem idealPiece_inf_map {w : σ → M} [IsRightCancelAdd M] {J : Ideal (MvPolynomial σ K)}
    {f : MvPolynomial σ K} {e : M} (hf : IsWeightedHomogeneous w f e)
    (hreg : ∀ h, h * f ∈ J → h ∈ J) (m : M) :
    idealPiece w J (m + e) ⊓ (weightedHomogeneousSubmodule K w m).map (LinearMap.mulRight K f) =
      (idealPiece w J m).map (LinearMap.mulRight K f) := by
  ext g
  rw [Submodule.mem_inf]
  constructor
  · rintro ⟨hg, ⟨a, ha, rfl⟩⟩
    exact ⟨a, mem_idealPiece.2 ⟨hreg a (mem_idealPiece.1 hg).1,
      (mem_weightedHomogeneousSubmodule _ _ _ _).1 ha⟩, rfl⟩
  · rintro ⟨a, ha, rfl⟩
    obtain ⟨haJ, haw⟩ := mem_idealPiece.1 ha
    exact ⟨mem_idealPiece.2 ⟨J.mul_mem_right f haJ, haw.mul hf⟩,
      ⟨a, (mem_weightedHomogeneousSubmodule _ _ _ _).2 haw, rfl⟩⟩

theorem mulRight_injective {f : MvPolynomial σ K} (hf0 : f ≠ 0) :
    Function.Injective (LinearMap.mulRight K f) :=
  fun _ _ h => mul_right_cancel₀ hf0 h

/-- **One regular element, counted.** If `f` is homogeneous of weight `e`, nonzero, and a
nonzerodivisor modulo the homogeneous ideal `J`, then at weight `m + e`
`rank (J + (f))ₘ₊ₑ + rank Jₘ = rank Jₘ₊ₑ + rank Pₘ`, that is, the codimension of `J + (f)` at
`m + e` is the codimension of `J` at `m + e` minus the codimension of `J` at `m`.  Iterated
over a regular sequence this is the alternating Koszul count. -/
theorem rank_idealPiece_sup_span [IsRightCancelAdd M] (w : σ → M) {J : Ideal (MvPolynomial σ K)}
    (hJ : IsWeightedHomogeneousIdeal w J) {f : MvPolynomial σ K} {e : M}
    (hf : IsWeightedHomogeneous w f e) (hf0 : f ≠ 0) (hreg : ∀ h, h * f ∈ J → h ∈ J) (m : M) :
    Module.rank K (idealPiece w (J ⊔ Ideal.span {f}) (m + e)) +
        Module.rank K (idealPiece w J m) =
      Module.rank K (idealPiece w J (m + e)) + Module.rank K (weightedHomogeneousSubmodule K w m) := by
  have h := Submodule.rank_sup_add_rank_inf_eq (idealPiece w J (m + e))
    ((weightedHomogeneousSubmodule K w m).map (LinearMap.mulRight K f))
  rw [← idealPiece_sup_span w hJ hf m, idealPiece_inf_map hf hreg m,
    ← (Submodule.equivMapOfInjective _ (mulRight_injective hf0) _).rank_eq,
    ← (Submodule.equivMapOfInjective _ (mulRight_injective hf0) _).rank_eq] at h
  exact h

omit [IsDomain K] in
/-- Adding a homogeneous `f` keeps the ideal homogeneous. -/
theorem isWeightedHomogeneousIdeal_sup_span [IsRightCancelAdd M] (w : σ → M)
    {J : Ideal (MvPolynomial σ K)} (hJ : IsWeightedHomogeneousIdeal w J) {f : MvPolynomial σ K}
    {e : M} (hf : IsWeightedHomogeneous w f e) :
    IsWeightedHomogeneousIdeal w (J ⊔ Ideal.span {f}) := by
  intro g hg n
  obtain ⟨j, hj, z, hz, rfl⟩ := Submodule.mem_sup.1 hg
  obtain ⟨a, rfl⟩ := Ideal.mem_span_singleton'.1 hz
  rw [map_add]
  refine Submodule.add_mem _ (Submodule.mem_sup_left (hJ j hj n)) ?_
  by_cases hn : ∃ m, m + e = n
  · obtain ⟨m, rfl⟩ := hn
    rw [weightedHomogeneousComponent_mul_homogeneous w hf m a]
    exact Submodule.mem_sup_right (Ideal.mem_span_singleton'.2 ⟨_, rfl⟩)
  · push_neg at hn
    rw [weightedHomogeneousComponent_mul_of_ne w hf hn a]
    exact Submodule.zero_mem _

/-! ### Integration by parts: a regular sequence, counted

Over a weight group, write `codim J n = N(n) − rank Jₙ` for the dimension of the weight-`n` part
of the quotient by `J`.  One regular element of weight `e` applies `c ↦ c − c(· − e)` to the
codimension; a regular sequence applies the product of these, which is `∏ (1 − Pᵢ)` acting on
the Hilbert series. -/

section RegularSequence

variable {G : Type*} [AddCommGroup G]

/-- The codimension of `J` at weight `n`: `N(n) − rank Jₙ`, as an integer. -/
noncomputable def codim (w : σ → G) (J : Ideal (MvPolynomial σ K)) (n : G) : ℤ :=
  (Module.finrank K (weightedHomogeneousSubmodule K w n) : ℤ) -
    Module.finrank K (idealPiece w J n)

/-- One Koszul step: the codimension function `c` becomes `n ↦ c n − c (n − e)`. -/
def koszulStep (e : G) (c : G → ℤ) : G → ℤ := fun n => c n - c (n - e)

/-- The ideal generated by `J` and a list of polynomials, added left to right. -/
noncomputable def seqIdeal (J : Ideal (MvPolynomial σ K)) :
    List (MvPolynomial σ K × G) → Ideal (MvPolynomial σ K)
  | [] => J
  | p :: l => seqIdeal (J ⊔ Ideal.span {p.1}) l

/-- A list of nonzero homogeneous polynomials, each a nonzerodivisor modulo the ideal generated
by `J` and its predecessors. -/
def IsRegularSeq (w : σ → G) (J : Ideal (MvPolynomial σ K)) :
    List (MvPolynomial σ K × G) → Prop
  | [] => True
  | p :: l => IsWeightedHomogeneous w p.1 p.2 ∧ p.1 ≠ 0 ∧ (∀ h, h * p.1 ∈ J → h ∈ J) ∧
      IsRegularSeq w (J ⊔ Ideal.span {p.1}) l

theorem codim_sup_span (w : σ → G) (hfin : ∀ n : G, {d : σ →₀ ℕ | Finsupp.weight w d = n}.Finite)
    {J : Ideal (MvPolynomial σ K)} (hJ : IsWeightedHomogeneousIdeal w J) {f : MvPolynomial σ K}
    {e : G} (hf : IsWeightedHomogeneous w f e) (hf0 : f ≠ 0) (hreg : ∀ h, h * f ∈ J → h ∈ J) :
    codim w (J ⊔ Ideal.span {f}) = koszulStep e (codim w J) := by
  funext n
  have h := rank_idealPiece_sup_span w hJ hf hf0 hreg (n - e)
  rw [sub_add_cancel] at h
  have hP : ∀ m, Module.rank K (weightedHomogeneousSubmodule K w m) < Cardinal.aleph0 := by
    intro m
    haveI := finite_of_fibre (K := K) w m (hfin m)
    exact Module.rank_lt_aleph0 _ _
  have hI : ∀ (I : Ideal (MvPolynomial σ K)) m,
      Module.rank K (idealPiece w I m) < Cardinal.aleph0 :=
    fun I m => (Submodule.rank_mono inf_le_right).trans_lt (hP m)
  have h' := congrArg Cardinal.toNat h
  rw [Cardinal.toNat_add (hI _ _) (hI _ _), Cardinal.toNat_add (hI _ _) (hP _)] at h'
  simp only [codim, koszulStep, Module.finrank]
  omega

/-- **Integration by parts, counted.** For a regular sequence of homogeneous polynomials, the
codimension of the ideal they generate (over a homogeneous `J`) is obtained from that of `J` by
one Koszul step per element: the alternating sum `∏ (1 − Pᵢ)`. -/
theorem codim_seqIdeal (w : σ → G)
    (hfin : ∀ n : G, {d : σ →₀ ℕ | Finsupp.weight w d = n}.Finite) :
    ∀ (l : List (MvPolynomial σ K × G)) {J : Ideal (MvPolynomial σ K)},
      IsWeightedHomogeneousIdeal w J → IsRegularSeq w J l →
      codim w (seqIdeal J l) = l.foldl (fun c p => koszulStep p.2 c) (codim w J)
  | [], _, _, _ => rfl
  | p :: l, J, hJ, ⟨hf, hf0, hreg, hl⟩ => by
    rw [seqIdeal, List.foldl_cons,
      codim_seqIdeal w hfin l (isWeightedHomogeneousIdeal_sup_span w hJ hf) hl,
      codim_sup_span w hfin hJ hf hf0 hreg]

end RegularSequence

end ConformalEOM
