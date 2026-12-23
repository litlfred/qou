import HeckeTemperleyLieb.HyperplaneCount
import HeckeTemperleyLieb.YoungLatticeUpOperator
import HeckeTemperleyLieb.StandardYoungTableauBot

/-!
# Counting flags that a nilpotent matrix lowers

`N` is an endomorphism of `V`, `W ≤ V` with `N W ≤ W`, and `m = (m₁, m₂, …)` a list of
codimensions. A *strict flag* is `W = U₀ ≥ U₁ ≥ …` with `codim(U_i, U_{i−1}) = m_i`, last term
`0`, and `N U_{i−1} ≤ U_i` (`IsStrictFlag`). For `m = (1, …, 1)` these are the complete flags
fixed by the nilpotent `N`, i.e. the points of the Springer fibre.

The Jordan type `λ` of `N` on `W` is recorded by the column lengths of `λ`:
`dim N^j W − dim N^{j+1} W = λ'_j` (`JType`). We prove

* `strictFlag_cols`: for `m = (λ'_0, λ'_1, …)` there is exactly one strict flag, `U_j = N^j W`;
* `card_fullFlag`: over a field with `q` elements the number of complete flags is
  `f^λ q^{n(λ)} + O(q^{n(λ) − 1})`, uniformly in the field, where `f^λ` is the number of
  standard Young tableaux and `n(λ) = ∑ i λ_i`.
-/

open scoped BigOperators

namespace QOU.Springer

open Module Submodule QOU.Mathlib

section Flags

variable {F V : Type} [Field F] [AddCommGroup V] [Module F V]

/-- `l` is a strict flag in `W` for `N` with successive codimensions `m`. -/
def IsStrictFlag (N : End F V) : Submodule F V → List ℕ → List (Submodule F V) → Prop
  | W, [], l => l = [] ∧ W = ⊥
  | _, _ :: _, [] => False
  | W, m :: μ, U :: l => (W.map N ≤ U ∧ U ≤ W ∧ finrank F U + m = finrank F W) ∧
      IsStrictFlag N U μ l

