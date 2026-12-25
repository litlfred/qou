/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Logic.Equiv.Basic

/-!
# The relations of the Khovanov–Lauda–Rouquier algebras

`k` is a commutative ring, `I` a set of labels, `Q i j` a polynomial in two variables for each pair
of labels, and `S` a finite set of words of length `n` in the labels, closed under permutation of
the letters. `KLR.Relations Q S e y ψ` says that elements of a `k`-algebra `A`,

* idempotents `e w`, one for each word `w`,
* dots `y 0, …, y (n - 1)`,
* crossings `ψ 0, …, ψ (n - 2)`,

satisfy the defining relations of the algebra `R(S)`. If `S` is the set of all words with a given
content `ν` this is the algebra `R(ν)` of Khovanov–Lauda and Rouquier; if `I` is finite and `S` is
everything it is the sum of the `R(ν)` with `|ν| = n`.

The structure is a predicate on elements of any algebra, so it applies as it stands to the
algebra with this presentation, to a cyclotomic quotient, and to a block of a Hecke algebra.

A polynomial `f(u, v)` is given by its coefficients, `f : ℕ × ℕ →₀ k`, because it is evaluated in
algebras that are not commutative.

-- Ref: [khovanovlauda2009] M. Khovanov, A. D. Lauda, A diagrammatic approach to categorification
--   of quantum groups I, Represent. Theory 13 (2009) 309–347, §2.
-/

namespace MathlibExt.KLR

variable {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]

/-- `f(u, v) = ∑ f_{ab} u^a v^b`. -/
def eval₂ (f : ℕ × ℕ →₀ k) (u v : A) : A := f.sum fun p c => c • (u ^ p.1 * v ^ p.2)

/-- The divided difference `(f(u, v) − f(w, v)) / (u − w)`, written without a quotient:
`u^a v^b` goes to `(∑_{s < a} u^s w^{a − 1 − s}) v^b`. -/
def divDiff (f : ℕ × ℕ →₀ k) (u v w : A) : A :=
  f.sum fun p c => c • ((∑ s ∈ Finset.range p.1, u ^ s * w ^ (p.1 - 1 - s)) * v ^ p.2)

variable {I : Type*} [DecidableEq I] {n : ℕ}

/-- The word `w` with the letters in places `r` and `r + 1` exchanged. -/
def swapAt (r : ℕ) (hr : r + 1 < n) (w : Fin n → I) : Fin n → I :=
  w ∘ Equiv.swap ⟨r, Nat.lt_of_succ_lt hr⟩ ⟨r + 1, hr⟩

/-- **The defining relations of the Khovanov–Lauda–Rouquier algebra** `R(S)`. -/
structure Relations (Q : I → I → (ℕ × ℕ →₀ k)) (S : Finset (Fin n → I))
    (e : (Fin n → I) → A) (y ψ : ℕ → A) : Prop where
  e_mul_self : ∀ w, e w * e w = e w
  e_mul_ne : ∀ v w, v ≠ w → e v * e w = 0
  e_eq_zero : ∀ w, w ∉ S → e w = 0
  sum_e : ∑ w ∈ S, e w = 1
  y_comm : ∀ r s, r < n → s < n → y r * y s = y s * y r
  y_e : ∀ r w, r < n → y r * e w = e w * y r
  ψ_e : ∀ r (hr : r + 1 < n) w, ψ r * e w = e (swapAt r hr w) * ψ r
  ψ_y_far : ∀ r s, r + 1 < n → s < n → s ≠ r → s ≠ r + 1 → ψ r * y s = y s * ψ r
  ψ_ψ_far : ∀ r s, r + 1 < s → s + 1 < n → ψ r * ψ s = ψ s * ψ r
  /-- Moving a dot from the right of a crossing to the left. -/
  ψ_y_succ : ∀ r (hr : r + 1 < n) w, (ψ r * y (r + 1) - y r * ψ r) * e w =
    if w ⟨r, Nat.lt_of_succ_lt hr⟩ = w ⟨r + 1, hr⟩ then e w else 0
  y_succ_ψ : ∀ r (hr : r + 1 < n) w, (y (r + 1) * ψ r - ψ r * y r) * e w =
    if w ⟨r, Nat.lt_of_succ_lt hr⟩ = w ⟨r + 1, hr⟩ then e w else 0
  ψ_sq : ∀ r (hr : r + 1 < n) w, ψ r * ψ r * e w =
    eval₂ (Q (w ⟨r, Nat.lt_of_succ_lt hr⟩) (w ⟨r + 1, hr⟩)) (y r) (y (r + 1)) * e w
  ψ_braid : ∀ r (hr : r + 2 < n) w,
    (ψ (r + 1) * ψ r * ψ (r + 1) - ψ r * ψ (r + 1) * ψ r) * e w =
      if w ⟨r, by omega⟩ = w ⟨r + 2, hr⟩ then
        divDiff (Q (w ⟨r, by omega⟩) (w ⟨r + 1, by omega⟩)) (y r) (y (r + 1)) (y (r + 2)) * e w
      else 0

