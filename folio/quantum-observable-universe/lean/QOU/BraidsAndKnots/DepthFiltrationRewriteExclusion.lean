import Mathlib.RingTheory.Ideal.Maps
import Mathlib.RingTheory.Ideal.Operations
import Mathlib.Tactic.Ring

/-!
# QOU.BraidsAndKnots.DepthFiltrationRewriteExclusion — `[CommRing]` certificate for `qou-zovy` / `qou-hnri`

Formalises over generic commutative rings (`0` `Real.*`, `0` `sorry`) the two
structural exclusions documented in the `"depth"` notation-collision register
(`notation/notation-collisions.md`, beans `qou-zovy`, `qou-hnri`, and audit
`docs/audits/2026-08-16-three-gb-filtrations-one-name.md`):

1. **Rewrite-ideal power exclusion (`J^ℓ = π(I^ℓ) = ⊥` for every `ℓ ≥ 1`)**:
   For any quotient/presentation homomorphism `π : F →+* A` whose kernel contains
   a relation ideal `I ≤ RingHom.ker π` (such as the Hecke + Yang–Baxter presentation
   of `A`), every positive power `I ^ ℓ` (`1 ≤ ℓ`) satisfies `I ^ ℓ ≤ I ≤ ker π`, so
   its projected ideal `Ideal.map π (I ^ ℓ)` in `A` is identically `⊥` (`{0}`).
   Thus the image of powers of the presentation ideal defines a trivial filtration
   above degree `0`.
2. **2-strand Hecke normal-form algebra (`H₂(R, q)`) — centre vs. Coxeter-length-`0` span**:
   In the rank-2 free module `R × R` carrying the Hecke multiplication
   `(a₁ + b₁ σ₁)(a₂ + b₂ σ₁) = (a₁ a₂ + b₁ b₂) + (a₁ b₂ + b₁ a₂ + h b₁ b₂) σ₁`,
   multiplication is associative, unital (`(1, 0)`), and commutative, so the centre
   is all of `R × R`, whereas the Coxeter-length-`0` submodule `F₀ = {(a, 0)}` omits
   `σ₁ = (0, 1)` whenever `(1 : R) ≠ 0` and fails to contain `σ₁² = (1, h)` whenever
   `h ≠ 0`.
-/

namespace QOU.BraidsAndKnots.DepthFiltrationRewriteExclusion

/-- **Rewrite-ideal power exclusion (`qou-zovy` / `qou-hnri`)**:
    if `I : Ideal F` lies in the kernel of a presentation map `π : F →+* A`, then
    for every `ℓ ≥ 1`, the projected filtration step `Ideal.map π (I ^ ℓ)` is `⊥`. -/
theorem rewriteIdealPow_map_eq_bot {F A : Type*} [CommRing F] [CommRing A]
    (π : F →+* A) (I : Ideal F) (hker : I ≤ RingHom.ker π)
    {ℓ : ℕ} (hℓ : 1 ≤ ℓ) :
    Ideal.map π (I ^ ℓ) = ⊥ := by
  have hne : ℓ ≠ 0 := Nat.one_le_iff_ne_zero.mp hℓ
  have hpow : I ^ ℓ ≤ RingHom.ker π := le_trans (Ideal.pow_le_self hne) hker
  rw [eq_bot_iff, Ideal.map_le_iff_le_comap]
  intro x hx
  have hx0 : π x = 0 := RingHom.mem_ker.mp (hpow hx)
  simpa [Ideal.mem_comap] using hx0

/-- Explicit normal-form multiplication on the 2-strand Hecke algebra `H₂(R, q) ≅ R × R`
    in basis `(1, σ₁)` with relation `σ₁² = h σ₁ + 1` (`(0, 1) * (0, 1) = (1, h)`). -/
def heckeH2Mul {R : Type*} [CommRing R] (h : R) (x y : R × R) : R × R :=
  (x.1 * y.1 + x.2 * y.2, x.1 * y.2 + x.2 * y.1 + h * x.2 * y.2)

/-- `heckeH2Mul h` is commutative over any `[CommRing R]`, so every element of
    `H₂(R, q)` is central. -/
theorem heckeH2Mul_comm {R : Type*} [CommRing R] (h : R) (x y : R × R) :
    heckeH2Mul h x y = heckeH2Mul h y x := by
  unfold heckeH2Mul
  ext <;> dsimp <;> ring

/-- `heckeH2Mul h` is associative over any `[CommRing R]`. -/
theorem heckeH2Mul_assoc {R : Type*} [CommRing R] (h : R) (x y z : R × R) :
    heckeH2Mul h (heckeH2Mul h x y) z = heckeH2Mul h x (heckeH2Mul h y z) := by
  unfold heckeH2Mul
  ext <;> dsimp <;> ring

/-- `(1, 0)` is the multiplicative identity of `H₂(R, q)`. -/
theorem heckeH2Mul_one_left {R : Type*} [CommRing R] (h : R) (x : R × R) :
    heckeH2Mul h (1, 0) x = x := by
  rcases x with ⟨a, b⟩
  unfold heckeH2Mul
  ext <;> dsimp <;> ring

/-- The Hecke relation `σ₁² = 1 + h σ₁` in normal-form coordinates: `(0, 1)² = (1, h)`. -/
theorem heckeH2_sigma_sq {R : Type*} [CommRing R] (h : R) :
    heckeH2Mul h (0, 1) (0, 1) = (1, h) := by
  unfold heckeH2Mul
  ext <;> dsimp <;> ring

/-- **Centre vs. Coxeter-length-`0` span at `n = 2` (`qou-zovy`)**:
    in `H₂(R, q)` with `[Nontrivial R]`, `σ₁ = (0, 1)` is central (`heckeH2Mul_comm`)
    yet has nonzero `σ₁`-coordinate (`(0, 1).2 = 1 ≠ 0`), so the centre of `H₂(R, q)`
    is strictly larger than the Coxeter-length-`0` scalar span `{(a, 0)}`, and when
    `h ≠ 0`, `σ₁² = (1, h)` also lies outside `{(a, 0)}`. -/
theorem heckeH2_centre_ne_coxeterZero {R : Type*} [CommRing R] [Nontrivial R]
    (h : R) :
    (∀ y : R × R, heckeH2Mul h (0, 1) y = heckeH2Mul h y (0, 1)) ∧
    ((0 : R), (1 : R)).2 ≠ 0 ∧
    (h ≠ 0 → (heckeH2Mul h (0, 1) (0, 1)).2 ≠ 0) := by
  refine ⟨fun y => heckeH2Mul_comm h (0, 1) y, one_ne_zero, ?_⟩
  intro hh
  rw [heckeH2_sigma_sq]
  exact hh

end QOU.BraidsAndKnots.DepthFiltrationRewriteExclusion
