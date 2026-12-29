import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

/-!
# The Iwahori–Hecke algebra `H₄(q)` in normal form

Front F8m (lead, 2026-12-01: *"formalise first: the corpus H₄ normal-form model"*). The corpus has
`QOU.Machinery.H3` (6-dimensional) and no `H₄`. This file adds the 24-dimensional normal-form model,
generated from the combinatorics of `S₄` by `computations/probes/mtower/f8m_gen_h4.py`. The tables
are emitted by that script, not hand-typed.

* Basis `T_w`, `w ∈ S₄`, in shortlex order of reduced words (`word`, `len`). Index `0` is `1`, and
  the `S₃` part (letters `0, 1` only) is the indices `{0, 1, 2, 4, 6, 9}`.
* `ms0`, `ms1`, `ms2`: right multiplication by `σᵢ`, `(v σ)_u = v_{us} + [ℓ(us) < ℓ(u)] h v_u`.
* `act v l`: right multiplication along a word. `wordMulNF u v = Σ_j v_j (u · T_{w_j})`, the product
  `u · v`.
* The model is a Hecke algebra: `quad` (`σᵢ² = h σᵢ + 1`), `braid01`, `braid12`, `far02`.
* Generic lemmas: `ms`, `act` and `wordMulNF` are linear. `act_eigen`: a right `q`-eigenvector of
  every `σᵢ` satisfies `u · T_w = q^{ℓ(w)} u`. `wordMulNF_eigen`: then `u · v = (Σ_j v_j q^{ℓ_j}) u`.

Over any commutative ring `R`; `h` is a parameter (`h = q − q⁻¹` in use).

No `sorry`, no `Coev`.
-/

set_option autoImplicit false

namespace QOU.Machinery.H4

variable {R : Type*} [CommRing R]

/-- Right action of `σ0`: `(v σ)_u = v_(u s) + [u s < u] h v_u`. -/
def ms0 (h : R) (v : Fin 24 → R) : Fin 24 → R :=
  ![v 1, v 0 + h * v 1, v 6, v 5, v 9, v 3 + h * v 5, v 2 + h * v 6, v 12, v 14, v 4 + h * v 9, v 15, v 17, v 7 + h * v 12, v 19, v 8 + h * v 14, v 10 + h * v 15, v 21, v 11 + h * v 17, v 22, v 13 + h * v 19, v 23, v 16 + h * v 21, v 18 + h * v 22, v 20 + h * v 23]

/-- Right action of `σ1`: `(v σ)_u = v_(u s) + [u s < u] h v_u`. -/
def ms1 (h : R) (v : Fin 24 → R) : Fin 24 → R :=
  ![v 2, v 4, v 0 + h * v 2, v 8, v 1 + h * v 4, v 11, v 9, v 13, v 3 + h * v 8, v 6 + h * v 9, v 16, v 5 + h * v 11, v 18, v 7 + h * v 13, v 17, v 20, v 10 + h * v 16, v 14 + h * v 17, v 12 + h * v 18, v 22, v 15 + h * v 20, v 23, v 19 + h * v 22, v 21 + h * v 23]

/-- Right action of `σ2`: `(v σ)_u = v_(u s) + [u s < u] h v_u`. -/
def ms2 (h : R) (v : Fin 24 → R) : Fin 24 → R :=
  ![v 3, v 5, v 7, v 0 + h * v 3, v 10, v 1 + h * v 5, v 12, v 2 + h * v 7, v 13, v 15, v 4 + h * v 10, v 16, v 6 + h * v 12, v 8 + h * v 13, v 19, v 9 + h * v 15, v 11 + h * v 16, v 21, v 20, v 14 + h * v 19, v 18 + h * v 20, v 17 + h * v 21, v 23, v 22 + h * v 23]

/-- The shortlex reduced word of each basis element. -/
def word : Fin 24 → List (Fin 3) := ![[], [0], [1], [2], [0, 1], [0, 2], [1, 0], [1, 2], [2, 1], [0, 1, 0], [0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 1], [2, 1, 0], [0, 1, 0, 2], [0, 1, 2, 1], [0, 2, 1, 0], [1, 0, 2, 1], [1, 2, 1, 0], [0, 1, 0, 2, 1], [0, 1, 2, 1, 0], [1, 0, 2, 1, 0], [0, 1, 0, 2, 1, 0]]

/-- Coxeter length. -/
def len : Fin 24 → ℕ := ![0, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 6]


/-- Right action of a generator. -/
def ms (h : R) : Fin 3 → (Fin 24 → R) → Fin 24 → R
  | 0 => ms0 h
  | 1 => ms1 h
  | 2 => ms2 h

