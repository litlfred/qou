import BraidKnotOctonion.PLVertexSlide

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Shapes of polygonal links: slot combinatorics

A link shape has `k` components, component `i` with `n i + 1 ≥ 3` vertices. A slot
`⟨i, j⟩` names a vertex and the edge starting at it. `nx` and `pv` step to the next and
previous slot of the same component (`finRotate`). This file proves the finite
combinatorics: `nx` and `pv` are inverse, and no slot is fixed by `nx`, `pv`, `nx²` or `pv²`
(three or more vertices). It also proves the index arithmetic of the cyclic shift `sh`
used to move one vertex to the end of its polygon.

These are finite statements about `Fin` and `ℕ`, and the points of the link play no part.
They were extracted from `QOU.Transcendental.BraidKnotOctonion.PLGenericSlide` by the
per-theorem transcendental strangler (owner 2026-12-04, bean `qou-tnz4`; "PL moves as
finite data"). Names and namespace (`QOU.MathlibExt.PL.Shape`) are unchanged. The
lemmas that were `private` there are public here, so the source file can still use them.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

/-! ## Shapes and slots -/

/-- **The shape of a link**: `k` components, component `i` with `n i + 1 ≥ 3` vertices. -/
structure Shape where
  /-- Number of components. -/
  k : ℕ
  /-- One less than the number of vertices of each component. -/
  n : Fin k → ℕ
  /-- Each component has at least three vertices. -/
  two_le : ∀ i, 2 ≤ n i

namespace Shape

variable (σ : Shape)

/-- A vertex slot: component `i`, vertex `j`. Slot `e` also names the edge starting at `e`. -/
abbrev Slot := Σ i : Fin σ.k, Fin (σ.n i + 1)

variable {σ}

/-- The next slot of the same component. -/
def nx (e : σ.Slot) : σ.Slot := ⟨e.1, finRotate _ e.2⟩

/-- The previous slot of the same component. -/
def pv (e : σ.Slot) : σ.Slot := ⟨e.1, (finRotate _).symm e.2⟩

@[simp] lemma nx_fst (e : σ.Slot) : (nx e).1 = e.1 := rfl

@[simp] lemma pv_fst (e : σ.Slot) : (pv e).1 = e.1 := rfl

@[simp] lemma nx_pv (e : σ.Slot) : nx (pv e) = e := by
  obtain ⟨a, b⟩ := e; exact congrArg (Sigma.mk a) ((finRotate _).apply_symm_apply b)

@[simp] lemma pv_nx (e : σ.Slot) : pv (nx e) = e := by
  obtain ⟨a, b⟩ := e; exact congrArg (Sigma.mk a) ((finRotate _).symm_apply_apply b)

lemma nx_injective : Function.Injective (nx (σ := σ)) := fun e f h => by
  rw [← pv_nx e, h, pv_nx]

lemma nx_eq_iff {e f : σ.Slot} : nx e = f ↔ e = pv f :=
  ⟨fun h => by rw [← h, pv_nx], fun h => by rw [h, nx_pv]⟩

lemma coe_finRotate' {m : ℕ} (i : Fin (m + 1)) :
    ((finRotate _ i : Fin (m + 1)) : ℕ) = if (i : ℕ) = m then (0 : ℕ) else (i : ℕ) + 1 := by
  by_cases hi : (i : ℕ) = m
  · have : i = Fin.last m := Fin.ext hi
    subst this
    rw [finRotate_last, if_pos hi]
    rfl
  · rw [if_neg hi]
    exact coe_finRotate_of_ne_last (fun e => hi (by simp [e]))

/-- `finRotate` has no fixed point on `Fin (m + 1)`, `m ≥ 1`. -/
lemma finRotate_ne_self {m : ℕ} (hm : 1 ≤ m) (j : Fin (m + 1)) : finRotate _ j ≠ j := by
  intro h
  have := congrArg Fin.val h
  rw [coe_finRotate'] at this
  have hj := j.isLt
  split_ifs at this <;> omega

/-- Two rotations never return to the start when there are at least three vertices. -/
lemma finRotate_finRotate_ne_self {m : ℕ} (hm : 2 ≤ m) (j : Fin (m + 1)) :
    finRotate _ (finRotate _ j) ≠ j := by
  intro h
  have := congrArg Fin.val h
  rw [coe_finRotate', coe_finRotate'] at this
  have hj := j.isLt
  split_ifs at this <;> omega

lemma nx_ne (e : σ.Slot) : nx e ≠ e := by
  intro h
  have h2 : (nx e).2 = e.2 := by
    obtain ⟨i, j⟩ := e
    simp only [nx, Sigma.mk.inj_iff, heq_eq_eq, true_and] at h
    exact h
  exact finRotate_ne_self (by have := σ.two_le e.1; omega) _ h2

lemma pv_ne (e : σ.Slot) : pv e ≠ e := fun h => nx_ne (pv e) (by rw [nx_pv, h])

lemma nx_nx_ne (e : σ.Slot) : nx (nx e) ≠ e := by
  intro h
  obtain ⟨i, j⟩ := e
  simp only [nx, Sigma.mk.inj_iff, heq_eq_eq, true_and] at h
  exact finRotate_finRotate_ne_self (σ.two_le i) j h

lemma nx_ne_pv (e : σ.Slot) : nx e ≠ pv e := fun h => nx_nx_ne (pv e) (by rw [nx_pv, h])

lemma pv_pv_ne (e : σ.Slot) : pv (pv e) ≠ e := by
  intro h
  have := congrArg (fun x => nx (nx x)) h
  simp only [nx_pv] at this
  exact nx_nx_ne e this.symm


lemma mod_of_lt_two_mul {a m : ℕ} (h : a < 2 * m) :
    a % m = if a < m then a else a - m := by
  split_ifs with h1
  · exact Nat.mod_eq_of_lt h1
  · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]

lemma sh_val {n r : ℕ} (i : Fin (n + 1)) : (sh n r i).val = (i.val + r) % (n + 1) := rfl

lemma sh_last {n : ℕ} (j : Fin (n + 1)) : sh n (j.val + 1) (Fin.last n) = j := by
  apply Fin.ext
  rw [sh_val, Fin.val_last, mod_of_lt_two_mul (by omega)]
  split_ifs <;> omega

lemma sh_zero {n : ℕ} (j : Fin (n + 1)) : sh n (j.val + 1) 0 = finRotate _ j := by
  apply Fin.ext
  rw [sh_val, coe_finRotate', Fin.val_zero, mod_of_lt_two_mul (by omega)]
  split_ifs <;> omega

lemma sh_penult {n : ℕ} (h2 : 2 ≤ n) (j : Fin (n + 1)) :
    sh n (j.val + 1) ⟨n - 1, by omega⟩ = (finRotate _).symm j := by
  rw [Equiv.eq_symm_apply]
  apply Fin.ext
  rw [coe_finRotate', sh_val, mod_of_lt_two_mul (by omega)]
  split_ifs <;> simp_all <;> omega

lemma sh_ne_sh_last {n : ℕ} (j : Fin (n + 1)) {i : Fin (n + 1)} (hi : i ≠ Fin.last n) :
    sh n (j.val + 1) i ≠ j := by
  intro h
  apply hi
  apply Fin.ext
  have hv := congrArg Fin.val h
  rw [sh_val, mod_of_lt_two_mul (by omega)] at hv
  have hi' : i.val ≠ n := fun e => hi (Fin.ext e)
  have := i.isLt
  have := j.isLt
  rw [Fin.val_last]
  split_ifs at hv <;> omega

end Shape

end QOU.MathlibExt.PL
