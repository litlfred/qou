/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.FilteredSkewNoetherian
import MathlibExt.QSerreIdentities
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.FreeAlgebra
import Mathlib.RingTheory.Polynomial.Basic

/-!
# `U_q⁺(sl_{n+1})` is left Noetherian

`U_q⁺(sl_{m+1})` over a commutative ring `R`: generators `E₀, …, E_{m−1}`, with `E_i E_j = E_j E_i`
for `|i − j| ≥ 2` and the quantum Serre relations for `|i − j| = 1` (`QSerre.serre`). When `q`
and `q + q⁻¹` are units and `R` is Noetherian, it is left Noetherian (`isNoetherianRing`), for
every `m`.

Proof by induction on `m`: `U⁺(sl_{n+2})` is obtained from the image of `U⁺(sl_{n+1})` by adjoining
the column root vectors `y_i = [E_i, [E_{i+1}, …, [E_{n−1}, E_n]_q …]_q]_q` one at a time
(`col`), each step a filtered skew extension (`FilteredSkew.isNoetherianRing_closure`) for a
grading automorphism (`scale`); the left Noetherian theorem is `isNoetherianRing`, the right
one `isNoetherianRing_op` (anti-automorphism `E_i ↦ E_i`). The relations used: `E_k` commutes with `y_i` unless
`k ∈ {i − 1, i}`; `y_i E_i = q E_i y_i` (`col_mul_e_self`); `y_i y_j = q y_j y_i` for `j < i`. The last
two families rest on the `U_q⁺(sl₄)` identities `QSerre.two_smul_comm_root`,
`QSerre.two_smul_serre_root`, which need `q + q⁻¹` invertible.

**Open: is the hypothesis on `q + q⁻¹` necessary?** It is used only to derive the root-vector
relations above; at `q = 1` the Serre relations give only `2 [[b, a], [b, c]] = 0`. That
`U_q⁺(sl_n)` can fail to be Noetherian when `q + q⁻¹` is not a unit (for instance over `𝔽₂`
with `q = 1`) is not proved here; nobody should read the hypothesis as shown to be necessary.
-/

set_option autoImplicit false

namespace UqPlus

open QSerre

variable {R : Type*} [CommRing R] (q : R)

local notation "ι" => FreeAlgebra.ι R

/-- Adjacent indices. -/
def Adj {m : ℕ} (i j : Fin m) : Prop := i.val + 1 = j.val ∨ j.val + 1 = i.val

/-- Far-apart indices. -/
def Far {m : ℕ} (i j : Fin m) : Prop := i.val + 1 < j.val ∨ j.val + 1 < i.val

/-- The relations of `U_q⁺` of type `A_m`. -/
inductive Rel (m : ℕ) : FreeAlgebra R (Fin m) → FreeAlgebra R (Fin m) → Prop
  | comm {i j : Fin m} (h : Far i j) : Rel m (ι i * ι j) (ι j * ι i)
  | serre {i j : Fin m} (h : Adj i j) : Rel m (serre q (ι i) (ι j)) 0

/-- `U_q⁺(sl_{m+1})`. -/
abbrev Up (m : ℕ) : Type _ := RingQuot (Rel q m)

variable {m : ℕ}

/-- The generators. -/
noncomputable def E (i : Fin m) : Up q m := RingQuot.mkAlgHom R (Rel q m) (ι i)

theorem E_comm {i j : Fin m} (h : Far i j) : E q i * E q j = E q j * E q i := by
  simp only [E, ← map_mul]
  exact RingQuot.mkAlgHom_rel R (Rel.comm h)

theorem E_serre {i j : Fin m} (h : Adj i j) : serre q (E q i) (E q j) = 0 := by
  have h' := RingQuot.mkAlgHom_rel R (Rel.serre (q := q) h)
  simpa [serre, E, map_sub, map_add, map_mul, map_smul] using h'

theorem adjoin_E : Algebra.adjoin R (Set.range (E q (m := m))) = ⊤ := by
  have hr : Set.range (E q (m := m)) =
      RingQuot.mkAlgHom R (Rel q m) '' Set.range (FreeAlgebra.ι R) := by
    rw [← Set.range_comp]; rfl
  rw [hr, ← AlgHom.map_adjoin, FreeAlgebra.adjoin_range_ι, Algebra.map_top, AlgHom.range_eq_top]
  exact RingQuot.mkAlgHom_surjective R (Rel q m)

