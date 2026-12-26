import Mathlib.LinearAlgebra.Charpoly.ToMatrix
import Mathlib.LinearAlgebra.Determinant
import Mathlib.RingTheory.Finiteness.Prod
import Mathlib.Tactic.LinearCombination

/-!
# Determinants of endomorphisms of a product, and changes of rank one

For finite free modules `M`, `N` over a commutative ring, `blk A B C D` is the endomorphism `(x, y) ↦ (A x + B y, C x + D y)` of `M × N`.
No bases are chosen in the statements.

* The determinant is `det A · det D` if `B = 0` or `C = 0` (`det_blk_upper`, `det_blk_lower`), and `det(A − B D' C) · det D` if `D' D = 1`
  (`det_blk_pivot`).
* `det(X + c a ⊗ l)` is an affine function of `c`, with slope `det (blk X (−a) l 0)` (`det_add_smul_rankOne`).
* If `N` is an endomorphism of `M × R` with `N r = 0` and `l ∘ N = 0`, then
  `l(0, 1) · r₂ · det(N + c u ⊗ v) = c · l(u) · v(r) · det N₀`, with `N₀` the block of `M` (`det_add_rankOne_of_null`). Nothing has to be a
  unit.
-/

namespace QOU.LinkCarrier

/-- A product of endomorphisms of rank one. -/
theorem smulRight_mul {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] (a a' : M) (l l' : M →ₗ[R] R) :
    (l.smulRight a * l'.smulRight a' : Module.End R M) = l a' • l'.smulRight a := by
  refine LinearMap.ext fun x => ?_
  simp [smul_smul, mul_comm]

theorem mul_smulRight {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] (T : Module.End R M) (a : M) (l : M →ₗ[R] R) :
    (T * l.smulRight a : Module.End R M) = l.smulRight (T a) := by refine LinearMap.ext fun x => ?_; simp

theorem smulRight_mul_op {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] (T : Module.End R M) (a : M) (l : M →ₗ[R] R) :
    (l.smulRight a * T : Module.End R M) = (l ∘ₗ T).smulRight a := rfl

variable {R : Type*} [CommRing R] {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]

/-- The endomorphism `(x, y) ↦ (A x + B y, C x + D y)`. -/
def blk (A : M →ₗ[R] M) (B : N →ₗ[R] M) (C : M →ₗ[R] N) (D : N →ₗ[R] N) : Module.End R (M × N) :=
  (A.coprod B).prod (C.coprod D)

theorem blk_apply (A : M →ₗ[R] M) (B : N →ₗ[R] M) (C : M →ₗ[R] N) (D : N →ₗ[R] N) (x : M × N) :
    blk A B C D x = (A x.1 + B x.2, C x.1 + D x.2) := rfl

theorem blk_mul (A A' : M →ₗ[R] M) (B B' : N →ₗ[R] M) (C C' : M →ₗ[R] N) (D D' : N →ₗ[R] N) : blk A B C D * blk A' B' C' D'
    = blk (A ∘ₗ A' + B ∘ₗ C') (A ∘ₗ B' + B ∘ₗ D') (C ∘ₗ A' + D ∘ₗ C') (C ∘ₗ B' + D ∘ₗ D') := by
  refine LinearMap.ext fun x => ?_
  simp only [Module.End.mul_apply, blk_apply, map_add, LinearMap.add_apply, LinearMap.comp_apply]
  refine Prod.ext ?_ ?_ <;> dsimp only <;> abel

theorem eq_blk (T : Module.End R (M × N)) : T = blk (LinearMap.fst R M N ∘ₗ T ∘ₗ LinearMap.inl R M N)
    (LinearMap.fst R M N ∘ₗ T ∘ₗ LinearMap.inr R M N) (LinearMap.snd R M N ∘ₗ T ∘ₗ LinearMap.inl R M N)
    (LinearMap.snd R M N ∘ₗ T ∘ₗ LinearMap.inr R M N) := by
  refine LinearMap.ext fun x => ?_
  have h : T x = T (x.1, 0) + T (0, x.2) := by rw [← map_add]; simp
  rw [h]; rfl

variable [Module.Free R M] [Module.Finite R M] [Module.Free R N] [Module.Finite R N]

theorem det_blk_diag (A : M →ₗ[R] M) (D : N →ₗ[R] N) : (blk A 0 0 D).det = A.det * D.det := by
  rw [← LinearMap.det_prodMap]; congr 1
  refine LinearMap.ext fun x => ?_
  simp [blk_apply]

