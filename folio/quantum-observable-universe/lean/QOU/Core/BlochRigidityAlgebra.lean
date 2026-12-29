import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.NoZeroSMulDivisors.Basic
import Mathlib.Data.Set.Insert
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

/-!
# QOU.Core.BlochRigidityAlgebra — the algebra of the abstract Dolbeault structure

Algebraic lemmas extracted from the Bloch–Suslin rigidity family of `QOU/Transcendental/`
(`MassTheory/BlochRigidity/Abstract.lean` and `Derivative.lean`; per-theorem transcendental
strangler, §7e of `skills/local/qou-lean-rules.md`, owner 2026-12-04). In their source files
they were stated over `ℂ` for the abstract Dolbeault structure on the plane. Nothing in them
uses analysis, so they are restated here over any commutative ring `R`, with `i` an element
satisfying `i·i = −1` and `½` an explicit element `h` with `2·h = 1` (instead of `ℂ`, `I` and
`1/2`), and every denominator replaced by an explicit inverse.

What they say, in words:

* **The `±i` frame of a cotangent fibre** (`DolbeaultFrame`). A module `M` with an
  endomorphism `J`, eigenvectors `e` (eigenvalue `i`) and `ē` (eigenvalue `−i`) and two
  coordinate functionals `c₁, c₂` reading off the `+i` and `−i` parts `½(m ∓ iJm)`. Then
  `c₁ e = 1`, `c₂ e = 0`, `c₁ ē = 0`, `c₂ ē = 1`, every `m` is `c₁ m · e + c₂ m · ē`, and two
  covectors with the same coordinates are equal.
* **Point derivations on a germ class** (`GermDerivation`). A class of functions closed under
  constants, sums and products, with a point derivation `d` that kills constants, is additive
  and satisfies Leibniz. Then the class is closed under differences and constant multiples,
  `d` is linear, and any linear functional of `d` of a five- or four-term signed sum splits.
* **The five-term arguments.** For `x, y ∉ {0, 1}`, `x ≠ y`, the arguments `y/x`,
  `(y/x)·(1−x)/(1−y)` and `(1−x)/(1−y)` avoid `0` and `1`, and
  `(1 − x⁻¹)/(1 − y⁻¹) = (y/x)·(1−x)/(1−y)`.

The analytic content (Cauchy–Riemann, constancy of a function with zero differential,
Liouville) stays in `QOU/Transcendental/MassTheory/BlochRigidity/`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.BlochRigidityAlgebra

/-! ## The `±i` frame of a cotangent fibre -/

/-- **A `±i` frame.** A module `M` over a commutative ring `R` with a square root `i` of `−1`
and an explicit half `half` (`2·half = 1`); an endomorphism `J` with eigenvectors `e`
(eigenvalue `i`) and `ebar` (eigenvalue `−i`); and coordinates `c₁`, `c₂` of the `+i` and `−i`
parts `½(m − iJm) = c₁(m)·e`, `½(m + iJm) = c₂(m)·ebar`. -/
structure DolbeaultFrame (R : Type*) (M : Type*) [CommRing R] [AddCommGroup M]
    [Module R M] where
  /-- A square root of `−1`. -/
  i : R
  i_mul_i : i * i = -1
  /-- An explicit inverse of `2`. -/
  half : R
  two_mul_half : 2 * half = 1
  /-- The complex structure. -/
  J : M →ₗ[R] M
  /-- `dz`, spanning the `+i` eigenline. -/
  e : M
  /-- `dz̄`, spanning the `−i` eigenline. -/
  ebar : M
  J_e : J e = i • e
  J_ebar : J ebar = -(i • ebar)
  e_ne : e ≠ 0
  ebar_ne : ebar ≠ 0
  /-- Coordinate of the `+i` part. -/
  c₁ : M →ₗ[R] R
  /-- Coordinate of the `−i` part. -/
  c₂ : M →ₗ[R] R
  proj₁ : ∀ m, half • (m - i • J m) = c₁ m • e
  proj₂ : ∀ m, half • (m + i • J m) = c₂ m • ebar

namespace DolbeaultFrame

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] (F : DolbeaultFrame R M)