/-! ## Generic commutation lemmas -/

section Generic

variable {A : Type*} [Ring A] [Algebra R A]

theorem comm_br {x u v : A} (hu : x * u = u * x) (hv : x * v = v * x) :
    x * br q u v = br q u v * x := by
  simp only [br, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, ← mul_assoc, hu]
  simp only [mul_assoc, hv]
  simp only [← mul_assoc, hu]

theorem qcomm_br {x u v : A} (hu : x * u = u * x) (hv : x * v = q • (v * x)) :
    x * br q u v = q • (br q u v * x) := by
  simp only [br, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, smul_sub]
  rw [← mul_assoc, hu, mul_assoc, hv, ← mul_assoc x v u, hv, smul_mul_assoc, mul_assoc v x u, hu]
  simp only [mul_smul_comm, smul_smul, mul_assoc, mul_comm q]

end Generic

/-! ## Column root vectors in `U⁺(sl_{n+2})` -/

section Columns

variable (n : ℕ)

/-- The generator `E_k` of `U⁺` with generators `0, …, n`. -/
noncomputable abbrev e (k : ℕ) (hk : k < n + 1) : Up q (n + 1) := E q ⟨k, hk⟩

/-- The column root vector `y_i = [E_i, y_{i+1}]_q`, `y_n = E_n`. -/
noncomputable def col (i : ℕ) : Up q (n + 1) :=
  if h : i < n then br q (e q n i (by omega)) (col (i + 1)) else e q n n (by omega)
termination_by n - i

theorem col_lt {i : ℕ} (h : i < n) : col q n i = br q (e q n i (by omega)) (col q n (i + 1)) := by
  rw [col, dif_pos h]

theorem col_self : col q n n = e q n n (by omega) := by
  rw [col, dif_neg (lt_irrefl n)]

/-- Downward induction from `n`. -/
theorem down_ind {P : ℕ → Prop} (hn : P n) (hs : ∀ i < n, P (i + 1) → P i) : ∀ i ≤ n, P i := by
  suffices H : ∀ d i, i + d = n → P i from fun i hi => H (n - i) i (by omega)
  intro d
  induction d with
  | zero => intro i hi; simpa [← hi] using hn
  | succ d ih => intro i hi; exact hs i (by omega) (ih (i + 1) (by omega))

variable {n}

theorem e_comm {k i : ℕ} (hk : k < n + 1) (hi : i < n + 1) (h : k + 1 < i ∨ i + 1 < k) :
    e q n k hk * e q n i hi = e q n i hi * e q n k hk := E_comm q h

theorem e_serre {k i : ℕ} (hk : k < n + 1) (hi : i < n + 1) (h : k + 1 = i ∨ i + 1 = k) :
    serre q (e q n k hk) (e q n i hi) = 0 := E_serre q h

/-- `E_k` commutes with `y_i` when `k + 1 < i`. -/
theorem e_col_comm_low {k : ℕ} (hk : k < n + 1) :
    ∀ i ≤ n, k + 1 < i → e q n k hk * col q n i = col q n i * e q n k hk := by
  refine down_ind n (P := fun i => k + 1 < i → _) (fun h => ?_) (fun i hi ih h => ?_)
  · rw [col_self]; exact e_comm q _ _ (Or.inl h)
  · rw [col_lt q n hi]
    exact comm_br q (e_comm q _ _ (Or.inl h)) (ih (by omega))

theorem serre_e_col {i : ℕ} (hi : i < n) : serre q (e q n i (by omega)) (col q n (i + 1)) = 0 := by
  rcases Nat.lt_or_ge (i + 1) n with h | h
  · rw [col_lt q n h]
    refine serre_br_comm ?_ (e_serre q _ _ (Or.inl rfl))
    rw [e_col_comm_low q _ (i + 2) (by omega) (by omega), sub_self]
  · have : i + 1 = n := by omega
    subst this
    rw [col_self]; exact e_serre q _ _ (Or.inl rfl)

variable {t : R} (ht : t * (q ^ 2 + 1) = 1)
include ht

theorem eq_of_two_smul {A : Type*} [Ring A] [Algebra R A] {x : A} (h : (q ^ 2 + 1) • x = 0) :
    x = 0 := by
  rw [← one_smul R x, ← ht, mul_smul, h, smul_zero]

