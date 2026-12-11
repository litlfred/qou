# Invariants beyond "mass = trace" (SU_q(2) / Hecke / Bring), Dec 4 2026

Carl's question (Dec 4, 19:26 UTC, voice): "there was a research question related to algebraic
invariants on SU_q(2) / Bring's, and things like mass as trace ... needed other invariants."

## 1. Where the question came from

No single bean carries that wording. Three live threads ask it, in different words:

| Source | What it says | Status |
|---|---|---|
| Epic **qou-wp3y** (meson/electron coincidence), PR #11313, Lean `QOU/Observations/MesonElectronSeparatingInvariants.lean` | Mass is a Markov trace, so it reads only the link class. The meson σ₁² and the electron σ₁σ₂σ₁ close to the same Hopf link, so mass cannot separate them: another invariant is needed. | Conditional fix wired as N30 (colour-singlet channel, PR #11362) |
| Bean **qou-q377** (hypercharge second invariant), `docs/audits/2026-08-02-hypercharge-second-invariant-milnor.md`, Lean `StandardModel/SecondCrossingInvariant.lean` | Hypercharge needs a second invariant independent of writhe; Milnor μ̄₁₂₃ selected. | Separation proved, normalisation open |
| `docs/audits/2026-12-04-bring-su2-weyl-deformation-duality.md` | Bring ↔ SU(2) via W(A₄) = S₅, McKay ℤ/5 ⊂ SU(2); Haar is KMS not tracial (R12). | Dec 4, Derived + Readings |

This note reads the question as: **list the algebraic invariants available beyond the one mass
trace, derive what each one can and cannot see, and say what each would compute physically.**
No measured values are used anywhere below.

## 2. The structural fact that governs everything

On H_n(q) (generic q, semisimple) the traces form a vector space with basis the irreducible
characters χ_λ, λ ⊢ n (dimension p(n)). The Markov (Ocneanu) trace is one point in it:

  tr_M = Σ_λ w_λ(z) χ_λ, with w_λ the Ocneanu weights (quantum dimensions up to normalisation).

So "mass = trace" keeps one weighted sum and throws away the rest of the vector (χ_λ(β))_λ.
Every candidate below is either (a) another vector in that space, (b) a non-linear function of the
block images ρ_λ(β), or (c) data the trace forgets by construction (strand count, framing,
presentation).

**Derived no-go (checked by computation, `probes/invariants_beyond_mass/h3_block_characters.py`).** In B₃ the electron
σ₁σ₂σ₁ is conjugate to σ₁²σ₂, the Markov stabilisation of the meson σ₁². All three block
characters agree:

| word in H₃ | χ_(3) | χ_(1,1,1) | χ_(2,1) |
|---|---|---|---|
| electron σ₁σ₂σ₁ | q³ | −q⁻³ | 0 |
| stabilised meson σ₁²σ₂ | q³ | −q⁻³ | 0 |

So **no conjugation invariant at fixed strand count separates them**, not just no link invariant.
Any separating invariant must read the strand count n (the tower level), the framing, or a
normal form. This sharpens the qou-wp3y statement: the extra invariant cannot be "another trace on
H₃", it must be a datum of the tower H₂ ⊂ H₃.

## 3. Candidate invariants and what each computes

