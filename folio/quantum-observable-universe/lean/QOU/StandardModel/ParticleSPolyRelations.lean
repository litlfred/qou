/-
  Linear relations between particle braid words in `H₃(q)`, found by the S-polynomial table of
  `computations/probes/spoly_particle_table/` (2026-12-04) and proved here in the concrete model
  `QOU.HeckeH3Model` (left regular representation, basis `T_e, T_0, T_1, T_01, T_10, T_010`), over
  any commutative ring `R` and any `h`.

  Notation: `a = σ₀`, `b = σ₁`, `h = q − q⁻¹`, `σᵢ⁻¹ = σᵢ − h` (the Hecke relation
  `σᵢ² = hσᵢ + 1`). The words are the ones the corpus carries (`Particles/Words.lean`); every
  particle–word assignment is an ansatz, not a theorem:

  * `V = σ₀σ₁⁻¹` the photon's chiral vertex; `V² = 4₁` (Higgs field), `V³ = β_Bor`;
  * `e = σ₀σ₁σ₀` (electron), `μ = σ₀⁴σ₁⁻¹` (T(2,4)), `τ = σ₀⁶σ₁⁻¹` (T(2,6), ruling 2026-11-29);
  * the Higgs boson `σ₀⁸`.

  Method. The three Gröbner–Shirshov rules of `H₃` (deg-lex, `a < b`): `aa → ha + 1`,
  `bb → hb + 1`, `bab → aba`, are proved once in the model (`rw_aa0`, `rw_bb0`, `rw_bab0`) and
  lifted to left-associated products with any prefix (`rw_aa`, `rw_bb`, `rw_bab`). The tactic
  `gs_reduce` rewrites both sides to normal words `1, a, b, ab, ba, aba` with `simp` and closes the
  resulting linear identity with `module`. Every statement below is then an identity in `H₃`.

  Results:

  1. `lepton_ladder_recurrence`: `xₙ = σ₀ⁿσ₁⁻¹` satisfies `x_{n+2} = h·x_{n+1} + xₙ`;
     `muon = x₄`, `tau = x₆`, `vtx = x₁`.
  2. `lepton_ladder_relation`: `(1 + h²)·τ = (1 + 3h² + h⁴)·μ + h·V`. The electron does not enter.
     Over `q`: `1 + h² = (q⁴−q²+1)/q²` and `1 + 3h² + h⁴ = (q⁸−q⁶+q⁴−q²+1)/q⁴`, the 12th and
     20th cyclotomic polynomials over `q²`.
  3. `vertex_cubic`: `V³ = 1 + h²V − h²V²`, i.e. `β_Bor = 1 + h²(V − 4₁)`; it factors as
     `(V − 1)(V² + (1 + h²)V + 1) = 0`.
  4. `crossing_vertex_relation`: `(1 + h²)(L₊ − V) = h·σ₀³ − h²`, with `L₊ = σ₀σ₁`.
  5. `muon_eq_trefoil_vertex`: `μ = σ₀³·V`; `tau_eq_vertex`: `τ = σ₀⁵·V`.
  6. Electron and Higgs: `e·V = V⁻¹·e`, `e·4₁ = 4₁⁻¹·e`, `e·σ₀⁸ = σ₁⁸·e`, and
     `e·4₁ − 4₁·e = (1 + h²)(σ₁ − σ₀ + h(σ₀σ₁ − σ₁σ₀))`.

  -- Ref: [bokutchen2015pbw] Bokut & Chen, Gröbner–Shirshov bases and PBW theorems, §2
  -- Ref: [kassel2008] https://doi.org/10.1007/978-0-387-68548-9
-/
import QOU.StandardModel.HeckeH3Model

set_option linter.unusedSimpArgs false

namespace QOU.ParticleSPolyRelations

open QOU.HeckeH3Model

variable {R : Type*} [CommRing R]

/-- `σ₀` in the model. -/
abbrev a (h : R) : M6 R := heckeL0 h
/-- `σ₁` in the model. -/
abbrev b (h : R) : M6 R := heckeL1 h
/-- `σ₀⁻¹ = σ₀ − h`. -/
abbrev aInv (h : R) : M6 R := heckeL0 h - h • (1 : M6 R)
/-- `σ₁⁻¹ = σ₁ − h`. -/
abbrev bInv (h : R) : M6 R := heckeL1 h - h • (1 : M6 R)

/-! ### The Gröbner–Shirshov rules of `H₃` in the model -/

