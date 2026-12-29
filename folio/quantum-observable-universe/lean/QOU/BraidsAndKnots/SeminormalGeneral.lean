import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Hoefsmit's seminormal form for every shape, ring-first

For a Young diagram `μ` and `n` entries, `SYT μ n` is the finite type of standard tableaux
(fillings `Fin n → μ.cells` that hit every cell and increase along rows and down columns).
On the free module `SYT μ n → R` over a commutative ring `R`, `gen μ D i j` is Hoefsmit's
operator for the adjacent pair `i, j = i + 1`: on basis vectors (`gen_vec`)

  `σ v_T = a(ρ_T) v_T + c(ρ_T) v_{s T}`,  the second term only when `s T` is standard,

with `ρ_T = c_T(j) − c_T(i)` the axial distance and `s T` the tableau with `i, j` swapped.
The scalars are carried by `SeminormalData R`: identities between scalars only
(`a 1 = q`, `a ρ + a (−ρ) = q − q⁻¹`, `c ρ · c (−ρ) = a ρ · a (−ρ) + 1`, `c (±1) = 0`, and the
three-term identity `yb`), no division.

* `gen_sq`    — `σ² = (q − q⁻¹) σ + 1`;
* `gen_braid` — `σ_i σ_{i+1} σ_i = σ_{i+1} σ_i σ_{i+1}`;
* `gen_comm`  — `σ_i σ_k = σ_k σ_i` for `|i − k| ≥ 2`;
* `gen_wt_gen` — `σ_i W_i σ_i = W_{i+1}`, with `W_k` the diagonal weight `e(c_T(k))`;
* `gen_sq_of_bounded`, `gen_braid_of_bounded`, `gen_wt_gen_of_bounded` — the same relations when the
  scalar identities hold only at arguments `|x| ≤ N`, `n ≤ N + 1` (`SeminormalScalars.Bounded`),
  since axial distances stay below `n` (`IsStd.natAbs_rho_le`); this covers `q` a root of unity
  of large order (`hoefsmitScalars_bounded`);
* `hoefsmitData` — over any commutative ring with `q` a unit and every `q^{2x} − 1`
  (`x ≠ 0`) invertible, Hoefsmit's `a_ρ = h/(1 − q^{−2ρ})`, `c_ρ = q⁻¹ + a_ρ`,
  `e_x = q^{2x}` satisfy the hypotheses; `ratData` is the instance `q = 2` over `ℚ`.

The operators are plain maps on `SYT μ n → R`, `R`-linear by `gen_add`, `gen_smul`.

**Method.** Every relation is first proved pointwise on functions of *all* fillings
(`bigGen_*_at`), where the swap is a genuine permutation and each identity is a finite ring
computation in the contents of `i, i+1, i+2`. Restriction to standard tableaux intertwines
(`gen_pull`) because a swap that leaves the standard tableaux has `ρ = ±1` and coupling
`c(∓1) = 0`. The combinatorial inputs are that adjacent entries never share a diagonal
(`IsStd.rho_ne_zero`), nor do `i` and `i + 2` (`IsStd.rho_add_ne_zero`), and that an
inadmissible swap has `ρ = ±1` (`IsStd.rho_of_not_swap`).

Refs: [hoefsmit1974] §2.3, Thm. (2.3.1); [ram1997] §3, Thm. 3.22.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.SeminormalGeneral

/-! ## Cells, fillings, standard tableaux -/

/-- The content `column − row` of a cell. -/
def cont (c : ℕ × ℕ) : ℤ := (c.2 : ℤ) - c.1

variable (μ : YoungDiagram) (n : ℕ)

/-- A filling: the entry `k : Fin n` sits in the cell `p k`. -/
abbrev Filling := Fin n → μ.cells

/-- A filling is **standard** when every cell holds an entry and entries increase in the
componentwise order on cells (along rows and down columns). -/
def IsStd (p : Filling μ n) : Prop :=
  (∀ c : μ.cells, ∃ k, p k = c) ∧
    ∀ k l, (p k).1.1 ≤ (p l).1.1 → (p k).1.2 ≤ (p l).1.2 → k ≤ l

instance (p : Filling μ n) : Decidable (IsStd μ n p) := by
  unfold IsStd; infer_instance

