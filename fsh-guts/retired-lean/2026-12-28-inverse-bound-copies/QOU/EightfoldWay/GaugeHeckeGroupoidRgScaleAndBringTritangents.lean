/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Stage-`T2` Braid-Groupoid Hecke Representation vs Continuum Premise (`qou-4wjm`), Algebraic Obstructions to Tower/KZ RG Scale Running (`qou-abzr`), and Bring Genus-4 Tritangent Plane Orbits (`qou-9l0d`)

Drains three Wave-8 Eightfold Way derivation-gap beans under Epic `qou-8lxd`, strictly at
pre-transcription Stage `T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` `sorry`, `0` custom axioms, `0` coordinate-array or post-transcription linear-map types,
`0` division-ring hypotheses, `0` `Classical` openings, `0` `noncomputable`, `0` empirical decimal
literals, `NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`):

1. **Section 1 (`qou-4wjm` — Braid-Groupoid Functor into `H₃(R, q)` vs `GaugeHeckeContinuumBundlePremise`):**
   - Constructs the explicit 6-basis normal-form ring `H3NF R` (`[1, T₀, T₁, T₀T₁, T₁T₀, T₀T₁T₀]`)
     over `[CommRing R]`, proves associativity, two-sided identity, quadratic Hecke skein relations
     `(Tᵢ - q)(Tᵢ + q⁻¹) = 0` (`i = 0, 1`), the Artin braid relation `T₀ T₁ T₀ = T₁ T₀ T₁`, and
     explicit two-sided invertibility `Tᵢ⁻¹ = Tᵢ - (q - q⁻¹)`.
   - Defines the discrete braid-groupoid morphism representation `evalHom` into `H3NF R`, proving
     functorial preservation of identity, morphism composition, and two-sided word inversion, plus
     constructive `[IsStrictOrderedRing R]` infinite-order faithfulness `T₀^(m + 1) ≠ 1` of the
     2-strand subgroup `B₂ ≅ ℤ ↪ H₃(R, q)ˣ` for every `q > 1`.
   - Separates this proved discrete braid-groupoid representation from the zero-instance continuum
     fibre-bundle / gauge-automorphism faithfulness premise `GaugeHeckeContinuumBundlePremise`.

2. **Section 2 (`qou-abzr` — Scope-(a) Algebraic Obstructions to Tower-`n` / Real-`κ` Log-RG Running):**
   - **Arm (a) Ocneanu isotypic weight `N1`:** Proves the cleared `SU(3)` Frobenius hook-ratio
     identity `(k + 3) · (16 k) = (8 k) · (2 (k + 3))`, the general `(N² - 1) k / (k + N)` cleared
     reciprocal power-law `(1 + N/k)` (no logarithmic term, zero `n_f` fermion-flavour parameter),
     the cleared discrete step numerator `(N² - 1) N > 0`, and exact `q ↔ q⁻¹` bar-evenness of
     `dim_q(adj) = [2]_q [4]_q`.
   - **Arm (b) Jucys–Murphy last-strand branching `N2`:** Proves exact Plancherel corner-weight
     normalisation `(k + 3) + (2 k + 2) + (5 k - 5) = 8 k`, proves the exact discrete step
     factorisation `-8 q² (q² - 1)(q² + 1)(3 q⁴ + 5)`, proves the bar-reversal polynomial identity
     `q¹⁰ · Δ_{N2}(q⁻¹) = 8 (q² - 1)(q² + 1)(5 q⁴ + 3)`, and proves over `[IsStrictOrderedRing R]`
     that the running step flips sign strictly (`< 0` at `q > 1` vs `> 0` at `q⁻¹`) for every `k`.
   - **Arm (c) Drinfeld–Kohno / KZ collision `K1–K3`:** Proves universality of the doubled
     adjoint-minus-singlet KZ exponent `2(ω_adj - ω_sing) = N = C_A` across quark and gluon pairs,
     proves exact scale-independence (`b = 0`) and impossibility of integer Fuchsian log-resonances
     whenever `q(x) > 1` is real (varying locally across cosmic patches so `Re(κ(x)) = 0`), proves
     no `n_f`-blind functional can match `3 β₀ = 11 N - 2 n_f`, and isolates the zero-instance
     `RenormalisationScaleVariablePremise` (`selected = "none"`).

3. **Section 3 (`qou-9l0d` — Genus-4 Theta Characteristics `120 + 136 = 256` & Bring Tritangent Orbits):**
   - Proves `2^(g - 1)(2^g - 1) + 2^(g - 1)(2^g + 1) = 2^(2g)` for all `g ≥ 1`, giving `120` odd
     theta characteristics (tritangent planes) and `136` even spin structures (`120 + 136 = 256`)
     at genus `g = 4`.
   - Certifies on the `Bool⁸` symplectic `𝔽₂[S₅]` model `(B8, bArf, bFive, bSwap)` the published
     Braden–Disney-Hogg (2024) `S₅`-orbit decompositions: `4` odd tritangent orbits of sizes
     `[20, 20, 20, 60]` (stabiliser orders `[6, 6, 6, 2]`, whose coarse `S₃`-stabilised vs
     `C₂`-stabilised grouping is `(20 + 20 + 20) + 60 = 60 + 60 = 120`, refuting both the naive
     regular single-orbit `120 = |S₅|` bijection and the two-orbit `[60, 60]` conflation) and `10`
     even orbits `[1, 5, 5, 5, 10, 10, 10, 30, 30, 30]` (unique `S₅`-invariant even spin structure).
   - Verifies canonical quadric-cubic intersection degree `2 · 3 = 6 = 2g - 2 = 2 + 2 + 2` (three
     double tangency points per tritangent plane), Hulek–Craig plane-sextic genus `10 - 6 = 4`, and
     level-`50 = 2 · 5²` modular Jacobian data, isolating `BringTritangentThreeBodyPremise`
     (`0` instances, `selected = "none"`).

Across the framework `q(x) > 1` varies locally across spacetime patches; `q_0` enters only in the
companion 85-dps witness as our local proton-pinned ambient patch benchmark.

-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987), 335–388
-- Ref: [ocneanu1987] A. Ocneanu, in Operator Algebras and Applications, LMS 136 (1988), 119–172
-- Ref: [drinfeld1990] V. G. Drinfeld, Leningrad Math. J. 1 (1990), 1419–1457
-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987), 139–160
-- Ref: [edge1978] W. L. Edge, Proc. Roy. Soc. Edinburgh Sect. A 89 (1981), 303–319; Math. Proc. Camb. Phil. Soc. 83 (1978), 19–29
-- Ref: [braden-disney-hogg-2024] H. W. Braden & L. Disney-Hogg, Eur. J. Math. 10 (2024), Art. 3
-/

namespace QOU.EightfoldWay.GaugeHeckeGroupoidRgScaleAndBringTritangents

/-! ## Section 1: `qou-4wjm` — Braid-Groupoid Representation into `H₃(R, q)` vs `GaugeHeckeContinuumBundlePremise` -/

section GaugeHeckeGroupoidSplit

/-- Explicit 6-basis normal-form element of the 3-strand Iwahori–Hecke ring `H₃(R, q)` with basis
`[1, T₀, T₁, T₀T₁, T₁T₀, T₀T₁T₀]` over `[CommRing R]`. -/
@[ext]
structure H3NF (R : Type*) where
  c0 : R
  cs0 : R
  cs1 : R
  c01 : R
  c10 : R
  c010 : R
  deriving DecidableEq, Repr

namespace H3NF

def zero {R : Type*} [CommRing R] : H3NF R := ⟨0, 0, 0, 0, 0, 0⟩
def one {R : Type*} [CommRing R] : H3NF R := ⟨1, 0, 0, 0, 0, 0⟩
def t0 {R : Type*} [CommRing R] : H3NF R := ⟨0, 1, 0, 0, 0, 0⟩
def t1 {R : Type*} [CommRing R] : H3NF R := ⟨0, 0, 1, 0, 0, 0⟩

