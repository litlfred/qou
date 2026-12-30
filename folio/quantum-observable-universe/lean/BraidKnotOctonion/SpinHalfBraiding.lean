import BraidKnotOctonion.JimboCoproductCommute
import BraidKnotOctonion.HeckeCarrierMarkovInvariance

/-!
# The braiding on two copies of the two-dimensional representation

Let `R` be a commutative ring with `q qi = 1` and `V = R^d`. The braiding `Ř` of `U_q(gl_d)` acts on the strands `k, k+1` of
`V^{⊗(n+1)}` (`braidOp`). A vector is a function on colourings.

* `sym_iff`, `alt_iff`: the eigenvectors of `Ř` for `q` and for `-qi`, in coordinates. For `i < j` the first are symmetric up to `qi`
  and the second antisymmetric up to `q`.
* `exists_unique_split`: if `q + qi` is a unit, every vector is in exactly one way a sum of two such eigenvectors.
* `isUnit_of_split`: for two strands and `d ≥ 2` the converse holds.
* `sym_two_iff`, `alt_two_iff`: for `d = 2` and two strands, the eigenvectors for `q` are the combinations of `e₁₁`,
  `q e₁₂ + e₂₁`, `e₂₂`, and those for `-qi` the multiples of `e₁₂ - q e₂₁`.
* `sym_simple`: over a field with `q² ≠ -1`, no proper nonzero subspace of the first is stable under `ΔE` and `ΔF`.
* `spin_half_braiding_every_item`: all statements of the example.

*Proof.* For `i < j` the equation `Ř w = q w` reads `(q - qi) w_{ij} + w_{ji} = q w_{ij}`, so `w_{ji} = qi w_{ij}`. In the same way
`Ř w = -qi w` gives `w_{ji} = -q w_{ij}` and `(q + qi) w_{ii} = 0`. By `(Ř - q)(Ř + qi) = 0`, the vectors `Ř w + qi w` and `q w - Ř w`
are eigenvectors, and their sum is `(q + qi) w`. ∎
-/

set_option autoImplicit false

namespace QOU.Braiding.SpinHalf

open QOU.Braiding.JimboCoproduct HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.SchurWeyl
open QOU.SchurWeyl.HeckeCarrierMarkovInvariance (heckeBraidRep heckeBraidRep_gen)
open QOU.IwahoriHecke.BraidGroup (BraidGroupN braidGen)
open QOU.IwahoriHecke.TensorEmbed (coxA)

variable {R : Type*} [CommRing R] {n d : ℕ} {q qi : R}

/-! ### The eigenvectors, for every `d` and every number of strands -/

theorem swapAt_swapAt (k : Fin n) (c : ColorConfig n d) : swapAt k (swapAt k c) = c := by
  funext m; simp [swapAt]

theorem swapAt_left (k : Fin n) (c : ColorConfig n d) : swapAt k c k.castSucc = c k.succ := by simp [swapAt]

theorem swapAt_right (k : Fin n) (c : ColorConfig n d) : swapAt k c k.succ = c k.castSucc := by simp [swapAt]

theorem braidOp_eq (k : Fin n) (w : Vec R n d) {c : ColorConfig n d} (h : c k.castSucc = c k.succ) :
    braidOp q qi k w c = q * w c := by simp [braidOp, jimboDiag, h]

theorem braidOp_lt (k : Fin n) (w : Vec R n d) {c : ColorConfig n d} (h : c k.castSucc < c k.succ) :
    braidOp q qi k w c = (q - qi) * w c + w (swapAt k c) := by simp [braidOp, jimboDiag, h, h.ne]

