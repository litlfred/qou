import Mathlib.Tactic


/-!
# The Hecke action on `V^{⊗n}` for `U_q(sl₂)` (the module half of quantum Schur–Weyl duality)

Used by `lem:feynman-eigenbasis-decomposition` (bean `qou-4r7w`).

`V = R²` with basis `e₀, e₁`, over any commutative ring `R`, with two scalars `q, qi`
(`qi` is the intended inverse of `q`; no relation between them is assumed). A vector of
`V^{⊗N}` is a coefficient function `f : (Fin N → Fin 2) → R`: `f w` is the coefficient of
the basis tensor `e_{w 0} ⊗ ⋯ ⊗ e_{w (N-1)}`.

The `R`-operator `Ř` on `V ⊗ V` is, on the basis,

* `Ř(e_a ⊗ e_a) = q · e_a ⊗ e_a`,
* `Ř(e₀ ⊗ e₁) = e₁ ⊗ e₀`,
* `Ř(e₁ ⊗ e₀) = (q·qi) · e₀ ⊗ e₁ + (q − qi) · e₁ ⊗ e₀`,

(for `q·qi = 1` this is Jimbo's `Ř = P ∘ R`). `Rc a b x y` is its matrix entry: the
coefficient of `e_a ⊗ e_b` in `Ř(e_x ⊗ e_y)`. `slotOp p r` is `Ř` placed on the tensor
slots `p, r`.

Operators are plain functions on coefficient vectors (`slotOp_add`, `slotOp_smul` record
that `Ř` is linear), so the module stays at stage `T2` (`[CommRing R]` only). What is
proved, for every number of strands:

* `slotOp_quadratic`, `slotOp_braid`, `slotOp_far_comm` (and `σop_quadratic`,
  `σop_braid`, `σop_comm` for `σ_i = Ř` on slots `i, i+1`): the Hecke relation
  `Ř² = (q − qi)Ř + q·qi`, the braid relation and far commutativity. These are exactly
  the defining relations of `H_m(q)` (`QOU.SchurWeyl.Hecke R q qi m`), so `σ_i ↦ Ř_{i,i+1}`
  defines its action on `V^{⊗(m+1)}`;
* `slotOp_preserves_weight`: each `σ_i` preserves the weight space `W_k` (tensors with
  exactly `k` factors `e₁`), whose basis has `C(N, k)` elements (`card_weightWords`);
* `σop_comm_Uq`, `σword_comm_Uq`: every `σ_i`, hence every word in the `σ_i`, commutes
  with the `U_q(sl₂)` generators acting through the coproduct
  `Δ K = K ⊗ K`, `Δ E = E ⊗ K + 1 ⊗ E`, `Δ F = F ⊗ 1 + K⁻¹ ⊗ F`
  (`K e₀ = q e₀`, `K e₁ = qi e₁`, `K⁻¹` the same with `q, qi` exchanged).

Not proved here (cited, Jimbo 1986): that for `q` not a root of unity the two images are
each other's full centralisers, and the resulting decomposition
`V^{⊗n} ≅ ⊕_{λ ⊢ n, ℓ(λ) ≤ 2} L_λ ⊗ S_λ`.
-/

set_option autoImplicit false

namespace QOU.QuantumSchurWeylSl2

open Finset Function

variable {R : Type*} [CommRing R] (q qi : R)

/-! ## The `R`-operator on `V ⊗ V` -/

/-- Entry of `Ř`: the coefficient of `e_a ⊗ e_b` in `Ř(e_x ⊗ e_y)`. -/
def Rc (a b x y : Fin 2) : R :=
  if a = x ∧ b = y ∧ a = b then q
  else if a = 1 ∧ b = 0 ∧ x = 0 ∧ y = 1 then 1
  else if a = 0 ∧ b = 1 ∧ x = 1 ∧ y = 0 then q * qi
  else if a = 1 ∧ b = 0 ∧ x = 1 ∧ y = 0 then q - qi
  else 0

/-- `Ř` only permutes the two letters: a nonzero entry has `(x, y) = (a, b)` or `(b, a)`. -/
theorem Rc_support {a b x y : Fin 2} (h : Rc q qi a b x y ≠ 0) :
    (x = a ∧ y = b) ∨ (x = b ∧ y = a) := by
  revert h; fin_cases a <;> fin_cases b <;> fin_cases x <;> fin_cases y <;> simp [Rc]

/-! ## Words and slot updates -/

variable {N : ℕ}

/-- Overwrite slots `p` and `r` of the word `w` with the letters `x`, `y`. -/
def set2 (w : Fin N → Fin 2) (p r : Fin N) (x y : Fin 2) : Fin N → Fin 2 :=
  update (update w p x) r y

section set2
variable {p r : Fin N} (w : Fin N → Fin 2) (x y z t : Fin 2)

theorem set2_p (hpr : p ≠ r) : set2 w p r x y p = x := by
  simp [set2, hpr]

theorem set2_r : set2 w p r x y r = y := by simp [set2]

theorem set2_other {l : Fin N} (hp : l ≠ p) (hr : l ≠ r) : set2 w p r x y l = w l := by
  simp [set2, hp, hr]

theorem set2_set2 : set2 (set2 w p r x y) p r z t = set2 w p r z t := by
  funext l; simp only [set2, update_apply]; split_ifs <;> rfl

theorem set2_self : set2 w p r (w p) (w r) = w := by
  funext l; simp only [set2, update_apply]; split_ifs with h1 h2 <;> subst_vars <;> rfl

end set2

/-! ## `Ř` on two slots of `V^{⊗N}` -/

/-- `Ř` acting on the tensor slots `p, r` of `V^{⊗N}`, in coefficients:
`(Ř_{pr} f)(w) = Σ_{x,y} Rc (w p) (w r) x y · f(w[p ↦ x, r ↦ y])`. -/
def slotOp (p r : Fin N) (f : (Fin N → Fin 2) → R) : (Fin N → Fin 2) → R :=
  fun w => ∑ x, ∑ y, Rc q qi (w p) (w r) x y * f (set2 w p r x y)

theorem slotOp_apply (p r : Fin N) (f : (Fin N → Fin 2) → R) (w : Fin N → Fin 2) :
    slotOp q qi p r f w = ∑ x, ∑ y, Rc q qi (w p) (w r) x y * f (set2 w p r x y) := rfl

/-- `Ř_{pr}` is additive. -/
theorem slotOp_add (p r : Fin N) (f g : (Fin N → Fin 2) → R) :
    slotOp q qi p r (f + g) = slotOp q qi p r f + slotOp q qi p r g := by
  funext w; simp only [slotOp_apply, Pi.add_apply, mul_add, sum_add_distrib]

/-- `Ř_{pr}` is `R`-homogeneous. -/
theorem slotOp_smul (p r : Fin N) (c : R) (f : (Fin N → Fin 2) → R) :
    slotOp q qi p r (c • f) = c • slotOp q qi p r f := by
  funext w; simp only [slotOp_apply, Pi.smul_apply, smul_eq_mul, mul_sum]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

/-! ### The Hecke (quadratic) relation -/

/-- The quadratic relation on `V ⊗ V`, entrywise: a finite computation over the 4 basis
tensors. -/
theorem quadratic_local (g : Fin 2 → Fin 2 → R) (a b : Fin 2) :
    ∑ x, ∑ y, Rc q qi a b x y * ∑ z, ∑ t, Rc q qi x y z t * g z t
      = (q - qi) * ∑ x, ∑ y, Rc q qi a b x y * g x y + q * qi * g a b := by
  fin_cases a <;> fin_cases b <;> simp [Fin.sum_univ_two, Rc] <;> ring

/-- **Hecke relation** on `V^{⊗N}`: `Ř_{pr}² = (q − qi) Ř_{pr} + q·qi`. -/
theorem slotOp_quadratic {p r : Fin N} (hpr : p ≠ r) (f : (Fin N → Fin 2) → R) :
    slotOp q qi p r (slotOp q qi p r f)
      = (q - qi) • slotOp q qi p r f + (q * qi) • f := by
  funext w
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, slotOp_apply,
    set2_p _ _ _ hpr, set2_r, set2_set2]
  have h := quadratic_local q qi (fun x y => f (set2 w p r x y)) (w p) (w r)
  simp only [set2_self] at h
  exact h