/-- `E_k` commutes with `y_i` when `i < k < n`. -/
theorem e_col_comm_high {k : ℕ} (hk : k < n) :
    ∀ i, i < k → e q n k (by omega) * col q n i = col q n i * e q n k (by omega) := by
  suffices H : ∀ d i, i + 1 + d = k → e q n k (by omega) * col q n i = col q n i * e q n k (by omega)
    from fun i hi => H (k - i - 1) i (by omega)
  intro d
  induction d with
  | zero =>
    intro i hi
    subst hi
    have h2 := two_smul_comm_root (q := q) (a := e q n i (by omega)) (b := e q n (i + 1) (by omega))
      (c := col q n (i + 2)) (by rw [e_col_comm_low q _ (i + 2) (by omega) (by omega), sub_self])
      (e_serre q _ _ (Or.inr rfl)) (serre_e_col q (i := i + 1) hk)
    rw [← col_lt q n (i := i + 1) hk, ← col_lt q n (i := i) (by omega)] at h2
    exact sub_eq_zero.mp (eq_of_two_smul q ht h2)
  | succ d ih =>
    intro i hi
    rw [col_lt q n (by omega)]
    exact comm_br q (e_comm q _ _ (Or.inr (by omega))) (ih (i + 1) (by omega))

omit ht in
/-- `y_i E_i = q E_i y_i`. -/
theorem col_mul_e_self {i : ℕ} (hi : i < n) :
    col q n i * e q n i (by omega) = q • (e q n i (by omega) * col q n i) := by
  rw [col_lt q n hi]; exact serre_br_left (serre_e_col q hi)

/-- `S(y_{i+1}, E_i) = 0`. -/
theorem serre_col_e : ∀ i, (hi : i < n) →
    serre q (col q n (i + 1)) (e q n i (by omega)) = 0 := by
  suffices H : ∀ d i, (hi : i + 1 + d = n) →
      serre q (col q n (i + 1)) (e q n i (by omega)) = 0 from fun i hi => H (n - i - 1) i (by omega)
  intro d
  induction d with
  | zero =>
    intro i hi
    have : i + 1 = n := by omega
    subst this
    rw [col_self]; exact e_serre q _ _ (Or.inr rfl)
  | succ d ih =>
    intro i hi
    have h2 := two_smul_serre_root (q := q) (a := e q n i (by omega)) (b := e q n (i + 1) (by omega))
      (c := col q n (i + 2))
      (by rw [e_col_comm_low q _ (i + 2) (by omega) (by omega), sub_self])
      (e_serre q _ _ (Or.inr rfl)) (serre_e_col q (i := i + 1) (by omega)) (ih (i + 1) (by omega))
    rw [← col_lt q n (i := i + 1) (by omega)] at h2
    exact eq_of_two_smul q ht h2

/-- `y_i y_j = q y_j y_i` for `j < i ≤ n`. -/
theorem col_mul_col {i : ℕ} (hi : i ≤ n) : ∀ j < i, col q n i * col q n j = q • (col q n j * col q n i) := by
  suffices H : ∀ d j, j + 1 + d = i → col q n i * col q n j = q • (col q n j * col q n i)
    from fun j hj => H (i - j - 1) j (by omega)
  intro d
  induction d with
  | zero =>
    intro j hj
    subst hj
    have h := serre_br_right (q := q) (a := e q n j (by omega)) (b := col q n (j + 1))
      (serre_col_e q ht j (by omega))
    rw [← col_lt q n (by omega)] at h
    exact h
  | succ d ih =>
    intro j hj
    rw [col_lt q n (i := j) (by omega)]
    refine qcomm_br q ?_ (ih (j + 1) (by omega))
    exact (e_col_comm_low q _ _ hi (by omega)).symm

end Columns

/-! ## Grading automorphisms -/

section Scale

theorem serre_smul {A : Type*} [Ring A] [Algebra R A] (a b : R) (x y : A) :
    serre q (a • x) (b • y) = (a * a * b) • serre q x y := by
  simp only [serre, smul_mul_assoc, mul_smul_comm, smul_smul]
  module

/-- Images of the generators under `scale w`. -/
noncomputable def scaleGen (w : Fin m → R) (i : Fin m) : Up q m := w i • E q i