theorem rw_aa0 (h : R) : a h * a h = h • a h + 1 := by
  ext v i; fin_cases i <;> simp [Module.End.mul_apply] <;> ring
theorem rw_bb0 (h : R) : b h * b h = h • b h + 1 := by
  ext v i; fin_cases i <;> simp [Module.End.mul_apply] <;> ring
theorem rw_bab0 (h : R) : b h * a h * b h = a h * b h * a h := by
  ext v i; fin_cases i <;> simp [Module.End.mul_apply] <;> ring
theorem rw_aa (h : R) (X : M6 R) : X * a h * a h = h • (X * a h) + X := by
  rw [mul_assoc, rw_aa0, mul_add, mul_smul_comm, mul_one]
theorem rw_bb (h : R) (X : M6 R) : X * b h * b h = h • (X * b h) + X := by
  rw [mul_assoc, rw_bb0, mul_add, mul_smul_comm, mul_one]
theorem rw_bab (h : R) (X : M6 R) : X * b h * a h * b h = X * a h * b h * a h := by
  rw [mul_assoc, mul_assoc, ← mul_assoc (b h), rw_bab0, ← mul_assoc, ← mul_assoc]

/-- `σ₀ − h` is a two-sided inverse of `σ₀`. -/
theorem aInv_mul (h : R) : aInv h * a h = 1 := by
  ext v i; fin_cases i <;> simp [Module.End.mul_apply]
/-- `σ₁ − h` is a two-sided inverse of `σ₁`. -/
theorem bInv_mul (h : R) : bInv h * b h = 1 := by
  ext v i; fin_cases i <;> simp [Module.End.mul_apply]

/-! ### Particle words -/

/-- The chiral vertex `V = σ₀σ₁⁻¹`. -/
abbrev vtx (h : R) : M6 R := a h * bInv h
/-- `V⁻¹ = σ₁σ₀⁻¹`. -/
abbrev vtxInv (h : R) : M6 R := b h * aInv h
/-- The photon `γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`. -/
abbrev photon (h p0 p1 p01 : R) : M6 R := 1 + p0 • a h + p1 • b h + p01 • vtx h
/-- The electron word `σ₀σ₁σ₀`. -/
abbrev electron (h : R) : M6 R := a h * b h * a h
/-- The positron word `σ₀⁻¹σ₁⁻¹σ₀⁻¹`. -/
abbrev positron (h : R) : M6 R := aInv h * bInv h * aInv h
/-- The muon word `σ₀⁴σ₁⁻¹`. -/
abbrev muon (h : R) : M6 R := a h * a h * a h * a h * bInv h
/-- The tau word `σ₀⁶σ₁⁻¹` (T(2,6) class, ruling 2026-11-29). -/
abbrev tau (h : R) : M6 R := a h * a h * a h * a h * a h * a h * bInv h
/-- The Borromean core `V³`. -/
abbrev borromean (h : R) : M6 R := vtx h * vtx h * vtx h
/-- The figure-eight word `V²` (the Higgs field). -/
abbrev figEight (h : R) : M6 R := vtx h * vtx h
/-- `(4₁)⁻¹ = V⁻²`. -/
abbrev figEightInv (h : R) : M6 R := vtxInv h * vtxInv h
/-- `L₊ = σ₀σ₁`. -/
abbrev lplus (h : R) : M6 R := a h * b h
/-- The word `(σ₀σ₁)²σ₁σ₀`. -/
abbrev mword (h : R) : M6 R := a h * b h * a h * b h * b h * a h
/-- The trefoil word `σ₀³`. -/
abbrev trefoil (h : R) : M6 R := a h * a h * a h
/-- The Higgs boson word `σ₀⁸`. -/
abbrev higgs (h : R) : M6 R := a h ^ 8
/-- `σ₁⁸`. -/
abbrev higgs' (h : R) : M6 R := b h ^ 8

