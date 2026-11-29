import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Pi

/-!
# Baseilhac–Benedetti, Theorem 6.4: the cusped-manifold surgery formula for `H_N`

-- Ref: [agt-v7-n2-p13-s] S. Baseilhac, R. Benedetti, *Quantum hyperbolic geometry*,
--   Algebr. Geom. Topol. 7 (2007), §6.2, Lemma 6.3 and Thm 6.4, pp. 897–899; proof pp. 904–905
--   (`sections/sec-021-62-invariants-of-cusped-manifolds-and-surgery-fo.md` l. 100–160, 356–420).

## Scope modelled

`M` is a cusped hyperbolic 3-manifold with a quasi-geometric ideal triangulation `(T₀, z₀)`;
`z'` is a small deformation whose completion is a closed hyperbolic Dehn filling `(W, L)` with
holonomy `ρ`; `𝒯' = (T, H, b, w', f', c)` and `𝒯'' = (T, H, b, w', f'', c)` are the two
flat/charged I-triangulations on the same branched triangulation with the same deformed shapes
`w'`, differing only in the flattening (`f''` from Lemma 6.3, meridian weights zero); `N` is odd
and the flattening weights are normalised to `0`. The theorem:

1. `H_N(W, L, ρ) =_N H_N(𝒯'')`;
2. for each cusp `C_j` there is an explicit `Λ^j_N(𝒯'') : {N-states of T} → ℂ` with
   `H_N(W, L, ρ) =_N Σ_s ∏_{Δ ∈ T} R_N(Δ, b, w', f', c)_s ∏_j Λ^j_N(𝒯'')(s)`,

where `=_N` is equality up to an `N`-th root of unity and `R_N` is the matrix-dilogarithm entry.

## What is a named hypothesis

Mathlib has no hyperbolic 3-manifolds, ideal triangulations, Dehn filling, QHG flattenings and
charges, matrix dilogarithms or the QHFT state sum. The foundation structures carry them:

* `TriangulationComb` — a closed 3-dimensional pseudomanifold triangulation as combinatorics:
  finitely many tetrahedra and 2-faces, each 2-face the image of exactly two tetrahedron faces
  (branching `b` is encoded in the order of the four faces).
* `QHGDecoration` — shapes `w_Δ ∉ {0, 1}`, an integer flattening `f_Δ` with the flattening
  relation `Σ_i (log w_Δ^{(i)} + πi f_Δ^{(i)}) = 0` (`w^{(0)} = w`, `w^{(1)} = 1/(1 − w)`,
  `w^{(2)} = 1 − 1/w`), a charge with `c_0 + c_1 + c_2 = 1`, and the matrix-dilogarithm entries
  `R_N(Δ, b, w, f, c)_s` as a function of the state on the four faces of `Δ`.
* `stateSum` — `H_N(𝒯) = Σ_s ∏_Δ R_N(Δ)_s`, the normalisation the source recalls on p. 904.
* `CuspedSurgeryQHG` — the setting: `N` odd, `N > 1`; the triangulation of `M` with the two
  decorations `𝒯'`, `𝒯''` (same shapes and charges); a distinguished flat/charged triangulation of
  `(W, L, ρ)` whose state sum is `H_N(W, L, ρ)`; the cusps and the maps `Λ^j`.

`BaseilhacBenedettiThm64` is the theorem, relative to any instance; a `def … : Prop`.

**What `Λ` carries, and why the second clause is proved here.** The source's `Λ^j_N` is
"explicitly known": in the proof (p. 904–905, eq. (6–4)) `f''` differs from `f'` only on the
tetrahedra met by a normal path `l_j` dual to the meridian, and each such change multiplies the
entry `R_N(Δ)_s` by an explicit factor built from the cyclic dilogarithm `g` of (2–10); `Λ^j(s)`
is the product of those factors along `l_j`. That explicit formula needs the matrix dilogarithm,
which Mathlib lacks, so `Λ` is a field and only its defining property is kept: state by state,
`∏_Δ R''(Δ)_s = ∏_Δ R'(Δ)_s · ∏_j Λ^j(s)` (`lambda_factor`). With that property the surgery
formula is a consequence of clause 1 (`surgery_formula_of_first`, proved). The deep content of
the theorem is clause 1, and the explicitness of `Λ` is not modelled.

**Vacuity.** The fields are free data, so an instance whose `W`-triangulation entries are chosen
to equal those of `𝒯''` satisfies clause 1 trivially; the Prop is meaningful only at the
instance built from the actual geometry, as for every statement relative to a foundation. No
degenerate instance makes the *implication* `surgery_formula_of_first` vacuous.

## Readings and source notes

* The OCR of the statement is garbled (". W; L/", "DN"); read from the proof and §6.2 setting.
* The meridian-weight conditions of Lemma 6.3 on `f''` and the distinguished subcomplex `H` are
  not modelled (they select `𝒯''`, they do not enter the formula).
* The corpus site `binding-qbeta-complex-volume.md:104` also says the `N = 1` member is the
  Cheeger–Chern–Simons invariant; that is a separate result of the source, not Thm 6.4.

## Base ring (§7c)

`ℂ`: shapes, logarithms, state-sum entries and invariants are complex in the source; flattenings
are integers and charges rational, as there.
-/

namespace QOU.Mass.BaseilhacBenedetti

open Complex