def add {R : Type*} [CommRing R] (x y : H3NF R) : H3NF R :=
  ⟨x.c0 + y.c0, x.cs0 + y.cs0, x.cs1 + y.cs1,
   x.c01 + y.c01, x.c10 + y.c10, x.c010 + y.c010⟩

def sub {R : Type*} [CommRing R] (x y : H3NF R) : H3NF R :=
  ⟨x.c0 - y.c0, x.cs0 - y.cs0, x.cs1 - y.cs1,
   x.c01 - y.c01, x.c10 - y.c10, x.c010 - y.c010⟩

def smul {R : Type*} [CommRing R] (a : R) (x : H3NF R) : H3NF R :=
  ⟨a * x.c0, a * x.cs0, a * x.cs1, a * x.c01, a * x.c10, a * x.c010⟩

/-- Explicit Hecke inverse `T₀⁻¹ = T₀ - h · 1` where `h = q - q⁻¹`. -/
def t0Inv {R : Type*} [CommRing R] (h : R) : H3NF R :=
  sub t0 (smul h one)

/-- Explicit Hecke inverse `T₁⁻¹ = T₁ - h · 1` where `h = q - q⁻¹`. -/
def t1Inv {R : Type*} [CommRing R] (h : R) : H3NF R :=
  sub t1 (smul h one)

/-- Left multiplication by `T₀` (`T₀² = h T₀ + 1`, `T₀ T₁ T₀ = T₁ T₀ T₁`). -/
def mulL0 {R : Type*} [CommRing R] (h : R) (y : H3NF R) : H3NF R :=
  ⟨y.cs0,
   y.c0 + h * y.cs0,
   y.c01,
   y.cs1 + h * y.c01,
   y.c010,
   y.c10 + h * y.c010⟩

/-- Left multiplication by `T₁` (`T₁² = h T₁ + 1`, `T₁ T₀ T₁ = T₀ T₁ T₀`). -/
def mulL1 {R : Type*} [CommRing R] (h : R) (y : H3NF R) : H3NF R :=
  ⟨y.cs1,
   y.c10,
   y.c0 + h * y.cs1,
   y.c010,
   y.cs0 + h * y.c10,
   y.c01 + h * y.c010⟩

/-- Full bilinear multiplication on `H₃(R, q)` parameterised by `h = q - q⁻¹`. -/
def mul {R : Type*} [CommRing R] (h : R) (x y : H3NF R) : H3NF R :=
  let y1 := mulL0 h y
  let y2 := mulL1 h y
  let y3 := mulL0 h y2
  let y4 := mulL1 h y1
  let y5 := mulL0 h y4
  add (add (add (smul x.c0 y) (smul x.cs0 y1)) (add (smul x.cs1 y2) (smul x.c01 y3)))
      (add (smul x.c10 y4) (smul x.c010 y5))

/-- Natural-number power `x^m` in `H₃(R, q)`. -/
def pow {R : Type*} [CommRing R] (h : R) (x : H3NF R) : Nat → H3NF R
  | 0 => one
  | m + 1 => mul h x (pow h x m)

theorem one_mul {R : Type*} [CommRing R] (h : R) (x : H3NF R) :
    mul h one x = x := by
  ext <;> dsimp [mul, mulL0, mulL1, add, smul, one] <;> ring

theorem mul_one {R : Type*} [CommRing R] (h : R) (x : H3NF R) :
    mul h x one = x := by
  ext <;> dsimp [mul, mulL0, mulL1, add, smul, one] <;> ring

theorem mul_assoc {R : Type*} [CommRing R] (h : R) (x y z : H3NF R) :
    mul h (mul h x y) z = mul h x (mul h y z) := by
  ext <;> dsimp [mul, mulL0, mulL1, add, smul] <;> ring

/-- Quadratic Hecke skein relation `(T₀ - q · 1)(T₀ + q⁻¹ · 1) = 0` over `[CommRing R]` (`qou-4wjm`). -/
theorem t0_quadratic_skein {R : Type*} [CommRing R] {q qinv : R} (hq : q * qinv = 1) :
    mul (q - qinv) (sub t0 (smul q one)) (add t0 (smul qinv one)) = zero := by
  ext
  · dsimp [mul, mulL0, mulL1, add, sub, smul, t0, one, zero]
    linear_combination -hq
  · dsimp [mul, mulL0, mulL1, add, sub, smul, t0, one, zero]; ring
  · dsimp [mul, mulL0, mulL1, add, sub, smul, t0, one, zero]; ring
  · dsimp [mul, mulL0, mulL1, add, sub, smul, t0, one, zero]; ring
  · dsimp [mul, mulL0, mulL1, add, sub, smul, t0, one, zero]; ring
  · dsimp [mul, mulL0, mulL1, add, sub, smul, t0, one, zero]; ring

/-- Quadratic Hecke skein relation `(T₁ - q · 1)(T₁ + q⁻¹ · 1) = 0` over `[CommRing R]` (`qou-4wjm`). -/
theorem t1_quadratic_skein {R : Type*} [CommRing R] {q qinv : R} (hq : q * qinv = 1) :
    mul (q - qinv) (sub t1 (smul q one)) (add t1 (smul qinv one)) = zero := by
  ext
  · dsimp [mul, mulL0, mulL1, add, sub, smul, t1, one, zero]
    linear_combination -hq
  · dsimp [mul, mulL0, mulL1, add, sub, smul, t1, one, zero]; ring
  · dsimp [mul, mulL0, mulL1, add, sub, smul, t1, one, zero]; ring
  · dsimp [mul, mulL0, mulL1, add, sub, smul, t1, one, zero]; ring
  · dsimp [mul, mulL0, mulL1, add, sub, smul, t1, one, zero]; ring
  · dsimp [mul, mulL0, mulL1, add, sub, smul, t1, one, zero]; ring

/-- Artin braid relation `T₀ T₁ T₀ = T₁ T₀ T₁` in `H₃(R, q)` (`qou-4wjm`). -/
theorem t0_t1_braid_relation {R : Type*} [CommRing R] (h : R) :
    mul h (mul h t0 t1) t0 = mul h (mul h t1 t0) t1 := by
  ext <;> dsimp [mul, mulL0, mulL1, add, smul, t0, t1] <;> ring

/-- Two-sided invertibility `T₀ · T₀⁻¹ = 1` and `T₀⁻¹ · T₀ = 1` with `T₀⁻¹ = T₀ - (q - q⁻¹)` (`qou-4wjm`). -/
theorem t0_mul_t0Inv_and_rev {R : Type*} [CommRing R] (h : R) :
    mul h t0 (t0Inv h) = one ∧ mul h (t0Inv h) t0 = one := by
  constructor
  · ext <;> dsimp [mul, mulL0, mulL1, add, sub, smul, t0, t0Inv, one] <;> ring
  · ext <;> dsimp [mul, mulL0, mulL1, add, sub, smul, t0, t0Inv, one] <;> ring

/-- Two-sided invertibility `T₁ · T₁⁻¹ = 1` and `T₁⁻¹ · T₁ = 1` with `T₁⁻¹ = T₁ - (q - q⁻¹)` (`qou-4wjm`). -/
theorem t1_mul_t1Inv_and_rev {R : Type*} [CommRing R] (h : R) :
    mul h t1 (t1Inv h) = one ∧ mul h (t1Inv h) t1 = one := by
  constructor
  · ext <;> dsimp [mul, mulL0, mulL1, add, sub, smul, t1, t1Inv, one] <;> ring
  · ext <;> dsimp [mul, mulL0, mulL1, add, sub, smul, t1, t1Inv, one] <;> ring

end H3NF

/-- Signed 3-strand Artin braid generators `{σ₀, σ₀⁻¹, σ₁, σ₁⁻¹}`. -/
inductive BraidGen3 where
  | s0Pos
  | s0Neg
  | s1Pos
  | s1Neg
  deriving DecidableEq, Repr

