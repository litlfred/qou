/-
  A concrete model of `H₃(q)`: its left regular representation (owner ruling 2026-11-25,
  "Fix - no lean model of H₃(q), only abstract algebras satisfying its relations").

  Basis of `H₃(q)`, in this order: `T_e, T_0, T_1, T_01, T_10, T_010` (indices 0–5), where
  `T_010 = σ₀σ₁σ₀`. `heckeL0 h`, `heckeL1 h` are left multiplication by `σ₀`, `σ₁` in this
  basis, as linear endomorphisms of `R⁶ = Fin 6 → R`, with `h = q − q⁻¹`. The Hecke relation `σᵢ² = hσᵢ + 1` and the
  braid relation hold for every `h` in any commutative ring (`model_rel`), so every abstract
  theorem stated for `HeckeH3Rel` applies here.

  Since `X · T_e = X` in the regular representation, `X` applied to the basis vector `T_e`
  is that element's coordinate vector in the basis above (`coord_*`). That turns the measured
  photon facts of `docs/audits/2026-11-25-photon-jet-and-hearing-the-shape.md` into theorems
  over any commutative ring `R` (§7c), most of them without any non-degeneracy hypothesis:

  1. `1, σ₀, σ₁, V` are linearly independent (`F1_independent`), and the elements of
     `F₁ = span{1, σ₀, σ₁, V}` are exactly those with coordinates 4 and 5 zero (`F1_coords`).
  2. `1, V, V²` are linearly independent (`one_V_V2_independent`). This discharges the
     hypothesis of `QOU.PhotonTangent.borromean_weights_forced` in the model
     (`borromean_weights_forced_model`).
  3. `σ₀σ₁ − σ₁σ₀ ∉ F₁` (`commutator_not_mem_F1`): the photon filtration's graded piece is
     not commutative.
  4. The mirror vertex `σ₁σ₀⁻¹` is not in `W = span{σ₀, σ₁, V}` (`mirror_not_mem_W`), so
     `W ≠ W′`.
  5. Two photons span everything: `σ₁σ₀` and `σ₀σ₁σ₀ = Vσ₀ + h²σ₀ + h` are in `F₂`
     (`electron_eq`, abstract identity), so `F₂ = H₃`.
  6. **Normaliser of `F₁` = centre** (`normaliser_F1_central`): if `X = Σ cᵢTᵢ` and
     `[X, σ₀]`, `[X, σ₁]` lie in `F₁`, then `X` commutes with `σ₀` and `σ₁`.

  -- Ref: [iwahori1964] https://doi.org/10.15083/00039809
  -- Ref: [kassel2008] https://doi.org/10.1007/978-0-387-68548-9
-/
import QOU.StandardModel.PhotonTangent
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.Module.Submodule.Bilinear
import Mathlib.Tactic.NoncommRing

namespace QOU.HeckeH3Model

open QOU.Mass.BorromeanPhotonFactorisation

variable {R : Type*} [CommRing R]

/-- The model algebra: `R`-linear endomorphisms of `R⁶`. -/
abbrev M6 (R : Type*) [CommRing R] := Module.End R (Fin 6 → R)

/-- A linear endomorphism of `R⁶` from a formula. -/
def ofFun (f : (Fin 6 → R) → Fin 6 → R) (hadd : ∀ v w, f (v + w) = f v + f w)
    (hsmul : ∀ (c : R) v, f (c • v) = c • f v) : M6 R :=
  { toFun := f, map_add' := hadd, map_smul' := hsmul }

/-- Left multiplication by `σ₀`. -/
def heckeL0 (h : R) : M6 R :=
  ofFun (fun v => ![v 1, v 0 + h * v 1, v 3, v 2 + h * v 3, v 5, v 4 + h * v 5])
    (fun v w => by funext i; fin_cases i <;> simp <;> ring)
    (fun c v => by funext i; fin_cases i <;> simp <;> ring)

/-- Left multiplication by `σ₁`. -/
def heckeL1 (h : R) : M6 R :=
  ofFun (fun v => ![v 2, v 4, v 0 + h * v 2, v 5, v 1 + h * v 4, v 3 + h * v 5])
    (fun v w => by funext i; fin_cases i <;> simp <;> ring)
    (fun c v => by funext i; fin_cases i <;> simp <;> ring)

@[simp] theorem heckeL0_apply (h : R) (v : Fin 6 → R) :
    heckeL0 h v = ![v 1, v 0 + h * v 1, v 3, v 2 + h * v 3, v 5, v 4 + h * v 5] := rfl

@[simp] theorem heckeL1_apply (h : R) (v : Fin 6 → R) :
    heckeL1 h v = ![v 2, v 4, v 0 + h * v 2, v 5, v 1 + h * v 4, v 3 + h * v 5] := rfl