/-! ## The algebra -/

theorem map_eval₂ {B : Type*} [Ring B] [Algebra k B] (φ : A →ₐ[k] B) (f : ℕ × ℕ →₀ k) (u v : A) :
    φ (eval₂ f u v) = eval₂ f (φ u) (φ v) := by
  simp only [eval₂, Finsupp.sum, map_sum, map_smul, map_mul, map_pow]

theorem map_divDiff {B : Type*} [Ring B] [Algebra k B] (φ : A →ₐ[k] B) (f : ℕ × ℕ →₀ k)
    (u v w : A) : φ (divDiff f u v w) = divDiff f (φ u) (φ v) (φ w) := by
  simp only [divDiff, Finsupp.sum, map_sum, map_smul, map_mul, map_pow]

/-- The generators: idempotents, dots and crossings. -/
inductive Gen (I : Type*) (n : ℕ)
  | e (w : Fin n → I)
  | y (r : ℕ)
  | ψ (r : ℕ)

section Presentation

variable (Q : I → I → (ℕ × ℕ →₀ k)) (S : Finset (Fin n → I))

local notation "e'" => fun w => FreeAlgebra.ι k (Gen.e (I := I) (n := n) w)
local notation "y'" => fun r => FreeAlgebra.ι k (Gen.y (I := I) (n := n) r)
local notation "ψ'" => fun r => FreeAlgebra.ι k (Gen.ψ (I := I) (n := n) r)

