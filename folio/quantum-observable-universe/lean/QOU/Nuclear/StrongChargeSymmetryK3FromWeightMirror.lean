import QOU.Nuclear.StrongChargeSymmetryFromWeightMirror
import QOU.Nuclear.NineStrandConditionalDischarge

/-!
# `StrongChargeSymmetryK3` from the weight-space mirror

When the `K₃` bond conductances `χpp`, `χnn` are pair-isospin weight-space readouts of one
equivariant bond (Jimbo 1986, cited; see `StrongChargeSymmetryFromWeightMirror`), the premise
`StrongChargeSymmetryK3` holds. The identification of the conductances with these readouts is a
term definition of the model, not proved here.

-- Ref: [jimbo1986] Jimbo, Lett. Math. Phys. 11 (1986) 247–252
-/

namespace QOU.Nuclear.StrongChargeSymmetryFromWeightMirror

open QOU.Nuclear.EdgeIsospinChannelSymmetry QOU.Nuclear.NineStrandConditionalDischarge

/-- **Instance:** pair readouts satisfy `StrongChargeSymmetryK3`. -/
instance strongChargeSymmetryK3_pairReadout {R : Type*} [CommRing R] (t : ℕ → R) (s : Finset ℕ) :
    StrongChargeSymmetryK3 (weightSpaceTrace t s (-2)) (weightSpaceTrace t s 2) :=
  ⟨pairReadout_pp_eq_nn t s⟩

end QOU.Nuclear.StrongChargeSymmetryFromWeightMirror