/-- `i · (i · m) = −m`. -/
theorem i_smul_i_smul (m : M) : F.i • F.i • m = -m := by
  rw [smul_smul, F.i_mul_i, neg_one_smul]

/-- `½ · (m + m) = m`. -/
theorem half_smul_add_self (m : M) : F.half • (m + m) = m := by
  rw [← two_smul R m, smul_smul, mul_comm, F.two_mul_half, one_smul]

/-- On a torsion-free module, `a · e = b · e` forces `a = b`. -/
theorem smul_e_inj [NoZeroSMulDivisors R M] {a b : R} (h : a • F.e = b • F.e) : a = b :=
  by
    -- v4.35 port: `smul_left_injective` now asks for `IsCancelMulZero R`; argue directly.
    have h' : (a - b) • F.e = 0 := by rw [sub_smul, h, sub_self]
    rcases NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero h' with h0 | h0
    · exact sub_eq_zero.mp h0
    · exact absurd h0 F.e_ne

/-- On a torsion-free module, `a · ē = b · ē` forces `a = b`. -/
theorem smul_ebar_inj [NoZeroSMulDivisors R M] {a b : R} (h : a • F.ebar = b • F.ebar) :
    a = b :=
  by
    -- v4.35 port: `smul_left_injective` now asks for `IsCancelMulZero R`; argue directly.
    have h' : (a - b) • F.ebar = 0 := by rw [sub_smul, h, sub_self]
    rcases NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero h' with h0 | h0
    · exact sub_eq_zero.mp h0
    · exact absurd h0 F.ebar_ne

/-- The `+i` coordinate of `e` is `1`. -/
theorem c₁_e [NoZeroSMulDivisors R M] : F.c₁ F.e = 1 := by
  apply F.smul_e_inj
  rw [← F.proj₁, F.J_e, F.i_smul_i_smul, sub_neg_eq_add, F.half_smul_add_self, one_smul]

/-- The `−i` coordinate of `e` is `0`. -/
theorem c₂_e [NoZeroSMulDivisors R M] : F.c₂ F.e = 0 := by
  apply F.smul_ebar_inj
  rw [← F.proj₂, F.J_e, F.i_smul_i_smul, add_neg_cancel, smul_zero, zero_smul]

/-- The `+i` coordinate of `ē` is `0`. -/
theorem c₁_ebar [NoZeroSMulDivisors R M] : F.c₁ F.ebar = 0 := by
  apply F.smul_e_inj
  rw [← F.proj₁, F.J_ebar, smul_neg, F.i_smul_i_smul, neg_neg, sub_self, smul_zero, zero_smul]

/-- The `−i` coordinate of `ē` is `1`. -/
theorem c₂_ebar [NoZeroSMulDivisors R M] : F.c₂ F.ebar = 1 := by
  apply F.smul_ebar_inj
  rw [← F.proj₂, F.J_ebar, smul_neg, F.i_smul_i_smul, neg_neg, F.half_smul_add_self, one_smul]

/-- The `+i` coordinate of `a·e + b·ē` is `a`. -/
@[simp] theorem c₁_frame [NoZeroSMulDivisors R M] (a b : R) :
    F.c₁ (a • F.e + b • F.ebar) = a := by
  rw [map_add, map_smul, map_smul, F.c₁_e, F.c₁_ebar, smul_eq_mul, smul_eq_mul, mul_one,
    mul_zero, add_zero]

/-- The `−i` coordinate of `a·e + b·ē` is `b`. -/
@[simp] theorem c₂_frame [NoZeroSMulDivisors R M] (a b : R) :
    F.c₂ (a • F.e + b • F.ebar) = b := by
  rw [map_add, map_smul, map_smul, F.c₂_e, F.c₂_ebar, smul_eq_mul, smul_eq_mul, mul_one,
    mul_zero, zero_add]

/-- **Every covector is the sum of its `±i` parts:** `m = c₁(m)·e + c₂(m)·ē`. -/
theorem decomp (m : M) : m = F.c₁ m • F.e + F.c₂ m • F.ebar := by
  rw [← F.proj₁, ← F.proj₂, ← smul_add,
    show m - F.i • F.J m + (m + F.i • F.J m) = m + m by abel, F.half_smul_add_self]

