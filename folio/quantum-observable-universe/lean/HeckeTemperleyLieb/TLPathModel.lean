import HeckeTemperleyLieb.TLPositiveTrace
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# The path model of the Temperley–Lieb tower over a commutative ring

Let `K` be a commutative ring. Fix a finite vertex set `V`, a symmetric adjacency relation `A`, a
vector `ν` of units with inverses `ν'` and `Σ_{x ∼ a} ν_x² = δ ν_a²` for every vertex `a` (so `ν²`
is an eigenvector of `A` with eigenvalue `δ`), and a base vertex `v₀`. Level `n` acts on functions
on `Path A n`, the height sequences `h_0, …, h_{n+1}` with consecutive heights adjacent.

* `Eop ν ν' i`: the generator `e_i`; nonzero only when `h_i = h_{i+2} = a`, it sends `h_{i+1} = b`
  to each neighbour `x` of `a` with amplitude `ν_b ν_x ν'_a²`.
* `Eop_sq`, `Eop_braid_up`, `Eop_braid_down`, `Eop_comm`: the Temperley–Lieb relations at `δ`;
  `repL`: the algebra map `TL_{n+1}(δ) → Loc`, into the operators that only see paths with the same
  endpoint (`IsLoc`).
* `extE`, `extHom`, `repL_incl`: the inclusion `TL_{n+1} → TL_{n+2}` is `f ↦ f ⊗ id`.
* `trw`: the weighted trace `Σ_p w(p) f(|p⟩)(p)`, `w(p) = [h_0 = v₀] ν(h_{n+1})²`; `trw_ext`
  (`= δ · trw`), `trw_markov` (partial trace of `e_last` is `id`), `trw_comm`, `trw_zero_one`.
* **`pathTower`**: `τ_n = ε^{n+1} ν'(v₀)² trw ∘ ρ` is a `MarkovTower δ ε` when `δ ε = 1`.
* **`positive_pathTower`**: over an ordered ring with `ε ≥ 0` it is positive, because the reversal
  of words is the adjoint for the pairing `Σ_p u(p) v(p)` (`repE_rev`).

This is the path model of Goodman–de la Harpe–Jones (*Coxeter graphs and towers of algebras*, 1989).

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.MathlibExt.TemperleyLiebPath

open Finset QOU.MathlibExt.TemperleyLieb
open QOU.MathlibExt.TemperleyLiebMarkov

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V] [DecidableEq V] (A : V → V → Prop) [DecidableRel A]

/-! ## 1. Paths and the local move -/

/-- A height sequence `h_0, …, h_{n+1}` is a path when consecutive heights are adjacent. -/
def Valid {n : ℕ} (h : Fin (n + 2) → V) : Prop :=
  ∀ s t : Fin (n + 2), s.val + 1 = t.val → A (h s) (h t)

instance {n : ℕ} : DecidablePred (Valid A (n := n)) := fun h => by
  unfold Valid; infer_instance