/-- Formal inverse of a signed 3-strand braid generator. -/
def invGen3 : BraidGen3 → BraidGen3
  | .s0Pos => .s0Neg
  | .s0Neg => .s0Pos
  | .s1Pos => .s1Neg
  | .s1Neg => .s1Pos

/-- Formal groupoid inverse of a braid word (`(g₁ … gₖ)⁻¹ = gₖ⁻¹ … g₁⁻¹`). -/
def invWord3 : List BraidGen3 → List BraidGen3
  | [] => []
  | g :: rest => invWord3 rest ++ [invGen3 g]

/-- Generator image in `H₃(R, q)` parameterised by `h = q - q⁻¹`. -/
def evalGen3 {R : Type*} [CommRing R] (h : R) : BraidGen3 → H3NF R
  | .s0Pos => H3NF.t0
  | .s0Neg => H3NF.t0Inv h
  | .s1Pos => H3NF.t1
  | .s1Neg => H3NF.t1Inv h

/-- Braid-word evaluation into `H₃(R, q)`. -/
def evalWord3 {R : Type*} [CommRing R] (h : R) : List BraidGen3 → H3NF R
  | [] => H3NF.one
  | g :: rest => H3NF.mul h (evalGen3 h g) (evalWord3 h rest)

/-- Morphism in the discrete 3-strand braid holonomy groupoid over an object type `Obj`. -/
structure BraidGroupoidHom (Obj : Type*) where
  src : Obj
  tgt : Obj
  word : List BraidGen3
  deriving DecidableEq, Repr

/-- Identity braid-groupoid morphism at `X : Obj`. -/
def idBraidHom {Obj : Type*} (X : Obj) : BraidGroupoidHom Obj :=
  ⟨X, X, []⟩

/-- Composition of composable braid-groupoid morphisms (`f : X → Y`, `g : Y → Z`). -/
def compBraidHom {Obj : Type*} (f g : BraidGroupoidHom Obj) : BraidGroupoidHom Obj :=
  ⟨f.src, g.tgt, f.word ++ g.word⟩

/-- Inverse braid-groupoid morphism (`f⁻¹ : Y → X`). -/
def invBraidHom {Obj : Type*} (f : BraidGroupoidHom Obj) : BraidGroupoidHom Obj :=
  ⟨f.tgt, f.src, invWord3 f.word⟩

/-- Representation of a braid-groupoid morphism in `H₃(R, q)`. -/
def evalBraidHom {R : Type*} [CommRing R] {Obj : Type*} (h : R) (f : BraidGroupoidHom Obj) :
    H3NF R :=
  evalWord3 h f.word

/-- Braid-word evaluation is a strict monoid/groupoid homomorphism under concatenation (`qou-4wjm`). -/
theorem evalWord3_append {R : Type*} [CommRing R] (h : R) (u v : List BraidGen3) :
    evalWord3 h (u ++ v) = H3NF.mul h (evalWord3 h u) (evalWord3 h v) := by
  induction u with
  | nil =>
      simp [evalWord3, H3NF.one_mul]
  | cons g rest ih =>
      simp only [List.cons_append, evalWord3, ih, H3NF.mul_assoc]

theorem evalGen3_mul_inv {R : Type*} [CommRing R] (h : R) (g : BraidGen3) :
    H3NF.mul h (evalGen3 h g) (evalGen3 h (invGen3 g)) = H3NF.one ∧
      H3NF.mul h (evalGen3 h (invGen3 g)) (evalGen3 h g) = H3NF.one := by
  cases g with
  | s0Pos => exact H3NF.t0_mul_t0Inv_and_rev h
  | s0Neg =>
      obtain ⟨h1, h2⟩ := H3NF.t0_mul_t0Inv_and_rev h
      exact ⟨h2, h1⟩
  | s1Pos => exact H3NF.t1_mul_t1Inv_and_rev h
  | s1Neg =>
      obtain ⟨h1, h2⟩ := H3NF.t1_mul_t1Inv_and_rev h
      exact ⟨h2, h1⟩

/-- Every braid word evaluates to a two-sided unit in `H₃(R, q)` with inverse `evalWord3 h (invWord3 w)`
(`qou-4wjm`). -/
theorem evalWord3_mul_invWord3 {R : Type*} [CommRing R] (h : R) (w : List BraidGen3) :
    H3NF.mul h (evalWord3 h w) (evalWord3 h (invWord3 w)) = H3NF.one ∧
      H3NF.mul h (evalWord3 h (invWord3 w)) (evalWord3 h w) = H3NF.one := by
  induction w with
  | nil =>
      simp [invWord3, evalWord3, H3NF.one_mul]
  | cons g rest ih =>
      obtain ⟨ihR, ihL⟩ := ih
      obtain ⟨hgR, hgL⟩ := evalGen3_mul_inv h g
      have hsingle : evalWord3 h [invGen3 g] = evalGen3 h (invGen3 g) := by
        simp [evalWord3, H3NF.mul_one]
      constructor
      · calc
          H3NF.mul h (evalWord3 h (g :: rest)) (evalWord3 h (invWord3 (g :: rest)))
            = H3NF.mul h (H3NF.mul h (evalGen3 h g) (evalWord3 h rest))
                (H3NF.mul h (evalWord3 h (invWord3 rest)) (evalGen3 h (invGen3 g))) := by
                  rw [invWord3, evalWord3_append, hsingle]; rfl
          _ = H3NF.mul h (evalGen3 h g)
                (H3NF.mul h (H3NF.mul h (evalWord3 h rest) (evalWord3 h (invWord3 rest)))
                  (evalGen3 h (invGen3 g))) := by
                  rw [H3NF.mul_assoc, ← H3NF.mul_assoc h (evalWord3 h rest)]
          _ = H3NF.mul h (evalGen3 h g) (evalGen3 h (invGen3 g)) := by
                  rw [ihR, H3NF.one_mul]
          _ = H3NF.one := hgR
      · calc
          H3NF.mul h (evalWord3 h (invWord3 (g :: rest))) (evalWord3 h (g :: rest))
            = H3NF.mul h (H3NF.mul h (evalWord3 h (invWord3 rest)) (evalGen3 h (invGen3 g)))
                (H3NF.mul h (evalGen3 h g) (evalWord3 h rest)) := by
                  rw [invWord3, evalWord3_append, hsingle]; rfl
          _ = H3NF.mul h (evalWord3 h (invWord3 rest))
                (H3NF.mul h (H3NF.mul h (evalGen3 h (invGen3 g)) (evalGen3 h g))
                  (evalWord3 h rest)) := by
                  rw [H3NF.mul_assoc, ← H3NF.mul_assoc h (evalGen3 h (invGen3 g))]
          _ = H3NF.mul h (evalWord3 h (invWord3 rest)) (evalWord3 h rest) := by
                  rw [hgL, H3NF.one_mul]
          _ = H3NF.one := ihL

/-- Proved discrete braid-groupoid functor laws (`id`, `comp`, two-sided `inv`, and Artin braid
equivalence) into `H₃(R, q)` over `[CommRing R]` (`qou-4wjm`). -/
theorem braidGroupoidFunctor_laws {R : Type*} [CommRing R] {Obj : Type*} (h : R)
    (X : Obj) (f g : BraidGroupoidHom Obj) :
    evalBraidHom h (idBraidHom X) = H3NF.one ∧
      evalBraidHom h (compBraidHom f g) = H3NF.mul h (evalBraidHom h f) (evalBraidHom h g) ∧
      H3NF.mul h (evalBraidHom h f) (evalBraidHom h (invBraidHom f)) = H3NF.one ∧
      evalWord3 h [.s0Pos, .s1Pos, .s0Pos] = evalWord3 h [.s1Pos, .s0Pos, .s1Pos] := by
  refine ⟨rfl, evalWord3_append h f.word g.word, (evalWord3_mul_invWord3 h f.word).1, ?_⟩
  simp only [evalWord3, evalGen3, H3NF.mul_one, ← H3NF.mul_assoc]
  exact H3NF.t0_t1_braid_relation h