/-- Two covectors with the same `±i` coordinates are equal. -/
theorem ext_coord {m m' : M} (h1 : F.c₁ m = F.c₁ m') (h2 : F.c₂ m = F.c₂ m') : m = m' := by
  rw [F.decomp m, F.decomp m', h1, h2]

end DolbeaultFrame

/-! ## Point derivations on a germ class -/

/-- **A point derivation on a class of functions.** `mem z f` says `f : X → R` belongs to the
class near `z`; `d f z ∈ M` is its differential at `z`. The class contains constants and is
closed under sums and products; `d` kills constants, is additive and satisfies Leibniz. -/
structure GermDerivation (X R M : Type*) [CommRing R] [AddCommGroup M] [Module R M] where
  /-- The function class, as a germ predicate. -/
  mem : X → (X → R) → Prop
  /-- The point derivation. -/
  d : (X → R) → X → M
  mem_const : ∀ (z : X) (c : R), mem z (fun _ => c)
  mem_add : ∀ {z f g}, mem z f → mem z g → mem z (fun w => f w + g w)
  mem_mul : ∀ {z f g}, mem z f → mem z g → mem z (fun w => f w * g w)
  d_const : ∀ (z : X) (c : R), d (fun _ => c) z = 0
  d_add : ∀ {z f g}, mem z f → mem z g → d (fun w => f w + g w) z = d f z + d g z
  d_mul : ∀ {z f g}, mem z f → mem z g →
    d (fun w => f w * g w) z = f z • d g z + g z • d f z

namespace GermDerivation

variable {X R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] (G : GermDerivation X R M)

/-- The class is closed under multiplication by a constant. -/
theorem mem_const_mul {z : X} {f : X → R} (c : R) (hf : G.mem z f) :
    G.mem z (fun w => c * f w) := G.mem_mul (G.mem_const z c) hf

/-- `d (c·f) = c · d f` for a constant `c`. -/
theorem d_const_mul {z : X} {f : X → R} (c : R) (hf : G.mem z f) :
    G.d (fun w => c * f w) z = c • G.d f z := by
  rw [G.d_mul (G.mem_const z c) hf, G.d_const, smul_zero, add_zero]

/-- The class is closed under differences. -/
theorem mem_sub {z : X} {f g : X → R} (hf : G.mem z f) (hg : G.mem z g) :
    G.mem z (fun w => f w - g w) := by
  have := G.mem_add hf (G.mem_const_mul (-1) hg)
  simpa [← sub_eq_add_neg] using this

/-- `d (f − g) = d f − d g`. -/
theorem d_sub {z : X} {f g : X → R} (hf : G.mem z f) (hg : G.mem z g) :
    G.d (fun w => f w - g w) z = G.d f z - G.d g z := by
  have e : (fun w => f w - g w) = fun w => f w + (-1) * g w := by funext w; ring
  rw [e, G.d_add hf (G.mem_const_mul (-1) hg), G.d_const_mul (-1) hg, neg_one_smul,
    ← sub_eq_add_neg]

/-- A linear functional of `d` splits over the five-term sum `A − B + C − D + E`. -/
theorem map_d_five {N : Type*} [AddCommGroup N] [Module R N] (ℓ : M →ₗ[R] N) {z : X}
    {A B C D E : X → R} (hA : G.mem z A) (hB : G.mem z B) (hC : G.mem z C) (hD : G.mem z D)
    (hE : G.mem z E) :
    ℓ (G.d (fun w => A w - B w + C w - D w + E w) z)
      = ℓ (G.d A z) - ℓ (G.d B z) + ℓ (G.d C z) - ℓ (G.d D z) + ℓ (G.d E z) := by
  rw [G.d_add (G.mem_sub (G.mem_add (G.mem_sub hA hB) hC) hD) hE,
    G.d_sub (G.mem_add (G.mem_sub hA hB) hC) hD, G.d_add (G.mem_sub hA hB) hC, G.d_sub hA hB]
  simp only [map_add, map_sub]

/-- A linear functional of `d` splits over the four-term sum `A + B − C + D`. -/
theorem map_d_four {N : Type*} [AddCommGroup N] [Module R N] (ℓ : M →ₗ[R] N) {z : X}
    {A B C D : X → R} (hA : G.mem z A) (hB : G.mem z B) (hC : G.mem z C) (hD : G.mem z D) :
    ℓ (G.d (fun w => A w + B w - C w + D w) z)
      = ℓ (G.d A z) + ℓ (G.d B z) - ℓ (G.d C z) + ℓ (G.d D z) := by
  rw [G.d_add (G.mem_sub (G.mem_add hA hB) hC) hD, G.d_sub (G.mem_add hA hB) hC,
    G.d_add hA hB]
  simp only [map_add, map_sub]

end GermDerivation

/-! ## The five-term arguments, over a commutative ring -/

/-- Membership in the twice-punctured line: `z ∈ {0, 1}ᶜ ↔ z ≠ 0 ∧ z ≠ 1`. -/
theorem mem_compl_zero_one {R : Type*} [Zero R] [One R] {z : R} :
    z ∈ ({0, 1}ᶜ : Set R) ↔ z ≠ 0 ∧ z ≠ 1 := by
  simp [not_or]

section FiveTermArgs

variable {R : Type*} [CommRing R]

/-- **The five arguments avoid `0` and `1`.** In a commutative ring without zero divisors,
let `a x = 1` and `c (1 − y) = 1` (so `a = 1/x`, `c = 1/(1−y)`). If `x, y ∉ {0, 1}` and
`x ≠ y`, then `y/x`, `(y/x)(1−x)/(1−y)` and `(1−x)/(1−y)` all differ from `0` and `1`. -/
theorem args_ne [NoZeroDivisors R] {x y a c : R} (ha : a * x = 1) (hc : c * (1 - y) = 1)
    (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hxy : x ≠ y) :
    y * a ≠ 0 ∧ y * a ≠ 1 ∧ y * a * ((1 - x) * c) ≠ 0 ∧
      y * a * ((1 - x) * c) ≠ 1 ∧ (1 - x) * c ≠ 0 ∧ (1 - x) * c ≠ 1 := by
  have h1x : 1 - x ≠ 0 := sub_ne_zero.2 (Ne.symm hx1)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h; exact hy0 (by linear_combination x * h - y * ha)
  · intro h; exact hxy (by linear_combination -(x * h) + y * ha)
  · intro h
    have : y * (1 - x) = 0 := by
      linear_combination x * (1 - y) * h + (-(y * (1 - x))) * ha
        + (-(y * (1 - x) * a * x)) * hc
    rcases mul_eq_zero.1 this with h' | h'
    · exact hy0 h'
    · exact h1x h'
  · intro h
    exact hxy (by
      linear_combination -(x * (1 - y) * h) + (y * (1 - x)) * ha
        + (y * (1 - x) * a * x) * hc)
  · intro h; exact h1x (by linear_combination (1 - y) * h - (1 - x) * hc)
  · intro h; exact hxy (by linear_combination -((1 - y) * h) + (1 - x) * hc)

/-- **The middle argument.** If `a x = 1`, `b y = 1`, `c (1 − y) = 1` and `d (1 − b) = 1`
(so `a = 1/x`, `b = 1/y`, `c = 1/(1−y)`, `d = 1/(1 − 1/y)`), then
`(1 − a) d = y a (1 − x) c`, i.e. `(1 − x⁻¹)/(1 − y⁻¹) = (y/x)·(1−x)/(1−y)`. -/
theorem flip_eq {x y a b c d : R} (ha : a * x = 1) (hb : b * y = 1) (hc : c * (1 - y) = 1)
    (hd : d * (1 - b) = 1) : (1 - a) * d = y * a * ((1 - x) * c) := by
  linear_combination (y * c) * ha + (-((1 - a) * c * d)) * hb + (-((1 - a) * d)) * hc
    + (-((1 - a) * c * y)) * hd

end FiveTermArgs

end QOU.Core.BlochRigidityAlgebra