| # | Invariant | Algebraic definition | What it can see | Physical reading (proposal, not adopted) |
|---|---|---|---|---|
| I1 | Block characters χ_λ(β) | trace of ρ_λ(β) on each Hecke irrep | full cocenter class of β in H_n | channel content: how much of the state lives in each symmetry channel. N30's colour-singlet rule is exactly "keep the λ = (1ⁿ) (antisymmetric) block". |
| I2 | Block determinants det ρ_λ(β) | 1-dim characters of B_n | **only the writhe w(β)**: det_λ(β) = (q^{m₊}(−q⁻¹)^{m₋})^{w}, m₊ − m₋ = χ^λ_{S_n}(transposition) | an additive U(1) charge (writhe). Derived: determinants add nothing beyond writhe. For λ = (2,1): det = (−1)^w, a parity bit. |
| I3 | Higher power traces χ_λ(β^k), k ≥ 1 | Newton sums of the eigenvalues of ρ_λ(β) | the spectrum of the transfer operator in each block | excitation spectrum of the bound state per channel; mass is the dimension-weighted k = 1 term. Example: V₀ = σ₁σ₂⁻¹ gives 4₁ = V₀², Borromean V₀³, 8₁₈ = V₀⁴ as power traces; on (2,1), det V₀ = 1 and tr V₀^k = Chebyshev in tr V₀ = ±(q² − 1 + q⁻²). |
| I4 | Quantum Casimir of U_q(sl₂) | central C, eigenvalue on V_N proportional to q^{N+1} + q^{−N−1} | the spin decomposition of V^{⊗n} under the closure | spin / angular momentum content; the ribbon twist θ_N is its exponentiated form, so it is the framing-dependent part that def:mass-identity divides out. |
| I5 | Quantum dimensions [N+1]_q and Ocneanu weights w_λ | trace of the identity per block | multiplicity of each channel | degeneracy / statistical weight of a channel; these are the weights that combine I1 into the mass trace. |
| I6 | Unnormalised (level-reading) trace | Tr over V^{⊗n} without the Markov normalisation | **strand count n** (gains a factor per stabilisation) | the tower level, so lepton number read from the strand slot. This is the only family here that separates meson from electron without a colour label (matches the "L on module/strand slot" research path, kept open by Carl). |
| I7 | Milnor μ̄₁₂₃ | degree-2 link-homotopy invariant | triple linking, independent of pairwise linking | hypercharge's second invariant (qou-q377, already in corpus). Zero on 2-component links, so it cannot help meson vs electron. |
| I8 | Haar–KMS modular data on O_q(SU(2)) | h(ab) = h(b ν(a)), ν(α) = q²α | weights of the torus action (the modular spectrum q^{2k}) | ordering / "temperature" of the observable; the twist by which the Frobenius pairing fails to be symmetric (Dec 4 duality doc R12). The averaging step (Hecke class sum / Ocneanu / Haar–KMS) is owned by the mass-tower thread. |
| I9 | S₅ Lefschetz numbers on Bring | tr(g on H⁰(Ω)) = χ_{std⊗sgn}(g); fixed points = 2 − 2χ(g) | fixed-point count of each symmetry | number of configurations left fixed by each symmetry: a selection-rule count. Values below. |
| I10 | Arithmetic invariants of Bring | Jac(Bring) ~ E⁴; j(E), conductor (corpus: 50) | the isogeny class of the colour curve | closed Dec 5 (§15): Jac(Bring) is ℚ-isogenous to (50a)⁴, and 50a1 is the corpus colour curve. |

### I9 values (derived by hand from the character table, cross-checked with Riemann–Hurwitz)

std⊗sgn on the seven S₅ classes, and the number of fixed points of g on Bring:

| class | e | (12) | (12)(34) | (123) | (123)(45) | (1234) | (12345) |
|---|---|---|---|---|---|---|---|
| χ_{std⊗sgn} | 4 | −2 | 0 | 1 | 1 | 0 | −1 |
| fixed points 2 − 2χ | (χ = −6) | 6 | 2 | 0 | 0 | 2 | 4 |

Check against the (2,4,5) orbit sizes 60, 30, 24: each of the 10 transpositions fixes 60/10 = 6
points; each of the 15 C₄'s fixes 30/15 = 2 points, and (12)(34) lies in exactly one C₄, so 2; each
of the 6 C₅'s fixes 24/6 = 4 points; elements of order 3 and 6 fix nothing. All agree.

## 4. What this says

1. Everything a trace can say is the vector (χ_λ(β))_λ (I1); mass keeps one weighted sum of it.
   The colour-singlet rule N30 is already "use a different vector in that space".
2. Determinants (I2) look new but read only writhe. Derived, so they can be dropped as candidates.
3. Spectral data (I3) is the honest "more than the trace" at fixed n: it is the transfer-operator
   spectrum per channel, and it already organises the 4₁ / Borromean / 8₁₈ family.
4. The meson/electron split cannot come from any of I1–I5 or I7 (Section 2 no-go). It needs I6
   (strand count) or a channel label (N30). That choice is a core-definition change and stays Carl's.
5. Bring's symmetry invariants (I9) are exact integers; they would enter as selection-rule counts,
   not as masses.

## 5. Lean (each has a plain-language equivalent)

File: `folio/quantum-observable-universe/lean/QOU/MassTheory/InvariantsBeyondMassTrace.lean`,
sorry-free, axioms `[propext, Classical.choice, Quot.sound]`; L3 by `decide +kernel` over `S₅`.
L3 compares Macbeath's fixed-point count for the generating vector `((0 1), y, (0 1 2 3 4))` with
`2 − 2χ_{std⊗sgn}`.


