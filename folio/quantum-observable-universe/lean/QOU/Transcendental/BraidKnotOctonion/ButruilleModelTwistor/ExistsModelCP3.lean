import QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor.Stabiliser

/-!
# The homogeneous nearly Kähler manifold `ℂP³ = Sp(2)/U(1)Sp(1)`, step 6 of 10: `exists_modelCP3`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.exists_modelCP3`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  re_factor re_self sq_unit)

variable (T : Par)

/-- **The model `ℂP³ = Sp(2)/U(1)Sp(1)`**: `Sp(2)` acts transitively by automorphisms on the
twistor space, with stabiliser `U(1)Sp(1)`. -/
noncomputable def modelCP3 : HomogeneousModel Sp2 U1Sp1 :=
  tensorsNK.model U1Sp1 stabiliser

/-- The twistor space is a homogeneous strict nearly Kähler 6-manifold of `Sp(2)`, with stabiliser
`U(1)Sp(1)`. The map `f` embeds it as the space of the projections to the complex lines of `ℂ⁴`: the
point of `g` goes to the projection to the first column of `g`. -/
theorem exists_modelCP3 :
    ∃ (P : HomogeneousModel Sp2 U1Sp1) (f : P.X.M → Fin 4 → Fin 4 → ℂ),
      Topology.IsEmbedding f ∧ ∀ g i j, f (P.act g P.o) i j = col4 g i * star (col4 g j) :=
  ⟨modelCP3, sepM, isEmbedding_sepM, fun g i j => by
    change sepM (point (g * 1)) i j = _
    rw [mul_one, sepM_point]⟩

end QOU.Eightfold.ButruilleNK.Twistor
