import MathlibExt.Electrical.Kron

/-!
# The finite Royden decomposition and the Dirichlet principle

On an infinite network, the space `D` of finite-energy functions splits orthogonally as
`D = D₀ ⊕ HD` (Royden): `D₀` is the energy closure of finitely supported functions and `HD` is the
space of harmonic functions of finite energy. Every finite-energy solution of `Δφ = J` is then the
`D₀`-solution plus an element of `HD`, so the solution set is an affine space over `HD`, modulo
constants. The free and wired limits agree exactly when `HD` consists of constants.

This file proves the finite-level form of that statement, with a nonempty set `S` of boundary
vertices (in a wired level, `S = {∞}`; in a Kron tower, `S` is the coarse vertex set) in the role
of "infinity":

* `royden_split`: every `φ` is `φ₀ + h`, with `φ₀ = 0` on `S` and `h` harmonic off `S`, and the
  split is unique (`royden_unique`).
* `royden_orthogonal`: the two parts are orthogonal for the Dirichlet form, so
  `E(φ) = E(φ₀) + E(h)`.
* `dirichlet_principle`: among all functions with boundary values `f`, the harmonic extension has
  the least energy.
* `solutions_affine`: the solutions of `Δφ = J` off `S` are one solution plus a function harmonic
  off `S`, and such harmonic functions are determined by their boundary values
  (`harmonic_eq_of_boundary`), so the harmonic part has dimension `|S|`.

Nothing here passes to a limit. What survives in an infinite limit is the statement with `S`
replaced by "infinity", and that is where `HD` can be nontrivial.

## References

* H. L. Royden, *Harmonic functions on open Riemann surfaces*, Trans. Amer. Math. Soc. 73 (1952)
  40–94 (the decomposition `D = D₀ ⊕ HD`).
* P. M. Soardi, *Potential Theory on Infinite Networks*, LNM 1590, Springer, 1994, Ch. III.
* Lyons–Peres, *Probability on Trees and Networks*, CUP 2016, §9.3.
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

namespace Network

variable (N : Network V K) {S : Finset V} (hL : N.Liouville) (hS : S.Nonempty)

/-- The Dirichlet energy `⟨φ, Δφ⟩`. -/
def energy (φ : V → K) : K := ∑ x, φ x * N.lap φ x

/-- **The finite Royden split.** -/
theorem royden_split (φ : V → K) :
    φ = (φ - N.hext hL hS φ) + N.hext hL hS φ ∧ (∀ x ∈ S, (φ - N.hext hL hS φ) x = 0) ∧
      N.HarmonicOff S (N.hext hL hS φ) :=
  ⟨by simp, fun x hx => by simp [N.hext_eq hL hS φ x hx], N.hext_harm hL hS φ⟩

theorem royden_unique {φ φ₀ h : V → K} (hsum : φ = φ₀ + h) (h0 : ∀ x ∈ S, φ₀ x = 0)
    (hh : N.HarmonicOff S h) : h = N.hext hL hS φ :=
  (N.hext_unique hL hS (fun x hx => by simp [hsum, h0 x hx]) hh).symm

/-- The cross term between a function vanishing on `S` and one harmonic off `S` is zero. -/
theorem cross_zero {φ₀ h : V → K} (h0 : ∀ x ∈ S, φ₀ x = 0) (hh : N.HarmonicOff S h) :
    ∑ x, φ₀ x * N.lap h x = 0 :=
  sum_eq_zero fun x _ => by
    by_cases hx : x ∈ S
    · rw [h0 x hx, zero_mul]
    · rw [hh x hx, mul_zero]

/-- **The two parts are orthogonal**: `E(φ₀ + h) = E(φ₀) + E(h)`. -/
theorem royden_orthogonal {φ₀ h : V → K} (h0 : ∀ x ∈ S, φ₀ x = 0) (hh : N.HarmonicOff S h) :
    N.energy (φ₀ + h) = N.energy φ₀ + N.energy h := by
  have hc := N.cross_zero h0 hh
  have hc' : ∑ x, h x * N.lap φ₀ x = 0 := by rw [N.green_symm]; exact hc
  simp only [energy, N.lap_add, Pi.add_apply, add_mul, mul_add, sum_add_distrib, hc, hc']
  ring

theorem energy_nonneg (φ : V → K) : 0 ≤ N.energy φ := N.green_self_nonneg φ

/-- **The Dirichlet principle.** -/
theorem dirichlet_principle (φ : V → K) : N.energy (N.hext hL hS φ) ≤ N.energy φ := by
  obtain ⟨hs, h0, hh⟩ := N.royden_split hL hS φ
  conv_rhs => rw [hs]
  rw [N.royden_orthogonal h0 hh]
  linarith [N.energy_nonneg (φ - N.hext hL hS φ)]

include hL hS in
/-- Harmonic functions off `S` are determined by their values on `S`. -/
theorem harmonic_eq_of_boundary {h h' : V → K} (hh : N.HarmonicOff S h)
    (hh' : N.HarmonicOff S h') (hb : ∀ x ∈ S, h x = h' x) : h = h' := by
  rw [← N.hext_unique hL hS (f := h') hb hh, N.hext_unique hL hS (f := h') (fun _ _ => rfl) hh']

/-- **Solutions form an affine space over the harmonic functions.** If `φ₁` solves `Δφ = J` off
`S`, then `φ` solves it iff `φ − φ₁` is harmonic off `S`. -/
theorem solutions_affine {J φ₁ : V → K} (h₁ : ∀ x, x ∉ S → N.lap φ₁ x = J x) (φ : V → K) :
    (∀ x, x ∉ S → N.lap φ x = J x) ↔ N.HarmonicOff S (φ - φ₁) := by
  constructor
  · intro h x hx; rw [N.lap_sub]; simp [h x hx, h₁ x hx]
  · intro h x hx
    have := h x hx; rw [N.lap_sub] at this; simp only [Pi.sub_apply] at this
    rw [← h₁ x hx]; linarith

end Network

end MathlibExt.Electrical
