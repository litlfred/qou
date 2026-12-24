# N26 invariant rework: sorting the 66 word-dependent blocks

Owner, 2026-12-13 19:14Z: word-dependent quantities are *"computing in wrong place"*; card: *"Invariant rework first, then naming"*. Owner 2026-12-14 10:08Z: *"Go"*. Inventory: groups B, C, D of [`2026-12-13-n26-conjugacy-class-restatement.md`](2026-12-13-n26-conjugacy-class-restatement.md) (66 blocks).

## What counts as invariant here

N26 is stated on conjugacy classes in `B_n`. So a quantity is in the right place when it is a function of the class.

- **Invariant on the class:** the writhe `p − m`, the braid index `n`, the closure link and its invariants, every Markov trace, the Hecke characters `χ_λ`, and the crossing energy `𝔈 = (p − m) cosh λ + d(β) sinh λ`, where `d` is the HOMFLY degree plus `n − 1`. The last one is MFW-sharp on positive and homogeneous words (Lean: `MFWBraidedTraceDegree`, `MFWHomogeneousColumns`, `MFWOcneanuInstance`).
- **On a homogeneous word (each `σ_i` with one sign only) the letter count `p + m` equals the trace degree `d(β)`** (MFW equality, Cromwell; Lean `MFWHomogeneousColumns`), so it is a class invariant. Every particle word in use is homogeneous: `σ₀σ₁σ₀`, `σ₀^k`, the muon word `σ₀⁴σ₁⁻¹` (`d = 5`, writhe 3) and the tau word `σ₀²σ₁⁻¹σ₀σ₁⁻¹` (`d = 5`, writhe 1). `def:crossing-energy` already says this. Counts quoted for these words are already class quantities.
- **Not invariant:**
  - a coefficient of a Hecke element on one standard basis element `T_w`, and sums of such coefficients (the `net`). These are well defined for the element, because the `T_w` basis is canonical (Matsumoto), but they change under conjugation. They are not class functions.
  - splitting a word's letters among products, for example the β-decay "3 + 0 + 7" split of the ten crossings of `T(3,5)`;
  - building a word letter by letter (the γγ construction).

The level words `e_n = σ₀σ₁σ₀σ₂⋯σ_n` all close to the Hopf link. Their braid index `n + 1` and writhe `n + 2` are class invariants but not link invariants. Under the class reading the shell–writhe correspondence survives.

## The three themes

| Theme | What depends on the word | Blocks | Proposed handling |
|---|---|---|---|
| 1. Counts on homogeneous words | "3 positive crossings", `n_c = 3`, `q^ℓ` domain weight, `3q` crossing energy | about 25 | **Already invariant** (`d = p + m`). No edit needed, except where a block still states a superseded crossing-energy formula (for example `E_× = q + q⁻¹` in `introduction/chapter-overview.md`). |
| 2. Basis coefficients | `c_{e⁻}`, `net(𝔑)`, "electron channel" of nucleon and atom normal forms, the γγ lepton channel `φ₀₁ψ₀ + φ₁ψ₀₁` | about 16 | Owner card: character channels `y_λ χ_λ`, or label the coefficients as basis bookkeeping |
| 3. Letter splits and generation counts | β-decay "3 + 0 + 7"; the generation index `n = 3, 5, 7` (read in the two-strand tower `T(2,2k+1)`, not from the three-strand words, whose `d` values are 3, 5, 5); the γγ letter-by-letter build | about 12 | Later owner card, after theme 2 |

The rest of the 66 (about 13) only name the word, for example in mirror and palindrome statements. They belong to the naming sweep, not to the rework.

The theme counts are a keyword sort (script in the session log). Each block is read again before it is edited.

## Theme 2: character channels (owner ruling 2026-12-14, option A)

### Preregistration, and a process slip

The probe is `computations/probes/n26_character_channels_probe.py`; its
output is `n26_character_channels_probe.out.json`. This section was written
**after** the probe's first run, so the probe was not preregistered in the
strict sense. Its checks are exact identities (listed below) with no
threshold or option that a run could tune, and no number below was chosen by
looking at a result. The slip is recorded here rather than hidden.

Exact checks, all asserted in the probe:

1. The 2-dimensional representation satisfies the Hecke relation
   `T² = (q − q⁻¹)T + 1` and the braid relation, over `ℚ(q)`.
2. At convention D, `z_D = q³/(q²+1)`, the three trace conditions
   `tr(1) = 1`, `tr(σ₀) = z`, `tr(σ₀σ₁) = z²` give
   `y_(3) = (q⁴+1)/(q²+1)²`, `y_(21) = q²/(q²+1)²`, `y_(111) = 0`.
