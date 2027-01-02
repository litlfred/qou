import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum

/-!
# QOU.Archimedean.parity_violation_skein

Content block: `particles-defined/parity-violation-skein`.

`parity_violation_skein_of_hecke` derives the proposition from the Hecke
relation over any ordered commutative ring (ring-first). The older
`parity_violation_skein` below only projects the fields of
`ParityViolationSkeinContext` and is kept for existing callers.
-/

namespace QOU.Archimedean


/-- Abstract context for the `parity_violation_skein` claim — manuscript-themed
    typed fields below; sub-claims encode the three steps of the manuscript
    derivation (eigenvalue asymmetry / Skein mirror / iff `q = 1`). -/
class ParityViolationSkeinContext where
  /-- Substrate parameter `q : ℝ`. -/
  q : ℝ
  /-- The Hecke-eigenvalues on the symmetric / antisymmetric channels
      `(S²V, Λ²V)`. -/
  lambda_sym : ℝ
  lambda_alt : ℝ
  /-- Manuscript sub-claim (i): Hecke eigenvalues `(λ_sym, λ_alt) =
      (q, −q⁻¹)`. -/
  claim_i_hecke_eigenvalues : lambda_sym = q ∧ lambda_alt = - q⁻¹
  /-- The Skein-mirror invariance predicate `parityInvariant : Prop`. -/
  parityInvariant : Prop
  /-- Manuscript sub-claim (ii): Skein-mirror invariance is equivalent
      to `q = q⁻¹`. -/
  claim_ii_skein_mirror_iff_eigenvalue_eq : parityInvariant ↔ q = q⁻¹
  /-- Manuscript sub-claim (iii): the substrate ray excludes `q = ±1`. -/
  claim_iii_q_ne_one_on_substrate : q ≠ 1

/-- **Manuscript statement** (full body):

**Parity is violated by the weak interaction if and only if
$q \neq 1$.**

### Origin: Hecke eigenvalue asymmetry