/-- Paths of length `n + 1` on the graph `A`: the basis of the level-`n` representation. -/
abbrev Path (n : ℕ) := {h : Fin (n + 2) → V // Valid A h}

variable {A}
variable {n : ℕ}

/-- The heights read and moved by `e_i`: `h_i`, `h_{i+1}`, `h_{i+2}`. -/
def pa (i : Fin n) : Fin (n + 2) := ⟨i.val, by omega⟩
def pb (i : Fin n) : Fin (n + 2) := ⟨i.val + 1, by omega⟩
def pc (i : Fin n) : Fin (n + 2) := ⟨i.val + 2, by omega⟩

variable (hA : ∀ a b, A a b → A b a)

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem valid_update {h : Fin (n + 2) → V} (hh : Valid A h) (i : Fin n) {x : V}
    (h1 : A (h (pa i)) x) (h2 : A x (h (pc i))) : Valid A (Function.update h (pb i) x) := by
  intro s t hst
  by_cases hs : s = pb i
  · subst hs
    have ht : t = pc i := Fin.ext (by simp [pb, pc] at hst ⊢; omega)
    subst ht
    rw [Function.update_self, Function.update_of_ne (by simp [pb, pc, Fin.ext_iff])]
    exact h2
  · by_cases ht : t = pb i
    · subst ht
      have hs' : s = pa i := Fin.ext (by simp [pb, pa] at hst ⊢; omega)
      subst hs'
      rw [Function.update_self, Function.update_of_ne hs]
      exact h1
    · rw [Function.update_of_ne hs, Function.update_of_ne ht]
      exact hh s t hst

/-- Replace the height `h_{i+1}` by `x` (when the result is a path; otherwise do nothing). -/
def upd (p : Path A n) (i : Fin n) (x : V) : Path A n :=
  if h : A (p.1 (pa i)) x ∧ A x (p.1 (pc i)) then
    ⟨Function.update p.1 (pb i) x, valid_update p.2 i h.1 h.2⟩
  else p

omit [Fintype V] [DecidableEq V] in
theorem upd_apply_ne (p : Path A n) (i : Fin n) (x : V) {t : Fin (n + 2)} (ht : t ≠ pb i) :
    (upd p i x).1 t = p.1 t := by
  unfold upd; split_ifs
  · exact Function.update_of_ne ht _ _
  · rfl

omit [Fintype V] [DecidableEq V] in
theorem upd_val (p : Path A n) (i : Fin n) {x : V} (h : A (p.1 (pa i)) x ∧ A x (p.1 (pc i))) :
    (upd p i x).1 = Function.update p.1 (pb i) x := by
  unfold upd; rw [dif_pos h]

theorem pa_ne_pb (i : Fin n) : pa i ≠ pb i := by simp [pa, pb, Fin.ext_iff]
theorem pc_ne_pb (i : Fin n) : pc i ≠ pb i := by simp [pc, pb, Fin.ext_iff]


/-- The local move is defined at `x` for `p`. -/
def Cnd (p : Path A n) (i : Fin n) (x : V) : Prop := A (p.1 (pa i)) x ∧ A x (p.1 (pc i))

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
include hA in
theorem cnd_of (p : Path A n) (i : Fin n) (hac : p.1 (pa i) = p.1 (pc i)) {x : V}
    (hx : A (p.1 (pa i)) x) : Cnd p i x := ⟨hx, hac ▸ hA _ _ hx⟩

omit [Fintype V] [DecidableEq V] in
theorem upd_apply_pb (p : Path A n) (i : Fin n) {x : V} (h : Cnd p i x) :
    (upd p i x).1 (pb i) = x := by
  rw [upd_val p i h, Function.update_self]

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem cnd_congr {p q : Path A n} {i : Fin n} (hpq : ∀ t, t ≠ pb i → q.1 t = p.1 t) {x : V} :
    Cnd q i x ↔ Cnd p i x := by
  unfold Cnd; rw [hpq _ (pa_ne_pb i), hpq _ (pc_ne_pb i)]

omit [Fintype V] [DecidableEq V] in
theorem upd_congr {p q : Path A n} {i : Fin n} (hpq : ∀ t, t ≠ pb i → q.1 t = p.1 t) {x : V}
    (h : Cnd p i x) : upd q i x = upd p i x := by
  apply Subtype.ext
  rw [upd_val p i h, upd_val q i ((cnd_congr hpq).2 h)]
  funext t
  by_cases ht : t = pb i
  · subst ht; simp
  · rw [Function.update_of_ne ht, Function.update_of_ne ht, hpq t ht]

omit [Fintype V] [DecidableEq V] in
theorem upd_upd (p : Path A n) (i : Fin n) {x y : V} (hy : Cnd p i y) :
    upd (upd p i x) i y = upd p i y :=
  upd_congr (fun _ ht => upd_apply_ne p i x ht) hy

/-! ## 2. The generators -/

variable (ν ν' : V → K)

/-- The path-model generator `e_i`: nonzero only when `h_i = h_{i+2} =: a`, where it moves
`h_{i+1} = b` to every neighbour `x` of `a` with amplitude `ν_b ν_x ν'_a²`. -/
noncomputable def Eop (i : Fin n) : Module.End K (Path A n → K) where
  toFun v p := if p.1 (pa i) = p.1 (pc i) then
      ν (p.1 (pb i)) * ν' (p.1 (pa i)) ^ 2 *
        ∑ x ∈ univ.filter (A (p.1 (pa i))), ν x * v (upd p i x)
    else 0
  map_add' v w := by
    funext p; simp only [Pi.add_apply]; split_ifs
    · rw [← mul_add, ← sum_add_distrib]; congr 1; exact sum_congr rfl fun _ _ => by ring
    · ring
  map_smul' c v := by
    funext p; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs
    · rw [mul_sum, mul_sum, mul_sum]; exact sum_congr rfl fun _ _ => by ring
    · ring

theorem Eop_apply (i : Fin n) (v : Path A n → K) (p : Path A n) :
    Eop ν ν' i v p = if p.1 (pa i) = p.1 (pc i) then
      ν (p.1 (pb i)) * ν' (p.1 (pa i)) ^ 2 *
        ∑ x ∈ univ.filter (A (p.1 (pa i))), ν x * v (upd p i x)
    else 0 := rfl

variable {ν ν'}
variable {δ : K} (hν : ∀ a, ν a * ν' a = 1)
  (heig : ∀ a, ∑ x ∈ univ.filter (A a), ν x ^ 2 = δ * ν a ^ 2)

include hA hν heig in
theorem Eop_sq (i : Fin n) :
    Eop ν ν' i * Eop ν ν' i = algebraMap K (Module.End K (Path A n → K)) δ * Eop ν ν' i := by
  apply LinearMap.ext; intro v; funext p
  simp only [Module.End.mul_apply, Module.algebraMap_end_apply, Pi.smul_apply, smul_eq_mul]
  rw [Eop_apply, Eop_apply]
  split_ifs with hac
  · have hin : ∀ x ∈ univ.filter (A (p.1 (pa i))),
        ν x * Eop ν ν' i v (upd p i x) = ν x ^ 2 * ν' (p.1 (pa i)) ^ 2 *
          ∑ y ∈ univ.filter (A (p.1 (pa i))), ν y * v (upd p i y) := by
      intro x hx
      rw [mem_filter] at hx
      have hc := cnd_of hA p i hac hx.2
      have hne := fun t (ht : t ≠ pb i) => upd_apply_ne p i x ht
      rw [Eop_apply, hne _ (pa_ne_pb i), hne _ (pc_ne_pb i), if_pos hac, upd_apply_pb p i hc]
      rw [sum_congr rfl fun y hy => by
        rw [upd_upd p i (cnd_of hA p i hac (mem_filter.1 hy).2)]]
      ring
    rw [sum_congr rfl hin, ← sum_mul, ← sum_mul, heig]
    linear_combination δ * (ν (p.1 (pb i)) * ν' (p.1 (pa i)) ^ 2) *
      (∑ y ∈ univ.filter (A (p.1 (pa i))), ν y * v (upd p i y)) *
      (ν (p.1 (pa i)) * ν' (p.1 (pa i)) + 1) * hν (p.1 (pa i))
  · ring


include hA hν in
theorem Eop_braid_up {i j : Fin n} (hij : i.val + 1 = j.val) :
    Eop (A := A) ν ν' i * Eop ν ν' j * Eop ν ν' i = Eop ν ν' i := by
  have e1 : pa j = pb i := Fin.ext (by simp [pa, pb]; omega)
  have e2 : pb j = pc i := Fin.ext (by simp [pb, pc]; omega)
  have e3 : pc j ≠ pb i := by simp [pc, pb, Fin.ext_iff]; omega
  have e4 : pa i ≠ pb j := by simp [pa, pb, Fin.ext_iff]; omega
  have e5 : pb i ≠ pb j := by simp [pb, Fin.ext_iff]; omega
  apply LinearMap.ext; intro v; funext p
  simp only [Module.End.mul_apply]
  rw [Eop_apply, Eop_apply ν ν' i v p]
  split_ifs with hac
  swap; · rfl
  congr 1
  set a := p.1 (pa i) with ha
  set d := p.1 (pc j) with hd'
  have hd : A a d := by
    rw [hac]; exact p.2 _ _ (by simp [pc]; omega)
  rw [sum_eq_single_of_mem d (mem_filter.2 ⟨mem_univ _, hd⟩)]
  · set q := upd p i d with hq
    have hcq : Cnd p i d := cnd_of hA p i hac hd
    have qa : q.1 (pa j) = d := by rw [e1, hq, upd_apply_pb p i hcq]
    have qc : q.1 (pc j) = d := by rw [hq, upd_apply_ne p i d e3]
    have qb : q.1 (pb j) = a := by rw [e2, hq, upd_apply_ne p i d (pc_ne_pb i), ← hac]
    rw [Eop_apply, qa, qc, if_pos rfl, qb]
    rw [sum_eq_single_of_mem a (mem_filter.2 ⟨mem_univ _, hA _ _ hd⟩)]
    · set r := upd q j a with hr
      have hcr : Cnd q j a := by
        unfold Cnd; rw [qa, qc]; exact ⟨hA _ _ hd, hd⟩
      have ra : r.1 (pa i) = a := by
        rw [hr, upd_apply_ne q j a e4, hq, upd_apply_ne p i d (pa_ne_pb i)]
      have rc : r.1 (pc i) = a := by rw [hr, ← e2, upd_apply_pb q j hcr]
      have rb : r.1 (pb i) = d := by
        rw [hr, upd_apply_ne q j a e5, hq, upd_apply_pb p i hcq]
      have hrp : ∀ t, t ≠ pb i → r.1 t = p.1 t := by
        intro t ht
        by_cases htj : t = pb j
        · rw [htj, hr, upd_apply_pb q j hcr, e2, ← hac]
        · rw [hr, upd_apply_ne q j a htj, hq, upd_apply_ne p i d ht]
      rw [Eop_apply, ra, rc, if_pos rfl, rb]
      rw [sum_congr rfl fun z hz => by
        rw [upd_congr hrp (cnd_of hA p i hac (mem_filter.1 hz).2)]]
      have h1 := hν a
      have h2 := hν d
      have k : ν d * (ν a * ν' d ^ 2 * (ν a * (ν d * ν' a ^ 2))) = 1 := by
        linear_combination (ν a * ν' a * (ν d * ν' d) + 1) * (ν a * ν' a) * h2 +
          (ν a * ν' a * (ν d * ν' d) + 1) * h1
      calc _ = (ν d * (ν a * ν' d ^ 2 * (ν a * (ν d * ν' a ^ 2)))) *
            ∑ z ∈ univ.filter (A a), ν z * v (upd p i z) := by ring
        _ = _ := by rw [k, one_mul]
    · intro y hy hya
      have hcy : Cnd q j y := by
        have := (mem_filter.1 hy).2
        unfold Cnd; rw [qa, qc]; exact ⟨this, hA _ _ this⟩
      rw [Eop_apply, upd_apply_ne q j y e4, ← e2, upd_apply_pb q j hcy, hq,
        upd_apply_ne p i d (pa_ne_pb i), if_neg (Ne.symm hya), mul_zero]
  · intro x hx hxd
    have hcx : Cnd p i x := cnd_of hA p i hac (mem_filter.1 hx).2
    rw [Eop_apply, e1, upd_apply_pb p i hcx, upd_apply_ne p i x e3, if_neg hxd, mul_zero]


include hA hν in
theorem Eop_braid_down {i j : Fin n} (hij : j.val + 1 = i.val) :
    Eop (A := A) ν ν' i * Eop ν ν' j * Eop ν ν' i = Eop ν ν' i := by
  have e1 : pc j = pb i := Fin.ext (by simp [pc, pb]; omega)
  have e2 : pb j = pa i := Fin.ext (by simp [pb, pa]; omega)
  have e3 : pa j ≠ pb i := by simp [pa, pb, Fin.ext_iff]; omega
  have e4 : pc i ≠ pb j := by simp [pc, pb, Fin.ext_iff]; omega
  have e5 : pb i ≠ pb j := by simp [pb, Fin.ext_iff]; omega
  apply LinearMap.ext; intro v; funext p
  simp only [Module.End.mul_apply]
  rw [Eop_apply, Eop_apply ν ν' i v p]
  split_ifs with hac
  swap; · rfl
  congr 1
  set a := p.1 (pa i) with ha
  set d := p.1 (pa j) with hd'
  have hd : A a d := hA _ _ (p.2 _ _ (by simp [pa]; omega))
  rw [sum_eq_single_of_mem d (mem_filter.2 ⟨mem_univ _, hd⟩)]
  · set q := upd p i d with hq
    have hcq : Cnd p i d := cnd_of hA p i hac hd
    have qa : q.1 (pa j) = d := by rw [hq, upd_apply_ne p i d e3]
    have qc : q.1 (pc j) = d := by rw [e1, hq, upd_apply_pb p i hcq]
    have qb : q.1 (pb j) = a := by rw [e2, hq, upd_apply_ne p i d (pa_ne_pb i)]
    rw [Eop_apply, qa, qc, if_pos rfl, qb]
    rw [sum_eq_single_of_mem a (mem_filter.2 ⟨mem_univ _, hA _ _ hd⟩)]
    · set r := upd q j a with hr
      have hcr : Cnd q j a := by
        unfold Cnd; rw [qa, qc]; exact ⟨hA _ _ hd, hd⟩
      have ra : r.1 (pa i) = a := by rw [hr, ← e2, upd_apply_pb q j hcr]
      have rc : r.1 (pc i) = a := by
        rw [hr, upd_apply_ne q j a e4, hq, upd_apply_ne p i d (pc_ne_pb i), ← hac]
      have rb : r.1 (pb i) = d := by
        rw [hr, upd_apply_ne q j a e5, hq, upd_apply_pb p i hcq]
      have hrp : ∀ t, t ≠ pb i → r.1 t = p.1 t := by
        intro t ht
        by_cases htj : t = pb j
        · rw [htj, hr, upd_apply_pb q j hcr, e2]
        · rw [hr, upd_apply_ne q j a htj, hq, upd_apply_ne p i d ht]
      rw [Eop_apply, ra, rc, if_pos rfl, rb]
      rw [sum_congr rfl fun z hz => by
        rw [upd_congr hrp (cnd_of hA p i hac (mem_filter.1 hz).2)]]
      have h1 := hν a
      have h2 := hν d
      have k : ν d * (ν a * ν' d ^ 2 * (ν a * (ν d * ν' a ^ 2))) = 1 := by
        linear_combination (ν a * ν' a * (ν d * ν' d) + 1) * (ν a * ν' a) * h2 +
          (ν a * ν' a * (ν d * ν' d) + 1) * h1
      calc _ = (ν d * (ν a * ν' d ^ 2 * (ν a * (ν d * ν' a ^ 2)))) *
            ∑ z ∈ univ.filter (A a), ν z * v (upd p i z) := by ring
        _ = _ := by rw [k, one_mul]
    · intro y hy hya
      have hcy : Cnd q j y := by
        have := (mem_filter.1 hy).2
        unfold Cnd; rw [qa, qc]; exact ⟨this, hA _ _ this⟩
      rw [Eop_apply, ← e2, upd_apply_pb q j hcy, upd_apply_ne q j y e4, hq,
        upd_apply_ne p i d (pc_ne_pb i), ← hac, if_neg hya, mul_zero]
  · intro x hx hxd
    have hcx : Cnd p i x := cnd_of hA p i hac (mem_filter.1 hx).2
    rw [Eop_apply, e1, upd_apply_pb p i hcx, upd_apply_ne p i x e3, if_neg (Ne.symm hxd),
      mul_zero]

