# Charm/strange label gap: routes 2 and 3 (2026-12-18)

Owner choice (Carl, 2026-12-18 14:59Z): run route 2 (up-type quarks get their own words) and route 3 (a mass
matrix whose weight and generation parts do not factorise). Route 1 (a generation-dependent Cartan exponent) was
dropped. Follow-up tap 15:24Z: "Round 2 plus a PR". Builds on `docs/audits/2026-12-18-mk-mpi-six-step-attack.md`
and `QOU.StandardModel.CharmStrangeLabelCollapse`.

Every computation was preregistered before evaluation and is exact (sympy). Measured masses appear only in the
final comparison blocks of the probes, never in a rule or a Lean statement. Probes:
`computations/probes/charm_strange_2026_12_18/{route2,route3,round2}/`.

## Verdict

Neither route separates charm from strange with what the corpus already holds. Both stop at the same missing
ingredient: a second generation structure, coupled to the weight with a coefficient the corpus fixes. Round 2
searched the corpus for one and found none. The row stays as it is; nothing is wired.

## The problem

**Physics.** Up and down quarks of a generation share one braid word and differ only by the Cartan weight, so
`M_u ∝ M_d`. This is the single-10 Higgs relation of minimal SO(10) [babu-mohapatra1993]: the up-type masses have
the same ratios as the down-type masses and the CKM matrix is the identity. Nature has `m_u < m_d` but `m_c > m_s`
and `m_t > m_b`.

**Mathematics, three ways.**
1. *Rank.* The flavour array `M(k, ±)` (generation `k`, weight `±`) is a 3×2 array of rank 1. Separating charm
   from strange means a nonzero 2×2 minor.
2. *Holonomy.* On the bipartite graph `K_{3,2}`, the holonomy around the 4-cycle through generations `j, k` is
   `h_jk = M(k,+) M(j,−) / (M(j,+) M(k,−))`. Factorised means every `h = 1`.
3. *Operators.* On `C³ ⊗ V`, charge conservation `[M, 1 ⊗ K] = 0` forces `M = A ⊗ P₊ + B ⊗ P₋`.

## Route 2: up-type words

The corpus has two readings of a quark, and in both up and down share a word: a restriction of the neutrino
(`up-quark.md`, `down-quark.md`), and a descent from the lepton link `T(2,2g)` (Table 4). Pati–Salam appears only
as a beyond-SM scale, never as a pairing of words. Of the candidate rules for an up-type word, only one is fixed by
the corpus and gets the ordering right: the up word takes the unused sign of the lepton's Markov stabilisation (N5).
It gives `h₁₂ = q⁸` and `u < d, c > s, t > b` for every `q > 1`. But:

* `h₂₃ = 1` is a theorem, because μ and τ share their stabilisation sign;
* `h₁₂ = q⁸` comes only from the electron's sign and is a framing effect: with the Markov-normalised trace, `h ≡ 1`;
* the bare Markov trace orders the down-type masses wrongly (`d > s > b`);
* the preregistered data comparison fails (`h₁₂` 2.30 against about 23).

Lean: `QOU.StandardModel.UpWordHolonomy` (shared words ⇒ every minor vanishes; the stabilised-minor formula;
`h₂₃ = 1` for equal signs).

## Route 3: non-factorised mass operators

Lean: `QOU.StandardModel.QuarkMassOperatorRank`.

* One term `A ⊗ p(K)` always has rank 1. An operator commuting with all of `E, F, K` also gives `m_u = m_d`.
* With two terms every minor is `(αδ − βγ)(a_k b_j − a_j b_k)`. Rank 2 needs two independent generation
  structures. This is the 10+126 mechanism [babu-mohapatra1993; bajc-melfo-senjanovic-vissani2006].
* Mixing through `E ⊗ S + F ⊗ T` forces `m_c = m_s` exactly: the square has up block `ST` and down block `TS`.
  So the fibre symmetry `E v₋ = v₊` does not separate them.
* Readings of a generation as a spin-1 module pass the ordering test, but give CKM = 1 and fail the data
  comparison by about a factor of 10.

## Round 2: a second generation structure

* No corpus object supplies all three pieces: a generation vector, a weight vector, and a fixed coupling between
  them. Bring S₄ projectors and the S₃ democratic matrix give generation shapes with no weight vector. Hypercharge
  gives a weight vector with no generation partner, and the corpus sets the right-handed `2T₃ = 0`. Gauge traces
  are proved generation-blind, and jet data is bar-invariant, so it is weight-blind.
* On Bring's curve, `H⁰(2K)` has exactly one symmetric Higgs direction in each A₄ character. The corpus puts `u^c`
  and `d^c` in the same Kummer sector, so `Y_u ∝ Y_d`: the same no-go, now on Bring's curve.
* If the two pieces sit on different weight projectors, their relative coefficient drops out of every holonomy.
* If each generation's up/down ratio takes one of two values, fixed by a binary label, the ordering
  `u < d, c > s, t > b` forces `h₂₃ = 1`. A third datum that is not a sign is needed.

**New lemma** (`QOU.StandardModel.OrderingFlipNeedsRankTwo`). Over an ordered commutative ring with a positive
down column, a zero minor carries the up/down ordering from one generation to the next. So the flip
`u < d, c > s` forces a strictly negative minor and cannot come from one rank-one piece. We found no statement of
this in the literature; it is the formal content of the folklore behind [babu-mohapatra1993].

## Corpus conflicts found (not fixed here)

1. `up-quark.md:6`, `down-quark.md:6` (quark = neutrino restriction) against Table 4 (descent from `T(2,2g)`,
   partner `e⁻`). Finkelstein–Cadavid [finkelstein-cadavid2006] give up the writhe of the neutrino, which supports
   the first reading.
2. Weight sign: `up-quark.md:3`, `down-quark.md:3` give `K = q^{−2T₃}`; the `*-properties.md` files and the Lean
   (`opK`) give `q^{+2T₃}`; `QuarkWordMassDeterminant.lean:16` contradicts its own parenthetical.
3. τ word: `lepton-mass-tower-canonical.md:15` against `lepton.md:3`;
   `fermion-boson-knot-link-table-data.md:12` uses the excluded Whitehead τ word.

## Open (needs owner choices)

* Which letter of `σ₀σ₁σ₀` is the stabilising one; framed vs normalised trace; K5 vs K7 τ word.
* Up and down Higgs directions in different A₄ characters (no corpus reason yet; needs explicit Prym sections).

## Prior art added to `references.bib`

31 entries with arXiv ids, including Babu–Mohapatra (hep-ph/9209215), Anderson–Raby–Dimopoulos–Hall–Starkman
(hep-ph/9308333), Bajc–Melfo–Senjanović–Vissani (hep-ph/0510139) and Finkelstein–Cadavid (hep-th/0507022).
Full survey with ranking: the project's literature notes for this attack.