/-- **The model satisfies the `H₃(q)` relations** for every `h`. -/
theorem model_rel (h : R) : HeckeH3Rel h (heckeL0 h) (heckeL1 h) where
  quad_a := by
    ext v i; fin_cases i <;> simp [Module.End.mul_apply] <;> ring
  quad_b := by
    ext v i; fin_cases i <;> simp [Module.End.mul_apply] <;> ring
  braid := by
    ext v i; fin_cases i <;> simp [Module.End.mul_apply] <;> ring

/-- The basis vector `T_e`. -/
def te : Fin 6 → R := ![1, 0, 0, 0, 0, 0]

/-- Coordinates of an element of the model: its value on `T_e`. -/
def coord (X : M6 R) : Fin 6 → R := X te

/-- The vertex `V = σ₀σ₁⁻¹` in the model. -/
abbrev modelV (h : R) : M6 R := vertex h (heckeL0 h) (heckeL1 h)

/-- Coordinates of `c₀ + c₁σ₀ + c₂σ₁ + c₃V`: `(c₀, c₁ − hc₃, c₂, c₃, 0, 0)`. -/
theorem coord_F1 (h c₀ c₁ c₂ c₃ : R) (i : Fin 6) :
    coord (c₀ • (1 : M6 R) + c₁ • heckeL0 h + c₂ • heckeL1 h + c₃ • modelV h) i
      = ![c₀, c₁ - h * c₃, c₂, c₃, 0, 0] i := by
  fin_cases i <;> simp [coord, te, vertex, Module.End.mul_apply] <;> ring

/-- **`1, σ₀, σ₁, V` are linearly independent** in the model, over any commutative ring. -/
theorem F1_independent (h : R) {c₀ c₁ c₂ c₃ : R}
    (hz : c₀ • (1 : M6 R) + c₁ • heckeL0 h + c₂ • heckeL1 h + c₃ • modelV h = 0) :
    c₀ = 0 ∧ c₁ = 0 ∧ c₂ = 0 ∧ c₃ = 0 := by
  have e : ∀ i, ![c₀, c₁ - h * c₃, c₂, c₃, 0, 0] i = 0 := fun i => by
    rw [← coord_F1, hz]; rfl
  have e0 := e 0; have e1 := e 1; have e2 := e 2; have e3 := e 3
  simp at e0 e1 e2 e3
  refine ⟨e0, ?_, e2, e3⟩
  rw [e3, mul_zero, sub_zero] at e1; exact e1

/-- **The three commutators are linearly independent**, for every `h`. -/
theorem commutators_independent (h : R) {r s t : R}
    (hz : r • (heckeL0 h * heckeL1 h - heckeL1 h * heckeL0 h) +
      s • (heckeL0 h * modelV h - modelV h * heckeL0 h) +
      t • (heckeL1 h * modelV h - modelV h * heckeL1 h) = 0) : r = 0 ∧ s = 0 ∧ t = 0 := by
  have e : ∀ i, coord (r • (heckeL0 h * heckeL1 h - heckeL1 h * heckeL0 h) +
      s • (heckeL0 h * modelV h - modelV h * heckeL0 h) +
      t • (heckeL1 h * modelV h - modelV h * heckeL1 h)) i = 0 := fun i => by rw [hz]; rfl
  have e1 := e 1; have e2 := e 2; have e4 := e 4
  simp [coord, te, vertex, Module.End.mul_apply] at e1 e2 e4
  have ht : t = 0 := by linear_combination e1
  have hs : s = 0 := by linear_combination e2
  subst ht hs
  exact ⟨by linear_combination -e4, rfl, rfl⟩

/-- `σ₀²` and `σ₁σ₀²σ₁` are linearly independent when `h` is not a zero divisor. -/
theorem jucysMurphy_independent (h : R) (hh : ∀ x : R, x * h = 0 → x = 0) {r s : R}
    (hz : r • (heckeL0 h * heckeL0 h) +
      s • (heckeL1 h * heckeL0 h * heckeL0 h * heckeL1 h) = 0) : r = 0 ∧ s = 0 := by
  have e : ∀ i, coord (r • (heckeL0 h * heckeL0 h) +
      s • (heckeL1 h * heckeL0 h * heckeL0 h * heckeL1 h)) i = 0 := fun i => by rw [hz]; rfl
  have e1 := e 1; have e2 := e 2
  simp [coord, te, Module.End.mul_apply] at e1 e2
  exact ⟨hh r (by linear_combination e1), hh s (by linear_combination e2)⟩

/-- Coordinates of `c₀ + c₁V + c₂V²`. -/
theorem coord_V_powers (h c₀ c₁ c₂ : R) (i : Fin 6) :
    coord (c₀ • (1 : M6 R) + c₁ • modelV h + c₂ • (modelV h * modelV h)) i
      = ![c₀ + c₂ * h ^ 2, -(h * c₁) + c₂ * h ^ 3, -(c₂ * h), c₁ - c₂ * h ^ 2, c₂, 0] i := by
  fin_cases i <;> simp [coord, te, vertex, Module.End.mul_apply] <;> ring