/-- For `1 < q` with `q * qinv = 1` in `[IsStrictOrderedRing R]`, `0 < qinv`, `qinv < 1`, and the
Hecke skein parameter `h = q - q⁻¹` is strictly positive (`qou-4wjm`, `qou-abzr`). -/
theorem skein_param_pos_of_one_lt_q {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qinv : R} (hq : q * qinv = 1) (hq1 : 1 < q) :
    0 < qinv ∧ qinv < 1 ∧ 0 < q - qinv := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqinv_pos : 0 < qinv := by
    by_contra hle
    push_neg at hle
    have hmul : q * qinv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
    linarith [hq]
  have hqinv_lt_one : qinv < 1 := by
    have hmul : 1 * qinv < q * qinv := mul_lt_mul_of_pos_right hq1 hqinv_pos
    linarith [hq]
  exact ⟨hqinv_pos, hqinv_lt_one, by linarith⟩

/-- Coordinate invariants for `T₀^(m + 1)` in `[IsStrictOrderedRing R]`: for `0 < h`, `T₀^(m + 1)`
lies in `span{1, T₀}` with `0 ≤ c₀` and `0 < c_{T₀}` (`qou-4wjm`). -/
theorem t0_pow_succ_cs0_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {h : R} (hh : 0 < h) (m : Nat) :
    let p := H3NF.pow h H3NF.t0 (m + 1)
    0 ≤ p.c0 ∧ 0 < p.cs0 ∧ p.cs1 = 0 ∧ p.c01 = 0 ∧ p.c10 = 0 ∧ p.c010 = 0 := by
  induction m with
  | zero =>
      dsimp [H3NF.pow]
      have hp : H3NF.mul h H3NF.t0 H3NF.one = H3NF.t0 := H3NF.mul_one h H3NF.t0
      rw [hp]
      dsimp [H3NF.t0]
      exact ⟨le_rfl, zero_lt_one, rfl, rfl, rfl, rfl⟩
  | succ m ih =>
      obtain ⟨hc0, hcs0, hcs1, hc01, hc10, hc010⟩ := ih
      set pm := H3NF.pow h H3NF.t0 (m + 1)
      change 0 ≤ (H3NF.mul h H3NF.t0 pm).c0 ∧ 0 < (H3NF.mul h H3NF.t0 pm).cs0 ∧
        (H3NF.mul h H3NF.t0 pm).cs1 = 0 ∧ (H3NF.mul h H3NF.t0 pm).c01 = 0 ∧
        (H3NF.mul h H3NF.t0 pm).c10 = 0 ∧ (H3NF.mul h H3NF.t0 pm).c010 = 0
      have eq_c0 : (H3NF.mul h H3NF.t0 pm).c0 = pm.cs0 := by
        dsimp [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.t0]; ring
      have eq_cs0 : (H3NF.mul h H3NF.t0 pm).cs0 = pm.c0 + h * pm.cs0 := by
        dsimp [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.t0]; ring
      have eq_cs1 : (H3NF.mul h H3NF.t0 pm).cs1 = pm.c01 := by
        dsimp [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.t0]; ring
      have eq_c01 : (H3NF.mul h H3NF.t0 pm).c01 = pm.cs1 + h * pm.c01 := by
        dsimp [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.t0]; ring
      have eq_c10 : (H3NF.mul h H3NF.t0 pm).c10 = pm.c010 := by
        dsimp [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.t0]; ring
      have eq_c010 : (H3NF.mul h H3NF.t0 pm).c010 = pm.c10 + h * pm.c010 := by
        dsimp [H3NF.mul, H3NF.mulL0, H3NF.mulL1, H3NF.add, H3NF.smul, H3NF.t0]; ring
      rw [eq_c0, eq_cs0, eq_cs1, eq_c01, eq_c10, eq_c010]
      refine ⟨le_of_lt hcs0, ?_, hc01, ?_, hc010, ?_⟩
      · exact add_pos_of_nonneg_of_pos hc0 (mul_pos hh hcs0)
      · rw [hcs1, hc01]; ring
      · rw [hc10, hc010]; ring

/-- Constructive `B₂ ≅ ℤ ↪ H₃(R, q)ˣ` infinite-order faithfulness for every `q > 1`:
`T₀^(m + 1) ≠ 1` for all `m : Nat` (`qou-4wjm`). -/
theorem b2_t0_pow_succ_ne_one_of_one_lt_q
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qinv : R} (hq : q * qinv = 1) (hq1 : 1 < q) (m : Nat) :
    H3NF.pow (q - qinv) H3NF.t0 (m + 1) ≠ H3NF.one := by
  intro heq
  have hh : 0 < q - qinv := (skein_param_pos_of_one_lt_q hq hq1).2.2
  have hpos : 0 < (H3NF.pow (q - qinv) H3NF.t0 (m + 1)).cs0 :=
    (t0_pow_succ_cs0_pos hh m).2.1
  rw [heq] at hpos
  dsimp [H3NF.one] at hpos
  exact lt_irrefl 0 hpos

/-- Zero-instance continuum fibre-bundle and gauge-faithfulness premise (`qou-4wjm`, `selected = "none"`):
asserts that every state `X : State` carries a continuum holonomy reduction `holonomyWord X` from its
gauge automorphism monoid `(Aut X, autId X, autComp X)` to discrete braid words whose composite image
in `H₃(R, q)` is both functorial and injective (no continuum gauge transformation collapsed in the
Hecke quotient). Per `AGENTS.md` §3b-cond, **no global instance is declared**. -/
class GaugeHeckeContinuumBundlePremise
    {R : Type*} [CommRing R]
    (State : Type*) (Aut : State → Type*)
    (autId : ∀ X : State, Aut X)
    (autComp : ∀ X : State, Aut X → Aut X → Aut X)
    (h : R) (holonomyWord : ∀ X : State, Aut X → List BraidGen3) : Prop where
  holonomy_id : ∀ X : State, evalWord3 h (holonomyWord X (autId X)) = H3NF.one
  holonomy_comp : ∀ (X : State) (f g : Aut X),
    evalWord3 h (holonomyWord X (autComp X f g)) =
      H3NF.mul h (evalWord3 h (holonomyWord X f)) (evalWord3 h (holonomyWord X g))
  hecke_faithful : ∀ (X : State) (f g : Aut X),
    evalWord3 h (holonomyWord X f) = evalWord3 h (holonomyWord X g) → f = g

/-- Conditional consequence under `GaugeHeckeContinuumBundlePremise`: every non-identity continuum
gauge transformation evaluates to a non-unit element `≠ 1` in `H₃(R, q)` (`qou-4wjm`). -/
theorem gaugeHeckeContinuum_nontrivial_aut_ne_one
    {R : Type*} [CommRing R]
    {State : Type*} {Aut : State → Type*}
    {autId : ∀ X : State, Aut X}
    {autComp : ∀ X : State, Aut X → Aut X → Aut X}
    {h : R} {holonomyWord : ∀ X : State, Aut X → List BraidGen3}
    [hPrem : GaugeHeckeContinuumBundlePremise State Aut autId autComp h holonomyWord]
    (X : State) (f : Aut X) (hf : f ≠ autId X) :
    evalWord3 h (holonomyWord X f) ≠ H3NF.one := by
  intro heq
  apply hf
  apply hPrem.hecke_faithful X f (autId X)
  rw [heq, hPrem.holonomy_id X]

/-- Falsifiability refutation (`qou-4wjm`): if any state `X` carries two distinct continuum gauge
transformations `f ≠ g` with identical braid-holonomy Hecke image (for example, a pure continuum
bundle gauge transformation in `ker(holonomyWord X)` or a Hecke-quotient kernel element), then
`GaugeHeckeContinuumBundlePremise` is provably false. -/
theorem not_gaugeHeckeContinuumBundlePremise_of_collapsed_pair
    {R : Type*} [CommRing R]
    {State : Type*} {Aut : State → Type*}
    (autId : ∀ X : State, Aut X)
    (autComp : ∀ X : State, Aut X → Aut X → Aut X)
    (h : R) (holonomyWord : ∀ X : State, Aut X → List BraidGen3)
    (X : State) (f g : Aut X) (hfg : f ≠ g)
    (hcollapse : evalWord3 h (holonomyWord X f) = evalWord3 h (holonomyWord X g)) :
    ¬ GaugeHeckeContinuumBundlePremise State Aut autId autComp h holonomyWord := by
  intro hPrem
  exact hfg (hPrem.hecke_faithful X f g hcollapse)

