import FothLeitner2003.SchoutenLie
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Real.Basic

/-!
# The bracket `[κ, κ]` of the Bruhat 4-vector field of [fothleitner2003, §4, §5]

`κ = Λ^ℓ - Λ^r` on `Sp(n)`, where `Λ = Σ_{p<q} ω_{pq}` and `ω_{pq}` is the volume element of the
quaternionic line `V_{pq}` of `𝔰𝔭_n`. Everything is translated to the identity from the right:

* `kappaR g = Ad_g Λ - Λ` is `κ(g)`;
* `kappaBracketR g = Ad_g [Λ, Λ] - [Λ, Λ]` is `[κ, κ](g)`. This uses the standard facts
  `[P^ℓ, Q^ℓ] = [P, Q]^ℓ`, `[P^r, Q^r] = -[P, Q]^r`, `[P^ℓ, Q^r] = 0` for invariant multivector
  fields on a Lie group; the bracket on the right is the algebraic Schouten bracket of
  `FothLeitner2003.SchoutenLie`;
* the tangent space of `Σ\Sp(n)` at `Σ g` is `𝔰𝔭_n / 𝔰`, and `alephBracket g`, the image of
  `kappaBracketR g`, is `[ℵ, ℵ](Σ g)`.

The matrices are over `ℍ[K]`, `K` any commutative ring; `⋀ 𝔰𝔭_n` is taken inside
`⋀ 𝔤𝔩_n(ℍ[K])`.

* `prop_4_1`: Proposition 4.1. `[κ, κ] = 0` for `n = 2` since every term of `[ω, ω]` has six
  factors from the four-dimensional `V_{12}`. (The paper's reason, `⋀⁷ χ(Sp(2)) = 0`, does not
  apply: `dim Sp(2) = 10`.)
* `map_Ad_Lam`, `prop_5_1_corrected`: `Λ` is `Σ`-invariant for every `n`, so `κ` descends and `ℵ`
  is `Σ`-invariant.
* `kappaBracketR_w`, `alephBracket_w_ne_zero`: for `n = 3`, at the permutation matrix `w` of
  `(1 2)`, `[κ, κ](w) = -4([ω₁₂, ω₁₃] + [ω₁₂, ω₂₃])`, which is not zero modulo `𝔰`.

The erratum pairs for Proposition 5.1 (E5.4) and Lemma 5.5 (E5.2), for every `n`, are in
`FothLeitner2003.BruhatQuatrissonBlocks`.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §4, §5.
-/

namespace FothLeitner2003.BruhatQuatrisson

open ExteriorAlgebra Quaternion
open Matrix hiding map

variable {K : Type*} [CommRing K]

/-- Quaternionic matrices. -/
abbrev Mat (K : Type*) [CommRing K] (n : ℕ) := Matrix (Fin n) (Fin n) ℍ[K]

/-- `u ↦ u` at `(p,q)`, `-ū` at `(q,p)`. -/
def E {n : ℕ} (p q : Fin n) : ℍ[K] →ₗ[K] Mat K n where
  toFun u := single p q u - single q p (star u)
  map_add' u v := by simp only [star_add, single_add]; abel
  map_smul' r u := by simp only [Quaternion.star_smul, smul_sub, smul_single, RingHom.id_apply]

/-- The quaternion units `1, i, j, k`. -/
def unit : Fin 4 → ℍ[K] := ![1, ⟨0, 1, 0, 0⟩, ⟨0, 0, 1, 0⟩, ⟨0, 0, 0, 1⟩]

/-- `ω_{pq} = E^{pq} ∧ S_i^{pq} ∧ S_j^{pq} ∧ S_k^{pq}`. -/
noncomputable def omega {n : ℕ} (p q : Fin n) : ExteriorAlgebra K (Mat K n) :=
  ιMulti K 4 (E p q ∘ unit)

/-- `Λ = Σ_{p<q} ω_{pq}`. -/
noncomputable def Lam (K : Type*) [CommRing K] (n : ℕ) : ExteriorAlgebra K (Mat K n) :=
  ∑ p : Fin n, ∑ q : Fin n, if p < q then omega p q else 0

/-- `X ↦ g X g*`. -/
def Ad {n : ℕ} (g : Mat K n) : Mat K n →ₗ[K] Mat K n where
  toFun X := g * X * star g
  map_add' X Y := by rw [mul_add, add_mul]
  map_smul' r X := by simp