omit [Fintype V] [DecidableEq V] in
theorem upd_comm {i j : Fin n} (hfar : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) (p : Path A n)
    {x y : V} (hx : Cnd p i x) (hy : Cnd p j y) :
    upd (upd p i x) j y = upd (upd p j y) i x := by
  have hb : pb i ≠ pb j := by simp [pb, Fin.ext_iff]; omega
  have h1 : ∀ t, t ≠ pb i → (upd p i x).1 t = p.1 t := fun t ht => upd_apply_ne p i x ht
  have h2 : ∀ t, t ≠ pb j → (upd p j y).1 t = p.1 t := fun t ht => upd_apply_ne p j y ht
  have hpj : pa j ≠ pb i ∧ pc j ≠ pb i := by
    simp [pa, pb, pc, Fin.ext_iff]; omega
  have hpi : pa i ≠ pb j ∧ pc i ≠ pb j := by
    simp [pa, pb, pc, Fin.ext_iff]; omega
  have hy' : Cnd (upd p i x) j y := by
    unfold Cnd; rw [h1 _ hpj.1, h1 _ hpj.2]; exact hy
  have hx' : Cnd (upd p j y) i x := by
    unfold Cnd; rw [h2 _ hpi.1, h2 _ hpi.2]; exact hx
  apply Subtype.ext
  rw [upd_val _ _ hy', upd_val _ _ hx', upd_val _ _ hx, upd_val _ _ hy]
  exact Function.update_comm hb x y p.1