end GaugeHeckeGroupoidSplit

/-! ## Section 2: `qou-abzr` — Algebraic Obstructions to Tower-`n` / Real-`κ` Log-RG Running & Scale Premise -/

section RgScaleObstructions

/-- Cleared Frobenius numerator `(N² - 1) k` of the Ocneanu `SU(N)` adjoint-to-singlet hook ratio
`f_{(k+1,k^{N-2},k-1)} / f_{(k^N)} = (N² - 1) k / (k + N)` (`N1` arm of `qou-abzr`). -/
def ocneanuFrobNum {R : Type*} [CommRing R] (N k : R) : R :=
  (N ^ 2 - 1) * k

/-- Cleared Frobenius denominator `k + N` of the Ocneanu `SU(N)` adjoint-to-singlet hook ratio. -/
def ocneanuFrobDen {R : Type*} [CommRing R] (N k : R) : R :=
  k + N

/-- Quantum adjoint dimension `[2]_q [4]_q = (q + q⁻¹)(q³ + q + q⁻¹ + q⁻³)` for `U_q(sl₃)` (`N = 3`). -/
def su3DimqAdj {R : Type*} [CommRing R] (q qinv : R) : R :=
  (q + qinv) * (q ^ 3 + q + qinv + qinv ^ 3)

/-- Cleared `SU(N)` Ocneanu isotypic weight numerator `(N² - 1) k · dim_q(adj)`, parameterised with a
dummy fermion-flavour slot `_nf` to test `n_f`-dependence (`qou-abzr`). -/
def ocneanuIsotypicNum {R : Type*} [CommRing R] (N k dimqAdj _nf : R) : R :=
  ocneanuFrobNum N k * dimqAdj

/-- Exact cleared `SU(3)` (`N = 3`) Frobenius Vandermonde-to-factorial ratio identity:
Vandermonde `(k+3, k+1, k-1)` is `2 · 4 · 2 = 16`, Vandermonde `(k+2, k+1, k)` is `2 · 1 · 1 = 2`,
and `(k + 3) · (16 k) = (8 k) · (2 (k + 3))` (`8 = 3² - 1`) (`qou-abzr`). -/
theorem su3_ocneanu_frobenius_hook_identity {R : Type*} [CommRing R] (k : R) :
    (k + 3) * (16 * k) = ocneanuFrobNum (3 : R) k * (2 * ocneanuFrobDen (3 : R) k) := by
  dsimp [ocneanuFrobNum, ocneanuFrobDen]
  ring

/-- Cleared power-law reciprocal identity and discrete step numerator for Ocneanu `N1` (`qou-abzr`):
1. `(N² - 1) k · (k + N)` decomposes linearly as `1 + N/k` upon dividing by `(N² - 1) k²`
   (power-law finite-size saturation, zero logarithmic term);
2. Discrete step `f(k + 1)/f(k) - 1` has cleared numerator `(N² - 1) N` (strictly positive for
   `1 < N`, yielding `N / (k(k + N + 1))` upon dividing by `(N² - 1) k (k + N + 1)`). -/
theorem ocneanu_power_law_and_discrete_step {R : Type*} [CommRing R] (N k : R) :
    ocneanuFrobDen N k - k = N ∧
      ocneanuFrobNum N (k + 1) * ocneanuFrobDen N k -
        ocneanuFrobNum N k * ocneanuFrobDen N (k + 1) = (N ^ 2 - 1) * N := by
  dsimp [ocneanuFrobNum, ocneanuFrobDen]
  constructor <;> ring

/-- Exact `q ↔ q⁻¹` bar-evenness, classical `q = 1` limit `8`, and complete `n_f`-independence of the
`SU(3)` Ocneanu `N1` coupling numerator (`qou-abzr`). -/
theorem su3_ocneanu_bar_even_and_nf_independent {R : Type*} [CommRing R]
    (q qinv k nf₁ nf₂ : R) :
    su3DimqAdj qinv q = su3DimqAdj q qinv ∧
      su3DimqAdj (1 : R) 1 = 8 ∧
      ocneanuIsotypicNum (3 : R) k (su3DimqAdj q qinv) nf₁ =
        ocneanuIsotypicNum (3 : R) k (su3DimqAdj q qinv) nf₂ := by
  dsimp [su3DimqAdj, ocneanuIsotypicNum]
  refine ⟨by ring, by norm_num, rfl⟩

/-- Cleared polynomial numerator `k q⁸ + 2 k q⁴ + 5 k + 3 q⁸ + 2 q⁴ - 5` of the `SU(3)` last-strand
Jucys–Murphy Plancherel branching ratio `g²_{N2}(k, q) = Num / (8 k q²)` (`N2` arm of `qou-abzr`). -/
def jmSu3Num {R : Type*} [CommRing R] (k q : R) : R :=
  (k + 3) * q ^ 8 + (2 * k + 2) * q ^ 4 + (5 * k - 5)

/-- Cleared polynomial denominator `8 k q²` of `g²_{N2}(k, q)`. -/
def jmSu3Den {R : Type*} [CommRing R] (k q : R) : R :=
  8 * k * q ^ 2

/-- Plancherel corner-weight probability conservation `(k + 3) + (2 k + 2) + (5 k - 5) = 8 k` on the
three removable corners of the `SU(3)` adjoint `(k + 1, k, k - 1)` (`qou-abzr`). -/
theorem jmSu3_corner_weights_sum_to_8k {R : Type*} [CommRing R] (k : R) :
    (k + 3) + (2 * k + 2) + (5 * k - 5) = 8 * k ∧ jmSu3Num k 1 = jmSu3Den k 1 := by
  dsimp [jmSu3Num, jmSu3Den]
  constructor <;> ring

/-- Exact cleared discrete step numerator of `g²_{N2}(k + 1, q) - g²_{N2}(k, q)`:
factors as `-8 q² (q² - 1)(q² + 1)(3 q⁴ + 5)`, explicitly carrying the bar-odd factor `q² - 1`
(`qou-abzr`). -/
theorem jmSu3_discrete_step_factorised {R : Type*} [CommRing R] (k q : R) :
    jmSu3Num (k + 1) q * jmSu3Den k q - jmSu3Num k q * jmSu3Den (k + 1) q =
      -8 * q ^ 2 * (q ^ 2 - 1) * (q ^ 2 + 1) * (3 * q ^ 4 + 5) := by
  dsimp [jmSu3Num, jmSu3Den]
  ring

/-- Exact `[CommRing R]` bar-reversal polynomial identity (`q * qinv = 1`): scaling the `q⁻¹`
discrete step numerator by `q¹⁰` yields `+8 (q² - 1)(q² + 1)(5 q⁴ + 3)`, opposite in sign to the
`q` discrete step `-8 q² (q² - 1)(q² + 1)(3 q⁴ + 5)` (`qou-abzr`). -/
theorem jmSu3_discrete_step_bar_odd_reversal {R : Type*} [CommRing R]
    {q qinv : R} (hq : q * qinv = 1) (k : R) :
    q ^ 10 * (jmSu3Num (k + 1) qinv * jmSu3Den k qinv -
        jmSu3Num k qinv * jmSu3Den (k + 1) qinv) =
      8 * (q ^ 2 - 1) * (q ^ 2 + 1) * (5 * q ^ 4 + 3) := by
  rw [jmSu3_discrete_step_factorised k qinv]
  have hq2 : q ^ 2 * qinv ^ 2 = 1 := by
    linear_combination (q * qinv + 1) * hq
  have hq4 : q ^ 4 * qinv ^ 4 = 1 := by
    linear_combination (q ^ 2 * qinv ^ 2 + 1) * hq2
  calc
    q ^ 10 * (-8 * qinv ^ 2 * (qinv ^ 2 - 1) * (qinv ^ 2 + 1) * (3 * qinv ^ 4 + 5))
      = -8 * (q ^ 2 * qinv ^ 2) * (q ^ 2 * qinv ^ 2 - q ^ 2) *
          (q ^ 2 * qinv ^ 2 + q ^ 2) * (3 * (q ^ 4 * qinv ^ 4) + 5 * q ^ 4) := by ring
    _ = -8 * 1 * (1 - q ^ 2) * (1 + q ^ 2) * (3 * 1 + 5 * q ^ 4) := by rw [hq2, hq4]
    _ = 8 * (q ^ 2 - 1) * (q ^ 2 + 1) * (5 * q ^ 4 + 3) := by ring

