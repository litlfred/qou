import QOU.MassTheory.MappingTorusLetterPowers

/-!
# Named hypothesis (not adopted): one electron vacuum per tetrahedron of a hadron's mapping torus

Human statement. For a hadron word `w ∈ B₃` let `M_w` be the complement of `closure(w) ∪ braid axis`
(the mapping torus of `w`), with a triangulation by regular ideal tetrahedra. The *tetrahedron vacuum*
hypothesis says that the constant term of the hadron's second mass functional is one electron mass per
tetrahedron: `P₀(w) = − #tet(M_w) · m_e`. A lepton is a knot, not a mapping torus with an axis, so it
carries no such term (the muon relation `m_μ/m_e = Vol(4₁)/ħ_q²` has no constant).

This file states the hypothesis as a class with no instance (owner card 2026-12-18, "Option B now + R2
as hypothesis": named, not adopted) and proves what it would give on the proton word `β_Bor = V³`: the
tetrahedron count of `M_{V³}` read from its gluing data is `12` (`tetCount_gluing3`), so the vacuum is
`12 m_e` (`vacuum_proton`), the constant of the proton identity. It also records the counts `4n` for
`n = 1, …, 4` (one letter at a time). No reason for the per-tetrahedron vacuum is supplied: that is the
hypothesis. Audit `docs/audits/2026-12-18-proton-twelve-history-and-arithmetic-readings.md` §7.

Base ring: any `CommRing`. No measured value.
-/

namespace QOU.MassTheory.HadronTetrahedronVacuum

open QOU.MassTheory.MappingTorusLetterVolume QOU.MassTheory.MappingTorusLetterPowers

/-- Number of tetrahedra of a triangulation, read from its gluing-equation matrix
(three shape columns per tetrahedron). -/
def tetCount (g : List (List ℤ)) : ℕ := (g.headD []).length / 3

theorem tetCount_gluing1 : tetCount gluing = 4 := by decide
theorem tetCount_gluing2 : tetCount gluing2 = 8 := by decide
/-- **The proton word's mapping torus `M_{V³}` has 12 tetrahedra.** -/
theorem tetCount_gluing3 : tetCount gluing3 = 12 := by decide
theorem tetCount_gluing4 : tetCount gluing4 = 16 := by decide

/-- **Tetrahedron vacuum (named hypothesis, no instance).** The constant term `vac g` of a hadron's
second mass functional, for a mapping torus with gluing data `g`, is one electron mass per tetrahedron. -/
class TetrahedronVacuum {K : Type*} [CommRing K] (mE : K) (vac : List (List ℤ) → K) : Prop where
  per_tetrahedron : ∀ g, vac g = (tetCount g : K) * mE

/-- **Under the hypothesis, the proton's constant is `12 m_e`.** -/
theorem vacuum_proton {K : Type*} [CommRing K] (mE : K) (vac : List (List ℤ) → K)
    [TetrahedronVacuum mE vac] : vac gluing3 = 12 * mE := by
  rw [TetrahedronVacuum.per_tetrahedron (mE := mE) (vac := vac) gluing3, tetCount_gluing3]
  norm_num

/-- **The proton identity's constant from the hypothesis.** If `π = P₂ − vac(M_{β_Bor})`, then
`π = P₂ − 12 m_e`: the hypothesis reproduces the selected constant, and nothing else about `π`. -/
theorem proton_identity_of_vacuum {K : Type*} [CommRing K] (mE P₂ π : K) (vac : List (List ℤ) → K)
    [TetrahedronVacuum mE vac] (h : π = P₂ - vac gluing3) : π = P₂ - 12 * mE := by
  rw [h, vacuum_proton mE vac]

end QOU.MassTheory.HadronTetrahedronVacuum
