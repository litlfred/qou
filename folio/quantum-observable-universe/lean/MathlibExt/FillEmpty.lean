import MathlibExt.Flip
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Tactic

/-!
# The operators that fill and empty a strand

Let `c a`, `d a` (`a : Fin k`) be elements of a ring with the relations of creation and annihilation operators (`Fermi`).
Multiplication by, and contraction with, the basis vectors of `Λ(R^k)` satisfy them (`Fermi.exterior`). Put `n a = c a * d a`,

`E = c_0 ⋯ c_{k-1}` (fill every state), `F = d_{k-1} ⋯ d_0` (empty every state), `H = E F - F E`.

* `fill_mul_empty`, `empty_mul_fill`: `E F = ∏ n_a` and `F E = ∏ (1 - n_a)`.
* `weight_fill`, `weight_empty`: `[H, E] = 2 E` and `[H, F] = -2 F` for every `k ≥ 1`.
* `weight_apply_full`, `weight_apply_zero`, `weight_apply_mid`: on a vector `v` of a module with `n_a v = v` for all `a`, `H v = v`.
  If `n_a v = 0` for all `a`, `H v = -v`. If `v` is filled at one state and empty at another, `E v = F v = 0`, so `H v = 0`. So `E`, `F`, `H`
  act on the empty and the full state only, for every `k`.
* `fill_comm_bilinear`, `fill_comm_sub`: `E` commutes with `c_a d_b` for `a ≠ b` and with `n_a - n_b`.
* `fill_parity`: an element that anticommutes with every `c_a` passes `E` with the sign `(-1)^k`. So `E` is odd for `k` odd, and then
  it does not act on the even part.
* `number_fill`: `[∑ n_a, E] = k E`, so `E` changes the charge of a charged strand.
* `weight_two`: for `k = 2`, `H = n_0 + n_1 - 1`. `number_apply_full`: on a full state `∑ n_a - 1` is `k - 1`, and `H` is one. So for other
  `k` this form fails.
* `flip`: `E` and `F` satisfy the relations `MathlibExt.Flip`. So they satisfy those of `U_p(sl₂)` for every unit `p`.

Reference: R. Howe, *Remarks on classical invariant theory*, Trans. Amer. Math. Soc. 313 (1989), §4.
-/

set_option autoImplicit false

namespace MathlibExt.FillEmpty

variable {A : Type*} [Ring A] {k : ℕ}

/-- The relations of creation operators `c` and annihilation operators `d`. -/
structure Fermi (c d : Fin k → A) : Prop where
  cc : ∀ a b, c a * c b = -(c b * c a)
  dd : ∀ a b, d a * d b = -(d b * d a)
  c_sq : ∀ a, c a * c a = 0
  d_sq : ∀ a, d a * d a = 0
  dc : ∀ a, d a * c a = 1 - c a * d a
  dc' : ∀ {a b}, a ≠ b → d a * c b = -(c b * d a)

/-- Fill the states of a list. -/
def fillL (c : Fin k → A) (l : List (Fin k)) : A := (l.map c).prod

/-- Empty the states of a list, in the opposite order. -/
def emptyL (d : Fin k → A) : List (Fin k) → A
  | [] => 1
  | a :: l => emptyL d l * d a

/-- Fill every state. -/
def fill (c : Fin k → A) : A := fillL c (List.finRange k)

/-- Empty every state. -/
def empty (d : Fin k → A) : A := emptyL d (List.finRange k)

/-- The commutator of the two. -/
def weight (c d : Fin k → A) : A := fill c * empty d - empty d * fill c

namespace Fermi

variable {c d : Fin k → A} (h : Fermi c d)

include h