/-- The grading automorphism `E_i ↦ w_i E_i`. -/
noncomputable def scale (w : Fin m → R) : Up q m →ₐ[R] Up q m :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (scaleGen q w), fun x y h => by
    cases h with
    | comm h =>
      simp only [map_mul, FreeAlgebra.lift_ι_apply, scaleGen, smul_mul_assoc, mul_smul_comm,
        smul_smul, E_comm q h]
      rw [mul_comm]
    | @serre i j h =>
      have e : (FreeAlgebra.lift R (scaleGen q w)) (serre q (ι i) (ι j)) =
          serre q (scaleGen q w i) (scaleGen q w j) := by
        simp only [serre, map_sub, map_add, map_mul, map_smul, FreeAlgebra.lift_ι_apply]
      rw [e, map_zero]
      simp only [scaleGen, serre_smul, E_serre q h, smul_zero]⟩

theorem scale_E (w : Fin m → R) (i : Fin m) : scale q w (E q i) = w i • E q i := by
  simp [scale, E, scaleGen]

theorem scale_br (w : Fin m → R) {x y : Up q m} {a b : R} (hx : scale q w x = a • x)
    (hy : scale q w y = b • y) : scale q w (br q x y) = (a * b) • br q x y := by
  simp only [br, map_sub, map_mul, map_smul, hx, hy, smul_mul_assoc, mul_smul_comm, smul_smul,
    smul_sub]
  congr 1
  · rw [mul_comm]
  · congr 1; ring

theorem scale_scale {w v : Fin m → R} (h : ∀ i, w i * v i = 1) (x : Up q m) :
    scale q w (scale q v x) = x := by
  have H : (scale q w).comp (scale q v) = AlgHom.id R (Up q m) := by
    apply RingQuot.ringQuot_ext'
    apply FreeAlgebra.hom_ext
    funext i
    change scale q w (scale q v (E q i)) = E q i
    rw [scale_E, map_smul, scale_E, smul_smul, mul_comm, h, one_smul]
  exact congrArg (fun f : Up q m →ₐ[R] Up q m => f x) H

end Scale

/-! ## The embedding `U⁺(sl_{n+1}) → U⁺(sl_{n+2})` -/

section Embed

variable (n : ℕ)

/-- `E_i ↦ E_i`. -/
noncomputable def embed : Up q n →ₐ[R] Up q (n + 1) :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R fun i => E q (Fin.castSucc i), fun x y h => by
    cases h with
    | comm h =>
      simp only [map_mul, FreeAlgebra.lift_ι_apply]
      exact E_comm q (by simpa [Far] using h)
    | serre h =>
      simp only [serre, map_sub, map_add, map_mul, map_smul, FreeAlgebra.lift_ι_apply, map_zero]
      exact E_serre q (by simpa [Adj] using h)⟩

theorem embed_E (i : Fin n) : embed q n (E q i) = E q (Fin.castSucc i) := by
  simp [embed, E]

theorem range_embed :
    (embed q n).range = Algebra.adjoin R (Set.range fun i : Fin n => E q (Fin.castSucc i)) := by
  rw [← Algebra.map_top, ← adjoin_E q, AlgHom.map_adjoin, ← Set.range_comp]
  congr 2
  funext i
  exact embed_E q n i

end Embed

/-! ## The induction step -/

section Step

variable (n : ℕ)

/-- `B₀`: the image of `U⁺(sl_{n+1})`. -/
noncomputable def B0 : Subring (Up q (n + 1)) := (embed q n).range.toSubring

theorem B0_eq : B0 q n = Subring.closure (Set.range (algebraMap R (Up q (n + 1))) ∪
    Set.range fun i : Fin n => E q (Fin.castSucc i)) := by
  rw [B0, range_embed]; exact Algebra.adjoin_eq_ring_closure _

theorem B0_isNoetherianRing [IsNoetherianRing (Up q n)] : IsNoetherianRing (B0 q n) :=
  isNoetherianRing_of_surjective (Up q n) ((embed q n).range)
    (embed q n).rangeRestrict.toRingHom (AlgHom.rangeRestrict_surjective _)

/-- `B_i = B₀⟨y₀, …, y_{i−1}⟩`. -/
noncomputable def Bseq : ℕ → Subring (Up q (n + 1))
  | 0 => B0 q n
  | i + 1 => Subring.closure ((Bseq i : Set (Up q (n + 1))) ∪ {col q n i})