lemma Ad_mul {n : ℕ} (g h : Mat K n) : Ad (g * h) = Ad g ∘ₗ Ad h := by
  ext1 X; simp [Ad, mul_assoc]

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- The Schouten bracket on `⋀ 𝔤𝔩_n(ℍ)`. -/
noncomputable def sch (n : ℕ) :
    ExteriorAlgebra K (Mat K n) →ₗ[K] ExteriorAlgebra K (Mat K n) →ₗ[K]
      ExteriorAlgebra K (Mat K n) :=
  SchoutenLie.schouten (K := K) (L := Mat K n) (Module.Free.chooseBasis K (Mat K n))

/-- `κ(g)`, right-translated to the identity. -/
noncomputable def kappaR {n : ℕ} (g : Mat K n) : ExteriorAlgebra K (Mat K n) :=
  map (Ad g) (Lam K n) - Lam K n

/-- `[κ, κ](g)`, right-translated to the identity. -/
noncomputable def kappaBracketR {n : ℕ} (g : Mat K n) : ExteriorAlgebra K (Mat K n) :=
  map (Ad g) (sch n (Lam K n) (Lam K n)) - sch n (Lam K n) (Lam K n)

theorem prop_4_1_bracket (g : Mat K 2) : kappaBracketR g = 0 := by
  have h : sch 2 (Lam K 2) (Lam K 2) = 0 := by
    have : Lam K 2 = omega 0 1 := by simp [Lam, Fin.sum_univ_two]
    rw [this]
    exact SchoutenLie.schouten_ιMulti_self_four _ _
  rw [kappaBracketR, h, map_zero, sub_zero]

/-! ### Invariance -/

/-- `u ↦ a u b̄`. -/
def LR (a b : ℍ[K]) : ℍ[K] →ₗ[K] ℍ[K] where
  toFun u := a * u * star b
  map_add' u v := by rw [mul_add, add_mul]
  map_smul' r u := by simp

lemma alt_det {M N : Type*} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N] {n : ℕ}
    (e : Module.Basis (Fin n) K M) (g : M [⋀^Fin n]→ₗ[K] N) (T : M →ₗ[K] M) :
    g (T ∘ e) = LinearMap.det T • g e := by
  have hg : g = e.det.smulRight (g e) := by
    refine e.ext_alternating fun σ hσ => ?_
    let τ : Equiv.Perm (Fin n) := Equiv.ofBijective σ (Finite.injective_iff_bijective.1 hσ)
    have hτ : (fun i => e (σ i)) = e ∘ τ := rfl
    rw [hτ, AlternatingMap.smulRight_apply, AlternatingMap.map_perm, AlternatingMap.map_perm,
      e.det_self, Units.smul_def, Units.smul_def, smul_one_smul]
  conv_lhs => rw [hg]
  rw [AlternatingMap.smulRight_apply, Module.Basis.det_comp, e.det_self, mul_one]

noncomputable def qb : Module.Basis (Fin 4) K ℍ[K] := QuaternionAlgebra.basisOneIJK (-1) 0 (-1)

lemma qb_eq : (qb : Fin 4 → ℍ[K]) = unit := by
  funext i
  apply qb.repr.injective
  rw [Module.Basis.repr_self]
  ext j
  have := congrFun (QuaternionAlgebra.coe_basisOneIJK_repr (c₁ := -1) (c₂ := 0) (c₃ := -1)
    (unit i : ℍ[K])) j
  refine Eq.trans ?_ this.symm
  fin_cases i <;> fin_cases j <;> simp [unit]

lemma mul_star_comps (a : ℍ[K]) (ha : a * star a = 1) :
    a.re ^ 2 + a.imI ^ 2 + a.imJ ^ 2 + a.imK ^ 2 = 1 := by
  have := congrArg QuaternionAlgebra.re ha
  simp at this
  linear_combination this

lemma det_toQb (T : ℍ[K] →ₗ[K] ℍ[K]) : LinearMap.det T =
    Matrix.det (Matrix.of fun i j => (![(T (unit j)).re, (T (unit j)).imI, (T (unit j)).imJ,
      (T (unit j)).imK] : Fin 4 → K) i) := by
  rw [← LinearMap.det_toMatrix qb]
  congr 1
  ext i j
  rw [LinearMap.toMatrix_apply, qb_eq]
  exact congrFun (QuaternionAlgebra.coe_basisOneIJK_repr (c₁ := -1) (c₂ := 0) (c₃ := -1) _) i