/-! ### The braid relation -/

/-- The braid relation on `V ⊗ V ⊗ V`, entrywise: a finite computation over the 8 basis
tensors. `g u v t` stands for the coefficient at the word with letters `u, v, t` in the
three slots. -/
theorem braid_local (g : Fin 2 → Fin 2 → Fin 2 → R) (a b c : Fin 2) :
    ∑ x, ∑ y, Rc q qi a b x y * ∑ z, ∑ t, Rc q qi y c z t *
        ∑ u, ∑ v, Rc q qi x z u v * g u v t
      = ∑ x, ∑ y, Rc q qi b c x y * ∑ z, ∑ t, Rc q qi a x z t *
        ∑ u, ∑ v, Rc q qi t y u v * g z u v := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [Fin.sum_univ_two, Rc] <;> ring

/-- Overwrite three distinct slots. -/
def set3 (w : Fin N → Fin 2) (p r s : Fin N) (a b c : Fin 2) : Fin N → Fin 2 :=
  update (update (update w p a) r b) s c

section set3
variable {p r s : Fin N} (hpr : p ≠ r) (hps : p ≠ s) (hrs : r ≠ s)
  (w : Fin N → Fin 2) (x y z t u v : Fin 2)
include hpr hps hrs

theorem set2_set2_set2_left :
    set2 (set2 (set2 w p r x y) r s z t) p r u v = set3 w p r s u v t := by
  funext l; simp only [set2, set3, update_apply]
  split_ifs <;> subst_vars <;> simp_all

theorem set2_set2_set2_right :
    set2 (set2 (set2 w r s x y) p r z t) r s u v = set3 w p r s z u v := by
  funext l; simp only [set2, set3, update_apply]
  split_ifs <;> subst_vars <;> simp_all

end set3

/-- **Braid relation** on `V^{⊗N}`: for three distinct slots `p, r, s`,
`Ř_{pr} Ř_{rs} Ř_{pr} = Ř_{rs} Ř_{pr} Ř_{rs}`. -/
theorem slotOp_braid {p r s : Fin N} (hpr : p ≠ r) (hps : p ≠ s) (hrs : r ≠ s)
    (f : (Fin N → Fin 2) → R) :
    slotOp q qi p r (slotOp q qi r s (slotOp q qi p r f))
      = slotOp q qi r s (slotOp q qi p r (slotOp q qi r s f)) := by
  funext w
  simp only [slotOp_apply, set2_p _ _ _ hpr, set2_p _ _ _ hrs,
    set2_r, set2_other _ _ _ hps.symm hrs.symm, set2_other _ _ _ hpr hps,
    set2_set2_set2_left hpr hps hrs, set2_set2_set2_right hpr hps hrs]
  exact braid_local q qi (fun u v t => f (set3 w p r s u v t)) (w p) (w r) (w s)

/-! ### Far commutativity -/