theorem Bseq_le_succ (i : ℕ) : Bseq q n i ≤ Bseq q n (i + 1) :=
  fun _ h => Subring.subset_closure (Or.inl h)

theorem Bseq_mono {i j : ℕ} (h : i ≤ j) : Bseq q n i ≤ Bseq q n j := by
  induction j with
  | zero => obtain rfl : i = 0 := by omega
            exact le_rfl
  | succ j ih =>
    rcases Nat.lt_or_ge i (j + 1) with h' | h'
    · exact (ih (by omega)).trans (Bseq_le_succ q n j)
    · obtain rfl : i = j + 1 := by omega
      exact le_rfl

theorem col_mem_Bseq {i j : ℕ} (h : j < i) : col q n j ∈ Bseq q n i :=
  Bseq_mono q n (show j + 1 ≤ i by omega) (Subring.subset_closure (Or.inr rfl))

theorem algebraMap_mem_Bseq (i : ℕ) (r : R) : algebraMap R _ r ∈ Bseq q n i :=
  Bseq_mono q n (Nat.zero_le i) (Subalgebra.algebraMap_mem _ r)

theorem e_mem_Bseq (i : ℕ) {k : ℕ} (hk : k < n) : e q n k (by omega) ∈ Bseq q n i :=
  Bseq_mono q n (Nat.zero_le i) ((embed q n).mem_range.mpr ⟨E q ⟨k, hk⟩, embed_E q n _⟩)

theorem smul_mem_Bseq (i : ℕ) (r : R) {x : Up q (n + 1)} (hx : x ∈ Bseq q n i) :
    r • x ∈ Bseq q n i := by
  rw [Algebra.smul_def]; exact (Bseq q n i).mul_mem (algebraMap_mem_Bseq q n i r) hx

/-- Each column vector is an eigenvector of every grading automorphism. -/
theorem scale_col (w : Fin (n + 1) → R) : ∀ j ≤ n, ∃ a : R, scale q w (col q n j) = a • col q n j := by
  refine down_ind n ?_ (fun j hj ih => ?_)
  · exact ⟨w (Fin.last n), by rw [col_self]; exact scale_E q w _⟩
  · obtain ⟨a, ha⟩ := ih
    exact ⟨w ⟨j, by omega⟩ * a, by rw [col_lt q n hj]; exact scale_br q w (scale_E q w _) ha⟩

theorem scale_mem_Bseq (w : Fin (n + 1) → R) (i : ℕ) (hi : i ≤ n + 1) {x : Up q (n + 1)}
    (hx : x ∈ Bseq q n i) : scale q w x ∈ Bseq q n i := by
  induction i generalizing x with
  | zero =>
    have hx' : x ∈ Subring.closure (Set.range (algebraMap R (Up q (n + 1))) ∪
        Set.range fun i : Fin n => E q (Fin.castSucc i)) := by rw [← B0_eq]; exact hx
    refine FilteredSkew.map_mem_closure (scale q w).toRingHom (D := Bseq q n 0)
      (fun g hg => ?_) x hx'
    rcases hg with ⟨r, rfl⟩ | ⟨k, rfl⟩
    · simpa using algebraMap_mem_Bseq q n 0 r
    · show scale q w (E q _) ∈ _
      rw [scale_E]; exact smul_mem_Bseq q n 0 _ (e_mem_Bseq q n 0 k.2)
  | succ i ih =>
    refine FilteredSkew.map_mem_closure (scale q w).toRingHom (D := Bseq q n (i + 1))
      (fun g hg => ?_) x hx
    rcases hg with hg | hg
    · exact Bseq_le_succ q n i (ih (by omega) hg)
    · rw [Set.mem_singleton_iff.mp hg]
      obtain ⟨a, ha⟩ := scale_col q n w i (by omega)
      show scale q w (col q n i) ∈ _
      rw [ha]; exact smul_mem_Bseq q n _ a (col_mem_Bseq q n (by omega))

end Step

/-! ## The weights of step `i` and the Noetherian theorem -/

section Final

variable (n : ℕ) {qi : R} (hq : q * qi = 1)