/-- **`1, V, V²` are linearly independent** in the model, over any commutative ring. -/
theorem one_V_V2_independent (h : R) :
    LinearIndependent R ![(1 : M6 R), modelV h, modelV h * modelV h] := by
  rw [Fintype.linearIndependent_iff]
  intro c hc
  simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons] at hc
  have e : ∀ i, ![c 0 + c 2 * h ^ 2, -(h * c 1) + c 2 * h ^ 3, -(c 2 * h), c 1 - c 2 * h ^ 2,
      c 2, 0] i = 0 := fun i => by rw [← coord_V_powers, hc]; rfl
  have e0 := e 0; have e3 := e 3; have e4 := e 4
  simp at e0 e3 e4
  have k2 : c 2 = 0 := e4
  have k1 : c 1 = 0 := by rw [k2] at e3; simpa using e3
  have k0 : c 0 = 0 := by rw [k2] at e0; simpa using e0
  intro i; fin_cases i <;> simp [k0, k1, k2]

open QOU.PhotonTangent in
/-- **The Borromean photon weights are forced on the line `R·V` in `H₃(q)`**, with no measured
hypothesis. Over all photons the factorisation is not unique (audit §11.2). -/
theorem borromean_weights_forced_model [IsDomain R] {q q' : R} (hqq : q * q' = 1) {x y : R}
    (hxy : (1 + x • modelV (q - q')) * (1 + y • modelV (q - q'))
      = modelV (q - q') * modelV (q - q') * modelV (q - q')) :
    (x = q * (q - q') ∧ y = -(q' * (q - q'))) ∨ (x = -(q' * (q - q')) ∧ y = q * (q - q')) :=
  borromean_weights_forced (model_rel (q - q')) rfl hqq (one_V_V2_independent (q - q')) hxy

/-- **`σ₀σ₁ − σ₁σ₀ ∉ F₁`.** -/
theorem commutator_not_mem_F1 [Nontrivial R] (h c₀ c₁ c₂ c₃ : R) :
    heckeL0 h * heckeL1 h - heckeL1 h * heckeL0 h
      ≠ c₀ • (1 : M6 R) + c₁ • heckeL0 h + c₂ • heckeL1 h + c₃ • modelV h := by
  intro hc
  have e := coord_F1 h c₀ c₁ c₂ c₃ 4
  rw [← hc] at e
  simp [coord, te, Module.End.mul_apply] at e

/-- **The mirror vertex `σ₁σ₀⁻¹` is not in `W`.** -/
theorem mirror_not_mem_W [Nontrivial R] (h c₁ c₂ c₃ : R) :
    heckeL1 h * (heckeL0 h - h • (1 : M6 R))
      ≠ c₁ • heckeL0 h + c₂ • heckeL1 h + c₃ • modelV h := by
  intro hc
  have e := coord_F1 h 0 c₁ c₂ c₃ 4
  simp only [zero_smul, zero_add] at e
  rw [← hc] at e
  simp [coord, te, Module.End.mul_apply] at e

/-- **`σ₀σ₁σ₀ = Vσ₀ + h²σ₀ + h`** in any algebra with the `H₃(q)` relations, so the electron
word lies in `F₂`, the span of products of at most two photons. -/
theorem electron_eq {A : Type*} [Ring A] [Algebra R A] {h : R} {a b : A}
    (H : HeckeH3Rel h a b) :
    a * b * a = vertex h a b * a + (h ^ 2) • a + h • (1 : A) := by
  rw [vertex, mul_assoc a (b - h • 1) a, sub_mul, smul_mul_assoc, one_mul, mul_sub,
    mul_smul_comm, H.quad_a]
  simp only [smul_add, smul_smul, mul_one, ← mul_assoc]
  rw [pow_two]
  abel

/-- A general element `Σ cᵢ Tᵢ` of the model. -/
def elem (h : R) (c : Fin 6 → R) : M6 R :=
  c 0 • 1 + c 1 • heckeL0 h + c 2 • heckeL1 h + c 3 • (heckeL0 h * heckeL1 h)
    + c 4 • (heckeL1 h * heckeL0 h) + c 5 • (heckeL0 h * heckeL1 h * heckeL0 h)

/-- **The normaliser of `F₁` is the centre.** If `[X, σ₀]` and `[X, σ₁]` lie in `F₁`
(coordinates 4 and 5 zero, `coord_F1`), then `X` commutes with `σ₀` and `σ₁`. -/
theorem normaliser_F1_central (h : R) (c : Fin 6 → R)
    (h40 : coord (elem h c * heckeL0 h - heckeL0 h * elem h c) 4 = 0)
    (h50 : coord (elem h c * heckeL0 h - heckeL0 h * elem h c) 5 = 0)
    (h41 : coord (elem h c * heckeL1 h - heckeL1 h * elem h c) 4 = 0) :
    elem h c * heckeL0 h = heckeL0 h * elem h c ∧
      elem h c * heckeL1 h = heckeL1 h * elem h c := by
  simp [coord, te, elem, Module.End.mul_apply] at h40 h50 h41
  have k5 : c 5 = c 2 + h * c 4 := by linear_combination -h40
  have k3 : c 3 = c 4 := by linear_combination h50
  have k1 : c 1 = c 2 := by linear_combination -h41 + k5
  constructor <;>
  · ext v i; fin_cases i <;> simp [elem, Module.End.mul_apply] <;> rw [k1, k3, k5] <;> ring

/-- (N1 contrast for `PhotonSupportFromVertex`.) In the regular representation, `σ₁·V` has a nonzero `T₀₁₀` coordinate, so it is not in
`F₁` (whose elements have coordinates 4 and 5 zero, `coord_F1`). -/
theorem b_mul_V_not_mem_F1 [Nontrivial R] (h c₀ c₁ c₂ c₃ : R) :
    heckeL1 h * modelV h
      ≠ c₀ • (1 : M6 R) + c₁ • heckeL0 h + c₂ • heckeL1 h + c₃ • modelV h := by
  intro hc
  have e := coord_F1 h c₀ c₁ c₂ c₃ 5
  rw [← hc] at e
  simp [coord, te, vertex, Module.End.mul_apply] at e

/-- In the regular representation, `V·σ₀` is not in `F₁`. -/
theorem V_mul_a_not_mem_F1 [Nontrivial R] (h c₀ c₁ c₂ c₃ : R) :
    modelV h * heckeL0 h
      ≠ c₀ • (1 : M6 R) + c₁ • heckeL0 h + c₂ • heckeL1 h + c₃ • modelV h := by
  intro hc
  have e := coord_F1 h c₀ c₁ c₂ c₃ 5
  rw [← hc] at e
  simp [coord, te, vertex, Module.End.mul_apply] at e

/-- **The photon support is not conjugation-stable** (`ParticleUpToConjugacy`):
`σ₁Vσ₁⁻¹ = (1 + h²)T₁₀ − hT₀₁₀` has coordinates 4 and 5 equal to `1 + h²` and `−h`, never both
zero, so it is not in `F₁`. -/
theorem conj_vertex_not_mem_F1 [Nontrivial R] (h c₀ c₁ c₂ c₃ : R) :
    heckeL1 h * modelV h * (heckeL1 h - h • (1 : M6 R))
      ≠ c₀ • (1 : M6 R) + c₁ • heckeL0 h + c₂ • heckeL1 h + c₃ • modelV h := by
  intro hc
  have e4 := coord_F1 h c₀ c₁ c₂ c₃ 4
  have e5 := coord_F1 h c₀ c₁ c₂ c₃ 5
  rw [← hc] at e4 e5
  simp [coord, te, vertex, Module.End.mul_apply] at e4 e5
  have : (1 : R) = 0 := by linear_combination e4 - h * e5
  exact one_ne_zero this

/-- **Independent conjugation breaks the Borromean cube** (`ParticleUpToConjugacy`): with the
first of three vertex factors conjugated by `σ₁` alone, the product is not `V³`. -/
theorem independent_conjugation_breaks_cube [Nontrivial R] (h : R) :
    heckeL1 h * modelV h * (heckeL1 h - h • (1 : M6 R)) * modelV h * modelV h
      ≠ modelV h * modelV h * modelV h := by
  intro hc
  have e3 : coord (heckeL1 h * modelV h * (heckeL1 h - h • (1 : M6 R)) * modelV h * modelV h) 3
      = coord (modelV h * modelV h * modelV h) 3 := by rw [hc]
  have e5 : coord (heckeL1 h * modelV h * (heckeL1 h - h • (1 : M6 R)) * modelV h * modelV h) 5
      = coord (modelV h * modelV h * modelV h) 5 := by rw [hc]
  simp [coord, te, vertex, Module.End.mul_apply] at e3 e5
  have : (1 : R) = 0 := by linear_combination (h ^ 2 + 1) * e3 - h * e5
  exact one_ne_zero this


/-! ### `gr H₃` is quadratic on the photons (see `QOU.PhotonQuadraticPresentation`) -/

/-- The element `c₀ + c₁σ₀ + c₂σ₁ + c₃V` of `F₁` in the model. -/
abbrev f1 (h c₀ c₁ c₂ c₃ : R) : M6 R :=
  c₀ • (1 : M6 R) + c₁ • heckeL0 h + c₂ • heckeL1 h + c₃ • modelV h

section Model

variable (h : R)

local notation "a" => heckeL0 h
local notation "b" => heckeL1 h
local notation "v" => modelV h

theorem rel_aa : a * a = f1 h 1 h 0 0 := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply]

theorem rel_ab : a * b = f1 h 0 h 0 1 := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply] <;> ring

theorem rel_av : a * v = f1 h (-h) 0 1 h := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply] <;> ring

theorem rel_bb : b * b = f1 h 1 0 h 0 := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply]