include hA in
theorem Eop_comm {i j : Fin n} (hfar : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) :
    Eop (A := A) ν ν' i * Eop ν ν' j = Eop ν ν' j * Eop ν ν' i := by
  have hpj : pa j ≠ pb i ∧ pc j ≠ pb i ∧ pb j ≠ pb i := by
    simp [pa, pb, pc, Fin.ext_iff]; omega
  have hpi : pa i ≠ pb j ∧ pc i ≠ pb j ∧ pb i ≠ pb j := by
    simp [pa, pb, pc, Fin.ext_iff]; omega
  apply LinearMap.ext; intro v; funext p
  simp only [Module.End.mul_apply]
  rw [Eop_apply ν ν' i, Eop_apply ν ν' j]
  simp only [Eop_apply ν ν' j _ (upd p i _), Eop_apply ν ν' i _ (upd p j _),
    upd_apply_ne p i _ hpj.1, upd_apply_ne p i _ hpj.2.1, upd_apply_ne p i _ hpj.2.2,
    upd_apply_ne p j _ hpi.1, upd_apply_ne p j _ hpi.2.1, upd_apply_ne p j _ hpi.2.2]
  by_cases hi : p.1 (pa i) = p.1 (pc i) <;> by_cases hj : p.1 (pa j) = p.1 (pc j) <;>
    simp only [hi, hj, if_true, if_false, mul_zero, sum_const_zero]
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun y hy => sum_congr rfl fun x hx => ?_
  have hx' : A (p.1 (pa i)) x := by rw [hi]; exact (mem_filter.1 hx).2
  have hy' : A (p.1 (pa j)) y := by rw [hj]; exact (mem_filter.1 hy).2
  rw [upd_comm hfar p (cnd_of hA p i hi hx') (cnd_of hA p j hj hy')]
  ring


/-! ## 3. Operators that only see paths with the same endpoint -/