/-- The weights for adjoining `y_i`: `E_{i−1} ↦ q⁻¹E_{i−1}`, `E_i ↦ q E_i` (`i < n`),
`E_n ↦ q E_n` or `q² E_n` (`i = n`), so that every `y_j`, `j < i`, has weight `q`. -/
noncomputable def wt (q qi : R) (i : ℕ) (k : Fin (n + 1)) : R :=
  if k.val + 1 = i then qi else if k.val = i ∧ i < n then q else
    if k.val = n then (if i < n then q else q * q) else 1

include hq in
theorem wt_mul_wt (i : ℕ) (k : Fin (n + 1)) : wt n q qi i k * wt n qi q i k = 1 := by
  have hq' : qi * q = 1 := by rw [mul_comm]; exact hq
  unfold wt
  split_ifs
  all_goals first | exact hq | exact hq' | exact mul_one 1 |
    (rw [show q * q * (qi * qi) = (q * qi) * (q * qi) by ring, hq, one_mul])

variable {n}

theorem scale_col_high {i : ℕ} (hi : i < n) :
    ∀ j ≤ n, i < j → scale q (wt n q qi i) (col q n j) = q • col q n j := by
  refine down_ind n (P := fun j => i < j → _) (fun _ => ?_) (fun j hj ih h => ?_)
  · rw [col_self, scale_E]; congr 1; simp [wt, show n + 1 ≠ i by omega, show ¬ n = i by omega, hi]
  · rw [col_lt q n hj]
    have := scale_br q (wt n q qi i) (x := e q n j (by omega)) (scale_E q _ _) (ih (by omega))
    rw [this]; congr 1
    simp [wt, show j + 1 ≠ i by omega, show ¬ j = i by omega, show j ≠ n by omega]

theorem scale_col_self {i : ℕ} (hi : i ≤ n) :
    scale q (wt n q qi i) (col q n i) = (q * q) • col q n i := by
  rcases Nat.lt_or_ge i n with h | h
  · rw [col_lt q n h]
    rw [scale_br q (wt n q qi i) (x := e q n i (by omega)) (scale_E q _ _)
      (scale_col_high q h (i + 1) (by omega) (by omega))]
    congr 1; simp [wt, h]
  · obtain rfl : i = n := by omega
    rw [col_self, scale_E]; congr 1; simp [wt]

include hq in
theorem scale_col_low {i : ℕ} (hi : i ≤ n) :
    ∀ j < i, scale q (wt n q qi i) (col q n j) = q • col q n j := by
  intro j hj
  suffices H : ∀ d j, j + 1 + d = i → scale q (wt n q qi i) (col q n j) = q • col q n j from
    H (i - j - 1) j (by omega)
  intro d
  induction d with
  | zero =>
    intro j hj
    subst hj
    rw [col_lt q n (by omega), scale_br q (wt n q qi (j + 1)) (x := e q n j (by omega))
      (scale_E q _ _) (scale_col_self q hi)]
    congr 1
    rw [show wt n q qi (j + 1) ⟨j, by omega⟩ = qi by simp [wt]]
    linear_combination q * hq
  | succ d ih =>
    intro j hj
    rw [col_lt q n (by omega), scale_br q (wt n q qi i) (x := e q n j (by omega))
      (scale_E q _ _) (ih (j + 1) (by omega))]
    congr 1
    simp [wt, show j + 1 ≠ i by omega, show ¬ j = i by omega, show j ≠ n by omega]

variable {t : R} (ht : t * (q ^ 2 + 1) = 1)
include hq ht

