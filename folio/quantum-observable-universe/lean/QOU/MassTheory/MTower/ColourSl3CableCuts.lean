/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# The mixed-shape colour cable cuts hold on the `𝔰𝔩₃` colour tower

The mixed-shape cable cuts (`CableOctetCut.octet_cut` for the octet `(2,1)`,
`CableH4Cert22.cut22` and `CableH4Cert31.cut31` for `(2,2)` and `(3,1)`) are proved on
any `BraidedTower` that carries an `OcneanuExpectation`. This file feeds them the
`𝔰𝔩₃` colour tower itself.

* `sl3Family`: the Jimbo `𝔰𝔩₃` weighted trace `jTrace` of `Sl3JimboTower`, normalised
  by `D = qDimPoly q 3 = 1 + q² + q⁴`, is a Markov trace family on the Hecke tower with
  parameter `z = q⁵ · D⁻¹`. Ring-first: `D` being a unit is a named hypothesis
  (`D * Dinv = 1`), and there is no division.
* `sl3Trace`, `sl3Expectation`: the colimit Markov trace and its Ocneanu conditional
  expectation (`HeckeColimitFamilyTrace`, `OcneanuExpectationHecke`), with the
  `BraidedTower` instance that comes with it.
* `sl3_octet_cut`, `sl3_cut22`, `sl3_cut31`: the three mixed-shape cuts on that trace,
  with every tower hypothesis discharged. The remaining hypotheses are `q * qi = 1` and
  `D * Dinv = 1`.

So on the colour tower, a word glued through a mixed-shape cable of three or four
strands has a trace that is a finite sum of products of traces of its two sides, one
term per row of the block. No measured value enters.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/
import HeckeTemperleyLieb.Sl3JimboTower
import HeckeTemperleyLieb.OcneanuExpectationHecke
import QOU.MassTheory.MTower.CableOctetCut
import QOU.MassTheory.MTower.CableH4Shape22
import QOU.MassTheory.MTower.CableH4Shape31

namespace QOU.MassTheory.MTower.ColourSl3CableCuts

open QOU.SchurWeyl QOU.SchurWeyl.HeckeColimit QOU.SchurWeyl.HeckeColimitFamilyTrace
open QOU.SchurWeyl.OcneanuExpectationHecke
open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces
open QOU.MathlibExt.OcneanuExpectationLadder QOU.MathlibExt.DisjointBlockTrace
open HeckeTemperleyLieb.Sl3JimboTower HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

variable {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)
variable {Dinv : R} (hD : qDimPoly q 3 * Dinv = 1)

/-- The normalised `𝔰𝔩₃` trace at level `n`, as a linear map. -/
noncomputable def sl3Tr (n : ℕ) : Hecke R q qi n →ₗ[R] R where
  toFun x := Dinv ^ (n + 1) * jTrace R hqi n 3 x
  map_add' x y := by rw [jTrace_add, mul_add]
  map_smul' r x := by
    rw [jTrace_smul, RingHom.id_apply, smul_eq_mul]
    ring

/-- **The `𝔰𝔩₃` Markov trace family.** Normalising the Jimbo weighted trace by
`D^{n+1}` gives a Markov trace family with parameter `q⁵ D⁻¹`. -/
noncomputable def sl3Family : HeckeCoset.MarkovTraceFamily R q qi (q ^ 5 * Dinv) where
  tr := sl3Tr hqi (Dinv := Dinv)
  tr_one n := by
    show Dinv ^ (n + 1) * jTrace R hqi n 3 1 = 1
    rw [jTrace_one, ← mul_pow, mul_comm, hD, one_pow]
  tr_cyclic n x y := by
    show Dinv ^ (n + 1) * jTrace R hqi n 3 (x * y) = Dinv ^ (n + 1) * jTrace R hqi n 3 (y * x)
    rw [jTrace_symm]
  tr_incl n x := by
    show Dinv ^ (n + 1 + 1) * jTrace R hqi (n + 1) 3 (heckeEmbed R q qi n x)
      = Dinv ^ (n + 1) * jTrace R hqi n 3 x
    rw [jTrace_embed, pow_succ]
    calc Dinv ^ (n + 1) * Dinv * (qDimPoly q 3 * jTrace R hqi n 3 x)
        = Dinv ^ (n + 1) * (qDimPoly q 3 * Dinv) * jTrace R hqi n 3 x := by ring
      _ = Dinv ^ (n + 1) * jTrace R hqi n 3 x := by rw [hD, mul_one]
  tr_markov n x := by
    show Dinv ^ (n + 1 + 1) * jTrace R hqi (n + 1) 3
        (heckeEmbed R q qi n x * Hecke.σ R q qi (n + 1) (Fin.last n))
      = q ^ 5 * Dinv * (Dinv ^ (n + 1) * jTrace R hqi n 3 x)
    rw [jTrace_markov_pos hqi (by norm_num) x]
    norm_num
    ring