/-- **Far commutativity**: `Ř` on two disjoint pairs of slots commute. -/
theorem slotOp_far_comm {p r s t : Fin N} (hpr : p ≠ r) (hst : s ≠ t)
    (hps : p ≠ s) (hpt : p ≠ t) (hrs : r ≠ s) (hrt : r ≠ t) (f : (Fin N → Fin 2) → R) :
    slotOp q qi p r (slotOp q qi s t f) = slotOp q qi s t (slotOp q qi p r f) := by
  funext w
  have hw : ∀ x y z u, set2 (set2 w s t z u) p r x y = set2 (set2 w p r x y) s t z u := by
    intro x y z u
    funext l; simp only [set2, update_apply]
    split_ifs <;> subst_vars <;> simp_all
  simp only [slotOp_apply, set2_other _ _ _ hps hpt,
    set2_other _ _ _ hrs hrt, set2_other _ _ _ hps.symm hrs.symm,
    set2_other _ _ _ hpt.symm hrt.symm, hw, Fin.sum_univ_two]
  ring

/-! ## The Hecke relations for `σ_i` on `V^{⊗(m+1)}` -/

/-- `σ_i = Ř` on slots `i, i+1` of `V^{⊗(m+1)}`. -/
def σop {m : ℕ} (i : Fin m) (f : (Fin (m + 1) → Fin 2) → R) : (Fin (m + 1) → Fin 2) → R :=
  slotOp q qi i.castSucc i.succ f

/-- `σ_i² = (q − qi) σ_i + q·qi`. -/
theorem σop_quadratic {m : ℕ} (i : Fin m) (f : (Fin (m + 1) → Fin 2) → R) :
    σop q qi i (σop q qi i f) = (q - qi) • σop q qi i f + (q * qi) • f :=
  slotOp_quadratic q qi (Fin.castSucc_lt_succ (i := i)).ne f

/-- `σ_i σ_{i+1} σ_i = σ_{i+1} σ_i σ_{i+1}`. -/
theorem σop_braid {m : ℕ} (i : Fin m) (hi : (i : ℕ) + 1 < m) (f : (Fin (m + 1) → Fin 2) → R) :
    σop q qi i (σop q qi ⟨(i : ℕ) + 1, hi⟩ (σop q qi i f))
      = σop q qi ⟨(i : ℕ) + 1, hi⟩ (σop q qi i (σop q qi ⟨(i : ℕ) + 1, hi⟩ f)) := by
  have e : (⟨(i : ℕ) + 1, hi⟩ : Fin m).castSucc = i.succ := by ext; simp
  unfold σop; rw [e]
  refine slotOp_braid q qi (Fin.castSucc_lt_succ (i := i)).ne ?_ ?_ f
  all_goals
    intro h; have := congrArg Fin.val h; simp at this
  omega

/-- `σ_i σ_j = σ_j σ_i` for `|i − j| ≥ 2`. -/
theorem σop_comm {m : ℕ} (i j : Fin m) (h : (j : ℕ) + 2 ≤ (i : ℕ))
    (f : (Fin (m + 1) → Fin 2) → R) :
    σop q qi i (σop q qi j f) = σop q qi j (σop q qi i f) := by
  unfold σop
  refine slotOp_far_comm q qi (Fin.castSucc_lt_succ (i := i)).ne (Fin.castSucc_lt_succ (i := j)).ne
    ?_ ?_ ?_ ?_ f <;> intro e <;> have := congrArg Fin.val e <;> simp at this <;> omega

/-- A word `σ_{i₁} ⋯ σ_{i_k}` in the generators, acting on `V^{⊗(m+1)}`. -/
def σword {m : ℕ} (l : List (Fin m)) (f : (Fin (m + 1) → Fin 2) → R) :
    (Fin (m + 1) → Fin 2) → R :=
  l.foldr (fun i g => σop q qi i g) f

/-- An operator commuting with every `σ_i` commutes with every word in the `σ_i`. -/
theorem σword_comm {m : ℕ}
    (T : ((Fin (m + 1) → Fin 2) → R) → ((Fin (m + 1) → Fin 2) → R))
    (hT : ∀ i f, σop q qi i (T f) = T (σop q qi i f)) (l : List (Fin m))
    (f : (Fin (m + 1) → Fin 2) → R) :
    σword q qi l (T f) = T (σword q qi l f) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
      change σop q qi i (σword q qi l (T f)) = T (σop q qi i (σword q qi l f))
      rw [ih, hT]

/-! ## Weight spaces

The weight of a basis word is its number of letters `1`. A coefficient function lies in
the weight space `W_k` when it vanishes off the words of weight `k`. -/

/-- Number of letters `1` in a word. -/
def weight (w : Fin N → Fin 2) : ℕ := ∑ l, (w l : ℕ)

/-- `f` lies in the weight space `W_k = span{e_w : weight w = k}`. -/
def InWeight (k : ℕ) (f : (Fin N → Fin 2) → R) : Prop := ∀ w, weight w ≠ k → f w = 0

theorem weight_update (w : Fin N → Fin 2) (p : Fin N) (x : Fin 2) :
    weight (update w p x) + (w p : ℕ) = weight w + (x : ℕ) := by
  unfold weight
  rw [← add_sum_erase _ _ (mem_univ p), ← add_sum_erase _ (fun l => (w l : ℕ)) (mem_univ p)]
  have h : ∑ l ∈ univ.erase p, ((update w p x l : Fin 2) : ℕ) = ∑ l ∈ univ.erase p, (w l : ℕ) :=
    sum_congr rfl fun l hl => by rw [update_of_ne (ne_of_mem_erase hl)]
  rw [h, update_self]; ring

