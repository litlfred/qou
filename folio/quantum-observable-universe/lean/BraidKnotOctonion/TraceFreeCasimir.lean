import BraidKnotOctonion.MatrixSites
import MathlibExt.Intertwiner
import QOU.BraidsAndKnots.CasimirPairRest

/-!
# The split Casimir of `𝔰𝔩_k` on several factors

Let `X_uv` be operators with the relations of the matrix units of `𝔤𝔩_k`, and let `k c = 1`. The
projection of `𝔤𝔩_k` onto `𝔰𝔩_k` along the centre sends `X_uv` to `X_uv − δ_uv c Σ_w X_ww`
(`traceFree`). The projections satisfy the same relations (`isGl_traceFree`). The Casimir tensor
of `𝔰𝔩_k` is the sum of the products of the projections of dual bases, so it is the tensor
`glR (traceFree c X)`. At two factors it is `Ω − c Σ_w X_ww ⊗ Σ_w X_ww` (`glR_traceFree`).

`colL_traceFree` is the case of the polynomials in a matrix: twice this tensor at the columns `a`,
`b` is `κ_ab − x_aa − x_bb − 2 c x_aa x_bb`, with `κ_ab` the Casimir residue.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §3.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.GlCasimir

open QOU.SchurWeyl.QuantumGLRing QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg
  QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.GhostStrands

variable {R : Type*} [CommRing R] {I : Type*} [Fintype I] [DecidableEq I] {d n : ℕ}

/-- The projection of `X_uv` onto the trace-free part. -/
def traceFree {A : Type*} [Ring A] [Module R A] (c : R) (X : I → I → A) (u v : I) : A :=
  X u v - if u = v then c • ∑ w, X w w else 0

/-- The trace is central. -/
theorem IsGl.commute_trace {A : Type*} [Ring A] {X : I → I → A} (H : IsGl X) (u v : I) :
    Commute (X u v) (∑ w, X w w) := by
  rw [Commute, SemiconjBy, Finset.mul_sum, Finset.sum_mul, ← sub_eq_zero, ← Finset.sum_sub_distrib]
  simp only [H u v, add_sub_cancel_left, Finset.sum_sub_distrib, Finset.sum_ite_eq,
    Finset.sum_ite_eq', Finset.mem_univ, if_true, sub_self]

theorem isGl_traceFree {A : Type*} [Ring A] [Algebra R A] (c : R) {X : I → I → A} (H : IsGl X) :
    IsGl (traceFree c X) := fun u v w z => by
  have hT := H.commute_trace
  set T := ∑ w, X w w with hTdef
  have hs : ∀ u v : I, (if u = v then c • T else 0) = (if u = v then c else 0) • T := fun u v => by
    split_ifs; · rfl
    · rw [zero_smul]
  have h1 : ∀ u v : I, traceFree c X u v = X u v - (if u = v then c else 0) • T := fun u v => by
    rw [traceFree, ← hTdef, hs]
  have h2 : ∀ (x y : A) (a b : R), Commute x T → Commute y T →
      (x - a • T) * (y - b • T) - (y - b • T) * (x - a • T) = x * y - y * x :=
          fun x y a b hx hy => by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, hx.eq, hy.eq, smul_sub, smul_smul,
      mul_comm a b]
    abel
  have h3 : (if v = w then traceFree c X u z else 0) - (if z = u then traceFree c X w v else 0) =
      (if v = w then X u z else 0) - if z = u then X w v else 0 := by
    by_cases a : v = w <;> by_cases b : z = u
    · subst a; subst b; simp only [if_true, traceFree]; abel
    · simp only [if_pos a, if_neg b, traceFree, if_neg (Ne.symm b), sub_zero]
    · simp only [if_neg a, if_pos b, traceFree, if_neg (Ne.symm a), sub_zero]
    · simp only [if_neg a, if_neg b]
  rw [h3, ← sub_eq_iff_eq_add', h1, h1, h2 _ _ _ _ (hT u v) (hT w z), H u v w z,
      add_sub_cancel_left]