theorem braidOp_gt (k : Fin n) (w : Vec R n d) {c : ColorConfig n d} (h : c k.succ < c k.castSucc) :
    braidOp q qi k w c = w (swapAt k c) := by simp [braidOp, jimboDiag, h.ne', h.le.not_gt]

/-- **The quadratic relation** `Ř² = (q - qi) Ř + 1`. -/
theorem braidOp_sq (hqi : q * qi = 1) (k : Fin n) (w : Vec R n d) :
    braidOp q qi k (braidOp q qi k w) = (q - qi) • braidOp q qi k w + w := by
  funext c
  rw [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  rcases lt_trichotomy (c k.castSucc) (c k.succ) with h | h | h
  · have h' : swapAt k c k.succ < swapAt k c k.castSucc := by rwa [swapAt_left, swapAt_right]
    rw [braidOp_lt k _ h, braidOp_gt k _ h', swapAt_swapAt]
  · rw [braidOp_eq k _ h, braidOp_eq k _ h]
    linear_combination w c * hqi
  · have h' : swapAt k c k.castSucc < swapAt k c k.succ := by rwa [swapAt_left, swapAt_right]
    rw [braidOp_gt k _ h, braidOp_lt k _ h', swapAt_swapAt, braidOp_gt k _ h]

/-- The eigenvectors for `q`. -/
theorem sym_iff (hqi : q * qi = 1) (k : Fin n) (w : Vec R n d) : braidOp q qi k w = q • w ↔
    ∀ c : ColorConfig n d, c k.castSucc < c k.succ → w (swapAt k c) = qi * w c := by
  refine ⟨fun H c h => ?_, fun H => funext fun c => ?_⟩
  · have := congrFun H c
    rw [braidOp_lt k _ h, Pi.smul_apply, smul_eq_mul] at this
    linear_combination this
  · rw [Pi.smul_apply, smul_eq_mul]
    rcases lt_trichotomy (c k.castSucc) (c k.succ) with h | h | h
    · rw [braidOp_lt k _ h, H c h]; ring
    · rw [braidOp_eq k _ h]
    · have h' : swapAt k c k.castSucc < swapAt k c k.succ := by rwa [swapAt_left, swapAt_right]
      have := H _ h'
      rw [swapAt_swapAt] at this
      rw [braidOp_gt k _ h, this]
      linear_combination -(w (swapAt k c)) * hqi

/-- The eigenvectors for `-qi`. -/
theorem alt_iff (hqi : q * qi = 1) (k : Fin n) (w : Vec R n d) : braidOp q qi k w = -(qi • w) ↔
    (∀ c : ColorConfig n d, c k.castSucc < c k.succ → w (swapAt k c) = -(q * w c)) ∧
      ∀ c : ColorConfig n d, c k.castSucc = c k.succ → (q + qi) * w c = 0 := by
  refine ⟨fun H => ⟨fun c h => ?_, fun c h => ?_⟩, fun H => funext fun c => ?_⟩
  · have := congrFun H c
    rw [braidOp_lt k _ h, Pi.neg_apply, Pi.smul_apply, smul_eq_mul] at this
    linear_combination this
  · have := congrFun H c
    rw [braidOp_eq k _ h, Pi.neg_apply, Pi.smul_apply, smul_eq_mul] at this
    linear_combination this
  · rw [Pi.neg_apply, Pi.smul_apply, smul_eq_mul]
    rcases lt_trichotomy (c k.castSucc) (c k.succ) with h | h | h
    · rw [braidOp_lt k _ h, H.1 c h]; ring
    · rw [braidOp_eq k _ h]; linear_combination H.2 c h
    · have h' : swapAt k c k.castSucc < swapAt k c k.succ := by rwa [swapAt_left, swapAt_right]
      have := H.1 _ h'
      rw [swapAt_swapAt] at this
      rw [braidOp_gt k _ h, this]
      linear_combination -(w (swapAt k c)) * hqi

theorem braidOp_add (k : Fin n) (w w' : Vec R n d) : braidOp q qi k (w + w') = braidOp q qi k w + braidOp q qi k w' :=
  (braidOpₗ q qi k).map_add w w'

theorem braidOp_smul (k : Fin n) (r : R) (w : Vec R n d) : braidOp q qi k (r • w) = r • braidOp q qi k w :=
  (braidOpₗ q qi k).map_smul r w

/-- **The splitting.** If `q + qi` is a unit, every vector is in exactly one way the sum of an eigenvector for `q` and one for `-qi`. -/
theorem exists_unique_split (hqi : q * qi = 1) (hu : IsUnit (q + qi)) (k : Fin n) (w : Vec R n d) :
    ∃! p : Vec R n d × Vec R n d, braidOp q qi k p.1 = q • p.1 ∧ braidOp q qi k p.2 = -(qi • p.2) ∧ p.1 + p.2 = w := by
  obtain ⟨t, ht⟩ := hu.exists_left_inv
  refine ⟨(t • (braidOp q qi k w + qi • w), t • (q • w - braidOp q qi k w)), ⟨?_, ?_, ?_⟩, ?_⟩
  · funext c
    have := congrFun (braidOp_sq hqi k w) c
    simp only [braidOp_smul, braidOp_add, Pi.smul_apply, Pi.add_apply, smul_eq_mul] at this ⊢
    linear_combination t * this - t * w c * hqi
  · funext c
    have := congrFun (braidOp_sq hqi k w) c
    simp only [sub_eq_add_neg, ← neg_one_smul R (braidOp q qi k w), braidOp_smul, braidOp_add, Pi.smul_apply, Pi.add_apply, Pi.neg_apply,
      smul_eq_mul] at this ⊢
    linear_combination -t * this + t * w c * hqi
  · funext c
    simp only [Pi.smul_apply, Pi.add_apply, Pi.sub_apply, smul_eq_mul]
    linear_combination w c * ht
  · rintro ⟨x, y⟩ ⟨hx, hy, rfl⟩
    dsimp only at hx hy ⊢
    rw [Prod.mk.injEq, braidOp_add, hx, hy]
    constructor <;> funext c <;> simp only [Pi.smul_apply, Pi.add_apply, Pi.sub_apply, Pi.neg_apply, smul_eq_mul]
    · linear_combination -(x c) * ht
    · linear_combination -(y c) * ht

/-! ### Two strands -/

/-- The basis vector `e_i ⊗ e_j` of `V ⊗ V`. -/
def e (i j : Fin d) : Vec R 1 d := fun c => if c 0 = i ∧ c 1 = j then 1 else 0

theorem pair_eta (c : ColorConfig 1 d) : c = ![c 0, c 1] := by
  funext m; fin_cases m <;> rfl

omit [CommRing R] in
theorem ext_pair {w w' : Vec R 1 d} (h : ∀ i j, w ![i, j] = w' ![i, j]) : w = w' :=
  funext fun c => by rw [pair_eta c]; exact h _ _

theorem swapAt_pair (i j : Fin d) : swapAt (0 : Fin 1) ![i, j] = ![j, i] := by
  funext m; fin_cases m <;> simp [swapAt]

theorem braidOp_pair (w : Vec R 1 d) (i j : Fin d) :
    braidOp q qi 0 w ![i, j] = jimboDiag q qi i j * w ![i, j] + if i = j then 0 else w ![j, i] := by
  simp only [braidOp, swapAt_pair]
  rfl

/-- **The braiding on basis vectors.** -/
theorem braidOp_e (i j : Fin d) : braidOp q qi 0 (e i j) =
    (if i = j then q else 1) • e j i + (if i < j then q - qi else 0) • (e i j : Vec R 1 d) := by
  refine ext_pair fun a b => ?_
  rw [braidOp_pair]
  simp only [e, Pi.add_apply, Pi.smul_apply, smul_eq_mul, jimboDiag, Matrix.cons_val_zero, Matrix.cons_val_one]
  by_cases h1 : a = i <;> by_cases h2 : b = j <;> by_cases h3 : a = j <;> by_cases h4 : b = i <;> subst_vars <;> simp_all

/-- **The converse of the splitting**, for `d ≥ 2`. -/
theorem isUnit_of_split (hqi : q * qi = 1) {i j : Fin d} (hij : i < j)
    (H : ∃ x y : Vec R 1 d, braidOp q qi 0 x = q • x ∧ braidOp q qi 0 y = -(qi • y) ∧ x + y = e i j) : IsUnit (q + qi) := by
  obtain ⟨x, y, hx, hy, h⟩ := H
  have h1 := (sym_iff hqi 0 x).1 hx ![i, j] hij
  have h2 := ((alt_iff hqi 0 y).1 hy).1 ![i, j] hij
  rw [swapAt_pair] at h1 h2
  have h3 := congrFun h ![i, j]
  have h4 := congrFun h ![j, i]
  simp only [e, Pi.add_apply, Matrix.cons_val_zero, Matrix.cons_val_one, hij.ne', and_self, false_and, if_true, if_false] at h3 h4
  rw [h1, h2] at h4
  refine isUnit_iff_exists_inv.2 ⟨q * y ![i, j], ?_⟩
  linear_combination (y ![i, j] + x ![i, j]) * hqi - q * h4 + h3

/-! ### The two-dimensional representation -/

/-- The third symmetric vector `q e₁₂ + e₂₁`. -/
def wPlus (q : R) : Vec R 1 2 := q • e 0 1 + e 1 0

/-- The antisymmetric vector `e₁₂ - q e₂₁`. -/
def wMinus (q : R) : Vec R 1 2 := e 0 1 - q • e 1 0

omit [CommRing R] in
theorem ext_two {w w' : Vec R 1 2} : w = w' ↔
    w ![0, 0] = w' ![0, 0] ∧ w ![0, 1] = w' ![0, 1] ∧ w ![1, 0] = w' ![1, 0] ∧ w ![1, 1] = w' ![1, 1] := by
  refine ⟨fun h => by simp [h], fun h => ext_pair fun i j => ?_⟩
  fin_cases i <;> fin_cases j
  exacts [h.1, h.2.1, h.2.2.1, h.2.2.2]

/-- **The eigenvectors for `q`:** combinations of `e₁₁`, `q e₁₂ + e₂₁`, `e₂₂`, with unique coefficients. -/
theorem sym_two_iff (hqi : q * qi = 1) (w : Vec R 1 2) : braidOp q qi 0 w = q • w ↔
    ∃! p : R × R × R, w = p.1 • e 0 0 + p.2.1 • wPlus q + p.2.2 • e 1 1 := by
  have key : ∀ p : R × R × R, w = p.1 • e 0 0 + p.2.1 • wPlus q + p.2.2 • e 1 1 ↔
      w ![0, 0] = p.1 ∧ w ![0, 1] = p.2.1 * q ∧ w ![1, 0] = p.2.1 ∧ w ![1, 1] = p.2.2 := fun p => by
    rw [ext_two]; simp [wPlus, e]
  simp only [key]
  have l01 : (0 : Fin 2) < 1 := by decide
  have l10 : ¬ (1 : Fin 2) < 0 := by decide
  have h01 : braidOp q qi 0 w = q • w ↔ w ![0, 1] = w ![1, 0] * q := by
    rw [ext_two]
    simp only [braidOp_pair, jimboDiag, Pi.smul_apply, smul_eq_mul, Fin.isValue, if_true, zero_ne_one, one_ne_zero, if_false, l01, l10,
      zero_mul, zero_add, add_zero, true_and, and_true]
    refine ⟨fun h => by linear_combination h.2, fun h => ⟨?_, by linear_combination h⟩⟩
    linear_combination -qi * h - w ![1, 0] * hqi
  rw [h01]
  refine ⟨fun h => ⟨(w ![0, 0], w ![1, 0], w ![1, 1]), ⟨rfl, h, rfl, rfl⟩, fun p hp => ?_⟩,
    fun ⟨p, hp, _⟩ => by rw [hp.2.1, hp.2.2.1]⟩
  obtain ⟨a, b, c⟩ := p
  simp only at hp
  rw [hp.1, hp.2.2.1, hp.2.2.2]

/-- **The eigenvectors for `-qi`:** the multiples of `e₁₂ - q e₂₁`. -/
theorem alt_two_iff (hqi : q * qi = 1) (hu : IsUnit (q + qi)) (w : Vec R 1 2) : braidOp q qi 0 w = -(qi • w) ↔
    ∃! b : R, w = b • wMinus q := by
  have key : ∀ b : R, w = b • wMinus q ↔ w ![0, 0] = 0 ∧ w ![0, 1] = b ∧ w ![1, 0] = -(b * q) ∧ w ![1, 1] = 0 := fun p => by
    rw [ext_two]; simp [wMinus, e]
  simp only [key]
  have l01 : (0 : Fin 2) < 1 := by decide
  have l10 : ¬ (1 : Fin 2) < 0 := by decide
  have h01 : braidOp q qi 0 w = -(qi • w) ↔ w ![0, 0] = 0 ∧ w ![1, 0] = -(w ![0, 1] * q) ∧ w ![1, 1] = 0 := by
    rw [ext_two]
    simp only [braidOp_pair, jimboDiag, Pi.neg_apply, Pi.smul_apply, smul_eq_mul, Fin.isValue, if_true, zero_ne_one, one_ne_zero, if_false,
      l01, l10, zero_mul, zero_add, add_zero]
    refine ⟨fun h => ⟨hu.mul_right_eq_zero.1 (by linear_combination h.1), by linear_combination h.2.1,
      hu.mul_right_eq_zero.1 (by linear_combination h.2.2.2)⟩, fun h => ⟨?_, ?_, ?_, ?_⟩⟩
    · rw [h.1]; ring
    · rw [h.2.1]; ring
    · rw [h.2.1]; linear_combination -w ![0, 1] * hqi
    · rw [h.2.2]; ring
  rw [h01]
  exact ⟨fun h => ⟨w ![0, 1], ⟨h.1, rfl, h.2.1, h.2.2⟩, fun b hb => hb.2.1.symm⟩,
    fun ⟨b, hb, _⟩ => ⟨hb.1, by rw [hb.2.1, hb.2.2.1], hb.2.2.2⟩⟩

theorem coprodE_pair (w : Vec R 1 2) (i j : Fin 2) : coprodE q qi 1 0 w ![i, j] =
    (if i = 1 then kE q qi 1 0 j * w ![0, j] else 0) + if j = 1 then w ![i, 0] else 0 := by
  have u0 : Function.update (![i, j] : ColorConfig 1 2) 0 0 = ![0, j] := by funext m; fin_cases m <;> simp
  have u1 : Function.update (![i, j] : ColorConfig 1 2) 1 0 = ![i, 0] := by funext m; fin_cases m <;> simp
  have f1 : Finset.univ.filter (fun m : Fin (1 + 1) => 0 < m) = {1} := by decide
  have f2 : Finset.univ.filter (fun m : Fin (1 + 1) => 1 < m) = ∅ := by decide
  simp only [coprodE, tailOp, pre, post, Finset.prod_const_one, one_mul]
  refine (Fin.sum_univ_two _).trans ?_
  erw [f1, f2]
  rw [Finset.prod_singleton, Finset.prod_empty, one_mul, u0, u1]
  rfl

theorem coprodF_pair (w : Vec R 1 2) (i j : Fin 2) : coprodF q qi 1 0 w ![i, j] =
    (if i = 0 then w ![1, j] else 0) + if j = 0 then kF q qi 1 0 i * w ![i, 1] else 0 := by
  have u0 : Function.update (![i, j] : ColorConfig 1 2) 0 1 = ![1, j] := by funext m; fin_cases m <;> simp
  have u1 : Function.update (![i, j] : ColorConfig 1 2) 1 1 = ![i, 1] := by funext m; fin_cases m <;> simp
  have f1 : Finset.univ.filter (fun m : Fin (1 + 1) => m < 1) = {0} := by decide
  have f2 : Finset.univ.filter (fun m : Fin (1 + 1) => m < 0) = ∅ := by decide
  simp only [coprodF, tailOp, pre, post, Finset.prod_const_one, mul_one]
  refine (Fin.sum_univ_two _).trans ?_
  erw [f1, f2]
  rw [Finset.prod_singleton, Finset.prod_empty, one_mul, u0, u1]
  rfl

/-- **The action of `ΔE` and `ΔF`** on the four vectors. -/
theorem coprod_basis (hqi : q * qi = 1) :
    (coprodE q qi 1 0 (e 0 0) = qi • wPlus q ∧ coprodE q qi 1 0 (wPlus q) = (q ^ 2 + 1) • e 1 1 ∧
      coprodE q qi 1 0 (e 1 1 : Vec R 1 2) = 0 ∧
      coprodE q qi 1 0 (wMinus q) = 0) ∧
    coprodF q qi 1 0 (e 1 1) = qi • wPlus q ∧ coprodF q qi 1 0 (wPlus q) = (q ^ 2 + 1) • e 0 0 ∧
      coprodF q qi 1 0 (e 0 0 : Vec R 1 2) = 0 ∧
      coprodF q qi 1 0 (wMinus q) = 0 := by
  have h' : qi * q = 1 := by rw [mul_comm]; exact hqi
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩ <;> rw [ext_two] <;>
    simp [coprodE_pair, coprodF_pair, wPlus, wMinus, e, kE, kF, h', sq, add_comm]

/-- **The symmetric part is simple:** over a field with `q² + 1 ≠ 0`, a nonzero subspace of the eigenvectors for `q` that is stable under
`ΔE` and `ΔF` contains all of them. -/
theorem sym_simple (hR : IsField R) (hqi : q * qi = 1) (h2 : q ^ 2 + 1 ≠ 0) (W : Submodule R (Vec R 1 2))
    (hW : ∀ w ∈ W, braidOp q qi 0 w = q • w) (hE : ∀ w ∈ W, coprodE q qi 1 0 w ∈ W) (hF : ∀ w ∈ W, coprodF q qi 1 0 w ∈ W)
    (hne : W ≠ ⊥) (w : Vec R 1 2) (hw : braidOp q qi 0 w = q • w) : w ∈ W := by
  have hu : ∀ {a : R}, a ≠ 0 → IsUnit a := fun h => isUnit_iff_exists_inv.2 (hR.mul_inv_cancel h)
  have sm : ∀ {a : R} {v : Vec R 1 2}, a ≠ 0 → a • v ∈ W → v ∈ W := fun h m => (W.smul_mem_iff_of_isUnit (hu h)).1 m
  have q0 : qi ≠ 0 := by rintro rfl; obtain ⟨x, y, h⟩ := hR.exists_pair_ne; exact h (by linear_combination (y - x) * hqi)
  obtain ⟨⟨E1, E2, E3, -⟩, F1, F2, -, -⟩ := coprod_basis (R := R) hqi
  obtain ⟨v, hv, v0⟩ := W.ne_bot_iff.1 hne
  obtain ⟨⟨a, b, c⟩, rfl, -⟩ := (sym_two_iff hqi v).1 (hW v hv)
  have La : ∀ x y : Vec R 1 2, coprodE q qi 1 0 (x + y) = coprodE q qi 1 0 x + coprodE q qi 1 0 y := (tailOpₗ _ _ 1 0).map_add
  have Ls : ∀ (r : R) (x : Vec R 1 2), coprodE q qi 1 0 (r • x) = r • coprodE q qi 1 0 x := (tailOpₗ _ _ 1 0).map_smul
  have h1 := hE _ hv
  have h11 := hE _ h1
  simp only [La, Ls, E1, E2, E3, smul_zero, add_zero] at h1 h11
  have e11 : (e 1 1 : Vec R 1 2) ∈ W := by
    by_cases ha : a = 0
    · subst ha
      by_cases hb : b = 0
      · subst hb
        have hc : c ≠ 0 := by rintro rfl; exact v0 (by simp)
        exact sm hc (by simpa using hv)
      · exact sm h2 (sm hb (by simpa using h1))
    · exact sm h2 (sm q0 (sm ha h11))
  have ep : wPlus q ∈ W := sm q0 (F1 ▸ hF _ e11)
  have e00 : (e 0 0 : Vec R 1 2) ∈ W := sm h2 (F2 ▸ hF _ ep)
  obtain ⟨p, rfl, -⟩ := (sym_two_iff hqi w).1 hw
  exact W.add_mem (W.add_mem (W.smul_mem _ e00) (W.smul_mem _ ep)) (W.smul_mem _ e11)

/-! ### The braid group -/

/-- The braid group on `n + 1` strands acts on `V^{⊗(n+1)}` through the Hecke algebra. -/
noncomputable def rep (d : ℕ) (hqi : q * qi = 1) (n : ℕ) : BraidGroupN n →* (Module.End R (Vec R n d))ˣ :=
  (Units.map (jimboEnd (d := d) hqi : Hecke R q qi n →ₐ[R] Module.End R (Vec R n d)).toMonoidHom).comp (heckeBraidRep q qi hqi)

theorem rep_apply (hqi : q * qi = 1) (b : BraidGroupN n) :
    (rep d hqi n b : Module.End R (Vec R n d)) = jimboEnd hqi (heckeBraidRep q qi hqi b : Hecke R q qi n) := rfl

theorem rep_gen (hqi : q * qi = 1) (k : Fin n) :
    (rep d hqi n (braidGen (coxA n) k) : Module.End R (Vec R n d)) = braidOpₗ q qi k := by
  rw [rep_apply, heckeBraidRep_gen, jimboEnd_σ]

/-- The image of a braid on two strands in the Hecke algebra is `a + b σ` with `a, b` polynomials in `q` and `q⁻¹`. -/
theorem braid_two_span (hqi : q * qi = 1) (b : BraidGroupN 1) :
    ∃ x ∈ Algebra.adjoin ℤ ({q, qi} : Set R), ∃ y ∈ Algebra.adjoin ℤ ({q, qi} : Set R),
      (heckeBraidRep q qi hqi b : Hecke R q qi 1) = x • 1 + y • Hecke.σ R q qi 1 0 := by
  let S := Algebra.adjoin ℤ ({q, qi} : Set R)
  have hq : q ∈ S := Algebra.subset_adjoin (by simp)
  have hi : qi ∈ S := Algebra.subset_adjoin (by simp)
  let P : Hecke R q qi 1 → Prop := fun z => ∃ x ∈ S, ∃ y ∈ S, z = x • 1 + y • Hecke.σ R q qi 1 0
  have hmul : ∀ z z', P z → P z' → P (z * z') := by
    rintro _ _ ⟨a, ha, b, hb, rfl⟩ ⟨a', ha', b', hb', rfl⟩
    refine ⟨a * a' + b * b' * (q * qi), add_mem (mul_mem ha ha') (mul_mem (mul_mem hb hb') (mul_mem hq hi)),
      a * b' + b * a' + b * b' * (q - qi), add_mem (add_mem (mul_mem ha hb') (mul_mem hb ha'))
        (mul_mem (mul_mem hb hb') (sub_mem hq hi)), ?_⟩
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, Hecke.σ_quadratic]
    module
  have h1 : P 1 := ⟨1, one_mem _, 0, zero_mem _, by rw [one_smul, zero_smul, add_zero]⟩
  have hu : ((Hecke.σUnit R q qi 1 hqi 0)⁻¹ : (Hecke R q qi 1)ˣ).val = -(q - qi) • 1 + (1 : R) • Hecke.σ R q qi 1 0 := by
    refine Units.inv_eq_of_mul_eq_one_right ?_
    change Hecke.σ R q qi 1 0 * _ = 1
    simp only [mul_add, mul_smul_comm, mul_one, Hecke.σ_quadratic, hqi]
    module
  have hb : b ∈ Subgroup.closure (Set.range (PresentedGroup.of (rels := _))) := by
    rw [PresentedGroup.closure_range_of]; trivial
  have key : P (heckeBraidRep q qi hqi b : (Hecke R q qi 1)ˣ) ∧ P ((heckeBraidRep q qi hqi b)⁻¹ : (Hecke R q qi 1)ˣ) := by
    induction hb using Subgroup.closure_induction with
    | mem b hb =>
      obtain ⟨i, rfl⟩ := hb
      obtain rfl : i = 0 := Subsingleton.elim _ _
      have e : heckeBraidRep q qi hqi (PresentedGroup.of 0) = Hecke.σUnit R q qi 1 hqi 0 := Units.ext (heckeBraidRep_gen q qi hqi 0)
      rw [e]
      exact ⟨⟨0, zero_mem _, 1, one_mem _, by rw [zero_smul, zero_add, one_smul]; rfl⟩,
        ⟨-(q - qi), neg_mem (sub_mem hq hi), 1, one_mem _, hu⟩⟩
    | one => rw [map_one, inv_one, Units.val_one]; exact ⟨h1, h1⟩
    | mul b c _ _ hb hc => rw [map_mul, mul_inv_rev, Units.val_mul, Units.val_mul]; exact ⟨hmul _ _ hb.1 hc.1, hmul _ _ hc.2 hb.2⟩
    | inv b _ hb => rw [map_inv, inv_inv]; exact ⟨hb.2, hb.1⟩
  exact key.1

/-- **The braiding on `V ⊗ V`.** Let `R` be a commutative ring, `q qi = 1`, and `V = R^d` with the basis `e_i`.

1. `Ř (e_i ⊗ e_i) = q e_i ⊗ e_i`, and for `i ≠ j`, `Ř (e_i ⊗ e_j) = e_j ⊗ e_i + [i < j] (q - qi) e_i ⊗ e_j`.
2. The braid group on `n + 1` strands acts on `V^{⊗(n+1)}`, with `σ_k` acting as `Ř` on the strands `k, k+1`, and
   `(Ř - q)(Ř + qi) = 0`. The action is the composite of the map to the Hecke algebra and an algebra map.
3. On two strands every braid acts as `a + b Ř` with `a, b` polynomials in `q` and `q⁻¹` with integer coefficients.
4. If `q + qi` is a unit, every vector is in exactly one way the sum of an eigenvector for `q` and one for `-qi`. For two strands and
   `d ≥ 2` this needs `q + qi` to be a unit.
5. For `d = 2`: `Ř w = q w` exactly when `w` is a combination of `e₁₁`, `q e₁₂ + e₂₁` and `e₂₂`, with unique coefficients.
   If `q + qi` is a unit, `Ř w = -qi w` exactly when `w` is a multiple of `e₁₂ - q e₂₁`, with a unique coefficient.
6. `Ř` commutes with the coproducts `ΔE`, `ΔF` and `ΔK`. For `d = 2`, `ΔE` and `ΔF` send `e₁₂ - q e₂₁` to `0`.
7. Over a field with `q² + 1 ≠ 0` and for `d = 2`, a nonzero subspace of the eigenvectors for `q` that is stable under `ΔE` and `ΔF`
   contains all of them. -/
theorem spin_half_braiding_every_item (hqi : q * qi = 1) :
    (∀ (d : ℕ) (i j : Fin d), braidOp q qi 0 (e i j) =
      (if i = j then q else 1) • e j i + (if i < j then q - qi else 0) • (e i j : Vec R 1 d)) ∧
    (∀ n d : ℕ, (∀ k : Fin n, (rep d hqi n (braidGen (coxA n) k) : Module.End R (Vec R n d)) = braidOpₗ q qi k ∧
        (braidOpₗ q qi k - q • 1 : Module.End R (Vec R n d)) * (braidOpₗ q qi k + qi • 1) = 0) ∧
      ∀ b : BraidGroupN n, (rep d hqi n b : Module.End R (Vec R n d)) = jimboEnd hqi (heckeBraidRep q qi hqi b : Hecke R q qi n)) ∧
    (∀ (d : ℕ) (b : BraidGroupN 1), ∃ x ∈ Algebra.adjoin ℤ ({q, qi} : Set R), ∃ y ∈ Algebra.adjoin ℤ ({q, qi} : Set R),
      (rep d hqi 1 b : Module.End R (Vec R 1 d)) = x • 1 + y • braidOpₗ q qi 0) ∧
    ((IsUnit (q + qi) → ∀ (n d : ℕ) (k : Fin n) (w : Vec R n d), ∃! p : Vec R n d × Vec R n d,
        braidOp q qi k p.1 = q • p.1 ∧ braidOp q qi k p.2 = -(qi • p.2) ∧ p.1 + p.2 = w) ∧
      ∀ d : ℕ, 2 ≤ d → (∀ w : Vec R 1 d, ∃ x y, braidOp q qi 0 x = q • x ∧ braidOp q qi 0 y = -(qi • y) ∧ x + y = w) →
        IsUnit (q + qi)) ∧
    ((∀ w : Vec R 1 2, braidOp q qi 0 w = q • w ↔
        ∃! p : R × R × R, w = p.1 • e 0 0 + p.2.1 • (q • e 0 1 + e 1 0) + p.2.2 • e 1 1) ∧
      (IsUnit (q + qi) → ∀ w : Vec R 1 2, braidOp q qi 0 w = -(qi • w) ↔ ∃! b : R, w = b • (e 0 1 - q • e 1 0))) ∧
    ((∀ (n d : ℕ) (a b : Fin d), b.val + 1 = a.val → ∀ (k : Fin n) (w : Vec R n d),
        braidOp q qi k (coprodE q qi a b w) = coprodE q qi a b (braidOp q qi k w) ∧
        braidOp q qi k (coprodF q qi a b w) = coprodF q qi a b (braidOp q qi k w) ∧
        braidOp q qi k (diagOp (kE q qi a b) w) = diagOp (kE q qi a b) (braidOp q qi k w)) ∧
      coprodE q qi 1 0 (e 0 1 - q • e 1 0 : Vec R 1 2) = 0 ∧ coprodF q qi 1 0 (e 0 1 - q • e 1 0 : Vec R 1 2) = 0) ∧
    (IsField R → q ^ 2 + 1 ≠ 0 → ∀ W : Submodule R (Vec R 1 2), (∀ w ∈ W, braidOp q qi 0 w = q • w) →
      (∀ w ∈ W, coprodE q qi 1 0 w ∈ W) → (∀ w ∈ W, coprodF q qi 1 0 w ∈ W) → W ≠ ⊥ →
        ∀ w : Vec R 1 2, braidOp q qi 0 w = q • w → w ∈ W) := by
  refine ⟨fun d => braidOp_e, fun n d => ⟨fun k => ⟨rep_gen hqi k, ?_⟩, rep_apply hqi⟩, fun d b => ?_,
    ⟨fun hu n d => exists_unique_split hqi hu, fun d hd H => ?_⟩, ⟨sym_two_iff hqi, alt_two_iff hqi⟩,
    ⟨fun n d a b hab k w => ⟨braidOp_coprodE hqi hab k w, braidOp_coprodF hqi hab k w, braidOp_diagOp _ k w⟩,
      (coprod_basis hqi).1.2.2.2, (coprod_basis hqi).2.2.2.2⟩, fun hR h2 W => sym_simple hR hqi h2 W⟩
  · have := congrArg (jimboEnd (d := d) hqi) (Hecke.σ_quadratic_factored R q qi n k)
    simpa only [map_mul, map_sub, map_add, map_smul, map_one, map_zero, jimboEnd_σ] using this
  · obtain ⟨x, hx, y, hy, h⟩ := braid_two_span hqi b
    exact ⟨x, hx, y, hy, by rw [rep_apply, h, map_add, map_smul, map_smul, map_one, jimboEnd_σ]⟩
  · exact isUnit_of_split hqi (i := ⟨0, by omega⟩) (j := ⟨1, by omega⟩) (by simp) (H _)

end QOU.Braiding.SpinHalf