theorem weight_swap {p r : Fin N} (hpr : p ≠ r) (w : Fin N → Fin 2) :
    weight (set2 w p r (w r) (w p)) = weight w := by
  have h1 := weight_update w p (w r)
  have h2 := weight_update (update w p (w r)) r (w p)
  rw [update_of_ne hpr.symm] at h2
  unfold set2; omega

/-- **`Ř` preserves every weight space**: if `f ∈ W_k` then `Ř_{pr} f ∈ W_k`. -/
theorem slotOp_preserves_weight {p r : Fin N} (hpr : p ≠ r) {k : ℕ}
    {f : (Fin N → Fin 2) → R} (hf : InWeight k f) : InWeight k (slotOp q qi p r f) := by
  intro w hw
  rw [slotOp_apply]
  refine sum_eq_zero fun x _ => sum_eq_zero fun y _ => ?_
  by_cases hR : Rc q qi (w p) (w r) x y = 0
  · rw [hR, zero_mul]
  · rcases Rc_support q qi hR with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · rw [set2_self, hf w hw, mul_zero]
    · rw [hf _ (by rwa [weight_swap hpr]), mul_zero]

/-- The basis of `W_k` has `C(N, k)` elements. -/
theorem card_weightWords (N k : ℕ) :
    (univ.filter (fun w : Fin N → Fin 2 => weight w = k)).card = N.choose k := by
  have hw1 : ∀ w : Fin N → Fin 2, weight w = (univ.filter (fun l => w l = 1)).card := by
    intro w; unfold weight
    rw [card_eq_sum_ones, sum_filter]
    refine sum_congr rfl fun l _ => ?_
    rcases Fin.exists_fin_two.1 ⟨w l, rfl⟩ with h | h <;> simp [h]
  rw [← card_fin N, ← card_powersetCard k (univ : Finset (Fin N)), card_fin]
  refine card_nbij' (fun w => univ.filter (fun l => w l = 1))
    (fun S l => if l ∈ S then 1 else 0) ?_ ?_ ?_ ?_
  · intro w hw
    rw [mem_coe, mem_filter] at hw
    rw [mem_coe, mem_powersetCard]
    exact ⟨subset_univ _, by rw [← hw.2, hw1 w]⟩
  · intro S hS
    rw [mem_coe, mem_powersetCard] at hS
    rw [mem_coe, mem_filter]
    refine ⟨mem_univ _, ?_⟩
    rw [hw1, ← hS.2]
    congr 1; ext l; by_cases h : l ∈ S <;> simp [h]
  · intro w _
    funext l
    rcases Fin.exists_fin_two.1 ⟨w l, rfl⟩ with h | h <;> simp [h]
  · intro S _
    ext l; by_cases h : l ∈ S <;> simp [h]

/-! ## `U_q(sl₂)` acting through the coproduct, and commutation with `Ř` -/

/-- Products of a letter function over a slot set containing both or neither of `p, r` are
unchanged by any update that `Ř` can produce. -/
theorem prod_set2_of_Rc (φ : Fin 2 → R) {p r : Fin N} (hpr : p ≠ r) (S : Finset (Fin N))
    (hS : p ∈ S ↔ r ∈ S) (w : Fin N → Fin 2) {x y : Fin 2}
    (hR : Rc q qi (w p) (w r) x y ≠ 0) :
    ∏ l ∈ S, φ (set2 w p r x y l) = ∏ l ∈ S, φ (w l) := by
  rcases Rc_support q qi hR with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [set2_self]
  · refine prod_nbij' (Equiv.swap p r) (Equiv.swap p r) ?_ ?_ ?_ ?_ ?_
    · intro l hl
      rcases eq_or_ne l p with rfl | h1
      · rw [Equiv.swap_apply_left]; exact hS.1 hl
      rcases eq_or_ne l r with rfl | h2
      · rw [Equiv.swap_apply_right]; exact hS.2 hl
      rwa [Equiv.swap_apply_of_ne_of_ne h1 h2]
    · intro l hl
      rcases eq_or_ne l p with rfl | h1
      · rw [Equiv.swap_apply_left]; exact hS.1 hl
      rcases eq_or_ne l r with rfl | h2
      · rw [Equiv.swap_apply_right]; exact hS.2 hl
      rwa [Equiv.swap_apply_of_ne_of_ne h1 h2]
    · intro l _; simp
    · intro l _; simp
    · intro l _
      rcases eq_or_ne l p with rfl | h1
      · rw [Equiv.swap_apply_left, set2_p _ _ _ hpr]
      rcases eq_or_ne l r with rfl | h2
      · rw [Equiv.swap_apply_right, set2_r]
      rw [Equiv.swap_apply_of_ne_of_ne h1 h2, set2_other _ _ _ h1 h2]

/-- One term of a coproduct-type operator: the one-slot operator `X` (matrix entry
`X a x` = coefficient of `e_a` in `X e_x`) on slot `j`, and the diagonal letter weight `φ`
on the slots `S`. -/
def termAt (X : Fin 2 → Fin 2 → R) (φ : Fin 2 → R) (S : Finset (Fin N)) (j : Fin N)
    (f : (Fin N → Fin 2) → R) (w : Fin N → Fin 2) : R :=
  (∏ l ∈ S, φ (w l)) * ∑ x, X (w j) x * f (update w j x)

theorem termAt_add (X : Fin 2 → Fin 2 → R) (φ : Fin 2 → R) (S : Finset (Fin N)) (j : Fin N)
    (f g : (Fin N → Fin 2) → R) (w : Fin N → Fin 2) :
    termAt X φ S j (f + g) w = termAt X φ S j f w + termAt X φ S j g w := by
  simp only [termAt, Pi.add_apply, mul_add, sum_add_distrib]

