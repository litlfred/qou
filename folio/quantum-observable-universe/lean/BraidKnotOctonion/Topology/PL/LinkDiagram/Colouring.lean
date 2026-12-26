/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Determinant
import MathlibExt.LinkDiagram.AlternatingRows
import BraidKnotOctonion.Topology.PL.LinkDiagram.Lift
import MathlibExt.LinkDiagram.CycleRank

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The determinant of the colouring equations of a diagram

Let `q * qi = 1` in a commutative ring `R`. A colouring of a state of a shadow gives each edge an element of an `R`-module. The colour is
kept along a component, but when a strand with colour `u` passes under a strand with colour `o`, it goes on with the colour
`t u + (1 - t) o`, where `t` is `qi²` or `q²`, by the direction of the crossing. The edge at the vertex `v₀` has colour `0`. These
equations are the rows `Shadow.row`, one for each vertex, and `Shadow.colourDet` is their determinant.

* `Shadow.colourDet_skein`: the skein relation `q det(+) - qi det(-) = (q - qi) det(smoothed)`.
* `Shadow.colourDet_one`: the determinant is `1` for a state with one component, if the walk from `v₀` passes each
  crossing first on the upper strand.
* `Shadow.colourDet_zero`: it is `0` if a component that does not contain `v₀` lies above all others and is descending.

-- Ref: [alexander1928] J. W. Alexander, Topological invariants of knots and links, Trans. Amer. Math. Soc. 30 (1928) 275–306.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Equiv MathlibExt.LinkDiagram

namespace Shadow

variable {R : Type*} [CommRing R] (q qi : R)
variable {V X : Type*} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] (D : Shadow V X)

/-- The colour of the edge `v`, as a linear form in all colours. -/
def ed (R : Type*) [CommRing R] {V : Type*} [DecidableEq V] (v : V) : V → R := Pi.single v 1

/-- The weight of the other strand in the colour after the crossing, on the first strand. -/
def wa (A : Finset X) (ε : X → Bool) (x : X) : R := if x ∈ A then if ε x then 0 else 1 - q ^ 2 else 1

/-- The weight of the other strand in the colour after the crossing, on the second strand. -/
def wc (A : Finset X) (ε : X → Bool) (x : X) : R := if x ∈ A then if ε x then 1 - qi ^ 2 else 0 else 1

/-- The colour at the end of the edge `v`. -/
def out (A : Finset X) (ε : X → Bool) (v : V) : V → R :=
  ed R v + ∑ x, ((if v = D.a x then wa q A ε x else 0) • (ed R (D.c x) - ed R (D.a x)) +
    (if v = D.c x then wc qi A ε x else 0) • (ed R (D.a x) - ed R (D.c x)))

/-- **The colouring equations**: the colour of the edge `u` less the colour at the end of the edge before it. -/
def row (v₀ : V) (A : Finset X) (ε : X → Bool) (u : V) : V → R :=
  if u = v₀ then ed R v₀ else ed R u - D.out q qi A ε (D.σ.symm u)

/-- **The determinant of the colouring equations.** -/
noncomputable def colourDet (v₀ : V) (A : Finset X) (ε : X → Bool) : R := (Pi.basisFun R V).det (D.row q qi v₀ A ε)

variable {q qi} {D} {A : Finset X} {ε : X → Bool} {v₀ : V}

