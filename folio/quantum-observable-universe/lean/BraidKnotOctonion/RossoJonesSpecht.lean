import BraidKnotOctonion.RossoJonesTwoRow
import BraidKnotOctonion.QuantumGLHWSpechtId

set_option backward.isDefEq.respectTransparency false

/-!
# The standard modules `W_{r,j}` of the Rosso–Jones split are Specht modules

`RossoJonesTwoRow` splits the quantum trace of `V^{⊗r}`, `V = R²`, `r = n + 1`, over the
standard modules `W_{r,j} = ker E ∩ V_{r−j}` (`SchurWeylTrace.WmodE`). This file identifies
each of them with the Specht module of the two-row shape `(r − j, j)`:

* `Em_eq_raiseOp`: the raising operator `E` of the tensor model is the raising operator
  `E₀₁` of the `U_q(gl_d)` model at `d = 2`, and `S_eq_strandBraid`: its strand braidings
  are the `gl_2` Jimbo braidings. So the two models are one model.
* `wmodEquiv`: extension by zero is an isomorphism of `W_{r,j}` onto the highest-weight
  space `HW_μ` of weight `μ = (j, r − j)` (`j` zeros, `r − j` ones).
* `wmod_equiv_specht`: `W_{r,j} ≅ S_{λ(μ)}` as `H_r(q)`-modules, where `H_r(q)` acts on
  `W_{r,j}` through the Jimbo braidings and on `S_{λ(μ)}` by the seminormal representation;
  `λ(μ)` is the two-row diagram with rows `r − j` and `j` (`mem_rowDiagram_twoWeight`).

The Specht identification itself is `QuantumGL.exists_hwSpace_equiv_specht`, for every `d`.

## Base ring (§7c)

`Em_eq_raiseOp`, `S_eq_strandBraid` and `wmodEquiv` hold over any field. The Specht
identification is over a field of characteristic `0` with `q ≠ 0` not a root of unity, because
`exists_hwSpace_equiv_specht` compares modules by their traces.
-/

namespace QOU.Archimedean.SchurWeylTrace

open QOU.Archimedean.RossoJonesGeneral QOU.IwahoriHecke.TensorMarkovModel
open QOU.SchurWeyl.QuantumGL (raiseOp siteOp kap single_apply' content hwSpace IsDom rowDiagram
  hwAct exists_hwSpace_equiv_specht hwSpaceOf_inv_eq)
open QOU.Mathlib (StandardYoungTableau)
open QOU.SchurWeyl.QuantumGLRing (hwSpaceOf weightEnd raiseEnd endOf_apply weightEnd_apply)

variable {R : Type*} [CommRing R]
variable {𝕜 : Type*} [Field 𝕜]

/-! ## The two models agree -/

theorem phiN_eq_prod (q : R) {n : ℕ} (k : Fin (n + 1)) (b : Fin (n + 1) → Fin 2) :
    phiN q k b = ∏ l ∈ Finset.Ioi k, kap (d := 2) q (Ring.inverse q) 0 1 (b l) := by
  rw [phiN, ← Finset.prod_filter]
  refine Finset.prod_congr (by ext l; simp) fun l _ => ?_
  rcases Fin.exists_fin_two.mp ⟨b l, rfl⟩ with h | h <;> simp [h, ki, kap]