/-- An endomorphism `(x, y) ↦ (x + T y, y)` is a commutator on `M × N × N`. -/
theorem det_blk_shear (T : N →ₗ[R] M) : (blk 1 T 0 1 : Module.End R (M × N)).det = 1 := by
  let e : ((M × N) × N) ≃ₗ[R] (M × (N × N)) := LinearEquiv.prodAssoc R M N N
  let a : (N →ₗ[R] M) → Module.End R (M × (N × N)) := fun T => blk 1 (T ∘ₗ LinearMap.snd R N N) 0 1
  let b : R → Module.End R (M × (N × N)) := fun c => blk 1 0 0 (blk 1 0 (c • 1) 1)
  have ha : a T * a (-T) = 1 := by refine LinearMap.ext fun x => ?_; simp [a, blk_apply]
  have hb : b 1 * b (-1) = 1 := by refine LinearMap.ext fun x => ?_; simp [b, blk_apply]
  have h : e.toLinearMap ∘ₗ (blk (blk 1 T 0 1) 0 0 1) ∘ₗ e.symm.toLinearMap = a T * b 1 * a (-T) * b (-1) := by
    refine LinearMap.ext fun ⟨x, y, z⟩ => ?_
    have h0 : e.symm (x, y, z) = ((x, y), z) := rfl
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, h0, Module.End.mul_apply]
    simp [a, b, e, blk_apply]
    abel
  have h1 := congrArg LinearMap.det h
  rw [LinearMap.det_conj, det_blk_diag, map_one, mul_one, map_mul, map_mul, map_mul] at h1
  have h2 := congrArg LinearMap.det ha
  have h3 := congrArg LinearMap.det hb
  rw [map_mul, map_one] at h2 h3
  rw [h1]
  linear_combination (LinearMap.det (b 1) * LinearMap.det (b (-1))) * h2 + h3

theorem det_blk_upper (A : M →ₗ[R] M) (B : N →ₗ[R] M) (D : N →ₗ[R] N) : (blk A B 0 D).det = A.det * D.det := by
  have h : blk A B 0 D = blk 1 0 0 D * blk 1 B 0 1 * blk A 0 0 1 := by
    refine LinearMap.ext fun x => ?_; simp [blk_apply]
  rw [h, map_mul, map_mul, det_blk_shear, det_blk_diag, det_blk_diag]; simp [mul_comm]

theorem det_blk_lower (A : M →ₗ[R] M) (C : M →ₗ[R] N) (D : N →ₗ[R] N) : (blk A 0 C D).det = A.det * D.det := by
  have h : (LinearEquiv.prodComm R M N).toLinearMap ∘ₗ blk A 0 C D ∘ₗ (LinearEquiv.prodComm R M N).symm.toLinearMap = blk D C 0 A := by
    refine LinearMap.ext fun x => ?_
    change ((C x.2 + D x.1, A x.2 + (0 : N →ₗ[R] M) x.1) : N × M) = _
    simp [blk_apply, add_comm]
  rw [← LinearMap.det_conj _ (LinearEquiv.prodComm R M N), h, det_blk_upper, mul_comm]