theorem termAt_smul (X : Fin 2 → Fin 2 → R) (φ : Fin 2 → R) (S : Finset (Fin N)) (j : Fin N)
    (c : R) (f : (Fin N → Fin 2) → R) (w : Fin N → Fin 2) :
    termAt X φ S j (c • f) w = c * termAt X φ S j f w := by
  simp only [termAt, Pi.smul_apply, smul_eq_mul, mul_sum]
  exact sum_congr rfl fun _ _ => by ring

/-- `Σ_j φ^{⊗(l<j)} ⊗ X_j ⊗ 1`: the iterated coproduct of `Δ X = X ⊗ 1 + φ ⊗ X`. -/
def prefixOp (X : Fin 2 → Fin 2 → R) (φ : Fin 2 → R) (f : (Fin N → Fin 2) → R) :
    (Fin N → Fin 2) → R :=
  fun w => ∑ j, termAt X φ (univ.filter (· < j)) j f w

/-- `Σ_j 1 ⊗ X_j ⊗ φ^{⊗(l>j)}`: the iterated coproduct of `Δ X = X ⊗ φ + 1 ⊗ X`. -/
def suffixOp (X : Fin 2 → Fin 2 → R) (φ : Fin 2 → R) (f : (Fin N → Fin 2) → R) :
    (Fin N → Fin 2) → R :=
  fun w => ∑ j, termAt X φ (univ.filter (j < ·)) j f w

/-- A term on a slot `j` away from `p, r` commutes with `Ř_{pr}` (its weight set must
contain both or neither of `p, r`). -/
theorem far_term_comm (X : Fin 2 → Fin 2 → R) (φ : Fin 2 → R) {p r j : Fin N} (hpr : p ≠ r)
    (hjp : j ≠ p) (hjr : j ≠ r) (S : Finset (Fin N)) (hS : p ∈ S ↔ r ∈ S)
    (f : (Fin N → Fin 2) → R) (w : Fin N → Fin 2) :
    ∑ x, ∑ y, Rc q qi (w p) (w r) x y * termAt X φ S j f (set2 w p r x y)
      = termAt X φ S j (slotOp q qi p r f) w := by
  have hc : ∀ x y z, update (set2 w p r x y) j z = set2 (update w j z) p r x y := by
    intro x y z; funext l; simp only [set2, update_apply]
    split_ifs <;> subst_vars <;> simp_all
  simp only [termAt, slotOp_apply, set2_other _ _ _ hjp hjr, update_of_ne hjp.symm,
    update_of_ne hjr.symm, hc, mul_sum]
  have h2 : ∀ x y z, Rc q qi (w p) (w r) x y * ((∏ l ∈ S, φ (set2 w p r x y l)) *
      (X (w j) z * f (set2 (update w j z) p r x y)))
      = Rc q qi (w p) (w r) x y * (∏ l ∈ S, φ (w l)) *
      (X (w j) z * f (set2 (update w j z) p r x y)) := by
    intro x y z
    by_cases hR : Rc q qi (w p) (w r) x y = 0
    · rw [hR]; ring
    · rw [prod_set2_of_Rc q qi φ hpr S hS w hR]; ring
  simp only [h2, Fin.sum_univ_two]
  ring

section updates
variable {p r : Fin N} (hpr : p ≠ r) (w : Fin N → Fin 2) (x y z : Fin 2)
include hpr

theorem update_set2_p : update (set2 w p r x y) p z = set2 w p r z y := by
  funext l; simp only [set2, update_apply]; split_ifs <;> subst_vars <;> simp_all

theorem update_set2_r : update (set2 w p r x y) r z = set2 w p r x z := by
  funext l; simp only [set2, update_apply]; split_ifs <;> subst_vars <;> simp_all

theorem set2_update_p : set2 (update w p z) p r x y = set2 w p r x y := by
  funext l; simp only [set2, update_apply]; split_ifs <;> subst_vars <;> simp_all

theorem set2_update_r : set2 (update w r z) p r x y = set2 w p r x y := by
  funext l; simp only [set2, update_apply]; split_ifs <;> subst_vars <;> simp_all

end updates

/-- Products over slots away from `p, r` do not see `Ř_{pr}`'s update. -/
theorem prod_set2_away (φ : Fin 2 → R) {p r : Fin N} (S : Finset (Fin N)) (hp : p ∉ S)
    (hr : r ∉ S) (w : Fin N → Fin 2) (x y : Fin 2) :
    ∏ l ∈ S, φ (set2 w p r x y l) = ∏ l ∈ S, φ (w l) :=
  prod_congr rfl fun l hl =>
    by rw [set2_other _ _ _ (by rintro rfl; exact hp hl) (by rintro rfl; exact hr hl)]

/-- Split `Σ_j G j` as `G p + (G r + Σ_{j ≠ p, r} G j)`. -/
theorem sum_split2 {M : Type*} [AddCommMonoid M] {p r : Fin N} (hpr : p ≠ r) (G : Fin N → M) :
    ∑ j, G j = G p + (G r + ∑ j ∈ (univ.erase p).erase r, G j) := by
  rw [add_sum_erase _ _ (mem_erase.2 ⟨hpr.symm, mem_univ r⟩), add_sum_erase _ _ (mem_univ p)]