lemma det_LR (a b : ℍ[K]) (ha : a * star a = 1) (hb : b * star b = 1) :
    LinearMap.det (LR a b) = 1 := by
  have h : LR a b = LR a 1 ∘ₗ LR 1 b := by ext1 u; simp [LR, mul_assoc]
  have ha' := mul_star_comps a ha
  have hb' := mul_star_comps b hb
  have h1 : LinearMap.det (LR a 1) = 1 := by
    rw [det_toQb]
    simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove, LR, unit]
    linear_combination (a.re ^ 2 + a.imI ^ 2 + a.imJ ^ 2 + a.imK ^ 2 + 1) * ha'
  have h2 : LinearMap.det (LR 1 b) = 1 := by
    rw [det_toQb]
    simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove, LR, unit]
    linear_combination (b.re ^ 2 + b.imI ^ 2 + b.imJ ^ 2 + b.imK ^ 2 + 1) * hb'
  rw [h, LinearMap.det_comp, h1, h2, mul_one]

lemma diagonal_single {n : ℕ} (a b : Fin n → ℍ[K]) (p q : Fin n) (u : ℍ[K]) :
    diagonal a * single p q u * diagonal b = single p q (a p * u * b q) := by
  refine Matrix.ext fun i j => ?_
  rw [mul_diagonal, diagonal_mul]
  by_cases hi : p = i <;> by_cases hj : q = j <;>
    simp [Matrix.single, hi, hj]

lemma Ad_E {n : ℕ} (σ : Fin n → ℍ[K]) (p q : Fin n) (u : ℍ[K]) :
    Ad (diagonal σ) (E p q u) = E p q (LR (σ p) (σ q) u) := by
  simp only [Ad, E, LR, LinearMap.coe_mk, AddHom.coe_mk, star_eq_conjTranspose,
    diagonal_conjTranspose, mul_sub, sub_mul, diagonal_single]
  simp [mul_assoc]

/-- `Σ`: diagonal matrices with entries in the unit quaternions. -/
def IsSpheroid {n : ℕ} (σ : Fin n → ℍ[K]) : Prop := ∀ p, σ p * star (σ p) = 1

theorem map_Ad_omega {n : ℕ} {σ : Fin n → ℍ[K]} (hσ : IsSpheroid σ) (p q : Fin n) :
    map (Ad (diagonal σ)) (omega p q) = omega p q := by
  have h := alt_det (qb (K := K)) ((ιMulti K 4).compLinearMap (E p q)) (LR (σ p) (σ q))
  rw [det_LR _ _ (hσ p) (hσ q), one_smul, qb_eq] at h
  rw [omega, map_apply_ιMulti]
  refine Eq.trans ?_ h
  rw [AlternatingMap.compLinearMap_apply]
  congr 1
  funext i
  exact Ad_E σ p q _

/-- **`Λ` is invariant under `Σ`**, for every `n`. -/
theorem map_Ad_Lam {n : ℕ} {σ : Fin n → ℍ[K]} (hσ : IsSpheroid σ) :
    map (Ad (diagonal σ)) (Lam K n) = Lam K n := by
  simp only [Lam, map_sum]
  refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => ?_
  split_ifs
  · exact map_Ad_omega hσ p q
  · exact map_zero _

lemma map_Ad_mul {n : ℕ} (g h : Mat K n) (x : ExteriorAlgebra K (Mat K n)) :
    map (Ad (g * h)) x = map (Ad g) (map (Ad h) x) := by
  rw [Ad_mul, ← map_comp_map]; rfl

/-- `κ` is invariant under right translation by `Σ`. -/
theorem kappaR_mul_spheroid {n : ℕ} {σ : Fin n → ℍ[K]} (hσ : IsSpheroid σ) (g : Mat K n) :
    kappaR (g * diagonal σ) = kappaR g := by
  rw [kappaR, map_Ad_mul, map_Ad_Lam hσ, kappaR]

/-- `κ` is invariant under left translation by `Σ`. -/
theorem kappaR_spheroid_mul {n : ℕ} {σ : Fin n → ℍ[K]} (hσ : IsSpheroid σ) (g : Mat K n) :
    kappaR (diagonal σ * g) = map (Ad (diagonal σ)) (kappaR g) := by
  rw [kappaR, map_Ad_mul, kappaR, map_sub, map_Ad_Lam hσ]

/-! ### n = 3 -/