variable (A) in
/-- `f` is local in the endpoint: `(f u)(p)` only depends on `u` at paths ending where `p`
ends. -/
def IsLoc (f : Module.End K (Path A n → K)) : Prop :=
  ∀ (u u' : Path A n → K) (p : Path A n),
    (∀ σ : Path A n, σ.1 (Fin.last _) = p.1 (Fin.last _) → u σ = u' σ) → f u p = f u' p

variable (K A n) in
/-- The subalgebra of endpoint-local operators. -/
def Loc : Subalgebra K (Module.End K (Path A n → K)) where
  carrier := {f | IsLoc A f}
  mul_mem' {f g} hf hg u u' p h :=
    hf _ _ p (fun σ hσ => hg u u' σ (fun τ hτ => h τ (hτ.trans hσ)))
  one_mem' u u' p h := h p rfl
  add_mem' {f g} hf hg u u' p h := by
    simp only [LinearMap.add_apply, Pi.add_apply]; rw [hf u u' p h, hg u u' p h]
  zero_mem' u u' p h := rfl
  algebraMap_mem' c u u' p h := by
    simp only [Module.algebraMap_end_apply, Pi.smul_apply]; rw [h p rfl]

theorem last_ne_pb (i : Fin n) : Fin.last (n + 1) ≠ pb i := by
  simp [pb, Fin.ext_iff]; omega

theorem Eop_loc (ν ν' : V → K) (i : Fin n) : IsLoc A (Eop ν ν' i) := by
  intro u u' p h
  rw [Eop_apply, Eop_apply]
  split_ifs
  · congr 1
    refine sum_congr rfl fun x _ => ?_
    rw [h _ (upd_apply_ne p i x (last_ne_pb i))]
  · rfl

/-- **The path representation** `TL_{n+1}(δ) → Loc`, `e_i ↦ Eop ν ν' i`. -/
noncomputable def repL (n : ℕ) : TLFin K δ n →ₐ[K] Loc K A n :=
  lift K δ adjFin (fun i => (⟨Eop ν ν' i, Eop_loc ν ν' i⟩ : Loc K A n))
    (fun i => Subtype.ext (Eop_sq hA hν heig i))
    (fun i j h => by
      rcases h with h | h
      · exact Subtype.ext (Eop_braid_up hA hν h)
      · exact Subtype.ext (Eop_braid_down hA hν h))
    (fun i j h => by
      by_cases hij : i = j
      · subst hij; rfl
      · apply Subtype.ext
        apply Eop_comm hA
        have h1 : i.val ≠ j.val := fun h' => hij (Fin.ext h')
        have h2 : ¬ (i.val + 1 = j.val ∨ j.val + 1 = i.val) := h
        omega)

@[simp] theorem repL_e (i : Fin n) :
    (repL hA hν heig n (e K δ adjFin i) : Module.End K (Path A n → K)) = Eop ν ν' i := by
  rw [repL, lift_e]

/-! ## 4. Adding a step -/

/-- Drop the last step. -/
def initP (p : Path A (n + 1)) : Path A n :=
  ⟨Fin.init p.1, fun s t h => p.2 _ _ (by simpa [Fin.coe_castSucc] using h)⟩

omit [Fintype V] [DecidableEq V] in
theorem snoc_lt (σ : Fin (n + 2) → V) (c : V) (s : Fin (n + 3)) (hs : s.val < n + 2) :
    (Fin.snoc σ c : Fin (n + 3) → V) s = σ ⟨s.val, hs⟩ := by
  simp [Fin.snoc, hs, Fin.castLT]

omit [Fintype V] [DecidableEq V] in
theorem snoc_last' (σ : Fin (n + 2) → V) (c : V) (s : Fin (n + 3)) (hs : s.val = n + 2) :
    (Fin.snoc σ c : Fin (n + 3) → V) s = c := by
  have : s = Fin.last (n + 2) := Fin.ext hs
  subst this; simp

/-- Append a step. -/
def snocP (σ : Path A n) (c : V) (h : A (σ.1 (Fin.last _)) c) : Path A (n + 1) :=
  ⟨Fin.snoc σ.1 c, fun s t hst => by
    by_cases ht : t.val = n + 2
    · rw [snoc_last' _ _ t ht, snoc_lt _ _ s (by omega)]
      convert h using 2; exact Fin.ext (by simp; omega)
    · rw [snoc_lt _ _ t (by omega), snoc_lt _ _ s (by omega)]
      exact σ.2 _ _ (by simpa using hst)⟩

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem initP_snocP (σ : Path A n) (c : V) (h : A (σ.1 (Fin.last _)) c) :
    initP (snocP σ c h) = σ :=
  Subtype.ext (show Fin.init (Fin.snoc σ.1 c : Fin (n + 3) → V) = σ.1 from Fin.init_snoc _ _)

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem snocP_last (σ : Path A n) (c : V) (h : A (σ.1 (Fin.last _)) c) :
    (snocP σ c h).1 (Fin.last _) = c :=
  show (Fin.snoc σ.1 c : Fin (n + 3) → V) (Fin.last _) = c from Fin.snoc_last _ _

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem valid_last (p : Path A (n + 1)) :
    A ((initP p).1 (Fin.last _)) (p.1 (Fin.last _)) := p.2 _ _ (by simp)

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem snocP_initP (p : Path A (n + 1)) : snocP (initP p) (p.1 (Fin.last _)) (valid_last p) = p :=
  Subtype.ext (Fin.snoc_init_self _)

/-- `f ↦ f ⊗ id`: act on the first `n + 1` steps, keep the last one. -/
def extE (f : Module.End K (Path A n → K)) : Module.End K (Path A (n + 1) → K) where
  toFun u p := f (fun σ => if h : A (σ.1 (Fin.last _)) (p.1 (Fin.last _)) then
    u (snocP σ _ h) else 0) (initP p)
  map_add' u u' := by
    funext p
    have : (fun σ : Path A n => if h : A (σ.1 (Fin.last _)) (p.1 (Fin.last _)) then
        (u + u') (snocP σ _ h) else 0) =
      (fun σ => if h : A (σ.1 (Fin.last _)) (p.1 (Fin.last _)) then u (snocP σ _ h) else 0) +
      (fun σ => if h : A (σ.1 (Fin.last _)) (p.1 (Fin.last _)) then
        u' (snocP σ _ h) else 0) := by
      funext σ; simp only [Pi.add_apply]; split_ifs <;> simp
    show f _ _ = f _ _ + f _ _
    rw [this, map_add]; rfl
  map_smul' c u := by
    funext p
    have : (fun σ : Path A n => if h : A (σ.1 (Fin.last _)) (p.1 (Fin.last _)) then
        (c • u) (snocP σ _ h) else 0) =
      c • (fun σ => if h : A (σ.1 (Fin.last _)) (p.1 (Fin.last _)) then
        u (snocP σ _ h) else 0) := by
      funext σ; simp only [Pi.smul_apply]; split_ifs <;> simp
    show f _ _ = c • f _ _
    rw [this, map_smul]; rfl

omit [Fintype V] [DecidableEq V] in
theorem extE_apply (f : Module.End K (Path A n → K)) (u : Path A (n + 1) → K)
    (p : Path A (n + 1)) :
    extE f u p = f (fun σ => if h : A (σ.1 (Fin.last _)) (p.1 (Fin.last _)) then
      u (snocP σ _ h) else 0) (initP p) := rfl

omit [Fintype V] [DecidableEq V] in
theorem extE_loc (f : Module.End K (Path A n → K)) : IsLoc A (extE f) := by
  intro u u' p h
  rw [extE_apply, extE_apply]
  refine congrArg (fun w => f w (initP p)) (funext fun σ => ?_)
  split_ifs with h'
  · exact h _ (snocP_last σ _ h')
  · rfl

omit [Fintype V] [DecidableEq V] in
theorem extE_one : extE (1 : Module.End K (Path A n → K)) = 1 := by
  apply LinearMap.ext; intro u; funext p
  rw [extE_apply, Module.End.one_apply, dif_pos (valid_last p), snocP_initP]
  rfl

omit [Fintype V] [DecidableEq V] in
theorem extE_mul {f g : Module.End K (Path A n → K)} (hf : IsLoc A f) :
    extE (f * g) = extE f * extE g := by
  apply LinearMap.ext; intro u; funext p
  rw [Module.End.mul_apply, extE_apply, extE_apply, Module.End.mul_apply]
  apply hf
  intro σ hσ
  have hA' : A (σ.1 (Fin.last _)) (p.1 (Fin.last _)) := by
    rw [hσ]; exact valid_last p
  rw [dif_pos hA', extE_apply, initP_snocP]
  simp only [snocP_last]

/-- `extE` as an algebra map of the local subalgebras. -/
noncomputable def extHom (n : ℕ) : Loc K A n →ₐ[K] Loc K A (n + 1) :=
  AlgHom.ofLinearMap
    { toFun := fun f => ⟨extE f.1, extE_loc f.1⟩
      map_add' := fun f g => by
        apply Subtype.ext; apply LinearMap.ext; intro u; funext p
        simp [extE_apply]
      map_smul' := fun c f => by
        apply Subtype.ext; apply LinearMap.ext; intro u; funext p
        simp [extE_apply] }
    (Subtype.ext extE_one)
    (fun f g => Subtype.ext (extE_mul f.2))


omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem init_pa (p : Path A (n + 1)) (i : Fin n) : (initP p).1 (pa i) = p.1 (pa i.castSucc) :=
  rfl
omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem init_pb (p : Path A (n + 1)) (i : Fin n) : (initP p).1 (pb i) = p.1 (pb i.castSucc) :=
  rfl
omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem init_pc (p : Path A (n + 1)) (i : Fin n) : (initP p).1 (pc i) = p.1 (pc i.castSucc) :=
  rfl

omit [Fintype V] [DecidableEq V] in
theorem snocP_upd (p : Path A (n + 1)) (i : Fin n) {x : V} (hc : Cnd (initP p) i x)
    (h : A ((upd (initP p) i x).1 (Fin.last _)) (p.1 (Fin.last _))) :
    snocP (upd (initP p) i x) (p.1 (Fin.last _)) h = upd p i.castSucc x := by
  have hc' : Cnd p i.castSucc x := hc
  apply Subtype.ext
  rw [upd_val p _ hc']
  show (Fin.snoc (upd (initP p) i x).1 (p.1 (Fin.last _)) : Fin (n + 3) → V) = _
  rw [upd_val _ _ hc]
  funext t
  by_cases ht : t.val = n + 2
  · rw [snoc_last' _ _ t ht, Function.update_of_ne]
    · rw [show t = Fin.last _ from Fin.ext ht]
    · simp [pb, Fin.ext_iff]; omega
  · rw [snoc_lt _ _ t (by omega)]
    rw [Function.update_apply, Function.update_apply]
    simp only [pb, Fin.ext_iff, Fin.coe_castSucc]
    split_ifs <;> rfl

include hA in
theorem Eop_castSucc (ν ν' : V → K) (i : Fin n) :
    extE (Eop (A := A) ν ν' i) = Eop ν ν' i.castSucc := by
  apply LinearMap.ext; intro u; funext p
  rw [extE_apply, Eop_apply, Eop_apply, init_pa, init_pb, init_pc]
  split_ifs with hac
  · congr 1
    refine sum_congr rfl fun x hx => ?_
    have hc : Cnd (initP p) i x := by
      unfold Cnd; rw [init_pa, init_pc, ← hac]
      exact ⟨(mem_filter.1 hx).2, by
        have := (mem_filter.1 hx).2
        exact (hA _ _ this)⟩
    have hl : A ((upd (initP p) i x).1 (Fin.last _)) (p.1 (Fin.last _)) := by
      rw [upd_apply_ne _ _ _ (last_ne_pb i)]; exact valid_last p
    rw [dif_pos hl, snocP_upd p i hc hl]
  · rfl

theorem repL_incl (x : TLFin K δ n) :
    repL hA hν heig (n + 1) (incl δ n x) = extHom n (repL hA hν heig n x) := by
  have h : ((Loc K A (n + 1)).val.comp (repL hA hν heig (n + 1))).comp (incl δ n) =
      ((Loc K A (n + 1)).val.comp (extHom n)).comp (repL hA hν heig n) :=
    hom_ext K δ adjFin _ _ (fun i => by
      simp only [AlgHom.comp_apply, incl_e, Subalgebra.coe_val, repL_e]
      show _ = extE ((repL hA hν heig n) (e K δ adjFin i) : Module.End K (Path A n → K))
      rw [repL_e]
      exact (Eop_castSucc hA ν ν' i).symm)
  exact Subtype.ext (AlgHom.congr_fun h x)


/-! ## 5. The weighted trace -/

omit [DecidableEq V] in
theorem sum_path_succ (F : Path A (n + 1) → K) :
    ∑ p, F p = ∑ σ : Path A n, ∑ c : V,
      if h : A (σ.1 (Fin.last _)) c then F (snocP σ c h) else 0 := by
  rw [← Fintype.sum_prod_type' (f := fun σ c =>
    if h : A (σ.1 (Fin.last _)) c then F (snocP σ c h) else 0)]
  rw [← Finset.sum_filter_of_ne (p := fun x : Path A n × V => A (x.1.1 (Fin.last _)) x.2)
    (fun x _ hx => by by_contra h; exact hx (dif_neg h))]
  refine Finset.sum_bij' (fun p _ => (initP p, p.1 (Fin.last _)))
    (fun x hx => snocP x.1 x.2 (mem_filter.1 hx).2) (fun p _ => mem_filter.2 ⟨mem_univ _,
      valid_last p⟩) (fun _ _ => mem_univ _) (fun p _ => snocP_initP p)
    (fun x hx => Prod.ext (initP_snocP x.1 x.2 (mem_filter.1 hx).2)
      (snocP_last x.1 x.2 (mem_filter.1 hx).2)) (fun p _ => ?_)
  simp only
  rw [dif_pos (valid_last p), snocP_initP]

variable (ν) in
/-- Path weight: `ν(end)²` on paths starting at `v₀`, zero otherwise. -/
noncomputable def wt (v₀ : V) (p : Path A n) : K :=
  if p.1 0 = v₀ then ν (p.1 (Fin.last _)) ^ 2 else 0

omit [Fintype V] [DecidableRel A] in
theorem wt_nonneg [LinearOrder K] [IsStrictOrderedRing K] (v₀ : V) (p : Path A n) : 0 ≤ wt ν v₀ p := by
  unfold wt; split_ifs <;> positivity

omit [Fintype V] [DecidableRel A] in
theorem wt_snocP (v₀ : V) (σ : Path A n) (c : V) (h : A (σ.1 (Fin.last _)) c) :
    wt ν v₀ (snocP σ c h) = if σ.1 0 = v₀ then ν c ^ 2 else 0 := by
  unfold wt
  rw [snocP_last]
  have : (snocP σ c h).1 0 = σ.1 0 := snoc_lt σ.1 c 0 (by simp)
  rw [this]

omit [Fintype V] in
theorem wt_upd (v₀ : V) (p : Path A n) (i : Fin n) (x : V) :
    wt ν v₀ (upd p i x) = wt ν v₀ p := by
  unfold wt
  rw [upd_apply_ne p i x (last_ne_pb i), upd_apply_ne p i x (by simp [pb, Fin.ext_iff])]

variable (ν) in
/-- The weighted trace `f ↦ Σ_p w(p) f(|p⟩)(p)`. -/
noncomputable def trw (v₀ : V) (n : ℕ) : Module.End K (Path A n → K) →ₗ[K] K where
  toFun f := ∑ p, wt ν v₀ p * f (Pi.single p 1) p
  map_add' f g := by
    simp only [LinearMap.add_apply, Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' c f := by
    simp only [LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, mul_sum]
    exact sum_congr rfl fun _ _ => by ring

omit [Fintype V] in
theorem single_snocP (p : Path A (n + 1)) :
    (fun σ : Path A n => if h : A (σ.1 (Fin.last _)) (p.1 (Fin.last _)) then
      (Pi.single p 1 : Path A (n + 1) → K) (snocP σ _ h) else 0) = Pi.single (initP p) 1 := by
  funext σ
  by_cases hσ : σ = initP p
  · subst hσ
    rw [dif_pos (valid_last p), snocP_initP, Pi.single_eq_same, Pi.single_eq_same]
  · rw [Pi.single_eq_of_ne hσ]
    split_ifs with h
    · apply Pi.single_eq_of_ne
      intro h'
      apply hσ
      rw [← h', initP_snocP]
    · rfl

include heig in
theorem trw_ext (v₀ : V) (f : Module.End K (Path A n → K)) :
    trw ν v₀ (n + 1) (extE f) = δ * trw ν v₀ n f := by
  show ∑ p, wt ν v₀ p * extE f (Pi.single p 1) p =
    δ * ∑ σ, wt ν v₀ σ * f (Pi.single σ 1) σ
  simp only [extE_apply, single_snocP]
  rw [sum_path_succ, mul_sum]
  refine sum_congr rfl fun σ _ => ?_
  simp only [initP_snocP, wt_snocP, dite_eq_ite]
  rw [← Finset.sum_filter, ← sum_mul]
  unfold wt
  split_ifs
  · rw [heig]; ring
  · simp


/-- Agreement of two paths away from the moved height. -/
def Agree (i : Fin n) (q p : Path A n) : Prop := ∀ t, t ≠ pb i → q.1 t = p.1 t

instance (i : Fin n) (q p : Path A n) : Decidable (Agree i q p) := by
  unfold Agree; infer_instance

include hA in
theorem sum_single_upd (ν : V → K) {i : Fin n} {q : Path A n} (hac : q.1 (pa i) = q.1 (pc i))
    (p : Path A n) :
    ∑ x ∈ univ.filter (A (q.1 (pa i))), ν x * (Pi.single p 1 : Path A n → K) (upd q i x) =
      if Agree i q p then ν (p.1 (pb i)) else 0 := by
  split_ifs with hag
  · have hmem : p.1 (pb i) ∈ univ.filter (A (q.1 (pa i))) := by
      rw [mem_filter, hag _ (pa_ne_pb i)]; exact ⟨mem_univ _, p.2 _ _ (by simp [pa, pb])⟩
    rw [sum_eq_single_of_mem _ hmem]
    · have hc := cnd_of hA q i hac (mem_filter.1 hmem).2
      have : upd q i (p.1 (pb i)) = p := by
        apply Subtype.ext
        rw [upd_val q i hc]
        funext t
        by_cases ht : t = pb i
        · subst ht; simp
        · rw [Function.update_of_ne ht, hag t ht]
      rw [this, Pi.single_eq_same, mul_one]
    · intro x hx hxp
      have hc := cnd_of hA q i hac (mem_filter.1 hx).2
      rw [Pi.single_eq_of_ne, mul_zero]
      intro h
      apply hxp
      rw [← h, upd_apply_pb q i hc]
  · refine sum_eq_zero fun x _ => ?_
    rw [Pi.single_eq_of_ne, mul_zero]
    intro h
    apply hag
    intro t ht
    rw [← h, upd_apply_ne q i x ht]

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem snocP_pa (σ : Path A n) (c : V) (h : A (σ.1 (Fin.last _)) c) :
    (snocP σ c h).1 (pa (Fin.last n)) = σ.1 ⟨n, by omega⟩ :=
  snoc_lt σ.1 c _ (by simp [pa])

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem snocP_pb (σ : Path A n) (c : V) (h : A (σ.1 (Fin.last _)) c) :
    (snocP σ c h).1 (pb (Fin.last n)) = σ.1 (Fin.last _) :=
  snoc_lt σ.1 c _ (by simp [pb])

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
theorem snocP_pc (σ : Path A n) (c : V) (h : A (σ.1 (Fin.last _)) c) :
    (snocP σ c h).1 (pc (Fin.last n)) = c :=
  snocP_last σ c h

include hA in
theorem extE_Eop_last (ν ν' : V → K) {f : Module.End K (Path A n → K)} (hf : IsLoc A f)
    (p : Path A (n + 1)) :
    (extE f * Eop (A := A) ν ν' (Fin.last n) : Module.End K (Path A (n + 1) → K))
      (Pi.single p 1) p =
      (if p.1 (pa (Fin.last n)) = p.1 (pc (Fin.last n)) then
        ν (p.1 (pb (Fin.last n))) ^ 2 * ν' (p.1 (pa (Fin.last n))) ^ 2 else 0) *
      f (Pi.single (initP p) 1) (initP p) := by
  rw [Module.End.mul_apply, extE_apply, ← smul_eq_mul, ← Pi.smul_apply, ← map_smul]
  apply hf
  intro σ hσ
  have hpb : (initP p).1 (Fin.last _) = p.1 (pb (Fin.last n)) := rfl
  by_cases hs : σ = initP p
  · subst hs
    rw [dif_pos (valid_last p), snocP_initP, Pi.smul_apply, Pi.single_eq_same, smul_eq_mul,
      mul_one, Eop_apply]
    split_ifs with hac
    · rw [sum_single_upd hA ν hac, if_pos (show Agree _ p p from fun _ _ => rfl)]; ring
    · rfl
  · rw [Pi.smul_apply, Pi.single_eq_of_ne hs, smul_zero]
    split_ifs with h
    · rw [Eop_apply]
      split_ifs with hac
      · rw [sum_single_upd hA ν hac, if_neg, mul_zero]
        intro hag
        apply hs
        have : snocP σ _ h = p := by
          apply Subtype.ext; funext t
          by_cases ht : t = pb (Fin.last n)
          · rw [ht, snocP_pb, hσ, hpb]
          · exact hag t ht
        rw [← this, initP_snocP]
      · rfl
    · rfl

include hA hν in
theorem trw_markov (v₀ : V) {f : Module.End K (Path A n → K)} (hf : IsLoc A f) :
    trw ν v₀ (n + 1) (extE f * Eop ν ν' (Fin.last n)) = trw ν v₀ n f := by
  show ∑ p, wt ν v₀ p * (extE f * Eop (A := A) ν ν' (Fin.last n) :
      Module.End K (Path A (n + 1) → K)) (Pi.single p 1) p =
    ∑ σ, wt ν v₀ σ * f (Pi.single σ 1) σ
  simp only [extE_Eop_last hA ν ν' hf]
  rw [sum_path_succ]
  refine sum_congr rfl fun σ _ => ?_
  simp only [initP_snocP, wt_snocP, snocP_pa, snocP_pb, snocP_pc]
  have hmem : A (σ.1 (Fin.last _)) (σ.1 ⟨n, by omega⟩) := hA _ _ (σ.2 _ _ (by simp))
  rw [sum_eq_single (σ.1 ⟨n, by omega⟩)]
  · rw [dif_pos hmem, if_pos rfl]
    unfold wt
    have := hν (σ.1 ⟨n, by omega⟩)
    split_ifs
    · linear_combination ν (σ.1 (Fin.last _)) ^ 2 * f (Pi.single σ 1) σ *
        (ν (σ.1 ⟨n, by omega⟩) * ν' (σ.1 ⟨n, by omega⟩) + 1) * this
    · ring
  · intro c _ hc
    simp only [dite_eq_ite]
    split_ifs <;> simp_all
  · intro h; exact absurd (mem_univ _) h


include heig in
theorem trw_zero_one (v₀ : V) :
    trw ν v₀ 0 (1 : Module.End K (Path A 0 → K)) = δ * ν v₀ ^ 2 := by
  show ∑ p, wt ν v₀ p * (Pi.single p 1 : Path A 0 → K) p = _
  simp only [Pi.single_eq_same, mul_one]
  have hval : ∀ x : V × V, A x.1 x.2 → Valid A (n := 0) ![x.1, x.2] := by
    intro x hx s t hst
    fin_cases s <;> fin_cases t <;> simp_all
  have hbij : ∑ p : Path A 0, wt ν v₀ p =
      ∑ x ∈ univ.filter (fun x : V × V => A x.1 x.2),
        if x.1 = v₀ then ν x.2 ^ 2 else 0 := by
    refine Finset.sum_bij' (fun p _ => (p.1 0, p.1 1))
      (fun x hx => ⟨![x.1, x.2], hval x (mem_filter.1 hx).2⟩)
      (fun p _ => mem_filter.2 ⟨mem_univ _, p.2 0 1 rfl⟩) (fun _ _ => mem_univ _)
      (fun p _ => Subtype.ext (funext fun t => by fin_cases t <;> rfl))
      (fun x _ => rfl) (fun p _ => rfl)
  rw [hbij, Finset.sum_filter, Fintype.sum_prod_type, ← heig v₀, Finset.sum_filter]
  rw [sum_eq_single v₀]
  · simp only [if_true]
  · intro a _ ha
    exact sum_eq_zero fun c _ => by split_ifs <;> rfl
  · intro h; exact absurd (mem_univ _) h

variable (ν) in
/-- The diagonal weight operator. -/
noncomputable def Wop (v₀ : V) : Module.End K (Path A n → K) where
  toFun v p := wt ν v₀ p * v p
  map_add' v w := by funext p; simp only [Pi.add_apply]; ring
  map_smul' c v := by funext p; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem Wop_comm_Eop (v₀ : V) (i : Fin n) :
    Wop ν v₀ * Eop (A := A) ν ν' i = Eop ν ν' i * Wop ν v₀ := by
  apply LinearMap.ext; intro v; funext p
  simp only [Module.End.mul_apply, Wop, LinearMap.coe_mk, AddHom.coe_mk, Eop_apply]
  split_ifs
  · rw [mul_sum, mul_sum, mul_sum]
    refine sum_congr rfl fun x _ => ?_
    rw [wt_upd]; ring
  · ring

/-- The path representation as operators. -/
noncomputable def repE (n : ℕ) : TLFin K δ n →ₐ[K] Module.End K (Path A n → K) :=
  (Loc K A n).val.comp (repL hA hν heig n)

theorem repE_e (i : Fin n) : repE hA hν heig n (e K δ adjFin i) = Eop ν ν' i :=
  repL_e hA hν heig i

theorem repE_loc (x : TLFin K δ n) : IsLoc A (repE hA hν heig n x) := (repL hA hν heig n x).2

theorem repE_incl (x : TLFin K δ n) :
    repE hA hν heig (n + 1) (incl δ n x) = extE (repE hA hν heig n x) :=
  congrArg Subtype.val (repL_incl hA hν heig x)

theorem repE_comm_W (v₀ : V) (x : TLFin K δ n) :
    Commute (Wop ν v₀) (repE hA hν heig n x) := by
  have hmem : repE hA hν heig n x ∈ Subalgebra.centralizer K {Wop ν v₀} := by
    have hx : x ∈ Algebra.adjoin K (Set.range (e K δ adjFin)) := mem_adjoin_e x
    have : (Algebra.adjoin K (Set.range (e K δ adjFin))).map (repE hA hν heig n) ≤
        Subalgebra.centralizer K {Wop ν v₀} := by
      rw [AlgHom.map_adjoin, Algebra.adjoin_le_iff]
      rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
      rw [SetLike.mem_coe, Subalgebra.mem_centralizer_iff]
      intro w hw
      rw [Set.mem_singleton_iff] at hw
      subst hw
      rw [repE_e]
      exact Wop_comm_Eop v₀ i
    exact this ⟨x, hx, rfl⟩
  rw [Subalgebra.mem_centralizer_iff] at hmem
  exact hmem _ (Set.mem_singleton _)

theorem apply_eq_sum (f : Module.End K (Path A n → K)) (u : Path A n → K) (p : Path A n) :
    f u p = ∑ q, u q * f (Pi.single q 1) p := by
  conv_lhs => rw [pi_eq_sum_univ' u]
  simp only [map_sum, map_smul, sum_apply, Pi.smul_apply, smul_eq_mul]

theorem trw_comm (v₀ : V) (x y : TLFin K δ n) :
    trw ν v₀ n (repE hA hν heig n x * repE hA hν heig n y) =
      trw ν v₀ n (repE hA hν heig n y * repE hA hν heig n x) := by
  have hw (p q : Path A n) : wt ν v₀ p * repE hA hν heig n x (Pi.single q 1) p =
      wt ν v₀ q * repE hA hν heig n x (Pi.single q 1) p := by
    have h := congr_fun (LinearMap.congr_fun (repE_comm_W hA hν heig v₀ x).eq (Pi.single q 1)) p
    have e : Wop ν v₀ (Pi.single q 1 : Path A n → K) = wt ν v₀ q • (Pi.single q 1 : Path A n → K) := by
      funext r
      by_cases hr : r = q
      · subst hr; simp [Wop]
      · simp [Wop, Pi.single_eq_of_ne hr]
    rw [Module.End.mul_apply, Module.End.mul_apply, e, map_smul] at h
    exact h
  have he (f g : Module.End K (Path A n → K)) :
      trw ν v₀ n (f * g) = ∑ p, ∑ q, wt ν v₀ p * (g (Pi.single p 1) q * f (Pi.single q 1) p) :=
    sum_congr rfl fun p _ => by rw [Module.End.mul_apply, apply_eq_sum f _ p, mul_sum]
  rw [he, he, sum_comm]
  refine sum_congr rfl fun q _ => sum_congr rfl fun p _ => ?_
  linear_combination repE hA hν heig n y (Pi.single p 1) q * hw p q

/-! ## 6. The Markov tower -/

/-- **A Markov trace on the Temperley–Lieb tower from a graph with a unit eigenvector**:
`τ_n(x) = ε^{n+1} ν'(v₀)² Σ_p w(p) ρ(x)_{pp}`, `δ ε = 1`. -/
noncomputable def pathTower (v₀ : V) {ε : K} (hδ : δ * ε = 1) : MarkovTower δ ε where
  τ n := (ε ^ (n + 1) * ν' v₀ ^ 2) • ((trw ν v₀ n).comp (repE hA hν heig n).toLinearMap)
  tr_one := by
    simp only [LinearMap.smul_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_one,
      trw_zero_one heig, smul_eq_mul, zero_add, pow_one]
    linear_combination (ν v₀ * ν' v₀) ^ 2 * hδ + (ν v₀ * ν' v₀ + 1) * hν v₀
  tr_incl n x := by
    simp only [LinearMap.smul_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply, smul_eq_mul,
      repE_incl, trw_ext heig]
    linear_combination ε ^ (n + 1) * ν' v₀ ^ 2 * trw ν v₀ n (repE hA hν heig n x) * hδ
  tr_comm n x y := by
    simp only [LinearMap.smul_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply, smul_eq_mul,
      map_mul, trw_comm]
  tr_markov n x := by
    simp only [LinearMap.smul_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply, smul_eq_mul,
      map_mul, repE_incl, repE_e, trw_markov hA hν v₀ (repE_loc hA hν heig x)]
    ring

/-! ## 7. The reversal is the adjoint -/

include hA in
/-- The generators are symmetric for the pairing `∑ₚ u(p) v(p)`. -/
theorem Eop_symm (ν ν' : V → K) (i : Fin n) (u v : Path A n → K) :
    ∑ p, u p * Eop ν ν' i v p = ∑ p, Eop ν ν' i u p * v p := by
  have hs (p q : Path A n) : Eop ν ν' i (Pi.single p 1) q = Eop ν ν' i (Pi.single q 1) p := by
    rw [Eop_apply, Eop_apply]
    by_cases hag : Agree i q p
    · have hag' : Agree i p q := fun t ht => (hag t ht).symm
      rw [hag' _ (pa_ne_pb i), hag' _ (pc_ne_pb i)]
      split_ifs with hac
      · have hac' : p.1 (pa i) = p.1 (pc i) := by rw [hag' _ (pa_ne_pb i), hag' _ (pc_ne_pb i)]; exact hac
        have h2 := sum_single_upd hA ν hac' q
        rw [hag' _ (pa_ne_pb i)] at h2
        rw [sum_single_upd hA ν hac, h2, if_pos hag, if_pos hag']; ring
      · rfl
    · have hag' : ¬ Agree i p q := fun h => hag fun t ht => (h t ht).symm
      split_ifs with h1 h2 h2
      · rw [sum_single_upd hA ν h1, sum_single_upd hA ν h2, if_neg hag, if_neg hag', mul_zero, mul_zero]
      · rw [sum_single_upd hA ν h1, if_neg hag, mul_zero]
      · rw [sum_single_upd hA ν h2, if_neg hag', mul_zero]
      · rfl
  simp only [apply_eq_sum (Eop ν ν' i) v, apply_eq_sum (Eop ν ν' i) u, mul_sum, sum_mul]
  rw [sum_comm]
  exact sum_congr rfl fun p _ => sum_congr rfl fun q _ => by rw [hs p q]; ring

section Positive

variable [StarRing K] [TrivialStar K]

/-- The reversal is the adjoint for the pairing `∑ₚ u(p) v(p)` in the path representation. -/
theorem repE_rev (x : TLFin K δ n) : ∀ u v : Path A n → K,
    ∑ p, u p * repE hA hν heig n (rev (star_trivial δ) x) v p = ∑ p, repE hA hν heig n x u p * v p := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; intro u v; rw [rev_e, repE_e]; exact Eop_symm hA ν ν' i u v
  | algebraMap r =>
    intro u v
    rw [rev_algebraMap, star_trivial, AlgHom.commutes]
    simp only [Module.algebraMap_end_apply, Pi.smul_apply, smul_eq_mul]
    exact sum_congr rfl fun p _ => by ring
  | add y z _ _ hy hz =>
    intro u v
    simp only [map_add, LinearMap.add_apply, Pi.add_apply, mul_add, add_mul, sum_add_distrib, hy, hz]
  | mul y z _ _ hy hz =>
    intro u v
    rw [rev_mul, map_mul, map_mul]
    simp only [Module.End.mul_apply]
    rw [hz, hy]

/-- **Positivity from a graph**: over an ordered commutative ring the trace of the path model is
positive. -/
theorem positive_pathTower [LinearOrder K] [IsStrictOrderedRing K] (v₀ : V) {ε : K} (hδ : δ * ε = 1) (hε : 0 ≤ ε)
    (n : ℕ) : Positive (pathTower hA hν heig v₀ hδ) (star_trivial δ) n := by
  intro x
  change 0 ≤ ε ^ (n + 1) * ν' v₀ ^ 2 * ∑ p, wt ν v₀ p * repE hA hν heig n (rev (star_trivial δ) x * x) _ p
  refine mul_nonneg (by positivity) (sum_nonneg fun p _ => mul_nonneg (wt_nonneg v₀ p) ?_)
  have h := repE_rev hA hν heig x (Pi.single p 1) (repE hA hν heig n x (Pi.single p 1))
  simp only [Pi.single_apply, ite_mul, one_mul, zero_mul, sum_ite_eq', mem_univ, if_true] at h
  rw [map_mul, Module.End.mul_apply, h]
  exact sum_nonneg fun q _ => mul_self_nonneg _

end Positive

end QOU.MathlibExt.TemperleyLiebPath