/-- The two terms of a prefix-type coproduct on the slots `p, r = p + 1` together commute
with `Ř_{pr}`, given the two-slot identity. -/
theorem prefix_pair (X : Fin 2 → Fin 2 → R) (φ : Fin 2 → R) {p r : Fin N}
    (hr : (r : ℕ) = p + 1)
    (hloc : ∀ (g : Fin 2 → Fin 2 → R) (a b : Fin 2),
      ∑ x, ∑ y, Rc q qi a b x y * (∑ z, X x z * g z y + φ x * ∑ z, X y z * g x z)
        = ∑ z, X a z * ∑ x, ∑ y, Rc q qi z b x y * g x y
          + φ a * ∑ z, X b z * ∑ x, ∑ y, Rc q qi a z x y * g x y)
    (f : (Fin N → Fin 2) → R) (w : Fin N → Fin 2) :
    ∑ x, ∑ y, Rc q qi (w p) (w r) x y *
        termAt X φ (univ.filter (· < p)) p f (set2 w p r x y)
      + ∑ x, ∑ y, Rc q qi (w p) (w r) x y *
        termAt X φ (univ.filter (· < r)) r f (set2 w p r x y)
      = termAt X φ (univ.filter (· < p)) p (slotOp q qi p r f) w
        + termAt X φ (univ.filter (· < r)) r (slotOp q qi p r f) w := by
  have hpr : p ≠ r := fun h => by rw [h] at hr; omega
  have hS : univ.filter (· < r) = insert p (univ.filter (· < p)) := by
    ext l; simp only [mem_filter, mem_univ, true_and, mem_insert, Fin.lt_def, hr, Fin.ext_iff]
    omega
  have hpS : p ∉ univ.filter (· < p) := by simp
  have hrS : r ∉ univ.filter (· < p) := by
    simp only [mem_filter, mem_univ, true_and, Fin.lt_def, hr, not_lt]; omega
  set P := ∏ l ∈ univ.filter (· < p), φ (w l)
  have hP : ∀ x y, ∏ l ∈ univ.filter (· < p), φ (set2 w p r x y l) = P :=
    fun x y => prod_set2_away φ _ hpS hrS w x y
  simp only [termAt, hS, prod_insert hpS, hP, set2_p _ _ _ hpr, set2_r,
    update_set2_p hpr, update_set2_r hpr, slotOp_apply, update_self,
    update_of_ne hpr, update_of_ne hpr.symm, set2_update_p hpr, set2_update_r hpr]
  have h := hloc (fun x y => f (set2 w p r x y)) (w p) (w r)
  simp only [Fin.sum_univ_two] at h ⊢
  linear_combination P * h

/-- **Prefix-type coproduct operators commute with `Ř` on adjacent slots**, given the
two-slot identity `hloc` (the statement that `Δ X = X ⊗ 1 + φ ⊗ X` commutes with `Ř` on
`V ⊗ V`). -/
theorem slotOp_comm_prefixOp (X : Fin 2 → Fin 2 → R) (φ : Fin 2 → R) {p r : Fin N}
    (hr : (r : ℕ) = p + 1)
    (hloc : ∀ (g : Fin 2 → Fin 2 → R) (a b : Fin 2),
      ∑ x, ∑ y, Rc q qi a b x y * (∑ z, X x z * g z y + φ x * ∑ z, X y z * g x z)
        = ∑ z, X a z * ∑ x, ∑ y, Rc q qi z b x y * g x y
          + φ a * ∑ z, X b z * ∑ x, ∑ y, Rc q qi a z x y * g x y)
    (f : (Fin N → Fin 2) → R) :
    slotOp q qi p r (prefixOp X φ f) = prefixOp X φ (slotOp q qi p r f) := by
  have hpr : p ≠ r := fun h => by rw [h] at hr; omega
  funext w
  change ∑ x, ∑ y, Rc q qi (w p) (w r) x y *
      ∑ j, termAt X φ (univ.filter (· < j)) j f (set2 w p r x y)
    = ∑ j, termAt X φ (univ.filter (· < j)) j (slotOp q qi p r f) w
  have hL : ∑ x, ∑ y, Rc q qi (w p) (w r) x y *
      ∑ j, termAt X φ (univ.filter (· < j)) j f (set2 w p r x y)
      = ∑ j, ∑ x, ∑ y, Rc q qi (w p) (w r) x y *
          termAt X φ (univ.filter (· < j)) j f (set2 w p r x y) := by
    simp only [mul_sum]
    exact (sum_congr rfl fun _ _ => sum_comm).trans sum_comm
  rw [hL, sum_split2 hpr, sum_split2 hpr]
  have hrest : ∑ j ∈ (univ.erase p).erase r, ∑ x, ∑ y, Rc q qi (w p) (w r) x y *
          termAt X φ (univ.filter (· < j)) j f (set2 w p r x y)
      = ∑ j ∈ (univ.erase p).erase r,
          termAt X φ (univ.filter (· < j)) j (slotOp q qi p r f) w := by
    refine sum_congr rfl fun j hj => ?_
    have hjr := ne_of_mem_erase hj
    have hjp := ne_of_mem_erase (mem_of_mem_erase hj)
    refine far_term_comm q qi X φ hpr hjp hjr _ ?_ f w
    simp only [mem_filter, mem_univ, true_and, Fin.lt_def, hr]
    have h1 : (j : ℕ) ≠ p := fun h => hjp (Fin.ext h)
    have h2 : (j : ℕ) ≠ r := fun h => hjr (Fin.ext h)
    omega
  have hpair := prefix_pair q qi X φ hr hloc f w
  rw [← add_assoc, ← add_assoc, hpair, hrest]

