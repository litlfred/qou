/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.GroupRingIntertwiner
import QOU.MassTheory.MuonVersusTau

/-!
# No map joins two different lepton words

The lepton words are `lep g = σ₀^(2g) σ₁⁻¹`, with the muon at `g = 2` and the tau at `g = 3`.
Their exponent sums are `2g - 1`, so words of different generation have different exponent sums.

* `lepton_intertwiner_eq_zero`: if `X · lep g = lep g' · X` in the group ring of `B₃` and `g ≠ g'`,
  then `X = 0`.
* `muon_tau_intertwiner_eq_zero`: the muon and the tau.

So the group ring supplies no term that mixes the two words. The statement is about the group ring.
In the Hecke algebra, which is not graded by the exponent sum, it has to be checked block by block.

No measured value enters.
-/

namespace QOU.MassTheory.LeptonWordIntertwiner

open QOU.Observations.ConnectorVol41Chain QOU.Observations.TauConnectorMonodromy
open QOU.MassTheory.MuonVersusTau

/-- The word `lep g` has exponent sum `2g - 1`. -/
theorem expSum_lep (g : ℕ) : (expSum (lep g)).toAdd = 2 * (g : ℤ) - 1 := by
  simp only [lep, map_mul, map_inv, map_pow, expSum_σ0, expSum_σ1, toAdd_mul, toAdd_inv, toAdd_pow,
    toAdd_ofAdd, nsmul_eq_mul]
  push_cast
  ring

variable {R : Type*} [CommRing R]

/-- Lepton words of different generation have no intertwiner in the group ring of `B₃`. -/
theorem lepton_intertwiner_eq_zero {g g' : ℕ} (hg : g ≠ g') {X : MonoidAlgebra R B3}
    (h : X * MonoidAlgebra.single (lep g) 1 = MonoidAlgebra.single (lep g') 1 * X) : X = 0 := by
  refine MathlibExt.GroupRingIntertwiner.eq_zero_of_deg_ne expSum ?_ h
  rw [expSum_lep, expSum_lep]
  omega

/-- The muon word and the tau word have no intertwiner. -/
theorem muon_tau_intertwiner_eq_zero {X : MonoidAlgebra R B3}
    (h : X * MonoidAlgebra.single (lep 2) 1 = MonoidAlgebra.single (lep 3) 1 * X) : X = 0 :=
  lepton_intertwiner_eq_zero (by decide) h

end QOU.MassTheory.LeptonWordIntertwiner
