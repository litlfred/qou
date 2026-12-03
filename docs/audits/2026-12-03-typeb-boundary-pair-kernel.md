# The type-B boundary and Jucys–Murphy pair kernel do not derive the n–p break (2026-12-03)

Issue #10910. Pre-registration:
`computations/probes/np_splitting/np_typeb_pair_kernel_preregistration.md` (commit `b4f494465`,
before the probe). Probe and output: `np_typeb_pair_kernel_probe.py`, `.out.txt`. Exact over
Q(q, Q, k-entries) with sympy; the only floats are display values at q = 111/100.

## The proposal (external, unvetted)

Adjoin a boundary generator T₀ with a type-B quadratic relation and T₀σ₀T₀σ₀ = σ₀T₀σ₀T₀, form
J₁ = T₀, J_{k+1} = σ_k J_k σ_k, and use

    𝒦 = Σ_{a<b} Q_aQ_b (J_aJ_b⁻¹ + J_bJ_a⁻¹),  Q = diag(2/3, −1/3) per strand,

with a quantum-symmetric-pair (coideal) origin for T₀. The aim is a pair kernel that, unlike the
all-pairs sum Σ Q_aQ_b (0 on p, −1/3 on n for every word, `NeutronProtonEMSign`), depends on the
nucleon word.

Readout: the corpus one (audit `2026-11-21-neutron-heavier-sign.md` §25–§31). Three strands, bit 0
= u, Jimbo Ř, E_s(X) = Tr(K_q Π_s 𝒦 X)/Tr(K_q Π_s X), K_q = diag(q, q⁻¹)^{⊗3}, X over the six H₃
basis words and the ruled core V³ = (σ₀σ₁⁻¹)³.

## Results

**1. T₀ is chosen, and a genuine one does not conserve charge.** With the Jimbo Ř, the constant
reflection equation on a 2×2 boundary matrix k = [[a, b], [c, d]] has defect entries
(q² − 1)·d·{b, c, a − d} only. The solutions are k scalar, or d = 0. So:

- a **diagonal** non-scalar k (a u/d-distinguishing label on the boundary strand) is **not** a
  type-B representation. Pre-registered prediction 1 said it would be; that prediction failed.
- every non-scalar solution is k = [[Q − Q⁻¹, b], [b⁻¹, 0]] after imposing (T₀ − Q)(T₀ + Q⁻¹) = 0.
  b is a gauge (conjugation by diag(1, x)^{⊗3} fixes Ř, K_q and the projectors). Q is a free
  continuous parameter. The right boundary gives the mirror family (a = 0).
- this T₀ sends d to u: it does not commute with the strand charge Q₀, and the kernel does not
  commute with the sector projectors. A charge kernel built on a charge-changing boundary.

Nothing in the reflection equation fixes Q. The coideal origin is not computed here; the coideal
subalgebras of U_q(sl₂) come in continuous families (standard literature, not re-derived), so it
moves the choice rather than removing it.

**2. Word dependence does not need T₀.** With k = 1 (equivalently any scalar k; checked, the kernel
is identical), J₁ = 1 and the J's are the type-A multiplicative Jucys–Murphy elements. The kernel
commutes with K_q and the projectors but not with H₃, and n − p takes **6 distinct values over the
7 words** (σ₀σ₁ and σ₁σ₀ agree). At q = 1 every word gives (E_p, E_n) = (0, −2/3), the static sum
times 2. So the word dependence the proposal is after is already in the type-A kernel shape; the
boundary adds nothing needed for it.

**3. The genuine type-B kernel depends on Q and loses the static sum.** On V³ at q = 111/100:

| Q | n − p (dimensionless) |
|---|---|
| 1 | −0.11814 |
| q (equal parameters) | −0.12223 |
| q² | −0.13466 |
| 2 | −0.32838 |

n − p on V³ carries a factor q² − 1 for every Q, so at q = 1 it is 0: p = n, and the classical
limit (Q = 1, T₀ the u↔d swap on strand 0) does not reduce to the charge-pair sum at all. The
equal-parameter point Q = q is a convention, not forced. Picking Q to hit a target would be a fit.

**4. The type-A kernel on V³ is a small q-deformation of the static sum.** Given the kernel shape,
k = 1 has no free parameter: n − p on V³ = −0.692956 at q = 111/100, against −2/3 at q = 1
(+3.9 %). The shape J_aJ_b⁻¹ + J_bJ_a⁻¹ is itself a choice among q-deformations that reduce to
2Σ Q_aQ_b at q = 1; nothing in the corpus selects it.

**5. The EM unit gap is untouched.** 𝒦 is dimensionless. The open gap (Δ_EM = −0.0375 MeV from
the m_e/q² unit against ≈ −0.76 MeV needed, about 20×) is a missing energy or length scale. A
4 % deformation of the charge factor cannot close it, and no T₀ supplies a scale. The strong side
(q⁻² still ≈ 150× too big, per qou-99qc) is not addressed by a charge kernel.

## Verdict

Scope (a) negative for the proposal as stated: T₀ is not forced (scalar, or a charge-changing
one-parameter family with Q free), the word dependence comes from the Jucys–Murphy shape alone,
and the type-B version does not even reduce to the Coulomb sum classically. The structural part
(diagonal boundaries are not type-B representations of the Jimbo Ř; the non-scalar family is
d = 0) is an exact identity in q. No empirical input; the comparison number −0.76 MeV appears only
as the target of the unit gap, outside any derivation.

What would change this: a derived reason for the kernel shape plus a derived energy unit for it,
or a corpus construction that fixes the boundary parameter Q.

## Verification

`python3 -u computations/probes/np_splitting/np_typeb_pair_kernel_probe.py` (sympy, exact),
output committed. Not a Lean result. Corpus search: audit `2026-11-21-neutron-heavier-sign.md`
§1, §25–§37, `2026-11-22-coulomb-all-q-and-nucleon-writhe.md`, the np-split probe directory, and a
grep of docs/computations/folio for type-B / coideal / boundary generator (hits only in unrelated
contexts). corpus_search step 0, the library tiers and the beans mount were not run.
