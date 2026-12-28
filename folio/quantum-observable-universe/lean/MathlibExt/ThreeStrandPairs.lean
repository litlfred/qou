/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.BraidModular
import Mathlib.Algebra.Group.Conj
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Group

set_option autoImplicit false

/-!
# Two photons on three strands

`a`, `b` are the two crossings of three strands, `Δ = a * b * a` is the electron word and
`V = a * b⁻¹` the photon vertex.

* `electron_not_conj`: no product of two photon words is conjugate to the electron word, because the
  crossing sum of a product is at most two and that of the electron is three;
* `hopf_word`, `hopf_word_comm`: the two products of `a` and `V` are conjugate to each other and are
  `a² b⁻¹`; the electron word is conjugate to `a² b`;
* `vertex_mul_right`, `vertex_mul_left`: `V b = a` and `b V` is conjugate to `a`;
* `photon_pair_conj_iff`, `photon_pair_words`: in the braid group exactly two of the sixteen products
  are conjugate to `a² b⁻¹`;
* `IsBlock`: two crossings in an algebra with a cyclic functional that has the values of the trace on
  the two-dimensional block; `exists_block` gives that block on `R × R`;
* `reading_statement`: what the electron word reads in two photons, what changes when the photons are
  exchanged, and the values of the single words.
-/

namespace MathlibExt.ThreeStrandPairs

section Group

variable {G : Type*} [Group G]

/-- The four words of a photon. -/
def word (a b : G) : Fin 4 → G := ![1, a, b, a * b⁻¹]

/-- A crossing count is a homomorphism to the integers that is one on both crossings. No product of
two photon words is conjugate to the electron word. -/
theorem electron_not_conj {a b : G} (w : G →* Multiplicative ℤ)
    (ha : w a = Multiplicative.ofAdd 1) (hb : w b = Multiplicative.ofAdd 1) (i j : Fin 4) :
    ¬ IsConj (word a b i * word a b j) (a * b * a) := by
  intro h
  have h1 := isConj_iff_eq.1 (w.map_isConj h)
  fin_cases i <;> fin_cases j <;> simp [word, ha, hb] at h1 <;> revert h1 <;> decide

/-- A crossing followed by the vertex. -/
theorem hopf_word (a b : G) : a * (a * b⁻¹) = a ^ 2 * b⁻¹ := by rw [pow_two, mul_assoc]

/-- The two orders are conjugate. -/
theorem hopf_word_comm (a b : G) : IsConj (a * (a * b⁻¹)) (a * b⁻¹ * a) :=
  isConj_iff.2 ⟨a⁻¹, by group⟩

/-- The electron word is conjugate to `a² b`. -/
theorem electron_conj (a b : G) : IsConj (a ^ 2 * b) (a * b * a) :=
  isConj_iff.2 ⟨a⁻¹, by group⟩

theorem vertex_mul_right (a b : G) : a * b⁻¹ * b = a := by group

theorem vertex_mul_left (a b : G) : IsConj a (b * (a * b⁻¹)) :=
  isConj_iff.2 ⟨b, by group⟩

end Group

section Reading

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- **A block of two crossings**: invertible elements `a`, `b` of an algebra with the braid relation
and `x² = h x + 1` for each, and a linear function `t` that is cyclic, with `t 1 = 2`, `t a = h` and
`t (a b) = -1`. The trace on the two-dimensional block is one (`exists_block`). -/
structure IsBlock (h : R) (a b : Eˣ) (t : E → R) : Prop where
  sq_a : (a : E) * a = h • (a : E) + 1
  sq_b : (b : E) * b = h • (b : E) + 1
  braid : (b : E) * (a * b) = a * (b * a)
  add : ∀ x y : E, t (x + y) = t x + t y
  smul : ∀ (r : R) (x : E), t (r • x) = r * t x
  cyclic : ∀ x y : E, t (x * y) = t (y * x)
  one : t 1 = 2
  crossing : t a = h
  two : t ((a : E) * b) = -1

