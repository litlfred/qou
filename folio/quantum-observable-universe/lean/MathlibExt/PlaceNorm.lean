import MathlibExt.StarGramSchmidt
import Mathlib.Analysis.MeanInequalities

/-!
# Places on a commutative star ring

Reduction theory over a number field `K` runs in the mixed space `E = K ⊗ ℝ` and uses only a
few facts about `E` and its infinite places. This file states them for a commutative star ring
`E` with finitely many *places* `w : ι`: multiplicative maps `|·|_w : E → ℝ` that are
nonnegative, subadditive, invariant under `star`, and turn the squared length `⟪y, y⟫` of
`StarDot` into the sum of the squares `∑ |y_i|_w ^ 2`. Places carry multiplicities `m_w`, of sum
the degree `d`, and the norm is `N(e) = ∏_w |e|_w ^ m_w`. The mixed space of a number field, with
its infinite places, is one example (`NumberField.mixedEmbedding.mixedPlaceNorm`), and so is
every finite product of copies of `ℝ` and `ℂ`.

* `PlaceNorm.Balanced`, `PlaceNorm.SiegelFrame`: balanced elements and Siegel frames of `E^N`.
* `PlaceNorm.nap_dot_sq_le`: Cauchy–Schwarz at a place.
* `PlaceNorm.nap_dot_self_eq`: at a place, the squared length splits over the Gram–Schmidt
  directions.
-/

open StarDot Finset

/-- Places on a commutative star ring `E`, indexed by a finite type `ι`, with multiplicities and
the norm `N(e) = ∏_w |e|_w ^ m_w`. -/
structure PlaceNorm (E : Type*) [CommRing E] [StarRing E] (ι : Type*) [Fintype ι] where
  /-- The absolute value at a place. -/
  nap : ι → E →*₀ ℝ
  nap_nonneg : ∀ w x, 0 ≤ nap w x
  nap_add_le : ∀ w x y, nap w (x + y) ≤ nap w x + nap w y
  nap_neg : ∀ w x, nap w (-x) = nap w x
  nap_star : ∀ w x, nap w (star x) = nap w x
  nap_dot_self : ∀ (w : ι) {n : Type} [Fintype n] (y : n → E),
    nap w (dot y y) = ∑ i, nap w (y i) ^ 2
  /-- The multiplicity of a place. -/
  mult : ι → ℕ
  /-- The degree, the sum of the multiplicities. -/
  deg : ℕ
  sum_mult : ∑ w, mult w = deg
  deg_pos : 0 < deg
  /-- The norm. -/
  norm : E →*₀ ℝ
  norm_apply : ∀ x, norm x = ∏ w, nap w x ^ mult w

namespace PlaceNorm

variable {E : Type*} [CommRing E] [StarRing E] {ι : Type*} [Fintype ι] (P : PlaceNorm E ι)

theorem norm_nonneg (x : E) : 0 ≤ P.norm x := by
  rw [P.norm_apply]
  exact Finset.prod_nonneg fun w _ => pow_nonneg (P.nap_nonneg w x) _

theorem nap_star_mul (w : ι) (a : E) : P.nap w (star a * a) = P.nap w a ^ 2 := by
  rw [map_mul, P.nap_star, sq]

theorem norm_star_mul (a : E) : P.norm (star a * a) = P.norm a ^ 2 := by
  rw [map_mul, P.norm_apply, P.norm_apply, ← Finset.prod_mul_distrib, ← Finset.prod_pow]
  exact Finset.prod_congr rfl fun w _ => by rw [P.nap_star]; ring

