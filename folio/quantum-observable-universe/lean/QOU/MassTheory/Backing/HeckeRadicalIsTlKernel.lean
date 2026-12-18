import BraidKnotOctonion.TLKernelEquality

/-!
# The Hecke trace radical is the Temperley–Lieb kernel, after the twist `θ`

Backs `thm:hecke-radical-is-tl-kernel`, over any commutative ring `R` (nontrivial), with
`q` a unit (`q * qi = 1`), `1 - q^m` a unit for every `m ≠ 0`
(`GenericParameter.GenericUnits`, equivalent to "not a root of unity" over a field), and the
content power-sum differences of distinct shapes units (`BlockSeparation`).  `rad` is the
radical of `wtraceOf`, the seminormal Markov trace at `z = q³/(q²+1)`; `π = skeinToTLOf` is
the skein quotient `H_n(q) → TL_{n+1}(q + qi)`, with `π(σ_i) = e_i - qi`
(i.e. `π(qσ_i + 1) = q e_i`); `θ` is the involution `σ_i ↦ (q - qi) - σ_i`.  The three parts:

1. `ker π = θ(rad)`, as `y ∈ ker π ↔ θ y ∈ rad` (`θ` is an involution);
2. `H_n(q)/rad ≃ₐ TL_{n+1}(q + qi)`, sending the class of `σ_i` to `q - e_i`;
3. at `n = 2`, `ker π ⊄ rad`.

The original statement over a `CharZero` field with `q ≠ 0` not a root of unity is
`QOU.IwahoriHecke.TLKernelEquality.hecke_radical_is_tl_kernel_field`; there every unit
hypothesis above holds (`notRootOfUnity_iff_genericUnits`, `contentPowSum_separates`).

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/hecke-radical-is-tl-kernel.md
-/

namespace QOU.MassTheory.Backing.HeckeRadicalIsTlKernel

open QOU.SchurWeyl QOU.SchurWeyl.JimboKernelGeneric
open QOU.MathlibExt.TemperleyLieb QOU.IwahoriHecke.TLCarrierBridge
open QOU.IwahoriHecke.TLKernelEquality
open QOU.QBeta.TemperleyLiebTower QOU.QBeta.MarkovTraceQuotient
open QOU.SchurWeyl.TraceQuotGeneric (BlockSeparation)

variable {R : Type*} [CommRing R] [Nontrivial R]

/-- **Theorem (`thm:hecke-radical-is-tl-kernel`), over a commutative ring.**  With
`δ = q + qi`: `π(σ_i) = e_i - qi`; `y ∈ ker π ↔ θ y ∈ rad` and `θ ∘ θ = id` (so
`ker π = θ(rad)`); an algebra isomorphism `H_n(q)/rad ≃ₐ TL_{n+1}(δ)` sends
`σ_i + rad ↦ q - e_i`, where the quotient map kills exactly `rad`; and at `n = 2` some
element of `ker π` is not in `rad`. -/
theorem hecke_radical_is_tl_kernel {q qi : R} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hsep : BlockSeparation q n)
    (hsep2 : BlockSeparation q 2) :
    (∀ i : Fin n, skeinToTLOf hqi n (Hecke.σ R q qi n i)
        = e R (q + qi) adjFin i - algebraMap R _ qi)
    ∧ (∀ y : Hecke R q qi n, y ∈ tlKernelPulledOf hqi n
        ↔ thetaOf hqi n y ∈ traceRadical (⇑(SeminormalRep.wtraceOf q qi hqi hq2 n)))
    ∧ (∀ x : Hecke R q qi n, thetaOf hqi n (thetaOf hqi n x) = x)
    ∧ (∀ x : Hecke R q qi n,
        projOf q qi hqi hq2 n x = 0
          ↔ x ∈ traceRadical (⇑(SeminormalRep.wtraceOf q qi hqi hq2 n)))
    ∧ (∃ Φ : QuotOf q qi hqi hq2 n ≃ₐ[R] TLFin R (q + qi) n, ∀ i : Fin n,
        Φ (projOf q qi hqi hq2 n (Hecke.σ R q qi n i)) = algebraMap R _ q - e R (q + qi) adjFin i)
    ∧ (∃ x ∈ tlKernelPulledOf hqi 2,
        x ∉ traceRadical (⇑(SeminormalRep.wtraceOf q qi hqi hq2 2))) :=
  ⟨skeinToTLOf_σ hqi n, mem_tlKernelPulledOf_iff hqi hq2 n hsep, thetaOf_theta hqi n,
    projOf_eq_zero_iff hqi hq2 n,
    ⟨traceQuotTLEquivOf hqi hq2 n hsep, traceQuotTLEquivOf_σ hqi hq2 n hsep⟩,
    ker_not_le_radOf_two hqi hq2 hsep2⟩

end QOU.MassTheory.Backing.HeckeRadicalIsTlKernel
