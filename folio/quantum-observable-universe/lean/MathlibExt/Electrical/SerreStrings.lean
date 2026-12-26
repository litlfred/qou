import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# The reflection of a string of weight spaces

Let `V k`, `k ∈ ℤ`, be submodules of a module over a commutative ring in which the positive integers
are invertible, and let `E` and `D` be operators that raise and lower `k` by one, with
`E D x = D E x + (p + 2k) x` on `V k`. If `E` is locally nilpotent on `V 0` and `p ≥ 0`, then every
element of `V 0` is `E ^ p (D ^ p y)` with `y` in `V 0` (`exists_pow_pow_eq`). In particular
`E ^ p : V (-p) → V 0` is surjective. This is the part of the representation theory of `sl₂` that
the reflection of weights needs.

Proof. If `E ^ n x = 0` then `x` is killed by a product of `n` factors `E D - c` with `c` a positive
integer (`act_eigen`). On `V 0` the operator `E ^ p D ^ p` is a product of factors `E D + μ` with `μ` a
natural number, and each of them is invertible on the elements killed by the first product.
-/

namespace MathlibExt.Electrical.SerreStrings

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The product of the operators `T - c` for `c` in a list of natural numbers. -/
def act (T : Module.End R M) : List ℕ → Module.End R M
  | [] => 1
  | c :: l => (T - algebraMap R _ (c : R)) * act T l

theorem act_cons_apply (T : Module.End R M) (c : ℕ) (l : List ℕ) (x : M) :
    act T (c :: l) x = T (act T l x) - (c : R) • act T l x := rfl

theorem act_mem {T : Module.End R M} {W : Submodule R M} (hT : ∀ x ∈ W, T x ∈ W) (l : List ℕ) {x : M}
    (hx : x ∈ W) : act T l x ∈ W := by
  induction l with
  | nil => exact hx
  | cons c l ih => rw [act_cons_apply]; exact sub_mem (hT _ ih) (W.smul_mem _ ih)

theorem act_comm (E D : Module.End R M) (l : List ℕ) (x : M) :
    E (act (D * E) l x) = act (E * D) l (E x) := by
  induction l with
  | nil => rfl
  | cons c l ih =>
    rw [act_cons_apply, act_cons_apply, map_sub, map_smul, ← ih]; rfl

