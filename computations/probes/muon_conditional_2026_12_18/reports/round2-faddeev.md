# Round 2: is there a derived real/unitary pairing of the Faddeev readout? (2026-12-18)

Preregistration: [`round2-faddeev-prereg.md`](round2-faddeev-prereg.md), written before any
evaluation at q₀ in this round (its disclosure: the 1.23× and 0.946× numbers in synthesis.md were
already known). Scripts and outputs: `round2/faddeev/series.py` (sympy, exact), `series.out.txt`,
`evaluate.py` (mpmath 60 dps), `evaluate.out.txt`. Lean draft (scratch, not in the repo):
`round2/faddeev/FaddeevWickPairing.lean`, `LEAN_VERIFY_NO_SORRY=1 scripts/lean-verify.sh`: exit 0,
sorry-free, any commutative ring, no ℝ, no division. No measured value enters a derivation; q₀ is the
proton pin, used as given. Nothing is wired. No math PR is proposed.

## Verdict

**Negative, scope (a) for the objects, with a structural reason for the class (scope (b)-type, elementary).**

1. **No relation forces a real/unitary pairing.** Every exact relation of Φ_b examined here (modular
   duality b ↔ b⁻¹, the inversion relation, conjugation, b ↦ −b, the double-sine symmetries, the
   Garoufalidis–Kashaev q/q̃ factorisation, the Hermitian structure of the modular double and of
   quantum Teichmüller theory, the amphichirality of 4₁) maps the real-q line and the unitary line
   each to itself. None maps one to the other.
   Structural reason: with τ = b², q = e^{2πiτ}, real q with 0 < |q| < 1 is an interior point of the
   upper half-plane ℍ (Re τ ∈ ½ℤ), while unitary q is a boundary point (τ ∈ ℝ). The relations are
   equivariant under PGL₂(ℤ) together with τ ↦ \bar τ, or under the subgroup {τ, 1/τ, \bar τ, 1/\bar τ}
   (b ↔ b⁻¹, conjugation). Each of these preserves ℍ ∪ \bar ℍ and its boundary ℝ separately. Quantum
   modularity (Zagier; Garoufalidis–Zagier) also relates boundary values to boundary values. So
   interior and boundary are linked only by a limit (analytic continuation, Im τ → 0), and a limit
   is not a pairing.
2. **The only forced real-q readout is the analytic continuation (F-R).** It is fixed by the GK
   factorisation at real q: q̃ part ≲ 4 × 10⁻²⁹, exponentially small part ≤ 2.5 × 10⁻²³ at q₀. Its
   correction is −√3ħ'²/(24V) + …, which has the right sign and is **1,654× (ρ1) / 1,834× (ρ2)** the
   needed −2.112 × 10⁻⁷. Fail.
3. **The corpus's own Wick map gives the wrong sign.** The Dec-11 definition is z = v − v⁻¹ ↦ iz,
   i.e. w ↦ −w, which for real q means the chart z = 2 sinh(log q / 2). Applied to the Faddeev
   readout it gives **−0.14× (geometric) and −0.50× (arithmetic)**: positive δ, the wrong direction.
   The 1.23× and 0.946× of synthesis.md come from pairing ħ ↦ iħ in the ħ_q chart, with the Faddeev
   parameter set to ħ_q. That is not the corpus Wick map, and under it Faddeev's q is not QOU's q.
   That chart is a choice, not a derivation.
4. **The surviving ħ⁴ coefficient depends on the chart at O(1).** For an odd chart h = u − γu³ + …,
   the paired u⁴ coefficient is b − 2aγ − k·a²/2, with k = 0, 1, 2 for the arithmetic, geometric and
   harmonic forms (`chart_shift`, `wick_geom`). For 4₁, |2aγ| is comparable to |b|, so the chart can
   flip the sign. The pairing lead therefore has one more free choice than synthesis.md counted.
5. **Look-elsewhere:** 1 of the 30 preregistered, equally plain pairing forms lands within ±10 %
   (1σ). That one is the arithmetic, ħ_q-chart, ρ1 form (0.946×), already known before the round.
   Counting only the 18 forms that are real-valued and actually pair real with unitary q, it is
   still 1 of 18. Their ratios spread from −0.50 to +5.18. One hit is what chance predicts.

So the Wick-pairing lead of synthesis.md is **not supported**: neither the literature nor the corpus
supplies an independent reason for it, and the corpus's own version of the map misses with the
wrong sign. The disclosed 0.946× coincidence should be recorded as a look-elsewhere hit.

## 1. Literature (read first)