theorem nap_sum_le {ι' : Type*} (w : ι) (s : Finset ι') (f : ι' → E) :
    P.nap w (∑ i ∈ s, f i) ≤ ∑ i ∈ s, P.nap w (f i) :=
  Finset.le_sum_of_subadditive (P.nap w) (map_zero _).le (P.nap_add_le w) s f

theorem nap_sub_le (w : ι) (x y : E) : P.nap w (x - y) ≤ P.nap w x + P.nap w y := by
  rw [sub_eq_add_neg]
  exact (P.nap_add_le w _ _).trans (by rw [P.nap_neg])

theorem nap_pos_of_isUnit {e : E} (he : IsUnit e) (w : ι) : 0 < P.nap w e := by
  obtain ⟨u, rfl⟩ := he
  refine (P.nap_nonneg w _).lt_of_ne fun h => ?_
  have := congrArg (P.nap w) u.mul_inv
  rw [map_mul, ← h, zero_mul, map_one] at this
  exact zero_ne_one this

theorem norm_pos_of_isUnit {e : E} (he : IsUnit e) : 0 < P.norm e := by
  rw [P.norm_apply]
  exact Finset.prod_pos fun w _ => pow_pos (P.nap_pos_of_isUnit he w) _

/-- A bound at every place by `q` times another element gives the norm bound by `q ^ d`. -/
theorem norm_le_of_forall_le {q : ℝ} (hq : 0 ≤ q) {x y : E}
    (h : ∀ w, P.nap w x ≤ q * P.nap w y) : P.norm x ≤ q ^ P.deg * P.norm y := by
  rw [P.norm_apply, P.norm_apply]
  calc ∏ w, P.nap w x ^ P.mult w ≤ ∏ w, (q * P.nap w y) ^ P.mult w :=
        Finset.prod_le_prod₀ (fun w _ => pow_nonneg (P.nap_nonneg w x) _)
          fun w _ => pow_le_pow_left₀ (P.nap_nonneg w x) (h w) _
    _ = q ^ P.deg * ∏ w, P.nap w y ^ P.mult w := by
        simp only [mul_pow, Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, P.sum_mult]

/-- `e` is balanced up to `ρ`: at every place, `|e|_w ^ d` is within a factor `ρ` of `N(e)`. -/
def Balanced (ρ : ℝ) (e : E) : Prop :=
  ∀ w : ι, P.nap w e ^ P.deg ≤ ρ * P.norm e ∧ P.norm e ≤ ρ * P.nap w e ^ P.deg

/-- A frame `v` of `E^N` is Siegel for `ρ`, `t`, `c`: its torus coordinates `d_j = ⟪gs_j, gs_j⟫`
are units balanced up to `ρ` with `N(d_j) ≤ t N(d_{j+1})`, and its Gram–Schmidt coefficients
are at most `c` at every place. -/
def SiegelFrame (N : ℕ) (ρ t c : ℝ) (v : ℕ → Fin N → E) : Prop :=
  (∀ j < N, IsUnit (dot (gs v j) (gs v j)) ∧ P.Balanced ρ (dot (gs v j) (gs v j))) ∧
  (∀ j, j + 1 < N → P.norm (dot (gs v j) (gs v j)) ≤ t * P.norm (dot (gs v (j + 1)) (gs v (j + 1)))) ∧
  ∀ j < N, ∀ i < j, ∀ w, P.nap w (coef (gs v i) (v j)) ≤ c

theorem siegelFrame_congr {N : ℕ} {ρ t c : ℝ} {v v' : ℕ → Fin N → E}
    (h : ∀ i < N, v i = v' i) (hv : P.SiegelFrame N ρ t c v) : P.SiegelFrame N ρ t c v' := by
  obtain ⟨h1, h2, h3⟩ := hv
  have hg := gs_congr h
  refine ⟨fun j hj => ?_, fun j hj => ?_, fun j hj i hi w => ?_⟩
  · rw [← hg j hj]
    exact h1 j hj
  · rw [← hg j (by omega), ← hg (j + 1) hj]
    exact h2 j hj
  · rw [← hg i (by omega), ← h j hj]
    exact h3 j hj i hi w

/-! ## Squared lengths at a place -/

theorem nap_dot_le {n : Type} [Fintype n] (w : ι) (x y : n → E) :
    P.nap w (dot x y) ≤ ∑ i, P.nap w (x i) * P.nap w (y i) := by
  refine (P.nap_sum_le w _ _).trans (le_of_eq ?_)
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_mul, P.nap_star]

/-- Cauchy–Schwarz at a place. -/
theorem nap_dot_sq_le {n : Type} [Fintype n] (w : ι) (x y : n → E) :
    P.nap w (dot x y) ^ 2 ≤ P.nap w (dot x x) * P.nap w (dot y y) := by
  rw [P.nap_dot_self, P.nap_dot_self]
  calc P.nap w (dot x y) ^ 2 ≤ (∑ i, P.nap w (x i) * P.nap w (y i)) ^ 2 :=
        pow_le_pow_left₀ (P.nap_nonneg _ _) (P.nap_dot_le w x y) 2
    _ ≤ _ := Finset.sum_mul_sq_le_sq_mul_sq _ _ _

/-- Squared lengths add at a place. -/
theorem nap_dot_self_add {n m : Type} [Fintype n] [Fintype m] (w : ι) (x : n → E) (y : m → E) :
    P.nap w (dot x x + dot y y) = P.nap w (dot x x) + P.nap w (dot y y) := by
  have : dot x x + dot y y = dot (Sum.elim x y) (Sum.elim x y) := by
    simp [dot, Fintype.sum_sum_type]
  rw [this, P.nap_dot_self, P.nap_dot_self, P.nap_dot_self, Fintype.sum_sum_type]
  simp

theorem sum_dot_self_eq {n : Type} [Fintype n] (s : Finset ℕ) (z : ℕ → n → E) :
    ∑ i ∈ s, dot (z i) (z i) =
      dot (fun p : s × n => z p.1 p.2) (fun p : s × n => z p.1 p.2) := by
  simp only [dot, Fintype.sum_prod_type]
  exact (Finset.sum_coe_sort s fun i => ∑ j, star (z i j) * z i j).symm

theorem nap_sum_dot_self {n : Type} [Fintype n] (w : ι) (s : Finset ℕ) (z : ℕ → n → E) :
    P.nap w (∑ i ∈ s, dot (z i) (z i)) = ∑ i ∈ s, P.nap w (dot (z i) (z i)) := by
  rw [sum_dot_self_eq, P.nap_dot_self, Fintype.sum_prod_type]
  simp only [← P.nap_dot_self]
  exact Finset.sum_coe_sort s fun i => P.nap w (dot (z i) (z i))

/-! ## Frames -/

section Frame

variable {n : Type} [Fintype n] (v : ℕ → n → E)

/-- The squared length splits over the Gram–Schmidt directions below `k`. -/
theorem dot_self_eq_proj_add {k : ℕ} (hu : ∀ i < k, IsUnit (dot (gs v i) (gs v i)))
    (y : n → E) :
    dot y y = dot (proj v k y) (proj v k y) +
      ∑ i ∈ range k, dot (coef (gs v i) y • gs v i) (coef (gs v i) y • gs v i) := by
  induction k with
  | zero => simp [proj]
  | succ k ih =>
    rw [ih fun i hi => hu i (by omega), dot_proj_proj_succ v hu, Finset.sum_range_succ,
      dot_smul_left, dot_smul_right, ← mul_assoc]
    abel

theorem nap_dot_self_eq {k : ℕ} (hu : ∀ i < k, IsUnit (dot (gs v i) (gs v i)))
    (w : ι) (y : n → E) :
    P.nap w (dot y y) = P.nap w (dot (proj v k y) (proj v k y)) +
      ∑ i ∈ range k, P.nap w (coef (gs v i) y) ^ 2 * P.nap w (dot (gs v i) (gs v i)) := by
  rw [dot_self_eq_proj_add v hu, sum_dot_self_eq, P.nap_dot_self_add,
    ← sum_dot_self_eq (range k) (fun i => coef (gs v i) y • gs v i), P.nap_sum_dot_self]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [dot_smul_left, dot_smul_right, ← mul_assoc, map_mul, P.nap_star_mul]

theorem nap_proj_le {k : ℕ} (hu : ∀ i < k, IsUnit (dot (gs v i) (gs v i)))
    (w : ι) (y : n → E) :
    P.nap w (dot (proj v k y) (proj v k y)) ≤ P.nap w (dot y y) := by
  rw [P.nap_dot_self_eq v hu w y]
  exact le_add_of_nonneg_right (Finset.sum_nonneg fun i _ =>
    mul_nonneg (sq_nonneg _) (P.nap_nonneg _ _))

/-- The squared length of a frame vector at a place. -/
theorem nap_dot_v {j : ℕ} (hu : ∀ i < j + 1, IsUnit (dot (gs v i) (gs v i))) (w : ι) :
    P.nap w (dot (v j) (v j)) = ∑ i ∈ range (j + 1),
      P.nap w (coef (gs v i) (v j)) ^ 2 * P.nap w (dot (gs v i) (gs v i)) := by
  rw [P.nap_dot_self_eq v hu w, proj_v v hu (Nat.lt_succ_self j)]
  simp [dot]

end Frame

end PlaceNorm