3. The same weights give `tr(σ₀σ₁σ₀) = h z² + z`, the corpus value.
4. For every element, `Σ_λ y_λ χ_λ(N)` equals the basis-weighted
   `Σ_w c_w tr(T_w)` exactly.

Inputs: the coefficient vectors displayed in the content blocks (three
decimals, read as exact rationals), and the two nucleon vectors in
`confinement-operator-selection.witness.json` (written by a float64
producer, so about 16 digits at best). Values are evaluated at the
proton-pinned `q₀` from `qou_substrate` with mpmath. No float64.

### Two structural facts

- **The coefficient on `e⁻ = T_{s₀s₁s₀}` never reaches the two-dimensional
  channel**, because `χ_(21)(σ₀σ₁σ₀) = 0`. It enters `χ_(3)` as `q³ c` and
  `χ_(111)` as `−q⁻³ c`, and the second is killed by `y_(111) = 0`.
  So "the electron channel" of a normal form is not a block of the
  class-function split; it is one input to the trivial character.
- **`net` is the trivial character at the classical point:**
  `net = Σ_w c_w = χ_(3)(N)|_{q=1}`. It is a class function only at `q = 1`.
  At `q₀` the invariant replacing it is `χ_(3)(N)`, or the weighted
  channel `y_(3) χ_(3)(N)`.

### Results at q₀ (three significant figures)

| element | χ_(3) | χ_(21) | χ_(111) | y_(3)χ_(3) | y_(21)χ_(21) | tr_M | old net | old c_e⁻ |
|---|---|---|---|---|---|---|---|---|
| hydrogen A(1,0) | 1.70 | 0.0628 | −0.600 | 0.861 | 0.0155 | 0.876 | 1.489 | 0.080 |
| helium-4 N(2,2) | 1.05 | 0.458 | −1.05 | 0.531 | 0.113 | 0.644 | 0.749 | 1.040 |
| helium-4 A(2,2) | 2.42 | 0.149 | −0.456 | 1.22 | 0.0369 | 1.26 | 1.888 | 1.190 |
| lithium-6 | 3.38 | −1.20 | 0.341 | 1.71 | −0.296 | 1.41 | 2.754 | 0.589 |
| proton (block) | 1.12 | −0.0918 | −0.912 | 0.567 | −0.0227 | 0.544 | 0.999 | −0.043 |
| proton (witness) | 1.12 | −0.0920 | −0.911 | 0.567 | −0.0227 | 0.544 | 0.999 | −0.043 |
| neutron (witness) | 0.911 | −0.182 | −1.12 | 0.460 | −0.0450 | 0.415 | 0.811 | −0.044 |

What this changes in the prose:

- **Helium-4 N(2,2).** The block reads the large `e⁻` coefficient (1.040)
  as dominance of the electron channel. In the split, the trivial channel
  carries 82 % of the trace and the two-dimensional channel 18 %; there is
  no separate electron channel to dominate.
- **Proton and neutron are a trivial–sign pair.** To the witness's
  precision, `χ_(3)(n) = −χ_(111)(p)` and `χ_(111)(n) = −χ_(3)(p)`
  (1.12211 and 0.910762 swap). This is an observation on two
  float64-produced vectors, not a proof; whether it comes from the
  involution exchanging the trivial and sign characters is not settled.
- **Neutron `net`.** The content block quotes 0.7976; the witness gives
  0.8108. The two disagree, and `E₀ = Q_β/|Δnet|` in
  `categorical-neutron-properties` depends on which. Under this ruling
  `net` is replaced, so that formula is withdrawn rather than corrected;
  any replacement scale needs its own owner decision.
- **Provenance of the nucleon vectors.** The witness candidates are
  normal forms of `(candidate operator) · Δ₃`, where `Δ₃` is the typed
  quark-crossing element (the "identity" candidate returns `Δ₃` itself).
  The bare nine-crossing proton gives `tr_M = 0.5444`, the value
  `categorical-proton-properties` quotes. The bare neutron gives 0.4153
  against the quoted 0.4083, so the neutron block and the witness come from
  different producer versions.
- **The eleven-crossing nucleons have no linked producer.** Multiplying the
  witness neutron on the left by `L₋ = σ₁σ₀` gives `net = 0.7984` and
  `e⁻ = 1.007`, close to the quoted 0.7976 and "about 1.0" but not equal.
  Multiplying the witness proton by `σ₀²` (the gluon named in
  `hydrogen-derived-nf`) gives `net = 1.21` on either side, not the quoted
  1.0065. So the quoted eleven-crossing proton cannot be rebuilt from what
  is on record, and its character values are not computed here.