/-- **Combinatorics of a closed triangulated 3-pseudomanifold** (foundation; Mathlib has none):
tetrahedra, 2-faces, and the face map; every 2-face is the image of exactly two tetrahedron
faces. The order `Fin 4` of the faces of each tetrahedron encodes its branching. -/
structure TriangulationComb where
  Tet : Type
  [tetFintype : Fintype Tet]
  Face : Type
  [faceFintype : Fintype Face]
  [faceDecEq : DecidableEq Face]
  face : Tet → Fin 4 → Face
  face_two : ∀ F : Face, Fintype.card {p : Tet × Fin 4 // face p.1 p.2 = F} = 2

attribute [instance] TriangulationComb.tetFintype TriangulationComb.faceFintype
  TriangulationComb.faceDecEq

/-- The three cross-ratio moduli of a tetrahedron with shape `w`. -/
noncomputable def modulus (w : ℂ) : Fin 3 → ℂ := ![w, 1 / (1 - w), 1 - 1 / w]

/-- **A flat/charged QHG decoration at level `N`** of a triangulation (foundation): shapes,
integer flattening with the flattening relation, charges summing to `1`, and the matrix
dilogarithm entries `R_N(Δ, b, w, f, c)_s`, `s` the state on the four faces of `Δ`. -/
structure QHGDecoration (K : TriangulationComb) (N : ℕ) where
  shape : K.Tet → ℂ
  shape_ne_zero : ∀ Δ, shape Δ ≠ 0
  shape_ne_one : ∀ Δ, shape Δ ≠ 1
  flat : K.Tet → Fin 3 → ℤ
  flat_rel : ∀ Δ, ∑ i, (Complex.log (modulus (shape Δ) i) + Real.pi * I * flat Δ i) = 0
  charge : K.Tet → Fin 3 → ℚ
  charge_sum : ∀ Δ, ∑ i, charge Δ i = 1
  entry : K.Tet → (Fin 4 → Fin N) → ℂ

/-- An `N`-state: a value in `{0, …, N−1}` on every 2-face. -/
abbrev NState (K : TriangulationComb) (N : ℕ) := K.Face → Fin N

/-- `∏_Δ R_N(Δ)_s`. -/
noncomputable def weight {K : TriangulationComb} {N : ℕ} (D : QHGDecoration K N)
    (s : NState K N) : ℂ :=
  ∏ Δ, D.entry Δ fun i => s (K.face Δ i)

/-- The QHG state sum `H_N(𝒯) = Σ_s ∏_Δ R_N(Δ)_s`. -/
noncomputable def stateSum {K : TriangulationComb} {N : ℕ} (D : QHGDecoration K N) : ℂ :=
  ∑ s : NState K N, weight D s

/-- `x =_N y`: equal up to an `N`-th root of unity. -/
def EqUpToRoot (N : ℕ) (x y : ℂ) : Prop := ∃ ζ : ℂ, ζ ^ N = 1 ∧ x = ζ * y

/-- **The setting of Thm 6.4** (foundation): `N` odd `> 1`; the triangulation `T` of `M` with
the decorations `𝒯'` (flattening `f'`) and `𝒯''` (flattening `f''` of Lemma 6.3), sharing the
deformed shapes `w'` and the charge `c`; a distinguished flat/charged triangulation of
`(W, L, ρ)` computing `H_N(W, L, ρ)`; the cusps of `M` and the maps `Λ^j`, with their defining
factorisation. -/
structure CuspedSurgeryQHG (N : ℕ) where
  N_odd : Odd N
  one_lt_N : 1 < N
  T : TriangulationComb
  dec' : QHGDecoration T N
  dec'' : QHGDecoration T N
  same_shape : dec''.shape = dec'.shape
  same_charge : dec''.charge = dec'.charge
  /-- a distinguished flat/charged triangulation of `(W, L, ρ)` -/
  TW : TriangulationComb
  decW : QHGDecoration TW N
  Cusp : Type
  [cuspFintype : Fintype Cusp]
  Lambda : Cusp → NState T N → ℂ
  lambda_factor : ∀ s, weight dec'' s = weight dec' s * ∏ j, Lambda j s

attribute [instance] CuspedSurgeryQHG.cuspFintype

variable {N : ℕ}

/-- `H_N(W, L, ρ)`. -/
noncomputable def CuspedSurgeryQHG.HW (S : CuspedSurgeryQHG N) : ℂ := stateSum S.decW

/-- The right-hand side of the surgery formula, `Σ_s ∏_Δ R'(Δ)_s ∏_j Λ^j(s)`. -/
noncomputable def CuspedSurgeryQHG.surgerySum (S : CuspedSurgeryQHG N) : ℂ :=
  ∑ s : NState S.T N, weight S.dec' s * ∏ j, S.Lambda j s

/-- **Baseilhac–Benedetti, Thm 6.4 (cusped manifold surgery formula)**, relative to the setting
`S`: `H_N(W, L, ρ) =_N H_N(𝒯'')`, and
`H_N(W, L, ρ) =_N Σ_s ∏_Δ R_N(Δ, b, w', f', c)_s ∏_j Λ^j_N(𝒯'')(s)`.

Cited result: agt-v7-n2-p13-s#theorem:6.4 -/
def BaseilhacBenedettiThm64 (S : CuspedSurgeryQHG N) : Prop :=
  EqUpToRoot N S.HW (stateSum S.dec'') ∧ EqUpToRoot N S.HW S.surgerySum

/-- `H_N(𝒯'')` is the surgery sum, state by state (from the defining property of `Λ`). -/
theorem stateSum_dec''_eq (S : CuspedSurgeryQHG N) : stateSum S.dec'' = S.surgerySum :=
  Finset.sum_congr rfl fun s _ => S.lambda_factor s

/-- **The surgery formula follows from the first claim.** -/
theorem surgery_formula_of_first (S : CuspedSurgeryQHG N)
    (h : EqUpToRoot N S.HW (stateSum S.dec'')) : BaseilhacBenedettiThm64 S :=
  ⟨h, by rw [← stateSum_dec''_eq]; exact h⟩

end QOU.Mass.BaseilhacBenedetti