/-- The defining relations, on the free algebra. Dots and crossings that do not exist are `0`. -/
inductive Rel : FreeAlgebra k (Gen I n) → FreeAlgebra k (Gen I n) → Prop
  | y_zero (r) (hr : n ≤ r) : Rel (y' r) 0
  | ψ_zero (r) (hr : n ≤ r + 1) : Rel (ψ' r) 0
  | e_mul_self (w) : Rel (e' w * e' w) (e' w)
  | e_mul_ne (v w) (h : v ≠ w) : Rel (e' v * e' w) 0
  | e_eq_zero (w) (h : w ∉ S) : Rel (e' w) 0
  | sum_e : Rel (∑ w ∈ S, e' w) 1
  | y_comm (r s) : Rel (y' r * y' s) (y' s * y' r)
  | y_e (r w) : Rel (y' r * e' w) (e' w * y' r)
  | ψ_e (r) (hr : r + 1 < n) (w) : Rel (ψ' r * e' w) (e' (swapAt r hr w) * ψ' r)
  | ψ_y_far (r s) (h1 : s ≠ r) (h2 : s ≠ r + 1) : Rel (ψ' r * y' s) (y' s * ψ' r)
  | ψ_ψ_far (r s) (h : r + 1 < s) : Rel (ψ' r * ψ' s) (ψ' s * ψ' r)
  | ψ_y_succ (r) (hr : r + 1 < n) (w) : Rel ((ψ' r * y' (r + 1) - y' r * ψ' r) * e' w)
      (if w ⟨r, Nat.lt_of_succ_lt hr⟩ = w ⟨r + 1, hr⟩ then e' w else 0)
  | y_succ_ψ (r) (hr : r + 1 < n) (w) : Rel ((y' (r + 1) * ψ' r - ψ' r * y' r) * e' w)
      (if w ⟨r, Nat.lt_of_succ_lt hr⟩ = w ⟨r + 1, hr⟩ then e' w else 0)
  | ψ_sq (r) (hr : r + 1 < n) (w) : Rel (ψ' r * ψ' r * e' w)
      (eval₂ (Q (w ⟨r, Nat.lt_of_succ_lt hr⟩) (w ⟨r + 1, hr⟩)) (y' r) (y' (r + 1)) * e' w)
  | ψ_braid (r) (hr : r + 2 < n) (w) :
      Rel ((ψ' (r + 1) * ψ' r * ψ' (r + 1) - ψ' r * ψ' (r + 1) * ψ' r) * e' w)
        (if w ⟨r, by omega⟩ = w ⟨r + 2, hr⟩ then
          divDiff (Q (w ⟨r, by omega⟩) (w ⟨r + 1, by omega⟩)) (y' r) (y' (r + 1)) (y' (r + 2)) * e' w
        else 0)

/-- **The Khovanov–Lauda–Rouquier algebra** `R(S)`. -/
def KLRAlgebra : Type _ := RingQuot (Rel Q S)

noncomputable instance : Ring (KLRAlgebra Q S) := inferInstanceAs (Ring (RingQuot (Rel Q S)))

noncomputable instance : Algebra k (KLRAlgebra Q S) :=
  inferInstanceAs (Algebra k (RingQuot (Rel Q S)))

namespace KLRAlgebra

/-- The quotient map. -/
noncomputable def mk : FreeAlgebra k (Gen I n) →ₐ[k] KLRAlgebra Q S := RingQuot.mkAlgHom k (Rel Q S)

variable {Q S} in
theorem mk_rel {a b : FreeAlgebra k (Gen I n)} (h : Rel Q S a b) : mk Q S a = mk Q S b :=
  RingQuot.mkAlgHom_rel k h

/-- The idempotent of a word. -/
noncomputable def e (w : Fin n → I) : KLRAlgebra Q S := mk Q S (e' w)
/-- The dot on a strand. -/
noncomputable def y (r : ℕ) : KLRAlgebra Q S := mk Q S (y' r)
/-- The crossing of two neighbouring strands. -/
noncomputable def ψ (r : ℕ) : KLRAlgebra Q S := mk Q S (ψ' r)

theorem relations : Relations Q S (e Q S) (y Q S) (ψ Q S) where
  e_mul_self w := by simpa [e, y, ψ] using mk_rel (Rel.e_mul_self (Q := Q) (S := S) w)
  e_mul_ne v w h := by simpa [e, y, ψ] using mk_rel (Rel.e_mul_ne (Q := Q) (S := S) v w h)
  e_eq_zero w h := by simpa [e, y, ψ] using mk_rel (Rel.e_eq_zero (Q := Q) (S := S) w h)
  sum_e := by simpa [e, y, ψ] using mk_rel (Rel.sum_e (Q := Q) (S := S))
  y_comm r s _ _ := by simpa [e, y, ψ] using mk_rel (Rel.y_comm (Q := Q) (S := S) r s)
  y_e r w _ := by simpa [e, y, ψ] using mk_rel (Rel.y_e (Q := Q) (S := S) r w)
  ψ_e r hr w := by simpa [e, y, ψ] using mk_rel (Rel.ψ_e (Q := Q) (S := S) r hr w)
  ψ_y_far r s _ _ h1 h2 := by simpa [e, y, ψ] using mk_rel (Rel.ψ_y_far (Q := Q) (S := S) r s h1 h2)
  ψ_ψ_far r s h _ := by simpa [e, y, ψ] using mk_rel (Rel.ψ_ψ_far (Q := Q) (S := S) r s h)
  ψ_y_succ r hr w := by
    simpa [e, y, ψ, apply_ite (mk Q S)] using mk_rel (Rel.ψ_y_succ (Q := Q) (S := S) r hr w)
  y_succ_ψ r hr w := by
    simpa [e, y, ψ, apply_ite (mk Q S)] using mk_rel (Rel.y_succ_ψ (Q := Q) (S := S) r hr w)
  ψ_sq r hr w := by simpa [e, y, ψ, map_eval₂] using mk_rel (Rel.ψ_sq (Q := Q) (S := S) r hr w)
  ψ_braid r hr w := by
    simpa [e, y, ψ, apply_ite (mk Q S), map_divDiff] using mk_rel (Rel.ψ_braid (Q := Q) (S := S) r hr w)

/-- The generators, sent to given elements; dots and crossings that do not exist go to `0`. -/
def genMap (e₁ : (Fin n → I) → A) (y₁ ψ₁ : ℕ → A) : Gen I n → A
  | .e w => e₁ w
  | .y r => if r < n then y₁ r else 0
  | .ψ r => if r + 1 < n then ψ₁ r else 0

variable {Q S} {e₁ : (Fin n → I) → A} {y₁ ψ₁ : ℕ → A}

theorem lift_rel (h : Relations Q S e₁ y₁ ψ₁) ⦃a b : FreeAlgebra k (Gen I n)⦄ (hab : Rel Q S a b) :
    FreeAlgebra.lift k (genMap e₁ y₁ ψ₁) a = FreeAlgebra.lift k (genMap e₁ y₁ ψ₁) b := by
  cases hab with
  | y_zero r hr => simp [genMap, not_lt.mpr hr]
  | ψ_zero r hr => simp [genMap, not_lt.mpr hr]
  | e_mul_self w => simpa [genMap] using h.e_mul_self w
  | e_mul_ne v w hvw => simpa [genMap] using h.e_mul_ne v w hvw
  | e_eq_zero w hw => simpa [genMap] using h.e_eq_zero w hw
  | sum_e => simpa [genMap] using h.sum_e
  | y_comm r s =>
    by_cases hr : r < n <;> by_cases hs : s < n <;> simp [genMap, hr, hs]
    exact h.y_comm r s hr hs
  | y_e r w => by_cases hr : r < n <;> simp [genMap, hr]; exact h.y_e r w hr
  | ψ_e r hr w => simpa [genMap, hr] using h.ψ_e r hr w
  | ψ_y_far r s h1 h2 =>
    by_cases hr : r + 1 < n <;> by_cases hs : s < n <;> simp [genMap, hr, hs]
    exact h.ψ_y_far r s hr hs h1 h2
  | ψ_ψ_far r s h1 =>
    by_cases hs : s + 1 < n
    · have hr : r + 1 < n := by omega
      simpa [genMap, hr, hs] using h.ψ_ψ_far r s h1 hs
    · simp [genMap, hs]
  | ψ_y_succ r hr w =>
    simpa [genMap, hr, Nat.lt_of_succ_lt hr, apply_ite (FreeAlgebra.lift k (genMap e₁ y₁ ψ₁))]
      using h.ψ_y_succ r hr w
  | y_succ_ψ r hr w =>
    simpa [genMap, hr, Nat.lt_of_succ_lt hr, apply_ite (FreeAlgebra.lift k (genMap e₁ y₁ ψ₁))]
      using h.y_succ_ψ r hr w
  | ψ_sq r hr w =>
    simpa [genMap, hr, Nat.lt_of_succ_lt hr, map_eval₂] using h.ψ_sq r hr w
  | ψ_braid r hr w =>
    have h1 : r + 1 < n := by omega
    have h2 : r < n := by omega
    simpa [genMap, hr, h1, h2, show r + 1 + 1 < n from hr, map_divDiff,
      apply_ite (FreeAlgebra.lift k (genMap e₁ y₁ ψ₁))] using h.ψ_braid r hr w

/-- **The universal property**: elements that satisfy the relations give a map from `R(S)`. -/
noncomputable def lift (h : Relations Q S e₁ y₁ ψ₁) : KLRAlgebra Q S →ₐ[k] A :=
  RingQuot.liftAlgHom k ⟨FreeAlgebra.lift k (genMap e₁ y₁ ψ₁), lift_rel h⟩

theorem lift_mk (h : Relations Q S e₁ y₁ ψ₁) (a : FreeAlgebra k (Gen I n)) :
    lift h (mk Q S a) = FreeAlgebra.lift k (genMap e₁ y₁ ψ₁) a :=
  RingQuot.liftAlgHom_mkAlgHom_apply k _ _ a

@[simp] theorem lift_e (h : Relations Q S e₁ y₁ ψ₁) (w : Fin n → I) : lift h (e Q S w) = e₁ w := by
  rw [e, lift_mk]; simp [genMap]

theorem lift_y (h : Relations Q S e₁ y₁ ψ₁) {r : ℕ} (hr : r < n) : lift h (y Q S r) = y₁ r := by
  rw [y, lift_mk]; simp [genMap, hr]

theorem lift_ψ (h : Relations Q S e₁ y₁ ψ₁) {r : ℕ} (hr : r + 1 < n) :
    lift h (ψ Q S r) = ψ₁ r := by
  rw [ψ, lift_mk]; simp [genMap, hr]

end KLRAlgebra

end Presentation

end MathlibExt.KLR