lemma out_a (x : X) : D.out q qi A ε (D.a x) = ed R (D.a x) + wa q A ε x • (ed R (D.c x) - ed R (D.a x)) := by
  unfold out
  rw [Finset.sum_eq_single x]
  · rw [if_pos rfl, if_neg (D.ac_ne x), zero_smul, add_zero]
  · intro y _ hy
    rw [if_neg fun e => hy (D.a_injective e).symm, if_neg (D.ac_ne' x y), zero_smul, zero_smul, add_zero]
  · intro h; exact absurd (Finset.mem_univ x) h

lemma out_c (x : X) : D.out q qi A ε (D.c x) = ed R (D.c x) + wc qi A ε x • (ed R (D.a x) - ed R (D.c x)) := by
  unfold out
  rw [Finset.sum_eq_single x]
  · rw [if_neg (D.ac_ne x).symm, if_pos rfl, zero_smul, zero_add]
  · intro y _ hy
    rw [if_neg (D.ac_ne' y x).symm, if_neg fun e => hy (D.c_injective e).symm, zero_smul, zero_smul, add_zero]
  · intro h; exact absurd (Finset.mem_univ x) h

lemma out_other {v : V} (h : ∀ x, v ≠ D.a x ∧ v ≠ D.c x) : D.out q qi A ε v = ed R v := by
  unfold out
  rw [Finset.sum_eq_zero, add_zero]
  intro x _; rw [if_neg (h x).1, if_neg (h x).2, zero_smul, zero_smul, add_zero]

/-- Other strands do not see a change at `x`. -/
lemma out_congr {A' : Finset X} {ε' : X → Bool} {x : X} (hA : ∀ y ≠ x, (y ∈ A ↔ y ∈ A') ∧ (y ∈ A → ε y = ε' y)) {v : V}
    (h1 : v ≠ D.a x) (h2 : v ≠ D.c x) : D.out q qi A ε v = D.out q qi A' ε' v := by
  unfold out
  congr 1
  refine Finset.sum_congr rfl fun y _ => ?_
  by_cases hy : y = x
  · subst hy; rw [if_neg h1, if_neg h2, if_neg h1, if_neg h2]
  · obtain ⟨e1, e2⟩ := hA y hy
    have w1 : wa q A ε y = wa q A' ε' y := by
      unfold wa
      by_cases h : y ∈ A
      · rw [if_pos h, if_pos (e1.1 h), e2 h]
      · rw [if_neg h, if_neg fun h' => h (e1.2 h')]
    have w2 : wc qi A ε y = wc qi A' ε' y := by
      unfold wc
      by_cases h : y ∈ A
      · rw [if_pos h, if_pos (e1.1 h), e2 h]
      · rw [if_neg h, if_neg fun h' => h (e1.2 h')]
    rw [w1, w2]

/-- The rows of a state with the two rows at one crossing written out. -/
lemma row_eq_update {A' : Finset X} {ε' : X → Bool} {x : X} (hA : ∀ y ≠ x, (y ∈ A' ↔ y ∈ A) ∧ (y ∈ A' → ε' y = ε y))
    (hb : D.σ (D.a x) ≠ v₀) (hd : D.σ (D.c x) ≠ v₀) :
    D.row q qi v₀ A' ε' = Function.update (Function.update (D.row q qi v₀ A ε) (D.σ (D.a x))
      ((ed R (D.σ (D.a x)) - ed R (D.a x)) + wa q A' ε' x • (ed R (D.a x) - ed R (D.c x)))) (D.σ (D.c x))
      ((ed R (D.σ (D.c x)) - ed R (D.c x)) - wc qi A' ε' x • (ed R (D.a x) - ed R (D.c x))) := by
  have hbd : D.σ (D.a x) ≠ D.σ (D.c x) := fun e => D.ac_ne x (D.σ.injective e)
  funext u
  by_cases h2 : u = D.σ (D.c x)
  · subst h2
    rw [Function.update_self, row, if_neg hd, symm_apply_apply, out_c]
    abel
  rw [Function.update_of_ne h2]
  by_cases h1 : u = D.σ (D.a x)
  · subst h1
    rw [Function.update_self, row, if_neg hb, symm_apply_apply, out_a]
    module
  rw [Function.update_of_ne h1]
  unfold row
  by_cases h0 : u = v₀
  · rw [if_pos h0, if_pos h0]
  · rw [if_neg h0, if_neg h0, out_congr hA]
    · intro e; exact h1 (by rw [← e, apply_symm_apply])
    · intro e; exact h2 (by rw [← e, apply_symm_apply])

/-- **The skein relation of the determinant.** -/
theorem colourDet_skein (hqi : q * qi = 1) {x : X} (hx : x ∈ A) (hb : D.σ (D.a x) ≠ v₀) (hd : D.σ (D.c x) ≠ v₀) :
    q * D.colourDet q qi v₀ A (Function.update ε x true) - qi * D.colourDet q qi v₀ A (Function.update ε x false) =
      (q - qi) * D.colourDet q qi v₀ (A.erase x) ε := by
  have hbd : D.σ (D.a x) ≠ D.σ (D.c x) := fun e => D.ac_ne x (D.σ.injective e)
  unfold colourDet
  rw [row_eq_update (A := A) (ε := ε) (A' := A) (ε' := Function.update ε x true) (x := x)
      (fun y hy => ⟨Iff.rfl, fun _ => Function.update_of_ne hy _ _⟩) hb hd,
    row_eq_update (A := A) (ε := ε) (A' := A) (ε' := Function.update ε x false) (x := x)
      (fun y hy => ⟨Iff.rfl, fun _ => Function.update_of_ne hy _ _⟩) hb hd,
    row_eq_update (A := A) (ε := ε) (A' := A.erase x) (ε' := ε) (x := x)
      (fun y hy => ⟨by rw [Finset.mem_erase, and_iff_right hy], fun _ => rfl⟩) hb hd,
    map_two_rows _ _ hbd, map_two_rows _ _ hbd, map_two_rows _ _ hbd]
  unfold wa wc
  simp only [if_pos hx, if_neg (Finset.notMem_erase x A), Function.update_self, if_true, Bool.false_eq_true, if_false,
    smul_eq_mul]
  generalize (Pi.basisFun R V).det _ = d0
  generalize (Pi.basisFun R V).det _ = d1
  generalize (Pi.basisFun R V).det _ = d2
  linear_combination (qi * d2 + q * d1) * hqi

/-- The row at the successor of `v`. -/
lemma row_next {v : V} (h : D.next A v ≠ v₀) : ∃ (w : V) (r : R),
    D.row q qi v₀ A ε (D.next A v) = ed R (D.next A v) - ed R v - r • (ed R w - ed R v) ∧
      (r = 0 ∨ ∃ x ∈ A, (v = D.a x ∧ w = D.c x ∧ ε x = false) ∨ (v = D.c x ∧ w = D.a x ∧ ε x = true)) := by
  by_cases hv : ∃ x, v = D.a x ∨ v = D.c x
  · obtain ⟨x, rfl | rfl⟩ := hv
    · by_cases hx : x ∈ A
      · refine ⟨D.c x, wa q A ε x, ?_, ?_⟩
        · unfold row; rw [if_neg h, next_a hx, symm_apply_apply, out_a]; abel
        · by_cases he : ε x = true
          · left; unfold wa; rw [if_pos hx, if_pos he]
          · exact Or.inr ⟨x, hx, Or.inl ⟨rfl, rfl, by simpa using he⟩⟩
      · refine ⟨D.a x, 0, ?_, Or.inl rfl⟩
        unfold row; rw [if_neg h, next_a' hx, symm_apply_apply, out_c, wc, if_neg hx]; module
    · by_cases hx : x ∈ A
      · refine ⟨D.a x, wc qi A ε x, ?_, ?_⟩
        · unfold row; rw [if_neg h, next_c hx, symm_apply_apply, out_c]; abel
        · by_cases he : ε x = true
          · exact Or.inr ⟨x, hx, Or.inr ⟨rfl, rfl, he⟩⟩
          · left; unfold wc; rw [if_pos hx, if_neg he]
      · refine ⟨D.c x, 0, ?_, Or.inl rfl⟩
        unfold row; rw [if_neg h, next_c' hx, symm_apply_apply, out_a, wa, if_neg hx]; module
  · push_neg at hv
    refine ⟨v, 0, ?_, Or.inl rfl⟩
    unfold row; rw [if_neg h, next_other hv, symm_apply_apply, out_other hv]; module

/-- With descending signs, only earlier edges occur in a row. -/
lemma row_next_desc {ρ : V → ℕ} (hinj : ∀ v w, ρ v = ρ w → v = w)
    (hε : ∀ x ∈ A, ε x = decide (ρ (D.a x) < ρ (D.c x))) {v : V} (h : D.next A v ≠ v₀) : ∃ (w : V) (r : R),
    D.row q qi v₀ A ε (D.next A v) = ed R (D.next A v) - ed R v - r • (ed R w - ed R v) ∧ (r = 0 ∨ ρ w < ρ v) := by
  obtain ⟨w, r, e, hr⟩ := row_next (q := q) (qi := qi) (ε := ε) h
  refine ⟨w, r, e, hr.imp_right ?_⟩
  rintro ⟨x, hx, ⟨rfl, rfl, h⟩ | ⟨rfl, rfl, h⟩⟩
  · rw [hε x hx, decide_eq_false_iff_not, not_lt] at h
    exact h.lt_of_ne fun e => D.ac_ne x (hinj _ _ e).symm
  · rwa [hε x hx, decide_eq_true_eq] at h

/-- **One descending component.** -/
theorem colourDet_one {k : Fin 1 → ℕ} {p : Fin 1 → ℕ → V} (hp : Listing (D.next A) 1 k p) (h₀ : p 0 0 = v₀) {ρ : V → ℕ}
    (hinj : ∀ v w, ρ v = ρ w → v = w) (hstep : ∀ i, ∀ j < k i, ρ (p i (j + 1)) = ρ (p i j) + 1)
    (hε : ∀ x ∈ A, ε x = decide (ρ (D.a x) < ρ (D.c x))) : D.colourDet q qi v₀ A ε = 1 := by
  unfold colourDet
  rw [map_piecewise _ (D.row q qi v₀ A ε) (ed R) ρ Finset.univ fun u _ => ?_, Finset.piecewise_univ]
  · have : ed R (V := V) = Pi.basisFun R V := by funext v; rw [Pi.basisFun_apply]; rfl
    rw [this, Module.Basis.det_self]
  by_cases hu : u = v₀
  · unfold row; rw [if_pos hu, hu, sub_self]; exact Submodule.zero_mem _
  obtain ⟨i, j, hj, rfl⟩ := hp.surj u
  obtain rfl : i = 0 := Subsingleton.elim _ _
  obtain ⟨j, rfl⟩ : ∃ m, j = m + 1 := Nat.exists_eq_succ_of_ne_zero fun e => hu (by rw [e, h₀])
  have hs := hp.step 0 j (by omega)
  have hr := hstep 0 j (by omega)
  obtain ⟨w, r, e, hw⟩ := row_next_desc (q := q) (qi := qi) (ε := ε) hinj hε (v := p 0 j) (hs ▸ hu)
  rw [hs] at e
  rw [e]
  have h1 : ed R (p 0 j) ∈ Submodule.span R (ed R '' {w | w ∈ Finset.univ ∧ ρ w < ρ (p 0 (j + 1))}) :=
    Submodule.subset_span ⟨_, ⟨Finset.mem_univ _, by omega⟩, rfl⟩
  have h2 : r • ed R w ∈ Submodule.span R (ed R '' {w | w ∈ Finset.univ ∧ ρ w < ρ (p 0 (j + 1))}) := by
    rcases hw with rfl | hw
    · rw [zero_smul]; exact Submodule.zero_mem _
    · exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, ⟨Finset.mem_univ _, by omega⟩, rfl⟩)
  have : ed R (p 0 (j + 1)) - ed R (p 0 j) - r • (ed R w - ed R (p 0 j)) - ed R (p 0 (j + 1)) =
      (r - 1) • ed R (p 0 j) - r • ed R w := by module
  rw [this]
  exact Submodule.sub_mem _ (Submodule.smul_mem _ _ h1) h2

/-- **A descending component above all others.** -/
theorem colourDet_zero {n : ℕ} [NeZero n] {k : Fin n → ℕ} {p : Fin n → ℕ → V} (hp : Listing (D.next A) n k p)
    (h₀ : ∀ j ≤ k 0, p 0 j ≠ v₀) {ρ : V → ℕ}
    (hinj : ∀ v w, ρ v = ρ w → v = w) (hstep : ∀ i, ∀ j < k i, ρ (p i (j + 1)) = ρ (p i j) + 1)
    (hstack : ∀ i i' j j', i < i' → j ≤ k i → j' ≤ k i' → ρ (p i j) < ρ (p i' j'))
    (hε : ∀ x ∈ A, ε x = decide (ρ (D.a x) < ρ (D.c x))) : D.colourDet q qi v₀ A ε = 0 := by
  set w₀ := p 0 0 with hw₀
  set S : Finset V := (Finset.range (k 0 + 1)).image (p 0) with hS
  have memS : ∀ {j}, j ≤ k 0 → p 0 j ∈ S := fun {j} hj =>
    Finset.mem_image_of_mem _ (Finset.mem_range.2 (Nat.lt_succ_of_le hj))
  set g : V → V → R := fun u => ed R u - ed R w₀ with hg
  obtain ⟨N, hN⟩ : ∃ N, ∀ v, ρ v < N := ⟨(Finset.univ.sup ρ) + 1, fun v => Nat.lt_succ_of_le (Finset.le_sup (Finset.mem_univ v))⟩
  set ρ' : V → ℕ := fun u => if u = w₀ then N else ρ u with hρ'
  have gw : g w₀ = 0 := sub_self _
  unfold colourDet
  rw [map_piecewise _ (D.row q qi v₀ A ε) g ρ' S fun u hu => ?_]
  · exact AlternatingMap.map_coord_zero _ w₀ (by rw [Finset.piecewise_eq_of_mem _ _ _ (memS (Nat.zero_le _)), gw])
  obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hu
  have hj : j ≤ k 0 := Nat.le_of_lt_succ (Finset.mem_range.1 hj)
  -- the vertex before
  obtain ⟨i, hi, hs, hl⟩ : ∃ i ≤ k 0, D.next A (p 0 i) = p 0 j ∧ ∀ z, z ≠ w₀ → ρ z ≤ ρ (p 0 i) → ρ' z < ρ' (p 0 j) := by
    rcases Nat.eq_zero_or_pos j with rfl | hj0
    · refine ⟨k 0, le_rfl, hp.close 0, fun z hz _ => ?_⟩
      simp only [hρ', if_neg hz, ← hw₀, if_true]; exact hN z
    · obtain ⟨m, rfl⟩ : ∃ m, j = m + 1 := ⟨j - 1, by omega⟩
      refine ⟨m, by omega, hp.step 0 m (by omega), fun z hz hl => ?_⟩
      have hne : p 0 (m + 1) ≠ w₀ := fun e => by have := (hp.inj _ _ _ _ hj (Nat.zero_le _) e).2; omega
      simp only [hρ', if_neg hz, if_neg hne]
      have := hstep 0 m (by omega)
      omega
  have key : ∀ z ∈ S, ρ z ≤ ρ (p 0 i) → g z ∈ Submodule.span R (g '' {w | w ∈ S ∧ ρ' w < ρ' (p 0 j)}) := by
    intro z hz hl'
    by_cases h : z = w₀
    · rw [h, gw]; exact Submodule.zero_mem _
    · exact Submodule.subset_span ⟨z, ⟨hz, hl z h hl'⟩, rfl⟩
  obtain ⟨w, r, e, hw⟩ := row_next_desc (q := q) (qi := qi) (ε := ε) hinj hε (v := p 0 i) (hs ▸ h₀ j hj)
  rw [hs] at e
  have h2 : r • g w ∈ Submodule.span R (g '' {w | w ∈ S ∧ ρ' w < ρ' (p 0 j)}) := by
    rcases hw with rfl | hw
    · rw [zero_smul]; exact Submodule.zero_mem _
    refine Submodule.smul_mem _ _ (key w ?_ hw.le)
    obtain ⟨i', j', hj', rfl⟩ := hp.surj w
    rcases eq_or_ne i' 0 with rfl | hi'
    · exact memS hj'
    · exact absurd (hstack 0 i' i j' (Fin.pos_iff_ne_zero.2 hi') hi hj') hw.not_gt
  have : D.row q qi v₀ A ε (p 0 j) - g (p 0 j) = (r - 1) • g (p 0 i) - r • g w := by
    rw [e]; simp only [hg]; module
  rw [this]
  exact Submodule.sub_mem _ (Submodule.smul_mem _ _ (key _ (memS hi) le_rfl)) h2

end Shadow

end QOU.MathlibExt.PL