/-- `h = f_{1,2}(A)`. -/
def rot (c s : K) : Mat K 3 :=
  !![(c : ℍ[K]), -(s : ℍ[K]), 0; (s : ℍ[K]), (c : ℍ[K]), 0; 0, 0, 1]

/-- Seven of the twelve coordinates modulo the diagonal. -/
def pr7 : Mat K 3 →ₗ[K] (Fin 7 → K) where
  toFun Y := ![(Y 1 2).re, (Y 0 1).imI, (Y 0 1).imJ, (Y 0 1).imK, (Y 0 2).imI, (Y 0 2).imJ,
    (Y 0 2).imK]
  map_add' X Y := by funext i; fin_cases i <;> simp
  map_smul' r X := by funext i; fin_cases i <;> simp

lemma lie_01_02 (u v : ℍ[K]) :
    ⁅(E 0 1 u : Mat K 3), (E 0 2 v : Mat K 3)⁆ = -E 1 2 (star u * v) := by
  rw [Ring.lie_def]
  refine Matrix.ext fun i j => ?_
  simp only [E, LinearMap.coe_mk, AddHom.coe_mk, Matrix.sub_apply,
    Matrix.mul_apply, Fin.sum_univ_three]
  fin_cases i <;> fin_cases j <;> simp [Matrix.single]

lemma lie_01_12 (u w : ℍ[K]) :
    ⁅(E 0 1 u : Mat K 3), (E 1 2 w : Mat K 3)⁆ = E 0 2 (u * w) := by
  rw [Ring.lie_def]
  refine Matrix.ext fun i j => ?_
  simp only [E, LinearMap.coe_mk, AddHom.coe_mk, Matrix.sub_apply,
    Matrix.mul_apply, Fin.sum_univ_three]
  fin_cases i <;> fin_cases j <;> simp [Matrix.single]

lemma lie_02_12 (v w : ℍ[K]) :
    ⁅(E 0 2 v : Mat K 3), (E 1 2 w : Mat K 3)⁆ = -E 0 1 (v * star w) := by
  rw [Ring.lie_def]
  refine Matrix.ext fun i j => ?_
  simp only [E, LinearMap.coe_mk, AddHom.coe_mk, Matrix.sub_apply, Matrix.neg_apply,
    Matrix.mul_apply, Fin.sum_univ_three]
  fin_cases i <;> fin_cases j <;> simp [Matrix.single]

/-- The coefficient of the top vector of `⋀ K⁷`. -/
noncomputable def top7 : ExteriorAlgebra K (Fin 7 → K) →ₗ[K] K :=
  liftAlternating (Pi.single 7 Matrix.detRowAlternating)

lemma top7_ιMulti (v : Fin 7 → Fin 7 → K) : top7 (ιMulti K 7 v) = Matrix.det (Matrix.of v) := by
  rw [top7, liftAlternating_apply_ιMulti, Pi.single_eq_same]
  exact congrArg Matrix.detRowAlternating rfl

lemma top7_term (u : Fin 7 → K) (a b : Fin 3 → Fin 7 → K) :
    top7 (ι K u * (ιMulti K 3 a * ιMulti K 3 b)) =
      Matrix.det (Matrix.of ![u, a 0, a 1, a 2, b 0, b 1, b 2]) := by
  rw [← top7_ιMulti]
  congr 1
  simp [ιMulti_apply, mul_assoc]
  rfl

/-- Contributions of `[ω₁₂, ω₁₃]`, `[ω₁₂, ω₂₃]`: only the real unit of `ω₁₂` is bracketed. -/
lemma top7_zero_row (u : Fin 7 → K) (a b : Fin 3 → Fin 7 → K) (ha : a 0 = 0) :
    top7 (ι K u * (ιMulti K 3 a * ιMulti K 3 b)) = 0 := by
  rw [(ιMulti K 3).map_coord_zero 0 ha, zero_mul, mul_zero, map_zero]

/-- The Schouten bracket of `4`-vectors is equivariant under Lie algebra homomorphisms. -/
lemma map_sch {n : ℕ} (φ : Mat K n →ₗ[K] Mat K n) (hφ : ∀ X Y, φ ⁅X, Y⁆ = ⁅φ X, φ Y⁆)
    (x y : Fin 4 → Mat K n) :
    map φ (sch n (ιMulti K 4 x) (ιMulti K 4 y)) =
      sch n (map φ (ιMulti K 4 x)) (map φ (ιMulti K 4 y)) := by
  rw [map_apply_ιMulti, map_apply_ιMulti, sch, SchoutenLie.schouten_ιMulti _ 3 3,
    SchoutenLie.schouten_ιMulti _ 3 3]
  simp only [map_sum, map_smul, map_mul, map_apply_ι, map_apply_ιMulti, hφ, Function.comp_apply,
    Function.comp_assoc]

