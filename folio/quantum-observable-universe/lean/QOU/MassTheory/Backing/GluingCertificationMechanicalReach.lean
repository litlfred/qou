import BraidKnotOctonion.GeneratedCertified
import BraidKnotOctonion.GeneratedCertifiedHigh

/-!
# The exact gluing certification, all twenty-seven triangulations

Backs `thm:gluing-certification-mechanical-reach`.  For each of the twenty-seven
ideal triangulations listed in the statement, the shapes `z_j = Q_j(θ)` at an
ARBITRARY complex root `θ` of the shape field's minimal polynomial `P` form a
`ShapedTriangulation` (so every `z_j ∈ ℂ \ {0, 1}`, proved per shape by a Bézout
certificate) that satisfies every edge gluing equation of its integer gluing matrix.

The per-manifold certificates live in `GeneratedCertified` (degrees 2–6) and
`GeneratedCertifiedHigh` (degrees 7–14); this file bundles them into the one
statement the theorem makes.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/gluing-certification-mechanical-reach.md
-/

namespace QOU.MassTheory.Backing.GluingCertificationMechanicalReach

open QOU.Knot

/-- **Theorem (`thm:gluing-certification-mechanical-reach`).**  Each of the 27 listed
triangulations, with shapes written as polynomials in a root `t` of its minimal
polynomial, satisfies all of its edge equations at every root `t`; the shapes avoid
`0` and `1` because they are packaged as `FlatTet.Shape`s. -/
theorem gluing_certification_mechanical_reach :
    (∀ {t : ℂ} (ht : GeneratedGluing.K41.minpoly t = 0),
      (GeneratedCertified.Cert41.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert41.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K52.minpoly t = 0),
      (GeneratedCertified.Cert52.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert52.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K61.minpoly t = 0),
      (GeneratedCertified.Cert61.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert61.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K72.minpoly t = 0),
      (GeneratedCertified.Cert72.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert72.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K62.minpoly t = 0),
      (GeneratedCertified.Cert62.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert62.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K63.minpoly t = 0),
      (GeneratedCertified.Cert63.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert63.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K73.minpoly t = 0),
      (GeneratedCertified.Cert73.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert73.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K74.minpoly t = 0),
      (GeneratedCertified.Cert74.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert74.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K77.minpoly t = 0),
      (GeneratedCertified.Cert77.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert77.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K81.minpoly t = 0),
      (GeneratedCertified.Cert81.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert81.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K820.minpoly t = 0),
      (GeneratedCertified.Cert820.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert820.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K821.minpoly t = 0),
      (GeneratedCertified.Cert821.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert821.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K935.minpoly t = 0),
      (GeneratedCertified.Cert935.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert935.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K942.minpoly t = 0),
      (GeneratedCertified.Cert942.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert942.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K12n242.minpoly t = 0),
      (GeneratedCertified.Cert12n242.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Cert12n242.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.Km371.minpoly t = 0),
      (GeneratedCertified.Certm371.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Certm371.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.Ks776.minpoly t = 0),
      (GeneratedCertified.Certs776.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Certs776.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.Kv3227.minpoly t = 0),
      (GeneratedCertified.Certv3227.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Certv3227.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluing.Ko900000.minpoly t = 0),
      (GeneratedCertified.Certo900000.triangulation ht).SatisfiesEdgeEquations GeneratedCertified.Certo900000.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluingHigh.K75.minpoly t = 0),
      (GeneratedCertifiedHigh.Cert75.triangulation ht).SatisfiesEdgeEquations GeneratedCertifiedHigh.Cert75.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluingHigh.K76.minpoly t = 0),
      (GeneratedCertifiedHigh.Cert76.triangulation ht).SatisfiesEdgeEquations GeneratedCertifiedHigh.Cert76.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluingHigh.K82.minpoly t = 0),
      (GeneratedCertifiedHigh.Cert82.triangulation ht).SatisfiesEdgeEquations GeneratedCertifiedHigh.Cert82.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluingHigh.K83.minpoly t = 0),
      (GeneratedCertifiedHigh.Cert83.triangulation ht).SatisfiesEdgeEquations GeneratedCertifiedHigh.Cert83.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluingHigh.K92.minpoly t = 0),
      (GeneratedCertifiedHigh.Cert92.triangulation ht).SatisfiesEdgeEquations GeneratedCertifiedHigh.Cert92.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluingHigh.K101.minpoly t = 0),
      (GeneratedCertifiedHigh.Cert101.triangulation ht).SatisfiesEdgeEquations GeneratedCertifiedHigh.Cert101.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluingHigh.K10100.minpoly t = 0),
      (GeneratedCertifiedHigh.Cert10100.triangulation ht).SatisfiesEdgeEquations GeneratedCertifiedHigh.Cert10100.gluing)
  ∧ (∀ {t : ℂ} (ht : GeneratedGluingHigh.Kt12000.minpoly t = 0),
      (GeneratedCertifiedHigh.Certt12000.triangulation ht).SatisfiesEdgeEquations GeneratedCertifiedHigh.Certt12000.gluing)
    := by
  exact
    ⟨fun ht => GeneratedCertified.Cert41.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert52.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert61.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert72.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert62.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert63.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert73.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert74.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert77.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert81.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert820.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert821.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert935.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert942.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Cert12n242.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Certm371.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Certs776.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Certv3227.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertified.Certo900000.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertifiedHigh.Cert75.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertifiedHigh.Cert76.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertifiedHigh.Cert82.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertifiedHigh.Cert83.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertifiedHigh.Cert92.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertifiedHigh.Cert101.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertifiedHigh.Cert10100.satisfiesEdgeEquations ht,
     fun ht => GeneratedCertifiedHigh.Certt12000.satisfiesEdgeEquations ht⟩

end QOU.MassTheory.Backing.GluingCertificationMechanicalReach