/-- **The raising operator of the tensor model is `E₀₁` of the `gl_2` model.** -/
theorem Em_eq_raiseOp (q : R) (n : ℕ) :
    Em q n = raiseOp (d := 2) (n := n + 1) q (Ring.inverse q) 0 1 := by
  ext a b
  rw [Em_apply']
  have hr : raiseOp (d := 2) (n := n + 1) q (Ring.inverse q) 0 1 a b = ∑ k,
      if (∀ l, l ≠ k → a l = b l) then
        (if a k = 1 ∧ b k = 0 then (1 : R) else 0) * ∏ l ∈ Finset.Ioi k, kap q (Ring.inverse q) 0 1 (b l)
      else 0 := by
    unfold raiseOp siteOp
    erw [Finset.sum_apply, Finset.sum_apply]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [← single_apply']
    rfl
  rw [hr]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [phiN_eq_prod]
  by_cases hb : b k = 0
  · by_cases ha : a = Function.update b k 1
    · subst ha
      have hrest : ∀ l, l ≠ k → Function.update b k 1 l = b l := fun l hl =>
        Function.update_of_ne hl _ _
      rw [if_pos hb, if_pos rfl, if_pos hrest, Function.update_self, if_pos ⟨rfl, hb⟩, one_mul]
    · rw [if_pos hb, if_neg ha]
      split_ifs with hrest h1
      · exact absurd (funext fun l => by
          by_cases hl : l = k
          · subst hl; simp [h1.1]
          · rw [Function.update_of_ne hl]; exact hrest l hl) ha
      · rw [zero_mul]
      · rfl
  · rw [if_neg hb]
    split_ifs with _ h1
    · exact absurd h1.2 hb
    · rw [zero_mul]
    · rfl

/-- **The strand braidings of the tensor model are the `gl_2` Jimbo braidings.** -/
theorem S_eq_strandBraid (q : R) {N i : ℕ} (h : i < N) :
    S q N i = QOU.IwahoriHecke.TensorEmbedGL.strandBraid (d := 2) q (Ring.inverse q) (⟨i, h⟩ : Fin N) := by
  rw [S_of_lt q h]
  rfl

/-! ## `W_{r,j}` is the highest-weight space of weight `(j, r − j)` -/

/-- The weight with `j` zeros and `r − j` ones. -/
def twoWeight (n j : ℕ) : Fin 2 → ℕ := ![j, n + 1 - j]

theorem content_one {n : ℕ} (a : Fin n → Fin 2) : content a 1 = ones a := rfl

theorem content_zero {n : ℕ} (a : Fin n → Fin 2) : content a 0 = n - ones a := by
  have h := Finset.card_filter_add_card_filter_not (s := Finset.univ)
    (fun k => a k = 1)
  have h0 : (Finset.univ.filter fun k => ¬ a k = 1) = Finset.univ.filter fun k => a k = 0 := by
    ext k; rcases Fin.exists_fin_two.mp ⟨a k, rfl⟩ with h | h <;> simp [h]
  rw [h0, Finset.card_univ, Fintype.card_fin] at h
  unfold content ones; omega

theorem content_eq_twoWeight_iff {n j : ℕ} (hj : j ≤ n + 1) (a : Fin (n + 1) → Fin 2) :
    content a = twoWeight n j ↔ ones a = n + 1 - j := by
  constructor
  · intro h; rw [← content_one, h]; rfl
  · intro h
    funext x
    rcases Fin.exists_fin_two.mp ⟨x, rfl⟩ with hx | hx <;> subst hx
    · rw [content_zero, h]; simp [twoWeight]; omega
    · rw [content_one, h]; rfl

/-- Extension by zero from the weight-`w` states. -/
def extZ (n w : ℕ) : (St n w → R) →ₗ[R] ((Fin (n + 1) → Fin 2) → R) where
  toFun v b := if h : ones b = w then v ⟨b, h⟩ else 0
  map_add' v v' := funext fun b => by by_cases h : ones b = w <;> simp [h]
  map_smul' c v := funext fun b => by by_cases h : ones b = w <;> simp [h]

theorem extZ_apply {n w : ℕ} (v : St n w → R) (b : Fin (n + 1) → Fin 2) :
    extZ n w v b = if h : ones b = w then v ⟨b, h⟩ else 0 := rfl

theorem ElE_apply (q : R) {n w : ℕ} (v : St n w → R) (a : St n (w + 1)) :
    ElE q n w v a = ∑ b : St n w, Em q n a.1 b.1 * v b := opR_apply _ _ _

theorem raiseEnd_apply_eq (q : R) {n : ℕ} (f : (Fin (n + 1) → Fin 2) → R)
    (a : Fin (n + 1) → Fin 2) :
    raiseEnd (d := 2) q (Ring.inverse q) (n + 1) 0 1 f a = ∑ b, Em q n a b * f b := by
  rw [raiseEnd, endOf_apply, Em_eq_raiseOp]

/-- `E` of an extension by zero is the extension of `E`. -/
theorem raiseEnd_extZ (q : R) {n w : ℕ} (v : St n w → R) (a : Fin (n + 1) → Fin 2) :
    raiseEnd (d := 2) q (Ring.inverse q) (n + 1) 0 1 (extZ n w v) a
      = if h : ones a = w + 1 then ElE q n w v ⟨a, h⟩ else 0 := by
  rw [raiseEnd_apply_eq, sum_over_weight _ w fun b hb => by simp [extZ_apply, hb]]
  split_ifs with h
  · rw [ElE_apply]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [extZ_apply, dif_pos b.2]
  · refine Finset.sum_eq_zero fun b _ => ?_
    by_cases he : Em q n a b.1 = 0
    · rw [he, zero_mul]
    · exact absurd (by rw [Em_weight q a b.1 he, b.2]) h

theorem pairs_two {i j : Fin 2} (hij : (j : ℕ) = i + 1) : i = 0 ∧ j = 1 := by
  rcases Fin.exists_fin_two.mp ⟨i, rfl⟩ with hi | hi <;>
    rcases Fin.exists_fin_two.mp ⟨j, rfl⟩ with hj | hj <;> subst hi hj <;> simp_all

theorem extZ_mem (q : R) {n j : ℕ} (hj : j ≤ n + 1) (v : WmodE q n j) :
    extZ n (n + 1 - j) v ∈ hwSpaceOf (d := 2) q (Ring.inverse q) n (twoWeight n j) := by
  refine ⟨funext fun b => ?_, fun i k hik => ?_⟩
  · rw [weightEnd_apply]
    by_cases h : content b = twoWeight n j
    · rw [if_pos h]
    · rw [if_neg h, extZ_apply, dif_neg (by rwa [← content_eq_twoWeight_iff hj])]
  · obtain ⟨rfl, rfl⟩ := pairs_two hik
    funext a
    rw [raiseEnd_extZ]
    split_ifs with h
    · have hv : ElE q n (n + 1 - j) v = 0 := v.2
      rw [hv]; rfl
    · rfl

theorem support_of_mem {q : R} {n j : ℕ} (hj : j ≤ n + 1) {f : (Fin (n + 1) → Fin 2) → R}
    (hf : f ∈ hwSpaceOf (d := 2) q (Ring.inverse q) n (twoWeight n j)) (b : Fin (n + 1) → Fin 2)
    (hb : ones b ≠ n + 1 - j) : f b = 0 := by
  have h := congrFun hf.1 b
  rw [weightEnd_apply, if_neg (by rwa [content_eq_twoWeight_iff hj])] at h
  exact h.symm

theorem restrict_mem {q : R} {n j : ℕ} (hj : j ≤ n + 1) {f : (Fin (n + 1) → Fin 2) → R}
    (hf : f ∈ hwSpaceOf (d := 2) q (Ring.inverse q) n (twoWeight n j)) :
    (fun s : St n (n + 1 - j) => f s.1) ∈ WmodE q n j := by
  show ElE q n (n + 1 - j) _ = 0
  funext a
  rw [ElE_apply, ← sum_over_weight (fun b => Em q n a.1 b * f b) (n + 1 - j)
    fun b hb => by simp [support_of_mem hj hf b hb]]
  rw [← raiseEnd_apply_eq, hf.2 0 1 rfl]
  rfl

/-- **`W_{r,j} ≅ HW_{(j, r−j)}` by extension by zero**, over any field. -/
noncomputable def wmodEquiv (q : 𝕜) (n j : ℕ) (hj : j ≤ n + 1) :
    WmodE q n j ≃ₗ[𝕜] hwSpace (d := 2) q n (twoWeight n j) where
  toFun v := ⟨extZ n (n + 1 - j) v, by rw [← hwSpaceOf_inv_eq, ← Ring.inverse_eq_inv]; exact extZ_mem q hj v⟩
  invFun f := ⟨fun s => f.1 s.1, restrict_mem hj (by rw [Ring.inverse_eq_inv, hwSpaceOf_inv_eq]; exact f.2)⟩
  map_add' v v' := Subtype.ext (by
    show extZ n (n + 1 - j) ((v + v' : WmodE q n j) : St n (n + 1 - j) → 𝕜) = _
    rw [Submodule.coe_add, map_add]; rfl)
  map_smul' c v := Subtype.ext (by
    show extZ n (n + 1 - j) ((c • v : WmodE q n j) : St n (n + 1 - j) → 𝕜) = _
    rw [Submodule.coe_smul, map_smul]; rfl)
  left_inv v := Subtype.ext (funext fun s => by simp [extZ_apply, s.2])
  right_inv f := Subtype.ext (funext fun b => by
    show extZ n (n + 1 - j) _ b = f.1 b
    rw [extZ_apply]
    split_ifs with h
    · rfl
    · exact (support_of_mem hj (by rw [Ring.inverse_eq_inv, hwSpaceOf_inv_eq]; exact f.2) b h).symm)

@[simp] theorem wmodEquiv_apply_coe (q : 𝕜) {n j : ℕ} (hj : j ≤ n + 1) (v : WmodE q n j) :
    (wmodEquiv q n j hj v : (Fin (n + 1) → Fin 2) → 𝕜) = extZ n (n + 1 - j) v := rfl

/-! ## The Specht identification -/

theorem isDom_twoWeight {n j : ℕ} (hj : 2 * j ≤ n + 1) : IsDom (twoWeight n j) := by
  intro i k hik
  obtain ⟨rfl, rfl⟩ := pairs_two hik
  simp [twoWeight]; omega

theorem sum_twoWeight {n j : ℕ} (hj : j ≤ n + 1) : ∑ y, twoWeight n j y = n + 1 := by
  simp [twoWeight, Fin.sum_univ_two]; omega

/-- `λ(j, r − j)` is the two-row diagram with rows `r − j` and `j`. -/
theorem mem_rowDiagram_twoWeight {n j : ℕ} (hj : 2 * j ≤ n + 1) (p : ℕ × ℕ) :
    p ∈ rowDiagram (twoWeight n j) (isDom_twoWeight hj)
      ↔ (p.1 = 0 ∧ p.2 < n + 1 - j) ∨ (p.1 = 1 ∧ p.2 < j) := by
  rw [QOU.SchurWeyl.QuantumGL.mem_rowDiagram]
  constructor
  · rintro ⟨y, h1, h2⟩
    rcases Fin.exists_fin_two.mp ⟨y, rfl⟩ with hy | hy <;> subst hy
    · right; simp [twoWeight] at h1 h2; omega
    · left; simp [twoWeight] at h1 h2; omega
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · exact ⟨1, by simp [h1], by simpa [twoWeight] using h2⟩
    · exact ⟨0, by simp [h1], by simpa [twoWeight] using h2⟩

/-- **The standard module `W_{r,j}` is the Specht module of `λ(μ)`, `μ = (j, r − j)`.** Over
a field of characteristic `0`, `q ≠ 0` not a root of unity, `2j ≤ r = n + 1`: there is a
linear isomorphism `e : W_{r,j} ≃ S_{λ(μ)}` such that, for every `z ∈ H_r(q)` acting on
`W_{r,j}` through the Jimbo braidings (the strand braidings `S` of the tensor model),
`e (z · v) = ρ_{λ(μ)}(z) e(v)`. -/
theorem wmod_equiv_specht [CharZero 𝕜] (q : 𝕜) (hq : q ≠ 0)
    (hgen : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n j : ℕ) (hj : 2 * j ≤ n + 1) :
    ∃ e : WmodE q n j ≃ₗ[𝕜]
        (StandardYoungTableau (rowDiagram (twoWeight n j) (isDom_twoWeight hj)) → 𝕜),
      ∀ (z : QOU.SchurWeyl.Hecke 𝕜 q q⁻¹ n) (v : WmodE q n j),
        e ((wmodEquiv q n j (by omega)).symm
            (hwAct q hq n (twoWeight n j) z (wmodEquiv q n j (by omega) v)))
          = (QOU.SchurWeyl.SeminormalRep.seminormalRep q hq hgen n
              ((QOU.SchurWeyl.QuantumGL.card_rowDiagram (twoWeight n j) (isDom_twoWeight hj)).trans
                (sum_twoWeight (by omega))) z).mulVec (e v) := by
  obtain ⟨e, he⟩ := exists_hwSpace_equiv_specht q hq hgen n (twoWeight n j)
    (isDom_twoWeight hj) (sum_twoWeight (by omega))
  refine ⟨(wmodEquiv q n j (by omega)).trans e, fun z v => ?_⟩
  rw [LinearEquiv.trans_apply, LinearEquiv.trans_apply, LinearEquiv.apply_symm_apply]
  exact he z _

end QOU.Archimedean.SchurWeylTrace