lemma Ad_lie {n : ℕ} (g : Mat K n) (hg : star g * g = 1) (X Y : Mat K n) :
    Ad g ⁅X, Y⁆ = ⁅Ad g X, Ad g Y⁆ := by
  have h : ∀ X Y : Mat K n, g * X * star g * (g * Y * star g) = g * (X * Y) * star g := by
    intro X Y
    calc _ = g * X * (star g * g) * Y * star g := by simp only [mul_assoc]
      _ = _ := by rw [hg]; simp only [mul_one, mul_assoc]
  simp only [Ad, LinearMap.coe_mk, AddHom.coe_mk, Ring.lie_def, h, mul_sub, sub_mul]

/-- The permutation matrix of `(1 2)`, a point of `Sp(3)`. -/
abbrev w (K : Type*) [CommRing K] : Mat K 3 := rot 0 1

lemma star_w_mul : star (w K) * w K = 1 := by
  refine Matrix.ext fun i j => ?_
  simp only [star_eq_conjTranspose, Matrix.mul_apply, Fin.sum_univ_three, conjTranspose_apply]
  fin_cases i <;> fin_cases j <;> simp [rot]

lemma Ad_w_01 (u : ℍ[K]) : Ad (w K) (E 0 1 u) = E 0 1 (star u) := by
  refine Matrix.ext fun i j => ?_
  simp only [E, Ad, LinearMap.coe_mk, AddHom.coe_mk, Matrix.sub_apply,
    Matrix.mul_apply, Fin.sum_univ_three, star_eq_conjTranspose, conjTranspose_apply]
  fin_cases i <;> fin_cases j <;> simp [rot, Matrix.single]

lemma Ad_w_02 (u : ℍ[K]) : Ad (w K) (E 0 2 u) = E 1 2 u := by
  refine Matrix.ext fun i j => ?_
  simp only [E, Ad, LinearMap.coe_mk, AddHom.coe_mk, Matrix.sub_apply,
    Matrix.mul_apply, Fin.sum_univ_three, star_eq_conjTranspose, conjTranspose_apply]
  fin_cases i <;> fin_cases j <;> simp [rot, Matrix.single]

lemma Ad_w_12 (u : ℍ[K]) : Ad (w K) (E 1 2 u) = -E 0 2 u := by
  refine Matrix.ext fun i j => ?_
  simp only [E, Ad, LinearMap.coe_mk, AddHom.coe_mk, Matrix.sub_apply, Matrix.neg_apply,
    Matrix.mul_apply, Fin.sum_univ_three, star_eq_conjTranspose, conjTranspose_apply]
  fin_cases i <;> fin_cases j <;> simp [rot, Matrix.single]

lemma star_unit : (star ∘ unit : Fin 4 → ℍ[K]) = ![unit 0, -unit 1, -unit 2, -unit 3] := by
  funext i
  fin_cases i <;> ext <;> simp [unit]

/-- `Ad_w` reverses the volume element `ω₁₂`: conjugation of quaternions has determinant `-1`. -/
lemma map_w_01 : map (Ad (w K)) (omega 0 1) = -omega 0 1 := by
  rw [omega, map_apply_ιMulti]
  have h : (Ad (w K)) ∘ E 0 1 ∘ unit = fun i => (![1, -1, -1, -1] : Fin 4 → K) i •
      (E 0 1 ∘ unit) i := by
    funext i
    rw [Function.comp_apply, Function.comp_apply, Ad_w_01]
    have := congrFun (star_unit (K := K)) i
    rw [Function.comp_apply] at this
    rw [this]
    fin_cases i <;> simp
  rw [h]
  refine ((ιMulti K 4).toMultilinearMap.map_smul_univ _ _).trans ?_
  simp [Fin.prod_univ_four]

lemma map_w_02 : map (Ad (w K)) (omega 0 2) = omega 1 2 := by
  rw [omega, map_apply_ιMulti, omega]
  congr 1
  funext i
  exact Ad_w_02 _