/-- Right action along a word. -/
def act (h : R) (v : Fin 24 → R) : List (Fin 3) → Fin 24 → R
  | [] => v
  | i :: l => act h (ms h i v) l

/-- The product `u · v` in normal form. -/
def wordMulNF (h : R) (u v : Fin 24 → R) : Fin 24 → R := ∑ j, v j • act h u (word j)

variable (h : R)

theorem ms_add (i : Fin 3) (u v : Fin 24 → R) : ms h i (u + v) = ms h i u + ms h i v := by
  fin_cases i <;> funext k <;> fin_cases k <;> simp [ms, ms0, ms1, ms2] <;> ring

theorem ms_smul (i : Fin 3) (c : R) (v : Fin 24 → R) : ms h i (c • v) = c • ms h i v := by
  fin_cases i <;> funext k <;> fin_cases k <;> simp [ms, ms0, ms1, ms2] <;> ring

theorem ms_sub (i : Fin 3) (u v : Fin 24 → R) : ms h i (u - v) = ms h i u - ms h i v := by
  fin_cases i <;> funext k <;> fin_cases k <;> simp [ms, ms0, ms1, ms2] <;> ring

theorem act_add (l : List (Fin 3)) : ∀ u v : Fin 24 → R, act h (u + v) l = act h u l + act h v l := by
  induction l with
  | nil => intro u v; rfl
  | cons i l ih => intro u v; simp only [act]; rw [ms_add, ih]

theorem act_smul (l : List (Fin 3)) : ∀ (c : R) (v : Fin 24 → R), act h (c • v) l = c • act h v l := by
  induction l with
  | nil => intro c v; rfl
  | cons i l ih => intro c v; simp only [act]; rw [ms_smul, ih]

theorem act_sub (l : List (Fin 3)) : ∀ u v : Fin 24 → R, act h (u - v) l = act h u l - act h v l := by
  induction l with
  | nil => intro u v; rfl
  | cons i l ih => intro u v; simp only [act]; rw [ms_sub, ih]

theorem act_append (l₁ l₂ : List (Fin 3)) : ∀ v : Fin 24 → R,
    act h v (l₁ ++ l₂) = act h (act h v l₁) l₂ := by
  induction l₁ with
  | nil => intro v; rfl
  | cons i l ih => intro v; simp only [List.cons_append, act]; rw [ih]