theorem rel_vb : v * b = f1 h 0 1 0 0 := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply]

theorem rel_va : v * a = b * v + h • (b * a) + f1 h (-h) (-h ^ 2) 0 0 := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply] <;> ring

theorem rel_vv : v * v = b * a + f1 h (h ^ 2) 0 (-h) (-h ^ 2) := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply] <;> ring

/-- **`gr₂` is free on `ba`, `bv`**: no nonzero combination of them lies in `F₁`. -/
theorem ba_bv_independent_mod_F1 {c₁ c₂ d₀ d₁ d₂ d₃ : R}
    (hc : c₁ • (b * a) + c₂ • (b * v) = f1 h d₀ d₁ d₂ d₃) : c₁ = 0 ∧ c₂ = 0 := by
  have e4 := congrFun (congrArg coord hc) 4
  have e5 := congrFun (congrArg coord hc) 5
  simp [coord, te, vertex, Module.End.mul_apply] at e4 e5
  refine ⟨?_, ?_⟩
  · linear_combination e4 + h * e5
  · linear_combination e5

end Model

/-! ### The two-dimensional block

`σ₀`, `σ₁` on `R²`, with `p = q⁻¹`. They satisfy the Hecke and braid relations, and here also
`(σ₀σ₁)² + σ₀σ₁ + 1 = 0`. `QOU.BraidsAndKnots.ThreeStrandRings` works from these relations. -/

