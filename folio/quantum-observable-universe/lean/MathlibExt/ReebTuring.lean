import MathlibExt.ReebMachine
import Mathlib.Computability.Partrec

/-!
# Coding configurations by two numbers

Recovering a configuration from its two numbers, and the explicit fraction `num / den` of an input word,
computed by a primitive recursive function. Used in `QOU/Transcendental/MathlibExt/ReebFlow/Simulation/`.
-/

set_option autoImplicit false

open Set Turing Complex
open scoped ContDiff

noncomputable section

namespace MathlibExt.TapeBlocks

section digits

variable {A : Type*} {d : A → ℕ} {m : ℕ}

/-- Symbols and pairs of sequences are recovered from the two numbers `3 κ(c) + e(T₀, T₁, …)` and
`e(T₋₁, T₋₂, …)`, for every injective map `e` of the sequences into `[0, 1]`. -/
theorem pair_injective {C : Type*} {κ : C → ℕ} {e : (ℕ → A) → ℝ} (hκ : Function.Injective κ)
    (he : Function.Injective e) (hm : ∀ u, e u ∈ Icc (0 : ℝ) 1) {c c' : C} {T T' : ℤ → A}
    (h1 : 3 * κ c + e (fun i => T i) = 3 * κ c' + e fun i => T' i)
    (h2 : e (fun i => T (-1 - i)) = e fun i => T' (-1 - i)) : (c, T) = (c', T') := by
  have k1 := hm fun i : ℕ => T i
  have k2 := hm fun i : ℕ => T' i
  have hc : κ c = κ c' := by
    rcases lt_trichotomy (κ c) (κ c') with h | h | h
    · have : (κ c : ℝ) + 1 ≤ κ c' := by exact_mod_cast h
      linarith [k1.1, k1.2, k2.1, k2.2]
    · exact h
    · have : (κ c' : ℝ) + 1 ≤ κ c := by exact_mod_cast h
      linarith [k1.1, k1.2, k2.1, k2.2]
  rw [hc] at h1
  have e1 := he (add_left_cancel h1)
  have e2 := he h2
  refine Prod.ext (hκ hc) (funext fun i => ?_)
  rcases le_or_gt 0 i with hi | hi
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hi
    exact congrFun e1 n
  · obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ -1 - i by omega)
    have := congrFun e2 n
    try simp only at this
    rwa [show (-1 : ℤ) - n = i by omega] at this

/-- Numerator and denominator of the number whose digits are the entries of a list. -/
def horner {Γ : Type*} (g : Γ → ℕ) (B : ℕ) (l : List Γ) : ℕ × ℕ :=
  l.foldr (fun a s => (2 * g a * s.2 + s.1, B * s.2)) (0, 1)

theorem horner_pos {Γ : Type*} (g : Γ → ℕ) {B : ℕ} (hB : 0 < B) (l : List Γ) : 0 < (horner g B l).2 := by
  induction l with
  | nil => simp [horner]
  | cons a l ih => exact Nat.mul_pos hB ih

theorem primrec_horner {Γ : Type*} [Primcodable Γ] {g : Γ → ℕ} (hg : Primrec g) (B : ℕ) :
    Primrec (horner g B) := by
  refine Primrec.list_foldr (h := fun _ p => (2 * g p.1 * p.2.2 + p.2.1, B * p.2.2)) Primrec.id
    (Primrec.const _) ?_
  have h1 : Primrec fun p : List Γ × Γ × ℕ × ℕ => p.2.2.2 := Primrec.snd.comp (Primrec.snd.comp Primrec.snd)
  have h2 : Primrec fun p : List Γ × Γ × ℕ × ℕ => p.2.2.1 := Primrec.fst.comp (Primrec.snd.comp Primrec.snd)
  have h3 : Primrec fun p : List Γ × Γ × ℕ × ℕ => g p.2.1 := hg.comp (Primrec.fst.comp Primrec.snd)
  exact ((Primrec.nat_add.comp (Primrec.nat_mul.comp (Primrec.nat_mul.comp (Primrec.const 2) h3) h1) h2).pair
    (Primrec.nat_mul.comp (Primrec.const B) h1))

end digits

end MathlibExt.TapeBlocks

namespace MathlibExt.SliceFlow

open MathlibExt.ReebSphere MathlibExt.ReversibleTape MathlibExt.TapeBlocks

variable {Γ Λ : Type*} [Inhabited Γ] [Inhabited Λ]

/-- The blank cell to the right of the start. -/
def filler (Γ Λ : Type*) [Inhabited Γ] : Cell Γ Λ := (default, some none, false)

/-- The numerator of the first coordinate of the starting point of a word. -/
def num (κ₀ : ℕ) (d : Cell Γ Λ → ℕ) (m : ℕ) (l : List Γ) : ℕ :=
  (3 * κ₀ * (2 * m) + 2 * d (l.headI, none, false)) * (horner (fun a => d (a, some none, false)) (2 * m) l.tail).2 +
    (horner (fun a => d (a, some none, false)) (2 * m) l.tail).1

/-- The denominator of the first coordinate of the starting point of a word. -/
def den (N : ℕ) (d : Cell Γ Λ → ℕ) (m : ℕ) (l : List Γ) : ℕ :=
  N * (2 * m) * (horner (fun a => d (a, some none, false)) (2 * m) l.tail).2

end MathlibExt.SliceFlow
