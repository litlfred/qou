import Mathlib.Tactic

/-!
# Hecke-invariant quadratics are the symmetric ones (N64 on q-Bring)

PR 15514 corrected `rem:brings-coordinate-ring-remark`: for `q² ≠ 1`, `S₅` does not act on the
q-coordinate ring of Bring's curve by automorphisms; the surviving symmetry is `H₅(Q)`, `Q = q²`,
acting on the commutative ring by Demazure–Lusztig operators `Tᵢ = (Q − 1) πᵢ + sᵢ` (Lusztig 1989),
with `πᵢ f = (xᵢ f − xᵢ₊₁ sᵢ f)/(xᵢ − xᵢ₊₁)`. N64's isotropy on `A₄*` (PR 15361,
`BringS5HyperplaneSchurQuadraticIsotropyN64`) uses `S₅`-invariance of the quadratic symbol. This
file shows nothing is lost: a quadratic fixed by `Tᵢ` with eigenvalue `Q` is exactly one fixed by
`sᵢ`, for **every** `Q` in **every** commutative ring.

Write a quadratic relative to the pair `(x, y) = (xᵢ, xᵢ₊₁)` as
`a x² + b y² + c xy + x·u + y·v + w`, with `u, v` linear and `w` quadratic in the other three
variables (coefficient vectors `ι → R`, `κ → R` over the other monomials). The Demazure operator acts by
`x² ↦ x² + xy + y²`, `y² ↦ −xy`, `xy ↦ xy`, `x·u ↦ (x + y)·u`, `y·v ↦ 0`, `w ↦ w`
(checked symbolically), so `π f = (a, a, a − b + c, u, u, w)` and `s f = (b, a, c, v, u, w)`.

`hecke_eigen_iff_swap`: `T f = Q f ↔ s f = f`. With adjacent transpositions generating `S₅`, the
`H₅(Q)`-trivial quadratic symbols are the `S₅`-invariant ones, hence on `W₄` the multiples of
`∑ xᵢ²` (PR 15361). So N64's `A₄*` isotropy is unchanged by the `S₅ → H₅(q)` correction.

Commutative ring, no hypothesis on `Q`, division-free; no measured value.
-/

namespace QOU.Units.HeckeDemazureQuadraticIsotropy

variable {R : Type*} [CommRing R] {ι κ : Type*}

/-- Coefficient vectors of the linear parts `u, v` (indexed by the other variables). -/
local notation "L" => ι → R
/-- Coefficient vectors of the quadratic part `w` in the other variables. -/
local notation "W" => κ → R

/-- A quadratic written relative to one adjacent pair `(x, y)`:
`a x² + b y² + c xy + x·u + y·v + w`. -/
@[ext]
structure PairQuad (S A B : Type*) where
  a : S
  b : S
  c : S
  u : A
  v : A
  w : B

/-- The adjacent transposition `s : x ↔ y`. -/
def swap (f : PairQuad R L W) : PairQuad R L W := ⟨f.b, f.a, f.c, f.v, f.u, f.w⟩

/-- The Demazure operator `π` on a pair-quadratic. -/
def demazure (f : PairQuad R L W) : PairQuad R L W := ⟨f.a, f.a, f.a - f.b + f.c, f.u, f.u, f.w⟩

/-- The Demazure–Lusztig operator `T = (Q − 1) π + s`, componentwise. -/
def hecke (Q : R) (f : PairQuad R L W) : PairQuad R L W :=
  ⟨(Q - 1) * f.a + f.b, (Q - 1) * f.a + f.a, (Q - 1) * (f.a - f.b + f.c) + f.c,
   (Q - 1) • f.u + f.v, (Q - 1) • f.u + f.u, (Q - 1) • f.w + f.w⟩

/-- Scalar multiple of a pair-quadratic. -/
def smul (Q : R) (f : PairQuad R L W) : PairQuad R L W :=
  ⟨Q * f.a, Q * f.b, Q * f.c, Q • f.u, Q • f.v, Q • f.w⟩

/-- `hecke` is `(Q − 1) π + s`. -/
theorem hecke_eq (Q : R) (f : PairQuad R L W) :
    hecke Q f = ⟨(Q - 1) * (demazure f).a + (swap f).a, (Q - 1) * (demazure f).b + (swap f).b,
      (Q - 1) * (demazure f).c + (swap f).c, (Q - 1) • (demazure f).u + (swap f).u,
      (Q - 1) • (demazure f).v + (swap f).v, (Q - 1) • (demazure f).w + (swap f).w⟩ := by
  rfl

/-- **The `Q`-eigenquadratics of a Demazure–Lusztig generator are the `s`-symmetric ones**, for
every `Q` in every commutative ring. -/
theorem hecke_eigen_iff_swap (Q : R) (f : PairQuad R L W) :
    hecke Q f = smul Q f ↔ swap f = f := by
  constructor
  · intro h
    have ha := congrArg PairQuad.a h
    have hu := congrArg PairQuad.u h
    simp only [hecke, smul] at ha hu
    have hab : f.b = f.a := by linear_combination ha
    have huv : f.v = f.u := by
      have : f.v = Q • f.u - (Q - 1) • f.u := by rw [← hu]; abel
      rw [this, sub_smul, one_smul]; abel
    ext <;> simp [swap, hab, huv]
  · intro h
    have hab : f.b = f.a := congrArg PairQuad.a h
    have huv : f.v = f.u := congrArg PairQuad.u h
    refine PairQuad.ext ?_ ?_ ?_ ?_ ?_ ?_ <;> simp only [hecke, smul, hab, huv]
    · ring
    · ring
    · ring
    · rw [sub_smul, one_smul]; abel
    · rw [sub_smul, one_smul]; abel
    · rw [sub_smul, one_smul]; abel

end QOU.Units.HeckeDemazureQuadraticIsotropy