- **Helium-4 trace.** `helium4-derived-nf` quotes `tr_M(𝒜(2,2)) = 1.037`;
  the displayed vector gives 1.259 at convention D. The quoted value may come
  from an earlier trace convention; the block's He-3 comparison
  (1.037 against 1.230) rests on it.
- **Wider use of `net`.** The scale `𝔈₀ = Q/|Δnet|` also appears in
  `predicted-spectra/lepton-tower-witness`,
  `predicted-spectra/meson-to-proton-via-borromean` and
  `nuclear-interactions/beta-decay-energy-scale`. The ruling covers them;
  they are the next batch. The paper's scale is `E₀ = m_e/(q₀(q₀−1))`
  (Reading U-1), so withdrawing the `net` ratio does not remove a scale the
  paper depends on.

## Theme 2, full rework: batch 1 (owner card 2026-12-14 10:44Z, "Full rework in characters")

The owner chose to restate every result that uses `net` through $y_\lambda\chi_\lambda$,
proofs included, accepting that numbers and statements may change. Batch 1 is the
neutron–proton family.

- **New Lean, sorry-free, generic `CommRing`:** `QOU/MassTheory/NucleonCharacterChannels.lean`.
  For the single-wrap nucleons $2p$, $2n$ (coefficients over $q, q^{-1}$):
  $\chi_{(2,1)}(n) = \chi_{(2,1)}(p)$;
  $\chi_{(3)}(n-p) = -(h/q)\,\chi_{(3)}(p)$;
  $\chi_{(1,1,1)}(n-p) = hq\,\chi_{(1,1,1)}(p)$;
  the convention-D split $(q^2+1)^2\,\mathrm{tr}_M = (q^4+1)\chi_{(3)} + q^2\chi_{(2,1)}$
  (stated with $z = q^3 w$, $w(q^2+1) = 1$, because $(q^2+1)$ is not a unit in a
  generic ring); and so $\mathrm{tr}_M(n) - \mathrm{tr}_M(p) = -(h/q)\,y_{(3)}\chi_{(3)}(p)$.
  Axioms: propext, Classical.choice, Quot.sound. Certificates for every
  `linear_combination` were computed with sympy `reduced` against the ideal.
- **Consequence for $Q_\beta$:** $Q_\beta = (h/q)\,E_0\,y_{(3)}\chi_{(3)}(p)$, the
  same number as before (only the trivial channel survives the difference).
- **Blocks rewritten:** `prop:deuteron-binding-dressing-proton-net` and its proof
  (new title: the neutron–proton trace difference is the proton's trivial channel
  times $-h/q$; the deuteron magnitude is not claimed); `prop:neutron-qvalue-symbolic`
  (character sentence added; its retired Form A sections went to fsh-guts, 13989894f).
- **Retired to fsh-guts** (`retired-lean/n26-character-channels`):
  `QOU/MassTheory/DeuteronBindingDressing.lean` (no importers; 691a39649), and the
  `BorromeanQuark` net class with its Form A theorems from
  `QOU/Confinement/neutron_qvalue_symbolic.lean` (6e3296b17). The `z_D` statement
  in that file is unchanged and still checks.
- **Ref change:** `def:borromean-quark` pointed at the retired net class. It now points
  at `QOU.Archimedean.BorromeanBaryon` in its sibling file, the structure that holds
  what the definition says (colour tubes and strand orientations).
- **Still open in the family:** the numerical observation that the witness proton and
  neutron form a trivial–sign pair ($\chi_{(3)}(n) = -\chi_{(1,1,1)}(p)$ and the reverse)
  is not proved and is not claimed in any block.

## Batch 2: the silver-ratio null is retired (owner card 2026-12-14 11:00Z, "B: retire the proposition")

- **New Lean** in `NucleonCharacterChannels.lean` (ordered commutative ring, sorry-free):
  `chi3_twoProton` ($\chi_{(3)}(2p) = q^2+1$) and `markov_trace_neutron_eq_proton_iff`: for
  $q > 0$ at convention D, $\mathrm{tr}_M(n) = \mathrm{tr}_M(p)$ iff $q = 1$. So at the silver
  mean $q = 1+\sqrt2$ ($h = 2$) the trace still separates the nucleons; the zero of
  $\Delta(\mathrm{net}) = h(h-2)/2$ there belongs to the coefficient sum, which respects
  $T^2 = hT + 1$ only at $h = 0$.