namespace Block
variable {k : Type*} [CommRing k] (q p : k)

def s0 : Module.End k (k × k) :=
  ((q • LinearMap.fst k k k + LinearMap.snd k k k).prod (-p • LinearMap.snd k k k))
def s1 : Module.End k (k × k) :=
  ((-p • LinearMap.fst k k k).prod (LinearMap.fst k k k + q • LinearMap.snd k k k))

theorem hecke (hq : q * p = 1) : s0 q p * s0 q p = (q - p) • s0 q p + 1 ∧
    s1 q p * s1 q p = (q - p) • s1 q p + 1 := by
  constructor <;> ext <;> simp [s0, s1] <;> first | ring1 | linear_combination hq
theorem braid (hq : q * p = 1) : s0 q p * s1 q p * s0 q p = s1 q p * s0 q p * s1 q p := by
  ext <;> simp [s0, s1] <;>
    first
      | ring1
      | linear_combination hq
      | linear_combination (-1 : k) * hq
      | linear_combination (q + p) * hq
      | linear_combination (-(q + p)) * hq
theorem coxeter (hq : q * p = 1) :
    s0 q p * s1 q p * (s0 q p * s1 q p) + s0 q p * s1 q p + 1 = 0 := by
  ext <;> simp [s0, s1] <;>
    first
      | ring1
      | linear_combination hq
      | linear_combination (-1 : k) * hq
      | linear_combination (q * p - 3) * hq
      | linear_combination (q * p - 1) * hq
      | linear_combination (q * p - 2) * hq
      | linear_combination q * hq
      | linear_combination (-q) * hq
      | linear_combination p * hq
      | linear_combination (-p) * hq
      | linear_combination (2 * p) * hq
      | linear_combination (2 * q) * hq
      | linear_combination (-2 * q) * hq
end Block

end QOU.HeckeH3Model

/-!
## The Lie closure of the photon directions

  The Lie closure of the photon directions in `H₃(q)`, over any commutative ring.

  `W = span{σ₀, σ₁, V}`, `V = σ₀σ₁⁻¹` (`def:photon`). In the regular model of `H₃(q)`
  (`QOU.HeckeH3Model`, basis `T_e, T_0, T_1, T_01, T_10, T_010`) put

      C = [σ₀, σ₁],   D = σ₀σ₁σ₀,   𝔤_W = span{σ₀, σ₁, V, C, D}.

  Then, for every commutative ring `R` and every `h = q − q⁻¹ ∈ R`:

  * `C` and `D` are reached from `W` by one bracket each, with no division:
    `C = [σ₀, σ₁]` and `D = h²σ₀ + σ₁ + hV − [σ₀, V]` (`D_from_W`);
  * `𝔤_W` is closed under the commutator (`gW_bracket_closed`), so it is the Lie closure of `W`;
  * `σ₀, σ₁, V, C, D` are linearly independent (`gW_basis_independent`), so `𝔤_W` is free of
    rank `5`;
  * an element `Σ cᵢTᵢ` lies in `𝔤_W` exactly when its `T_e`-coefficient `c₀` is zero
    (`elem_mem_gW_iff`); in particular `1 ∉ 𝔤_W` when `R` is nontrivial (`one_not_mem_gW`).

  The `T_e`-coefficient is the canonical symmetrising trace of the Hecke algebra
  (Geck–Pfeiffer, §8.1), so the last item says: the Lie closure of the photon directions is the
  kernel of that trace. This file proves the coordinate statement only; the trace reading is in
  the block's prose.

  Ref: [iwahori1964] https://doi.org/10.15083/00039809
  Ref: [leitner2026] prop:photon-lie-closure