/-- The two terms of a suffix-type coproduct on the slots `p, r = p + 1` together commute
with `Ř_{pr}`, given the two-slot identity. -/
theorem suffix_pair (X : Fin 2 → Fin 2 → R) (φ : Fin 2 → R) {p r : Fin N}
    (hr : (r : ℕ) = p + 1)
    (hloc : ∀ (g : Fin 2 → Fin 2 → R) (a b : Fin 2),
      ∑ x, ∑ y, Rc q qi a b x y * (φ y * ∑ z, X x z * g z y + ∑ z, X y z * g x z)
        = φ b * ∑ z, X a z * ∑ x, ∑ y, Rc q qi z b x y * g x y
          + ∑ z, X b z * ∑ x, ∑ y, Rc q qi a z x y * g x y)
    (f : (Fin N → Fin 2) → R) (w : Fin N → Fin 2) :
    ∑ x, ∑ y, Rc q qi (w p) (w r) x y *
        termAt X φ (univ.filter (p < ·)) p f (set2 w p r x y)
      + ∑ x, ∑ y, Rc q qi (w p) (w r) x y *
        termAt X φ (univ.filter (r < ·)) r f (set2 w p r x y)
      = termAt X φ (univ.filter (p < ·)) p (slotOp q qi p r f) w
        + termAt X φ (univ.filter (r < ·)) r (slotOp q qi p r f) w := by
  have hpr : p ≠ r := fun h => by rw [h] at hr; omega
  have hS : univ.filter (p < ·) = insert r (univ.filter (r < ·)) := by
    ext l; simp only [mem_filter, mem_univ, true_and, mem_insert, Fin.lt_def, hr, Fin.ext_iff]
    omega
  have hrS : r ∉ univ.filter (r < ·) := by simp
  have hpS : p ∉ univ.filter (r < ·) := by
    simp only [mem_filter, mem_univ, true_and, Fin.lt_def, hr, not_lt]; omega
  set Q := ∏ l ∈ univ.filter (r < ·), φ (w l)
  have hQ : ∀ x y, ∏ l ∈ univ.filter (r < ·), φ (set2 w p r x y l) = Q :=
    fun x y => prod_set2_away φ _ hpS hrS w x y
  simp only [termAt, hS, prod_insert hrS, hQ, set2_p _ _ _ hpr, set2_r,
    update_set2_p hpr, update_set2_r hpr, slotOp_apply, update_self,
    update_of_ne hpr, update_of_ne hpr.symm, set2_update_p hpr, set2_update_r hpr]
  have h := hloc (fun x y => f (set2 w p r x y)) (w p) (w r)
  simp only [Fin.sum_univ_two] at h ⊢
  linear_combination Q * h

/-- **Suffix-type coproduct operators commute with `Ř` on adjacent slots**, given the
two-slot identity `hloc` (the statement that `Δ X = X ⊗ φ + 1 ⊗ X` commutes with `Ř` on
`V ⊗ V`). -/
theorem slotOp_comm_suffixOp (X : Fin 2 → Fin 2 → R) (φ : Fin 2 → R) {p r : Fin N}
    (hr : (r : ℕ) = p + 1)
    (hloc : ∀ (g : Fin 2 → Fin 2 → R) (a b : Fin 2),
      ∑ x, ∑ y, Rc q qi a b x y * (φ y * ∑ z, X x z * g z y + ∑ z, X y z * g x z)
        = φ b * ∑ z, X a z * ∑ x, ∑ y, Rc q qi z b x y * g x y
          + ∑ z, X b z * ∑ x, ∑ y, Rc q qi a z x y * g x y)
    (f : (Fin N → Fin 2) → R) :
    slotOp q qi p r (suffixOp X φ f) = suffixOp X φ (slotOp q qi p r f) := by
  have hpr : p ≠ r := fun h => by rw [h] at hr; omega
  funext w
  change ∑ x, ∑ y, Rc q qi (w p) (w r) x y *
      ∑ j, termAt X φ (univ.filter (j < ·)) j f (set2 w p r x y)
    = ∑ j, termAt X φ (univ.filter (j < ·)) j (slotOp q qi p r f) w
  have hL : ∑ x, ∑ y, Rc q qi (w p) (w r) x y *
      ∑ j, termAt X φ (univ.filter (j < ·)) j f (set2 w p r x y)
      = ∑ j, ∑ x, ∑ y, Rc q qi (w p) (w r) x y *
          termAt X φ (univ.filter (j < ·)) j f (set2 w p r x y) := by
    simp only [mul_sum]
    exact (sum_congr rfl fun _ _ => sum_comm).trans sum_comm
  rw [hL, sum_split2 hpr, sum_split2 hpr]
  have hrest : ∑ j ∈ (univ.erase p).erase r, ∑ x, ∑ y, Rc q qi (w p) (w r) x y *
          termAt X φ (univ.filter (j < ·)) j f (set2 w p r x y)
      = ∑ j ∈ (univ.erase p).erase r,
          termAt X φ (univ.filter (j < ·)) j (slotOp q qi p r f) w := by
    refine sum_congr rfl fun j hj => ?_
    have hjr := ne_of_mem_erase hj
    have hjp := ne_of_mem_erase (mem_of_mem_erase hj)
    refine far_term_comm q qi X φ hpr hjp hjr _ ?_ f w
    simp only [mem_filter, mem_univ, true_and, Fin.lt_def, hr]
    have h1 : (j : ℕ) ≠ p := fun h => hjp (Fin.ext h)
    have h2 : (j : ℕ) ≠ r := fun h => hjr (Fin.ext h)
    omega
  have hpair := suffix_pair q qi X φ hr hloc f w
  rw [← add_assoc, ← add_assoc, hpair, hrest]

/-! ### The generators `K`, `E`, `F` -/

/-- `K` on `V`: `K e₀ = q e₀`, `K e₁ = qi e₁`. -/
def kq (a : Fin 2) : R := if a = 0 then q else qi