lemma map_w_12 : map (Ad (w K)) (omega 1 2) = omega 0 2 := by
  rw [omega, map_apply_ιMulti]
  have h : (Ad (w K)) ∘ E 1 2 ∘ unit = fun i => (-1 : K) • (E 0 2 ∘ unit) i := by
    funext i
    rw [Function.comp_apply, Function.comp_apply, Ad_w_12]
    simp
  rw [h]
  refine ((ιMulti K 4).toMultilinearMap.map_smul_univ _ _).trans ?_
  rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin,
    show (-1 : K) ^ 4 = 1 by norm_num, one_smul]
  rfl

lemma Lam_three : Lam K 3 = omega 0 1 + omega 0 2 + omega 1 2 := by
  simp [Lam, Fin.sum_univ_three]

lemma sch_omega_symm {n : ℕ} (p q r s : Fin n) :
    sch n (omega p q : ExteriorAlgebra K (Mat K n)) (omega r s) = sch n (omega r s) (omega p q) := by
  rw [sch, omega, omega, SchoutenLie.schouten_symm]
  norm_num

lemma sch_omega_self {n : ℕ} (p q : Fin n) :
    sch n (omega p q : ExteriorAlgebra K (Mat K n)) (omega p q) = 0 :=
  SchoutenLie.schouten_ιMulti_self_four _ _

/-- `[Λ, Λ] = 2([ω₁₂, ω₁₃] + [ω₁₂, ω₂₃] + [ω₁₃, ω₂₃])` for `n = 3`. -/
lemma sch_Lam_three : sch 3 (Lam K 3) (Lam K 3) =
    (2 : K) • (sch 3 (omega 0 1) (omega 0 2) + sch 3 (omega 0 1) (omega 1 2) +
      sch 3 (omega 0 2) (omega 1 2)) := by
  rw [Lam_three]
  simp only [map_add, LinearMap.add_apply, sch_omega_self]
  rw [sch_omega_symm 0 2 0 1, sch_omega_symm 1 2 0 1, sch_omega_symm 1 2 0 2, two_smul]
  abel

/-- **`[κ, κ]` at the permutation matrix `w = (1 2)`:**
`-4([ω₁₂, ω₁₃] + [ω₁₂, ω₂₃])`. -/
theorem kappaBracketR_w : kappaBracketR (w K) =
    (-4 : K) • (sch 3 (omega 0 1) (omega 0 2) + sch 3 (omega 0 1) (omega 1 2)) := by
  have hm : ∀ p q r s : Fin 3, map (Ad (w K)) (sch 3 (omega p q) (omega r s)) =
      sch 3 (map (Ad (w K)) (omega p q)) (map (Ad (w K)) (omega r s)) :=
    fun p q r s => map_sch _ (Ad_lie _ star_w_mul) _ _
  rw [kappaBracketR, sch_Lam_three]
  simp only [map_smul, map_add, hm, map_w_01, map_w_02, map_w_12, map_neg, LinearMap.neg_apply]
  rw [sch_omega_symm 1 2 0 2]
  module

/-! ### Reduction modulo the diagonal -/

/-- `𝔰`: the diagonal matrices of `𝔰𝔭_n`, the Lie algebra of `Σ`. -/
def diagS (K : Type*) [CommRing K] (n : ℕ) : Submodule K (Mat K n) where
  carrier := {X | (∀ p q, p ≠ q → X p q = 0) ∧ ∀ p, star (X p p) = -X p p}
  zero_mem' := by simp
  add_mem' := by
    rintro X Y ⟨h1, h2⟩ ⟨h3, h4⟩
    exact ⟨fun p q h => by simp [h1 p q h, h3 p q h], fun p => by
      rw [Matrix.add_apply, star_add, h2, h4, neg_add]⟩
  smul_mem' := by
    rintro r X ⟨h1, h2⟩
    exact ⟨fun p q h => by simp [h1 p q h], fun p => by
      rw [Matrix.smul_apply, Quaternion.star_smul, h2, smul_neg]⟩

/-- `[ℵ, ℵ]` at the point `Σ g` of `Σ\Sp(n)`, translated to `𝔰𝔭_n / 𝔰`. -/
noncomputable def alephBracket {n : ℕ} (g : Mat K n) :
    ExteriorAlgebra K (Mat K n ⧸ diagS K n) :=
  map (diagS K n).mkQ (kappaBracketR g)

lemma diagS_le_ker : diagS K 3 ≤ LinearMap.ker (pr7 (K := K)) := by
  rintro X ⟨h, -⟩
  rw [LinearMap.mem_ker]
  funext i
  fin_cases i <;> simp [pr7, h 1 2 (by decide), h 0 1 (by decide), h 0 2 (by decide)]

