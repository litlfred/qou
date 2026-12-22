import QOU.Transcendental.BraidKnotOctonion.WhiteheadBraidVolumeConjecture.KashaevSigmaSq
import BraidKnotOctonion.WhiteheadMarkovClosure
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjectureUnconditional

/-!
# The volume conjecture for the coloured Jones of the Whitehead braid closure

`WhiteheadVolumeConjectureUnconditional` proves the volume limit for van der Veen's closed
formula `whiteheadLinkKashaev N`, the value of `vdvWhiteheadLinkJones` at `s = e^{πi/N}`.
`WhiteheadMarkovClosure` proves that the same formula, at a generic `σ` with `q = σ²`, is
`[N]⁻¹ J(β)`. Here `J` is the writhe-normalised quantum-trace functional of
`jonesSl2_isMarkovInvariant`, and `β = σ₁⁻² σ₂ σ₁⁻¹ σ₂ ∈ B₃` is the Whitehead braid.

These two statements do not compose directly. At the Kashaev point `q = e^{πi/N}` the quantum
integer `[N]` vanishes: the irreducible `V_N` of the braid-closure construction is not defined
there, and `[N]⁻¹ J(β)` is a `0/0`. This file closes that gap with a limit.

* `tendsto_vdvWhiteheadLinkJones`: van der Veen's formula is continuous at every `s₀ ≠ 0` with
  `s₀^{2i} ≠ 1` for `1 ≤ i < N`, which holds at `e^{πi/N}`.
* `eventually_braidGeneric`: the hypotheses of the braid-closure construction hold at every `σ`
  in a punctured neighbourhood of `σ₀ = e^{πi/(2N)}`. Each one fails only on a finite set of
  roots of unity.
* `tendsto_braidJonesRT_whitehead`: for every braid `p` Markov-equivalent to `β`, the normalised
  invariant `[N]⁻¹ J(p)(σ)` tends to `whiteheadLinkKashaev N` as `σ → σ₀`, `σ ≠ σ₀`, through the
  generic points. `braidJonesRT` takes genericity as an argument instead of a case split on it
  (equality in `ℂ` is not decidable), and the closing example shows the approach is not vacuous.
* `whiteheadBraid_volume_conjecture`: with the limit above as the value at the Kashaev point,
  `(2π/N) log ‖·‖ → Vol(W) = Vol(Borromean)/2`.

**Scope.** `J` is an invariant of the braid up to Markov moves. Reading it as an invariant of the
closed link, so that any braid with the Whitehead link as closure gives the same value, is
Markov's theorem, which is not formalised here (issue #8902).

The value at the Kashaev point is defined here as a punctured limit of the generic invariant.
That is the standard meaning of `J_N(K; e^{2πi/N})` for the normalised coloured Jones, whose
generic value is a Laurent polynomial in `q`. This file does not prove that polynomiality; it
proves the limit exists and computes it.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Lemma 1 and Theorem 1
-- Ref: [kashaev1997] Kashaev, "The hyperbolic volume of knots from the quantum dilogarithm"
-- Ref: [murakami-murakami2001] Murakami–Murakami, "The colored Jones polynomials and the simplicial
   volume of a knot"

This file is split into a chain under `WhiteheadBraidVolumeConjecture/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace QOU.Knot.FigureEightVolume
open Filter Topology Complex
open QOU.Mass.QuantumSl2.Alg
open QOU.IwahoriHecke.BraidGroup (BraidGroupN)
open QOU.Torsion.MassTraceMarkovClass (artinTower)
open QOU.MathlibExt.MarkovMoves

/-- A point avoids a finite set on a punctured neighbourhood of any point. -/
theorem eventually_not_mem_of_finite {S : Set ℂ} (hS : S.Finite) (a : ℂ) :
    ∀ᶠ x in 𝓝[≠] a, x ∉ S := by
  have hopen : (S \ {a})ᶜ ∈ 𝓝 a :=
    (hS.diff).isClosed.isOpen_compl.mem_nhds (by simp)
  filter_upwards [mem_nhdsWithin_of_mem_nhds hopen, self_mem_nhdsWithin] with x hx hxa
  intro hxS
  exact hx ⟨hxS, hxa⟩

theorem braidBadSet_finite (m : ℕ) : (braidBadSet m).Finite := by
  refine (Set.finite_singleton 0).union (Set.Finite.biUnion (Finset.finite_toSet _) ?_)
  intro i hi
  have hi : 0 < 4 * i := by
    have := (Finset.mem_Icc.mp hi).1
    omega
  refine (Polynomial.nthRoots (4 * i) (1 : ℂ)).toFinset.finite_toSet.subset ?_
  intro x hx
  simpa [Polynomial.mem_nthRoots hi] using hx

theorem braidGeneric_of_not_mem {m : ℕ} {σ : ℂ} (h : σ ∉ braidBadSet m) :
    BraidGeneric m σ := by
  have h0 : σ ≠ 0 := fun h' => h (Or.inl h')
  have hroot : ∀ i, 1 ≤ i → i ≤ 2 * m + 1 → σ ^ (4 * i) ≠ 1 := fun i h1 h2 h' =>
    h (Or.inr (Set.mem_biUnion (Finset.mem_Icc.mpr ⟨h1, h2⟩) h'))
  have hq0 : σ ^ 2 ≠ 0 := pow_ne_zero 2 h0
  -- `q^k − q^{−k} = 0` forces `σ^{4k} = 1`
  have hnum : ∀ k, 1 ≤ k → k ≤ 2 * m + 1 → (σ ^ 2) ^ k - (σ ^ 2)⁻¹ ^ k ≠ 0 := by
    intro k h1 h2 hk
    apply hroot k h1 h2
    have hk' : (σ ^ 2) ^ k = ((σ ^ 2) ^ k)⁻¹ := by
      rw [inv_pow] at hk
      exact sub_eq_zero.mp hk
    have hk0 : (σ ^ 2) ^ k ≠ 0 := pow_ne_zero k hq0
    have := congrArg (· * (σ ^ 2) ^ k) hk'
    simp only [inv_mul_cancel₀ hk0] at this
    rw [show 4 * k = 2 * k + 2 * k by ring, pow_add, pow_mul]
    simpa using this
  have hden : σ ^ 2 - (σ ^ 2)⁻¹ ≠ 0 := by
    have := hnum 1 le_rfl (by omega)
    simpa using this
  refine ⟨h0, hden, fun i hi1 hi2 => ?_⟩
  exact div_ne_zero (hnum i hi1 hi2) hden

/-- **The generic hypotheses hold on a punctured neighbourhood** of every point. -/
theorem eventually_braidGeneric (m : ℕ) (σ₀ : ℂ) : ∀ᶠ σ in 𝓝[≠] σ₀, BraidGeneric m σ :=
  (eventually_not_mem_of_finite (braidBadSet_finite m) σ₀).mono fun _ h =>
    braidGeneric_of_not_mem h

theorem braidJonesRT_eq_vdv {m : ℕ} {p : Tot BraidGroupN}
    (hp : MarkovEquiv artinTower ⟨2, whiteheadWord⟩ p) {σ : ℂ} (h : BraidGeneric m σ) :
    braidJonesRT m p σ h = vdvWhiteheadLinkJones (σ ^ 2) (m + 1) := by
  rw [braidJonesRT,
    vdvWhiteheadLinkJones_eq_jones_of_markovEquiv σ h.1 m h.2.1 h.2.2 hp]
end QOU.Knot.FigureEightVolume