- **Retired to fsh-guts** (`retired-blocks/nuclear-interactions/2026-12-14`, 84375c9bd and the
  audit note after it): `prop:silver-ratio-beta-decay-null`, its proof and interpretation, the
  block's sibling `.lean`, and `nuclear-interactions/audit/silver-ratio-beta-decay-probe.md`.
  From `QOU/Confinement/silver_ratio_beta_decay_null.lean`: `deltaNet` and the two
  `beta_decay_null_iff_*` theorems (full file copy in `retired-lean/n26-character-channels`).
  The silver polynomial root, Hoefsmit $b^2 = 7/8$, crossing energy and $\hbar_q$ facts stay.
- **Citing blocks:** `c5-involution-leibniz-decomposition` (and its comparison remark) state
  $h = 2$, $\sigma^2 = 2\sigma + 1$ and $b^2 = 7/8$ inline; the comparison remark's wrong line
  $\mathrm{tr}_M(\mathcal B_n - \mathcal B_p) = \mathrm{net}(n) - \mathrm{net}(p)$ is replaced by
  the element difference and the character statement. `bar-involution-properties` and
  `bar-involution-c5-algebraic-identities` drop the label from `uses`; the latter no longer says
  the $c_5$ outlier is "tied to the β-decay null".
- **Not touched (compute, needs its own decision):** `computations/qbeta/qbeta_silver_ratio_pell_lucas_ck.py`
  and its witness quote the retired proposition in two `source` strings, and
  `computations/probes/c5_decomposition_probe.py` names it in a docstring. These are records of
  what those producers checked; changing them means re-running producers.

## Batch 3 (2026-12-14)

Done:
- `prop:lepton-continuant-recurrence`: the net coefficient a_n + b_n is replaced by the two character values a_n + q b_n = q^n and a_n - q^-1 b_n = (-q^-1)^n (Lean `mv_character_symmetric`, `mv_character_antisymmetric`, generic CommRing, lean-direct clean) and the convention-D trace a_n + z_D b_n. Comparison table recomputed exactly (sympy at Q_50_DIGIT_STR).
- `prop:delta-pre-archimedean` and its proof: Delta(net) replaced by the element difference x_n - x_p and, for the nucleons, tr_M(n - p).
- `ex:nucleon-hecke-element-normal-form`: the net of the nucleon replaced by its Markov trace in characters.
- `hadron-q-self-correction` family: no change; there "l_net" is the net signed-crossing count (exponent sum), which is a conjugacy invariant, not the augmentation.

Parked for an owner decision:
- `conj:q-beta-spectral-bridge` (+ proof, table): Form A is |Delta(net)| E0. In characters Form A becomes |tr_M(n - p)| E0 = 0.10624 E0 at q0 (0.4447 MeV), and the ratio A/(B) tends to 1/8 as q -> 1 (sympy limit), 0.156 at q0. Still refuted. Card posted: retire (recommended) vs restate.
- Pauli witnesses (`def:witness-4he/8be/12c`, 24 library files under `QOU/MassTheory/PauliWitness/`, `witness-computation-method`): here "net" means sum_w c_w q^l(w), which is the trivial character, and tr_alt is the sign character. But both are evaluated after stripping the ad-hoc ideals I_8 and I_9, which are not two-sided ideals of H_A(q) compatible with characters, so F_Pauli depends on the reduction route. Under convention D the sign channel has y_(1^A) = 0 and does not enter the trace at all. Restating needs a decision on what the witness is meant to measure.
- `conj:four-term-pair-nucleon`: net(p) = 0.999 and net(n) = 0.811 come from the Breit-Wheeler weights (a = 0.0487 fitted, b = 0.02 unsourced; producer `four_term_pair_nucleon_table.py`) and the construction predates the gamma-gamma ruling. A character restatement would recompute on fitted weights.
- `conj:binding-qbeta-complex-volume` "net-route" paragraph and the remaining remarks and tables: next.

## Batch 6-7

