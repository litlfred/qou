import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Sign.Basic
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The signed count of the faces of a simplex that contain a point

Let `K` be a linearly ordered commutative ring and `V = Kⁿ⁺¹`. For `n + 1` vectors `X₀, …, Xₙ`
of `V` (the lifted vertices of an `n`-simplex) and `y ∈ V`, the **degree** `deg X y` is the sign
of `det X` if `y` lies in the closed cone on the `Xᵢ`, and `0` otherwise.

**The degree is a cocycle** (`sum_deg_faces`). Let `X₀, …, Xₙ₊₁` be `n + 2` vectors on which some
linear functional is positive, and let `y` be generic: no nonzero multiple of `y` is a combination
of the `Xₖ` with two of them left out. Then `Σⱼ (-1)ʲ deg (X without Xⱼ) y = 0`.

**Why.** With `lⱼ = (-1)ʲ det (X without Xⱼ)` one has `Σ lⱼ Xⱼ = 0` (`plucker`), so if the `lⱼ`
are not all zero, some are positive and some negative. Write `M y = Σ mₖ Xₖ` with `M > 0`. The
representations of multiples of `y` form the pencil spanned by `m` and `l`, and `y` is in the cone
that omits `Xⱼ` exactly when the member of the pencil that vanishes at `j` is nonnegative. Moving
along the pencil, the nonnegative members form a segment; one end is a facet with `lⱼ > 0`, the
other a facet with `lⱼ < 0`. So the count is `1 - 1` or `0`.

No division is used: every statement is over a linearly ordered commutative ring.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.OrderedConeCocycle

open Finset Matrix

section commRing

variable {K : Type*} [CommRing K] {n : ℕ}

/-- **The Plücker relation**: `Σⱼ (-1)ʲ det (X without Xⱼ) Xⱼ = 0`. -/
theorem plucker (X : Fin (n + 2) → Fin (n + 1) → K) :
    ∑ j : Fin (n + 2), ((-1 : K) ^ (j : ℕ) * (Matrix.of (X ∘ j.succAbove)).det) • X j = 0 := by
  funext r
  let N : Matrix (Fin (n + 2)) (Fin (n + 2)) K := Matrix.of fun j => Fin.cons (X j r) (X j)
  have h0 : N.det = 0 :=
    Matrix.det_zero_of_column_eq (i := 0) (j := r.succ) (Fin.succ_ne_zero r).symm fun j => by
      simp [N]
  have h1 := Matrix.det_succ_column N 0
  rw [h0] at h1
  rw [Finset.sum_apply, Pi.zero_apply, h1]
  refine Finset.sum_congr rfl fun j _ => ?_
  have hsub : N.submatrix j.succAbove (Fin.succAbove 0) = Matrix.of (X ∘ j.succAbove) := by
    ext a b; simp [N]
  rw [hsub]
  simp only [Pi.smul_apply, smul_eq_mul, N, Matrix.of_apply, Fin.cons_zero, Fin.val_zero, add_zero]
  ring

/-- The Cramer coordinates of `y`: `det X` times its coordinates in terms of the `Xᵢ`. -/
def coord (X : Fin (n + 1) → Fin (n + 1) → K) (y : Fin (n + 1) → K) : Fin (n + 1) → K :=
  Matrix.vecMul y (Matrix.of X).adjugate

/-- **Cramer's rule**: `det X • y` is the combination of the `Xᵢ` with the Cramer coordinates. -/
theorem det_smul_eq (X : Fin (n + 1) → Fin (n + 1) → K) (y : Fin (n + 1) → K) :
    (Matrix.of X).det • y = ∑ i, coord X y i • X i := by
  have h : Matrix.vecMul (Matrix.vecMul y (Matrix.of X).adjugate) (Matrix.of X) =
      (Matrix.of X).det • y := by
    rw [Matrix.vecMul_vecMul, Matrix.adjugate_mul, Matrix.vecMul_smul, Matrix.vecMul_one]
  rw [← h]
  funext r
  change _ = (∑ i, Matrix.vecMul y (Matrix.of X).adjugate i • X i) r
  simp [Matrix.vecMul, dotProduct, Finset.sum_apply]