/-- Standard Young tableaux of shape `μ` with entries `Fin n`. -/
def SYT : Type := {p : Filling μ n // IsStd μ n p}

instance : Fintype (SYT μ n) := inferInstanceAs (Fintype {p : Filling μ n // IsStd μ n p})
instance : DecidableEq (SYT μ n) := inferInstanceAs (DecidableEq {p : Filling μ n // IsStd μ n p})

variable {μ n}

/-- Axial distance of `i, j` in `p`: content of the cell of `j` minus that of `i`. -/
def rho (p : Filling μ n) (i j : Fin n) : ℤ := cont (p j).1 - cont (p i).1

/-! ## Combinatorics of standard tableaux -/

section Comb

variable {p : Filling μ n}

theorem IsStd.injective (hp : IsStd μ n p) : Function.Injective p := by
  intro k l h
  have h1 := hp.2 k l (by rw [h]) (by rw [h])
  have h2 := hp.2 l k (by rw [h]) (by rw [h])
  exact le_antisymm h1 h2

/-- A cell between the cells of `k` and `l` holds an entry between `k` and `l`. -/
theorem IsStd.between (hp : IsStd μ n p) {k l : Fin n} {d : ℕ × ℕ}
    (h1 : (p k).1.1 ≤ d.1) (h2 : (p k).1.2 ≤ d.2) (h3 : d.1 ≤ (p l).1.1) (h4 : d.2 ≤ (p l).1.2) :
    ∃ e : Fin n, (p e).1 = d ∧ k ≤ e ∧ e ≤ l := by
  have hd : d ∈ μ.cells := by
    have hl := (p l).2
    rw [YoungDiagram.mem_cells] at hl ⊢
    exact μ.up_left_mem h3 h4 hl
  obtain ⟨e, he⟩ := hp.1 ⟨d, hd⟩
  have he' : (p e).1 = d := by rw [he]
  refine ⟨e, he', hp.2 k e (by rw [he']; exact h1) (by rw [he']; exact h2),
    hp.2 e l (by rw [he']; exact h3) (by rw [he']; exact h4)⟩

/-- Adjacent entries in comparable cells are in the same row or column, next to each other:
the axial distance is `±1`. -/
theorem IsStd.rho_of_le (hp : IsStd μ n p) {i j : Fin n} (hij : (j : ℕ) = i + 1)
    (h1 : (p i).1.1 ≤ (p j).1.1) (h2 : (p i).1.2 ≤ (p j).1.2) :
    rho p i j = 1 ∨ rho p i j = -1 := by
  have hne : (p i).1 ≠ (p j).1 := by
    intro h
    have := hp.injective (Subtype.ext h)
    rw [this] at hij; omega
  rcases Nat.lt_or_ge (p i).1.2 (p j).1.2 with hc | hc
  · obtain ⟨e, he, hie, hej⟩ := hp.between (k := i) (l := j) (d := ((p j).1.1, (p j).1.2 - 1))
      h1 (by simp only; omega) le_rfl (by simp only; omega)
    have hev : (e : ℕ) = i ∨ (e : ℕ) = j := by
      have := Fin.le_iff_val_le_val.mp hie; have := Fin.le_iff_val_le_val.mp hej; omega
    rcases hev with hev | hev
    · have : e = i := Fin.ext hev
      subst this
      left
      have ha : (p e).1.1 = (p j).1.1 := by rw [he]
      have hb : (p e).1.2 = (p j).1.2 - 1 := by rw [he]
      unfold rho cont; omega
    · have : e = j := Fin.ext hev
      subst this
      have hb : (p e).1.2 = (p e).1.2 - 1 := by
        conv_lhs => rw [he]
      omega
  · have hc' : (p i).1.2 = (p j).1.2 := le_antisymm h2 hc
    have hr : (p i).1.1 < (p j).1.1 := by
      rcases Nat.lt_or_ge (p i).1.1 (p j).1.1 with h | h
      · exact h
      · exact absurd (Prod.ext (le_antisymm h1 h) hc') hne
    obtain ⟨e, he, hie, hej⟩ := hp.between (k := i) (l := j) (d := ((p j).1.1 - 1, (p j).1.2))
      (by simp only; omega) h2 (by simp only; omega) le_rfl
    have hev : (e : ℕ) = i ∨ (e : ℕ) = j := by
      have := Fin.le_iff_val_le_val.mp hie; have := Fin.le_iff_val_le_val.mp hej; omega
    rcases hev with hev | hev
    · have : e = i := Fin.ext hev
      subst this
      right
      have ha : (p e).1.1 = (p j).1.1 - 1 := by rw [he]
      unfold rho cont; omega
    · have : e = j := Fin.ext hev
      subst this
      have ha : (p e).1.1 = (p e).1.1 - 1 := by
        conv_lhs => rw [he]
      omega

/-- Two cells of equal content are comparable. -/
theorem cell_comparable_of_cont_eq {c d : ℕ × ℕ} (h : cont c = cont d) :
    (c.1 ≤ d.1 ∧ c.2 ≤ d.2) ∨ (d.1 ≤ c.1 ∧ d.2 ≤ c.2) := by
  unfold cont at h; omega

/-- Swapping adjacent entries `i, j = i + 1` keeps a filling standard unless the cell of `i`
lies weakly above-left of the cell of `j`. -/
theorem IsStd.swap (hp : IsStd μ n p) {i j : Fin n} (hij : (j : ℕ) = i + 1)
    (hn : ¬((p i).1.1 ≤ (p j).1.1 ∧ (p i).1.2 ≤ (p j).1.2)) :
    IsStd μ n (p ∘ Equiv.swap i j) := by
  refine ⟨fun c => ?_, fun k l h1 h2 => ?_⟩
  · obtain ⟨k, hk⟩ := hp.1 c
    exact ⟨Equiv.swap i j k, by simp [hk]⟩
  · have hle := hp.2 _ _ h1 h2
    have hij' : i ≠ j := by intro h; rw [h] at hij; omega
    rw [Fin.le_iff_val_le_val] at hle ⊢
    simp only [Function.comp_apply] at h1 h2
    by_cases hki : k = i
    · subst hki
      rw [Equiv.swap_apply_left] at hle
      by_cases hlj : l = k
      · subst hlj; exact le_rfl
      by_cases hli : l = j
      · subst hli; omega
      rw [Equiv.swap_apply_of_ne_of_ne hlj hli] at hle; omega
    by_cases hkj : k = j
    · subst hkj
      rw [Equiv.swap_apply_right] at hle
      by_cases hli : l = i
      · subst hli
        rw [Equiv.swap_apply_right, Equiv.swap_apply_left] at h1 h2
        exact absurd ⟨h1, h2⟩ hn
      by_cases hlj : l = k
      · subst hlj; exact le_rfl
      rw [Equiv.swap_apply_of_ne_of_ne hli hlj] at hle
      have : (l : ℕ) ≠ i := fun h => hli (Fin.ext h)
      omega
    rw [Equiv.swap_apply_of_ne_of_ne hki hkj] at hle
    have hki' : (k : ℕ) ≠ i := fun h => hki (Fin.ext h)
    have hkj' : (k : ℕ) ≠ j := fun h => hkj (Fin.ext h)
    by_cases hli : l = i
    · subst hli; rw [Equiv.swap_apply_left] at hle; omega
    by_cases hlj : l = j
    · subst hlj; rw [Equiv.swap_apply_right] at hle; omega
    rw [Equiv.swap_apply_of_ne_of_ne hli hlj] at hle; exact hle

/-- When the swap of `i, j = i + 1` is not standard, the axial distance is `±1`. -/
theorem IsStd.rho_of_not_swap (hp : IsStd μ n p) {i j : Fin n} (hij : (j : ℕ) = i + 1)
    (hn : ¬IsStd μ n (p ∘ Equiv.swap i j)) : rho p i j = 1 ∨ rho p i j = -1 := by
  by_cases h : (p i).1.1 ≤ (p j).1.1 ∧ (p i).1.2 ≤ (p j).1.2
  · exact hp.rho_of_le hij h.1 h.2
  · exact absurd (hp.swap hij h) hn

/-- Adjacent entries never share a diagonal. -/
theorem IsStd.rho_ne_zero (hp : IsStd μ n p) {i j : Fin n} (hij : (j : ℕ) = i + 1) :
    rho p i j ≠ 0 := by
  intro h0
  have hc : cont (p i).1 = cont (p j).1 := by unfold rho at h0; omega
  rcases cell_comparable_of_cont_eq hc with h | h
  · rcases hp.rho_of_le hij h.1 h.2 with h' | h' <;> omega
  · have := Fin.le_iff_val_le_val.mp (hp.2 j i h.1 h.2); omega

/-- The entries `i` and `i + 2` never share a diagonal. -/
theorem IsStd.rho_add_ne_zero (hp : IsStd μ n p) {i j k : Fin n} (hij : (j : ℕ) = i + 1)
    (hjk : (k : ℕ) = j + 1) : rho p i j + rho p j k ≠ 0 := by
  intro h0
  have hc : cont (p i).1 = cont (p k).1 := by unfold rho at h0; omega
  rcases cell_comparable_of_cont_eq hc with h | h
  · have hne : (p i).1.1 < (p k).1.1 := by
      rcases Nat.lt_or_ge (p i).1.1 (p k).1.1 with h' | h'
      · exact h'
      · have he : (p i).1 = (p k).1 := by
          have : (p i).1.1 = (p k).1.1 := le_antisymm h.1 h'
          unfold cont at hc
          exact Prod.ext this (by omega)
        have := hp.injective (Subtype.ext he)
        rw [this] at hij; omega
    have hne2 : (p i).1.2 < (p k).1.2 := by unfold cont at hc; omega
    obtain ⟨e1, he1, hie1, he1k⟩ := hp.between (k := i) (l := k)
      (d := ((p i).1.1, (p i).1.2 + 1)) le_rfl (by simp only; omega) (by simp only; omega)
      (by simp only; omega)
    obtain ⟨e2, he2, hie2, he2k⟩ := hp.between (k := i) (l := k)
      (d := ((p i).1.1 + 1, (p i).1.2)) (by simp only; omega) le_rfl (by simp only; omega)
      (by simp only; omega)
    have v1 := Fin.le_iff_val_le_val.mp hie1; have v2 := Fin.le_iff_val_le_val.mp he1k
    have v3 := Fin.le_iff_val_le_val.mp hie2; have v4 := Fin.le_iff_val_le_val.mp he2k
    have e1i : (e1 : ℕ) ≠ i := by
      intro h; have : e1 = i := Fin.ext h; subst this
      have : (p e1).1.2 = (p e1).1.2 + 1 := by conv_lhs => rw [he1]
      omega
    have e1k : (e1 : ℕ) ≠ k := by
      intro h; have : e1 = k := Fin.ext h; subst this
      have : (p e1).1.1 = (p i).1.1 := by rw [he1]
      omega
    have e2i : (e2 : ℕ) ≠ i := by
      intro h; have : e2 = i := Fin.ext h; subst this
      have : (p e2).1.1 = (p e2).1.1 + 1 := by conv_lhs => rw [he2]
      omega
    have e2k : (e2 : ℕ) ≠ k := by
      intro h; have : e2 = k := Fin.ext h; subst this
      have : (p e2).1.2 = (p i).1.2 := by rw [he2]
      omega
    have : e1 = e2 := Fin.ext (by omega)
    subst this
    have := congrArg Prod.fst (he1.symm.trans he2)
    simp at this
  · have := Fin.le_iff_val_le_val.mp (hp.2 k i h.1 h.2); omega

/-- The entry `0` sits in the corner cell `(0, 0)`, of content `0`. -/
theorem IsStd.cont_zero (hp : IsStd μ n p) (k : Fin n) (hk : (k : ℕ) = 0) :
    cont (p k).1 = 0 := by
  have h00 : ((0 : ℕ), (0 : ℕ)) ∈ μ.cells := by
    have hl := (p k).2
    rw [YoungDiagram.mem_cells] at hl ⊢
    exact μ.up_left_mem (Nat.zero_le _) (Nat.zero_le _) hl
  obtain ⟨e, he⟩ := hp.1 ⟨(0, 0), h00⟩
  have he' : (p e).1 = (0, 0) := by rw [he]
  have hle := hp.2 e k (by rw [he']; exact Nat.zero_le _) (by rw [he']; exact Nat.zero_le _)
  have : e = k := Fin.ext (by have := Fin.le_iff_val_le_val.mp hle; omega)
  subst this
  rw [he']; rfl

/-- The entries of a standard tableau run over every cell once. -/
theorem IsStd.bijective (hp : IsStd μ n p) : Function.Bijective p :=
  ⟨hp.injective, hp.1⟩

/-- **Axial distances are bounded by the number of cells**: the first row out to one cell and the
first column down to the other lie in the shape, which has `n` cells. -/
theorem IsStd.cont_sub_lt (hp : IsStd μ n p) (k l : Fin n) :
    cont (p k).1 - cont (p l).1 < n := by
  have hcard : μ.cells.card = n := by
    have := Fintype.card_of_bijective hp.bijective
    simpa using this.symm
  have hk : ((p k).1.1, (p k).1.2) ∈ μ := by simpa using (p k).2
  have hl : ((p l).1.1, (p l).1.2) ∈ μ := by simpa using (p l).2
  have hsub : (Finset.range ((p k).1.2 + 1)).image (fun j => ((0 : ℕ), j))
      ∪ (Finset.range (p l).1.1).image (fun i => (i + 1, (0 : ℕ))) ⊆ μ.cells := by
    intro y hy
    rw [YoungDiagram.mem_cells]
    rcases Finset.mem_union.mp hy with h | h
    · obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp h
      exact μ.up_left_mem (Nat.zero_le _) (by have := Finset.mem_range.mp hj; omega) hk
    · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp h
      exact μ.up_left_mem (by have := Finset.mem_range.mp hi; omega) (Nat.zero_le _) hl
  have hdisj : Disjoint ((Finset.range ((p k).1.2 + 1)).image (fun j => ((0 : ℕ), j)))
      ((Finset.range (p l).1.1).image (fun i => (i + 1, (0 : ℕ)))) := by
    rw [Finset.disjoint_left]
    intro y h1 h2
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp h1
    obtain ⟨i, -, h⟩ := Finset.mem_image.mp h2
    simp at h
  have h := Finset.card_le_card hsub
  rw [Finset.card_union_of_disjoint hdisj,
    Finset.card_image_of_injective _ (fun a b h => (Prod.mk.inj h).2),
    Finset.card_image_of_injective _ (fun a b h => by simpa using (Prod.mk.inj h).1),
    Finset.card_range, Finset.card_range, hcard] at h
  unfold cont
  omega

theorem IsStd.natAbs_rho_le (hp : IsStd μ n p) {N : ℕ} (hn : n ≤ N + 1) (i j : Fin n) :
    (rho p i j).natAbs ≤ N := by
  have h1 := hp.cont_sub_lt i j
  have h2 := hp.cont_sub_lt j i
  unfold rho
  omega

end Comb

/-! ## Seminormal data: the scalar identities, ring-first -/

/-- The scalars that enter the seminormal operators, with no relation asked of them: `a ρ` is the
diagonal entry at axial distance `ρ`, `c ρ` the coupling, `e x` the Jucys–Murphy weight. -/
structure SeminormalScalars (R : Type*) where
  q : R
  qi : R
  a : ℤ → R
  c : ℤ → R
  e : ℤ → R

/-- The scalar identities, asked only at arguments of absolute value at most `N`.  A tableau with
`N + 1` cells has no larger axial distance, so these are all that its operators use.  They can hold
when `q` is a root of unity of large order. -/
structure SeminormalScalars.Bounded {R : Type*} [CommRing R] (S : SeminormalScalars R) (N : ℕ) :
    Prop where
  q_mul_qi : S.q * S.qi = 1
  a_add_neg : ∀ x, x ≠ 0 → x.natAbs ≤ N → S.a x + S.a (-x) = S.q - S.qi
  c_one : S.c 1 = 0
  c_neg_one : S.c (-1) = 0
  c_mul : ∀ x, x ≠ 0 → x.natAbs ≤ N → S.c x * S.c (-x) = S.a x * S.a (-x) + 1
  yb : ∀ x y, x ≠ 0 → y ≠ 0 → x + y ≠ 0 → x.natAbs ≤ N → y.natAbs ≤ N → (x + y).natAbs ≤ N →
    S.a x * S.a y = S.a (x + y) * (S.a x + S.a y - (S.q - S.qi))
  e_zero : S.e 0 = 1
  a_e : ∀ x y, x ≠ y → (y - x).natAbs ≤ N → S.a (y - x) * (S.e y - S.e x) = (S.q - S.qi) * S.e y

/-- The scalars of the seminormal form over a commutative ring, as identities between
scalars only: `a ρ` is the diagonal entry at axial distance `ρ`, `c ρ` the coupling, `e x`
the Jucys–Murphy weight `q^{2x}`. With `q` not a root of unity,
`a ρ = h q^{2ρ}/(q^{2ρ} − 1)`, `c ρ = q⁻¹ + a ρ` (`c 1 = 0`), `e x = q^{2x}`
(`hoefsmitData`). -/
structure SeminormalData (R : Type*) [CommRing R] extends SeminormalScalars R where
  q_mul_qi : q * qi = 1
  a_one : a 1 = q
  a_add_neg : ∀ x, x ≠ 0 → a x + a (-x) = q - qi
  c_one : c 1 = 0
  c_neg_one : c (-1) = 0
  c_mul : ∀ x, x ≠ 0 → c x * c (-x) = a x * a (-x) + 1
  yb : ∀ x y, x ≠ 0 → y ≠ 0 → x + y ≠ 0 → a x * a y = a (x + y) * (a x + a y - (q - qi))
  e_zero : e 0 = 1
  e_add : ∀ x y, e (x + y) = e x * e y
  a_e : ∀ x y, x ≠ y → a (y - x) * (e y - e x) = (q - qi) * e y

instance {R : Type*} [CommRing R] : CoeOut (SeminormalData R) (SeminormalScalars R) :=
  ⟨SeminormalData.toSeminormalScalars⟩

/-- Seminormal data satisfy the identities up to every bound. -/
theorem SeminormalData.bounded {R : Type*} [CommRing R] (D : SeminormalData R) (N : ℕ) :
    D.toSeminormalScalars.Bounded N where
  q_mul_qi := D.q_mul_qi
  a_add_neg x hx _ := D.a_add_neg x hx
  c_one := D.c_one
  c_neg_one := D.c_neg_one
  c_mul x hx _ := D.c_mul x hx
  yb x y hx hy hxy _ _ _ := D.yb x y hx hy hxy
  e_zero := D.e_zero
  a_e x y hxy _ := D.a_e x y hxy

variable {R : Type*} [CommRing R] (D : SeminormalScalars R) {N : ℕ}

/-! ## The operators on all fillings -/

/-- On functions of all fillings: `(Σ F)(p) = a(ρ) F(p) + c(−ρ) F(p ∘ (i j))`. -/
def bigGen (i j : Fin n) (F : Filling μ n → R) : Filling μ n → R :=
  fun p => D.a (rho p i j) * F p + D.c (-rho p i j) * F (p ∘ Equiv.swap i j)

@[simp] theorem bigGen_apply (i j : Fin n) (F : Filling μ n → R) (p : Filling μ n) :
    bigGen D i j F p = D.a (rho p i j) * F p + D.c (-rho p i j) * F (p ∘ Equiv.swap i j) := rfl

/-- The diagonal weight operator `(W_k F)(p) = e(c_p(k)) F(p)`. -/
def bigWt (k : Fin n) (F : Filling μ n → R) : Filling μ n → R :=
  fun p => D.e (cont (p k).1) * F p

@[simp] theorem bigWt_apply (k : Fin n) (F : Filling μ n → R) (p : Filling μ n) :
    bigWt D k F p = D.e (cont (p k).1) * F p := rfl

theorem rho_comp (p : Filling μ n) (σ : Equiv.Perm (Fin n)) (i j : Fin n) :
    rho (p ∘ σ) i j = cont (p (σ j)).1 - cont (p (σ i)).1 := rfl

theorem comp_swap_swap (p : Filling μ n) (i j : Fin n) :
    (p ∘ Equiv.swap i j) ∘ Equiv.swap i j = p := by
  funext k; simp

/-- Pointwise Hecke relation on fillings with `ρ ≠ 0`. -/
theorem bigGen_sq_at (L : D.Bounded N) (i j : Fin n) (F : Filling μ n → R) (p : Filling μ n)
    (h0 : rho p i j ≠ 0) (hb : (rho p i j).natAbs ≤ N) :
    bigGen D i j (bigGen D i j F) p = (D.q - D.qi) * bigGen D i j F p + F p := by
  have hr : rho (p ∘ Equiv.swap i j) i j = -rho p i j := by
    rw [rho_comp, Equiv.swap_apply_left, Equiv.swap_apply_right]; unfold rho; ring
  simp only [bigGen_apply, hr, neg_neg, comp_swap_swap]
  have h1 := L.a_add_neg _ h0 hb
  have h2 := L.c_mul _ h0 hb
  linear_combination F p * h2
    + (D.a (rho p i j) * F p + D.c (-rho p i j) * F (p ∘ Equiv.swap i j)) * h1

theorem comp_swap_braid (p : Filling μ n) {i j k : Fin n} (hij : i ≠ j) (hjk : j ≠ k)
    (hik : i ≠ k) :
    ((p ∘ Equiv.swap i j) ∘ Equiv.swap j k) ∘ Equiv.swap i j
      = ((p ∘ Equiv.swap j k) ∘ Equiv.swap i j) ∘ Equiv.swap j k := by
  funext m
  simp only [Function.comp_apply]
  congr 1
  have hji := hij.symm; have hkj := hjk.symm; have hki := hik.symm
  by_cases hmi : m = i
  · subst hmi; simp [Equiv.swap_apply_of_ne_of_ne, *]
  by_cases hmj : m = j
  · subst hmj; simp [Equiv.swap_apply_of_ne_of_ne, *]
  by_cases hmk : m = k
  · subst hmk; simp [Equiv.swap_apply_of_ne_of_ne, *]
  simp [Equiv.swap_apply_of_ne_of_ne, *]

/-- Pointwise braid relation on fillings whose three axial distances are nonzero. -/
theorem bigGen_braid_at (L : D.Bounded N) {i j k : Fin n} (hij : i ≠ j) (hjk : j ≠ k) (hik : i ≠ k)
    (F : Filling μ n → R) (p : Filling μ n)
    (hu : rho p i j ≠ 0) (hv : rho p j k ≠ 0) (huv : rho p i j + rho p j k ≠ 0)
    (bu : (rho p i j).natAbs ≤ N) (bv : (rho p j k).natAbs ≤ N)
    (buv : (rho p i j + rho p j k).natAbs ≤ N) :
    bigGen D i j (bigGen D j k (bigGen D i j F)) p
      = bigGen D j k (bigGen D i j (bigGen D j k F)) p := by
  simp only [bigGen_apply, comp_swap_swap, comp_swap_braid p hij hjk hik]
  simp only [rho, Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right,
    Equiv.swap_apply_of_ne_of_ne hik.symm hjk.symm, Equiv.swap_apply_of_ne_of_ne hij hik]
  unfold rho at hu hv huv bu bv buv
  generalize cont (p i).1 = x at *
  generalize cont (p j).1 = y at *
  generalize cont (p k).1 = z at *
  rw [show x - y = -(y - x) by ring, show y - z = -(z - y) by ring,
    show z - x = (y - x) + (z - y) by ring, neg_neg, neg_neg] at *
  generalize y - x = u at *
  generalize z - y = v at *
  have yb := L.yb u v hu hv huv bu bv buv
  have hau := L.a_add_neg u hu bu
  have hav := L.a_add_neg v hv bv
  have hcu := L.c_mul u hu bu
  have hcv := L.c_mul v hv bv
  linear_combination (F p * (D.a u - D.a v) + D.c (-u) * F (p ∘ Equiv.swap i j)
      - D.c (-v) * F (p ∘ Equiv.swap j k)) * yb
    + (F p * D.a (u + v) * D.a u + D.c (-u) * D.a (u + v) * F (p ∘ Equiv.swap i j)) * hau
    + (-(F p * D.a (u + v) * D.a v) - D.c (-v) * D.a (u + v) * F (p ∘ Equiv.swap j k)) * hav
    + F p * D.a (u + v) * hcu - F p * D.a (u + v) * hcv

theorem comp_swap_comm (p : Filling μ n) {i j k l : Fin n} (hik : i ≠ k) (hil : i ≠ l)
    (hjk : j ≠ k) (hjl : j ≠ l) :
    (p ∘ Equiv.swap i j) ∘ Equiv.swap k l = (p ∘ Equiv.swap k l) ∘ Equiv.swap i j := by
  funext m
  simp only [Function.comp_apply]
  congr 1
  have hki := hik.symm; have hli := hil.symm; have hkj := hjk.symm; have hlj := hjl.symm
  by_cases hmi : m = i
  · subst hmi; simp [Equiv.swap_apply_of_ne_of_ne, *]
  by_cases hmj : m = j
  · subst hmj; simp [Equiv.swap_apply_of_ne_of_ne, *]
  by_cases hmk : m = k
  · subst hmk; simp [Equiv.swap_apply_of_ne_of_ne, *]
  by_cases hml : m = l
  · subst hml; simp [Equiv.swap_apply_of_ne_of_ne, *]
  simp [Equiv.swap_apply_of_ne_of_ne, *]

/-- Pointwise far commutation on all fillings. -/
theorem bigGen_comm_at {i j k l : Fin n} (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k)
    (hjl : j ≠ l) (F : Filling μ n → R) (p : Filling μ n) :
    bigGen D i j (bigGen D k l F) p = bigGen D k l (bigGen D i j F) p := by
  simp only [bigGen_apply, comp_swap_comm p hik hil hjk hjl]
  simp only [rho, Function.comp_apply, Equiv.swap_apply_of_ne_of_ne hik hil,
    Equiv.swap_apply_of_ne_of_ne hjk hjl, Equiv.swap_apply_of_ne_of_ne hik.symm hjk.symm,
    Equiv.swap_apply_of_ne_of_ne hil.symm hjl.symm]
  ring

/-- Pointwise Jucys–Murphy step: conjugating the weight of `i` by `σ_{ij}` gives the weight
of `j`. -/
theorem bigGen_wt_at (L : D.Bounded N) {i j : Fin n} (F : Filling μ n → R) (p : Filling μ n)
    (h0 : rho p i j ≠ 0) (hb : (rho p i j).natAbs ≤ N) :
    bigGen D i j (bigWt D i (bigGen D i j F)) p = bigWt D j F p := by
  have hr : rho (p ∘ Equiv.swap i j) i j = -rho p i j := by
    rw [rho_comp, Equiv.swap_apply_left, Equiv.swap_apply_right]; unfold rho; ring
  simp only [bigGen_apply, bigWt_apply, hr, neg_neg, comp_swap_swap, Function.comp_apply,
    Equiv.swap_apply_left]
  have hA := L.a_add_neg _ h0 hb
  have hC := L.c_mul _ h0 hb
  have hxy : cont (p i).1 ≠ cont (p j).1 := by unfold rho at h0; omega
  have hE := L.a_e _ _ hxy hb
  have hrr : rho p i j = cont (p j).1 - cont (p i).1 := rfl
  rw [← hrr] at hE
  linear_combination (F p * D.a (rho p i j) * D.e (cont (p j).1)
      + D.c (-rho p i j) * F (p ∘ Equiv.swap i j) * D.e (cont (p j).1)) * hA
    - (F p * D.a (rho p i j) + D.c (-rho p i j) * F (p ∘ Equiv.swap i j)) * hE
    + F p * D.e (cont (p j).1) * hC

/-! ## The seminormal operators on standard tableaux -/

variable (μ) in
/-- **Hoefsmit's seminormal operator** for the pair `i, j` on the free module `SYT μ n → R`,
in coordinates: the coefficient of `v_T` in `σ f` is `a(ρ_T) f(T)`, plus `c(ρ_{s T}) f(s T)`
when the swapped tableau `s T` is standard (`ρ_{s T} = −ρ_T`). On basis vectors this is
`σ v_T = a(ρ_T) v_T + c(ρ_T) v_{s T}` (`gen_vec`); it is `R`-linear (`gen_add`,
`gen_smul`). -/
def gen (i j : Fin n) (f : SYT μ n → R) : SYT μ n → R :=
  fun T => D.a (rho T.1 i j) * f T +
    (if h : IsStd μ n (T.1 ∘ Equiv.swap i j) then D.c (-rho T.1 i j) * f ⟨_, h⟩ else 0)

theorem gen_add (i j : Fin n) (f g : SYT μ n → R) :
    gen μ D i j (f + g) = gen μ D i j f + gen μ D i j g := by
  funext T; simp only [gen, Pi.add_apply]; split_ifs <;> ring

theorem gen_smul (i j : Fin n) (r : R) (f : SYT μ n → R) :
    gen μ D i j (r • f) = r • gen μ D i j f := by
  funext T; simp only [gen, Pi.smul_apply, smul_eq_mul]; split_ifs <;> ring

variable (μ) in
/-- The Jucys–Murphy weight operator `(W_k f)(T) = e(c_T(k)) f(T)`. -/
def wt (k : Fin n) (f : SYT μ n → R) : SYT μ n → R := fun T => D.e (cont (T.1 k).1) * f T

/-- Restriction from all fillings to standard tableaux. -/
def pull (F : Filling μ n → R) : SYT μ n → R := fun T => F T.1

/-- Extension by zero from standard tableaux to all fillings. -/
def extend (f : SYT μ n → R) : Filling μ n → R :=
  fun p => if h : IsStd μ n p then f ⟨p, h⟩ else 0

theorem pull_extend (f : SYT μ n → R) : pull (extend f) = f := by
  funext T; simp only [pull, extend, dif_pos T.2]; rfl

theorem gen_pull (L : D.Bounded N) {i j : Fin n} (hij : (j : ℕ) = i + 1) (F : Filling μ n → R) :
    gen μ D i j (pull F) = pull (bigGen D i j F) := by
  funext T
  show D.a (rho T.1 i j) * F T.1 +
      (if h : IsStd μ n (T.1 ∘ Equiv.swap i j) then D.c (-rho T.1 i j) * F (T.1 ∘ Equiv.swap i j)
        else 0) = _
  simp only [pull, bigGen_apply]
  split_ifs with h
  · rfl
  · rcases T.2.rho_of_not_swap hij h with h1 | h1 <;> simp [h1, L.c_one, L.c_neg_one]

theorem wt_pull (k : Fin n) (F : Filling μ n → R) :
    wt μ D k (pull F) = pull (bigWt D k F) := rfl

/-! ## The three Hecke relations, for every shape -/

/-- **Hecke quadratic relation** `σ² = (q − q⁻¹) σ + 1`, for every shape `μ`. -/
theorem gen_sq_of_bounded (L : D.Bounded N) (hn : n ≤ N + 1) {i j : Fin n} (hij : (j : ℕ) = i + 1) (f : SYT μ n → R) :
    gen μ D i j (gen μ D i j f) = (D.q - D.qi) • gen μ D i j f + f := by
  rw [← pull_extend f]
  simp only [gen_pull D L hij]
  funext T
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, pull]
  exact bigGen_sq_at D L i j _ T.1 (T.2.rho_ne_zero hij) (T.2.natAbs_rho_le hn i j)

/-- **Braid relation** `σ_i σ_{i+1} σ_i = σ_{i+1} σ_i σ_{i+1}`, for every shape `μ`. -/
theorem gen_braid_of_bounded (L : D.Bounded N) (hn : n ≤ N + 1) {i j k : Fin n} (hij : (j : ℕ) = i + 1) (hjk : (k : ℕ) = j + 1)
    (f : SYT μ n → R) :
    gen μ D i j (gen μ D j k (gen μ D i j f)) = gen μ D j k (gen μ D i j (gen μ D j k f)) := by
  rw [← pull_extend f]
  simp only [gen_pull D L hij, gen_pull D L hjk]
  funext T
  simp only [pull]
  have h1 : i ≠ j := fun h => by rw [h] at hij; omega
  have h2 : j ≠ k := fun h => by rw [h] at hjk; omega
  have h3 : i ≠ k := fun h => by rw [h] at hij; omega
  have hs : rho T.1 i j + rho T.1 j k = rho T.1 i k := by unfold rho; ring
  exact bigGen_braid_at D L h1 h2 h3 _ T.1 (T.2.rho_ne_zero hij) (T.2.rho_ne_zero hjk)
    (T.2.rho_add_ne_zero hij hjk) (T.2.natAbs_rho_le hn i j) (T.2.natAbs_rho_le hn j k)
    (hs ▸ T.2.natAbs_rho_le hn i k)

/-- **Far commutation** `σ_i σ_k = σ_k σ_i` for `|i − k| ≥ 2`, for every shape `μ`. -/
theorem gen_comm_of_bounded (L : D.Bounded N) {i j k l : Fin n} (hij : (j : ℕ) = i + 1) (hkl : (l : ℕ) = k + 1)
    (hfar : (i : ℕ) + 2 ≤ k ∨ (k : ℕ) + 2 ≤ i)
    (f : SYT μ n → R) :
    gen μ D i j (gen μ D k l f) = gen μ D k l (gen μ D i j f) := by
  rw [← pull_extend f]
  simp only [gen_pull D L hij, gen_pull D L hkl]
  funext T
  simp only [pull]
  have hik : i ≠ k := fun h => by rw [h] at hfar; omega
  have hil : i ≠ l := fun h => by rw [h] at hfar; omega
  have hjk : j ≠ k := fun h => by rw [h] at hij; omega
  have hjl : j ≠ l := fun h => by rw [h] at hij; omega
  exact bigGen_comm_at D hik hil hjk hjl _ T.1

/-- **Jucys–Murphy step** `σ_{ij} W_i σ_{ij} = W_j`: conjugating the weight of the entry `i`
by the seminormal operator gives the weight of `j = i + 1`. -/
theorem gen_wt_gen_of_bounded (L : D.Bounded N) (hn : n ≤ N + 1) {i j : Fin n} (hij : (j : ℕ) = i + 1)
    (f : SYT μ n → R) :
    gen μ D i j (wt μ D i (gen μ D i j f)) = wt μ D j f := by
  rw [← pull_extend f]
  simp only [gen_pull D L hij, wt_pull]
  funext T
  simp only [pull]
  exact bigGen_wt_at D L _ T.1 (T.2.rho_ne_zero hij) (T.2.natAbs_rho_le hn i j)

section Total

variable (D : SeminormalData R)

/-- The quadratic relation for seminormal data, with no bound. -/
theorem gen_sq {i j : Fin n} (hij : (j : ℕ) = i + 1) (f : SYT μ n → R) :
    gen μ D i j (gen μ D i j f) = (D.q - D.qi) • gen μ D i j f + f :=
  gen_sq_of_bounded _ (D.bounded n) (Nat.le_succ n) hij f

/-- The braid relation for seminormal data. -/
theorem gen_braid {i j k : Fin n} (hij : (j : ℕ) = i + 1) (hjk : (k : ℕ) = j + 1)
    (f : SYT μ n → R) :
    gen μ D i j (gen μ D j k (gen μ D i j f)) = gen μ D j k (gen μ D i j (gen μ D j k f)) :=
  gen_braid_of_bounded _ (D.bounded n) (Nat.le_succ n) hij hjk f

/-- Far commutation for seminormal data. -/
theorem gen_comm {i j k l : Fin n} (hij : (j : ℕ) = i + 1) (hkl : (l : ℕ) = k + 1)
    (hfar : (i : ℕ) + 2 ≤ k ∨ (k : ℕ) + 2 ≤ i) (f : SYT μ n → R) :
    gen μ D i j (gen μ D k l f) = gen μ D k l (gen μ D i j f) :=
  gen_comm_of_bounded _ (D.bounded n) hij hkl hfar f

/-- The Jucys–Murphy step for seminormal data. -/
theorem gen_wt_gen {i j : Fin n} (hij : (j : ℕ) = i + 1) (f : SYT μ n → R) :
    gen μ D i j (wt μ D i (gen μ D i j f)) = wt μ D j f :=
  gen_wt_gen_of_bounded _ (D.bounded n) (Nat.le_succ n) hij f

end Total

variable (R) in
/-- The basis vector `v_T` of the free module on standard tableaux. -/
def vec (T : SYT μ n) : SYT μ n → R := fun T' => if T' = T then 1 else 0

/-- On basis vectors: `σ v_T = a(ρ_T) v_T + c(ρ_T) v_{s T}`, the second term present exactly
when the swapped tableau `s T` is standard. These are Hoefsmit's formulas. -/
theorem gen_vec {i j : Fin n} (hij : (j : ℕ) = i + 1) (T : SYT μ n) :
    gen μ D i j (vec R T) = D.a (rho T.1 i j) • vec R T +
      (if h : IsStd μ n (T.1 ∘ Equiv.swap i j) then
        D.c (rho T.1 i j) • vec R (⟨_, h⟩ : SYT μ n) else 0) := by
  have hne : i ≠ j := fun h => by rw [h] at hij; omega
  have hr : ∀ p : Filling μ n, rho (p ∘ Equiv.swap i j) i j = -rho p i j := by
    intro p; rw [rho_comp, Equiv.swap_apply_left, Equiv.swap_apply_right]; unfold rho; ring
  funext T'
  show D.a (rho T'.1 i j) * vec R T T' +
      (if h : IsStd μ n (T'.1 ∘ Equiv.swap i j) then
        D.c (-rho T'.1 i j) * vec R T ⟨_, h⟩ else 0) = _
  by_cases hv : T'.1 = T.1 ∘ Equiv.swap i j
  · have hsT : IsStd μ n (T.1 ∘ Equiv.swap i j) := hv ▸ T'.2
    have hsT' : IsStd μ n (T'.1 ∘ Equiv.swap i j) := by
      rw [hv, comp_swap_swap]; exact T.2
    have e1 : (⟨_, hsT'⟩ : SYT μ n) = T := Subtype.ext (by
      show T'.1 ∘ Equiv.swap i j = T.1
      rw [hv, comp_swap_swap])
    have e2 : T' = (⟨_, hsT⟩ : SYT μ n) := Subtype.ext hv
    have hTT : T' ≠ T := by
      intro he
      have h1 := congrArg (fun p : Filling μ n => p i) hv
      rw [he] at h1
      simp only [Function.comp_apply, Equiv.swap_apply_left] at h1
      exact hne (T.2.injective h1)
    rw [dif_pos hsT', dif_pos hsT, e1]
    simp only [vec, Pi.add_apply, Pi.smul_apply, smul_eq_mul, if_true, e2]
    have hTT' : (⟨_, hsT⟩ : SYT μ n) ≠ T := e2 ▸ hTT
    simp only [hTT', if_false, hr, neg_neg, mul_zero, zero_add]
  · have h1 : ∀ h : IsStd μ n (T'.1 ∘ Equiv.swap i j), vec R T ⟨_, h⟩ = 0 := by
      intro h
      simp only [vec]
      rw [if_neg]
      intro he
      apply hv
      have := congrArg Subtype.val he
      simp only at this
      rw [← this, comp_swap_swap]
    have h2 : ∀ h : IsStd μ n (T.1 ∘ Equiv.swap i j), vec R (⟨_, h⟩ : SYT μ n) T' = 0 := by
      intro h
      simp only [vec]
      rw [if_neg]
      intro he
      exact hv (congrArg Subtype.val he)
    simp only [Pi.add_apply]
    rcases eq_or_ne T' T with rfl | hTT
    · split_ifs <;> simp [h1, h2]
    · have h3 : vec R T T' = 0 := by simp [vec, hTT]
      split_ifs <;> simp only [Pi.smul_apply, smul_eq_mul, Pi.zero_apply, h1, h2, h3] <;> ring

/-! ## The hypotheses are met: Hoefsmit's scalars, ring-first

Over a commutative ring with `q` a unit, take `P x = q^{2x}` and suppose each `P x − 1`,
`x ≠ 0`, has an inverse `d x` (over a field: `q` not a root of unity). Then Hoefsmit's
`a_ρ = h P_ρ d_ρ` (that is, `h/(1 − q^{−2ρ})`), `c_ρ = q⁻¹ + a_ρ` and `e_x = P x` satisfy every
identity of `SeminormalData`. Each identity is cleared of the inverses by multiplying through
by the `P − 1` factors and then cancelled with `d`. -/

section Instance

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- `P x = q^{2x}`. -/
def qpow2 (x : ℤ) : R := ((q ^ (2 * x) : Rˣ) : R)

theorem qpow2_add (x y : ℤ) : qpow2 q (x + y) = qpow2 q x * qpow2 q y := by
  unfold qpow2; rw [mul_add, zpow_add, Units.val_mul]

theorem qpow2_neg_mul (x : ℤ) : qpow2 q (-x) * qpow2 q x = 1 := by
  rw [← qpow2_add, neg_add_cancel]; simp [qpow2]

theorem qpow2_one : qpow2 q 1 = (q : R) * q := by
  unfold qpow2; rw [mul_one, zpow_two, Units.val_mul]

variable (d : ℤ → R)

/-- Hoefsmit's diagonal entry `a_ρ = h q^{2ρ} (q^{2ρ} − 1)⁻¹ = h/(1 − q^{−2ρ})`. -/
def aR (x : ℤ) : R := ((q : R) - ((q⁻¹ : Rˣ) : R)) * qpow2 q x * d x

/-- The coupling `c_ρ = q⁻¹ + a_ρ` (Ram's off-diagonal entry), set to `0` at `ρ = 1`. -/
def cR (x : ℤ) : R := if x = 1 then 0 else ((q⁻¹ : Rˣ) : R) + aR q d x

variable {d}

theorem aR_mul {x : ℤ} (hd : (qpow2 q x - 1) * d x = 1) :
    aR q d x * (qpow2 q x - 1) = ((q : R) - ((q⁻¹ : Rˣ) : R)) * qpow2 q x := by
  unfold aR; linear_combination ((q : R) - ((q⁻¹ : Rˣ) : R)) * qpow2 q x * hd

theorem aR_add_neg {x : ℤ} (h1 : (qpow2 q x - 1) * d x = 1)
    (h2 : (qpow2 q (-x) - 1) * d (-x) = 1) :
    aR q d x + aR q d (-x) = (q : R) - ((q⁻¹ : Rˣ) : R) := by
  have eA := aR_mul q h1
  have eAp := aR_mul q h2
  have eP := qpow2_neg_mul q x
  set h := (q : R) - ((q⁻¹ : Rˣ) : R)
  set P := qpow2 q x
  set Pp := qpow2 q (-x)
  have hM : (P - 1) * (Pp - 1) * (aR q d x + aR q d (-x) - h) = 0 := by
    linear_combination (Pp - 1) * eA + (P - 1) * eAp + h * eP
  linear_combination (d x * d (-x)) * hM
    - (aR q d x + aR q d (-x) - h) * ((Pp - 1) * d (-x) * h1 + h2)

theorem aR_one (h1 : (qpow2 q 1 - 1) * d 1 = 1) : aR q d 1 = q := by
  have eA := aR_mul q h1
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  rw [qpow2_one] at eA h1
  have hM : ((q : R) * q - 1) * (aR q d 1 - q) = 0 := by
    linear_combination eA - (q : R) * hq
  linear_combination d 1 * hM - (aR q d 1 - q) * h1

theorem aR_neg_one (h1 : (qpow2 q 1 - 1) * d 1 = 1)
    (h2 : (qpow2 q (-1) - 1) * d (-1) = 1) : aR q d (-1) = -((q⁻¹ : Rˣ) : R) := by
  have := aR_add_neg q h1 h2
  rw [aR_one q h1] at this
  linear_combination this

theorem aR_yb {x y : ℤ} (h1 : (qpow2 q x - 1) * d x = 1) (h2 : (qpow2 q y - 1) * d y = 1)
    (h3 : (qpow2 q (x + y) - 1) * d (x + y) = 1) :
    aR q d x * aR q d y
      = aR q d (x + y) * (aR q d x + aR q d y - ((q : R) - ((q⁻¹ : Rˣ) : R))) := by
  have eA := aR_mul q h1
  have eB := aR_mul q h2
  have eW := aR_mul q h3
  rw [qpow2_add] at eW h3
  set h := (q : R) - ((q⁻¹ : Rˣ) : R)
  set P := qpow2 q x
  set Q := qpow2 q y
  set A := aR q d x
  set B := aR q d y
  set W := aR q d (x + y)
  have hM : (P - 1) * (Q - 1) * (P * Q - 1) * (A * B - W * (A + B - h)) = 0 := by
    linear_combination (B * (P * Q ^ 2 - P * Q - Q + 1) + W * (-P * Q ^ 2 + P * Q + Q - 1)) * eA
      + (P ^ 2 * Q * h - P * h + W * (-P ^ 2 * Q + P * Q + P - 1)) * eB
      + (-P * Q * h + h) * eW
  have hG : A * B - W * (A + B - h) = 0 := by
    linear_combination (d x * d y * d (x + y)) * hM
      - (A * B - W * (A + B - h)) * ((Q - 1) * d y * (P * Q - 1) * d (x + y) * h1
        + (P * Q - 1) * d (x + y) * h2 + h3)
  linear_combination hG

theorem aR_e {x y : ℤ} (hd : (qpow2 q (y - x) - 1) * d (y - x) = 1) :
    aR q d (y - x) * (qpow2 q y - qpow2 q x)
      = ((q : R) - ((q⁻¹ : Rˣ) : R)) * qpow2 q y := by
  have eA := aR_mul q hd
  have eS : qpow2 q x * qpow2 q (y - x) = qpow2 q y := by rw [← qpow2_add]; congr 1; ring
  linear_combination qpow2 q x * eA
    + (((q : R) - ((q⁻¹ : Rˣ) : R)) - aR q d (y - x)) * eS

variable (d) in
/-- Hoefsmit's scalars `a_ρ = h/(1 − q^{−2ρ})`, `c_ρ = q⁻¹ + a_ρ`, `e_x = q^{2x}`. -/
def hoefsmitScalars : SeminormalScalars R where
  q := q
  qi := ((q⁻¹ : Rˣ) : R)
  a := aR q d
  c := cR q d
  e := qpow2 q

/-- **Hoefsmit's scalars satisfy the identities up to `N`** as soon as `q^{2x} − 1` is invertible for
`0 < |x| ≤ N`: `q` may be a root of unity of large order. -/
theorem hoefsmitScalars_bounded {N : ℕ} (hN : 1 ≤ N)
    (hd : ∀ x : ℤ, x ≠ 0 → x.natAbs ≤ N → (qpow2 q x - 1) * d x = 1) :
    (hoefsmitScalars q d).Bounded N where
  q_mul_qi := by
    show (q : R) * ((q⁻¹ : Rˣ) : R) = 1
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  a_add_neg x hx hb := aR_add_neg q (hd x hx hb) (hd (-x) (by omega) (by omega))
  c_one := by simp [hoefsmitScalars, cR]
  c_neg_one := by
    show cR q d (-1) = 0
    unfold cR
    rw [if_neg (by norm_num), aR_neg_one q (hd 1 one_ne_zero (by omega)) (hd (-1) (by omega) (by omega))]
    ring
  c_mul x hx hb := by
    show cR q d x * cR q d (-x) = aR q d x * aR q d (-x) + 1
    have hsum := aR_add_neg q (hd x hx hb) (hd (-x) (by omega) (by omega))
    have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := by rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
    have o1 := aR_one q (hd 1 one_ne_zero (by omega))
    have o2 := aR_neg_one q (hd 1 one_ne_zero (by omega)) (hd (-1) (by omega) (by omega))
    by_cases h1 : x = 1
    · subst h1
      simp only [cR, if_true, zero_mul, o1, o2]
      linear_combination hq
    by_cases h2 : x = -1
    · subst h2
      simp only [cR, neg_neg, if_true, mul_zero, o1, o2]
      linear_combination hq
    have h2' : -x ≠ 1 := by omega
    simp only [cR, if_neg h1, if_neg h2']
    linear_combination ((q⁻¹ : Rˣ) : R) * hsum + hq
  yb x y hx hy hxy bx by' bxy := aR_yb q (hd x hx bx) (hd y hy by') (hd (x + y) hxy bxy)
  e_zero := by simp [hoefsmitScalars, qpow2]
  a_e x y hxy hb := aR_e q (hd (y - x) (by omega) hb)

/-- **The hypotheses are met**: with `q` a unit and every `q^{2x} − 1` (`x ≠ 0`) invertible,
Hoefsmit's scalars `a_ρ = h/(1 − q^{−2ρ})`, `c_ρ = q⁻¹ + a_ρ` and `e_x = q^{2x}` form
seminormal data. -/
def hoefsmitData (hd : ∀ x : ℤ, x ≠ 0 → (qpow2 q x - 1) * d x = 1) : SeminormalData R where
  q := q
  qi := ((q⁻¹ : Rˣ) : R)
  a := aR q d
  c := cR q d
  e := qpow2 q
  q_mul_qi := (hoefsmitScalars_bounded q le_rfl fun x hx _ => hd x hx).q_mul_qi
  a_one := aR_one q (hd 1 one_ne_zero)
  a_add_neg x hx := aR_add_neg q (hd x hx) (hd (-x) (by omega))
  c_one := (hoefsmitScalars_bounded q le_rfl fun x hx _ => hd x hx).c_one
  c_neg_one := (hoefsmitScalars_bounded q le_rfl fun x hx _ => hd x hx).c_neg_one
  c_mul x hx := (hoefsmitScalars_bounded q (Nat.le_add_left 1 x.natAbs)
    fun x hx _ => hd x hx).c_mul x hx (Nat.le_succ _)
  yb x y hx hy hxy := aR_yb q (hd x hx) (hd y hy) (hd (x + y) hxy)
  e_zero := by simp [qpow2]
  e_add x y := qpow2_add q x y
  a_e x y hxy := aR_e q (hd (y - x) (by omega))

end Instance

/-- **Non-vacuity over `ℚ`**: `q = 2` is a unit and every `4^x − 1`, `x ≠ 0`, is invertible,
so the seminormal data exist and the relations above hold for the rational seminormal form. -/
def ratData : SeminormalData ℚ :=
  hoefsmitData (Units.mk0 (2 : ℚ) (by norm_num)) (d := fun x => (qpow2 (Units.mk0 (2 : ℚ) (by norm_num)) x - 1)⁻¹)
    (fun x hx => by
      apply mul_inv_cancel₀
      intro h
      have h1 : ((2 : ℚ) ^ (2 * x)) = 1 := by
        have := sub_eq_zero.mp h
        simpa [qpow2] using this
      have hinj := zpow_right_injective₀ (by norm_num : (0 : ℚ) < 2) (by norm_num : (2 : ℚ) ≠ 1)
      have : 2 * x = 0 := hinj (h1.trans (zpow_zero (2 : ℚ)).symm)
      omega)

end QOU.BraidKnot.SeminormalGeneral
