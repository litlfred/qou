# M1: the centre chart is a chi-square distance, and the P-cell anti-binding is a strand-count artefact

Date: 2026-12-04. Mass-tower sibling M1 (many-body coupler, U-mb, open question Q1). Stacked on
PR #11420 (centre projection E_Z in production). Shadow results only: nothing is wired, and the one
production question this raises is on the owner's card.

## Summary

1. **Theorem.** In the centre chart, `1/x_k^Z(W) = Σ_J π_J²/μ_J = 1 + χ²(π ‖ μ)`, where
   `π_J = [J+1] t_J / J_k(W)` is the word's channel distribution and `μ_J = [J+1] d_J / [k+1]ⁿ` is
   Plancherel. Fusing with more strands pushes both through one Markov kernel, so by data processing
   the chart can only rise: `x^Z(1 ⊗ W) ≥ x^Z(W)` and `x^Z(Y₁ ⊗ Y₂) ≥ x^Z(Y₁) x^Z(Y₂)`.
   The herm chart is exactly neutral under both. Lean
   `QOU/MassTheory/CentreFusionDataProcessing.lean`, sorry-free, over any ordered field.
2. **P cell explained.** Production reads `b(Y) = M_n(Y) − M_{n+1}(bond·(1 ⊗ Y))`, comparing the
   nucleon on `n` strands with the bond on `n + 1`. So `b = L − D`, where `D ≥ 0` is the spectator
   dilution (zero in herm) and `L` is what the bond letters do. At K = 12, the P-cell bond letters
   **bind** (p: L = +0.366, n: L = +0.521), and `D` (0.556, 0.644) is the entire anti-binding.
3. **Closed webs re-read.** The #11366 centre-chart webs (`B_A = A·M_3(G) − M_{A+2}(W_A)`, "all
   anti-bound") carry the same artefact, `−A·D_A`. With every nucleon read on the web's own strand
   space, A = 2, 3, 4 bind at every K, but the ratios are **B3/B2 ≈ 1.2–1.5 and B4/B2 ≈ 1.2–1.7**,
   below even the bond count (2, 3). The large K = 6–8 web ratios (5.95, 12.2) came from B2
   crossing zero. Recorded negative: the closed chain web is not the many-body coupler.
4. **Saturated fraction = ℏ_q² (qou-brng): refuted for every derived form on file.** In the
   production bond-count form, B/A saturates at b(G) by construction. At the pin, b(G)/(ℏ_q² m_N) is
   0.079 (herm), 0.057 (E_Z) and 0.121 (E_Z read on a common strand space). An identity in q that fails
   at one q is false. The Lean dichotomy (binding is O(ℏ_q²), `QOU.Mass.BindingMassRung`) stands; the
   exact rung has no mechanism.

## 1. The chart as a chi-square distance

At colour k a word W on n strands acts on `V_k^{⊗n} = ⊕_J V_J ⊗ M_J`. Write `t_J` for its trace on
`M_J` (`d_J = dim M_J`) and `J_k(W) = Σ_J [J+1] t_J`. PR #11420 defines

`x_k^Z = J_k(W)² / ([k+1]ⁿ Σ_J [J+1] t_J²/d_J)`.

With `π_J = [J+1] t_J / J_k(W)` (sums to 1, entries can be negative: p and n have negative weight
on some channels) and `μ_J = [J+1] d_J/[k+1]ⁿ` (sums to 1, positive at real q > 0),

`1/x_k^Z = Σ_J π_J²/μ_J = 1 + χ²(π ‖ μ)`  (Lean `channel_form`: with r_J = t_J/d_J and μ_J = [J+1]d_J the chart is the weighted Cauchy–Schwarz ratio (Σμr)²/((Σμ)(Σμr²)); stated over an ordered commutative ring with no division).

So `x^Z = 1` exactly when the word's channel distribution is Plancherel (the idle word), and the slot
`f(x) − f(1)` measures how far the word concentrates its trace on particular channels.

**Fusion is a Markov kernel.** Adding an idle strand sends channel J to J' ∈ J ⊗ k with
`K(J → J') = [J'+1]/([J+1][k+1])`. The entries are positive at real q > 0, and the rows sum to 1 by the
q-Clebsch–Gordan count `Σ_{J'} [J'+1] = [J+1][k+1]`. The trace of `1 ⊗ W` on `M_{J'}` is the sum of
`t_J` over the `M_J` it contains, so `π(1 ⊗ W) = K π(W)`, and Plancherel goes to Plancherel. Both
identities are checked channel by channel in the probe (error ≤ 1e-60 at every piece and k ≤ 12).
Tensor products are the same, with the kernel `(J₁, J₂) → J`.

**Data processing** (Lean `chiSum_push_le`, the column lemma `wcs` is weighted Cauchy–Schwarz, proved from Σᵢⱼ wᵢwⱼ(xᵢ−xⱼ)² ≥ 0 and
allows signed π): `S(Kπ ‖ Kμ) ≤ S(π ‖ μ)`. Consequences:

- `x^Z(1 ⊗ W) ≥ x^Z(W)` (`chart_le_of_moment_le`, with `push_sum`);
- `S(fused) ≤ S₁ S₂`, i.e. `x^Z(Y₁ ⊗ Y₂) ≥ x^Z(Y₁) x^Z(Y₂)` (`chiSum_prod`, `chiSum_fused_le_mul`).
  In herm, the Markov trace factorises and `x` is exactly multiplicative;
- for the monotone slot `f` (checked on (0, 1]), the dilution `D = Σ τ_k [f(x(1 ⊗ Y)) − f(x(Y))]` is
  `≥ 0` (`dilution_nonneg`).