- L1: "The determinant of any Hecke irrep on a braid depends only on the writhe." (I2)
- L2: "σ₁σ₂σ₁ and σ₁²σ₂ have equal characters in every irrep of H₃." (Section 2 no-go)
- L3: "Each S₅ element fixes 2 − 2χ_{std⊗sgn}(g) points of Bring's curve", with the table above. (I9)
- L4: "The annular classes of the meson and the electron are different." (Section 6)

## 6. The separating invariant: the annular (solid-torus) class

Section 2 shows no conjugation invariant at fixed strand count separates the electron from the
stabilised meson. What does separate them, without changing anything else, is the closure of the
braid **in the solid torus around the braid axis**, not in the plane.

**Derivation.** The HOMFLY skein of the annulus is the polynomial ring on the core curves `A_m`
(the closure of `σ₁⋯σ_{m−1}`, winding `m` times around the axis) (Turaev, Conway module of the solid torus; Aiston–Morton 1997, held in `library/hecidem`; Hadji–Morton 2009 for the full skein).
With the skein relation `σ² = hσ + 1`:

- meson `σ₁²` (2 strands) `= 1 + hσ₁`, annular class `A₁² + h A₂`;
- electron `σ₁σ₂σ₁ ∼ σ₁²σ₂ = σ₂ + hσ₁σ₂` (3 strands), annular class `A₁A₂ + h A₃`.

These are different polynomials (Lean L4). At `h = 0` they are the power sums of the cycle types,
`p₁²` and `p₁p₂`: the meson's two components each wind once around the axis, the electron's wind
twice and once. The planar evaluation (the Markov trace, so the mass) collapses the annulus onto the
plane. In Ocneanu normalisation (`E_n(x) = δ^{n−1} tr(x)`) it gives meson `δ(1 + hz)` and electron
`δ²z(1 + hz)`, equal up to one positive-kink factor `δz`, which is exactly what the framing
correction in `def:mass-identity` removes.

**What it unifies.** The annular class in degree `n` has the basis `Q_λ` (closures of the Hecke
idempotents, `λ ⊢ n`). Its coordinates are the block characters χ_λ (I1); its degree is the strand
count (I6); its `h = 0` shadow is the axis winding (the third separator in
`MesonElectronSeparatingInvariants.lean`); and N30's colour-singlet rule reads one coordinate of it
(`λ = (1ⁿ)`). The mass is its planar shadow. So the three separating options listed in qou-wp3y
(strand count, writhe/framing, winding) and the colour route N30 are all projections of one invariant.

**Physical reading (proposal, not adopted).** The braid axis is the closure direction (the
cyclic time / fibre direction of the closure). The annular class records how the particle's
worldlines wind around it: total winding = tower level (lepton-number reading), winding
partition = how the components share it, χ_λ = channel content. Mass forgets the axis.

**Status.** Derived (skein reduction cited, inequality in Lean). Using the annular class as the
labelled observable beside `def:mass-identity` is a core-definition choice, so it is Carl's call.

## 7. Owner ruling (2026-12-04 20:22Z)

Carl tapped *"Named conditional beside mass"*. Applied: block `def:annular-particle-label`
(`folio/quantum-observable-universe/mass-endomorphism/annular-particle-label.md`), named choice
N31 (register 21 → 22 active, ratchet baseline admitted on the card), Lean conjecture class
`AnnularParticleLabel` (no instance) with `meson_label_ne_electron_label` and the planar-shadow
theorem `planarEval_electron_eq_kink_mul_meson`. `def:mass-identity` and q₀ are unchanged; no
scored row uses the label yet.

## 8. Annular labels across the particle table (2026-12-04, after N31)

Probe: `probes/invariants_beyond_mass/annular_labels.py`. The closure map factors through the
cocenter of `H_n`, whose basis is the minimal-length class representatives (Geck–Pfeiffer):
`1, σ₁ ↦ A₁², A₂` for `n = 2` and `1, σ₁, σ₁σ₂ ↦ A₁³, A₁A₂, A₃` for `n = 3`. The probe solves for
the coordinates from the block characters. Skein relation `σ² = hσ + 1`. Words as in the corpus
(N5, N12, N26, N3).