/-- **The Casimir tensor of `𝔰𝔩_k`** at two factors. -/
theorem glR_traceFree {c : R} (hc : (Fintype.card I : R) * c = 1)
    (X : I → I → Module.End R (Tensor R d 1)) {x y : Fin n} (hxy : x ≠ y) :
    glR (traceFree c X) n x y =
      glR X n x y - c • (siteEnd (one x) (∑ w, X w w) * siteEnd (one y) (∑ w, X w w)) := by
  set T := ∑ w, X w w with hT
  have h1 : ∀ (z : Fin n) u v, siteEnd (one z) (traceFree c X u v) =
      siteEnd (one z) (X u v) - (if u = v then c else 0) • siteEnd (one z) T := fun z u v => by
    rw [traceFree, map_sub, ← hT]
    split_ifs
    · rw [map_smul]
    · rw [map_zero, zero_smul]
  have h2 : ∀ z : Fin n, siteEnd (one z) T = ∑ w, siteEnd (one z) (X w w) := fun z => map_sum _ _ _
  set S := siteEnd (one x) T with hS
  set U := siteEnd (one y) T with hU
  have h3 : ∀ u v, siteEnd (one x) (traceFree c X u v) * siteEnd (one y) (traceFree c X v u) =
      siteEnd (one x) (X u v) * siteEnd (one y) (X v u) -
        (if u = v then c • (siteEnd (one x) (X u u) * U) + c • (S * siteEnd (one y) (X u u)) -
          (c * c) • (S * U) else 0) := fun u v => by
    rw [h1, h1]
    by_cases e : u = v
    · subst e
      rw [← hS, ← hU]
      simp only [if_true, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, smul_sub, smul_smul]
      abel
    · simp only [if_neg e, if_neg (Ne.symm e), zero_smul, sub_zero]
  rw [glR, glR, if_neg hxy, if_neg hxy]
  simp only [h3, Finset.sum_sub_distrib, Finset.sum_ite_eq, Finset.mem_univ, if_true,
    Finset.sum_add_distrib, ← Finset.smul_sum, ← Finset.sum_mul, ← Finset.mul_sum, ← h2, ← hS, ← hU,
    Finset.sum_const, Finset.card_univ]
  rw [smul_mul_assoc, ← Nat.cast_smul_eq_nsmul R, smul_smul, mul_assoc c,
      mul_comm c (Fintype.card I : R), hc,
    mul_one, add_sub_cancel_right]

end QOU.SchurWeyl.GlCasimir

namespace QOU.SchurWeyl.MatrixFock

open QOU.SchurWeyl.QuantumGLRing QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg
  QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.GhostStrands
  QOU.SchurWeyl.PolyR
  QOU.SchurWeyl.PolyGl QOU.SchurWeyl.GlCasimir QOU.BraidsAndKnots.CasimirFlatness

variable {R : Type*} [CommRing R] {m n k D : ℕ}

/-- The trace of the row operators at the column `a` is the degree `x_aa` of the column. -/
theorem colL_trace (mon : Num n (k + 1) D) (a : Fin (m + 1)) :
    colL R m mon ∘ₗ mE R m n a a =
      siteEnd (one a) (∑ p, polyX (R := R) mon p p) ∘ₗ colL R m mon := by
  refine LinearMap.ext fun f => ?_
  rw [mE, columnOp, map_sum, LinearMap.comp_apply, LinearMap.sum_apply, map_sum,
    LinearMap.comp_apply, LinearMap.sum_apply]
  exact Finset.sum_congr rfl fun p _ => LinearMap.congr_fun (colL_mX_mD (m := m) mon p p a) f

/-- **The Casimir residues and the split Casimir of `𝔰𝔩_{n+1}`.** -/
theorem colL_traceFree (mon : Num n (k + 1) D) {c : R} (hc : ((n + 1 : ℕ) : R) * c = 1)
    {a b : Fin (m + 1)} (hab : a ≠ b) :
    colL R m mon ∘ₗ (casimirK (mE R m n) a b -
        (mE R m n a a + mE R m n b b + (2 * c) • (mE R m n a a * mE R m n b b))) =
      ((2 : R) • glR (traceFree c (polyX mon)) (m + 1) a b) ∘ₗ colL R m mon := by
  have h1 := colL_casimirK (R := R) (m := m) mon hab
  have h2 := LinearMap.comp_mul_of (colL_trace (R := R) (m := m) mon a) (colL_trace mon b)
  have hc' : (Fintype.card (Fin (n + 1)) : R) * c = 1 := by rwa [Fintype.card_fin]
  rw [glR_traceFree hc' _ hab, smul_sub, LinearMap.sub_comp, ← h1, smul_smul, LinearMap.smul_comp,
    ← h2, ← LinearMap.comp_smul, ← LinearMap.comp_sub]
  exact congrArg _ (by abel)

/-- The same identity on the polynomials with fixed row degrees. -/
theorem colL_rows_traceFree (mon : Num n (k + 1) D) {c : R} (hc : ((n + 1 : ℕ) : R) * c = 1)
    (ν : Fin (n + 1) → ℕ) {a b : Fin (m + 1)} (hab : a ≠ b) :
    (colL R m mon ∘ₗ (rows R m ν).subtype) ∘ₗ casimirPairRest (2 * c) (rE R m ν) a b =
      ((2 : R) • glR (traceFree c (polyX mon)) (m + 1) a b) ∘ₗ
        (colL R m mon ∘ₗ (rows R m ν).subtype) := by
  refine LinearMap.ext fun f => Eq.trans ?_
    (LinearMap.congr_fun (colL_traceFree (m := m) mon hc hab) f)
  rw [LinearMap.comp_apply, casimirPairRest, ← sub_eq_add_neg]
  rfl

end QOU.SchurWeyl.MatrixFock