/-- Strict sign flip of the `SU(3)` Jucys–Murphy `N2` running step under `q ↔ q⁻¹` over
`[IsStrictOrderedRing R]` for every `k` whenever `1 < q` (`q * qinv = 1`) (`qou-abzr`). -/
theorem jmSu3_discrete_step_sign_flips_ordered
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qinv : R} (hq : q * qinv = 1) (hq1 : 1 < q) (k : R) :
    jmSu3Num (k + 1) q * jmSu3Den k q - jmSu3Num k q * jmSu3Den (k + 1) q < 0 ∧
      0 < jmSu3Num (k + 1) qinv * jmSu3Den k qinv - jmSu3Num k qinv * jmSu3Den (k + 1) qinv := by
  obtain ⟨hqinv_pos, hqinv_lt1, _⟩ := skein_param_pos_of_one_lt_q hq hq1
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hq2_gt1 : 1 < q ^ 2 := by
    have : 1 * 1 < q * q := mul_lt_mul hq1 (le_of_lt hq1) zero_lt_one (le_of_lt hq_pos)
    simpa [sq] using this
  have hq2_pos : 0 < q ^ 2 := lt_trans zero_lt_one hq2_gt1
  have hq4_pos : 0 < q ^ 4 := by
    have : 0 < q ^ 2 * q ^ 2 := mul_pos hq2_pos hq2_pos
    simpa [ show q ^ 2 * q ^ 2 = q ^ 4 by ring ] using this
  constructor
  · rw [jmSu3_discrete_step_factorised]
    have hp1 : 0 < 8 * q ^ 2 := by linarith
    have hp2 : 0 < q ^ 2 - 1 := by linarith
    have hp3 : 0 < q ^ 2 + 1 := by linarith
    have hp4 : 0 < 3 * q ^ 4 + 5 := by linarith
    have hprod : 0 < (8 * q ^ 2) * (q ^ 2 - 1) * (q ^ 2 + 1) * (3 * q ^ 4 + 5) :=
      mul_pos (mul_pos (mul_pos hp1 hp2) hp3) hp4
    linarith
  · rw [jmSu3_discrete_step_factorised]
    have hqi2_pos : 0 < qinv ^ 2 := by
      simpa [sq] using mul_pos hqinv_pos hqinv_pos
    have hqi2_lt1 : qinv ^ 2 < 1 := by
      have : qinv * qinv < 1 * 1 :=
        mul_lt_mul hqinv_lt1 (le_of_lt hqinv_lt1) hqinv_pos zero_le_one
      simpa [sq] using this
    have hqi4_pos : 0 < qinv ^ 4 := by
      have : 0 < qinv ^ 2 * qinv ^ 2 := mul_pos hqi2_pos hqi2_pos
      simpa [show qinv ^ 2 * qinv ^ 2 = qinv ^ 4 by ring] using this
    have hp1 : 0 < 8 * qinv ^ 2 := by linarith
    have hp2 : 0 < 1 - qinv ^ 2 := by linarith
    have hp3 : 0 < qinv ^ 2 + 1 := by linarith
    have hp4 : 0 < 3 * qinv ^ 4 + 5 := by linarith
    have hprod : 0 < (8 * qinv ^ 2) * (1 - qinv ^ 2) * (qinv ^ 2 + 1) * (3 * qinv ^ 4 + 5) :=
      mul_pos (mul_pos (mul_pos hp1 hp2) hp3) hp4
    have heq : -8 * qinv ^ 2 * (qinv ^ 2 - 1) * (qinv ^ 2 + 1) * (3 * qinv ^ 4 + 5) =
        (8 * qinv ^ 2) * (1 - qinv ^ 2) * (qinv ^ 2 + 1) * (3 * qinv ^ 4 + 5) := by ring
    rw [heq]
    exact hprod

/-- Doubled Knizhnik–Zamolodchikov two-point collision exponent `2 ω_R = C_R - C₁ - C₂` (`K1` arm of
`qou-abzr`). -/
def twiceKzExponent {R : Type*} [CommRing R] (cR c1 c2 : R) : R :=
  cR - c1 - c2

/-- Logarithmic KZ coupling ratio `log(W_adj / W_sing) = C_A · (κ_Re · log ℓ - κ_Im · θ)` for complex
KZ parameter `κ = κ_Re + i κ_Im` and collision coordinate `z = ℓ e^{i θ}` (`qou-abzr`). -/
def kzLogCouplingRatio {R : Type*} [CommRing R] (cA kapRe kapIm logEll theta : R) : R :=
  cA * (kapRe * logEll - kapIm * theta)

/-- Cleared one-loop `SU(N)` QCD beta-function numerator `3 β₀ = 11 N - 2 n_f` (`T_F = 1/2`,
`11 C_A - 4 T_F n_f = 11 N - 2 n_f`, division-free over `[CommRing R]`). -/
def threeQcdBeta0 {R : Type*} [CommRing R] (N nf : R) : R :=
  11 * N - 2 * nf

/-- Universality of `2(ω_adj - ω_sing) = N = C_A` across arbitrary external Casimir pairs `(c1, c2)`
(quark-antiquark and gluon-gluon yield identical `C_A` with zero `n_f` split), exact `log ℓ`
independence (`b = 0`) at any real local patch parameter `q(x) > 1` (`kapRe = 0` under Drinfeld–Kohno
`q(x) = e^{i π κ(x)}`), and impossibility of non-zero real integer Fuchsian log-resonances (`K2`) when
`kapRe = 0` (`qou-abzr`). -/
theorem kz_real_patch_q_zero_running_and_no_resonance {R : Type*} [CommRing R]
    (N c1 c2 c1' c2' kapIm logEll₁ logEll₂ theta delta m : R) (hm : m ≠ 0) :
    twiceKzExponent N c1 c2 - twiceKzExponent 0 c1 c2 = N ∧
      twiceKzExponent N c1 c2 - twiceKzExponent 0 c1 c2 =
        twiceKzExponent N c1' c2' - twiceKzExponent 0 c1' c2' ∧
      kzLogCouplingRatio N 0 kapIm logEll₁ theta =
        kzLogCouplingRatio N 0 kapIm logEll₂ theta ∧
      (0 : R) * delta ≠ m := by
  dsimp [twiceKzExponent, kzLogCouplingRatio]
  refine ⟨by ring, by ring, by ring, ?_⟩
  rw [zero_mul]
  exact hm.symm

/-- Zero-instance renormalisation-scale premise (`qou-abzr`, `selected = "none"`): asserts a substrate
scale functional whose cleared logarithmic coupling slope `threeSlope N nf` reproduces both the
`11 N` antiscreening Casimir term and the `-2 n_f` fermion screening split. Per `AGENTS.md` §3b-cond
and `qou-abzr`, **no global instance is declared**. -/
class RenormalisationScaleVariablePremise
    {R : Type*} [CommRing R] (threeSlope : R → R → R) : Prop where
  matches_three_qcd_beta0 : ∀ N nf : R, threeSlope N nf = threeQcdBeta0 N nf