/-- The photon, in the algebra. -/
def photon (a b : Eˣ) (x y z : R) : E :=
  1 + x • (a : E) + y • (b : E) + z • ((a : E) * (b⁻¹ : Eˣ))

/-- If `x² = h x + 1` then the inverse is `x - h`. -/
theorem inv_eq {h : R} {a : Eˣ} (ha : (a : E) * a = h • (a : E) + 1) :
    ((a⁻¹ : Eˣ) : E) = (a : E) - h • 1 := by
  rw [Units.inv_eq_of_mul_eq_one_right]
  rw [mul_sub, ha, mul_smul_comm, mul_one]; abel

namespace IsBlock

variable {h : R} {a b : Eˣ} {t : E → R} (H : IsBlock h a b t)
include H

theorem sub (x y : E) : t (x - y) = t x - t y := by
  have := H.add (x - y) y
  rw [sub_add_cancel] at this
  linear_combination -this

theorem sq_a' (x : E) : (a : E) * (a * x) = h • (a * x) + x := by
  rw [← mul_assoc, H.sq_a, add_mul, one_mul, smul_mul_assoc]

theorem sq_b' (x : E) : (b : E) * (b * x) = h • (b * x) + x := by
  rw [← mul_assoc, H.sq_b, add_mul, one_mul, smul_mul_assoc]

theorem braid' (x : E) : (b : E) * (a * (b * x)) = a * (b * (a * x)) := by
  have := congrArg (· * x) H.braid
  simpa only [mul_assoc] using this

theorem two' : t ((b : E) * a) = -1 := by rw [H.cyclic, H.two]