lemma pr7_E_01 (u : ℍ[K]) : pr7 (E 0 1 u) = ![0, u.imI, u.imJ, u.imK, 0, 0, 0] := by
  funext i
  fin_cases i <;> simp [pr7, E, Matrix.single]

lemma pr7_E_02 (u : ℍ[K]) : pr7 (E 0 2 u) = ![0, 0, 0, 0, u.imI, u.imJ, u.imK] := by
  funext i
  fin_cases i <;> simp [pr7, E, Matrix.single]

lemma pr7_E_12 (u : ℍ[K]) : pr7 (E 1 2 u) = ![u.re, 0, 0, 0, 0, 0, 0] := by
  funext i
  fin_cases i <;> simp [pr7, E, Matrix.single]

lemma top7_sch (x y : Fin 4 → Mat K 3) : top7 (map pr7 (sch 3 (ιMulti K 4 x) (ιMulti K 4 y))) =
    ∑ i : Fin 4, ∑ j : Fin 4, (-1 : K) ^ (3 + (i : ℕ) + j) *
      top7 (ι K (pr7 ⁅x i, y j⁆) * (ιMulti K 3 (pr7 ∘ x ∘ i.succAbove) *
        ιMulti K 3 (pr7 ∘ y ∘ j.succAbove))) := by
  rw [sch, SchoutenLie.schouten_ιMulti _ 3 3]
  simp only [map_sum, map_smul, map_mul, map_apply_ι, map_apply_ιMulti, smul_eq_mul]

lemma top7_zero_right (u : Fin 7 → K) (a b : Fin 3 → Fin 7 → K) (j : Fin 3) (hb : b j = 0) :
    top7 (ι K u * (ιMulti K 3 a * ιMulti K 3 b)) = 0 := by
  rw [(ιMulti K 3).map_coord_zero j hb, mul_zero, mul_zero, map_zero]

lemma top7_sch_01_12 : top7 (map pr7 (sch 3 (omega 0 1) (omega (K := K) 1 2))) = 0 := by
  rw [omega, omega, top7_sch]
  refine Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ => ?_
  rw [top7_zero_right _ _ _ 2, mul_zero]
  fin_cases j <;> simp [pr7_E_12, unit, Fin.succAbove]

lemma top7_basis (u : Fin 7 → K) (a b : Fin 3 → Fin 7 → K) (hu : u = ![-1, 0, 0, 0, 0, 0, 0])
    (a0 : a 0 = ![0, 1, 0, 0, 0, 0, 0]) (a1 : a 1 = ![0, 0, 1, 0, 0, 0, 0])
    (a2 : a 2 = ![0, 0, 0, 1, 0, 0, 0]) (b0 : b 0 = ![0, 0, 0, 0, 1, 0, 0])
    (b1 : b 1 = ![0, 0, 0, 0, 0, 1, 0]) (b2 : b 2 = ![0, 0, 0, 0, 0, 0, 1]) :
    top7 (ι K u * (ιMulti K 3 a * ιMulti K 3 b)) = -1 := by
  rw [top7_term, hu, a0, a1, a2, b0, b1, b2]
  have hd : Matrix.of ![![-1, 0, 0, 0, 0, 0, 0], ![0, 1, 0, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0, 0],
      ![0, 0, 0, 1, 0, 0, 0], ![0, 0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 0, 1, 0],
      ![0, 0, 0, 0, 0, 0, 1]] = Matrix.diagonal (![-1, 1, 1, 1, 1, 1, 1] : Fin 7 → K) := by
    refine Matrix.ext fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp [Matrix.diagonal]
  rw [hd, Matrix.det_diagonal, Fin.prod_univ_seven]
  simp