-/

namespace QOU.StandardModel.PhotonLieClosure

open QOU.HeckeH3Model
open QOU.Mass.BorromeanPhotonFactorisation (vertex)

variable {R : Type*} [CommRing R]

/-- `σ₀` in the model. -/
abbrev s0 (h : R) : M6 R := heckeL0 h
/-- `σ₁` in the model. -/
abbrev s1 (h : R) : M6 R := heckeL1 h
/-- `C = [σ₀, σ₁]`. -/
abbrev cC (h : R) : M6 R := s0 h * s1 h - s1 h * s0 h
/-- `D = σ₀σ₁σ₀`, the electron word. -/
abbrev dD (h : R) : M6 R := s0 h * s1 h * s0 h

/-- The five spanning elements of the Lie closure. -/
def gens (h : R) : Set (M6 R) := {s0 h, s1 h, modelV h, cC h, dD h}

/-- `𝔤_W = span{σ₀, σ₁, V, [σ₀,σ₁], σ₀σ₁σ₀}`. -/
def gW (h : R) : Submodule R (M6 R) := Submodule.span R (gens h)

/-- The element of `𝔤_W` with `T_e`-coordinates `(0, a, b, c, d, e)`. -/
def comb (h a b c d e : R) : M6 R :=
  (a + h * (c + d)) • s0 h + b • s1 h + (c + d) • modelV h + (-d) • cC h + e • dD h

theorem comb_mem (h a b c d e : R) : comb h a b c d e ∈ gW h := by
  unfold comb gW gens
  refine Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _
    (Submodule.add_mem _ ?_ ?_) ?_) ?_) ?_ <;>
  exact Submodule.smul_mem _ _ (Submodule.subset_span (by simp))

/-- **`D` is one bracket away from `W`:** `σ₀σ₁σ₀ = h²σ₀ + σ₁ + hV − [σ₀, V]`. -/
theorem D_from_W (h : R) :
    dD h = (h ^ 2) • s0 h + s1 h + h • modelV h - (s0 h * modelV h - modelV h * s0 h) := by
  ext v i; fin_cases i <;> simp [vertex, Module.End.mul_apply] <;> ring

/-- The bracket as an `R`-bilinear map. -/
def bracket : M6 R →ₗ[R] M6 R →ₗ[R] M6 R :=
  LinearMap.mk₂ R (fun x y => x * y - y * x)
    (fun x y z => by noncomm_ring) (fun c x y => by simp [smul_sub])
    (fun x y z => by noncomm_ring) (fun c x y => by simp [smul_sub])

/-- The bracket of two generators, written in `𝔤_W`; coordinates read off the regular
representation. -/
theorem br_mem (h : R) (x y : M6 R) (a b c d e : R) (hxy : x * y - y * x = comb h a b c d e) :
    x * y - y * x ∈ gW h := hxy ▸ comb_mem h a b c d e

theorem br_mem_swap (h : R) {x y : M6 R} (hm : x * y - y * x ∈ gW h) : y * x - x * y ∈ gW h := by
  have := (gW h).neg_mem hm; rwa [neg_sub] at this

theorem br_01 (h : R) : s0 h * s1 h - s1 h * s0 h ∈ gW h :=
  br_mem h _ _ 0 0 1 (-1) 0 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply])

