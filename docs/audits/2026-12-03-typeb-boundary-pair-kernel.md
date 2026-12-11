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

Nothing in the reflection equation fixes Q. **This part is not new:** H5
(`computations/probes/bridge_b/h5_result.md`, 2026-11-21) found the same two families, and H6
(`h6_result.md`) found that no corpus candidate (Stokes boundary term, Geck–Lambropoulou trace,
folding, orientation rules) fixes the eigenvalues. The computation here reproduces H5 independently. The coideal origin is not computed here; the coideal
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

## 6. A pole strand as the boundary (follow-up, owner: "keep searching")

Pre-registration `np_pole_strand_kernel_preregistration.md` (commit `98e947a20`, before the probe).
Probe and output: `np_pole_strand_kernel_probe.py`, `.out.txt`. Exact over Q(q).

The type-B braid group also lives inside the ordinary braid group on n + 1 strands: strand 0 is a
fixed pole and T₀ = σ₀² (braids in a solid torus; Lambropoulou's mixed braids). Then J_k is the
winding of nucleon strand k round the pole. Four strands, Jimbo Ř, same readout.

| check | result |
|---|---|
| T₀ = σ₀² satisfies (T₀ − q²)(T₀ − q⁻²) = 0 and T₀σ₁T₀σ₁ = σ₁T₀σ₁T₀ | yes, identically. **The boundary parameter is fixed by q** (eigenvalue ratio q⁴), unlike the 2×2 boundary of §1 |
| kernel commutes with K_q | yes |
| kernel commutes with the pole-state and nucleon-sector projectors | **no** (pre-registered yes). σ₀² exchanges flavour between pole and strand 1, so the pole state is not conserved; only the total weight is |
| q → 1 | (E_p, E_n) = (0, −2/3) for every word and every pole state: the static sum, as it should |
| word dependence | 7 distinct n − p values over the 7 words, for each pole state |

V³ at q = 111/100 (dimensionless; static value −2/3):

| pole state | E_p | E_n | n − p |
|---|---|---|---|
| u | −0.06995 | −0.70529 | −0.63535 |
| d | +0.01751 | −0.74983 | −0.76735 |
| summed | −0.03076 | −0.72525 | −0.69448 |

**Reading.** The pole removes the free Q of §1 and keeps the correct classical limit, so it is the
better-founded type-B boundary of the two. It trades Q for a new input: the pole's flavour state
(u, d or summed), which moves n − p on V³ by about ±10 %. Nothing in the corpus says what object the
pole is or which state it carries, and since its state is not conserved it is a dynamical strand,
not a fixed background. The kernel shape is still a choice, and the kernel is still dimensionless,
so the 20× EM unit gap is unchanged. Scope (a): the pole route gives word dependence with a forced
boundary parameter, but not a parameter-free n − p.

What would make it a derivation: a corpus identification of the pole (for example a line the
nucleon actually winds round, such as the electron or a U(1) line) that fixes its state, plus a
reason for the kernel shape and an energy unit.

## 7. An energy unit for the n–p Coulomb term (follow-up, owner's pick B)

Pre-registration `np_em_unit_preregistration.md` (commit `372925749`, before the probe). Probe and
output: `np_em_unit_probe.py`, `.out.txt`. mpmath at 60 dps from decimal strings, no float.

**Criterion, fixed before computing.** A Coulomb pair energy is α·ħc/r times a dimensionless charge
factor. In the model every length is ħ/(mc) for a model mass m, and the only length the nucleon word
carries is its own reduced Compton length. So the unit is U_C = α_EM · m_N, with
m_N = m_e · (m_N/m_e)_model.

| | value |
|---|---|
| U_C at the muon pin (m_p from the F_Bor route, derived) | 6.8469000 MeV |
| U_C at the proton pin (m_p equals CODATA there by construction) | 6.8469022 MeV |
| difference | 323 ppb |

**The unit is not new.** The 2026-11-24 audit (E07, E05) already multiplies by α·m_p. What is new is
the stated reason for it, and the measurement of what it leaves open.

**What the unit leaves open.** U_C times the corpus's dimensionless n–p factors, at the proton pin:

| factor | value | U_C × factor (MeV) |
|---|---|---|
| static Σ Q_aQ_b | −1/3 | −2.2823 |
| type-A JM kernel on V³, halved | −0.34647 | −2.3723 |
| pole-strand kernel on V³, halved, pole u / d / summed | −0.31768 / −0.38366 / −0.34724 | −2.1751 / −2.6269 / −2.3775 |
| Δt_raw all-pairs on V³ (E07) | −0.11058 | −0.7571 |

The values spread by a factor 3.47. That spread is not physics: it is mostly a normalisation choice.
Δt_raw divides the V³ trace by [2]_q³, the quantum dimension of three strands, and so tends to −1/8 at
q = 1. The kernel readouts divide by the sector trace and tend to the static −1/3. The ratio is 3/8.
Nothing in the corpus says which normalisation an EM self-energy should use. The E07 value lands
near the Cottingham estimate (−0.76 ± 0.30 MeV, an empirical model, shown post hoc), but that is not
a reason to pick it.

**Reading.** Criterion C removes the unit as a free choice: the "20× unit gap" of §5 came from
quoting the term in m_e-based units (α·m_e = 0.0037 MeV), which fail C. With U_C the open quantity
moves to the dimensionless factor, and specifically to two things the trace does not supply: the
readout normalisation (sector trace or full quantum dimension), and the form factor ⟨λ̄_N/r⟩. The
trace has no distance decay (`no_distance_decay_in_the_trace_probe.py`), so the second cannot come
from it as it stands. Scope (a).

Pre-registered predictions: 1 holds, but it partly duplicates E07 (the unit was in use, the
criterion was not written). 2 holds (spread 3.47, range −0.76 to −2.63 MeV). 3 holds by citation.
4 holds (323 ppb ≪ the spread). 5 holds: no selection.

What would make it a derivation: a stated reason for the trace normalisation of a self-energy, and
a distance-carrying readout for ⟨λ̄_N/r⟩.

## Verification

`python3 -u computations/probes/np_splitting/np_typeb_pair_kernel_probe.py` (sympy, exact), `np_pole_strand_kernel_probe.py`, `np_em_unit_probe.py` (mpmath 60 dps),
output committed. Not a Lean result. Corpus search: audit `2026-11-21-neutron-heavier-sign.md`
§1, §25–§37, `2026-11-22-coulomb-all-q-and-nucleon-writhe.md`, the np-split probe directory, and a
grep of docs/computations/folio for type-B / coideal / boundary generator. **Correction:** the first
version of this file said those hits were unrelated. They are not: `computations/probes/bridge_b/`
H5–H20 (PR #8774), `conj:type-b-folding-cpt` and bean `qou-v56q` hold the earlier type-B work, and
result 1 above duplicates H5. The pole-strand route of §6 has no hit for "mixed braid", "solid
torus" or "pole strand". corpus_search step 0, the library tiers and the beans mount were not run.