/-- The second crossing has the value of the first. -/
theorem crossing' : t (b : E) = h := by
  have h1 : t ((a : E) * (b * a)) = h * t ((b : E) * a) + t (b : E) := by
    rw [H.cyclic, mul_assoc, H.sq_a, mul_add, mul_one, mul_smul_comm, H.add, H.smul]
  have h2 : t ((b : E) * (a * b)) = h * t ((a : E) * b) + t (a : E) := by
    rw [H.cyclic, mul_assoc, H.sq_b, mul_add, mul_one, mul_smul_comm, H.add, H.smul]
  rw [H.braid, h1, H.two, H.two', H.crossing] at h2
  linear_combination h2

/-- The electron word has value zero. -/
theorem electron : t ((a : E) * (b * a)) = 0 := by
  rw [H.cyclic, mul_assoc, H.sq_a, mul_add, mul_one, mul_smul_comm, H.add, H.smul,
    H.two', H.crossing']
  ring

/-- **Two photons read by the electron word.** -/
theorem two_photons_read (x y z x' y' z' : R) :
    t (a * b * a * (photon a b x y z * photon a b x' y' z'))
      = -(x + y) - (x' + y') - h * (x + y) * (x' + y')
        - x * z' - z * y' + (h ^ 2 + 2) * (y * z' + z * x') := by
  simp only [photon, inv_eq H.sq_b, mul_add, add_mul, mul_sub, sub_mul, mul_one, one_mul,
    smul_mul_assoc, mul_smul_comm, mul_assoc, H.sq_a, H.sq_b, H.braid, H.sq_a', H.sq_b', H.braid',
    smul_add, smul_sub, H.add, H.sub, H.smul, H.one, H.crossing, H.crossing',
    H.two, H.two', H.electron]
  ring

/-- **The positron word reads the same.** -/
theorem positron_read (x y z x' y' z' : R) :
    t (((a * b * a)⁻¹ : Eˣ) * (photon a b x y z * photon a b x' y' z'))
      = t (a * b * a * (photon a b x y z * photon a b x' y' z')) := by
  rw [H.two_photons_read]
  simp only [mul_inv_rev, Units.val_mul, photon, inv_eq H.sq_a, inv_eq H.sq_b, mul_add, add_mul,
    mul_sub, sub_mul, mul_one, one_mul,
    smul_mul_assoc, mul_smul_comm, mul_assoc, H.sq_a, H.sq_b, H.braid, H.sq_a', H.sq_b', H.braid',
    smul_add, smul_sub, H.add, H.sub, H.smul, H.one, H.crossing, H.crossing',
    H.two, H.two', H.electron]
  ring

/-- The word `a² b⁻¹`. -/
theorem hopf : t (a * a * (b⁻¹ : Eˣ)) = -h * (h ^ 2 + 2) := by
  simp only [inv_eq H.sq_b, mul_sub, add_mul, mul_one, one_mul,
    smul_mul_assoc, mul_smul_comm, H.sq_a, smul_add, H.add, H.sub, H.smul, H.one,
    H.crossing, H.crossing', H.two]
  ring

end IsBlock

/-- The crossing `σ₀` on pairs, `(x, y) ↦ (q x + y, -p y)`, where `p` is the inverse of `q`. -/
def crossing₀ (q p : R) : Module.End R (R × R) :=
  q • (LinearMap.inl R R R ∘ₗ LinearMap.fst R R R) + LinearMap.inl R R R ∘ₗ LinearMap.snd R R R
    - p • (LinearMap.inr R R R ∘ₗ LinearMap.snd R R R)

/-- The crossing `σ₁` on pairs, `(x, y) ↦ (-p x, x + q y)`. -/
def crossing₁ (q p : R) : Module.End R (R × R) :=
  q • (LinearMap.inr R R R ∘ₗ LinearMap.snd R R R) + LinearMap.inr R R R ∘ₗ LinearMap.fst R R R
    - p • (LinearMap.inl R R R ∘ₗ LinearMap.fst R R R)

theorem trace_corner (f : R × R →ₗ[R] R) (g : R →ₗ[R] R × R) :
    LinearMap.trace R (R × R) (g ∘ₗ f) = f (g 1) := by
  nontriviality R
  rw [LinearMap.trace_comp_comm']
  have : f ∘ₗ g = (f (g 1)) • LinearMap.id := by ext; simp
  rw [this, map_smul, LinearMap.trace_id]; simp

/-- **The two-dimensional block is a block**: the two crossings on pairs, with the trace of
`R × R`. -/
theorem exists_block {q p : R} (hq : q * p = 1) :
    ∃ a b : (Module.End R (R × R))ˣ, (a : Module.End R (R × R)) = crossing₀ q p ∧
      (b : Module.End R (R × R)) = crossing₁ q p ∧
      IsBlock (q - p) a b (LinearMap.trace R (R × R)) := by
  have ha : crossing₀ q p * crossing₀ q p = (q - p) • crossing₀ q p + 1 := by
    ext <;> simp [crossing₀] <;> first | ring1 | linear_combination hq
  have hb : crossing₁ q p * crossing₁ q p = (q - p) • crossing₁ q p + 1 := by
    ext <;> simp [crossing₁] <;> first | ring1 | linear_combination hq
  have hp : p * q = 1 := by rw [mul_comm, hq]
  have key : ∀ f : Module.End R (R × R), f * f = (q - p) • f + 1 →
      f * (f - (q - p) • 1) = 1 ∧ (f - (q - p) • 1) * f = 1 := fun f hf => by
    constructor
    · rw [mul_sub, hf, mul_smul_comm, mul_one]; abel
    · rw [sub_mul, hf, smul_mul_assoc, one_mul]; abel
  refine ⟨⟨_, _, (key _ ha).1, (key _ ha).2⟩, ⟨_, _, (key _ hb).1, (key _ hb).2⟩, rfl, rfl,
    ha, hb, ?_, map_add _, map_smul _, LinearMap.trace_mul_comm R, ?_, ?_, ?_⟩
  · ext <;> simp [crossing₀, crossing₁, hq, hp]
  · nontriviality R
    rw [LinearMap.trace_one]; simp
  · simp [crossing₀, trace_corner]
  · have h1 : crossing₀ q p * crossing₁ q p
        = q • ((crossing₀ q p ∘ₗ LinearMap.inr R R R) ∘ₗ LinearMap.snd R R R)
          + (crossing₀ q p ∘ₗ LinearMap.inr R R R) ∘ₗ LinearMap.fst R R R
          - p • ((crossing₀ q p ∘ₗ LinearMap.inl R R R) ∘ₗ LinearMap.fst R R R) := by
      ext <;> simp [crossing₀, crossing₁, hq, hp]
    change LinearMap.trace R (R × R) (crossing₀ q p * crossing₁ q p) = -1
    rw [h1]
    simp only [map_add, map_sub, map_smul, trace_corner]
    simp [crossing₀, hq, hp]

/-- **What the electron reads**, every item of the proposition: the polynomial, the change under
exchanging the photons, the positron word, the single words, and that the two-dimensional block is
an instance. -/
theorem reading_statement {q p : R} (hq : q * p = 1) :
    (∀ (a b : Eˣ) (t : E → R), IsBlock (q - p) a b t →
      (∀ x y z x' y' z' : R,
        t (a * b * a * (photon a b x y z * photon a b x' y' z'))
          = -(x + y) - (x' + y') - (q - p) * (x + y) * (x' + y')
            - x * z' - z * y' + (q ^ 2 + p ^ 2) * (y * z' + z * x')) ∧
      (∀ x y z x' y' z' : R,
        t (a * b * a * (photon a b x y z * photon a b x' y' z'))
            - t (a * b * a * (photon a b x' y' z' * photon a b x y z))
          = (q ^ 2 + 1 + p ^ 2) * (z * (x' - y') - z' * (x - y))) ∧
      (∀ x y z x' y' z' : R,
        t (((a * b * a)⁻¹ : Eˣ) * (photon a b x y z * photon a b x' y' z'))
          = t (a * b * a * (photon a b x y z * photon a b x' y' z'))) ∧
      (t (a * b * a) = 0 ∧ t (a * a * (b⁻¹ : Eˣ)) = -(q - p) * (q ^ 2 + p ^ 2) ∧ t a = q - p)) ∧
    ∃ a b : (Module.End R (R × R))ˣ, (a : Module.End R (R × R)) = crossing₀ q p ∧
      (b : Module.End R (R × R)) = crossing₁ q p ∧
      IsBlock (q - p) a b (LinearMap.trace R (R × R)) := by
  refine ⟨fun a b t H => ⟨fun x y z x' y' z' => ?_, fun x y z x' y' z' => ?_, H.positron_read,
    ?_, ?_, H.crossing⟩, exists_block hq⟩
  · rw [H.two_photons_read]; linear_combination (-2 * (y * z' + z * x')) * hq
  · rw [H.two_photons_read, H.two_photons_read]
    linear_combination (-2 * (y * z' + z * x' - y' * z - z' * x)) * hq
  · rw [mul_assoc]; exact H.electron
  · rw [H.hopf]; linear_combination 2 * (q - p) * hq

end Reading

section Braid

open BraidModular

/-- The crossing sum on the braid group of three strands. -/
def crossingSum : B3 →* Multiplicative ℤ :=
  PresentedGroup.toGroup (f := fun _ => Multiplicative.ofAdd 1) (by
    intro r hr; simp only [braidRels, Set.mem_singleton_iff] at hr; subst hr; simp [← mul_assoc])

theorem crossingSum_σ₁ : crossingSum σ₁ = Multiplicative.ofAdd 1 := PresentedGroup.toGroup.of _
theorem crossingSum_σ₂ : crossingSum σ₂ = Multiplicative.ofAdd 1 := PresentedGroup.toGroup.of _

/-- The cycle `0 → 1 → 2 → 3 → 0`. -/
def fourCycle : Equiv.Perm (Fin 4) := Equiv.swap 0 1 * Equiv.swap 1 2 * Equiv.swap 2 3

/-- The cycle `0 → 1 → 3 → 2 → 0`. -/
def fourCycle' : Equiv.Perm (Fin 4) := Equiv.swap 0 1 * Equiv.swap 1 3 * Equiv.swap 3 2

/-- The braid group of three strands acts on four points: `σ₀` and `σ₁` go to two four-cycles. -/
def onFourPoints : B3 →* Equiv.Perm (Fin 4) :=
  PresentedGroup.toGroup (f := fun i => if i = 0 then fourCycle else fourCycle') (by
    intro r hr; simp only [braidRels, Set.mem_singleton_iff] at hr; subst hr; simp; decide)

theorem onFourPoints_σ₁ : onFourPoints σ₁ = fourCycle := PresentedGroup.toGroup.of _
theorem onFourPoints_σ₂ : onFourPoints σ₂ = fourCycle' := PresentedGroup.toGroup.of _

/-- The word `σ₀² σ₁⁻¹` is conjugate to a product of two photon words only for the two products of
`σ₀` and the vertex. The word has crossing sum one and exchanges two of the four points; the other
products of crossing sum one are conjugate to a crossing, which moves all four. -/
theorem photon_pair_conj_iff (i j : Fin 4) :
    IsConj (word σ₁ σ₂ i * word σ₁ σ₂ j) (σ₁ ^ 2 * σ₂⁻¹) ↔ (i = 1 ∧ j = 3) ∨ (i = 3 ∧ j = 1) := by
  constructor
  · intro h
    have hs := isConj_iff_eq.1 (crossingSum.map_isConj h)
    obtain ⟨c, hc⟩ := isConj_iff.1 (onFourPoints.map_isConj h)
    have h2 : onFourPoints (word σ₁ σ₂ i * word σ₁ σ₂ j) ^ 2 = 1 := by
      have h3 : (c * onFourPoints (word σ₁ σ₂ i * word σ₁ σ₂ j) * c⁻¹) ^ 2 = 1 := by
        rw [hc, map_mul, map_pow, map_inv, onFourPoints_σ₁, onFourPoints_σ₂]; decide
      rwa [conj_pow, conj_eq_one_iff] at h3
    fin_cases i <;> fin_cases j <;>
      simp [word, crossingSum_σ₁, crossingSum_σ₂, onFourPoints_σ₁, onFourPoints_σ₂] at hs h2 ⊢ <;>
      first | (exact absurd hs (by decide)) | (exact absurd h2 (by decide))
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · have h : word σ₁ σ₂ 1 * word σ₁ σ₂ 3 = σ₁ ^ 2 * σ₂⁻¹ := hopf_word σ₁ σ₂
      rw [h]
    · have h := (hopf_word_comm σ₁ σ₂).symm
      rw [hopf_word] at h
      simpa [word] using h

/-- **Two photon words on three strands**, every item of the proposition: none of the sixteen
products is conjugate to the electron word; exactly two are conjugate to `σ₀² σ₁⁻¹`; the electron
word is conjugate to `σ₀² σ₁`; and a crossing `σ₁` followed or preceded by the vertex is conjugate
to one crossing. -/
theorem photon_pair_words :
    (∀ i j, ¬ IsConj (word σ₁ σ₂ i * word σ₁ σ₂ j) (σ₁ * σ₂ * σ₁)) ∧
    (∀ i j, IsConj (word σ₁ σ₂ i * word σ₁ σ₂ j) (σ₁ ^ 2 * σ₂⁻¹) ↔
      (i = 1 ∧ j = 3) ∨ (i = 3 ∧ j = 1)) ∧
    IsConj (σ₁ ^ 2 * σ₂) (σ₁ * σ₂ * σ₁) ∧
    (σ₁ * σ₂⁻¹ * σ₂ = σ₁ ∧ IsConj σ₁ (σ₂ * (σ₁ * σ₂⁻¹))) :=
  ⟨electron_not_conj crossingSum crossingSum_σ₁ crossingSum_σ₂, photon_pair_conj_iff,
    electron_conj σ₁ σ₂, vertex_mul_right σ₁ σ₂, vertex_mul_left σ₁ σ₂⟩

end Braid

end MathlibExt.ThreeStrandPairs