theorem wordMulNF_sub_left (u u' v : Fin 24 → R) :
    wordMulNF h (u - u') v = wordMulNF h u v - wordMulNF h u' v := by
  unfold wordMulNF
  simp only [act_sub, smul_sub, Finset.sum_sub_distrib]

theorem wordMulNF_sub_right (u v v' : Fin 24 → R) :
    wordMulNF h u (v - v') = wordMulNF h u v - wordMulNF h u v' := by
  unfold wordMulNF
  simp only [Pi.sub_apply, sub_smul, Finset.sum_sub_distrib]

/-! ## The Hecke relations -/

theorem quad (i : Fin 3) (v : Fin 24 → R) : act h v [i, i] = h • act h v [i] + v := by
  fin_cases i <;> funext k <;> fin_cases k <;> simp [act, ms, ms0, ms1, ms2] <;> ring

theorem braid01 (v : Fin 24 → R) : act h v [0, 1, 0] = act h v [1, 0, 1] := by
  funext k; fin_cases k <;> simp [act, ms, ms0, ms1, ms2] <;> ring

theorem braid12 (v : Fin 24 → R) : act h v [1, 2, 1] = act h v [2, 1, 2] := by
  funext k; fin_cases k <;> simp [act, ms, ms0, ms1, ms2] <;> ring

theorem far02 (v : Fin 24 → R) : act h v [0, 2] = act h v [2, 0] := by
  funext k; fin_cases k <;> simp [act, ms, ms0, ms1, ms2] <;> ring

/-! ## Right eigenvectors -/

theorem act_eigen (q : R) (u : Fin 24 → R) (hu : ∀ i, ms h i u = q • u) :
    ∀ l : List (Fin 3), act h u l = q ^ l.length • u := by
  intro l
  induction l generalizing u with
  | nil => simp [act]
  | cons i l ih =>
    simp only [act, List.length_cons]
    rw [hu i, act_smul, ih u hu, smul_smul, pow_succ, mul_comm]

theorem word_length (j : Fin 24) : (word j).length = len j := by
  fin_cases j <;> rfl

/-- If `u` is a right `q`-eigenvector of every `σᵢ`, then `u · v = (Σ_j v_j q^{ℓ_j}) u`. -/
theorem wordMulNF_eigen (q : R) (u v : Fin 24 → R) (hu : ∀ i, ms h i u = q • u) :
    wordMulNF h u v = (∑ j, v j * q ^ len j) • u := by
  unfold wordMulNF
  rw [Finset.sum_smul]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [act_eigen h q u hu, word_length, smul_smul]

/-! ## Left multiplication

`ml0`, `ml1`, `ml2` are left multiplication by `σᵢ` on the basis, `(σ v)_u = v_{su} + [ℓ(su) < ℓ(u)] h v_u`.
They commute with the right actions (`ms_ml`), agree with them on the unit (`ml_e0`), and are the
model product with `σᵢ` on the left (`wordMulNF_ms_e0`). `wordMulNF_left_eigen`: a left `q`-eigenvector `v`
of every `σᵢ` satisfies `u · v = (Σ_k u_k q^{ℓ_k}) v`.
-/

/-- Left action of `σ0`: `(σ v)_u = v_(s u) + [s u < u] h v_u`. -/
def ml0 (h : R) (v : Fin 24 → R) : Fin 24 → R :=
  ![v 1, v 0 + h * v 1, v 4, v 5, v 2 + h * v 4, v 3 + h * v 5, v 9, v 10, v 11, v 6 + h * v 9, v 7 + h * v 10, v 8 + h * v 11, v 15, v 16, v 17, v 12 + h * v 15, v 13 + h * v 16, v 14 + h * v 17, v 20, v 21, v 18 + h * v 20, v 19 + h * v 21, v 23, v 22 + h * v 23]

/-- Left action of `σ1`: `(σ v)_u = v_(s u) + [s u < u] h v_u`. -/
def ml1 (h : R) (v : Fin 24 → R) : Fin 24 → R :=
  ![v 2, v 6, v 0 + h * v 2, v 7, v 9, v 12, v 1 + h * v 6, v 3 + h * v 7, v 13, v 4 + h * v 9, v 15, v 18, v 5 + h * v 12, v 8 + h * v 13, v 19, v 10 + h * v 15, v 20, v 22, v 11 + h * v 18, v 14 + h * v 19, v 16 + h * v 20, v 23, v 17 + h * v 22, v 21 + h * v 23]

/-- Left action of `σ2`: `(σ v)_u = v_(s u) + [s u < u] h v_u`. -/
def ml2 (h : R) (v : Fin 24 → R) : Fin 24 → R :=
  ![v 3, v 5, v 8, v 0 + h * v 3, v 11, v 1 + h * v 5, v 14, v 13, v 2 + h * v 8, v 17, v 16, v 4 + h * v 11, v 19, v 7 + h * v 13, v 6 + h * v 14, v 21, v 10 + h * v 16, v 9 + h * v 17, v 22, v 12 + h * v 19, v 23, v 15 + h * v 21, v 18 + h * v 22, v 20 + h * v 23]

/-- Left action of a generator. -/
def ml (h : R) : Fin 3 → (Fin 24 → R) → Fin 24 → R
  | 0 => ml0 h
  | 1 => ml1 h
  | 2 => ml2 h

/-- The unit `T_1`. -/
def e0 : Fin 24 → R := ![1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

theorem ml_add (i : Fin 3) (u v : Fin 24 → R) : ml h i (u + v) = ml h i u + ml h i v := by
  fin_cases i <;> funext k <;> fin_cases k <;> simp [ml, ml0, ml1, ml2] <;> ring

theorem ml_smul (i : Fin 3) (c : R) (v : Fin 24 → R) : ml h i (c • v) = c • ml h i v := by
  fin_cases i <;> funext k <;> fin_cases k <;> simp [ml, ml0, ml1, ml2] <;> ring

/-- Left and right multiplications commute (associativity on generators). -/
theorem ms_ml (i j : Fin 3) (v : Fin 24 → R) : ms h j (ml h i v) = ml h i (ms h j v) := by
  fin_cases i <;> fin_cases j <;> funext k <;> fin_cases k <;>
    simp [ml, ml0, ml1, ml2, ms, ms0, ms1, ms2] <;> ring

theorem ml_e0 (i : Fin 3) : ml h i (e0 : Fin 24 → R) = ms h i e0 := by
  fin_cases i <;> funext k <;> fin_cases k <;>
    simp [ml, ml0, ml1, ml2, ms, ms0, ms1, ms2, e0]

/-- `ml h i` as an additive map. -/
def mlHom (i : Fin 3) : (Fin 24 → R) →+ (Fin 24 → R) := AddMonoidHom.mk' (ml h i) (ml_add h i)

/-- `act h · l` as an additive map. -/
def actHom (l : List (Fin 3)) : (Fin 24 → R) →+ (Fin 24 → R) :=
  AddMonoidHom.mk' (fun v => act h v l) (fun u v => act_add h l u v)

theorem act_ml (i : Fin 3) (l : List (Fin 3)) :
    ∀ v : Fin 24 → R, act h (ml h i v) l = ml h i (act h v l) := by
  induction l with
  | nil => intro v; rfl
  | cons j l ih => intro v; simp only [act]; rw [ms_ml, ih]

set_option maxHeartbeats 2000000 in
theorem act_e0 (j : Fin 24) : act h (e0 : Fin 24 → R) (word j) = Pi.single j 1 := by
  fin_cases j <;> funext k <;> fin_cases k <;>
    simp [act, ms, ms0, ms1, ms2, e0, word]

theorem wordMulNF_e0 (v : Fin 24 → R) : wordMulNF h e0 v = v := by
  unfold wordMulNF
  simp_rw [act_e0]
  ext k
  simp [Finset.sum_apply, Pi.single_apply]

theorem wordMulNF_ml (i : Fin 3) (u v : Fin 24 → R) : wordMulNF h (ml h i u) v = ml h i (wordMulNF h u v) := by
  unfold wordMulNF
  simp_rw [act_ml, ← ml_smul]
  exact (map_sum (mlHom h i) _ _).symm

/-- **Left multiplication by `σᵢ` in the model is `ml`**: `σᵢ · v = ml h i v`. -/
theorem wordMulNF_ms_e0 (i : Fin 3) (v : Fin 24 → R) : wordMulNF h (ms h i e0) v = ml h i v := by
  rw [← ml_e0, wordMulNF_ml, wordMulNF_e0]

theorem wordMulNF_add_left (u u' v : Fin 24 → R) :
    wordMulNF h (u + u') v = wordMulNF h u v + wordMulNF h u' v := by
  unfold wordMulNF
  simp only [act_add, smul_add, Finset.sum_add_distrib]

theorem wordMulNF_smul_left (c : R) (u v : Fin 24 → R) : wordMulNF h (c • u) v = c • wordMulNF h u v := by
  unfold wordMulNF
  simp only [act_smul, smul_comm (v _) c, Finset.smul_sum]

/-- `wordMulNF h · v` as an additive map. -/
def mulLeftHom (v : Fin 24 → R) : (Fin 24 → R) →+ (Fin 24 → R) :=
  AddMonoidHom.mk' (fun u => wordMulNF h u v) (fun u u' => wordMulNF_add_left h u u' v)

theorem act_e0_cons (i : Fin 3) (l : List (Fin 3)) :
    act h (e0 : Fin 24 → R) (i :: l) = ml h i (act h e0 l) := by
  simp only [act]; rw [← ml_e0, act_ml]

/-- A left `q`-eigenvector absorbs every basis word: `T_w · v = q^{ℓ(w)} v`. -/
theorem wordMulNF_chain (q : R) (v : Fin 24 → R) (hv : ∀ i, ml h i v = q • v) :
    ∀ l : List (Fin 3), wordMulNF h (act h e0 l) v = q ^ l.length • v := by
  intro l
  induction l with
  | nil => simp [act, wordMulNF_e0]
  | cons i l ih =>
    rw [act_e0_cons, wordMulNF_ml, ih, ml_smul, hv, smul_smul, List.length_cons, pow_succ, mul_comm]

/-- If `v` is a left `q`-eigenvector of every `σᵢ`, then `u · v = (Σ_k u_k q^{ℓ_k}) v`. -/
theorem wordMulNF_left_eigen (q : R) (u v : Fin 24 → R) (hv : ∀ i, ml h i v = q • v) :
    wordMulNF h u v = (∑ k, u k * q ^ len k) • v := by
  have hu : u = ∑ k, u k • act h (e0 : Fin 24 → R) (word k) := by
    simp_rw [act_e0]
    ext j
    simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [hu]
  have := map_sum (mulLeftHom h v) (fun k => u k • act h (e0 : Fin 24 → R) (word k)) Finset.univ
  simp only [mulLeftHom, AddMonoidHom.mk'_apply] at this
  rw [this, Finset.sum_smul]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [wordMulNF_smul_left, wordMulNF_chain h q v hv, word_length, smul_smul]

end QOU.Machinery.H4