/-- `K⁻¹` on `V`: `K⁻¹ e₀ = qi e₀`, `K⁻¹ e₁ = q e₁`. -/
def kqi (a : Fin 2) : R := if a = 0 then qi else q

/-- `E` on `V` (matrix entry): `E e₁ = e₀`, `E e₀ = 0`. -/
def eE (a x : Fin 2) : R := if a = 0 ∧ x = 1 then 1 else 0

/-- `F` on `V` (matrix entry): `F e₀ = e₁`, `F e₁ = 0`. -/
def eF (a x : Fin 2) : R := if a = 1 ∧ x = 0 then 1 else 0

/-- `K` on `V^{⊗N}` through `Δ K = K ⊗ K`: diagonal, `e_w ↦ (∏_l k(w l)) e_w`. -/
def Kop (f : (Fin N → Fin 2) → R) : (Fin N → Fin 2) → R :=
  fun w => (∏ l, kq q qi (w l)) * f w

/-- `E` on `V^{⊗N}` through `Δ E = E ⊗ K + 1 ⊗ E`. -/
def Eop (f : (Fin N → Fin 2) → R) : (Fin N → Fin 2) → R := suffixOp eE (kq q qi) f

/-- `F` on `V^{⊗N}` through `Δ F = F ⊗ 1 + K⁻¹ ⊗ F`. -/
def Fop (f : (Fin N → Fin 2) → R) : (Fin N → Fin 2) → R := prefixOp eF (kqi q qi) f

/-- **`Ř` commutes with `K`** (on any two distinct slots). -/
theorem slotOp_comm_Kop {p r : Fin N} (hpr : p ≠ r) (f : (Fin N → Fin 2) → R) :
    slotOp q qi p r (Kop q qi f) = Kop q qi (slotOp q qi p r f) := by
  funext w
  change ∑ x, ∑ y, Rc q qi (w p) (w r) x y * ((∏ l, kq q qi (set2 w p r x y l)) *
      f (set2 w p r x y)) = (∏ l, kq q qi (w l)) * slotOp q qi p r f w
  rw [slotOp_apply, mul_sum]
  refine sum_congr rfl fun x _ => ?_
  rw [mul_sum]
  refine sum_congr rfl fun y _ => ?_
  by_cases hR : Rc q qi (w p) (w r) x y = 0
  · rw [hR]; ring
  · rw [prod_set2_of_Rc q qi _ hpr univ (by simp) w hR]; ring

/-- **`Ř` commutes with `E`** on adjacent slots (the two-slot identity is a finite
computation). -/
theorem slotOp_comm_Eop {p r : Fin N} (hr : (r : ℕ) = p + 1) (f : (Fin N → Fin 2) → R) :
    slotOp q qi p r (Eop q qi f) = Eop q qi (slotOp q qi p r f) :=
  slotOp_comm_suffixOp q qi _ _ hr (fun g a b => by
    fin_cases a <;> fin_cases b <;> simp [Fin.sum_univ_two, Rc, eE, kq] <;> ring) f

/-- **`Ř` commutes with `F`** on adjacent slots. -/
theorem slotOp_comm_Fop {p r : Fin N} (hr : (r : ℕ) = p + 1) (f : (Fin N → Fin 2) → R) :
    slotOp q qi p r (Fop q qi f) = Fop q qi (slotOp q qi p r f) :=
  slotOp_comm_prefixOp q qi _ _ hr (fun g a b => by
    fin_cases a <;> fin_cases b <;> simp [Fin.sum_univ_two, Rc, eF, kqi] <;> ring) f

/-- **The Hecke action commutes with `U_q(sl₂)`**: every `σ_i` on `V^{⊗(m+1)}` commutes with
`K`, `E` and `F` acting through the coproduct. -/
theorem σop_comm_Uq {m : ℕ} (i : Fin m) (f : (Fin (m + 1) → Fin 2) → R) :
    σop q qi i (Kop q qi f) = Kop q qi (σop q qi i f) ∧
    σop q qi i (Eop q qi f) = Eop q qi (σop q qi i f) ∧
    σop q qi i (Fop q qi f) = Fop q qi (σop q qi i f) := by
  have hr : ((i.succ : Fin (m + 1)) : ℕ) = (i.castSucc : Fin (m + 1)) + 1 := by simp
  exact ⟨slotOp_comm_Kop q qi (Fin.castSucc_lt_succ (i := i)).ne f, slotOp_comm_Eop q qi hr f,
    slotOp_comm_Fop q qi hr f⟩

/-- **Every word in the `σ_i` commutes with `U_q(sl₂)`**: `K`, `E`, `F` commute with
`σ_{i₁} ⋯ σ_{i_k}` on `V^{⊗(m+1)}`. Since all these operators are additive and
`R`-homogeneous, the same holds for every `R`-linear combination of words, i.e. for the
whole image of the Hecke algebra. -/
theorem σword_comm_Uq {m : ℕ} (l : List (Fin m)) (f : (Fin (m + 1) → Fin 2) → R) :
    σword q qi l (Kop q qi f) = Kop q qi (σword q qi l f) ∧
    σword q qi l (Eop q qi f) = Eop q qi (σword q qi l f) ∧
    σword q qi l (Fop q qi f) = Fop q qi (σword q qi l f) :=
  ⟨σword_comm q qi _ (fun i f => (σop_comm_Uq q qi i f).1) l f,
    σword_comm q qi _ (fun i f => (σop_comm_Uq q qi i f).2.1) l f,
    σword_comm q qi _ (fun i f => (σop_comm_Uq q qi i f).2.2) l f⟩

end QOU.QuantumSchurWeylSl2