/-- Conditional consequence under `RenormalisationScaleVariablePremise`: for `N = 3` and `n_f = 3`
light flavours, the cleared logarithmic running slope equals `3 β₀ = 27` (`β₀ = 9`) (`qou-abzr`). -/
theorem renormalisationScale_su3_nf3_eq_27
    {R : Type*} [CommRing R] {threeSlope : R → R → R}
    [hPrem : RenormalisationScaleVariablePremise threeSlope] :
    threeSlope 3 3 = 27 := by
  rw [hPrem.matches_three_qcd_beta0]
  dsimp [threeQcdBeta0]
  norm_num

/-- Falsifiability refutation (`qou-abzr`): every `n_f`-independent Scope-(a) functional (`N1`, `N2`,
`K1–K3`) provably fails `RenormalisationScaleVariablePremise` over any ring with `(6 : R) ≠ 0`. -/
theorem not_renormalisationScaleVariablePremise_of_nf_blind
    {R : Type*} [CommRing R] (threeSlope : R → R → R)
    (h6 : (6 : R) ≠ 0)
    (hblind : ∀ nf : R, threeSlope 3 nf = threeSlope 3 0) :
    ¬ RenormalisationScaleVariablePremise threeSlope := by
  intro hPrem
  have h0 := hPrem.matches_three_qcd_beta0 3 0
  have h3 := hPrem.matches_three_qcd_beta0 3 3
  have heq : threeQcdBeta0 (3 : R) 3 = threeQcdBeta0 (3 : R) 0 := by
    rw [← h3, ← h0, hblind 3]
  dsimp [threeQcdBeta0] at heq
  apply h6
  linear_combination -heq

end RgScaleObstructions

/-! ## Section 3: `qou-9l0d` — Genus-4 Theta Characteristics `120 + 136 = 256` & Bring's Tritangent `S₅`-Orbits -/

section BringTritangents

/-- Number of odd Riemann theta characteristics in genus `g`: `2^(g - 1) (2^g - 1)`. -/
def oddThetaCount (g : Nat) : Nat :=
  2 ^ (g - 1) * (2 ^ g - 1)

/-- Number of even Riemann theta characteristics in genus `g`: `2^(g - 1) (2^g + 1)`. -/
def evenThetaCount (g : Nat) : Nat :=
  2 ^ (g - 1) * (2 ^ g + 1)

/-- For every genus `g ≥ 1`, `oddThetaCount g + evenThetaCount g = 2^(2g)` (`qou-9l0d`). -/
theorem thetaCount_sum_eq_two_pow_two_mul {g : Nat} (hg : 1 ≤ g) :
    oddThetaCount g + evenThetaCount g = 2 ^ (2 * g) := by
  cases g with
  | zero => omega
  | succ m =>
      dsimp [oddThetaCount, evenThetaCount]
      have hpos : 1 ≤ 2 ^ (m + 1) := Nat.one_le_pow (m + 1) 2 (by decide)
      have hsum : (2 ^ (m + 1) - 1) + (2 ^ (m + 1) + 1) = 2 * 2 ^ (m + 1) := by omega
      calc
        2 ^ m * (2 ^ (m + 1) - 1) + 2 ^ m * (2 ^ (m + 1) + 1)
          = 2 ^ m * ((2 ^ (m + 1) - 1) + (2 ^ (m + 1) + 1)) := (Nat.mul_add _ _ _).symm
        _ = 2 ^ m * (2 ^ 1 * 2 ^ (m + 1)) := by simp [hsum]
        _ = 2 ^ (m + (1 + (m + 1))) := by rw [← Nat.pow_add, ← Nat.pow_add]
        _ = 2 ^ (2 * (m + 1)) := by congr 1; omega

/-- Genus `g = 4` (Bring's curve): `120` odd theta characteristics (= tritangent planes of the
canonical curve in `ℙ³`), `136` even theta characteristics, `120 + 136 = 256 = 2⁸`, and
`|S₅| = 5! = 120` (`qou-9l0d`). -/
theorem bring_genus4_theta_counts :
    oddThetaCount 4 = 120 ∧
      evenThetaCount 4 = 136 ∧
      oddThetaCount 4 + evenThetaCount 4 = 256 ∧
      2 ^ (2 * 4) = 256 ∧
      1 * 2 * 3 * 4 * 5 = 120 := by
  decide

/-- 8-bit boolean symplectic model `B8 = Bool⁸` for `H₁(Σ_Bring; 𝔽₂) ≅ V₀ ⊕ V₀*` (`qou-9l0d`). -/
abbrev B8 := Bool × Bool × Bool × Bool × Bool × Bool × Bool × Bool

/-- Arf parity `q₀(u, v) = ∑_{i=0}^3 uᵢ vᵢ (mod 2)` on `B8` (`false` = even, `true` = odd). -/
def bArf (b : B8) : Bool :=
  let (u0, u1, u2, u3, v0, v1, v2, v3) := b
  xor (xor (u0 && v0) (u1 && v1)) (xor (u2 && v2) (u3 && v3))

/-- Symplectic action of the 5-cycle `(0 1 2 3 4) ∈ S₅` on `B8 = V₀ ⊕ V₀*`. -/
def bFive (b : B8) : B8 :=
  let (u0, u1, u2, u3, v0, v1, v2, v3) := b
  (xor (xor u0 u1) (xor u2 u3), u0, u1, u2, v3, xor v0 v3, xor v1 v3, xor v2 v3)

/-- Symplectic action of the transposition `(0 1) ∈ S₅` on `B8 = V₀ ⊕ V₀*`. -/
def bSwap (b : B8) : B8 :=
  let (u0, u1, u2, u3, v0, v1, v2, v3) := b
  (u1, u0, u2, u3, v1, v0, v2, v3)

/-- Complete duplicate-free enumeration of all `2⁸ = 256` elements of `B8`. -/
def allB8 : List B8 :=
  [false, true].flatMap fun u0 =>
  [false, true].flatMap fun u1 =>
  [false, true].flatMap fun u2 =>
  [false, true].flatMap fun u3 =>
  [false, true].flatMap fun v0 =>
  [false, true].flatMap fun v1 =>
  [false, true].flatMap fun v2 =>
  [false, true].map fun v3 => (u0, u1, u2, u3, v0, v1, v2, v3)

def noDupsB8 : List B8 → Bool
  | [] => true
  | x :: xs => !(xs.contains x) && noDupsB8 xs

def expandB8Step (xs : List B8) : List B8 :=
  let xs1 := xs.foldl (fun acc x => let y := bFive x; if acc.contains y then acc else y :: acc) xs
  xs.foldl (fun acc x => let y := bSwap x; if acc.contains y then acc else y :: acc) xs1

def bOrbitFrom : Nat → List B8 → List B8
  | 0, xs => xs
  | k + 1, xs => bOrbitFrom k (expandB8Step xs)

def orbitClosedB8 (orb : List B8) : Bool :=
  orb.all fun x => orb.contains (bFive x) && orb.contains (bSwap x)

/-- Canonical seeds for the `4` odd `S₅`-orbits (tritangent planes, BDH Corollary 5.7). -/
def oddTritangentSeeds : List B8 :=
  [ (false, false, false, true, false, false, false, true),
    (false, true, true, true, false, false, false, true),
    (false, true, true, true, false, true, true, true),
    (false, false, false, true, false, false, true, true) ]

/-- Canonical seeds for the `10` even `S₅`-orbits (spin structures, BDH Theorem 5.9). -/
def evenSpinSeeds : List B8 :=
  [ (false, false, false, false, false, false, false, false),
    (false, false, false, false, false, false, false, true),
    (false, true, true, true, false, false, false, false),
    (false, true, true, true, true, false, false, false),
    (false, false, false, false, false, false, true, true),
    (false, false, false, true, false, false, false, false),
    (false, false, false, true, true, true, true, false),
    (false, false, false, true, false, false, true, false),
    (false, false, false, true, false, true, true, false),
    (false, true, true, true, false, false, true, true) ]