/-- A shift of the operator is a shift of the list. -/
theorem act_shift {T T' : Module.End R M} {W : Submodule R M} (hT : ∀ x ∈ W, T x ∈ W) {q : ℕ}
    (h : ∀ x ∈ W, T x = T' x + (q : R) • x) (l : List ℕ) {x : M} (hx : x ∈ W) :
    act T' l x = act T (l.map (· + q)) x := by
  induction l with
  | nil => rfl
  | cons c l ih =>
    rw [List.map_cons, act_cons_apply, act_cons_apply, ← ih]
    have h1 : act T' l x ∈ W := by rw [ih]; exact act_mem hT _ hx
    rw [h _ h1]; push_cast; module

/-- The eigenvalues of `E D` on the elements of weight `q` with `E ^ n x = 0`. -/
def eigen : ℕ → ℕ → List ℕ
  | 0, _ => []
  | n + 1, q => q :: (eigen n (q + 2)).map (· + q)

theorem eigen_pos (n : ℕ) : ∀ {q : ℕ}, 0 < q → ∀ c ∈ eigen n q, 0 < c := by
  induction n with
  | zero => intro q _ c hc; simp [eigen] at hc
  | succ n ih =>
    intro q hq c hc
    rw [eigen, List.mem_cons] at hc
    rcases hc with rfl | hc
    · exact hq
    · obtain ⟨b, -, rfl⟩ := List.mem_map.mp hc; omega

/-- A string of weight spaces. -/
structure IsString (V : ℤ → Submodule R M) (E D : Module.End R M) (p : ℕ) : Prop where
  raise : ∀ k, ∀ x ∈ V k, E x ∈ V (k + 1)
  lower : ∀ k, ∀ x ∈ V k, D x ∈ V (k - 1)
  comm : ∀ k, ∀ x ∈ V k, E (D x) = D (E x) + (p + 2 * k : ℤ) • x

variable {V : ℤ → Submodule R M} {E D : Module.End R M} {p : ℕ}

theorem IsString.mul_mem (h : IsString V E D p) (k : ℤ) : ∀ x ∈ V k, (E * D) x ∈ V k := fun x hx => by
  have := h.raise _ _ (h.lower k x hx)
  rwa [sub_add_cancel] at this

theorem IsString.pow_mem (h : IsString V E D p) (j : ℕ) {k : ℤ} {x : M} (hx : x ∈ V k) :
    (D ^ j) x ∈ V (k - j) := by
  induction j with
  | zero => simpa using hx
  | succ j ih =>
    rw [pow_succ', Module.End.mul_apply]
    have := h.lower _ _ ih
    rwa [sub_sub, ← Nat.cast_succ] at this

/-- An element of weight `q` with `E ^ n x = 0` is killed by the product of the `E D - c`. -/
theorem IsString.act_eigen (h : IsString V E D p) (n : ℕ) :
    ∀ (k q : ℕ), p + 2 * k = q → ∀ x ∈ V k, (E ^ n) x = 0 → act (E * D) (eigen n q) x = 0 := by
  induction n with
  | zero => exact fun _ _ _ x _ hx => hx
  | succ n ih =>
    intro k q hq x hx hn
    have h1 : act (E * D) (eigen n (q + 2)) (E x) = 0 :=
      ih (k + 1) (q + 2) (by omega) _ (by exact_mod_cast h.raise k x hx) hn
    rw [← act_comm] at h1
    have h2 : ∀ x ∈ V k, (E * D) x = (D * E) x + (q : R) • x := fun x hx => by
      rw [Module.End.mul_apply, h.comm k x hx, Module.End.mul_apply, ← hq,
        ← Int.cast_smul_eq_zsmul R]
      push_cast; rfl
    rw [act_shift (h.mul_mem k) h2 _ hx] at h1
    have hu := act_mem (h.mul_mem k) ((eigen n (q + 2)).map (· + q)) hx
    rw [eigen, act_cons_apply, h2 _ hu, Module.End.mul_apply, h1, map_zero, zero_add, sub_self]

/-- The factor `T + μ` is invertible on the elements killed by the product. -/
theorem exists_add_eq (hu : ∀ n : ℕ, 0 < n → IsUnit (n : R)) {T : Module.End R M}
    {W : Submodule R M} (hT : ∀ x ∈ W, T x ∈ W) (μ : ℕ) {l : List ℕ} (hl : ∀ c ∈ l, 0 < c) {x : M}
    (hx : x ∈ W) (h0 : act T l x = 0) : ∃ y ∈ W, act T l y = 0 ∧ T y + (μ : R) • y = x := by
  have key : ∀ l : List ℕ, (∀ c ∈ l, 0 < c) → ∃ (Q : Polynomial R) (u : Rˣ),
      act T l = (T + algebraMap R _ (μ : R)) * Polynomial.aeval T Q + algebraMap R _ (u : R) := by
    intro l hl
    induction l with
    | nil => exact ⟨0, 1, by simp [act]⟩
    | cons c l ih =>
      obtain ⟨Q, u, h⟩ := ih fun c hc => hl c (List.mem_cons_of_mem _ hc)
      obtain ⟨v, hv⟩ := hu (μ + c) (by have := hl c List.mem_cons_self; omega)
      refine ⟨(Polynomial.X - Polynomial.C (c : R)) * Q + Polynomial.C (u : R), -(v * u), ?_⟩
      have hc : T * Polynomial.aeval T Q = Polynomial.aeval T Q * T := by
        have := (Polynomial.commute_X Q).map (Polynomial.aeval T)
        rwa [Polynomial.aeval_X] at this
      rw [act, h, Units.val_neg, Units.val_mul, hv]
      ext x
      simp only [map_add, map_mul, map_sub, Polynomial.aeval_X, Polynomial.aeval_C, Nat.cast_add,
        Module.End.mul_apply, LinearMap.add_apply, LinearMap.sub_apply, Module.algebraMap_end_apply,
        map_smul, map_neg, LinearMap.neg_apply]
      module
  have hmem : ∀ Q : Polynomial R, ∀ x ∈ W, Polynomial.aeval T Q x ∈ W := by
    intro Q x hx
    induction Q using Polynomial.induction_on' with
    | add P Q h1 h2 => rw [map_add]; exact add_mem h1 h2
    | monomial n c =>
      rw [Polynomial.aeval_monomial, Module.End.mul_apply, Module.algebraMap_end_apply]
      refine W.smul_mem _ ?_
      induction n with
      | zero => exact hx
      | succ n ih => rw [pow_succ', Module.End.mul_apply]; exact hT _ ih
  have hcomm : ∀ (Q : Polynomial R) (l : List ℕ) (x : M),
      act T l (Polynomial.aeval T Q x) = Polynomial.aeval T Q (act T l x) := by
    intro Q l x
    have hc : ∀ x, T (Polynomial.aeval T Q x) = Polynomial.aeval T Q (T x) := fun x => by
      have := (Polynomial.commute_X Q).map (Polynomial.aeval T)
      rw [Polynomial.aeval_X] at this
      exact LinearMap.congr_fun this x
    induction l with
    | nil => rfl
    | cons c l ih => rw [act_cons_apply, act_cons_apply, ih, hc, map_sub, map_smul]
  obtain ⟨Q, u, h⟩ := key l hl
  refine ⟨(-(↑u⁻¹ : R)) • Polynomial.aeval T Q x, W.smul_mem _ (hmem Q x hx), ?_, ?_⟩
  · rw [map_smul, hcomm, h0, map_zero, smul_zero]
  · have h1 := LinearMap.congr_fun h x
    rw [h0, LinearMap.add_apply, Module.End.mul_apply, LinearMap.add_apply,
      Module.algebraMap_end_apply, Module.algebraMap_end_apply] at h1
    have h2 : T (Polynomial.aeval T Q x) + (μ : R) • Polynomial.aeval T Q x = -((u : R) • x) :=
      eq_neg_of_add_eq_zero_left h1.symm
    rw [map_smul, smul_comm, ← smul_add, h2, smul_neg, neg_smul, neg_neg, smul_smul, Units.inv_mul,
      one_smul]

theorem IsString.mul_pow (h : IsString V E D p) (j : ℕ) {y : M} (hy : y ∈ V 0) :
    (E * D) ((D ^ j) y) = (D ^ j) ((E * D) y) + (j * (p - 1 - j) : ℤ) • (D ^ j) y := by
  induction j with
  | zero => simp
  | succ j ih =>
    have h1 := h.comm _ _ (h.pow_mem (j + 1) hy)
    rw [Module.End.mul_apply, h1]
    have h2 : E ((D ^ (j + 1)) y) = (E * D) ((D ^ j) y) := by
      rw [pow_succ', Module.End.mul_apply]; rfl
    have h3 : ∀ z, (D ^ (j + 1)) z = D ((D ^ j) z) := fun z => by rw [pow_succ']; rfl
    rw [h2, ih, map_add, map_zsmul, h3 ((E * D) y), h3 y, add_assoc, ← add_smul]
    congr 2
    push_cast; ring

/-- **Reflection of a string**: `E ^ p D ^ p` maps `V 0` onto itself. -/
theorem IsString.exists_pow_pow_eq (hu : ∀ n : ℕ, 0 < n → IsUnit (n : R)) (h : IsString V E D p)
    {x : M} (hx : x ∈ V 0) (hn : ∃ n, (E ^ n) x = 0) : ∃ y ∈ V 0, (E ^ p) ((D ^ p) y) = x := by
  obtain ⟨n, hn⟩ := hn
  rcases Nat.eq_zero_or_pos p with rfl | hp
  · exact ⟨x, hx, rfl⟩
  have h0 := h.act_eigen n 0 p (by omega) x (by exact_mod_cast hx) hn
  have key : ∀ j ≤ p, ∃ y ∈ V 0, act (E * D) (eigen n p) y = 0 ∧ (E ^ j) ((D ^ j) y) = x := by
    intro j
    induction j with
    | zero => exact fun _ => ⟨x, hx, h0, rfl⟩
    | succ j ih =>
      intro hj
      obtain ⟨y, hy, hy0, rfl⟩ := ih (by omega)
      obtain ⟨z, hz, hz0, rfl⟩ :=
        exists_add_eq hu (h.mul_mem 0) (j * (p - 1 - j)) (eigen_pos n hp) hy hy0
      refine ⟨z, hz, hz0, ?_⟩
      have h1 := h.mul_pow j hz
      rw [pow_succ, Module.End.mul_apply, pow_succ', Module.End.mul_apply]
      rw [Module.End.mul_apply] at h1
      rw [h1, map_add (D ^ j), map_smul (D ^ j)]
      congr 2
      rw [← Int.cast_smul_eq_zsmul R]
      congr 1
      have : ((p - 1 - j : ℕ) : ℤ) = p - 1 - j := by omega
      rw [← this]; push_cast; rfl
  obtain ⟨y, hy, -, h1⟩ := key p le_rfl
  exact ⟨y, hy, h1⟩

end MathlibExt.Electrical.SerreStrings
