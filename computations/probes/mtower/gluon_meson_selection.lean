/-
Gluon / meson selection: the decisive finite lemmas. Pre-registered in
`gluon_meson_selection_preregistration.md`. Sorry-free; standard axioms.

* `gen_inv`, `word_isUnit`  (criterion b) every Hecke generator is a unit, σ (σ − h) = 1 = (σ − h) σ, so every
                            braid word is a unit, and `unit_image_ne_zero` its image in any nonzero block
                            (ring hom to a nontrivial ring) is nonzero. Block support therefore cannot tell
                            colour singlet from adjoint: every word meets every block.
* `psi_quad`, `psi_braid`   (criterion f) ψ(σ) = h − σ satisfies the Hecke quadratic, and ψ preserves the braid
                            relation, so ψ extends to an automorphism (on generators; the extension is the
                            standard universal property of the presentation, cited). It swaps the two 3×3
                            blocks of H₄(q) (exact check at q = 2 in `gluon_meson_selection_probe.py`).
* `comps_*`                 (criterion a) closure component counts of the candidate words (cycles of the
                            underlying permutation), by `decide`.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Commute.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination

namespace GluonMeson

section Hecke

variable {A : Type*} [Ring A]

/-- σ (σ − h) = 1 and (σ − h) σ = 1 when σ² = hσ + 1 and h commutes with σ. -/
theorem gen_inv (σ h : A) (hc : h * σ = σ * h) (hq : σ * σ = h * σ + 1) :
    σ * (σ - h) = 1 ∧ (σ - h) * σ = 1 := by
  constructor
  · rw [mul_sub, hq, ← hc]; abel
  · rw [sub_mul, hq]; abel

theorem gen_isUnit (σ h : A) (hc : h * σ = σ * h) (hq : σ * σ = h * σ + 1) : IsUnit σ :=
  ⟨⟨σ, σ - h, (gen_inv σ h hc hq).1, (gen_inv σ h hc hq).2⟩, rfl⟩

/-- A word in units is a unit. -/
theorem word_isUnit (l : List A) (hl : ∀ x ∈ l, IsUnit x) : IsUnit l.prod := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.prod_cons]
    exact (hl a (by simp)).mul (ih fun x hx => hl x (by simp [hx]))

/-- The image of a unit in a nontrivial ring (e.g. a Wedderburn block) is nonzero. -/
theorem unit_image_ne_zero {B : Type*} [Ring B] [Nontrivial B] (f : A →+* B) {x : A} (hx : IsUnit x) :
    f x ≠ 0 :=
  (hx.map f).ne_zero

/-- ψ(σ) = h − σ satisfies the same quadratic. -/
theorem psi_quad (σ h : A) (hc : h * σ = σ * h) (hq : σ * σ = h * σ + 1) :
    (h - σ) * (h - σ) = h * (h - σ) + 1 := by
  have : (h - σ) * (h - σ) = h * h - h * σ - σ * h + σ * σ := by noncomm_ring
  rw [this, hq, ← hc]; noncomm_ring

/-- ψ preserves the braid relation: h − σ = −σ⁻¹, and inversion reverses a palindromic relation. -/
theorem psi_braid (a b h : A) (ha : h * a = a * h) (hb : h * b = b * h)
    (qa : a * a = h * a + 1) (qb : b * b = h * b + 1) (br : a * b * a = b * a * b) :
    (h - a) * (h - b) * (h - a) = (h - b) * (h - a) * (h - b) := by
  -- a' = a − h and b' = b − h are two-sided inverses of a and b
  obtain ⟨ia1, ia2⟩ := gen_inv a h ha qa
  obtain ⟨ib1, ib2⟩ := gen_inv b h hb qb
  set a' := a - h
  set b' := b - h
  -- (a' b' a') (a b a) = 1 and (b' a' b') (b a b) = 1, and aba = bab
  have L : a' * b' * a' * (a * b * a) = 1 := by
    calc a' * b' * a' * (a * b * a) = a' * b' * (a' * a) * b * a := by noncomm_ring
      _ = a' * (b' * b) * a := by rw [ia2]; noncomm_ring
      _ = 1 := by rw [ib2, mul_one, ia2]
  have R' : (b * a * b) * (b' * a' * b') = 1 := by
    calc (b * a * b) * (b' * a' * b') = b * a * (b * b') * a' * b' := by noncomm_ring
      _ = b * (a * a') * b' := by rw [ib1]; noncomm_ring
      _ = 1 := by rw [ia1, mul_one, ib1]
  have key : a' * b' * a' = b' * a' * b' := by
    calc a' * b' * a' = a' * b' * a' * ((b * a * b) * (b' * a' * b')) := by rw [R', mul_one]
      _ = (a' * b' * a' * (a * b * a)) * (b' * a' * b') := by rw [br]; noncomm_ring
      _ = b' * a' * b' := by rw [L, one_mul]
  have e1 : h - a = -a' := by simp [a']
  have e2 : h - b = -b' := by simp [b']
  rw [e1, e2]
  simp only [neg_mul, mul_neg, neg_neg]
  rw [key]

end Hecke

/-! ### Closure components (criterion a) -/

/-- Strand permutation of a 3-braid word given by generator indices (exponent parity only). -/
def permOf : List (Fin 2) → Fin 3 → Fin 3
  | [] => id
  | g :: w => fun i => permOf w (if g = 0 then Equiv.swap (0 : Fin 3) 1 i else Equiv.swap (1 : Fin 3) 2 i)

/-- Number of cycles of a permutation of Fin 3 (closure components). -/
def cycles3 (p : Fin 3 → Fin 3) : ℕ :=
  ((List.finRange 3).filter fun i => decide (∀ k : Fin 3, (k.val < i.val) →
    ¬ (p k = i ∨ p (p k) = i))).length

-- words listed by the generators with odd exponent (even powers do not move strands)
theorem comps_Lplus : cycles3 (permOf [0, 1]) = 1 := by decide
theorem comps_Lminus : cycles3 (permOf [1, 0]) = 1 := by decide
theorem comps_V : cycles3 (permOf [0, 1]) = 1 := by decide
theorem comps_s1 : cycles3 (permOf [1]) = 2 := by decide
theorem comps_s0sq_B3 : cycles3 (permOf []) = 3 := by decide
theorem comps_s0sq_s1 : cycles3 (permOf [1]) = 2 := by decide
/-- M1 = (σ₀σ₁)²σ₁σ₀: odd-exponent letters σ₀ σ₁ σ₀ σ₀ (σ₁² is even). -/
theorem comps_M1 : cycles3 (permOf [0, 1, 0, 0]) = 1 := by decide

end GluonMeson