/-- The skew-derivation condition for adjoining `y_i` to `B_i`. -/
theorem delta_mem {i : ℕ} (hi : i ≤ n) :
    ∀ j ≤ i, ∀ b ∈ Bseq q n j,
      col q n i * b - scale q (wt n q qi i) b * col q n i ∈ Bseq q n i := by
  intro j hj
  induction j with
  | zero =>
    intro b hb
    have hb' : b ∈ Subring.closure (Set.range (algebraMap R (Up q (n + 1))) ∪
        Set.range fun i : Fin n => E q (Fin.castSucc i)) := by rw [← B0_eq]; exact hb
    refine FilteredSkew.delta_mem_closure (col q n i) (scale q (wt n q qi i)).toRingHom
      (D := Bseq q n i) ((B0_eq q n) ▸ Bseq_mono q n (Nat.zero_le i))
      (fun b hb => scale_mem_Bseq q n _ i (by omega)
        (Bseq_mono q n (Nat.zero_le i) (by rw [Bseq, B0_eq]; exact hb)))
      (fun g hg => ?_) b hb'
    rcases hg with ⟨r, rfl⟩ | ⟨⟨k, hk⟩, rfl⟩
    · simp [Algebra.commutes]
    · show col q n i * e q n k (by omega) - scale q (wt n q qi i) (e q n k (by omega)) * col q n i ∈ _
      rw [scale_E, smul_mul_assoc]
      rcases lt_trichotomy (k + 1) i with h | h | h
      · rw [show wt n q qi i ⟨k, by omega⟩ = 1 by
            simp [wt, show k + 1 ≠ i by omega, show ¬ k = i by omega, show k ≠ n by omega],
          one_smul, ← e_col_comm_low q _ i hi h, sub_self]
        exact zero_mem _
      · subst h
        have hc := col_lt q n (i := k) (by omega)
        rw [show wt n q qi (k + 1) ⟨k, by omega⟩ = qi by simp [wt]]
        have e1 : col q n (k + 1) * e q n k (by omega) - qi • (e q n k (by omega) * col q n (k + 1)) =
            (-qi) • col q n k := by
          rw [hc, br]
          linear_combination (norm := module) (-1 : R) • (hq • (col q n (k
    + 1) * e q n k (by omega)))
        rw [e1]; exact smul_mem_Bseq q n _ _ (col_mem_Bseq q n (by omega))
      · rcases Nat.lt_or_ge k i with h' | h'
        · omega
        rcases h'.lt_or_eq with h' | h'
        · rw [show wt n q qi i ⟨k, by omega⟩ = 1 by
              simp [wt, show k + 1 ≠ i by omega, show ¬ k = i by omega, show k ≠ n by omega],
            one_smul, ← e_col_comm_high q ht hk i h', sub_self]
          exact zero_mem _
        · subst h'
          rw [show wt n q qi i ⟨i, by omega⟩ = q by simp [wt, hk], ← col_mul_e_self q hk, sub_self]
          exact zero_mem _
  | succ j ih =>
    intro b hb
    refine FilteredSkew.delta_mem_closure (col q n i) (scale q (wt n q qi i)).toRingHom
      (D := Bseq q n i) (Bseq_mono q n hj)
      (fun b hb => scale_mem_Bseq q n _ i (by omega) (Bseq_mono q n hj hb))
      (fun g hg => ?_) b hb
    rcases hg with hg | hg
    · exact ih (by omega) g hg
    · rw [Set.mem_singleton_iff.mp hg]
      show col q n i * col q n j - scale q (wt n q qi i) (col q n j) * col q n i ∈ _
      rw [scale_col_low q hq hi j (by omega), smul_mul_assoc, col_mul_col q ht hi j (by omega),
        sub_self]
      exact zero_mem _

theorem Bseq_isNoetherianRing [IsNoetherianRing (Up q n)] :
    ∀ i ≤ n + 1, IsNoetherianRing (Bseq q n i) := by
  intro i hi
  induction i with
  | zero => exact B0_isNoetherianRing q n
  | succ i ih =>
    haveI := ih (by omega)
    exact FilteredSkew.isNoetherianRing_closure (σ := (scale q (wt n q qi i)).toRingHom)
      (fun b hb => scale_mem_Bseq q n _ i (by omega) hb)
      (fun b hb => delta_mem q hq ht (by omega) i le_rfl b hb)
      (fun b hb => ⟨scale q (wt n qi q i) b, scale_mem_Bseq q n _ i (by omega) hb,
        scale_scale q (wt_mul_wt q n hq i) b⟩)

omit hq ht in
theorem Bseq_top : Bseq q n (n + 1) = ⊤ := by
  refine eq_top_iff.mpr fun z _ => ?_
  clear ‹z ∈ ⊤›
  obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel q (n + 1)) z
  induction f using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact algebraMap_mem_Bseq q n _ r
  | grade1 k =>
    obtain ⟨k, hk⟩ := k
    rcases Nat.lt_or_ge k n with h | h
    · exact e_mem_Bseq q n _ h
    · have hkn : n = k := by omega
      subst hkn
      have := col_mem_Bseq q n (i := n + 1) (j := n) (by omega)
      rwa [col_self] at this
  | mul a b ha hb => rw [map_mul]; exact (Bseq q n _).mul_mem ha hb
  | add a b ha hb => rw [map_add]; exact (Bseq q n _).add_mem ha hb