/-- Rewrite both sides to `H₃` normal words and compare coefficients. -/
macro "gs_reduce" : tactic => `(tactic| (
  simp only [vtx, vtxInv, aInv, bInv, photon, electron, positron, muon, tau, borromean,
    figEight, figEightInv, lplus, mword, trefoil, higgs, higgs', pow_succ, pow_zero,
    mul_sub, sub_mul, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul,
    ← mul_assoc, rw_aa, rw_aa0, rw_bb, rw_bb0, rw_bab, rw_bab0] <;>
  module))

/-! ### Relations -/

/-- The lepton ladder `xₙ = σ₀ⁿσ₁⁻¹`. -/
abbrev ladder (h : R) (n : ℕ) : M6 R := a h ^ n * bInv h

/-- **Lepton ladder recurrence** `x_{n+2} = h·x_{n+1} + xₙ` for `xₙ = σ₀ⁿσ₁⁻¹`. -/
theorem lepton_ladder_recurrence (h : R) (n : ℕ) :
    ladder h (n + 2) = h • ladder h (n + 1) + ladder h n := by
  simp only [ladder]
  rw [show a h ^ (n + 2) = a h ^ n * (a h * a h) by rw [pow_add, sq],
    show a h ^ (n + 1) = a h ^ n * a h from pow_succ _ _, rw_aa0]
  simp only [mul_add, mul_one, mul_smul_comm, add_mul, smul_mul_assoc]

theorem vtx_eq_ladder (h : R) : vtx h = ladder h 1 := by simp [ladder]
theorem muon_eq_ladder (h : R) : muon h = ladder h 4 := by
  simp only [muon, ladder, pow_succ, pow_zero, one_mul]
theorem tau_eq_ladder (h : R) : tau h = ladder h 6 := by
  simp only [tau, ladder, pow_succ, pow_zero, one_mul]

/-- **Lepton ladder relation**: `(1 + h²)·τ = (1 + 3h² + h⁴)·μ + h·V`. -/
theorem lepton_ladder_relation (h : R) :
    (1 + h ^ 2) • tau h = (1 + 3 * h ^ 2 + h ^ 4) • muon h + h • vtx h := by
  gs_reduce

/-- **Cubic of the vertex**: `V³ = 1 + h²V − h²V²` (so `β_Bor = 1 + h²(V − 4₁)`). -/
theorem vertex_cubic (h : R) :
    vtx h * vtx h * vtx h = 1 + h ^ 2 • vtx h - h ^ 2 • (vtx h * vtx h) := by
  gs_reduce

/-- The cubic factors as `(V − 1)(V² + (1 + h²)V + 1) = 0`. -/
theorem vertex_cubic_factored (h : R) :
    (vtx h - 1) * (vtx h * vtx h + (1 + h ^ 2) • vtx h + 1) = 0 := by
  gs_reduce

/-- **Crossing–vertex relation**: `(1 + h²)(L₊ − V) = h·σ₀³ − h²`. -/
theorem crossing_vertex_relation (h : R) :
    (1 + h ^ 2) • (lplus h - vtx h) = h • trefoil h - h ^ 2 • (1 : M6 R) := by
  gs_reduce

/-- `μ = σ₀³·V`: the muon word is the trefoil word times the vertex. -/
theorem muon_eq_trefoil_vertex (h : R) : muon h = trefoil h * vtx h := by
  simp only [muon, trefoil, vtx, mul_assoc]

/-- `τ = σ₀⁵·V`. -/
theorem tau_eq_vertex (h : R) : tau h = a h * a h * a h * a h * a h * vtx h := by
  simp only [tau, vtx, mul_assoc]

/-- `e⁻·e⁺ = 1`. -/
theorem electron_mul_positron (h : R) : electron h * positron h = 1 := by
  gs_reduce

/-! ### Electron and Higgs -/

/-- The electron conjugates the vertex to its inverse: `e·V = V⁻¹·e`. -/
theorem electron_vtx (h : R) : electron h * vtx h = vtxInv h * electron h := by
  gs_reduce

/-- The electron conjugates the Higgs field `4₁` to its mirror: `e·4₁ = 4₁⁻¹·e`. -/
theorem electron_figEight (h : R) : electron h * figEight h = figEightInv h * electron h := by
  gs_reduce

/-- The electron moves the Higgs boson to the other strand pair: `e·σ₀⁸ = σ₁⁸·e`. -/
theorem electron_higgs (h : R) : electron h * higgs h = higgs' h * electron h := by
  gs_reduce

/-- `[e, 4₁] = (1 + h²)(σ₁ − σ₀ + h(σ₀σ₁ − σ₁σ₀))`. -/
theorem electron_figEight_commutator (h : R) :
    electron h * figEight h - figEight h * electron h =
      (1 + h ^ 2) • (b h - a h + h • (a h * b h - b h * a h)) := by
  gs_reduce

end QOU.ParticleSPolyRelations