theorem br_0V (h : R) : s0 h * modelV h - modelV h * s0 h ∈ gW h :=
  br_mem h _ _ 0 1 h 0 (-1) (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_0C (h : R) : s0 h * cC h - cC h * s0 h ∈ gW h :=
  br_mem h _ _ 0 2 h h (-2) (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_0D (h : R) : s0 h * dD h - dD h * s0 h ∈ gW h :=
  br_mem h _ _ 0 0 (-1) 1 0 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_1V (h : R) : s1 h * modelV h - modelV h * s1 h ∈ gW h :=
  br_mem h _ _ (-1) 0 0 (-h) 1 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_1C (h : R) : s1 h * cC h - cC h * s1 h ∈ gW h :=
  br_mem h _ _ (-2) 0 (-h) (-h) 2 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_1D (h : R) : s1 h * dD h - dD h * s1 h ∈ gW h :=
  br_mem h _ _ 0 0 1 (-1) 0 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_VC (h : R) : modelV h * cC h - cC h * modelV h ∈ gW h :=
  br_mem h _ _ (-h) (-h) (-h ^ 2) (-h ^ 2) (2 * h) (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_VD (h : R) : modelV h * dD h - dD h * modelV h ∈ gW h :=
  br_mem h _ _ (-1) 1 h (-h) 0 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

theorem br_CD (h : R) : cC h * dD h - dD h * cC h ∈ gW h :=
  br_mem h _ _ (-2) 2 0 0 0 (by ext v i; fin_cases i <;> simp [comb, vertex, Module.End.mul_apply] <;> try ring)

/-- Brackets of the five generators lie in `𝔤_W`. -/
theorem bracket_gens_mem (h : R) {x y : M6 R} (hx : x ∈ gens h) (hy : y ∈ gens h) :
    x * y - y * x ∈ gW h := by
  simp only [gens, Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy
  rcases hx with rfl | rfl | rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl | rfl | rfl <;>
  first
    | (rw [sub_self]; exact Submodule.zero_mem _)
    | exact br_01 h
    | exact br_mem_swap h (br_01 h)
    | exact br_0V h
    | exact br_mem_swap h (br_0V h)
    | exact br_0C h
    | exact br_mem_swap h (br_0C h)
    | exact br_0D h
    | exact br_mem_swap h (br_0D h)
    | exact br_1V h
    | exact br_mem_swap h (br_1V h)
    | exact br_1C h
    | exact br_mem_swap h (br_1C h)
    | exact br_1D h
    | exact br_mem_swap h (br_1D h)
    | exact br_VC h
    | exact br_mem_swap h (br_VC h)
    | exact br_VD h
    | exact br_mem_swap h (br_VD h)
    | exact br_CD h
    | exact br_mem_swap h (br_CD h)

/-- **`𝔤_W` is closed under the commutator.** -/
theorem gW_bracket_closed (h : R) {x y : M6 R} (hx : x ∈ gW h) (hy : y ∈ gW h) :
    x * y - y * x ∈ gW h := by
  have hle : Submodule.map₂ (bracket (R := R)) (gW h) (gW h) ≤ gW h := by
    rw [gW, Submodule.map₂_span_span, Submodule.span_le]
    rintro _ ⟨u, hu, w, hw, rfl⟩
    exact bracket_gens_mem h hu hw
  exact hle (Submodule.apply_mem_map₂ _ hx hy)

/-- `W ⊆ 𝔤_W`, and `𝔤_W` is generated from `W` by brackets (`D_from_W`), so it is the
smallest bracket-closed submodule containing `W`. -/
theorem gW_le_of_bracket_closed (h : R) (S : Submodule R (M6 R))
    (h0 : s0 h ∈ S) (h1 : s1 h ∈ S) (hV : modelV h ∈ S)
    (hbr : ∀ x ∈ S, ∀ y ∈ S, x * y - y * x ∈ S) : gW h ≤ S := by
  have hC : cC h ∈ S := hbr _ h0 _ h1
  have hD : dD h ∈ S := by
    rw [D_from_W]
    exact S.sub_mem (S.add_mem (S.add_mem (S.smul_mem _ h0) h1) (S.smul_mem _ hV))
      (hbr _ h0 _ hV)
  rw [gW, Submodule.span_le]
  intro x hx
  simp only [gens, Set.mem_insert_iff, Set.mem_singleton_iff] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl <;> assumption

/-- **The five generators are linearly independent**, over any commutative ring. -/
theorem gW_basis_independent (h : R) {x₁ x₂ x₃ x₄ x₅ : R}
    (hz : x₁ • s0 h + x₂ • s1 h + x₃ • modelV h + x₄ • cC h + x₅ • dD h = 0) :
    x₁ = 0 ∧ x₂ = 0 ∧ x₃ = 0 ∧ x₄ = 0 ∧ x₅ = 0 := by
  have e : ∀ i, coord (x₁ • s0 h + x₂ • s1 h + x₃ • modelV h + x₄ • cC h + x₅ • dD h) i = 0 :=
    fun i => by rw [hz]; rfl
  have e1 := e 1; have e2 := e 2; have e3 := e 3; have e4 := e 4; have e5 := e 5
  simp [coord, te, vertex, Module.End.mul_apply] at e1 e2 e3 e4 e5
  have k4 : x₄ = 0 := e4
  have k3 : x₃ = 0 := by linear_combination e3 - e4
  refine ⟨by linear_combination e1 + h * k3, e2, k3, k4, e5⟩

/-- **An element lies in `𝔤_W` exactly when its `T_e`-coefficient vanishes.** -/
theorem elem_mem_gW_iff (h : R) (c : Fin 6 → R) : elem h c ∈ gW h ↔ c 0 = 0 := by
  constructor
  · intro hm
    have hcoord : ∀ x ∈ gW h, coord x 0 = 0 := by
      intro x hx
      induction hx using Submodule.span_induction with
      | mem y hy =>
        simp only [gens, Set.mem_insert_iff, Set.mem_singleton_iff] at hy
        rcases hy with rfl | rfl | rfl | rfl | rfl <;>
          simp [coord, te, vertex, Module.End.mul_apply]
      | zero => rfl
      | add y z _ _ hy hz => simp only [coord] at hy hz ⊢; simp [hy, hz]
      | smul r y _ hy => simp only [coord] at hy ⊢; simp [hy]
    have := hcoord _ hm
    simpa [coord, te, elem, Module.End.mul_apply] using this
  · intro h0
    have : elem h c = comb h (c 1) (c 2) (c 3) (c 4) (c 5) := by
      ext v i; fin_cases i <;> simp [elem, comb, vertex, Module.End.mul_apply, h0] <;> ring
    rw [this]; exact comb_mem _ _ _ _ _ _

/-- **`1 ∉ 𝔤_W`.** -/
theorem one_not_mem_gW [Nontrivial R] (h : R) : (1 : M6 R) ∉ gW h := by
  have : (1 : M6 R) = elem h ![1, 0, 0, 0, 0, 0] := by
    ext v i; fin_cases i <;> simp [elem]
  rw [this, elem_mem_gW_iff]
  simp

/-- The commutator of any two elements of `H₃` has no `T_e`-coefficient: it lies in `𝔤_W`. -/
theorem commutator_mem_gW (h : R) (c d : Fin 6 → R) :
    elem h c * elem h d - elem h d * elem h c ∈ gW h := by
  have split : ∀ c : Fin 6 → R, ∃ x ∈ gW h, elem h c = c 0 • 1 + x := fun c => by
    refine ⟨elem h (Function.update c 0 0), (elem_mem_gW_iff h _).2 (by simp), ?_⟩
    simp only [elem, Function.update_self, zero_smul, zero_add,
      Function.update_of_ne (show (1 : Fin 6) ≠ 0 by decide),
      Function.update_of_ne (show (2 : Fin 6) ≠ 0 by decide),
      Function.update_of_ne (show (3 : Fin 6) ≠ 0 by decide),
      Function.update_of_ne (show (4 : Fin 6) ≠ 0 by decide),
      Function.update_of_ne (show (5 : Fin 6) ≠ 0 by decide)]
    abel
  obtain ⟨x, hx, ex⟩ := split c
  obtain ⟨y, hy, ey⟩ := split d
  have : elem h c * elem h d - elem h d * elem h c = x * y - y * x := by
    rw [ex, ey]
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_add,
      smul_smul, mul_comm (d 0) (c 0)]
    abel
  rw [this]
  exact gW_bracket_closed h hx hy

/-- **Every item of the page.** `𝔤_W` contains `σ₀`, `σ₁`, `V`, is closed under the commutator and is
the smallest such submodule; its five spanning elements are linearly independent; an element
`∑ c_w T_w` lies in it exactly when `c_e = 0`; the commutator of any two elements `∑ c_w T_w`,
`∑ d_w T_w` lies in it; and `1` does not when the ring is nontrivial. -/
theorem photon_trace_kernel_every_item (h : R) :
    (s0 h ∈ gW h ∧ s1 h ∈ gW h ∧ modelV h ∈ gW h ∧
      ∀ x ∈ gW h, ∀ y ∈ gW h, x * y - y * x ∈ gW h) ∧
    (∀ S : Submodule R (M6 R), s0 h ∈ S → s1 h ∈ S → modelV h ∈ S →
      (∀ x ∈ S, ∀ y ∈ S, x * y - y * x ∈ S) → gW h ≤ S) ∧
    gW h = Submodule.span R {s0 h, s1 h, modelV h, s0 h * s1 h - s1 h * s0 h,
      s0 h * s1 h * s0 h} ∧
    (∀ x₁ x₂ x₃ x₄ x₅ : R, x₁ • s0 h + x₂ • s1 h + x₃ • modelV h +
      x₄ • (s0 h * s1 h - s1 h * s0 h) + x₅ • (s0 h * s1 h * s0 h) = 0 →
      x₁ = 0 ∧ x₂ = 0 ∧ x₃ = 0 ∧ x₄ = 0 ∧ x₅ = 0) ∧
    (∀ c : Fin 6 → R, elem h c ∈ gW h ↔ c 0 = 0) ∧
    (∀ c d : Fin 6 → R, elem h c * elem h d - elem h d * elem h c ∈ gW h) ∧
    (Nontrivial R → (1 : M6 R) ∉ gW h) :=
  ⟨⟨Submodule.subset_span (by simp [gens]), Submodule.subset_span (by simp [gens]),
      Submodule.subset_span (by simp [gens]), fun _ hx _ hy => gW_bracket_closed h hx hy⟩,
    fun S h0 h1 hV hbr => gW_le_of_bracket_closed h S h0 h1 hV hbr, rfl,
    fun _ _ _ _ _ hz => gW_basis_independent h hz, elem_mem_gW_iff h,
    commutator_mem_gW h,
    fun _ => one_not_mem_gW h⟩

end QOU.StandardModel.PhotonLieClosure
