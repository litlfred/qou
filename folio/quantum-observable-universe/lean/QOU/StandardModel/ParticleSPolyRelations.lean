/-
  Two linear relations between particle braid words in `H₃(q)`, found by the S-polynomial
  table of `computations/probes/spoly_particle_table/` (2026-12-04) and proved here in the
  concrete model `QOU.HeckeH3Model` (left regular representation, basis
  `T_e, T_0, T_1, T_01, T_10, T_010`), over any commutative ring `R` and any `h`.

  Notation: `a = σ₀`, `b = σ₁`, `h = q − q⁻¹`, `σᵢ⁻¹ = σᵢ − h` (the Hecke relation
  `σᵢ² = hσᵢ + 1`). The words are the ones the corpus carries; every particle–word assignment
  is an ansatz, not a theorem:

  * `V = σ₀σ₁⁻¹` the photon's chiral vertex; `V² = 4₁`, `V³ = β_Bor`;
  * `e = σ₀σ₁σ₀` (electron), `μ = σ₀⁴σ₁⁻¹`, `τ = σ₀²σ₁⁻¹σ₀σ₁⁻¹` (least-crossing ladder).

  Results:

  1. `lepton_vertex_relation`: `(1 + h²)(e − τ) = h·V + h²·μ`. Note `1 + h² = (q⁴−q²+1)/q²`,
     the 12th cyclotomic polynomial over `q²`.
  2. `vertex_cubic`: `V³ = 1 + h²V − h²V²`, i.e. `β_Bor = 1 + h²(V − 4₁)`. Equivalently
     `(V − 1)(V² + (1 + h²)V + 1) = 0`.
  3. `muon_eq_trefoil_vertex`: `μ = σ₀³·V`; `tau_eq_crossing_vertex_sq`: `τ = σ₀·V²`.

  -- Ref: [bokutchen2015pbw] Bokut & Chen, Gröbner–Shirshov bases and PBW theorems, §2
  -- Ref: [kassel2008] https://doi.org/10.1007/978-0-387-68548-9
-/
import QOU.StandardModel.HeckeH3Model

namespace QOU.ParticleSPolyRelations

open QOU.HeckeH3Model

variable {R : Type*} [CommRing R]

/-- `σ₀` in the model. -/
abbrev a (h : R) : M6 R := heckeL0 h
/-- `σ₁` in the model. -/
abbrev b (h : R) : M6 R := heckeL1 h
/-- `σ₁⁻¹ = σ₁ − h`. -/
abbrev bInv (h : R) : M6 R := heckeL1 h - h • (1 : M6 R)

/-- The chiral vertex `V = σ₀σ₁⁻¹`. -/
abbrev vtx (h : R) : M6 R := a h * bInv h
/-- The electron word `σ₀σ₁σ₀`. -/
abbrev electron (h : R) : M6 R := a h * b h * a h
/-- The muon word `σ₀⁴σ₁⁻¹`. -/
abbrev muon (h : R) : M6 R := a h * a h * a h * a h * bInv h
/-- The tau word `σ₀²σ₁⁻¹σ₀σ₁⁻¹`. -/
abbrev tau (h : R) : M6 R := a h * a h * bInv h * a h * bInv h

/-- `σ₁ − h` is a two-sided inverse of `σ₁` in the model. -/
theorem bInv_mul (h : R) : bInv h * b h = 1 := by
  ext v i; fin_cases i <;> simp [Module.End.mul_apply]

/-- **Lepton–vertex relation**: `(1 + h²)(e − τ) = h·V + h²·μ`. -/
theorem lepton_vertex_relation (h : R) :
    (1 + h ^ 2) • (electron h - tau h) = h • vtx h + h ^ 2 • muon h := by
  ext v i; fin_cases i <;> simp [Module.End.mul_apply] <;> ring

/-- **Cubic of the vertex**: `V³ = 1 + h²V − h²V²` (so `β_Bor = 1 + h²(V − 4₁)`). -/
theorem vertex_cubic (h : R) :
    vtx h * vtx h * vtx h = 1 + h ^ 2 • vtx h - h ^ 2 • (vtx h * vtx h) := by
  ext v i; fin_cases i <;> simp [Module.End.mul_apply] <;> ring

/-- The cubic factors as `(V − 1)(V² + (1 + h²)V + 1) = 0`. -/
theorem vertex_cubic_factored (h : R) :
    (vtx h - 1) * (vtx h * vtx h + (1 + h ^ 2) • vtx h + 1) = 0 := by
  ext v i; fin_cases i <;> simp [Module.End.mul_apply] <;> ring

/-- `μ = σ₀³·V`: the muon word is the trefoil word times the vertex. -/
theorem muon_eq_trefoil_vertex (h : R) : muon h = a h * a h * a h * vtx h := by
  simp only [muon, vtx, mul_assoc]

/-- `τ = σ₀·V²`: the tau word is one crossing times two vertices (`σ₀·4₁`). -/
theorem tau_eq_crossing_vertex_sq (h : R) : tau h = a h * (vtx h * vtx h) := by
  simp only [tau, vtx, mul_assoc]

end QOU.ParticleSPolyRelations