Status key: **read** = the relevant statement was read in the held copy this session; **known** =
standard, not re-read here; **unread** = could not be fetched (arXiv is blocked: export.arxiv.org
returns 403 through the proxy).

| Source | Status | What it says on this question |
|---|---|---|
| L. D. Faddeev, R. M. Kashaev, *Quantum dilogarithm*, MPLA 9 (1994); hep-th/9310070 (held) | read (§1–3) | Ψ(x) = ∏(1 − xθⁿ) for \|θ\| < 1; the Weyl pair is realised by Hermitian q̂, p̂ with θ = exp(iαβħ). Unitary θ (real αβ) and real θ (imaginary αβ) are different realisations; at \|θ\| = 1 the product diverges and a root-of-unity version is built separately. No pairing between the two regimes. |
| L. D. Faddeev, *Discrete Heisenberg–Weyl group and modular group*, LMP 34 (1995); hep-th/9504111 (held) | read (front matter) | Modular double: (u, v) with θ and (û, v̂) with −1/θ, both unitary for Hermitian Q, P and real θ. The duality is θ ↦ −1/θ (S-type), not θ ↦ iθ. |
| S. Garoufalidis, R. Kashaev, *From state integrals to q-series*, MRL 24 (2017); arXiv:1304.2705 (held) | read (§1.1, §1.3) | Φ_b = (e^{2πb(x+c_b)};q)_∞/(e^{2πb⁻¹(x−c_b)};q̃)_∞ for Im b² > 0; extends to b² ∉ ℝ_{≤0}; inversion Φ_b(x)Φ_b(−x) = e^{πix²}Φ_b(0)², Φ_b(0) = q^{1/24}q̃^{−1/24}. 4₁: I = −(i/2)(q/q̃)^{1/24}(bG(q)g(q̃) − b⁻¹G(q̃)g(q)). The pairing it forces is q ↔ q̃, an antisymmetric sum weighted by b^{±1}. |
| S. Garoufalidis, R. Kashaev, *Evaluation of state integrals at rational points*, arXiv:1411.6062 (held) | unread this session (sections listed only) | Rational τ: boundary points; no interior ↔ boundary relation expected (not checked). |
| H. Murakami, A. Tran, arXiv:2109.04664 (held) | read (§1, Thm 1.1 statement) | Real ξ > κ = log((3+√5)/2): J_N(E; e^{ξ/N}) ~ (√π/2 sinh(ξ/2))·T(ξ)^{1/2}(N/ξ)^{1/2}·exp(N S(ξ)/ξ). The leading exponent S(ξ)/ξ is not the volume at real ξ (S(0) = i·Vol is reached only by continuation). The prefactor N^{1/2} has a half-integer power and no subleading series is stated, so **nothing says the corrections are even in ħ**. The regime is fixed ξ = N log q, not fixed q. Forces no pairing. |
| E. Witten, *Analytic continuation of Chern–Simons theory*, arXiv:1001.2933 (held) | read (§2.7, §5.3.4–5.3.5 excerpts) | For non-integer k the 4₁ integration cycle is fixed by analytic continuation; reality of J_n for real k (amphichirality + conjugation) gives a cycle symmetric under the conjugate pair A₊ ↔ A₋, e.g. J₊,½ + J₋,−½. This pairs conjugate flat connections at the same coupling, i.e. shape ζ ↔ \bar ζ, not q ↔ unitary q. Post-hoc addition (found after the prereg; changes no scored row): the partner is e^{−2V/ħ} ≈ 10⁻¹⁸ relative at q₀. |
| J. E. Andersen, R. Kashaev, *A TQFT from quantum Teichmüller theory*, CMP 330 (2014); arXiv:1109.6295 | unread (known) | Semiclassical series of Φ_b (used as in attack B); the TQFT is defined for b real or \|b\| = 1 (the unitary regimes of the modular double). |
| R. Kashaev, quantum Teichmüller theory (1998–2000); Bytsko–Teschner, modular double \|b\| = 1 (2002) | unread (known) | Hermitian structure requires b ∈ ℝ (\|q\| = 1) or \|b\| = 1 (q̃ = \bar q). Real q lies on \|b\| = 1 only at b² = ±i (q = e^{∓2π}); q₀ is not such a point. |
| Double sine S₂(z\|ω₁,ω₂) (Kurokawa–Koyama; Ruijsenaars hyperbolic gamma 1997) | known | Symmetries: ω₁ ↔ ω₂, homogeneity S₂(cz\|cω) = S₂(z\|ω), reflection. All of them fix or invert τ = ω₁/ω₂, so none rotates τ by i. |
| T. Dimofte, *Complex Chern–Simons theory at level k via the 3d-3d correspondence* (2014); Beem–Dimofte–Pasquetti, *Holomorphic blocks* (2012) | unread (known) | Z = Σ_α B^α(q)B^α(q̃), with the (ħ, \tilde ħ) pair holomorphic/antiholomorphic. For unitary SL(2,ℂ) CS, \tilde ħ is the conjugate of ħ. At real ħ that pairs ħ with itself; at imaginary ħ, with −ħ. Never ħ with iħ. |
| Corpus: 2026-12-11 `mu-p-wick-paired-lift` (§1, §5); 2026-12-14 `muon-readout-chart-search` (#14375); attack B | read | The Wick map is defined on z = v − v⁻¹ (w ↦ −w). #14375 showed the first correction depends on the chart through the Schwarzian; §5 of the Dec-11 audit already noted that the 2 sinh vs 2 sin pair averages to S = 0. |

Correction to the brief's wording: "ħ ↦ iħ (equivalently b² ↦ −b²)" conflates two involutions.
b² ↦ −b² is q ↦ q⁻¹ (= ħ' ↦ −ħ'). It leaves every term ħ'^{2n} of the readout unchanged, so it
cannot remove ħ². The real/unitary (Wick) map is b² ↦ ±ib², i.e. ħ'² ↦ −ħ'².

## 2. Derivations (exact; `series.out.txt`)

With ħ' = 2πib², c_n = B_{2n}(½)/(2n)!·Im Li_{2−2n}(ζ₆), a_n = c_n/D:

- a₁ = −√3/(24V), a₂ = −7√3/(2880V), a₃ = −341√3/(483840V), a₄ = −5461√3/(11059200V). All are negative.
- **Real side** (forced, F-R): f_R(ħ') = 1 + Σ a_n ħ'^{2n}. **Unitary side** (B1): f_U(ħ) = f_R(iħ), so the signs alternate.
- At ρ2, f_R is exactly t·Θ_{½}(t)/V, the real-q Pochhammer readout with shift ½:
  −log(ζe^{−t/2}; e^{−t})_∞ by Euler–Maclaurin, with only even B_m(½). The series matches the direct
  sum to 2.5 × 10⁻²³ at q₀ (1.4 × 10⁻¹¹ at t = 0.3). The q̃ factor of the GK factorisation is of
  size t·e^{−2π²/(3t)} ≈ 4 × 10⁻²⁹. This is the shift-½ "Faddeev pair" of route 1 (2026-11-29) and of
  #14375, here in the Vol-normalised readout.
- **Inversion (L2):** Im Li_{2−2n}(1/ζ) = −Im Li_{2−2n}(ζ) for n = 1..4 (checked exactly); n = 1 is
  `li_zero_inversion` in Lean. The extra terms e^{iπx²} and Φ_b(0)² = q^{1/12}q̃^{−1/12} add only to
  the 1/ħ' order and to real parts at order ħ'², so the inversion-symmetrised readout is identical
  to the unpaired one (F-I = F-R).
- **Wick pairs in chart u** (g_u(u) := f_R(ħ'(u)), paired with g_u(iu)):

| chart u(ħ') | γ | u⁴ coefficient, arithmetic | geometric | harmonic |
|---|---|---|---|---|
| ħ' | 0 | a₂ = −7√3/(2880V) | a₂ − a₁²/2 | a₂ − a₁² |
| 2 sinh(ħ'/2) (corpus z) | 1/24 | a₂ − a₁/12 = **+√3/(960V)** | (2√3V − 5)/(1920V²) | (√3V − 5)/(960V²) |
| 2 tanh(ħ'/2) | −1/12 | a₂ + a₁/6 = −3√3/(320V) | (−18√3V − 5)/(1920V²) | (−9√3V − 5)/(960V²) |
| 1 − e^{−ħ'}, e^{ħ'} − 1 (Möbius in q) | — | the u³ term survives: ±a₁(1 − i)/2·u³, complex | same | same |

  The Möbius charts do not map real q to unitary q under u ↦ iu, so their "pairs" are complex. This
  was not foreseen in the prereg. Post-hoc clarification: these 12 members are reported with their
  real parts, and none of them is near the target.

## 3. Results at q₀ (`evaluate.out.txt`; target −2.112e-7, pass = within ±10 % and forced)

| row | δ(q₀) | ratio | forced? | pass |
|---|---|---|---|---|
| F-R, ρ1 (ħ' = ħ_q), series | −3.4923e-4 | +1654 | yes (L6) | no |
| F-R, ρ2 (ħ' = log q), exact Pochhammer | −3.8731e-4 | +1834 | yes (L6) | no |
| F-S | F-R + ≤ 4e-29 | same | yes (L6) | no |
| F-I | = F-R (lemma) | same | yes (L2) | no |
| D-W geometric (corpus z ↦ iz, Dec-11 form) | +3.049e-8 | −0.144 | no (L10 is the hypothesis) | — |
| D-W arithmetic | +1.055e-7 | −0.500 | no | — |
| D-W harmonic | −4.456e-8 | +0.211 | no | — |

Look-elsewhere family (30 members; ratio = δ/target):

| base | chart | A | G | H |
|---|---|---|---|---|
| ρ1 | ħ' | **0.946** | 1.235 | 1.523 |
| ρ1 | 2 sinh | −0.406 | −0.117 | 0.172 |
| ρ1 | 2 tanh | 3.64 | 3.93 | 4.21 |
| ρ1 | 1 − e^{−ħ'} | 84.3 (complex) | 84.5 | 84.8 |
| ρ1 | e^{ħ'} − 1 | −76.8 (complex) | −76.5 | −76.1 |
| ρ2 | ħ' | 1.164 | 1.519 | 1.873 |
| ρ2 | 2 sinh (= D-W) | −0.500 | −0.144 | 0.211 |
| ρ2 | 2 tanh | 4.47 | 4.83 | 5.18 |
| ρ2 | 1 − e^{−ħ'} | 98.5 (complex) | 98.8 | 99.1 |
| ρ2 | e^{ħ'} − 1 | −89.3 (complex) | −88.9 | −88.5 |

Within ±10 %: **1 of 30** (1 of the 18 real-valued). Note that under ρ2, where Faddeev's q equals
QOU's q, even the ħ'-chart arithmetic form gives 1.16× and misses.

## 4. Lean draft (`round2/faddeev/FaddeevWickPairing.lean`, sorry-free, ring-first)

`li_zero_inversion` ((1 − x)(L + M + 1) = 0 from (1 − x)L = x, (1 − y)M = y, xy = 1);
`wick_arith`, `wick_geom` (the s-term cancels; geometric minus arithmetic = −a²/2 at s²);
`chart_square`, `chart_shift` (the u⁴ coefficient becomes b − 2aγ); `fortyone_u4_coefficients`
(2880·(u⁴ coefficient)/(√3/V) = −7, +3, −27 for γ = 0, 1/24, −1/12, an integer check of the sign flip).

## 5. Prior art to add (if any of this is written up)

- Faddeev–Kashaev 1994 (hep-th/9310070) and Faddeev 1995 (hep-th/9504111): Φ_b, the modular double, θ ↦ −1/θ. Both held.
- Garoufalidis–Kashaev 2017 (1304.2705): the factorisation, the inversion relation, Φ_b(0) = q^{1/24}q̃^{−1/24}, and the 4₁ q/q̃ formula. Held. Cite wherever QOU uses Φ_b at real q.
- Witten 2011 (1001.2933, §5.3): analytic continuation in k and the conjugate-pair cycle of 4₁. Held; not in the muon audits so far.
- Murakami–Tran 2109.04664: the only proved real-q asymptotics for 4₁. Held; already listed in round 1.
- Andersen–Kashaev 2014 (1109.6295), Bytsko–Teschner 2002, Kashaev's quantum Teichmüller theory, Ruijsenaars 1997 / Kurokawa–Koyama on the double sine, Beem–Dimofte–Pasquetti 2012 and Dimofte 2014 (holomorphic blocks, level-k complex CS): **not held, unread here**; ingest before any write-up that invokes a "unitary/real" structure.
- Zagier, *Quantum modular forms* (2010): the boundary-to-boundary nature of quantum modularity used in the structural reason. Known, unread here.

## 6. What remains open

- A non-symmetry mechanism, e.g. median Borel resummation of the 4₁ series. Lateral sums along
  different rays differ by Stokes terms (Garoufalidis–Gu–Mariño, *Peacock patterns*, 2012.00062,
  held, unread here), and those terms are exp-small, not ħ⁴. A real/unitary average would have to
  come from such a mechanism, and none is known to produce an O(ħ⁴) power term.
- The conclusion of synthesis.md, that the gap has the size of an ħ⁴ Bernoulli term, still stands
  as a size statement. This round removes the one candidate mechanism (Wick pairing) for selecting
  that term.