The parity violation follows directly from the categorical origin of
the crossing energy
([crossing energy](#def:crossing-energy)): the Hecke generator $\sigma =
P \circ R$ has eigenvalues $(q, -q^{-1})$ on $S^{2} V \oplus \Lambda^{2}
V$, and $\lvert q \rvert \neq \lvert {-q^{-1}} \rvert$ for $q \neq 1$.
On the symmetric channel a positive crossing $L_{+} = \sigma_i$
carries the eigenvalue $q$ and a negative crossing $L_{-} =
\sigma_i^{-1}$ carries $q^{-1}$.  Parity $\mathcal{P}$ exchanges
$L_{+} \leftrightarrow L_{-}$, so $\mathcal{P}$-invariance forces
$q = q^{-1}$, i.e.\ $q = 1$ on the positive ray.  The sign-asymmetry of the eigenvalue
pair (inherited from $P|_{\Lambda^{2} V} = -\mathrm{id}$) is the
algebraic source of P-violation; it is not a physical postulate added
to the framework.

The detailed Skein derivation below rederives the same conclusion from
the Skein relation; both are consequences of the same eigenvalue
structure.

### Skein derivation

The parity operation $\mathcal{P}$ on a link is the **mirror**:
reverse all crossings ($L_+ \leftrightarrow L_-$).  In the braid
group $B_n$, this is the involution
$\sigma_i \mapsto \sigma_i^{-1}$.

**The Skein relation under parity.**

The Skein relation at a single crossing, with $L_+ = \sigma_i$ and
$L_- = \sigma_i^{-1}$:

$$
  [L_+] - [L_-]
  =
  (q - q^{-1})  [L_0]
$$

Apply the mirror $\mathcal{P}$: $L_+ \mapsto L_-$,
$L_- \mapsto L_+$, $L_0 \mapsto \mathcal{P}(L_0)$.  The
mirrored Skein relation reads:

$$
  [L_-] - [L_+]
  =
  (q - q^{-1})  [\mathcal{P}(L_0)]
$$

Rearranging:

$$
  [L_+] - [L_-]
  =
  (q^{-1} - q)  [\mathcal{P}(L_0)]
$$

which is the original relation at $q^{-1}$.  The coefficient of the
smoothing changes sign, so the two are the **same** equation if and
only if $q - q^{-1} = q^{-1} - q$, i.e. $q = q^{-1}$, i.e., $q = 1$.

**Proposition.**
*The Skein relation is invariant under parity
$\mathcal{P}: 

[…truncated; see manuscript for remainder…]

    The Lean encoding below splits the manuscript claim into named
    sub-claim fields; concretisation requires per-block manuscript
    translation. -/
-- Ref: [leitner2026] quantum-observable-universe/archimedean-universe/parity-violation-skein.ts
theorem parity_violation_skein [ctx : ParityViolationSkeinContext] :
    (ctx.lambda_sym = ctx.q ∧ ctx.lambda_alt = - ctx.q⁻¹) ∧
    (ctx.parityInvariant ↔ ctx.q = ctx.q⁻¹) ∧
    ctx.q ≠ 1 :=
  by refine ⟨ctx.claim_i_hecke_eigenvalues, ctx.claim_ii_skein_mirror_iff_eigenvalue_eq, ctx.claim_iii_q_ne_one_on_substrate⟩


section SkeinMirror

variable {R : Type*} [CommRing R]

/-- Signed crossing weights `(q, −q⁻¹)` of `[L₊]` and `[L₋]` in the Skein
    relation `[L₊] − [L₋] = (q − q⁻¹)[L₀]` (`L₊ = σᵢ`, `L₋ = σᵢ⁻¹`), read
    on the symmetric channel, where `σᵢ` acts by `q` and `σᵢ⁻¹` by `q⁻¹`;
    `q` is a unit. -/
-- Ref: [leitner2026] particles-defined/parity-violation-skein-proof.md
def skeinCoeffs (q : Rˣ) : R × R := ((q : R), -((q⁻¹ : Rˣ) : R))

/-- The mirror `𝒫 : L₊ ↔ L₋` swaps the two signed crossing weights and
    leaves the smoothing `L₀` alone. -/
-- Ref: [leitner2026] particles-defined/parity-violation-skein-proof.md
def skeinMirror (v : R × R) : R × R := (v.2, v.1)

/-- Parity invariance, read on the symmetric channel: the swapped signed
    weights `(−q⁻¹, q)` (up to sign, the weights `(q⁻¹, −q)` at `q⁻¹` that the
    mirror `σᵢ ↦ σᵢ⁻¹` produces) are proportional to `(q, −q⁻¹)`.  Over a
    general ring this is `q⁴ = 1`; on the positive ray it agrees with the
    mirrored relation being a multiple of the original (`q = 1`). -/
-- Ref: [leitner2026] particles-defined/parity-violation-skein-proof.md
def SkeinParityInvariant (q : Rˣ) : Prop :=
  ∃ c : R, skeinMirror (skeinCoeffs q) = c • skeinCoeffs q

/-- Over any commutative ring: parity invariant iff `q⁴ = 1` (the common
    factor is `c = −q⁻²` from `L₊` and `c = −q²` from `L₋`). -/
-- Ref: [leitner2026] particles-defined/parity-violation-skein-proof.md
theorem skeinParityInvariant_iff_pow_four (q : Rˣ) :
    SkeinParityInvariant q ↔ (q : R) ^ 4 = 1 := by
  have hqi : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
  unfold SkeinParityInvariant skeinMirror skeinCoeffs
  constructor
  · rintro ⟨c, hc⟩
    simp only [Prod.smul_mk, smul_eq_mul, Prod.mk.injEq] at hc
    obtain ⟨h1, h2⟩ := hc
    have e2 : c = -(q : R) ^ 2 := by
      linear_combination (q : R) * h2 - c * hqi
    have e1 : c * (q : R) ^ 2 = -1 := by
      linear_combination -(q : R) * h1 - hqi
    rw [e2] at e1
    linear_combination -e1
  · intro h4
    refine ⟨-(q : R) ^ 2, ?_⟩
    simp only [Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
    constructor
    · linear_combination ((q⁻¹ : Rˣ) : R) * h4 - (q : R) ^ 3 * hqi
    · linear_combination -(q : R) * hqi

/-- On the positive ray of an ordered ring: parity invariant iff `q = 1`. -/
-- Ref: [leitner2026] particles-defined/parity-violation-skein-proof.md
theorem skeinParityInvariant_iff_eq_one [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (hq : 0 < (q : R)) : SkeinParityInvariant q ↔ (q : R) = 1 := by
  rw [skeinParityInvariant_iff_pow_four q, pow_eq_one_iff_of_nonneg hq.le (by norm_num)]

end SkeinMirror


section HeckeMirror

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The Hecke relation `σ² = (q − q⁻¹)σ + 1` is `(σ − q)(σ + q⁻¹) = 0`:
    the eigenvalues of `σ` are `q` and `−q⁻¹`. -/
-- Ref: [leitner2026] particles-defined/parity-violation-skein-proof.md
theorem hecke_relation_iff_factored (q : Rˣ) (s : A) :
    s * s = ((q : R) - ((q⁻¹ : Rˣ) : R)) • s + 1 ↔
      (s - algebraMap R A q) * (s + algebraMap R A ((q⁻¹ : Rˣ) : R)) = 0 := by
  have key : (s - algebraMap R A q) * (s + algebraMap R A ((q⁻¹ : Rˣ) : R))
      = s * s - (((q : R) - ((q⁻¹ : Rˣ) : R)) • s + 1) := by
    rw [Algebra.smul_def, sub_mul, mul_add, mul_add, ← Algebra.commutes ((q⁻¹ : Rˣ) : R) s,
      ← map_mul, q.mul_inv, map_one, map_sub]
    noncomm_ring
  rw [key, sub_eq_zero]

/-- The mirror `σ ↦ σ⁻¹` carries the Hecke relation at `q` to the Hecke
    relation at `q⁻¹` (eigenvalues `q⁻¹` and `−q`). -/
-- Ref: [leitner2026] particles-defined/parity-violation-skein-proof.md
theorem hecke_inverse_relation (q : Rˣ) (u : Aˣ)
    (hu : (u : A) * u = ((q : R) - ((q⁻¹ : Rˣ) : R)) • (u : A) + 1) :
    ((u⁻¹ : Aˣ) : A) * ((u⁻¹ : Aˣ) : A)
      = (((q⁻¹ : Rˣ) : R) - (q : R)) • ((u⁻¹ : Aˣ) : A) + 1 := by
  have hinv : ((u⁻¹ : Aˣ) : A) = (u : A) - ((q : R) - ((q⁻¹ : Rˣ) : R)) • (1 : A) := by
    have h := congrArg (fun x => ((u⁻¹ : Aˣ) : A) * x) hu
    simp only [← mul_assoc, Units.inv_mul, one_mul, mul_add, mul_one,
      mul_smul_comm] at h
    rw [h]; abel
  calc ((u⁻¹ : Aˣ) : A) * ((u⁻¹ : Aˣ) : A)
      = ((u⁻¹ : Aˣ) : A) * ((u : A) - ((q : R) - ((q⁻¹ : Rˣ) : R)) • (1 : A)) := by rw [← hinv]
    _ = (((q⁻¹ : Rˣ) : R) - (q : R)) • ((u⁻¹ : Aˣ) : A) + 1 := by
      rw [mul_sub, Units.inv_mul, mul_smul_comm, mul_one, ← neg_sub (q : R), neg_smul]
      abel

end HeckeMirror

/-- **Parity non-conservation from the Skein relation**
    ([`prop:parity-violation-skein`]), derived from the Hecke relation over any
    ordered commutative ring, `q` a positive unit: `σ` has eigenvalues `q, −q⁻¹`;
    its mirror `σ⁻¹` satisfies the Hecke relation at `q⁻¹`; and the signed
    crossing weights on the symmetric channel are parity invariant
    (`SkeinParityInvariant`) iff `q = 1`. Replaces `parity_violation_skein`,
    whose three conjuncts were fields of `ParityViolationSkeinContext`. -/
-- Ref: [leitner2026] particles-defined/parity-violation-skein-proof.md
theorem parity_violation_skein_of_hecke {R A : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] [Ring A] [Algebra R A] (q : Rˣ) (hq : 0 < (q : R)) (σ : Aˣ)
    (hσ : (σ : A) * σ = ((q : R) - ((q⁻¹ : Rˣ) : R)) • (σ : A) + 1) :
    ((σ : A) - algebraMap R A q) * ((σ : A) + algebraMap R A ((q⁻¹ : Rˣ) : R)) = 0 ∧
    ((σ⁻¹ : Aˣ) : A) * ((σ⁻¹ : Aˣ) : A)
      = (((q⁻¹ : Rˣ) : R) - (q : R)) • ((σ⁻¹ : Aˣ) : A) + 1 ∧
    (SkeinParityInvariant q ↔ (q : R) = 1) :=
  ⟨(hecke_relation_iff_factored q (σ : A)).1 hσ, hecke_inverse_relation q σ hσ,
    skeinParityInvariant_iff_eq_one q hq⟩

end QOU.Archimedean