lemma top7_sch_01_02 : top7 (map pr7 (sch 3 (omega 0 1) (omega (K := K) 0 2))) = 1 := by
  rw [omega, omega, top7_sch, Finset.sum_eq_single 0, Finset.sum_eq_single 0]
  · rw [top7_basis]
    · simp [pow_succ]
    · rw [Function.comp_apply, Function.comp_apply, lie_01_02, map_neg, pr7_E_12]
      simp [unit]
    · exact (pr7_E_01 _).trans (by simp [unit])
    · exact (pr7_E_01 _).trans (by simp [unit])
    · exact (pr7_E_01 _).trans (by simp [unit])
    · exact (pr7_E_02 _).trans (by simp [unit])
    · exact (pr7_E_02 _).trans (by simp [unit])
    · exact (pr7_E_02 _).trans (by simp [unit])
  · intro j _ hj
    rw [top7_zero_right _ _ _ 0, mul_zero]
    have h0 : j.succAbove 0 = 0 := Fin.succAbove_ne_zero_zero hj
    rw [Function.comp_apply, Function.comp_apply, h0]
    exact (pr7_E_02 _).trans (by simp [unit])
  · simp
  · intro i _ hi
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [top7_zero_row, mul_zero]
    have h0 : i.succAbove 0 = 0 := Fin.succAbove_ne_zero_zero hi
    rw [Function.comp_apply, Function.comp_apply, h0]
    exact (pr7_E_01 _).trans (by simp [unit])
  · simp

lemma top7_reduce : top7 (map pr7 ((-4 : K) • (sch 3 (omega (K := K) 0 1) (omega 0 2) +
    sch 3 (omega 0 1) (omega 1 2)))) = -4 := by
  have h := map_smul (top7 ∘ₗ (map (pr7 (K := K))).toLinearMap) (-4 : K)
    (sch 3 (omega (K := K) 0 1) (omega 0 2) + sch 3 (omega 0 1) (omega 1 2))
  rw [map_add] at h
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, top7_sch_01_12, top7_sch_01_02] at h
  rw [h]
  simp

/-- **`[ℵ, ℵ]` does not vanish at the point `Σ w`** when `4 ≠ 0`. -/
theorem alephBracket_w_ne_zero (h4 : (4 : K) ≠ 0) : alephBracket (w K) ≠ 0 := by
  intro h
  have h1 := congrArg (map ((diagS K 3).liftQ pr7 diagS_le_ker)) h
  rw [alephBracket, ← AlgHom.comp_apply, map_comp_map, Submodule.liftQ_mkQ, map_zero,
    kappaBracketR_w] at h1
  have h2 := congrArg top7 h1
  rw [top7_reduce, map_zero] at h2
  exact h4 (by linear_combination -h2)

/-! ### The propositions of the paper -/

/-- `g ∈ Sp(n)`. -/
def IsSp {n : ℕ} (g : Mat K n) : Prop := g * star g = 1 ∧ star g * g = 1

lemma w_mem : IsSp (w K) := by
  refine ⟨Matrix.ext fun i j => ?_, star_w_mul⟩
  simp only [star_eq_conjTranspose, Matrix.mul_apply, Fin.sum_univ_three, conjTranspose_apply]
  fin_cases i <;> fin_cases j <;> simp [rot]

/-- **Proposition 4.1** [fothleitner2003]: translated to the identity as in the
header. On `Sp(2)` the brackets `[κ, κ]` and `[ℵ, ℵ]` vanish, and `κ` is invariant under left
translation by `Σ` (so it descends to `Σ\Sp(2)`) and under right translation by `Σ` (so `ℵ` is
`Σ`-invariant). The descended field itself is not constructed here. -/
theorem prop_4_1 (g : Mat K 2) :
    kappaBracketR g = 0 ∧ alephBracket g = 0 ∧ ∀ σ : Fin 2 → ℍ[K], IsSpheroid σ →
      kappaR (diagonal σ * g) = map (Ad (diagonal σ)) (kappaR g) ∧
      kappaR (g * diagonal σ) = kappaR g :=
  ⟨prop_4_1_bracket g, by rw [alephBracket, prop_4_1_bracket, map_zero],
    fun _ hσ => ⟨kappaR_spheroid_mul hσ g, kappaR_mul_spheroid hσ g⟩⟩

/-- **Proposition 5.1, the part that holds, for every `n`**: `κ`, translated to the identity,
is invariant under left translation by `Σ`, so it descends to `Σ\Sp(n)`, and under right
translation by `Σ`, so the descended field is `Σ`-invariant. -/
theorem prop_5_1_corrected {n : ℕ} (g : Mat K n) (σ : Fin n → ℍ[K]) (hσ : IsSpheroid σ) :
    kappaR (diagonal σ * g) = map (Ad (diagonal σ)) (kappaR g) ∧
      kappaR (g * diagonal σ) = kappaR g :=
  ⟨kappaR_spheroid_mul hσ g, kappaR_mul_spheroid hσ g⟩

end FothLeitner2003.BruhatQuatrisson