/-- The colimit `𝔰𝔩₃` colour trace. -/
noncomputable abbrev sl3Trace : MarkovTrace R (HeckeLim R q qi) :=
  ocneanuMarkovTraceAt (sl3Family hqi hD) hqi

/-- Its Ocneanu conditional expectation. -/
noncomputable abbrev sl3Expectation : OcneanuExpectation (sl3Trace hqi hD) :=
  ocneanuExpectationHecke (sl3Family hqi hD) hqi

/-- The generators of the colour tower satisfy `g² = (q − qi) g + 1`. -/
theorem sl3_quad (m : ℕ) :
    (sl3Trace hqi hD).g m * (sl3Trace hqi hD).g m
      = (q - qi) • (sl3Trace hqi hD).g m + 1 := by
  show gLim R q qi m * gLim R q qi m = (q - qi) • gLim R q qi m + 1
  rw [gLim_quadratic, hqi, one_smul]

/-- **Octet `(2,1)` cut on the `𝔰𝔩₃` colour tower.** -/
theorem sl3_octet_cut (n j : ℕ) (x : HeckeLim R q qi)
    (hx : x ∈ shiftedUpTo (sl3Trace hqi hD) 0 (n + 1)) (y : HeckeLim R q qi)
    (hy : y ∈ shiftedUpTo (sl3Trace hqi hD) n (n + 1 + j)) :
    CableOctetCut.cc q qi ^ 5 * ((sl3Trace hqi hD).tr
        (x * CableOctetCut.octUnit n q qi (sl3Trace hqi hD) 0 0 * y)
      * (sl3Trace hqi hD).tr (CableOctetCut.octUnit n q qi (sl3Trace hqi hD) 0 0))
      = CableOctetCut.cc q qi ^ 5 * ∑ k, (sl3Trace hqi hD).tr
          (x * CableOctetCut.octUnit n q qi (sl3Trace hqi hD) 0 k)
        * (sl3Trace hqi hD).tr (CableOctetCut.octUnit n q qi (sl3Trace hqi hD) k 0 * y) :=
  CableOctetCut.octet_cut n q qi (sl3Expectation hqi hD) j hqi
    (sl3_quad hqi hD n) (sl3_quad hqi hD (n + 1)) x hx y hy

/-- **`(2,2)` cut on the `𝔰𝔩₃` colour tower.** -/
theorem sl3_cut22 (n j : ℕ) (x : HeckeLim R q qi)
    (hx : x ∈ shiftedUpTo (sl3Trace hqi hD) 0 (n + 2)) (y : HeckeLim R q qi)
    (hy : y ∈ shiftedUpTo (sl3Trace hqi hD) n (n + 2 + j)) :
    let T := sl3Trace hqi hD
    CableH4Certs.pe q CableH4Cert22.kap22L ^ 12
        * (T.tr (x * CableH4Certs.elt (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) q
            CableH4Cert22.E22L * y)
          * T.tr (CableH4Certs.elt (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) q
            CableH4Cert22.E22L))
      = CableH4Certs.pe q CableH4Cert22.kap22L ^ 12 * ∑ k,
          T.tr (x * CableH4Certs.elt (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) q
            (CableH4Cert22.rows22 k))
          * T.tr (CableH4Certs.elt (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) q
            (CableH4Cert22.cols22 k) * y) :=
  CableH4Cert22.cut22 (sl3Expectation hqi hD) n j q qi hqi
    (sl3_quad hqi hD n) (sl3_quad hqi hD (n + 1)) (sl3_quad hqi hD (n + 2)) x hx y hy

/-- **`(3,1)` cut on the `𝔰𝔩₃` colour tower.** -/
theorem sl3_cut31 (n j : ℕ) (x : HeckeLim R q qi)
    (hx : x ∈ shiftedUpTo (sl3Trace hqi hD) 0 (n + 2)) (y : HeckeLim R q qi)
    (hy : y ∈ shiftedUpTo (sl3Trace hqi hD) n (n + 2 + j)) :
    let T := sl3Trace hqi hD
    CableH4Certs.pe q CableH4Cert31.kap31L ^ 12
        * (T.tr (x * CableH4Certs.elt (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) q
            CableH4Cert31.E31L * y)
          * T.tr (CableH4Certs.elt (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) q
            CableH4Cert31.E31L))
      = CableH4Certs.pe q CableH4Cert31.kap31L ^ 12 * ∑ k,
          T.tr (x * CableH4Certs.elt (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) q
            (CableH4Cert31.rows31 k))
          * T.tr (CableH4Certs.elt (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) q
            (CableH4Cert31.cols31 k) * y) :=
  CableH4Cert31.cut31 (sl3Expectation hqi hD) n j q qi hqi
    (sl3_quad hqi hD n) (sl3_quad hqi hD (n + 1)) (sl3_quad hqi hD (n + 2)) x hx y hy

end QOU.MassTheory.MTower.ColourSl3CableCuts