/-- The number of strict flags in `W` for `N` with successive codimensions `m`. -/
noncomputable def flagCount (N : End F V) (W : Submodule F V) (m : List ℕ) : ℕ :=
  Nat.card {l // IsStrictFlag N W m l}

/-- `N` on `W` has Jordan type with column lengths `c`. -/
def JType (N : End F V) (W : Submodule F V) (c : ℕ → ℕ) : Prop :=
  (∃ s, W.map (N ^ s) = ⊥) ∧
    ∀ j, finrank F (W.map (N ^ (j + 1))) + c j = finrank F (W.map (N ^ j))

variable (N : End F V)

lemma map_pow_succ (W : Submodule F V) (j : ℕ) : W.map (N ^ (j + 1)) = (W.map (N ^ j)).map N := by
  rw [pow_succ', ← Submodule.map_comp]; rfl

lemma map_pow_succ' (W : Submodule F V) (j : ℕ) :
    W.map (N ^ (j + 1)) = (W.map N).map (N ^ j) := by
  rw [pow_succ, ← Submodule.map_comp]; rfl

lemma map_pow_zero (W : Submodule F V) : W.map (N ^ 0) = W := by
  rw [pow_zero]; exact Submodule.map_id W

lemma map_pow_anti {W : Submodule F V} (hW : W.map N ≤ W) {i j : ℕ} (h : i ≤ j) :
    W.map (N ^ j) ≤ W.map (N ^ i) := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact ((map_pow_succ' N W _).le.trans (Submodule.map_mono hW)).trans ih

variable [FiniteDimensional F V]

/-- **The flag of a Jordan type is unique**: with codimensions the column lengths of the type,
the only strict flag is `N W ≥ N² W ≥ …`. -/
theorem strictFlag_cols {W : Submodule F V} (hW : W.map N ≤ W) {c : ℕ → ℕ} (h : JType N W c) :
    ∀ (r j : ℕ) (_ : ∀ i, j + r ≤ i → c i = 0) (l : List (Submodule F V)),
      IsStrictFlag N (W.map (N ^ j)) ((List.range' j r).map c) l ↔
        l = (List.range' j r).map fun i => W.map (N ^ (i + 1)) := by
  intro r
  induction r with
  | zero =>
    intro j hc l
    have hbot : W.map (N ^ j) = ⊥ := by
      obtain ⟨s, hs⟩ := h.1
      have hconst : ∀ i, finrank F (W.map (N ^ (j + i))) = finrank F (W.map (N ^ j)) := by
        intro i
        induction i with
        | zero => rfl
        | succ i ih => have := h.2 (j + i); rw [hc (j + i) (by omega)] at this; rw [← ih]; exact this
      have h1 : W.map (N ^ (j + s)) = ⊥ :=
        le_bot_iff.1 (hs ▸ map_pow_anti N hW (Nat.le_add_left s j))
      have := hconst s
      rw [h1, finrank_bot] at this
      exact Submodule.finrank_eq_zero.1 this.symm
    simp [IsStrictFlag, hbot]
  | succ r ih =>
    intro j hc l
    rw [List.range'_succ, List.map_cons, List.map_cons]
    cases l with
    | nil => simp [IsStrictFlag]
    | cons U l =>
      rw [List.cons.injEq, IsStrictFlag]
      constructor
      · rintro ⟨⟨h1, h2, h3⟩, h4⟩
        rw [← map_pow_succ] at h1
        have hU : W.map (N ^ (j + 1)) = U :=
          Submodule.eq_of_le_of_finrank_eq h1 (by have := h.2 j; omega)
        rw [← hU] at h4
        exact ⟨hU.symm, (ih (j + 1) (fun i hi => hc i (by omega)) l).1 h4⟩
      · rintro ⟨rfl, h4⟩
        exact ⟨⟨(map_pow_succ N W j).ge, map_pow_anti N hW (Nat.le_succ j), h.2 j⟩,
          (ih (j + 1) (fun i hi => hc i (by omega)) l).2 h4⟩

/-- There is exactly one strict flag whose codimensions are the column lengths. -/
theorem flagCount_cols {W : Submodule F V} (hW : W.map N ≤ W) {c : ℕ → ℕ} (h : JType N W c)
    (r : ℕ) (hc : ∀ i, r ≤ i → c i = 0) : flagCount N W ((List.range r).map c) = 1 := by
  have key := strictFlag_cols N hW h r 0 (fun i hi => hc i (by omega))
  rw [map_pow_zero, ← List.range_eq_range'] at key
  unfold flagCount
  rw [Nat.card_congr (Equiv.subtypeEquivRight key), Nat.card_unique]

/-! ### Hyperplanes and Jordan types -/

lemma finrank_map_add (P : Submodule F V) (f : End F V) :
    finrank F (P.map f) + finrank F (P ⊓ LinearMap.ker f : Submodule F V) = finrank F P := by
  have h := LinearMap.finrank_range_add_finrank_ker (f.domRestrict P)
  rw [LinearMap.range_domRestrict] at h
  have h2 : (LinearMap.ker (f.domRestrict P)).map P.subtype = P ⊓ LinearMap.ker f := by
    ext x
    simp [Submodule.mem_map, LinearMap.domRestrict_apply, and_comm]
  rw [← h2, ← h, LinearEquiv.finrank_eq (equivMapOfInjective _ P.injective_subtype _).symm]

/-- The part of `W` killed by `N^j`. -/
def Kj (W : Submodule F V) (j : ℕ) : Submodule F V := W ⊓ LinearMap.ker (N ^ j)

omit [FiniteDimensional F V] in
lemma Kj_mono (W : Submodule F V) {i j : ℕ} (h : i ≤ j) : Kj N W i ≤ Kj N W j := by
  refine inf_le_inf_left _ fun x hx => ?_
  rw [LinearMap.mem_ker] at hx ⊢
  rw [← Nat.sub_add_cancel h, pow_add, Module.End.mul_apply, hx, map_zero]

omit [FiniteDimensional F V] in
lemma Kj_zero (W : Submodule F V) : Kj N W 0 = ⊥ := by
  rw [Kj, pow_zero]
  exact le_bot_iff.1 fun x hx => hx.2

omit [FiniteDimensional F V] in
lemma map_Kj (W : Submodule F V) (j : ℕ) : (Kj N W j).map (N ^ j) = ⊥ :=
  LinearMap.le_ker_iff_map.1 inf_le_right

lemma finrank_sup_Kj {W : Submodule F V} (hW : W.map N ≤ W) {c : ℕ → ℕ} (h : JType N W c)
    (j : ℕ) : finrank F (W.map N ⊔ Kj N W j : Submodule F V) + c j = finrank F W := by
  have h1 := finrank_map_add W (N ^ j)
  have h2 := finrank_map_add (W.map N ⊔ Kj N W j) (N ^ j)
  have h3 : (W.map N ⊔ Kj N W j).map (N ^ j) = W.map (N ^ (j + 1)) := by
    rw [Submodule.map_sup, ← map_pow_succ']
    rw [map_Kj, sup_bot_eq]
  have h4 : (W.map N ⊔ Kj N W j) ⊓ LinearMap.ker (N ^ j) = W ⊓ LinearMap.ker (N ^ j) :=
    le_antisymm (inf_le_inf_right _ (sup_le hW inf_le_left)) (le_inf le_sup_right inf_le_right)
  rw [h3, h4] at h2
  have := h.2 j
  omega

/-- Hyperplanes `U` of `W` with `N W ≤ U` that contain `W ∩ ker N^j` but not `W ∩ ker N^{j+1}`. -/
def HypAt (W : Submodule F V) (j : ℕ) : Set (Submodule F V) :=
  Hyper (W.map N ⊔ Kj N W j) W \ Hyper (W.map N ⊔ Kj N W (j + 1)) W

omit [FiniteDimensional F V] in
lemma hyper_anti (W : Submodule F V) {i j : ℕ} (h : i ≤ j) :
    Hyper (W.map N ⊔ Kj N W j) W ⊆ Hyper (W.map N ⊔ Kj N W i) W := fun _ hU =>
  ⟨(sup_le_sup_left (Kj_mono N W h) _).trans hU.1, hU.2⟩

/-- On `U ∈ HypAt j` the type loses one cell in column `j`. -/
theorem jType_of_hypAt {W : Submodule F V} {c : ℕ → ℕ} (h : JType N W c)
    {j : ℕ} {U : Submodule F V} (hU : U ∈ HypAt N W j) :
    U.map N ≤ U ∧ 0 < c j ∧ JType N U (fun i => if i = j then c i - 1 else c i) := by
  obtain ⟨⟨h1, h2, h3⟩, h4⟩ := hU
  have hlow : ∀ i ≤ j, finrank F (U.map (N ^ i)) + 1 = finrank F (W.map (N ^ i)) := by
    intro i hi
    have e : U ⊓ LinearMap.ker (N ^ i) = W ⊓ LinearMap.ker (N ^ i) :=
      le_antisymm (inf_le_inf_right _ h2)
        (le_inf (((Kj_mono N W hi).trans le_sup_right).trans h1) inf_le_right)
    have a := finrank_map_add W (N ^ i)
    have b := finrank_map_add U (N ^ i)
    rw [e] at b
    omega
  have hhigh : ∀ i, j + 1 ≤ i → U.map (N ^ i) = W.map (N ^ i) := by
    intro i hi
    have hK : ¬ Kj N W i ≤ U := fun hK => h4 ⟨sup_le (le_sup_left.trans h1)
      ((Kj_mono N W hi).trans hK), h2, h3⟩
    have hsup : U ⊔ Kj N W i = W := by
      refine Submodule.eq_of_le_of_finrank_le (sup_le h2 inf_le_left) ?_
      have : U < U ⊔ Kj N W i := lt_of_le_of_ne le_sup_left fun e => hK (e ▸ le_sup_right)
      have := Submodule.finrank_lt_finrank_of_lt this
      omega
    conv_rhs => rw [← hsup]
    rw [Submodule.map_sup, map_Kj, sup_bot_eq]
  have hj0 := hlow j le_rfl
  have hj1 := hhigh (j + 1) le_rfl
  have hj2 := h.2 j
  have hle : finrank F (U.map (N ^ (j + 1))) ≤ finrank F (U.map (N ^ j)) :=
    Submodule.finrank_mono (map_pow_anti N ((Submodule.map_mono h2).trans (le_sup_left.trans h1))
      (Nat.le_succ j))
  rw [hj1] at hle
  refine ⟨(Submodule.map_mono h2).trans (le_sup_left.trans h1), by omega, ?_, fun i => ?_⟩
  · obtain ⟨s, hs⟩ := h.1
    exact ⟨s, le_bot_iff.1 (hs ▸ Submodule.map_mono h2)⟩
  · have hi := h.2 i
    dsimp only
    rcases lt_trichotomy i j with hij | rfl | hij
    · rw [if_neg hij.ne]
      have a := hlow i hij.le
      have b := hlow (i + 1) hij
      omega
    · rw [if_pos rfl, hj1]
      omega
    · rw [if_neg hij.ne', hhigh i hij, hhigh (i + 1) (by omega)]
      exact hi

/-- Every hyperplane `U ≥ N W` lies in some `HypAt j`. -/
theorem exists_hypAt {W : Submodule F V} {c : ℕ → ℕ} (h : JType N W c)
    {U : Submodule F V} (hU : U ∈ Hyper (W.map N) W) : ∃ j, U ∈ HypAt N W j := by
  obtain ⟨s, hs⟩ := h.1
  have hsU : ¬ Kj N W s ≤ U := fun hK => by
    have : W ≤ U := fun x hx => hK ⟨hx, by
      have : (N ^ s) x ∈ W.map (N ^ s) := ⟨x, hx, rfl⟩
      rw [hs] at this
      exact this⟩
    have h1 := Submodule.finrank_mono this
    have h2 := hU.2.2
    omega
  -- the last `j` with `W ∩ ker N^j ≤ U`
  obtain ⟨j, hj, hj'⟩ : ∃ j, Kj N W j ≤ U ∧ ¬ Kj N W (j + 1) ≤ U := by
    by_contra hno
    push_neg at hno
    have hall : ∀ j, Kj N W j ≤ U := fun j => by
      induction j with
      | zero => rw [Kj_zero]; exact bot_le
      | succ j ih => exact hno j ih
    exact hsU (hall s)
  exact ⟨j, ⟨sup_le hU.1 hj, hU.2⟩, fun h' => hj' (le_sup_right.trans h'.1)⟩

omit [FiniteDimensional F V] in
lemma hypAt_disjoint (W : Submodule F V) {i j : ℕ} (hij : i ≠ j) :
    Disjoint (HypAt N W i) (HypAt N W j) := by
  rw [Set.disjoint_left]
  intro U hi hj
  rcases lt_or_gt_of_ne hij with h | h
  · exact hi.2 (hyper_anti N W h hj.1)
  · exact hj.2 (hyper_anti N W h hi.1)

/-- **Number of hyperplanes at column `j`**: `M (q − 1) + q^{c (j+1)} = q^{c j}`. -/
theorem card_hypAt [Finite F] {W : Submodule F V} (hW : W.map N ≤ W) {c : ℕ → ℕ}
    (h : JType N W c) (j : ℕ) :
    Nat.card (HypAt N W j) * (Nat.card F - 1) + Nat.card F ^ c (j + 1) = Nat.card F ^ c j := by
  haveI : Finite V := Module.finite_of_finite F
  haveI : Finite (Submodule F V) := finite_submodule
  have a := card_hyper (W.map N ⊔ Kj N W j) W (sup_le hW inf_le_left)
  have b := card_hyper (W.map N ⊔ Kj N W (j + 1)) W (sup_le hW inf_le_left)
  have a' := finrank_sup_Kj N hW h j
  have b' := finrank_sup_Kj N hW h (j + 1)
  rw [show finrank F W - finrank F (W.map N ⊔ Kj N W j : Submodule F V) = c j by omega] at a
  rw [show finrank F W - finrank F (W.map N ⊔ Kj N W (j + 1) : Submodule F V) = c (j + 1)
    by omega] at b
  have hd : Nat.card (HypAt N W j) + Nat.card (Hyper (W.map N ⊔ Kj N W (j + 1)) W) =
      Nat.card (Hyper (W.map N ⊔ Kj N W j) W) := by
    simp only [Nat.card_coe_set_eq]
    exact Set.ncard_diff_add_ncard_of_subset (hyper_anti N W (Nat.le_succ j)) (Set.toFinite _)
  rw [← a, ← b, ← hd]
  ring

/-- A strict flag is its first step and a strict flag in it. -/
def consEquiv (W : Submodule F V) (m : ℕ) (μ : List ℕ) :
    {l // IsStrictFlag N W (m :: μ) l} ≃
      Σ U : {U : Submodule F V // W.map N ≤ U ∧ U ≤ W ∧ finrank F U + m = finrank F W},
        {l // IsStrictFlag N U.1 μ l} where
  toFun l := match l with
    | ⟨[], h⟩ => h.elim
    | ⟨U :: l, h⟩ => ⟨⟨U, h.1⟩, ⟨l, h.2⟩⟩
  invFun p := ⟨p.1.1 :: p.2.1, p.1.2, p.2.2⟩
  left_inv l := match l with
    | ⟨[], h⟩ => h.elim
    | ⟨_ :: _, _⟩ => rfl
  right_inv _ := rfl

theorem finite_strictFlag [Finite F] : ∀ (μ : List ℕ) (W : Submodule F V),
    Finite {l // IsStrictFlag N W μ l}
  | [], W => haveI : Subsingleton {l // IsStrictFlag N W [] l} :=
      ⟨fun a b => Subtype.ext (a.2.1.trans b.2.1.symm)⟩
    inferInstance
  | m :: μ, W => by
    haveI : Finite V := Module.finite_of_finite F
    haveI : Finite (Submodule F V) := finite_submodule
    haveI := finite_strictFlag μ
    exact Finite.of_equiv _ (consEquiv N W m μ).symm

/-- The number of flags with first codimension `1` is a sum over hyperplanes. -/
theorem flagCount_one_cons [Finite F] (W : Submodule F V) (μ : List ℕ) :
    flagCount N W (1 :: μ) = ∑ᶠ U ∈ Hyper (W.map N) W, flagCount N U μ := by
  haveI : Finite V := Module.finite_of_finite F
  haveI : Finite (Submodule F V) := finite_submodule
  haveI := Fintype.ofFinite (Hyper (W.map N) W)
  haveI := finite_strictFlag N μ
  rw [finsum_mem_eq_finite_toFinset_sum _ (Set.toFinite _),
    Finset.sum_subtype (p := (· ∈ Hyper (W.map N) W)) _ fun U => Set.Finite.mem_toFinset _]
  unfold flagCount
  rw [← Nat.card_sigma]
  exact Nat.card_congr (consEquiv N W 1 μ)

end Flags

/-! ### The number of complete flags -/

/-- `n(λ) = ∑ i λ_i`, the sum of the row indices of the cells. -/
def nStat (μ : YoungDiagram) : ℕ := ∑ x ∈ μ.cells, x.1

lemma nStat_eraseCorner (μ : YoungDiagram) (x : ℕ × ℕ) (hx : IsCornerCell μ x) :
    nStat (eraseCorner μ x hx) + x.1 = nStat μ :=
  Finset.sum_erase_add μ.cells (fun y : ℕ × ℕ => y.1) hx.1

lemma colLen_eraseCorner (μ : YoungDiagram) (x : ℕ × ℕ) (hx : IsCornerCell μ x) :
    (eraseCorner μ x hx).colLen =
      fun i => if i = x.2 then μ.colLen i - 1 else μ.colLen i := by
  have hx1 : μ.colLen x.2 = x.1 + 1 := by
    have a := YoungDiagram.mem_iff_lt_colLen.1 hx.1
    have b := mt YoungDiagram.mem_iff_lt_colLen.2 hx.2.1
    omega
  funext i
  refine eq_of_forall_lt_iff fun r => ?_
  rw [← YoungDiagram.mem_iff_lt_colLen, mem_eraseCorner, YoungDiagram.mem_iff_lt_colLen]
  split_ifs with h
  · subst h
    rw [Ne, Prod.ext_iff]
    simp only [and_true]
    omega
  · rw [Ne, Prod.ext_iff]
    simp only [h, and_false, not_false_eq_true, and_true]

lemma corner_of_colLen_lt (μ : YoungDiagram) {j : ℕ} (h : μ.colLen (j + 1) < μ.colLen j) :
    IsCornerCell μ (μ.colLen j - 1, j) := by
  refine ⟨YoungDiagram.mem_iff_lt_colLen.2 (show μ.colLen j - 1 < μ.colLen j by omega),
    mt YoungDiagram.mem_iff_lt_colLen.1 (show ¬ μ.colLen j - 1 + 1 < μ.colLen j by omega),
    mt YoungDiagram.mem_iff_lt_colLen.1 (show ¬ μ.colLen j - 1 < μ.colLen (j + 1) by omega)⟩

lemma colLen_of_corner {μ : YoungDiagram} {x : ℕ × ℕ} (hx : IsCornerCell μ x) :
    μ.colLen x.2 = x.1 + 1 ∧ μ.colLen (x.2 + 1) ≤ x.1 := by
  have a := YoungDiagram.mem_iff_lt_colLen.1 hx.1
  have b := mt YoungDiagram.mem_iff_lt_colLen.2 hx.2.1
  have c := mt YoungDiagram.mem_iff_lt_colLen.2 hx.2.2
  omega

/-- The leading term of the number of hyperplanes at a corner. -/
lemma hyp_bound {M q b : ℤ} {Q : ℤ} (hq : 2 ≤ q) (h : M * (q - 1) + b = Q * q)
    (hb1 : 0 < b) (hbQ : b ≤ Q) : 0 ≤ M - Q ∧ (M - Q) * q ≤ 2 * Q := by
  have h1 : (M - Q) * (q - 1) = Q - b := by linarith
  have h0 : 0 ≤ M - Q := by
    by_contra hneg
    have : (M - Q) * (q - 1) < 0 := mul_neg_of_neg_of_pos (by omega) (by omega)
    omega
  exact ⟨h0, by nlinarith⟩

/-- **Leading term of the number of complete flags.** For each Young diagram `λ` there is a
constant `K` such that for every finite field with `q` elements and every `N`, `W` of Jordan
type `λ`, the number `C` of complete flags satisfies `|C − f^λ q^{n(λ)}| q ≤ K q^{n(λ)}`. -/
theorem card_fullFlag (n : ℕ) : ∀ μ : YoungDiagram, μ.cells.card = n → ∃ K : ℤ, 0 ≤ K ∧
    ∀ (F V : Type) [Field F] [Finite F] [AddCommGroup V] [Module F V] [FiniteDimensional F V]
      (N : End F V) (W : Submodule F V), W.map N ≤ W → JType N W μ.colLen →
      finrank F W = n →
      |(flagCount N W (List.replicate n 1) : ℤ) -
          numStandardYoungTableaux μ * (Nat.card F : ℤ) ^ nStat μ| * Nat.card F ≤
        K * (Nat.card F : ℤ) ^ nStat μ := by
  induction n with
  | zero =>
    intro μ hμ
    refine ⟨0, le_rfl, fun F V _ _ _ _ _ N W _ _ hr => ?_⟩
    have hbot : μ = ⊥ := by
      apply YoungDiagram.ext
      rw [Finset.card_eq_zero.1 hμ]; rfl
    subst hbot
    have hW : W = ⊥ := Submodule.finrank_eq_zero.1 hr
    have hc : flagCount N W (List.replicate 0 1) = 1 := by
      unfold flagCount
      rw [Nat.card_congr (Equiv.subtypeEquivRight (q := fun l => l = [])
        fun l => by simp [IsStrictFlag, hW]), Nat.card_unique]
    rw [hc, numStandardYoungTableaux_bot]
    simp [nStat]
  | succ n ih =>
    intro μ hμ
    choose! K hK0 hK using ih
    refine ⟨∑ x ∈ cornerCells μ, (2 * K (eraseCornerOrSelf μ x) +
      2 * numStandardYoungTableaux (eraseCornerOrSelf μ x)), ?_, ?_⟩
    · refine Finset.sum_nonneg fun x hx => ?_
      have hx' := (mem_cornerCells μ x).1 hx
      have := hK0 (eraseCornerOrSelf μ x) (by
        rw [eraseCornerOrSelf_of hx']; have := card_eraseCorner μ x hx'; omega)
      positivity
    intro F V _ _ _ _ _ N W hW hJ hr
    haveI : Finite V := Module.finite_of_finite F
    haveI : Finite (Submodule F V) := finite_submodule
    haveI := Fintype.ofFinite (Submodule F V)
    have hq : (2 : ℤ) ≤ Nat.card F := by exact_mod_cast Finite.one_lt_card (α := F)
    have hq1 : ((Nat.card F - 1 : ℕ) : ℤ) = (Nat.card F : ℤ) - 1 := by
      have := Finite.one_lt_card (α := F); push_cast [this.le]; rfl
    set q : ℤ := (Nat.card F : ℤ) with hqdef
    -- split the hyperplanes by the corner they remove
    have hdisj : ∀ x ∈ cornerCells μ, ∀ y ∈ cornerCells μ, x ≠ y →
        Disjoint (Set.toFinite (HypAt N W x.2)).toFinset
          (Set.toFinite (HypAt N W y.2)).toFinset := by
      intro x hx y hy hxy
      have hx' := colLen_of_corner ((mem_cornerCells μ x).1 hx)
      have hy' := colLen_of_corner ((mem_cornerCells μ y).1 hy)
      have hne : x.2 ≠ y.2 := fun h => hxy (Prod.ext (by rw [h] at hx'; omega) h)
      rw [Set.Finite.disjoint_toFinset]
      exact hypAt_disjoint N W hne
    have hsplit : (flagCount N W (List.replicate (n + 1) 1) : ℤ) =
        ∑ x ∈ cornerCells μ, ∑ U ∈ (Set.toFinite (HypAt N W x.2)).toFinset,
          (flagCount N U (List.replicate n 1) : ℤ) := by
      rw [List.replicate_succ, flagCount_one_cons,
        finsum_mem_eq_finite_toFinset_sum _ (Set.toFinite _), Nat.cast_sum,
        ← Finset.sum_disjiUnion _ _ hdisj]
      refine Finset.sum_congr (Finset.ext fun U => ?_) fun _ _ => rfl
      rw [Set.Finite.mem_toFinset, Finset.mem_disjiUnion]
      constructor
      · intro hU
        obtain ⟨j, hj⟩ := exists_hypAt N hJ hU
        have hpos : 0 < Nat.card (HypAt N W j) := by
          haveI : Nonempty (HypAt N W j) := ⟨⟨U, hj⟩⟩
          exact Nat.card_pos
        have hcard := card_hypAt N hW hJ j
        have hlt : μ.colLen (j + 1) < μ.colLen j := by
          have h2 : 1 < Nat.card F := Finite.one_lt_card
          refine (Nat.pow_lt_pow_iff_right h2).1 ?_
          have : 0 < Nat.card (HypAt N W j) * (Nat.card F - 1) :=
            Nat.mul_pos hpos (by omega)
          omega
        exact ⟨_, (mem_cornerCells μ _).2 (corner_of_colLen_lt μ hlt),
          (Set.Finite.mem_toFinset _).2 hj⟩
      · rintro ⟨x, _, hU⟩
        have := ((Set.Finite.mem_toFinset _).1 hU).1
        exact ⟨le_sup_left.trans this.1, this.2⟩
    rw [hsplit, branching_finset μ (by omega), Nat.cast_sum, Finset.sum_mul, ← Finset.sum_sub_distrib,
      Finset.sum_mul]
    refine (mul_le_mul_of_nonneg_right (Finset.abs_sum_le_sum_abs _ _) (by omega)).trans ?_
    rw [Finset.sum_mul]
    refine Finset.sum_le_sum fun x hx => ?_
    have hx' := (mem_cornerCells μ x).1 hx
    obtain ⟨hc1, hc2⟩ := colLen_of_corner hx'
    rw [eraseCornerOrSelf_of hx']
    have hνn : (eraseCorner μ x hx').cells.card = n := by
      have := card_eraseCorner μ x hx'; omega
    set ν := eraseCorner μ x hx' with hν
    set f : ℤ := (numStandardYoungTableaux ν : ℤ) with hf
    have hf0 : 0 ≤ f := Nat.cast_nonneg _
    set S := (Set.toFinite (HypAt N W x.2)).toFinset with hS
    set P : ℤ := q ^ nStat ν with hP
    have hP0 : 0 < P := by positivity
    set Q : ℤ := q ^ x.1 with hQ
    have hpow : q ^ nStat μ = P * Q := by rw [hP, hQ, ← pow_add, nStat_eraseCorner]
    -- each summand
    have hterm : ∀ U ∈ S, |(flagCount N U (List.replicate n 1) : ℤ) - f * P| * q ≤ K ν * P := by
      intro U hU
      have hU' := (Set.Finite.mem_toFinset _).1 hU
      obtain ⟨h1, _, h3⟩ := jType_of_hypAt N hJ hU'
      refine hK ν hνn F V N U h1 ?_ ?_
      · rw [hν, colLen_eraseCorner]; exact h3
      · have := hU'.1.2.2; omega
    -- the number of summands
    have hM : (S.card : ℤ) * (q - 1) + q ^ μ.colLen (x.2 + 1) = Q * q := by
      have := card_hypAt N hW hJ x.2
      rw [Nat.card_coe_set_eq, Set.ncard_eq_toFinset_card _ (Set.toFinite _), hc1] at this
      rw [← hq1, hQ, ← pow_succ, hqdef]
      exact_mod_cast this
    obtain ⟨hMQ, hMq⟩ := hyp_bound hq hM (by positivity)
      (pow_le_pow_right₀ (by omega) hc2)
    have hsum : |∑ U ∈ S, ((flagCount N U (List.replicate n 1) : ℤ) - f * P)| * q ≤
        S.card * (K ν * P) := by
      refine (mul_le_mul_of_nonneg_right (Finset.abs_sum_le_sum_abs _ _) (by omega)).trans ?_
      rw [Finset.sum_mul, ← nsmul_eq_mul]
      exact Finset.sum_le_card_nsmul _ _ _ hterm
    have hdecomp : ∑ U ∈ S, (flagCount N U (List.replicate n 1) : ℤ) - f * q ^ nStat μ =
        ∑ U ∈ S, ((flagCount N U (List.replicate n 1) : ℤ) - f * P) + f * P * (S.card - Q) := by
      rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, hpow]
      ring
    have hK' := hK0 ν hνn
    have hM2 : (S.card : ℤ) ≤ 2 * Q := by nlinarith
    rw [hdecomp]
    calc _ ≤ (|∑ U ∈ S, ((flagCount N U (List.replicate n 1) : ℤ) - f * P)| +
          |f * P * (S.card - Q)|) * q :=
          mul_le_mul_of_nonneg_right (abs_add_le _ _) (by omega)
      _ = |∑ U ∈ S, ((flagCount N U (List.replicate n 1) : ℤ) - f * P)| * q +
          f * P * ((S.card - Q) * q) := by
          rw [abs_of_nonneg (mul_nonneg (mul_nonneg hf0 hP0.le) hMQ)]; ring
      _ ≤ 2 * Q * (K ν * P) + f * P * (2 * Q) :=
          add_le_add (hsum.trans (mul_le_mul_of_nonneg_right hM2 (by positivity)))
            (mul_le_mul_of_nonneg_left hMq (by positivity))
      _ = (2 * K ν + 2 * f) * q ^ nStat μ := by rw [hpow]; ring

end QOU.Springer