| word (strands) | annular label | planar shadow (`A_m ↦ δ^m z^{m−1}`) |
|---|---|---|
| meson `σ₀²` (2) | `A₁² + hA₂` | `δ²(1 + hz)` |
| electron `σ₀σ₁σ₀` (3) | `A₁A₂ + hA₃` | `δ³z(1 + hz)` |
| `W = T(2,4)`, `σ₀⁴` (2) | `(1 + h²)A₁² + (h³ + 2h)A₂` | `δ²P₄` |
| muon `σ₀⁴σ₁⁻¹` (3) | `−(h³ + h)A₁³ + (1 − h² − h⁴)A₁A₂ + (h³ + 2h)A₃` | `δ³(z − h)P₄` |
| `Z = T(2,6)`, `σ₀⁶` (2) | `(1 + 3h² + h⁴)A₁² + (3h + 4h³ + h⁵)A₂` | `δ²P₆` |
| tau `σ₀⁶σ₁⁻¹` (3) | `−(h + 3h³ + h⁵)A₁³ + (1 − 3h⁴ − h⁶)A₁A₂ + (3h + 4h³ + h⁵)A₃` | `δ³(z − h)P₆` |
| proton `(σ₀σ₁⁻¹)³` (3) | `(1 − h⁴)A₁³ − h⁵A₁A₂ + h⁴A₃` | `δ³(1 − h⁴ − h⁵z + h⁴z²)` |
| `4₁ = (σ₀σ₁⁻¹)²` (3) | `h²A₁³ + (h³ − h)A₁A₂ + (1 − h²)A₃` | `δ³(z² − hz + h² + h³z − h²z²)` |

Here `P₄ = 1 + h² + 2hz + h³z` and `P₆ = 1 + 3h² + h⁴ + 3hz + 4h³z + h⁵z`.

**Results.**

1. **The label separates all three same-link pairs.** These are meson/electron, `W`/muon and
   `Z`/tau. In each pair the two words differ in strand count, so the labels lie in different
   degrees. The planar shadows differ by exactly one kink: `δz` (positive) for the electron, `δ(z − h)` (negative) for the muon and tau.
   The framing correction removes the kink, so the masses agree. This is the general mechanism, not
   only the electron case.
2. **The `h = 0` shadow is the cycle type** (Lean L6, `decide`). All three charged leptons have
   `A₁A₂` (one component winding twice, one once). The proton has `A₁³` (three components each
   winding once). `4₁` has `A₃` (one component winding three times). The two-strand words have
   `A₁²`. *Reading (not adopted):* on the corpus words, the winding pattern sorts baryons (1,1,1),
   charged leptons (2,1), two-strand mesons and gauge bosons (1,1), and the `4₁` Higgs candidate (3).
   This describes the chosen words (N3, N5, N12, N26); it is not derived physics.
3. **The label is determined by the block characters** for `q` not a primitive 3rd, 4th or 6th root
   of unity (Lean L5: `det = (q² + 1)(q⁴ + q² + 1)/q³`). At those roots, `[2]_q` or `[3]_q` vanishes
   and the label carries more than the characters.

## 9. The meson as quark + antiquark: the mixed-orientation skein

N30's labelled mass already reads the antiquark strand as the dual `W̄`. In the
Reshetikhin–Turaev calculus, a strand labelled `W̄` pointing up is the same as a strand labelled
`W` pointing down. This section reads the antiquark strand of the meson `σ₀²` that way, as the
**reversed** strand, and asks what follows.

**Mixed skein.** Use the full HOMFLY skein of the annulus (Hadji–Morton 2009), which is graded by
the bidegree `(a, b)` = (up strands, down strands). Write `x` for the framing factor of a positive
kink. Planar normalisation gives `x = δz`, `x⁻¹ = δ(z − h)`, consistent with `δ = (x − x⁻¹)/h`.

Between oppositely oriented strands the geometric crossing `σ` is an oriented *negative* crossing.
So the skein relation reads `σ⁻¹ − σ = h e`, where `e` is the turnback. That gives
`σ² = 1 − h σe = 1 − h x⁻¹ e`. The closure of `1` is `A₁Ā₁`, one core curve in each direction. The
closure of `e` is an inessential loop, `δ`. So

  label(q q̄ meson) = `A₁Ā₁ − h δ x⁻¹`, in bidegree (1,1);
  planar shadow = `δ²(1 + h² − hz)`.