Why herm and E_Z differ: the Markov trace is compatible with the inclusion `H_n ⊂ H_{n+1}`
(`tr_{n+1}(x) = tr_n(x)` for `x ∈ H_n`), so the herm chart does not see idle strands. The conditional expectation onto the centre is not: the
centre of `H_n` is not inside the centre of `H_{n+1}`, and `E_Z` forgets which piece a channel came
from. The information lost is exactly the χ² drop.

## 2. Production bond terms: dilution versus bond letters

Probe `computations/probes/mtower/m1_centre_chart_fusion_loss_probe.py`, output
`m1_centre_chart_fusion_loss_probe.K12.out.txt` (q₀, 90 digits, fusion engine). Decomposition
`b(Y) = L − D`:

| piece | chart | D (spectator dilution) | L (bond letters) | b = L − D |
|---|---|---|---|---|
| p | herm | 0 (1e-61) | +0.0212 | +0.0212 |
| p | centre | 0.5564 | +0.3663 | −0.1901 |
| n | herm | 0 (6e-61) | −0.0023 | −0.0023 |
| n | centre | 0.6436 | +0.5211 | −0.1224 |
| G | herm | 0 (4e-60) | +0.1609 | +0.1609 |
| G | centre | 0.1297 | +0.2445 | +0.1148 |

Read: in the centre chart the bond letters bind every cell, P included, and more strongly than in
herm. The P cell anti-binds only because p and n sit far from Plancherel (χ² ≈ 1.5–6 by k), and one
idle strand removes most of that distance (χ² ≈ 0.4–1.1). G is near Plancherel at low k (χ² ≈ 2e-6
at k = 1), so its dilution is smaller.

Production consequence if the bond were read on a common strand space (`b = L`): the G-cell deuteron
in U-1 goes from 0.522 MeV to 0.2445 × 4.547 = 1.112 MeV (AME 2.2246). The G-cell ratios stay
2, 2, 3 (bond count). Whether to make that change is the owner's choice (card), because it changes
the production binding formula. The choice is decided on the Markov-compatibility argument, not on
the miss.

## 3. Closed webs on a common strand space

Probe `computations/probes/mtower/m1_closed_web_ambient_reference_probe.py`, output
`m1_closed_web_ambient_reference_probe.out.txt`. Input: `B_by_K` from the #11366 centre-chart state
files (copied to `m1_inputs/`). `x_k(G ⊗ 1^m)` comes from pushing G's channel distribution through m
kernels, checked against the engine on padded words at k ≤ 3. `B_A^amb = B_A + A·D_A`.

| K | web B2 | ambient B2 | ambient B3/B2 | ambient B4/B2 |
|---|---|---|---|---|
| 3 | 0.2468 | 0.2574 | 1.358 | 1.132 |
| 4 | 0.1755 | 0.3720 | 1.290 | 1.267 |
| 5 | 0.0236 | 0.2712 | 1.480 | 1.669 |
| 6 | −0.0727 | 0.1769 | 1.308 | 1.334 |
| 8 | −0.1612 | 0.0936 | 1.271 | 1.390 |

(path webs, mask 0; AME 3.81 and 12.72; bond count 2 and 3). With loop edges (A = 3 mask 1,
A = 4 mask 7) the ambient B turns slightly negative: loop bonds cost more than they bind. The ambient
B2 falls with K (0.26 at K = 3, 0.06 at K = 12): the chain web's binding is not converged in K, and it is
sub-additive in A. Recorded negative for the closed web as the coupler.

## 4. What is left for the many-body coupler

- The Ursell bookkeeping: with B({i}) = 0, `B₄ − 6B₂ = 4u₃ + u₄` (symmetric nuclei). AME needs
  `u₃ ≈ +1.43`, `u₄ ≈ +9.24` MeV. Every coupler on file gives `u₃ < 0` or ratios capped near the pair
  count. In the centre chart the only intrinsically many-body term is the fusion loss, and its sign is
  fixed (theorem above): it anti-binds whenever pieces are read on fewer strands than the whole.
- So the missing datum is unchanged in kind: a coupler that concentrates the whole nucleus's channel
  distribution (raises its χ² from Plancherel) by more than the pieces' fusion loss, with positive
  connected 3- and 4-body parts. Neither the bond letter nor the closed chain web does this.