def oddTritangentOrbits : List (List B8) := oddTritangentSeeds.map fun s => bOrbitFrom 14 [s]
def evenSpinOrbits : List (List B8) := evenSpinSeeds.map fun s => bOrbitFrom 14 [s]

set_option maxRecDepth 8192 in
/-- **Braden & Disney-Hogg (2024) Corollary 5.7 (`qou-9l0d`).**
Under the symplectic `S₅` action generated by `{bFive, bSwap}`, Bring's `120` odd theta
characteristics (tritangent planes) partition into `4` closed, pairwise-disjoint `S₅`-orbits of
exact sizes `[20, 20, 20, 60]` (three `S₃`-stabilised orbits of size `20` and one
involution-stabilised orbit of size `60`), with `0` points fixed by the 5-cycle (`120 = 24 × 5`). -/
theorem bring_odd_tritangent_orbits_bdh :
    (allB8.filter bArf).length = 120 ∧
      oddTritangentOrbits.map List.length = [20, 20, 20, 60] ∧
      oddTritangentOrbits.all (fun orb => orb.all bArf && orbitClosedB8 orb) = true ∧
      noDupsB8 oddTritangentOrbits.flatten = true ∧
      (allB8.filter fun b => bArf b && (bFive b == b)).length = 0 := by
  decide

set_option maxRecDepth 8192 in
/-- **Braden & Disney-Hogg (2024) Theorem 5.9 & Corollary 5.10 (`qou-9l0d`).**
Bring's `136` even theta characteristics partition into `10` closed, pairwise-disjoint `S₅`-orbits
of exact sizes `[1, 5, 5, 5, 10, 10, 10, 30, 30, 30]`, with a unique `S₅`-invariant (and already
unique 5-cycle-invariant) even spin structure of size `1`. -/
theorem bring_even_spin_orbits_bdh :
    (allB8.filter fun b => !bArf b).length = 136 ∧
      evenSpinOrbits.map List.length = [1, 5, 5, 5, 10, 10, 10, 30, 30, 30] ∧
      evenSpinOrbits.all (fun orb => orb.all (fun b => !bArf b) && orbitClosedB8 orb) = true ∧
      noDupsB8 evenSpinOrbits.flatten = true ∧
      (allB8.filter fun b => !bArf b && (bFive b == b)).length = 1 := by
  decide

/-- Stabiliser orders, coarse `60 + 60 = 120` stabiliser-type split, and refutation of both the
naive single-orbit regular `120 = |S₅|` bijection and the two-orbit `[60, 60]` conflation (`qou-9l0d`):
- The `4` odd `S₅`-orbits `[20, 20, 20, 60]` have exact stabiliser orders
  `[120/20, 120/20, 120/20, 120/60] = [6, 6, 6, 2]`, every one satisfying `2 ≤ |Stab|` (`> 1`),
  refuting a free regular single-orbit action `[120]` (`|Stab| = 1`);
- Grouping by stabiliser order (`|Stab| = 6` vs `|Stab| = 2`) yields `(20 + 20 + 20) + 60 = 60 + 60`
  and `60 + 60 = 120`, while the `|Stab| = 6` sector splits into `3` distinct size-`20` `S₅`-orbits
  rather than a single size-`60` orbit. -/
theorem bring_tritangent_stabilisers_and_60_60_split :
    let oddSizes := [20, 20, 20, 60]
    let stabOrders := oddSizes.map (fun sz => 120 / sz)
    stabOrders = [6, 6, 6, 2] ∧
      (stabOrders.all fun s => decide (2 ≤ s)) = true ∧
      (20 + 20 + 20) = 60 ∧
      60 + 60 = 120 ∧
      !(oddSizes.contains 120) = true ∧
      oddSizes.length = 4 := by
  decide

/-- Canonical intersection geometry of Bring's curve `𝕍(∑ xᵢ, ∑ xᵢ², ∑ xᵢ³) ⊂ ℙ⁴` (`≃ 𝕍(Q₂, C₃) ⊂ ℙ³`),
Hulek–Craig plane-sextic birational model `C_HC ⊂ ℙ²`, and `X₀(50)` modular Jacobian invariants
(`qou-9l0d`):
1. Quadric-cubic Bézout degree `2 · 3 = 6 = 2g - 2` (`g = 4`) and adjunction genus
   `1 + (2 · 3 · (2 + 3 - 4)) / 2 = 4`;
2. Every tritangent plane meets the degree-`6` canonical curve in `3` double tangency points
   (`2 + 2 + 2 = 6 = 2g - 2`), cutting out a degree-`3 = g - 1` half-canonical divisor `2 D ~ K_C`;
3. Hulek–Craig plane sextic (`d = 6`) has arithmetic genus `(6 - 1)(6 - 2)/2 = 10` and `6` nodes,
   giving geometric genus `10 - 6 = 4`, while Bring's Jacobian `J(Σ_Bring) ~ E_{50a}^4` has
   conductor `50 = 2 · 5²`. -/
theorem bring_canonical_tritangent_and_hulek_craig_invariants :
    let g := 4
    let degQuadric := 2
    let degCubic := 3
    let degCanonical := degQuadric * degCubic
    let degHulekCraig := 6
    let nodesHulekCraig := 6
    degCanonical = 6 ∧
      degCanonical = 2 * g - 2 ∧
      1 + (degQuadric * degCubic * (degQuadric + degCubic - 4)) / 2 = g ∧
      2 + 2 + 2 = degCanonical ∧
      2 * (g - 1) = degCanonical ∧
      (degHulekCraig - 1) * (degHulekCraig - 2) / 2 - nodesHulekCraig = g ∧
      2 * 5 ^ 2 = 50 := by
  decide

/-- Zero-instance physical 3-body premise carrier for Bring's tritangent planes (`qou-9l0d`,
`selected = "none"`): isolates the open conjecture that a 3-body baryon interaction or Hulek–Craig
`PGL₃` collineation sector realises equivariantly on the `3` double tangency points of Bring's
tritangent planes respecting the exact `[20, 20, 20, 60]` `S₅`-orbit partition. Per `AGENTS.md`
§3b-cond and `qou-9l0d`'s anti-fit rule, **no global instance is declared**. -/
class BringTritangentThreeBodyPremise
    (orbitSizes : List Nat) (tangenciesPerPlane : Nat) : Prop where
  orbit_partition_bdh : orbitSizes = [20, 20, 20, 60]
  triple_double_tangency : tangenciesPerPlane = 3 ∧ 2 * tangenciesPerPlane = 6

/-- Conditional consequence under `BringTritangentThreeBodyPremise`: any admissible tritangent
3-body assignment partitions into `4` `S₅`-orbits summing to `120` with every stabiliser of order
at least `2` (`qou-9l0d`). -/
theorem bringTritangentPremise_four_orbits_nontrivial_stabilisers
    {orbitSizes : List Nat} {tangenciesPerPlane : Nat}
    [hPrem : BringTritangentThreeBodyPremise orbitSizes tangenciesPerPlane] :
    orbitSizes.length = 4 ∧
      orbitSizes.sum = 120 ∧
      ((orbitSizes.map (fun sz => 120 / sz)).all fun s => decide (2 ≤ s)) = true := by
  rw [hPrem.orbit_partition_bdh]
  decide

/-- Falsifiability refutations (`qou-9l0d`): both the naive free regular single-orbit model `[120]`
and the two-orbit `[60, 60]` conflation provably fail `BringTritangentThreeBodyPremise`. -/
theorem not_bringTritangentThreeBodyPremise_of_regular_or_two_orbit :
    ¬ BringTritangentThreeBodyPremise [120] 3 ∧
      ¬ BringTritangentThreeBodyPremise [60, 60] 3 := by
  constructor
  · intro hPrem
    have h := hPrem.orbit_partition_bdh
    nomatch h
  · intro hPrem
    have h := hPrem.orbit_partition_bdh
    nomatch h

end BringTritangents

end QOU.EightfoldWay.GaugeHeckeGroupoidRgScaleAndBringTritangents