That planar value is exactly the shadow of the mirror word `σ₀⁻²` (section 8's probe). It agrees
with **L7**: reversing one strand negates both crossing signs, so the closure is the negative Hopf
link, `lk = −1`.

**Consequences.**

1. **L9 (Lean).** With the antiquark strand reversed, `def:mass-identity` gives `π⁺ = σ₀²`
   the mass `q⁶ · m(e)`, that is `(q²+1)(q⁴+1)` against the electron's `(q²+1)(q⁴+1)/q⁶`.
   **Correction (same day):** the reading swaps the chiralities rather than removing the
   coincidence. Reversing the antiquark strand of `π⁻ = σ₀⁻²` turns its closure into the
   *positive* Hopf link, so `π⁻` then has the electron's mass. Under either reading, one of the
   two pions has the electron's mass. The annular label (N31) separates both pions from the
   electron.
2. **The electron and the meson have different bidegrees,** `(3,0)` against `(1,1)`, so their
   annular labels differ for this reason as well.
3. **L8 (Lean), triality.** The centre `ω` of `SU(3)` acts on bidegree `(a,b)` by `ω^{a−b}`. A
   colour singlet can exist only when `3 ∣ a − b`. Baryons `(3,0)` and mesons `(1,1)` qualify;
   single quarks `(1,0)` and diquarks `(2,0)` do not. So N30's singlet coordinate exists exactly on
   triality-zero bidegrees. This extends the section-6 statement (baryons only) to mesons.

**Tension with the corpus.** N9 says "reversing every crossing gives the antiparticle", which is
mirror reflection. N30 reads the antiquark colour label as the dual, which is orientation reversal.
For the meson, these two readings give different masses: the reversed-strand reading gives `q⁶ m(e)`.
Which reading the meson's weak part uses is a named-choice question (N9/N26), so it is Carl's call.
Nothing here changes a definition.

**Owner ruling (21:32Z).** *"Record both, adopt none."* N9 and N26 are unchanged. The mirror
reading and the reversed-strand reading are both recorded here, with Lean L7–L9.

## 10. Antiparticles: crossing reversal acts on the mass as `q ↦ q⁻¹`

Probe: `probes/invariants_beyond_mass/mirror_bar.py`. Lean: L10 (`mass3_mirror`, `mass3_electron`).

**Result (Lean L10).** On the `(2,1)` block, `ρ(σ)⁻¹` at `q` equals `ρ(σ)` at `q⁻¹`, on the nose
(`s1m_mul_inv`, `s2m_mul_inv`). The convention-D weights `y₃, y₂₁` are invariant under
`q ↦ q⁻¹`, and crossing reversal negates the writhe. So for **every** three-strand word,

  m(β̄)(q) = m(β)(q⁻¹),

where `β̄` is the corpus antiparticle (`def:antiparticle`, every crossing reversed). The two-strand
formula behaves the same way for every `w` (probe).

| word | m(β) | m(β̄) = m(β)(q⁻¹) | ratio |
|---|---|---|---|
| electron | `(q²+1)(q⁴+1)/q⁶` | `(q²+1)(q⁴+1)` | `q⁶` |
| muon | `(q²+1)(q⁸+q⁴−q²+1)/q¹²` | `q²(q²+1)(q⁸−q⁶+q⁴+1)` | not a power of `q` |
| tau | `(q²+1)(q⁴+1)(q⁸−q²+1)/q¹⁸` | `q⁴(q²+1)(q⁴+1)(q⁸−q⁶+1)` | not a power of `q` |
| proton `(σ₀σ₁⁻¹)³` | `−(q²+1)(q¹²−3q¹⁰+2q⁸−4q⁶+2q⁴−3q²+1)/q⁷` | same | 1 |
| `4₁` | `(q²+1)(q⁸−q⁶+q⁴−q²+1)/q⁵` | same | 1 |

**Consequences.**

1. At any real `q ≠ ±1`, the current definition gives every charged lepton a different mass from
   its antilepton. For the muon and the tau the difference is not even a unit. The proton and
   `4₁` words are their own mirrors up to conjugation, so their masses are equal.
2. The corpus already assumes the masses are equal: pair creation is written `2m_e`
   (`time-reversal-energy-barrier`), and the CPT theorem of relativistic QFT requires it. The
   current readout contradicts that.
3. The corpus also reads crossing reversal as time reversal (`def:positron-knot`, Feynman–
   Stueckelberg). L10 says time reversal on the word is the same as `q ↦ q⁻¹` on the value.
   **Readout option (not adopted):** read an antiparticle at `q⁻¹`, i.e.
   `m_obs(β̄) := m(β̄)(q⁻¹) = m(β)(q)`. Then particle and antiparticle masses are equal by L10, no
   matter value moves, and q₀ is unchanged. This changes how masses are read, so it is Carl's call.

**Owner ruling (21:54Z).** *"Yes, antiparticles read at 1/q."* Applied as named choice N32: block
`def:antiparticle-mass-readout`, Lean class `AntiparticleReadout` (no instance), and the theorem
`antiparticle_mass_eq` (given N32, `m_obs(β̄) = m_obs(β)` for every matter word). Register 22 → 23
active.

**Follow-up (23:10Z).**

- **L9′ (`mass2_mirror`).** On two strands, `m(σ₁^{−w})(q) = m(σ₁^w)(q⁻¹)` for every integer `w`.
  So N32 covers the two-strand words as well: the pions `σ₀^{±2}`, `W = σ₀⁴` and `Z = σ₀⁶`.
- **Scored rows.** `ACCURACY.md` has no row that scores an antiparticle mass. Its "mirror" rows are
  isospin mirror nuclei, not crossing reversal. The production pion is the half-`4₁` word
  (`unified_meson_mass_formula.py`), not `σ₀^{±2}`. So no row changes status under N32.
- **Corpus precedent.** `computations/bar_involution.py` already names the Kazhdan–Lusztig bar
  involution (`q ↦ q⁻¹`, `T_w ↦ T_{w⁻¹}⁻¹`) as charge conjugation. N32 is that involution applied to
  the readout, and L10 / L9′ are its proof on the mass.

## 11. Spin channels of the mass (Casimir split, candidate I4)

Probe: `probes/invariants_beyond_mass/spin_channels.py`. Lean: L11 (`mass3_spin_split`).

For three strands, `V^{⊗3} = V_{3/2} ⊕ 2V_{1/2}` (Casimir eigenspaces). The convention-D weights are
quantum dimensions: `y₃ = [4]/[2]³` and `y₂₁ = [2]/[2]³`. So the mass is the quantum trace split by
spin:

  m(β) = [4] q^{−w} + [2] q^{−2w} χ₍₂,₁₎(β),

where the first term is the spin-3/2 part and the second is the spin-1/2 part.

The spin-3/2 block is one-dimensional, so by L1 it reads only the writhe `w`. Every other piece of
braid data sits in the spin-1/2 channel.

| word (writhe) | spin-3/2 part | spin-1/2 part |
|---|---|---|
| electron (3) | `(q²+1)(q⁴+1)/q⁶` (all of `m_e`) | `0` |
| muon (3) | `(q²+1)(q⁴+1)/q⁶` (equal to `m_e`) | `−(q²−1)(q²+1)(q⁴+q²+1)(q⁴−q²+1)/q¹²` |
| tau (5) | `(q²+1)(q⁴+1)/q⁸` | `−(q²−1)(q²+1)(q⁴+1)(q⁸+1)/q¹⁸` |
| proton (0) | `(q²+1)(q⁴+1)/q³` | `−(q²+1)(q⁴−q²+1)(q⁸−2q⁶−2q²+1)/q⁷` |
| `4₁` (0) | `(q²+1)(q⁴+1)/q³` | `(q²+1)(q⁸−2q⁶+q⁴−2q²+1)/q⁵` |

**Reading (not adopted).**

- The electron's whole mass sits in the spin-3/2 channel. Its spin-1/2 character is 0 (section 2).
- The electron and the muon have the same writhe, so they have the same spin-3/2 part. The muon
  differs from the electron only through the spin-1/2 channel. For `q > 1` that part is negative,
  so under the raw `def:mass-identity` the muon word `σ₀⁴σ₁⁻¹` comes out *lighter* than the
  electron for every `q > 1`. The production mass tower uses other readings, so this is a
  statement about the raw definition only. (`MassReadingForced` records the older ladder word
  `σ₁²σ₂⁻¹`, which had exactly the electron's mass.) The split puts the whole difference in one
  channel.
- So the Casimir split is the invariant that says *where* a generation's mass difference lives:
  in the spin-1/2 (`(2,1)`) channel. The spin-3/2 channel only counts crossings.

## 12. Lead 3: the generation order holds in the energy chart at every q ≥ 1

Lean: `QOU/MassTheory/GenerationOrderEnergyChart.lean` (`U_generation_order`, sorry-free).

Under the raw mass, the muon word comes out lighter than the electron (§11). But the corpus's
energy chart `U = −q ∂_q log m` ([energy-scale bridge], `U(1) = 3·lk`) puts them in the right
order, and this now holds at **every** `q ≥ 1`, not only at `q = 1`:

  U(e) < U(μ) < U(τ) for all q ≥ 1.

| q | U(e) | U(μ) | U(τ) |
|---|---|---|---|
| 1 | 3 | 6 | 9 |
| 2 | 0.635 | 2.578 | 4.572 |
| → ∞ | 0 | 2 | 4 |

The proof writes `U(μ) − U(e) = 2(q²+1)² N₁/(P_e P_μ)`, with
`N₁ = q¹² + 2q⁸ − 4q⁶ + 6q⁴ − 2q² + 3`, and `U(τ) − U(μ) = 2(q²+1)² N₂/(P_μ P_τ)`. Then it shows
that `N₁`, `N₂` and every `P` have only positive coefficients in `t = q − 1`.

**Reading (not adopted).** The mass and its log-derivative order the generations oppositely for
`q > 1`. The ordering signal sits in the scale exponent, not in the value. That is consistent with
§11: the spin-1/2 channel lowers the value but steepens the dependence on q. Which of the two is
"the mass" is the existing chart question (energy-scale bridge, U-1 = m_e/f). This result
says only that the energy chart orders e < μ < τ everywhere. Whether the observed mass is read in
this chart is Carl's call.

## 13. Lead 5: triality as a weight statement (Lean L8′)

L8 proved the centre form: if `ω` acts by `ω^{a−b}` and fixes a nonzero vector, then `3 ∣ a − b`.
L8′ proves it at the level of weights, with no centre and no roots of unity. Take `sl₃` weights in
`ℤ³/(1,1,1)ℤ` and let triality be the coordinate sum mod 3. Then **every** weight of
`W^{⊗a} ⊗ W̄^{⊗b}` has triality `a − b` (`triality_tensorWeight`). A colour singlet has weight 0, so
it needs `a ≡ b (mod 3)` (`singlet_weight_needs`).

- Allowed: mesons (1,1), baryons (3,0), tetraquarks (2,2), pentaquarks (4,1).
- Excluded: single quarks (1,0), diquarks (2,0).

That is the algebraic content of colour confinement. The existence direction (an invariant exists
when `3 ∣ a − b`, built from `ε` tensors and pairings) is classical and cited, not formalised.

**Link to N30 and N31.** N30 reads a hadron's colour factor on its singlet channel. L8′ says that
channel exists only at triality zero. In the mixed annular skein, the bidegree `(a,b)` of the N31
label fixes the triality, so triality is a coordinate of the label.

## 14. Lead 2: four strands (H₄ blocks, labels, spin split)

Probe: `probes/invariants_beyond_mass/h4_labels.py`. It builds Hoefsmit seminormal representations of
all five `H₄` blocks and checks the quadratic, braid and commuting relations symbolically. The
cocenter basis is `1, σ₁, σ₁σ₃, σ₁σ₂, σ₁σ₂σ₃`, whose closures are `A₁⁴, A₁²A₂, A₂², A₁A₃, A₄`.
Convention D (rank two) gives weight only to blocks with at most two rows:
`V^{⊗4} = V₂ ⊕ 3V₁ ⊕ 2V₀`, and the mass is
`m = q^{−2w}([5]χ₍₄₎ + [3]χ₍₃,₁₎ + [1]χ₍₂,₂₎)`.

**Checks.**

- **Markov consistency.** The stabilised electron `σ₁σ₂σ₁σ₃^{±1}` has mass `(q²+1)(q⁴+1)/q⁶ = m_e`
  for both signs of stabilisation. This confirms the four-strand weights.
- **The label is determined by the characters** unless `q` is a primitive 3rd, 4th, 6th or 8th
  root of unity. `det = (q²+1)⁴(q⁴+1)(q⁴+q²+1)/q⁸`, so the extra factor `q⁴ + 1` (where `[4]_q = 0`)
  enters at `n = 4`.

**Results.**

| word (4 strands) | spin 2 / spin 1 / spin 0 | annular label |
|---|---|---|
| electron `σ₁σ₂σ₁σ₃` | `[5]q⁻⁴` / `0` / `−q⁻⁸` | `A₁A₃ + hA₄` |
| electron `σ₁σ₂σ₁σ₃⁻¹` | `[5]q⁻²` / `−(q²−1)(q⁴+q²+1)/q⁴` / `−q⁻⁴` | `A₁A₃ + hA₄ − hA₁²A₂ − h²A₁A₃` |
| meson `σ₁²σ₂σ₃` | same as the first electron row (conjugate) | `A₁A₃ + hA₄` |
| `T(2,8)` stabilised `σ₁⁸σ₂σ₃` | see probe | `(1+6h²+5h⁴+h⁶)A₁A₃ + (4h+10h³+6h⁵+h⁷)A₄` |

1. **The spin split depends on the level.** At `n = 3` the electron is pure spin-3/2. Stabilised
   to `n = 4`, it becomes spin 2 plus a negative spin-0 part, with the same total. So the spin
   split, like the annular label, reads the strand count. It is a level invariant, not a link
   invariant.
2. **The label depends on the sign of the stabilisation.** The positive and negative stabilisations
   of the electron have the same mass but different labels. So N31 is a function of the *chosen
   word*: it needs the corpus words (N5, N26, N12), including their strand count and stabilisation
   signs, to be fixed, as they are. This caveat belongs in the N31 block.

## 15. Lead 7: Jac(Bring) ~ (50a)⁴, so each strand carries the colour curve (Lean L12)

Point counts of the ℙ⁴ model (Σxᵢ = Σxᵢ² = Σxᵢ³ = 0) over 𝔽_p give
p + 1 − #B(𝔽_p) = 4·a_p(50a1) at all 43 primes 7 ≤ p < 200 (probe
`probes/invariants_beyond_mass/bring_50a1_point_counts.py`; 50b1, the √5-twist, fails at p = 7).
The isogeny itself is a theorem: Braden–Disney-Hogg, *Bring's curve: old and new*
(arXiv:2208.13692, already in `library/arxiv-2208.13692v1`), Prop. "JB Q-isogeny class": the
quotient B/A₄ is in class 50a and Jac(B) ~_ℚ (50a)⁴. Lean L12 checks the counts at p = 7
(no points) and p = 11 (24 points) against a₇ = 2, a₁₁ = −3, by `decide +kernel`.

Reading. The corpus already identifies the colour cubic with 50a1 (`color-elliptic.md`, Lean
`ColourCubicIso50a1`) and the strand differentials with pullbacks from the elliptic quotients
B/Alt(i) (`strands-are-bring-elliptic-quotients.md`). So the strand curve and the colour curve are
ℚ-isogenous: every strand charge lives on the colour curve, up to isogeny. This is an arithmetic
identity, not a prediction; no number enters any proof.

## 16. Lead 1: the transfer spectrum at three strands is fixed by mass and writhe (Lean L13)

On the (2,1) block each word acts with determinant (−1)^length = (−1)^writhe, so its eigenvalues
are the roots of x² − χx + (−1)^w. Cayley–Hamilton gives
χ(β^{k+2}) = χ(β)·χ(β^{k+1}) − (−1)^w·χ(β^k) (`block_trace_tower`). With the spin split (L11),
χ(β) is a function of m(β) and w, so the whole iterate tower m(βᵏ) is a function of (m(β), w(β)).
Derived negative: at three strands the transfer spectrum carries no information beyond mass and
writhe. New information needs n ≥ 4 (two or more two-dimensional-or-larger blocks).

## 17. Lead 4: S₅ selection rules for one strand-charge quantum

Mostly already in the corpus (`bring-harmonic-types.md`: quotient genera and the 19 × 7 table).
New here (probe `s5_strand_charge_selection.py`, character theory only):

- Emitting or absorbing one strand-charge quantum H⁰(K) = [2,1³] takes a channel ρ to the
  constituents of ρ ⊗ [2,1³]. From the trivial channel only [2,1³] is reachable; from sgn only
  [4,1]; [5] → [5] and [5] → [1⁵] are forbidden.
- Sym² H⁰(K) = [5] + [4,1] + [3,2]; Λ² H⁰(K) = [3,1²]. By Max Noether the kernel of
  Sym² H⁰(K) → H⁰(K²) is the one invariant quadric Σxᵢ² = 0, so
  H⁰(K²) = [4,1] + [3,2] (dimension 9 = 3g − 3) has no S₅-invariant.
- Reading: the S₅-symmetric aether has no symmetric deformation (its quadratic differentials
  have no invariant), so Bring's shape carries no free continuous parameter. This agrees with the
  (2,4,5) triangle orbifold having no moduli.

## 18. Lead 6: no scored row can read the N31 label yet

The label separates same-mass pairs (meson/electron, W/μ, Z/τ), but no scorecard row reads a
mass the label would change: the charged pion is calibration input 3, and m_K/m_π is a Selected
row whose channel premise (V₂ ⊠ Sym² W₃*) is not derived from meson braid words. Under the
conditional-promotion rule (improves compute and is more faithful) there is nothing to wire, so
no conj block or CONJECTURES entry was added. Open path: derive the m_K/m_π channel premise from
the annular labels of the two meson words.
