import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ModuleFormal
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ParameterSeries
import BraidKnotOctonion.LusztigPowerSeries
import MathlibExt.PowerSeriesOperators

/-!
# The formal monodromy and Lusztig's operators over the field `ℂ((h))`

`formal_weyl_field`: let `𝔰𝔩_{m+1}` act on `ℂ^ι` and `U_q(𝔰𝔩_{m+1})`, `q = e^{4πih}`, on `ℂ⟦h⟧^ι`, with the same weight multiplicities modulo `h`. Over the
field of fractions of `ℂ⟦h⟧` one isomorphism carries the formal monodromy to the operators `T_j`, and weight spaces to weight spaces.

*Proof.* This is `module_formal`, after extension of scalars. ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, A Kohno–Drinfeld theorem for quantum Weyl groups, arXiv math/0009181, Theorem 7.1.

Archimedean step: T3 `formal_weyl_field`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2

variable {m : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)}

theorem formal_weyl_field (hx : GLRelations x)
    (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ (ι → ℂ))) (hE : ∀ j, ρ.E j = x j.castSucc j.succ) (hF : ∀ j, ρ.F j = x j.succ j.castSucc)
    (σ' : QWt qO (cartanA m) (fun _ => 1) (Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧)))
    (hwt : ∀ μ, Module.finrank ℂ (LinearMap.range (ρ.P μ)) = Module.finrank ℂ (LinearMap.range (mapEnd (constantCoeff (R := ℂ)) (σ'.P μ))))
    {N : ℕ} (hN : ∀ j, σ'.E j ^ N = 0) :
    ∃ U : (ι → KS) ≃ₗ[KS] (ι → KS), (∀ μ v, U (mapEnd (algebraMap ℂ⟦X⟧ KS) (mapEnd (C (R := ℂ)) (ρ.P μ)) v) = mapEnd (algebraMap ℂ⟦X⟧ KS) (σ'.P μ) (U v)) ∧
      ∀ j v, U (mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (casimirCoeff hx j)) v) = mapEnd (algebraMap ℂ⟦X⟧ KS) (σ'.lusztigT N j) (U v) := by
  let φ := algebraMap ℂ⟦X⟧ KS
  have hφ : Function.Injective φ := IsFractionRing.injective ℂ⟦X⟧ KS
  let σK := σ'.map φ (mapEnd φ) (mapEnd_smul φ)
  have qO_map : Units.map φ.toMonoidHom qO = qK := Units.ext (map_pow φ (sS 1 zero_le_one).1 2)
  obtain ⟨e1, e2, e3⟩ := cast_fields qO_map σK
  haveI : Module.Finite KS (ι → KS) := Module.Finite.of_basis (Pi.basisFun KS ι)
  obtain ⟨U, hUP, hU⟩ := module_formal hx ρ hE hF (W := ι → KS) (qO_map ▸ σK) (fun μ => by
    rw [hwt, e3]
    exact (finrank_range_eq hφ (constantCoeff (R := ℂ)) (by rw [σ'.P_mul, if_pos rfl])).symm) (N := N) fun j => by
      rw [e1]
      change mapEnd φ (σ'.E j) ^ N = 0
      rw [← map_pow, hN, map_zero]
  have h1 : ∀ j, (qO_map ▸ σK : QWt qK (cartanA m) (fun _ => 1) (Module.End KS (ι → KS))).lusztigT N j = mapEnd φ (σ'.lusztigT N j) := fun j => by
    rw [cast_lusztigT]; exact (map_lusztigT φ (mapEnd φ) (mapEnd_smul φ) σ' N j (isUnit_qfactOf_series qO_const)).symm
  refine ⟨U, fun μ v => ?_, fun j v => (hU j v).trans (congrArg (fun S : Module.End KS (ι → KS) => S (U v)) (h1 j))⟩
  have h2 := hUP μ v
  rw [e3] at h2
  refine Eq.trans (congrArg (fun S : Module.End KS (ι → KS) => U (S v)) (ext_ent fun a b => ?_)) h2
  rw [ent_mapEnd, ent_mapEnd, ent_mapEnd]; rfl

end KZHolonomy