theorem n_c {a b : Fin k} (hab : a ≠ b) : Commute (c a * d a) (c b) := by
  change c a * d a * c b = c b * (c a * d a)
  rw [mul_assoc, h.dc' hab, mul_neg, ← mul_assoc, h.cc a b, neg_mul, neg_neg, mul_assoc]

theorem n_d {a b : Fin k} (hab : a ≠ b) : Commute (c a * d a) (d b) := by
  change c a * d a * d b = d b * (c a * d a)
  rw [mul_assoc, h.dd a b, mul_neg, ← mul_assoc, ← mul_assoc, h.dc' hab.symm, neg_mul]

theorem n_mul_c (a : Fin k) : c a * d a * c a = c a := by
  rw [mul_assoc, h.dc, mul_sub, mul_one, ← mul_assoc, h.c_sq, zero_mul, sub_zero]

theorem d_mul_n (a : Fin k) : d a * (c a * d a) = d a := by
  rw [← mul_assoc, h.dc, sub_mul, one_mul, mul_assoc, h.d_sq, mul_zero, sub_zero]

theorem n_n (a b : Fin k) : Commute (c a * d a) (c b * d b) := by
  by_cases hab : a = b
  · subst hab; exact Commute.refl _
  · exact (h.n_c hab).mul_right (h.n_d hab)

theorem n_fillL {a : Fin k} {l : List (Fin k)} (ha : a ∉ l) : Commute (c a * d a) (fillL c l) :=
  Commute.list_prod_right _ _ fun y hy => by
    obtain ⟨b, hb, rfl⟩ := List.mem_map.1 hy
    exact h.n_c fun e => ha (e ▸ hb)

theorem n_emptyL {a : Fin k} : ∀ {l : List (Fin k)}, a ∉ l → Commute (c a * d a) (emptyL d l)
  | [], _ => Commute.one_right _
  | _ :: _, ha => (n_emptyL fun hb => ha (List.mem_cons_of_mem _ hb)).mul_right
      (h.n_d fun e => ha (e ▸ List.mem_cons_self))

theorem n_mul_fillL {a : Fin k} : ∀ {l : List (Fin k)}, l.Nodup → a ∈ l → c a * d a * fillL c l = fillL c l
  | b :: l, hl, ha => by
    change c a * d a * (c b * fillL c l) = c b * fillL c l
    by_cases hab : a = b
    · subst hab; rw [← mul_assoc, h.n_mul_c]
    · rw [← mul_assoc, (h.n_c hab).eq, mul_assoc,
        n_mul_fillL (List.nodup_cons.1 hl).2 ((List.mem_cons.1 ha).resolve_left hab)]

theorem c_mul_fillL {a : Fin k} {l : List (Fin k)} (hl : l.Nodup) (ha : a ∈ l) : c a * fillL c l = 0 := by
  rw [← h.n_mul_fillL hl ha, ← mul_assoc, ← mul_assoc, h.c_sq, zero_mul, zero_mul]

theorem emptyL_mul_n {a : Fin k} : ∀ {l : List (Fin k)}, l.Nodup → a ∈ l → emptyL d l * (c a * d a) = emptyL d l
  | b :: l, hl, ha => by
    change emptyL d l * d b * (c a * d a) = emptyL d l * d b
    by_cases hab : a = b
    · subst hab; rw [mul_assoc, h.d_mul_n]
    · rw [mul_assoc, ← (h.n_d hab).eq, ← mul_assoc,
        emptyL_mul_n (List.nodup_cons.1 hl).2 ((List.mem_cons.1 ha).resolve_left hab)]

theorem emptyL_mul_d {a : Fin k} {l : List (Fin k)} (hl : l.Nodup) (ha : a ∈ l) : emptyL d l * d a = 0 := by
  rw [← h.emptyL_mul_n hl ha, mul_assoc, mul_assoc, h.d_sq, mul_zero, mul_zero]

/-- The operator `c_a d_b` passes `∏ c` if both states are in the list: both products are zero. -/
theorem fillL_mul_d_c {a b : Fin k} (hab : a ≠ b) : ∀ {l : List (Fin k)}, l.Nodup → a ∈ l → c a * d b * fillL c l = 0 := by
  have key : ∀ {l : List (Fin k)}, l.Nodup → a ∈ l → c a * (d b * fillL c l) = 0 := fun {l} => by
    induction l with
    | nil => intro _ ha; cases ha
    | cons e l ih =>
      intro hl ha
      obtain ⟨hel, hl'⟩ := List.nodup_cons.1 hl
      change c a * (d b * (c e * fillL c l)) = 0
      by_cases hbe : b = e
      · subst hbe
        have ha' := (List.mem_cons.1 ha).resolve_left hab
        rw [← mul_assoc (d b), h.dc, sub_mul, one_mul, mul_sub, h.c_mul_fillL hl' ha', zero_sub, (h.n_fillL hel).eq,
          ← mul_assoc, h.c_mul_fillL hl' ha', zero_mul, neg_zero]
      · rw [← mul_assoc (d b), h.dc' hbe, neg_mul, mul_neg, mul_assoc, ← mul_assoc (c a)]
        by_cases hae : a = e
        · subst hae; rw [h.c_sq, zero_mul, neg_zero]
        · rw [h.cc a e, neg_mul, neg_neg, mul_assoc, ih hl' ((List.mem_cons.1 ha).resolve_left hae), mul_zero]
  intro l hl ha
  rw [mul_assoc]; exact key hl ha

theorem fillL_mul_c {a : Fin k} : ∀ {l : List (Fin k)}, l.Nodup → a ∈ l → fillL c l * c a = 0
  | b :: l, hl, ha => by
    obtain ⟨hbl, hl'⟩ := List.nodup_cons.1 hl
    change c b * fillL c l * c a = 0
    by_cases hab : a = b
    · subst hab
      have : ∀ l : List (Fin k), c a * fillL c l * c a = 0 := fun l => by
        induction l with
        | nil => change c a * 1 * c a = 0; rw [mul_one, h.c_sq]
        | cons e l ih =>
          change c a * (c e * fillL c l) * c a = 0
          rw [← mul_assoc, h.cc a e, neg_mul, neg_mul, mul_assoc (c e), mul_assoc (c e), ih, mul_zero, neg_zero]
      exact this l
    · rw [mul_assoc, fillL_mul_c hl' ((List.mem_cons.1 ha).resolve_left hab), mul_zero]

/-- **`E F` is the product of the occupations.** -/
theorem fillL_mul_emptyL : ∀ {l : List (Fin k)}, l.Nodup → fillL c l * emptyL d l = (l.map fun a => c a * d a).prod
  | [], _ => mul_one _
  | a :: l, hl => by
    obtain ⟨hal, hl'⟩ := List.nodup_cons.1 hl
    have hc : Commute ((l.map fun b => c b * d b).prod) (d a) :=
      Commute.list_prod_left _ _ fun y hy => by
        obtain ⟨b, hb, rfl⟩ := List.mem_map.1 hy
        exact h.n_d fun e => hal (e ▸ hb)
    change c a * fillL c l * (emptyL d l * d a) = c a * d a * (l.map fun b => c b * d b).prod
    rw [mul_assoc, ← mul_assoc (fillL c l), fillL_mul_emptyL hl', hc.eq, mul_assoc]

/-- **`F E` is the product of the vacancies.** -/
theorem emptyL_mul_fillL : ∀ {l : List (Fin k)}, l.Nodup → emptyL d l * fillL c l = (l.map fun a => 1 - c a * d a).prod
  | [], _ => mul_one _
  | a :: l, hl => by
    obtain ⟨hal, hl'⟩ := List.nodup_cons.1 hl
    change emptyL d l * d a * (c a * fillL c l) = (1 - c a * d a) * (l.map fun b => 1 - c b * d b).prod
    rw [mul_assoc, ← mul_assoc (d a), h.dc, ← mul_assoc, ← ((Commute.one_left _).sub_left (h.n_emptyL hal)).eq, mul_assoc,
      emptyL_mul_fillL hl']

theorem fill_mul_empty : fill c * empty d = ((List.finRange k).map fun a => c a * d a).prod :=
  h.fillL_mul_emptyL (List.nodup_finRange k)

theorem empty_mul_fill : empty d * fill c = ((List.finRange k).map fun a => 1 - c a * d a).prod :=
  h.emptyL_mul_fillL (List.nodup_finRange k)

theorem fill_empty_fill : fill c * empty d * fill c = fill c := by
  rw [h.fill_mul_empty]
  have : ∀ l : List (Fin k), (l.map fun a => c a * d a).prod * fill c = fill c := fun l => by
    induction l with
    | nil => exact one_mul _
    | cons a l ih =>
      rw [List.map_cons, List.prod_cons, mul_assoc, ih, fill, h.n_mul_fillL (List.nodup_finRange k) (List.mem_finRange a)]
  exact this _

theorem empty_fill_empty : empty d * fill c * empty d = empty d := by
  rw [mul_assoc, h.fill_mul_empty]
  have : ∀ l : List (Fin k), empty d * (l.map fun a => c a * d a).prod = empty d := fun l => by
    induction l with
    | nil => exact mul_one _
    | cons a l ih =>
      rw [List.map_cons, List.prod_cons, ← mul_assoc, empty,
        h.emptyL_mul_n (List.nodup_finRange k) (List.mem_finRange a), ← empty, ih]
  exact this _

theorem fill_sq (hk : 0 < k) : fill c * fill c = 0 := by
  have ha : (⟨0, hk⟩ : Fin k) ∈ List.finRange k := List.mem_finRange _
  have h1 := h.n_mul_fillL (List.nodup_finRange k) ha
  calc fill c * fill c = fill c * (c _ * d _ * fillL c (List.finRange k)) := by rw [h1]; rfl
    _ = 0 := by rw [← mul_assoc, ← mul_assoc, fill, h.fillL_mul_c (List.nodup_finRange k) ha, zero_mul, zero_mul]

theorem emptyL_d {a : Fin k} : ∀ {l : List (Fin k)}, l.Nodup → a ∈ l → d a * emptyL d l = 0
  | b :: l, hl, ha => by
    obtain ⟨hbl, hl'⟩ := List.nodup_cons.1 hl
    change d a * (emptyL d l * d b) = 0
    by_cases hab : a = b
    · subst hab
      have : ∀ l : List (Fin k), d a * emptyL d l * d a = 0 := fun l => by
        induction l with
        | nil => change d a * 1 * d a = 0; rw [mul_one, h.d_sq]
        | cons e l ih =>
          change d a * (emptyL d l * d e) * d a = 0
          rw [← mul_assoc, mul_assoc _ (d e), h.dd e a, mul_neg, ← mul_assoc, ih, zero_mul, neg_zero]
      rw [← mul_assoc]; exact this l
    · rw [← mul_assoc, emptyL_d hl' ((List.mem_cons.1 ha).resolve_left hab), zero_mul]

theorem empty_sq (hk : 0 < k) : empty d * empty d = 0 := by
  have ha : (⟨0, hk⟩ : Fin k) ∈ List.finRange k := List.mem_finRange _
  have h1 := h.emptyL_mul_n (List.nodup_finRange k) ha
  calc empty d * empty d = emptyL d (List.finRange k) * (c _ * d _) * empty d := by rw [h1]; rfl
    _ = 0 := by rw [mul_assoc, mul_assoc, empty, h.emptyL_d (List.nodup_finRange k) ha, mul_zero, mul_zero]

/-- `E` and `F` exchange the empty and the full state. -/
theorem flip (hk : 0 < k) : Flip (fill c) (empty d) := ⟨h.fill_empty_fill, h.empty_fill_empty, h.fill_sq hk, h.empty_sq hk⟩

/-- **`[H, E] = 2 E`**, for every `k ≥ 1`. -/
theorem weight_fill (hk : 0 < k) : weight c d * fill c - fill c * weight c d = 2 * fill c := (h.flip hk).weight_left

/-- **`[H, F] = -2 F`**, for every `k ≥ 1`. -/
theorem weight_empty (hk : 0 < k) : weight c d * empty d - empty d * weight c d = -(2 * empty d) := (h.flip hk).weight_right

/-- `E` commutes with `c_a d_b` for `a ≠ b`: both products are zero. -/
theorem fill_comm_bilinear {a b : Fin k} (hab : a ≠ b) : c a * d b * fill c = 0 ∧ fill c * (c a * d b) = 0 :=
  ⟨h.fillL_mul_d_c hab (List.nodup_finRange k) (List.mem_finRange a), by
    rw [← mul_assoc, fill, h.fillL_mul_c (List.nodup_finRange k) (List.mem_finRange a), zero_mul]⟩

/-- `E` commutes with `n_a - n_b`: both products are zero. -/
theorem fill_comm_sub (a b : Fin k) :
    (c a * d a - c b * d b) * fill c = 0 ∧ fill c * (c a * d a - c b * d b) = 0 := by
  have h1 : ∀ a, c a * d a * fill c = fill c := fun a => h.n_mul_fillL (List.nodup_finRange k) (List.mem_finRange a)
  have h2 : ∀ a, fill c * (c a * d a) = 0 := fun a => by
    rw [← mul_assoc, fill, h.fillL_mul_c (List.nodup_finRange k) (List.mem_finRange a), zero_mul]
  rw [sub_mul, h1, h1, sub_self, mul_sub, h2, h2, sub_self]
  exact ⟨rfl, rfl⟩

/-- **`[N, E] = k E`** for the number of particles `N`. -/
theorem number_fill : (∑ a, c a * d a) * fill c - fill c * ∑ a, c a * d a = k • fill c := by
  have h1 : ∀ a, c a * d a * fill c = fill c := fun a => h.n_mul_fillL (List.nodup_finRange k) (List.mem_finRange a)
  have h2 : ∀ a, fill c * (c a * d a) = 0 := fun a => by
    rw [← mul_assoc, fill, h.fillL_mul_c (List.nodup_finRange k) (List.mem_finRange a), zero_mul]
  rw [Finset.sum_mul, Finset.mul_sum, Finset.sum_congr rfl fun a _ => h1 a, Finset.sum_congr rfl fun a _ => h2 a]
  simp

omit h in
/-- For `k = 2`, `H` is the number of particles minus one. -/
theorem weight_two {c d : Fin 2 → A} (h : Fermi c d) : weight c d = c 0 * d 0 + c 1 * d 1 - 1 := by
  rw [weight, h.fill_mul_empty, h.empty_mul_fill]
  have : List.finRange 2 = [0, 1] := by decide
  rw [this]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]
  noncomm_ring

section Module

variable {M : Type*} [AddCommGroup M] [Module A M] {v : M}

/-- On a full state `H` is one. -/
theorem weight_apply_full (hk : 0 < k) (hv : ∀ a, (c a * d a) • v = v) : weight c d • v = v := by
  have h1 : ∀ l : List (Fin k), (l.map fun a => c a * d a).prod • v = v := fun l => by
    induction l with
    | nil => exact one_smul _ _
    | cons a l ih => rw [List.map_cons, List.prod_cons, mul_smul, ih, hv]
  have h2 : fill c • v = 0 := by
    have ha := List.mem_finRange (⟨0, hk⟩ : Fin k)
    rw [← hv ⟨0, hk⟩, ← mul_smul, ← mul_assoc, fill, h.fillL_mul_c (List.nodup_finRange k) ha, zero_mul, zero_smul]
  rw [weight, sub_smul, h.fill_mul_empty, h1, mul_smul, h2, smul_zero, sub_zero]

/-- On an empty state `H` is minus one. -/
theorem weight_apply_zero (hk : 0 < k) (hv : ∀ a, (c a * d a) • v = 0) : weight c d • v = -v := by
  have h1 : ∀ l : List (Fin k), (l.map fun a => 1 - c a * d a).prod • v = v := fun l => by
    induction l with
    | nil => exact one_smul _ _
    | cons a l ih => rw [List.map_cons, List.prod_cons, mul_smul, ih, sub_smul, hv, one_smul, sub_zero]
  have h2 : empty d • v = 0 := by
    have ha := List.mem_finRange (⟨0, hk⟩ : Fin k)
    rw [empty, ← h.emptyL_mul_n (List.nodup_finRange k) ha, mul_smul, hv, smul_zero]
  rw [weight, sub_smul, h.empty_mul_fill, h1, mul_smul, h2, smul_zero, zero_sub]

/-- On a state that is filled at `a` and empty at `b`, `E`, `F` and `H` are zero. -/
theorem weight_apply_mid {a b : Fin k} (ha : (c a * d a) • v = v) (hb : (c b * d b) • v = 0) :
    fill c • v = 0 ∧ empty d • v = 0 ∧ weight c d • v = 0 := by
  have h1 : fill c • v = 0 := by
    rw [← ha, ← mul_smul, ← mul_assoc, fill, h.fillL_mul_c (List.nodup_finRange k) (List.mem_finRange a), zero_mul, zero_smul]
  have h2 : empty d • v = 0 := by
    rw [empty, ← h.emptyL_mul_n (List.nodup_finRange k) (List.mem_finRange b), mul_smul, hb, smul_zero]
  exact ⟨h1, h2, by rw [weight, sub_smul, mul_smul, mul_smul, h1, h2, smul_zero, smul_zero, sub_zero]⟩

end Module

end Fermi

/-- An element that anticommutes with every `c_a` passes `E` with the sign `(-1)^k`. -/
theorem fill_parity {c : Fin k → A} {γ : A} (hγ : ∀ a, γ * c a = -(c a * γ)) : γ * fill c = (-1) ^ k * (fill c * γ) := by
  have : ∀ l : List (Fin k), γ * fillL c l = (-1) ^ l.length * (fillL c l * γ) := fun l => by
    induction l with
    | nil => change γ * 1 = (-1) ^ 0 * (1 * γ); simp
    | cons a l ih =>
      change γ * (c a * fillL c l) = (-1) ^ (l.length + 1) * (c a * fillL c l * γ)
      have hc : Commute ((-1 : A) ^ l.length) (c a) := (Commute.neg_one_left _).pow_left _
      rw [← mul_assoc, hγ, neg_mul, mul_assoc, ih, pow_succ, ← mul_assoc (c a), ← hc.eq]
      noncomm_ring
  simpa [fill] using this (List.finRange k)

/-- On a full state the number of particles minus one is `k - 1`. -/
theorem number_apply_full {c d : Fin k → A} {M : Type*} [AddCommGroup M] [Module A M] {v : M}
    (hv : ∀ a, (c a * d a) • v = v) : (∑ a, c a * d a - 1) • v = ((k : ℤ) - 1) • v := by
  rw [sub_smul, Finset.sum_smul, Finset.sum_congr rfl fun a _ => hv a, one_smul, sub_smul, one_smul]
  simp

/-- **The exterior algebra of `R^k`**: multiplication by the basis vectors, and contraction with the coordinates. -/
theorem Fermi.exterior (R : Type*) [CommRing R] (k : ℕ) :
    Fermi (A := Module.End R (ExteriorAlgebra R (Fin k → R)))
      (fun a => Algebra.lmul R _ (ExteriorAlgebra.ι R (Pi.single a 1)))
      (fun a => CliffordAlgebra.contractLeft (Q := (0 : QuadraticForm R (Fin k → R))) (LinearMap.proj a)) := by
  have hcc : ∀ u v : Fin k → R, ExteriorAlgebra.ι R u * ExteriorAlgebra.ι R v = -(ExteriorAlgebra.ι R v * ExteriorAlgebra.ι R u) :=
    fun u v => eq_neg_of_add_eq_zero_left (ExteriorAlgebra.ι_add_mul_swap u v)
  have hdc : ∀ (a b : Fin k) (x : ExteriorAlgebra R (Fin k → R)),
      CliffordAlgebra.contractLeft (Q := (0 : QuadraticForm R (Fin k → R))) (LinearMap.proj a)
        (ExteriorAlgebra.ι R (Pi.single b 1) * x) = (if a = b then (1 : R) else 0) • x - ExteriorAlgebra.ι R (Pi.single b 1) *
          CliffordAlgebra.contractLeft (Q := (0 : QuadraticForm R (Fin k → R))) (LinearMap.proj a) x := fun a b x => by
    refine (CliffordAlgebra.contractLeft_ι_mul _ _ _).trans ?_
    simp [Pi.single_apply]
  exact
    { cc := fun a b => LinearMap.ext fun x => by
        change ExteriorAlgebra.ι R _ * (ExteriorAlgebra.ι R _ * x) = -(ExteriorAlgebra.ι R _ * (ExteriorAlgebra.ι R _ * x))
        rw [← mul_assoc, hcc, neg_mul, mul_assoc]
      dd := fun a b => LinearMap.ext fun x => CliffordAlgebra.contractLeft_comm _ _ x
      c_sq := fun a => LinearMap.ext fun x => by
        change ExteriorAlgebra.ι R _ * (ExteriorAlgebra.ι R _ * x) = 0
        rw [← mul_assoc, ExteriorAlgebra.ι_sq_zero, zero_mul]
      d_sq := fun a => LinearMap.ext fun x => CliffordAlgebra.contractLeft_contractLeft _ x
      dc := fun a => LinearMap.ext fun x => (hdc a a x).trans (by rw [ite_eq_left rfl, one_smul]; rfl)
      dc' := fun {a b} hab => LinearMap.ext fun x => (hdc a b x).trans (by rw [ite_eq_right hab, zero_smul, zero_sub]; rfl) }

end MathlibExt.FillEmpty