end Final

omit [CommRing R] in
/-- **`U_q⁺(sl_{m+1})` is left Noetherian** for every `m`, over any Noetherian commutative ring
in which `q` and `q + q⁻¹` are units. -/
theorem isNoetherianRing {R : Type*} [CommRing R] [IsNoetherianRing R] {q qi t : R}
    (hq : q * qi = 1) (ht : t * (q ^ 2 + 1) = 1) : ∀ m, IsNoetherianRing (Up q m) := by
  intro m
  induction m with
  | zero =>
    refine isNoetherianRing_of_surjective R (Up q 0) (algebraMap R _) fun z => ?_
    have hz : z ∈ Algebra.adjoin R (Set.range (E q (m := 0))) := by rw [adjoin_E]; trivial
    rw [Set.range_eq_empty, Algebra.adjoin_empty] at hz
    exact Algebra.mem_bot.mp hz
  | succ n ih =>
    haveI := ih
    haveI := Bseq_isNoetherianRing q hq ht (n := n) (n + 1) le_rfl
    refine isNoetherianRing_of_surjective (Bseq q n (n + 1)) (Up q (n + 1))
      (Bseq q n (n + 1)).subtype fun z => ?_
    have hz : z ∈ Bseq q n (n + 1) := by rw [Bseq_top]; trivial
    exact ⟨⟨z, hz⟩, rfl⟩

/-! ## Right Noetherian -/

/-- The anti-automorphism `E_i ↦ E_i` (the relations are palindromic). -/
noncomputable def rev (q : R) (m : ℕ) : Up q m →ₐ[R] (Up q m)ᵐᵒᵖ :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R fun i => MulOpposite.op (E q i), fun x y h => by
    apply MulOpposite.unop_injective
    cases h with
    | comm h =>
      simp only [map_mul, FreeAlgebra.lift_ι_apply, MulOpposite.unop_mul, MulOpposite.unop_op]
      exact (E_comm q h).symm
    | @serre i j h =>
      have H := E_serre q h
      simp only [serre, map_sub, map_add, map_mul, map_smul, map_zero, FreeAlgebra.lift_ι_apply,
        MulOpposite.unop_add, MulOpposite.unop_sub, MulOpposite.unop_mul, MulOpposite.unop_smul,
        MulOpposite.unop_op, MulOpposite.unop_zero, mul_assoc] at H ⊢
      rw [← H]; abel⟩

theorem rev_surjective (q : R) (m : ℕ) : Function.Surjective (rev q m) := by
  intro z
  obtain ⟨w, hw⟩ := RingQuot.mkAlgHom_surjective R (Rel q m) z.unop
  rw [← MulOpposite.op_unop z, ← hw]
  clear hw z
  induction w using FreeAlgebra.induction with
  | grade0 r => exact ⟨algebraMap R _ r, by simp [AlgHom.commutes]⟩
  | grade1 i => exact ⟨E q i, by simp [rev, E]⟩
  | mul a b ha hb =>
    obtain ⟨a', ha'⟩ := ha
    obtain ⟨b', hb'⟩ := hb
    exact ⟨b' * a', by rw [map_mul, ha', hb', map_mul, MulOpposite.op_mul]⟩
  | add a b ha hb =>
    obtain ⟨a', ha'⟩ := ha
    obtain ⟨b', hb'⟩ := hb
    exact ⟨a' + b', by rw [map_add, ha', hb', map_add, MulOpposite.op_add]⟩

omit [CommRing R] in
/-- **`U_q⁺(sl_{m+1})` is right Noetherian** under the same hypotheses. -/
theorem isNoetherianRing_op {R : Type*} [CommRing R] [IsNoetherianRing R] {q qi t : R}
    (hq : q * qi = 1) (ht : t * (q ^ 2 + 1) = 1) (m : ℕ) : IsNoetherianRing (Up q m)ᵐᵒᵖ := by
  haveI := isNoetherianRing hq ht m
  exact isNoetherianRing_of_surjective _ _ (rev q m).toRingHom (rev_surjective q m)

end UqPlus