/-- A relation among the `Xᵢ` is killed by `det X`. -/
theorem det_mul_eq_zero {X : Fin (n + 1) → Fin (n + 1) → K} {c : Fin (n + 1) → K}
    (hc : ∑ i, c i • X i = 0) (i : Fin (n + 1)) : (Matrix.of X).det * c i = 0 := by
  have h : Matrix.vecMul c (Matrix.of X) = 0 := by
    rw [← hc]; funext r; simp [Matrix.vecMul, dotProduct, Finset.sum_apply]
  have h2 : Matrix.vecMul (Matrix.vecMul c (Matrix.of X)) (Matrix.of X).adjugate =
      (Matrix.of X).det • c := by
    rw [Matrix.vecMul_vecMul, Matrix.mul_adjugate, Matrix.vecMul_smul, Matrix.vecMul_one]
  rw [h, Matrix.zero_vecMul] at h2
  exact (congrFun h2 i).symm

/-- `n + 1` vectors in the span of `n` vectors, up to a multiple each, have determinant `0` up to
the product of the multiples. -/
theorem prod_mul_det_eq_zero {W : Fin n → Fin (n + 1) → K} {X : Fin (n + 1) → Fin (n + 1) → K}
    {r : Fin (n + 1) → K} {c : Fin (n + 1) → Fin n → K}
    (h : ∀ i, r i • X i = ∑ j, c i j • W j) : (∏ i, r i) * (Matrix.of X).det = 0 := by
  let C : Matrix (Fin (n + 1)) (Fin (n + 1)) K := Matrix.of fun i => Fin.cons 0 (c i)
  let W' : Matrix (Fin (n + 1)) (Fin (n + 1)) K := Matrix.of (Fin.cons 0 W)
  have hC : C.det = 0 := Matrix.det_eq_zero_of_column_eq_zero 0 fun i => by simp [C]
  have e : (Matrix.of fun i j => r i * X i j) = C * W' := by
    ext i j
    have := congrFun (h i) j
    simp only [Pi.smul_apply, smul_eq_mul, Finset.sum_apply] at this
    simp [Matrix.mul_apply, C, W', Fin.sum_univ_succ, this]
  have h2 := congrArg Matrix.det e
  rw [Matrix.det_mul, hC, zero_mul, Matrix.det_mul_column] at h2
  exact h2

end commRing

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

section pencil

variable {ι : Type*}

/-- The member of the pencil of `m` and `l` that vanishes at `j`, with the sign that makes its
leading coefficient positive, is nonnegative. -/
def OnFacet (m l : ι → K) (j : ι) : Prop := ∀ k, 0 ≤ l j * (m k * l j - m j * l k)

omit [IsStrictOrderedRing K] in
theorem onFacet_neg {m l : ι → K} {j : ι} : OnFacet m (-l) j ↔ OnFacet m l j := by
  refine forall_congr' fun k => ?_
  rw [show (-l) j * (m k * (-l) j - m j * (-l) k) = l j * (m k * l j - m j * l k) by
    simp only [Pi.neg_apply]; ring]

theorem onFacet_unique {m l : ι → K}
    (hgen : ∀ i j, i ≠ j → l j ≠ 0 → m i * l j - m j * l i ≠ 0)
    {j j' : ι} (hj : 0 < l j) (hj' : 0 < l j') (F : OnFacet m l j) (F' : OnFacet m l j') :
    j = j' := by
  by_contra hne
  have h1 := nonneg_of_mul_nonneg_right (F j') hj
  have h2 := nonneg_of_mul_nonneg_right (F' j) hj'
  exact hgen j' j (Ne.symm hne) hj.ne' (le_antisymm (by linarith) h1)

theorem exists_onFacet_neg [Fintype ι] [DecidableEq ι] {m l : ι → K} (hneg : ∃ k, l k < 0) {j : ι} (hj : 0 < l j)
    (F : OnFacet m l j) : ∃ k, l k < 0 ∧ OnFacet m l k := by
  set N := univ.filter fun k => l k < 0 with hNdef
  have mem : ∀ k, k ∈ N ↔ l k < 0 := fun k => by simp [hNdef]
  have hN : N.Nonempty := hneg.imp fun k hk => (mem k).2 hk
  let f : ι → K := fun k => m k * ∏ i ∈ N.erase k, -l i
  obtain ⟨k, hkN, hmin⟩ := N.exists_min_image f hN
  have hk := (mem k).1 hkN
  have hprod : ∀ i ∈ N, ∀ s ⊆ N, 0 < ∏ i ∈ s, -l i := fun _ _ s hs =>
    Finset.prod_pos fun i hi => neg_pos.2 ((mem i).1 (hs hi))
  -- cross-multiplied form of the minimality
  have key : ∀ i, l i < 0 → m k * -l i ≤ m i * -l k := by
    intro i hi
    have hiN := (mem i).2 hi
    have hP := hprod k hkN N subset_rfl
    have e : ∀ a ∈ N, f a * -l a = m a * ∏ i ∈ N, -l i := fun a ha => by
      simp only [f]; rw [mul_assoc, Finset.prod_erase_mul _ _ ha]
    have h1 := mul_le_mul_of_nonneg_right (hmin i hiN)
      (mul_pos (neg_pos.2 hk) (neg_pos.2 hi)).le
    have h2 : (∏ i ∈ N, -l i) * (m k * -l i) ≤ (∏ i ∈ N, -l i) * (m i * -l k) := by
      calc _ = f k * -l k * -l i := by rw [e k hkN]; ring
        _ = f k * (-l k * -l i) := by ring
        _ ≤ f i * (-l k * -l i) := h1
        _ = f i * -l i * -l k := by ring
        _ = _ := by rw [e i hiN]; ring
    exact le_of_mul_le_mul_left h2 hP
  refine ⟨k, hk, fun i => mul_nonneg_of_nonpos_of_nonpos hk.le ?_⟩
  have hF : ∀ i, 0 ≤ m i * l j - m j * l i := fun i => nonneg_of_mul_nonneg_right (F i) hj
  rcases le_or_gt 0 (l i) with hi | hi
  · -- `m i l j ≥ m j l i` and `m k l j ≥ m j l k`
    have h1 := hF i
    have h2 := hF k
    refine nonpos_of_mul_nonpos_right (a := l j) ?_ hj
    nlinarith [mul_nonneg h1 (neg_pos.2 hk).le, mul_nonneg h2 hi]
  · nlinarith [key i hi]

/-- **The signed count of the facets that contain a generic point is zero.** -/
theorem sum_sign_onFacet [Fintype ι] [DecidableEq ι] {m l : ι → K} (hpos : ∃ i, 0 < l i) (hneg : ∃ i, l i < 0)
    (hgen : ∀ i j, i ≠ j → l j ≠ 0 → m i * l j - m j * l i ≠ 0) :
    ∑ j, {j | OnFacet m l j}.indicator (fun j => ((SignType.sign (l j) : SignType) : ℤ)) j = 0 := by
  have hgen' : ∀ i j, i ≠ j → (-l) j ≠ 0 → m i * (-l) j - m j * (-l) i ≠ 0 := by
    intro i j hij hj h
    refine hgen i j hij (by simpa using hj) ?_
    simp only [Pi.neg_apply] at h; linear_combination -h
  -- the facet with `l > 0`, if any, and the one with `l < 0`
  by_cases h : ∃ j, 0 < l j ∧ OnFacet m l j
  · obtain ⟨a, ha, Fa⟩ := h
    obtain ⟨b, hb, Fb⟩ := exists_onFacet_neg hneg ha Fa
    have hab : a ≠ b := fun e => by rw [e] at ha; exact absurd ha hb.not_gt
    rw [← Finset.add_sum_erase _ _ (mem_univ a),
      ← Finset.add_sum_erase _ _ (mem_erase.2 ⟨hab.symm, mem_univ b⟩),
      Set.indicator_of_mem (show a ∈ {j | OnFacet m l j} from Fa),
      Set.indicator_of_mem (show b ∈ {j | OnFacet m l j} from Fb), sign_pos ha, sign_neg hb,
      Finset.sum_eq_zero]
    · simp
    · intro c hc
      have hcb := (mem_erase.1 hc).1
      have hca := (mem_erase.1 (mem_erase.1 hc).2).1
      by_cases Fc : OnFacet m l c
      · rw [Set.indicator_of_mem (show c ∈ {j | OnFacet m l j} from Fc)]
        rcases lt_trichotomy (l c) 0 with h | h | h
        · exact absurd (onFacet_unique hgen' (by simpa using h) (by simpa using hb)
            (onFacet_neg.2 Fc) (onFacet_neg.2 Fb)) hcb
        · simp [h]
        · exact absurd (onFacet_unique hgen h ha Fc Fa) hca
      · exact Set.indicator_of_notMem Fc _
  · refine Finset.sum_eq_zero fun c _ => ?_
    by_cases Fc : OnFacet m l c
    · rw [Set.indicator_of_mem (show c ∈ {j | OnFacet m l j} from Fc)]
      rcases lt_trichotomy (l c) 0 with hc | hc | hc
      · obtain ⟨k, hk, Fk⟩ := exists_onFacet_neg (l := -l) (hpos.imp fun i hi => by simpa using hi)
          (show 0 < (-l) c by simpa using hc) (onFacet_neg.2 Fc)
        exact absurd ⟨k, by simpa using hk, onFacet_neg.1 Fk⟩ h
      · simp [hc]
      · exact absurd ⟨c, hc, Fc⟩ h
    · exact Set.indicator_of_notMem Fc _

end pencil

variable {n : ℕ}

/-- The closed cone on the vectors `Xᵢ`: some positive multiple of `y` is a nonnegative
combination. -/
def cone {ι : Type*} [Fintype ι] {V : Type*} [AddCommGroup V] [Module K V] (X : ι → V) : Set V :=
  {y | ∃ r : K, 0 < r ∧ ∃ c : ι → K, (∀ i, 0 ≤ c i) ∧ r • y = ∑ i, c i • X i}

/-- When `det X ≠ 0`, the cone is cut out by the signs of the Cramer coordinates. -/
theorem mem_cone_iff {X : Fin (n + 1) → Fin (n + 1) → K} (hX : (Matrix.of X).det ≠ 0)
    {y : Fin (n + 1) → K} :
    y ∈ cone (K := K) X ↔ ∀ i, 0 ≤ (Matrix.of X).det * coord X y i := by
  constructor
  · rintro ⟨r, hr, c, hc, h⟩ i
    have h0 : ∑ i, (r * coord X y i - (Matrix.of X).det * c i) • X i = 0 := by
      simp only [sub_smul, Finset.sum_sub_distrib, MulAction.mul_smul, ← Finset.smul_sum]
      rw [← det_smul_eq, ← h, smul_comm, sub_self]
    have h1 := (mul_eq_zero.1 (det_mul_eq_zero h0 i)).resolve_left hX
    refine nonneg_of_mul_nonneg_right (a := r) ?_ hr
    have : r * ((Matrix.of X).det * coord X y i) =
        (Matrix.of X).det * (Matrix.of X).det * c i := by
      linear_combination (Matrix.of X).det * h1
    rw [this]
    exact mul_nonneg (mul_self_nonneg _) (hc i)
  · intro h
    refine ⟨_, mul_self_pos.2 hX, _, h, ?_⟩
    simp only [MulAction.mul_smul, ← Finset.smul_sum]
    rw [← det_smul_eq]

/-- If a Cramer coordinate of a point of the cone vanishes, the point is in the cone of a face. -/
theorem mem_cone_face {X : Fin (n + 1) → Fin (n + 1) → K} (hX : (Matrix.of X).det ≠ 0)
    {y : Fin (n + 1) → K} (hy : y ∈ cone (K := K) X) {i : Fin (n + 1)} (hi : coord X y i = 0) :
    y ∈ cone (K := K) (X ∘ i.succAbove) := by
  have h := (mem_cone_iff hX).1 hy
  refine ⟨_, mul_self_pos.2 hX, _, fun a => h (i.succAbove a), ?_⟩
  simp only [MulAction.mul_smul, ← Finset.smul_sum]
  congr 1
  rw [det_smul_eq, Fin.sum_univ_succAbove _ i, hi, zero_smul, zero_add]
  rfl

/-- Vectors in the cone on `n` vectors have determinant `0`. -/
theorem det_eq_zero_of_mem_cone {W : Fin n → Fin (n + 1) → K} {X : Fin (n + 1) → Fin (n + 1) → K}
    (h : ∀ i, X i ∈ cone (K := K) W) : (Matrix.of X).det = 0 := by
  choose r hr c _ hrc using h
  exact (mul_eq_zero.1 (prod_mul_det_eq_zero hrc)).resolve_left
    (Finset.prod_pos fun i _ => hr i).ne'

/-- **The degree** of the simplex with lifted vertices `X` at `y`: the sign of `det X` on the cone
of `X`, and `0` off it. -/
def deg (X : Fin (n + 1) → Fin (n + 1) → K) : (Fin (n + 1) → K) → ℤ :=
  (cone (K := K) X).indicator fun _ => ((SignType.sign (Matrix.of X).det : SignType) : ℤ)

omit [IsStrictOrderedRing K] in
theorem deg_of_det_eq_zero {X : Fin (n + 1) → Fin (n + 1) → K} (h : (Matrix.of X).det = 0) :
    deg X = 0 := by
  funext y; simp [deg, h]

omit [IsStrictOrderedRing K] in
theorem deg_of_notMem {X : Fin (n + 1) → Fin (n + 1) → K} {y : Fin (n + 1) → K}
    (h : y ∉ cone (K := K) X) : deg X y = 0 := Set.indicator_of_notMem h _

omit [IsStrictOrderedRing K] in
theorem deg_of_mem {X : Fin (n + 1) → Fin (n + 1) → K} {y : Fin (n + 1) → K}
    (h : y ∈ cone (K := K) X) : deg X y = ((SignType.sign (Matrix.of X).det : SignType) : ℤ) :=
  Set.indicator_of_mem h _

/-- `y` is special for `X` at `i`, `j`: a nonzero multiple of `y` is a combination of the `Xₖ`
with `Xᵢ` and `Xⱼ` left out. -/
def Special (X : Fin (n + 2) → Fin (n + 1) → K) (i j : Fin (n + 2)) (y : Fin (n + 1) → K) : Prop :=
  ∃ r : K, r ≠ 0 ∧ ∃ c : Fin (n + 2) → K, c i = 0 ∧ c j = 0 ∧ r • y = ∑ k, c k • X k

/-- The special points lie in a finite union of hyperplanes: some nonzero `ψ` kills every special
point of `X` at `i`, `j`. -/
theorem exists_kill_special (X : Fin (n + 2) → Fin (n + 1) → K) {i j : Fin (n + 2)} (hij : i ≠ j) :
    ∃ ψ : Fin (n + 1) → K, ψ ≠ 0 ∧ ∀ y, Special X i j y → y ⬝ᵥ ψ = 0 := by
  obtain ⟨a, rfl⟩ := Fin.exists_succAbove_eq hij.symm
  let N : Matrix (Fin (n + 1)) (Fin (n + 1)) K := Matrix.of (Function.update (X ∘ i.succAbove) a 0)
  have hN : N.det = 0 := Matrix.det_eq_zero_of_row_eq_zero a fun b => by simp [N]
  obtain ⟨ψ, hψ, h⟩ := Matrix.exists_mulVec_eq_zero_iff.2 hN
  have hk : ∀ b, b ≠ a → X (i.succAbove b) ⬝ᵥ ψ = 0 := fun b hb => by
    have := congrFun h b
    simpa [Matrix.mulVec, N, Function.update_of_ne hb] using this
  refine ⟨ψ, hψ, fun y ⟨r, hr, c, hi, hj, hc⟩ => ?_⟩
  have h1 : (r • y) ⬝ᵥ ψ = 0 := by
    rw [hc, Fin.sum_univ_succAbove _ i, hi, zero_smul, zero_add, sum_dotProduct]
    refine Finset.sum_eq_zero fun b _ => ?_
    rw [smul_dotProduct]
    by_cases hb : b = a
    · rw [hb, hj, zero_smul]
    · rw [hk b hb, smul_zero]
  rw [smul_dotProduct, smul_eq_mul] at h1
  exact (mul_eq_zero.1 h1).resolve_left hr

theorem sign_coe_neg_one_pow_mul (j : ℕ) (d : K) :
    ((SignType.sign ((-1 : K) ^ j * d) : SignType) : ℤ) =
      (-1) ^ j * ((SignType.sign d : SignType) : ℤ) := by
  rw [sign_mul, SignType.coe_mul, sign_pow, SignType.coe_pow,
    sign_neg (neg_one_lt_zero : (-1 : K) < 0)]
  simp

/-- **The degree is a cocycle.** For `n + 2` vectors on which a linear functional is positive and
a generic `y`, the alternating sum of the degrees of the faces is zero. -/
theorem sum_deg_faces (X : Fin (n + 2) → Fin (n + 1) → K) (φ : (Fin (n + 1) → K) →ₗ[K] K)
    (hφ : ∀ k, 0 < φ (X k)) {y : Fin (n + 1) → K} (hy : ∀ i j, i ≠ j → ¬ Special X i j y) :
    ∑ j : Fin (n + 2), (-1) ^ (j : ℕ) * deg (X ∘ j.succAbove) y = 0 := by
  by_cases hall : ∀ j : Fin (n + 2), (Matrix.of (X ∘ j.succAbove)).det = 0
  · exact Finset.sum_eq_zero fun j _ => by simp [deg_of_det_eq_zero (hall j)]
  push_neg at hall
  obtain ⟨j₀, hD⟩ := hall
  set l : Fin (n + 2) → K := fun j => (-1) ^ (j : ℕ) * (Matrix.of (X ∘ j.succAbove)).det with hl
  have hrel : ∑ k, l k • X k = 0 := plucker X
  have hl0 : ∀ j, l j = 0 ↔ (Matrix.of (X ∘ j.succAbove)).det = 0 := fun j => by
    simp [hl]
  -- signs of both kinds occur
  have hsum : ∑ k, l k * φ (X k) = 0 := by
    have := congrArg φ hrel
    simpa using this
  have hne : l j₀ ≠ 0 := (hl0 j₀).not.2 hD
  have hpos : ∃ i, 0 < l i := by
    by_contra hc; push_neg at hc
    have := (Finset.sum_eq_zero_iff_of_nonpos fun i _ =>
      mul_nonpos_of_nonpos_of_nonneg (hc i) (hφ i).le).1 hsum j₀ (mem_univ _)
    exact (mul_ne_zero hne (hφ j₀).ne') this
  have hneg : ∃ i, l i < 0 := by
    by_contra hc; push_neg at hc
    have := (Finset.sum_eq_zero_iff_of_nonneg fun i _ =>
      mul_nonneg (hc i) (hφ i).le).1 hsum j₀ (mem_univ _)
    exact (mul_ne_zero hne (hφ j₀).ne') this
  -- a positive multiple of `y` in terms of all the `X k`
  obtain ⟨M, hM, m, hm⟩ : ∃ M : K, 0 < M ∧ ∃ m : Fin (n + 2) → K, M • y = ∑ k, m k • X k := by
    have hc := det_smul_eq (X ∘ j₀.succAbove) y
    set c := coord (X ∘ j₀.succAbove) y
    refine ⟨_, mul_self_pos.2 hD, Fin.insertNth j₀ 0
      fun a => (Matrix.of (X ∘ j₀.succAbove)).det * c a, ?_⟩
    rw [Fin.sum_univ_succAbove _ j₀]
    simp only [Fin.insertNth_apply_same, zero_smul, zero_add, Fin.insertNth_apply_succAbove,
      MulAction.mul_smul, ← Finset.smul_sum]
    exact congrArg _ hc
  -- the member of the pencil that vanishes at `j`
  have hpen : ∀ j, (l j * M) • y = ∑ k, (m k * l j - m j * l k) • X k := fun j => by
    simp only [sub_smul, Finset.sum_sub_distrib, MulAction.mul_smul, ← Finset.smul_sum, hrel, smul_zero,
      sub_zero]
    rw [hm, Finset.smul_sum]
    exact Finset.sum_congr rfl fun k _ => smul_comm _ _ _
  have hgen : ∀ i j, i ≠ j → l j ≠ 0 → m i * l j - m j * l i ≠ 0 := fun i j hij hj h =>
    hy i j hij ⟨l j * M, mul_ne_zero hj hM.ne', _, h, by ring, hpen j⟩
  rw [← sum_sign_onFacet hpos hneg hgen]
  refine Finset.sum_congr rfl fun j _ => ?_
  by_cases hj : l j = 0
  · rw [deg_of_det_eq_zero ((hl0 j).1 hj)]
    by_cases Fj : OnFacet m l j
    · rw [Set.indicator_of_mem (show j ∈ {j | OnFacet m l j} from Fj)]; simp [hj]
    · rw [Set.indicator_of_notMem (show j ∉ {j | OnFacet m l j} from Fj)]; simp
  have hmem : y ∈ cone (K := K) (X ∘ j.succAbove) ↔ OnFacet m l j := by
    constructor
    · rintro ⟨r, hr, c, hc, hrc⟩
      let ν : Fin (n + 2) → K := Fin.insertNth j 0 c
      have hνj : ν j = 0 := by simp [ν]
      have hν0 : ∀ k, 0 ≤ ν k := fun k => by
        rcases Fin.eq_self_or_eq_succAbove j k with rfl | ⟨a, rfl⟩
        · exact hνj.ge
        · simpa [ν] using hc a
      have hν : r • y = ∑ k, ν k • X k := by
        rw [Fin.sum_univ_succAbove _ j, hνj, zero_smul, zero_add, hrc]
        simp [ν]
      -- a relation that vanishes at `j`
      let ρ : Fin (n + 2) → K := fun k => M * l j * ν k - r * (m k * l j - m j * l k)
      have hρj : ρ j = 0 := by simp only [ρ, hνj]; ring
      have hρ : ∑ k, ρ k • X k = 0 := by
        have h1 : ∑ k, (M * l j * ν k) • X k = (M * l j * r) • y := by
          rw [MulAction.mul_smul, hν, Finset.smul_sum]
          exact Finset.sum_congr rfl fun k _ => MulAction.mul_smul _ _ _
        have h2 : ∑ k, (r * (m k * l j - m j * l k)) • X k = (r * (l j * M)) • y := by
          rw [MulAction.mul_smul, hpen j, Finset.smul_sum]
          exact Finset.sum_congr rfl fun k _ => MulAction.mul_smul _ _ _
        simp only [ρ, sub_smul, Finset.sum_sub_distrib]
        rw [h1, h2, ← sub_smul, show M * l j * r - r * (l j * M) = 0 by ring, zero_smul]
      have hρ0 : ∀ k, ρ k = 0 := fun k => by
        rcases Fin.eq_self_or_eq_succAbove j k with rfl | ⟨a, rfl⟩
        · exact hρj
        · rw [Fin.sum_univ_succAbove _ j, hρj, zero_smul, zero_add] at hρ
          have := det_mul_eq_zero (X := X ∘ j.succAbove) (c := ρ ∘ j.succAbove) hρ a
          exact (mul_eq_zero.1 this).resolve_left ((hl0 j).not.1 hj)
      intro k
      refine nonneg_of_mul_nonneg_right (a := r) ?_ hr
      have : r * (l j * (m k * l j - m j * l k)) = M * (l j * l j) * ν k := by
        have := hρ0 k; simp only [ρ] at this; linear_combination -(l j) * this
      rw [this]
      exact mul_nonneg (mul_nonneg hM.le (mul_self_nonneg _)) (hν0 k)
    · intro F
      refine ⟨l j * (l j * M), ?_, fun a => l j * (m (j.succAbove a) * l j - m j * l (j.succAbove a)),
        fun a => F _, ?_⟩
      · rw [← mul_assoc]; exact mul_pos (mul_self_pos.2 hj) hM
      · rw [MulAction.mul_smul, hpen j, Fin.sum_univ_succAbove _ j,
          show m j * l j - m j * l j = 0 by ring, zero_smul, zero_add, Finset.smul_sum]
        simp only [smul_smul, Function.comp_apply]
  by_cases Fj : OnFacet m l j
  · rw [Set.indicator_of_mem (show j ∈ {j | OnFacet m l j} from Fj), deg_of_mem (hmem.2 Fj)]
    exact (sign_coe_neg_one_pow_mul _ _).symm
  · rw [Set.indicator_of_notMem (show j ∉ {j | OnFacet m l j} from Fj),
      deg_of_notMem (hmem.not.2 Fj), mul_zero]

end MathlibExt.OrderedConeCocycle