/-- Elimination of a block with an inverse. -/
theorem det_blk_pivot (A : M →ₗ[R] M) (B : N →ₗ[R] M) (C : M →ₗ[R] N) (D D' : N →ₗ[R] N) (h : D' ∘ₗ D = 1) :
    (blk A B C D).det = (A - B ∘ₗ D' ∘ₗ C).det * D.det := by
  have h' : blk A B C D = blk 1 (B ∘ₗ D') 0 1 * blk (A - B ∘ₗ D' ∘ₗ C) 0 C D := by
    refine LinearMap.ext fun x => ?_
    have h1 : D' (D x.2) = x.2 := LinearMap.congr_fun h x.2
    simp [blk_apply, h1, ← add_assoc]
  rw [h', map_mul, det_blk_shear, det_blk_lower, one_mul]

omit [Module.Finite R M] in
theorem det_neg_one : (-1 : Module.End R M).det = (-1) ^ Module.finrank R M := by
  rw [← neg_one_smul R (1 : Module.End R M), LinearMap.det_smul, map_one, mul_one]

/-- The exchange of two equal factors, with a further block. -/
theorem det_blk_swap (X : M →ₗ[R] M) : (blk 0 1 1 X : Module.End R (M × M)).det = (-1) ^ Module.finrank R M := by
  have h : (blk 0 1 1 X : Module.End R (M × M)) = blk 1 1 0 1 * blk (-1) 0 1 1 * blk 1 (-1) 0 1 * blk 1 X 0 1 := by
    refine LinearMap.ext fun x => ?_
    simp [blk_apply]
    abel
  rw [h, map_mul, map_mul, map_mul, det_blk_shear, det_blk_shear, det_blk_shear, det_blk_lower]
  have := det_neg_one (R := R) (M := M)
  simp only [one_mul, mul_one, map_one]
  exact this

/-- The determinant is linear in the image of `(0, 1)`. -/
theorem det_blk_col (X : M →ₗ[R] M) (l : M →ₗ[R] R) (p q : R →ₗ[R] M) (d e : R →ₗ[R] R) (c : R) :
    (blk X (c • p + q) l (c • d + e)).det = c * (blk X p l d).det + (blk X q l e).det := by
  let b := (Module.Free.chooseBasis R M).prod (Module.Basis.singleton Unit R)
  have h : ∀ (p : R →ₗ[R] M) (d : R →ₗ[R] R), (blk X p l d).det
      = b.det (Function.update (blk X 0 l 0 ∘ b) (.inr ()) (p 1, d 1)) := fun p d => by
    have h0 := b.det_comp (blk X p l d) b
    rw [b.det_self, mul_one] at h0
    rw [← h0]
    congr 1; funext i
    rcases i with i | i
    · rw [Function.update_of_ne (by simp)]; simp [b, blk_apply]
    · rw [Function.update_self, Function.comp_apply, Module.Basis.prod_apply]; simp [blk_apply]
  rw [h, h p, h q, ← smul_eq_mul c, ← AlternatingMap.map_update_smul, ← AlternatingMap.map_update_add]
  rfl

/-- **The determinant after a change of rank one** is affine in its coefficient. -/
theorem det_add_smul_rankOne (X : M →ₗ[R] M) (a : M) (l : M →ₗ[R] R) (c : R) :
    (X + c • l.smulRight a).det = X.det + c * (blk X (LinearMap.toSpanSingleton R M (-a)) l 0).det := by
  have h1 : (blk X (c • LinearMap.toSpanSingleton R M (-a) + 0) l (c • 0 + 1)).det = (X + c • l.smulRight a).det := by
    rw [det_blk_pivot X _ l _ 1 (by rw [smul_zero, zero_add]; rfl), smul_zero, zero_add, map_one, mul_one]
    congr 1
    refine LinearMap.ext fun x => ?_
    simp
  rw [← h1, det_blk_col, det_blk_upper_one, add_comm]
where
  det_blk_upper_one : (blk X 0 l 1).det = X.det := by rw [det_blk_lower, map_one, mul_one]

/-- **The determinant after a change of rank one, for an endomorphism with a null vector `r` and a null functional `l`.** -/
theorem det_add_rankOne_of_null (T : Module.End R (M × R)) (u r : M × R) (l v : M × R →ₗ[R] R) (c : R) (hr : T r = 0) (hl : l ∘ₗ T = 0) :
    l (0, 1) * (r.2 * (T + c • v.smulRight u).det) = c * l u * v r * (LinearMap.fst R M R ∘ₗ T ∘ₗ LinearMap.inl R M R).det := by
  set T₀ := LinearMap.fst R M R ∘ₗ T ∘ₗ LinearMap.inl R M R
  have hs : ∀ x : M × R, x = (x.1, 0) + x.2 • (0, 1) := fun x => by ext <;> simp
  have hl' : ∀ x, l (T x) = 0 := fun x => LinearMap.congr_fun hl x
  have key : blk 1 0 (l ∘ₗ LinearMap.inl R M R) (l (0, 1) • 1) * (T + c • v.smulRight u) * blk 1 (LinearMap.toSpanSingleton R M r.1) 0 (r.2 • 1)
      = blk 1 0 0 ((c * l u) • 1) * blk 1 (LinearMap.toSpanSingleton R M (c • u.1)) 0 1 * blk T₀ 0 (v ∘ₗ LinearMap.inl R M R) (v r • 1) := by
    have h1 : ∀ x : M × R, blk 1 0 (l ∘ₗ LinearMap.inl R M R) (l (0, 1) • 1) x = (x.1, l x) := fun x => by
      conv_rhs => rw [hs x, map_add, map_smul]
      simp [blk_apply, mul_comm]
    have h2 : ∀ x : M × R, blk 1 (LinearMap.toSpanSingleton R M r.1) 0 (r.2 • 1) x = (x.1, 0) + x.2 • r := fun x => by
      ext <;> simp [blk_apply, mul_comm]
    refine LinearMap.ext fun x => ?_
    rw [Module.End.mul_apply, Module.End.mul_apply, h2, h1]
    simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smulRight_apply, map_add, map_smul, hr, hl', zero_add]
    refine Prod.ext ?_ ?_
    · simp [blk_apply, T₀, smul_smul, add_smul, mul_comm, mul_left_comm, mul_add, add_assoc]
    · simp [blk_apply]; ring
  have h := congrArg LinearMap.det key
  have hd : ∀ x : R, (x • (1 : R →ₗ[R] R)).det = x := fun x => by simp
  rw [map_mul, map_mul, map_mul, map_mul, det_blk_lower, det_blk_upper, det_blk_diag, det_blk_shear, det_blk_lower, hd, hd, hd, hd, map_one] at h
  linear_combination h

end QOU.LinkCarrier