- Cross-check from "Pin the deuteron h2 gap exactly" (#11448): the rotational-tier deuteron
  E⁺∇₃(h) = 2.2238 MeV is linear over the coefficient ring, so E_Z leaves it unchanged. The tower's
  under-binding is specific to the tower.

### 4a. Whole-nucleus channel concentration (tested, negative)

Probe `computations/probes/mtower/m1_channel_concentration_probe.py` (K = 8, output `.K8.out.txt`). If the whole web
is read in one channel J* (a channel rule like N30's), then π_W = δ_{J*} and x_k(W) = μ_{J*}(A+2), so the coupler drops out
and only the strand count and the channel remain. With the ambient piece reference:

| J* | B2 | B3/B2 | B4/B2 | u₃ | u₄ |
|---|---|---|---|---|---|
| lowest channel | 1.556 | 0.871 | 1.052 | −3.31 | +5.55 |
| highest channel | 1.275 | 1.128 | 1.252 | −2.39 | +3.49 |

The magnitude is large, but B barely grows with A and u₃ < 0. This is the L1 cap of `WholeWordRatioBound` (F17): since
0 ≤ f ≤ f(1) on [0, 1], every whole-word mass lies in [−f(1) Σ_{k≥1} τ_k, 0], whatever the coupler or channel rule. So any
reading of the whole nucleus through one chart value is bounded independently of A. A coupler with ratios that grow with A
has to act piece-locally: a genuine 3- and 4-nucleon letter (like F9c's Brunnian, which binds only at k ≤ 2) whose
connected parts are positive. That is the missing datum, stated as sharply as the corpus allows.

### 4b. A Brunnian three-nucleon letter gives a positive connected u₃ in the centre chart (converged by the block route: about 3× too large)

Probe `computations/probes/mtower/m1_brunnian_centre_probe.py` (output `.K2.out.txt`). F9c's words (#10576): the split
nucleus is the p/n words side by side on 3A strands, and the coupler is the Borromean braid on the three nucleon cables (`B3-Bor`).
It is Brunnian (pairwise trivial), so u₂ = 0 and its whole binding is the connected u₃. Both words are read on the same
strands, so the fusion loss cancels. Production sign convention (form S): B = Σ_k τ_k [f(x_k(split)) − f(x_k(split + Bor))].

| nucleus | k | centre x(split) | centre x(+Bor) | centre u₃ (cumulative) | herm u₃ (cumulative) |
|---|---|---|---|---|---|
| ³H | 1 | 0.2567 | 0.1518 | 0.0955 | 0.0043 |
| ³H | 2 | 0.2069 | 2.5e-5 | 0.2438 | 0.0045 |
| ³He | 1 | 0.2722 | 0.1663 | 0.0958 | 0.0057 |
| ³He | 2 | 0.1802 | 5.1e-6 | 0.2258 | 0.0062 |

In U-1 (4.547 MeV per unit) the K = 2 centre values are 1.11 MeV (³H) and 1.03 MeV (³He); AME's connected u₃ is ≈ 1.43 MeV.
The herm chart gives a u₃ about 50× smaller. **The Brunnian letter in the centre chart is the first coupler on file with a
positive connected three-body part of the right order.** At first it was not converged: k ≥ 3 at 9 strands ran out of memory
(14 GB at k = 3), and the tail bound is |Σ_{k≥3}| ≤ f(1) Σ_{k≥3} τ_k, which is not small. At k = 2 the coupled word sits almost
on one channel (x ≈ 1e-5), so each further k would add about τ_k f(x(split)) > 0 if the pattern holds; that is a guess, not a bound.
Caveats: (i) these are F9c's disjoint-nucleon words, not production's shared-strand chain; (ii) the Brunnian letter is a
coupler choice in F9c's register, although the Borromean link is the census carrier of ³He (L6a4); (iii) ⁴He (B4-Com, 12
strands) is reachable only at k = 1.

**k = 3 at 9 strands** with the sparse path builder of #11366 stayed under 6.3 GB but did not finish in 37 CPU-minutes
(k = 2 took 200 s), so the direct route stops at K = 2. The block route needs no 9-strand space. The split word is
Y₁ ⊗ Y₂ ⊗ Y₃, and the coupler is a pure braid of the three cables. Naturality of the braiding then gives
t_J(split + coupler) = Σ_{J₁,J₂,J₃} Π_i t_{J_i}(Y_i) · T_J(β; J₁, J₂, J₃), where t_{J_i} are the 3-strand nucleon channel
traces (cheap, any k) and T_J is the channel-J multiplicity trace of the three-strand braid β coloured J₁, J₂, J₃. That
needs a mixed-colour 3-strand engine (M3's q-6j engine, PR #11620, is uniform-colour) and the nucleon blocks of PR #11652.
Built: `computations/probes/mtower/m1_brunnian_block_probe.py`. It reproduces the direct route exactly at k = 1, 2
(every digit of the table above), in 0 s.

**Block route to K = 9** (run from computations/: `python3 -I probes/mtower/m1_brunnian_block_probe.py 9`, output
`m1_brunnian_block_probe.K9.out.txt`; K = 9 took 14 min):

| k | ³H x(split) | ³H x(+Bor) | ³H u₃ cum | ³He x(split) | ³He x(+Bor) | ³He u₃ cum |
|---|---|---|---|---|---|---|
| 3 | 0.4008 | 9.8e-4 | 0.4286 | 0.3065 | 1.0e-3 | 0.3697 |
| 4 | 0.6944 | 8.8e-4 | 0.6203 | 0.6327 | 8.9e-4 | 0.5463 |
| 5 | 0.8496 | 6.0e-4 | 0.7594 | 0.8692 | 5.9e-4 | 0.6881 |
| 6 | 0.8559 | 4.3e-4 | 0.8425 | 0.8979 | 4.2e-4 | 0.7747 |
| 7 | 0.7782 | 3.3e-4 | 0.8871 | 0.8191 | 3.2e-4 | 0.8214 |
| 8 | 0.6590 | 2.6e-4 | 0.9094 | 0.6975 | 2.5e-4 | 0.8447 |
| 9 | 0.5286 | 2.1e-4 | 0.9198 | 0.5686 | 2.0e-4 | 0.8559 |

Tail: every slot value lies in [0, f(1)], so |Σ_{k>9}| ≤ f(1) Σ_{k>9} τ_k = 0.8231 × 0.02857 = 0.0235 (proved bound, the
production colour tail). Hence u₃(³H) ∈ [0.896, 0.943] and u₃(³He) ∈ [0.832, 0.879] dimensionless, that is
**4.08 to 4.29 MeV (³H) and 3.78 to 4.00 MeV (³He)** in U-1. The increments halve each level (τ ratio 0.571), so the
values sit near the top of these intervals (a pattern, not a bound).

**Verdict.** The sign question is settled: the Brunnian letter's connected u₃ is positive at every colour reached and in
the limit. The size is not right. AME's connected u₃ = B₃ − 3B₂ is 1.81 MeV (³H), 1.04 MeV (³He), mean 1.43 MeV, so the
full-strength Borromean coupler gives 2.3× (³H) to 3.8× (³He) too much, and its ³H − ³He split (0.30 MeV) is the nuclear part only (no
Coulomb in this chart). We do not tune a strength to close it (no fitting). What the result does fix: a pairwise-trivial
three-body letter is a sufficient carrier of a positive u₃ in the centre chart, so the missing datum of §4 narrows to the
**weight** of the Brunnian channel in the nucleus word, which the corpus does not yet derive.

**Complementary mechanism (M5, PR #11420, `computations/probes/mtower/m5_connected_sum_probe.py`):** the centre chart is
strictly sub-multiplicative under connected sum (R̂^Z(W₁#W₂)/(R̂₁R̂₂) = 0.73 to 0.99 at k = 1..3; herm is exactly
multiplicative). So any #-decomposable part of a bound word that the piece split does not separate also reads as
anti-bound. M5 later checked that production's bound pieces bond(0) + shifted(Y,1) share two strands, so they are not braid
connected sums and this mechanism does not act on them. The P-cell sign rests on the spectator dilution D of §2.

**⁴He, F9c's four-body Brunnian `B4-Com` (commutator of commutators), k = 1** (`m1_brunnian_centre_probe.4He.K1.out.txt`):
centre x(split) 0.2338, x(+coupler) 0.2755, so u₄ = −0.0372 (herm −0.00036). It anti-binds in both charts. So the
three-body Borromean letter binds and this four-body letter does not, at the colours reached.

**⁴He by the block route, any number of cables** (`computations/probes/mtower/m1_brunnian_block4_probe.py`, left-comb
basis ((c₀c₁)_{e₁}c₂)_{e₂}…; each pure generator A_g^± = σ_g^{±2} is built once as an arb_mat on the path basis; output
`m1_brunnian_block4_probe.4He.K5.out.txt`; k = 5 took 59 min). It reproduces the direct k = 1 value exactly.

| k | x(split) | x(+B4-Com) | u₄ cumulative |
|---|---|---|---|
| 1 | 0.2338 | 0.2755 | −0.0372 |
| 2 | 0.1578 | 0.2724 | −0.1153 |
| 3 | 0.3029 | 0.2499 | −0.0917 |
| 4 | 0.6583 | 0.1329 | +0.0503 |
| 5 | 0.9087 | 0.0391 | +0.1903 |

The sign flips to binding at k = 4. Tail past k = 5: |Σ_{k>5}| ≤ f(1)Σ_{k>5}τ_k = 0.8231 × 0.2942 = 0.242 (proved). So
u₄ ∈ [−0.052, 0.432] dimensionless, that is **at most 1.97 MeV** in U-1 (at k = 4 the bound was 2.06 MeV). B4-Com is Brunnian on four cables, so its whole
binding is the connected u₄, and AME's u₄ is ≈ 9.24 MeV. **The four-body Brunnian letter therefore cannot carry ⁴He's
connected four-body binding: it gives at most 21 % of it, whatever the higher colours do.**

**Search for a derived weight of the Brunnian channel (§4 open datum).** Corpus grep (folio, skills, qou-mass, Library) for
Borromean / Brunnian / L6a4 with weight, amplitude, coefficient. Result: no inter-nucleon Brunnian weight is derived on file.
The nearest items are intra-nucleon: the Borromean observable's normaliser F_Bor = |tr_M(β_Bor)|/y_(3)(q) and
c_sign = [3]_q! q⁻³ (`f-bor-borromean-observable`, `proton-normaliser-kl-coordinate`, the latter a conjecture), and the
census assignment L6a4 ↦ ³He (`binding-knots-visual-inventory-table2-data`), which names the link but gives no amplitude.

**Deriving one from the algebra** (`computations/probes/mtower/m1_brunnian_weight_probe.py`, output `.K5.out.txt`). Model:
the nucleus word is split·((1 − w)·1 + w·β), which is linear in the channel traces t_J. Three candidates were set out
before any comparison with AME:
(a) the Markov (Ocneanu) expectation of β in the split nucleus, ρ_k = Σ_J [J+1] t_J(split·β) / Σ_J [J+1] t_J(split);
(b) the Plancherel / Haar–KMS average Σ_J μ_J t_J/d_J. This is the same number as (a): μ_J = [J+1]d_J/[k+1]ⁿ, so
Σ_J μ_J t_J/d_J = Σ_J [J+1] t_J/[k+1]ⁿ, and the normalisation cancels in the ratio (the block form of the quantum trace,
GHJ Ch. 2);
(c) the Jones–Wenzl cabling normaliser. On a cable coloured J this is 1/[J+1] per channel, and the coupler has writhe 0,
so the twists cancel. It also reduces to (a).
So there is one candidate, and it is not a weight. ρ_k at q₀ is 0.720, −0.076, 5.6·10³, −1.2·10⁹, 6.8·10¹⁴ for ³H at
k = 1..5 (³He alike). It changes sign and grows without bound, because the Markov state on the Hecke algebra at real
q₀ > 1 is not positive on braid words. **Blocked.** The exact missing datum is a positive state on the cabled Hecke
algebra at q₀ (or a unitary normalisation of the braid letters) in which the coupler's share is a number in [0, 1]. Nothing
was tuned and no AME comparison was made with ρ_k. ⁴He k = 5 was rerun afterwards (table above).

**The polar (unitary) normalisation** (`computations/probes/mtower/m1_brunnian_unitary_probe.py`, output `.K8.out.txt`).
At real q₀ each R-letter is diagonal on channels with real eigenvalue ±q^{…}. Its polar part is sign(λ), and the q-6j
recoupling (with the √([e+1][g+1]) normalisation) is orthogonal for q > 0. So the polar coupler β_u acts orthogonally on
every multiplicity space (the check ⟨β_u β_u⁻¹⟩ = 1 holds at every k). In the positive Plancherel state on the cabled
space, ⟨β_u⟩ = 0.996, 0.927, 0.653, 0.283, 0.100, 0.042, 0.025, 0.018 for k = 1..8: bounded, as required. This agrees with the
sibling "Find a positive basis for nucleon bond words", which finds the nucleon states positive at q₀ (tr V³ > 0 on both
blocks). The sign trouble comes from the coupler word, not the nucleons.
Readings stated before any comparison:
- w_disp = (1 − ⟨β_u⟩)/2 = ⟨|β_u − 1|²⟩/4 (mean squared displacement) and w_born = 1 − ⟨β_u⟩² (Born). Each is the
  weight in split·((1 − w) + wβ) with the real β.
- The polar letter itself, split·β_u, with no weight.

u₃ cumulative to K = 8 (dimensionless; proved tail past 8 is ±0.0417):

| reading | ³H | ³He |
|---|---|---|
| w = 1 (real β) | 0.909 | 0.845 |
| w_disp | 0.684 | 0.636 |
| w_born | 0.757 | 0.702 |
| polar letter β_u | 0.596 | 0.590 |

Structural finding: the real coupler's channel traces are 10³–10¹⁵ times the split's from k = 3 on, so in the mixture any
weight that is not exponentially small gives the same high-colour increments (w_disp and w = 1 differ by under 1e-7 per
level for k ≥ 4). The weight acts only at k ≤ 3. In U-1 the polar letter gives u₃ ∈ [2.52, 2.90] MeV (³H) and
[2.49, 2.87] MeV (³He); w_disp and w_born give 2.9–3.6 MeV. AME gives 1.81 and 1.04 MeV. **Every reading still over-binds,
by 1.4× to 3.5×.** No reading is wired, and none is preferred by its miss. The excess comes from f(x(split)) at k ≥ 4,
where the split nucleus's chart rises to ≈ 0.85 and any coupler drives the coupled chart close to 0. The missing datum is
therefore sharper: a reason why a three-body letter should not collapse the coupled chart at high colour.

**M5's Cauchy–Schwarz share as the weight** (`computations/probes/mtower/m1_brunnian_share_weight_probe.py`, output
`.out.txt`). M5 (PR #11701, `QOU/MassTheory/CouplerShareCauchySchwarz.lean`) shows the Markov state is positive at q₀:
the letters are symmetric and the block weights [J+1] > 0. So the unbounded ρ_k above says only that β is not a
contraction. M5's bounded share is s_k = τ(Sβ)²/(τ(SSᵀ)τ(βᵀβ)) ∈ [0, 1]. M5's K = 3 values: ³H 4.06e-3, 2.09e-9,
5.26e-12; ³He 5.62e-3, 1.32e-9, 2.00e-10. With w = s_k in the mixture, u₃ to K = 3 is 3.72e-4 (³H) and 5.10e-4 (³He)
dimensionless, that is about 2 keV. The full coupler gives 0.43 and 0.37 at the same K. The share is so small that
s_k·|ρ_k| stays well below 1 through k = 3, so the coupler barely enters. M5's later run gives ³H s_k = 3.5e-19, 7.5e-30, 6.3e-44, 1.6e-61 (k = 4..7)
and ³He 2.8e-16 (k = 4). s_k falls like q^{−O(k²)}, faster than |ρ_k| grows. Through k = 7, u₃(³H) stays at 3.7214e-4
(the change from k = 4 on is below 1e-10). So this reading converges to u₃ ≈ 3.7e-4 (³H) and 5.1e-4 (³He), about
1.7 and 2.3 keV, roughly 1000× below AME. This is recorded, not chosen, and a scored row would need Carl's tap. With
the earlier readings, the derived readings now bracket AME: the unweighted ones over-bind (1.4–3.8×) and the share one
nearly removes the binding.

**Why the real coupler drives the coupled chart to ≈ 0** (`computations/probes/mtower/m1_brunnian_channel_anatomy_probe.py`,
output `.K6.out.txt`, ³H). Write x = (Σμr)²/((Σμ)(Σμr²)) with r_J = t_J/d_J and μ_J = [J+1]d_J. Two effects act together.
(i) Magnitude: the coupled word's block coefficients r_J grow like q^{O(J²)} on the middle channels (at k = 5, r_21 ≈ 1.9e22
against ≈ 5e5 for the split), so S₂ = Σμr² rises by 1.3e10, 1.2e21, 6.5e32, 4.0e45 at k = 3..6. The coupler has writhe 0,
but its R-eigenvalues ±q^{(c(c+2)−a(a+2)−b(b+2))/4} do not cancel channel by channel once the q-6j recoupling mixes
them. (ii) Sign: the r_J alternate in sign across J, and Σμr keeps only 4–7 % of Σ|μr| (k ≥ 3). Together these give
x ≈ 1e-3 to 4e-4.
With the polar coupler (|λ| set to 1, recoupling kept), (i) is gone: S₂ falls to 0.09–0.99 of the split's, and only the
sign cancellation is left (Σμr keeps 20–100 % of Σ|μr|). The coupled chart stays at 0.25, 0.15, 0.12, 0.017, 0.18, 0.09
for k = 1..6 and does not collapse. So **the collapse to 0 is the non-unitary size of the R-matrix at real q₀**, not
the three-body topology. The over-binding that remains with the polar letter (2.5–2.9 MeV against 1.81) comes from the
split nucleus's chart rising to ≈ 0.85 at k ≥ 5, while any scrambling coupler holds the coupled chart near 0.1–0.2.

**Lean (`QOU/MassTheory/CouplerChartCancellation.lean`, sorry-free, axioms propext / Classical.choice / Quot.sound,
over an ordered commutative ring).** Statements in words:
- `chart_le_cancel_sq`: for weights μ_J ≥ 0, if |Σ μ_J r_J| ≤ c · Σ μ_J |r_J| (c is the cancellation ratio), then
  (Σ μ r)² ≤ c² (Σ μ)(Σ μ r²). In chart terms the centre chart is at most c². Check against the probe: the real coupler's
  c = 0.0659, 0.0562, 0.0464, 0.0406 (k = 3..6) give c² = 4.3e-3, 3.2e-3, 2.2e-3, 1.6e-3, above the observed x = 9.8e-4,
  8.8e-4, 6.0e-4, 4.3e-4. The polar coupler at k = 4 has c = 0.196, c² = 0.038 ≥ x = 0.017.
- `abs_trace_le_card`: an orthogonal block (Uᵀ U = 1) has |tr U| ≤ its dimension. `abs_weighted_trace_le`: with
  block weights w_J ≥ 0, |Σ w_J tr U_J| ≤ Σ w_J dim_J, so an orthogonal coupler's normalised expectation in any positive
  state lies in [−1, 1]. This is the polar coupler, provided its recoupled letters are orthogonal (checked numerically:
  ⟨β_u β_u⁻¹⟩ = 1 at every k; the orthogonality of the normalised q-6j matrices at q > 0 is the standard input).
- `sq_ne_one_of_pow`: a one-channel letter ε qᵉ with ε² = 1, e > 0 and q > 1 has square ≠ 1, so it is not orthogonal.
  The real coupler's letters are of this form on every channel with nonzero Casimir difference.

**Why the split nucleus's chart is high at k ≥ 4: fusion gain** (`computations/probes/mtower/m1_split_chart_fusion_gain_probe.py`,
output `.K8.out.txt`, ³H = p ⊗ n ⊗ n). Each nucleon's own 3-strand chart falls with colour: x(p) = 0.39, 0.25, 0.35, 0.47,
0.41, 0.36, 0.32, 0.28 and x(n) = 0.36, 0.29, 0.47, 0.28, 0.19, 0.14, 0.11, 0.08 (k = 1..8). The nucleon block
coefficients show the same q^{O(J²)} growth on middle channels (at k = 8, r_12(p) ≈ 2.4e7). The split word's chart is
0.26, 0.21, 0.40, 0.69, 0.85, 0.86, 0.78, 0.66, so the fusion gain x(split)/(x(p)x(n)²) is 5.0, 9.7, 5.1, 18, 57, 121, 214,
321. Data processing (`CentreFusionDataProcessing.chiSum_fused_le_mul`) proves only that the gain is ≥ 1. Its size comes
from fusing three far-from-Plancherel distributions through the Markov kernel, which pulls the fused distribution towards
Plancherel. So the rise of x(split) is not the nucleons approaching Plancherel (they move away). It is the fusion average,
and it peaks at k ≈ 6 and then falls as the nucleons' own collapse wins.
Consequence for u₃: the over-binding has two non-unitary sources, the coupler's (above) and the nucleons'. The polar
reading has so far been applied to the coupler only. Applying it to the nucleon words as well is the consistent test, and
it is the next step.

**Polar reading on the nucleons as well** (`computations/probes/mtower/m1_polar_nucleon_probe.py`, output `.K9.out.txt`).
The engine's nucleon letter is L = αB σ_E + (β/B) σ_E⁻¹ with σ_E = s_k R and s_k = q^{k(k+2)/2}. This was checked: the
engine's one-letter channel traces are s_k times the block route's R traces, ratio 1.1694 = q₀^{3/2} at k = 1 and
1.5180 = q₀⁴ at k = 2. On channel c of its strand pair, L is the scalar L_c = αB s_k λ_c + β/(B s_k) λ_c⁻¹, and its polar
part is sign(L_c). This is the polar decomposition of the letter operator, the same reading as σ ↦ sign(λ) for the
coupler. Validation: the block route with the real L_c reproduces the engine's nucleon channel traces on every channel at
k = 1, 2 (difference 0 at working precision). With polar nucleons and the polar coupler:

| k | polar split x | polar coupled x | u₃ cumulative |
|---|---|---|---|
| 1 | 0.4467 | 0.4423 | 0.0036 |
| 2 | 0.3751 | 0.3309 | 0.0322 |
| 3 | 0.3346 | 0.1368 | 0.1220 |
| 4 | 0.2942 | 0.0114 | 0.2062 |
| 5 | 0.2612 | 9.2e-4 | 0.2538 |
| 6 | 0.2336 | 4.6e-4 | 0.2793 |
| 7 | 0.2115 | 1.8e-4 | 0.2928 |
| 8 | 0.1937 | 2.9e-4 | 0.3000 |
| 9 | 0.1796 | 6.7e-5 | 0.3038 |

With the proved tail past 9 (≤ 0.0235), u₃ ∈ [0.280, 0.327], that is **1.27 to 1.49 MeV in U-1, the same for ³H and ³He**.
The sign-only letters forget the p/n difference, because the two nucleon words differ only in letter magnitudes. AME's
connected u₃ is 1.81 (³H) and 1.04 (³He) MeV, mean 1.43. This is the first reading on file that is neither 2–4× too large
nor 1000× too small, but see the next paragraph: the polar reading is not a braid invariant. It is reported in the order it was derived (the reading was fixed before the comparison, as the
consistent completion of the coupler-only polar test) and nothing is wired. Open points: (i) the polar reading is not yet
shown to be Markov compatible or presentation independent, since sign(L_c) is taken letter by letter; (ii) the p/n split
is lost; (iii) a production row needs Carl's tap.

**The polar reading is not a braid-group representation** (`computations/probes/mtower/m1_polar_braid_relation_probe.py`,
output `.K4.out.txt`). On three cables of colour k I compared full matrices on every channel. With the real letters, the
braid relation σ₀σ₁σ₀ = σ₁σ₀σ₁ and B3-Bor = B3-Com (Lean `bor3_eq_com3`) hold exactly, k = 1..4. With the polar
letters (sign(λ), q-6j recoupling at q₀) both fail. The largest entry difference is 0.016, 0.064, 0.18, 0.35 for the
braid relation and 0.019, 0.074, 0.16, 0.30 for Bor vs Com, at k = 1..4. The polar letters combine eigenvalues at q = 1
(signs) with recoupling at q = q₀, which is inconsistent. So the polar u₃ values above (1.27–1.49 MeV with polar
nucleons, 2.5–2.9 MeV with the polar coupler only) depend on the word chosen, not only on the braid. They are not
invariants and are not candidates for production as they stand. A consistent unitary version needs the letters and the
recoupling at the same unitary point, i.e. q on the unit circle. That is a change of master parameter and only Carl can
make it.

**Shadow probe at a unitary point** (`computations/probes/mtower/m1_unitary_q_probe.py`, output `.K6.out.txt`; exploratory
only, q₀ is unchanged and nothing is wired). Take q = e^{iθ} with θ = log q₀ = 0.10434, the rotation t ↦ it of q = eᵗ.
The q-6j recoupling is implemented by the Racah formula for complex q. At real q₀ it matches the engine's recoupling to
1e-40. At the unitary point, on three cables of colour k = 1..6, the braid relation and B3-Bor = B3-Com hold to 1e-40, and
the coupler is unitary on every multiplicity space (U†U = 1 to 1e-39). So letters and recoupling taken at the same
unitary point give a consistent, bounded reading, which the polar reading does not. The coupler's normalised expectation
(cable-colour Plancherel weights) is real: 0.9986, 0.9748, 0.8505, 0.5090, 0.0433, −0.0479 for k = 1..6.
A u₃ at this point needs three more pieces, each a modelling choice to be settled before any comparison: the nucleon Hecke
words at complex q (their coefficients are polynomials in h, which becomes imaginary), the centre chart on complex
traces (Σ[J+1]|t_J|²/d_J), and the slot function f at |q| = 1.

**u₃ at the unitary point, and where it stops** (`computations/probes/mtower/m1_unitary_q_u3_probe.py`, output
`.K6.out.txt`; shadow only, q₀ unchanged, nothing wired). The three pieces above are read off the production formulas with
no new choice: each nucleon letter keeps its exact coefficient class d/h ∈ {0, −1, −½}, i.e. (α, β) ∈ {(1,0), (0,1), (½,½)},
in the engine form αBσ + (β/B)σ⁻¹ with B·s_k = 1/θ_k (θ_k the ribbon curl on V_k ⊗ V_k; checked equal to the engine's
framing at real q₀ for k = 1..3, and the nucleon traces match the engine to 1e-40); the chart is the E_Z†E_Z form; f is
the defining series Σ(−1)ⁿ⁻¹xⁿ/(n[n]_q). Results (U-1 units, tower weights τ_k = [k+1]/[2]ᵏ):

| k | ³H x(split) | ³H x(+Bor) | ³H u₃ cum | ³He u₃ cum |
|---|---|---|---|---|
| 1 | 0.4137 | 0.3542 | 0.0503 | 0.0527 |
| 2 | 0.1891 | 0.0397 | 0.1561 | 0.1494 |
| 3 | 0.0575 | 3.7e-4 | 0.1839 | 0.1651 |
| 4 | −6.3e-4 | −1.3e-4 | (invalid) | (invalid) |

At k ≥ 4 the chart goes negative. Reason (exact): the trinucleon lives on 9 cables of colour k, so the channels run up
to J = 9k and the chart uses [J+1]_q = sin((J+1)θ)/sin θ, which is positive only for J+1 < π/θ = 30.11. At k = 3 the top
channel has [28] > 0; at k = 4 it reaches [37] < 0. So at a unitary q that is not a root of unity, the Plancherel weights
are not a positive measure past J+1 = 30, the chart is not a fidelity, and data processing fails. This is the standard
fact that a unitary (positive) braided category at |q| = 1 exists only at roots of unity, after truncation to level ℓ
(Wenzl; Turaev, *Quantum invariants*, ch. XI). Through k = 3 the reading is valid: u₃ ≈ 0.184 (³H) and 0.165 (³He) U-1
units, but not converged (the k = 3 term is still 0.028), and the tail beyond k = 3 cannot be read in this chart.
Datum left open: a positive state at |q| = 1 for all colours, which needs a truncation (a root of unity and a level).
Picking one is a master-parameter question, not a probe choice.

**The cycle-closing cell factor: the `q²` residue is a skein change of basis** (Lean
`QOU/MassTheory/ClosingCellCrossingSkein.lean`, sorry-free, axioms `propext`, `Quot.sound`; Carl's card 2026-12-11
"Cycle-closing cell factor"). The Dec 6 audits (`2026-12-06-edge-share-markov-property.md`,
`2026-12-06-edge-share-closing-handle.md`, `2026-12-06-edge-share-final-derivation-attempt.md`) derive one z_D step per
added strand. For a triangle that closes an existing cycle they leave open which object supplies the factor
z_D·[2] = q² by which the production weight exceeds the disc (cup-cap) value τ(e) = 1/[2]. That factor does not come
from framing. The Hecke generator and the Temperley–Lieb cap satisfy σ = q·1 − e, so for any trace with τ1 = 1 and
τ(e)[2] = 1: τ(σ) = q²τ(e) (`trace_crossing_eq_qsq_trace_cap`, which is q[2] − 1 = q²), τ(σ)(q²+1) = q³ (`trace_crossing_zD`)
and τ(e) = q − τ(σ) (`trace_cap_eq_split_sub_crossing`). So "one Markov step per closing triangle" is "one crossing per
closing triangle", and the disc reading is the cap. In the basis {1, σ} of the connected-channel rule that Carl wired for
the deuteron (`DeuteronConwaySkeinJet.connected_part_cube`), a crossing is entirely connected (weight z_D), while a cap
is the split term q·1 minus one crossing, so its connected part is −z_D. The trace alone does not fix which letter a closing cell
carries. The owner ruling of 2026-12-07 (`docs/coordination/owner-rulings.md`, N11 merged into N35/N36) does: the bond
word is the cup–cap e = q − σ. So under the ruled bond word a cycle-closing cell carries caps, not a crossing, and the
production per-triangle z_D is the crossing reading. The two differ by exactly the q² above. The exact cycle term with
the ruled cup–cap word is computed in PR #13472 (`docs/audits/2026-12-11-cupcap-cycle-term.md`, Lean
`QOU/Nuclear/CupCapCycleTerm.lean`): trees are additive, the triangle reduces to Y = e₁ + e₂ − q e₂e₁ − q⁻¹e₁e₂ on the
middle nucleon, and the ⁴He 4-cycle closes into a Hopf link. No number is compared and nothing is wired.

**Why a Brunnian letter isolates u₃ (Lean, PR #11646, `QOU/Core/BraidCounit.lean`, "Find braided Leibniz calculus
literature" thread):** `kappa3_brunnian`: if the connected two-point function κ₂ vanishes on all three pairs, then
κ₃(x,y,z) = ε(xyz) − ε(x)ε(y)ε(z), the defect of discarding after the three-strand fusion. `kappa3_centre_pos` gives a
sufficient sign condition in a commutative (block) chart: κ₃ > 0 if every block's centred triple product is ≥ 0 and one is
> 0. For E_Z on the noncommutative product, use `kappa3_brunnian` with ε directly.

## Literature

- I. Csiszár, *Information-type measures of difference of probability distributions and indirect
  observations*, Studia Sci. Math. Hungar. 2 (1967): data processing for f-divergences (χ² is the
  f-divergence with f(t) = (t − 1)²).
- M. Pimsner, S. Popa, *Entropy and index for subfactors*, Ann. Sci. ÉNS 19 (1986): conditional
  expectations on towers of algebras and the information they discard.
- V. F. R. Jones, *Index for subfactors*, Invent. Math. 72 (1983); Goodman–de la Harpe–Jones (1989),
  Ch. 2: the Markov property of the trace on `H_n ⊂ H_{n+1}`.
- Library rescan (grep of all 949 Library entries for chi-square, data processing, f-divergence,
  conditional expectation, Pimsner, Ursell, three-body force). Relevant hits:
  Pimsner–Popa itself (`library/…/asens-1986-4-19-1-57-0`, the entropy of a conditional expectation
  is the information it discards, the same direction as §1); *On orthogonal systems, two-sided bases
  and regular subfactors* (arXiv 1904.05612: conditional expectations and their Pimsner–Popa bases);
  *Cluster expansions: necessary and sufficient convergence conditions* (J. Stat. Phys. 2022, the
  Ursell bookkeeping of §4); *Nuclear effective field theory: status and perspectives*
  (arXiv 1906.12122) and *Modern theory of nuclear forces* (arXiv 0811.1338): in chiral EFT,
  two-nucleon forces alone under-bind ³H and ⁴He and a three-nucleon force is required. That is the
  same shape as the missing positive `u₃` here. No Library paper treats chi-square or data
  processing on Hecke towers.

## Status

- Lean: `QOU/MassTheory/CentreFusionDataProcessing.lean`, 10 declarations (2 definitions, 8 theorems), sorry-free, axioms
  `[propext, Classical.choice, Quot.sound]`, ordered-field base ring.
- U-mb stays open, with the missing datum named in §4. The P-cell flag from #11420 is explained.
- Owner card (23:26Z, `cmsg_01CLiYvjTLE97k3bqmy2GDQM5b14PGe7UurfMxYtS4ShsZ`): **"Yes, common strand space (b = L)"**. Wired in
  `computations/mtower_colour_fidelity.py` (backup `QOU_MTOWER_BOND_REF=per_piece`). K = 20, unit U-1:

  | nucleus | P cell before | P cell after | G cell before | G cell after | AME |
  |---|---|---|---|---|---|
  | ²H | −0.555 | 2.375 | 0.522 | 1.112 | 2.225 |
  | ³H | — | 4.751 | 1.044 | 2.224 | 8.482 |
  | ³He | — | 4.049 | 1.044 | 2.224 | 7.718 |
  | ⁴He | −1.971 | 6.424 | 1.565 | 3.335 | 28.296 |
  | ¹²C | — | 22.619 | 5.74 | 12.230 | 92.162 |

  P-cell ratios: ³H/²H 2.000, ³He/²H 1.704, ⁴He/²H 2.704. The G cell stays at 2, 2, 3. These are forward values, not a reason
  for the choice.
- **Scope correction (after M5, 2026-12-04 23:36Z):** the card said this "restores Markov compatibility that herm had". That
  overstates it. The common-strand reading removes the idle-strand (inclusion) artefact only. E_Z is also not invariant
  under Markov stabilisation `W ↦ W σ_n^{±1}` (M5: meson σ₀² vs electron σ₀σ₁σ₀ give R̂₁ 1.03 vs 1.98; qou-jkyz). No
  production piece contains a stabilisation, so the scored rows are unaffected.