- Tau weak vertex: chi_(3) = q^10, chi_(2,1) = -1, chi_(1,1,1) = q^-10 (full twist central, content sums); tr_M = q^2(q^12+q^8-1)/(q^2+1)^2 ~ 1.1875, matching Lean `QOU.Braiding.WeakVertexT35.weakVertexTrace_eq`. The block's 0.968 / 0.938 were stale and had no witness.
- Confinement operator selection: the six candidates times typed crossings were evaluated exactly (sympy, proton q0) on the three irreducibles of H3; the tr_M column already matched convention D. NEGATIVE (scope a): the old "B3 has the smallest |Delta net|" check does not survive in characters. The one-dimensional characters depend only on exponent sum, so all four exponent-sum-zero candidates (identity, B3, (s0 s1^-1)^2, s0 s1^-1) leave them fixed; in the (2,1) channel B3 shifts the proton by 0.0148 and (s0 s1^-1)^2 by 0.0142. The selection rests on the Brunnian closure alone. Script: /mnt/project-files/n26-invariant-rework/confinement_character_channels.py.
- Parked: demand counts (negative normal-form coefficients) are basis-dependent and stay with the demand / confinement-SDP family; the float64 producer computations/confinement-operator-selection.py still emits `net` (compute producers are an owner decision).
- 2026-12-19: owner chose "Retire it to fsh-guts" for `conj:q-beta-spectral-bridge`. It was already binned on main by a7c29649eb5 (2026-12-15, issue #14945), which this branch carries after the merge of main, so nothing further moves.

## Family 1: Pauli witnesses in characters (2026-12-19)

Owner card 2026-12-19 03:20Z "Restate 1 and 3, retire 2". Preregistration
`docs/audits/2026-12-19-pauli-witness-characters-prereg.md`, probe
`computations/probes/pauli_witness_characters/probe.py`: P1-P3 pass for every (Z, N) with A <= 6
(exact sympy, explicit Hecke reduction).

Result: the hecke-engine nucleus element is a product of crossing factors, so both one-dimensional
characters factor and F_Pauli = chi_(1^A)/chi_(A) = (-1)^C(A,2) q^{2(C(N,2) - C(Z,2))}. For Z = N it is
(-1)^C(A,2). Lean: `QOU/MassTheory/PauliWitness/CharacterRatio.lean` (per-crossing ratio, product, pp*nn = 1,
balanced case), and the witness-4he/8be/12c siblings now prove chi_(1^A) = chi_(A) on their elements; all
lean-direct exit 0, no sorry.

Numbers that moved: the recorded witnesses 0.812 / 0.368 / 0.129 (4He, 8Be, 12C) and the table3 column
(0.638 ... 0.059) came from the I8 + I9 projection, which does not commute with the characters
(chi_(A)(sigma_i sigma_{i+1}) = q^2 against q for the absorbed term). They are replaced by the closed form.
The mass-comparison table4 F_Pauli column (1.005, 0.900, ...) is replaced the same way. The 34 % even-odd
"pairing enhancement" (net ratio 6.64/4.96 at A = 6) is a feature of the projection; in characters the ratio
is 2q^{-5}/(q + q^{-1}) ~ 0.590. Removed from mass-formula-validation table4: the Q(137Cs) and Q(210Bi)
rows, which used the fixed heavy factors F_Pauli = 0.6382 and F_deg2 = 0.5904 of the convention-C
z_aux table (Cs: 0.53750 vs 0.51400 MeV, +4.6 %; Bi: 1.28191 vs 1.16270 MeV, +10.3 %); the character
Pauli factor for those nuclei is a large power of q and cannot replace them.

Retired to fsh-guts `retired-lean/pauli-witness/`: library `witness_4He/8Be/12C.lean`, which carried the
measured factor as a class field (self-assuming projections). The 21 stripped-polynomial data files
`Witness*.lean` are kept as data of the projected element.

## Four-term pair nucleon in characters (2026-12-19)

Owner card 03:44Z: "Restate it, bin only the table". The nets 0.999 and 0.811 were coefficient sums in one basis of H_3(q). In characters the one-dimensional channels have closed forms, because both one-dimensional characters are ring maps and both send 𝓑₃ = (σ₀σ₁⁻¹)³ to 1: 4χ_(3)(p) = q(q+q⁻¹)², 4χ_(3)(n) = q⁻¹(q+q⁻¹)², χ_(1³)(n) = −χ_(3)(p), χ_(1³)(p) = −χ_(3)(n). So χ_(3)(n)/χ_(3)(p) = q⁻² ≈ 0.8116 exactly; the old ratio 0.811/0.999 ≈ 0.812 approximated it. Lean: `QOU/Confinement/four_term_pair_nucleon.lean`, sorry-free (lean-direct exit 0). At q₀ the values (from `computations/probes/n26_character_channels_probe.out.json`, rows "witness") are χ = (1.122, −0.092, −0.911), tr_M ≈ 0.544 for p and (0.911, −0.182, −1.122), tr_M ≈ 0.415 for n; the closed forms reproduce χ_(3) and χ_(1³) to the 6 digits recorded. χ_(2,1) has no product form and carries the rest of the n−p difference. Retired: table 1 with `computations/four_term_pair_nucleon_table.py` and its witness (bin commit c0ee373d77a), and the old Lean net context (bin commit ec568edd43c).
