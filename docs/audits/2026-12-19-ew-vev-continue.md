# Electroweak-vev fixed point: third pass on the open premises (2026-12-19)

This continues [2026-12-18-ew-vev-attack.md](2026-12-18-ew-vev-attack.md) (PR #15477, merged) for the conditional row
`ident:electroweak-vev-fixed-point`, at the owner's request ("Continue all", 2026-12-19 00:46Z). Three agents ran, one
per open premise. Each wrote a preregistration before any computation. No measured value enters any derivation, and
nothing is fitted. **No production number changes.** One Lean module is added, by owner decision (card
`cmsg_01CLiYvjTLE97k3bqmy2GDQMBS4Cyvma7GFXGrDsxFTtTa`, "Audit plus the DBL Lean").

The sign ledger on main now records one bit (χ) plus the N37 convention (owner tap, 2026-12-18 21:11Z). That replaces the
earlier "two bits, record both, adopt none". Nothing below adopts a value of χ.

## 1. χ through the β⁻ crossing (agent BETA): negative

**Question.** Does the β⁻ vertex, a positive crossing tied by N5 to the observation "the neutron β⁻-decays", fix the
vev tree's unit twist q directly, through the W carrier T(2,4)?

**Answer: no.** Exact over ℚ(q):

- **No W inside the β⁻ vertex.** The closure of (σ₁σ₂)⁵ = T(3,5) has one component, so it has no T(2,4) sublink and no W
  leg. Its Hecke top coefficient has no [4] factor. A σᵢ⁴ run appears in only 4 of the 64 positive representatives, so it
  is not canonical.
- **The W leg has the opposite sign.** The corpus word for W⁻ is σ⁻⁴, and n → p W⁻ is the physical leg. A W-letter
  dictionary would therefore give χ_vev = −χ_EM, which contradicts the same-orientation clause.
- **No vev carrier carries degree 1.** Every eigen-unit of σ^{±4}, σ^{±6}, σ^{±8} has degree ±4, ±6 or ±8. A readout
  with ρ(mir w)(q) = ρ(w)(q⁻¹) on a mirror-closed carrier set is bar-even, but q·B is not bar-even at q₀ ≠ 1.

The EM tree is tied because its q sits on a process word, T(3,5), whose mirror is a different process (β⁺). The vev tree
contains no process word.

**Premise, renamed (not adopted):** `VevUnitTwistIsProcessLetter`. A direct tie needs (i) a process word inside the vev
tree, and (ii) a dictionary from its crossing letter to the Haar ordering h(δα) or h(αδ).

**Flags.**
- The 2026-12-04 audit says β⁻ fixes the product of the N24 sign and χ, not χ alone.
- `beta-decay-skein.md` calls T(3,5) "the weak-force torus knot", while other folio files say it is not the weak carrier.

## 2. The loop sign, `EwLoopContentIsDoublet` (agent DBL): splits, and a new tension

The premise has two clauses.

- **Content (the loop runs over V).** This reduces to corpus statements. The N12 row derives Higgs ∈ V with y_H = 3y_Q
  from N34 and condition 3(b), and the N12/N26 carrier reading takes a carrier's two strands as the two weights of V.
- **Closure (through ε, value −[2], not through ev, value +[2]).** No named choice gives this. Once |H| = [2]/(8π) is
  fixed, "the closure is ε" is the same statement as σ = −1 (`sigma_eq_closure_sign`). Any derivation that uses it is
  therefore circular. **Premise, renamed:** `EwLoopClosedThroughEps`. The owner kept ε as a named premise (σ = −1) on 2026-12-19 01:09:45Z
(card `cmsg_01CLiYvjTLE97k3bqmy2GDQMEwEyAai33xN8tg5iF1GLS5`), so `EwLoopClosedThroughEps` is the named vev premise
with σ = −1. The owner-rulings row and the `HiggsCupCapChannel` label fix land in the W/Z/H thread's PR, which stacks on this one.

**New tension.** The corpus Higgs has y_H ≠ 0. A scalar u acting on V acts on V ⊗ V by u², so a u-invariant pairing
forces u² = 1 (`eps_closure_hypercharge`). Only the ev pairing V ⊗ V^∨ is invariant (`ev_hypercharge`). **If the vev
loop is the Higgs field, its hypercharge picks the + closure, so σ = +1, not the −1 in use.** The ε premise needs loop
content that is hypercharge-blind (V₀, or the Hopf carrier V₁), and the corpus does not name one.

**Candidates refuted as the source of the sign.**
- (a) Higgs doublet: it gives the content but the + sign.
- (b) Self-energy of the carrier: X = V₁⊗V₃⊗V₅⊗V₇ is real, ν₂ = +, and its magnitude is qdim X, not [2].
- (c) [2] = qdim V_½: every corpus mechanism that produces [2] (Tr K, the N13 Markov trace, the Hecke e-loop) is the +
  closure. The dressing [2]/2 is a normalised trace and cannot tell the two closures apart
  (`normalised_trace_closure_blind`).

**Lean.** [`VevDoubletLoopClosure.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/VevDoubletLoopClosure.lean)
is over a `CommRing` with an explicit inverse `q * qi = 1` (stage T2: the operators are plain functions on `Fin 2 → R`
and `Fin 2 × Fin 2 → R`, with no `Matrix` and no `Module`), and has no sorry. It proves:
- the ε snake identities, with ε loop −[2] and pivotal loop +[2] (`eps_eq_neg_pivotal`);
- the Hecke relation for the Jimbo braiding;
- **the corpus Hecke cup–cap q − σ is minus the ε cup–cap** (`hecke_cupcap_eq_neg`), so the corpus normalisation
  e² = [2]e is the + closure;
- the hypercharge lemmas, the closure-decides-σ lemma and the blindness lemma.

**Flags (owner).**
- `HiggsCupCapChannel` calls d = −[2] "the loop value", but its own e has loop +[2]. These are two normalisations of one
  cup–cap (e = −U).
- Axiom 5 says every monoidal gauge automorphism preserves ε. That forces u² = 1 for a scalar on V, while the corpus
  assigns y_V ≠ 0. So hypercharge is not such an automorphism, and the corpus does not say this.

## 3. N12: H/W = D⁴ against the folio's D¹ (agent N12T): the tension is real

The one sewing rule gives each carrier surface the weight D^{−χ}. Exact Seifert data, with the braid word and the
Alexander bound agreeing:

| carrier | link | genus | χ | weight |
|---|---|---|---|---|
| W | T(2,4) | 1 | −2 | D² |
| Z | T(2,6) | 2 | −4 | D⁴ |
| H | T(2,8) | 3 | −6 | D⁶ |
| H (alternative 4₁) | 4₁ | 1 | −1 | D¹ |

- **Forced reading.** Z/W = D², H/W = D⁴, H/Z = D². Minimal and canonical surfaces agree because the links are
  alternating.
- **Higgs = 4₁.** H/W = D⁻¹ (minimal surface) or D⁰ (capped).
- **Counting components only.** Z/W = D⁰.
- **The folio** (Z/W = D², H/W = D⁺¹) matches none of the 40 readings.
- **Parity lemma.** A surface bounded by a two-component link has even χ. So +1 needs a genus-2 knot, and the corpus
  offers none.
- The earlier note that L10n36 has genus 2 is correct, but L10n36 is only the lk = 0 lead (gap map §7h), not the N12
  carrier.

Data appeared only in a separate column that decides nothing. Status: **negative** for the folio's Higgs dressing,
whichever Higgs knot is ruled in. The owner ruled on 2026-12-19 01:09Z: label D¹ as fitted and add D⁴ as derived, in
`higgs-t28`. The thread that owns W/Z/H is doing that in its own PR, and nothing there changes here.

## 4. What the derived dressing gives for m_H (follow-on, 2026-12-19 03:50Z)

Replacing the fitted exponents in `higgs-t28` (D¹ against W, D⁻¹ against Z) by the derived ones (D⁴ against W,
D² against Z) multiplies both anchors by the same factor D³ = 1.0164345, D = [2]_{q₀}/2 at the proton q₀. Every other
factor (P₄/P₂, P₄/P₃, 6/5, C_loop) is left as the block states it. Recomputed at 40 digits (mpmath, inputs
m_W = 80.3692, m_Z = 91.1880 GeV as in the block):

| C_loop | dressing | m_H from W (GeV) | m_H from Z (GeV) | vs PDG 125.20 |
|---|---|---|---|---|
| 1 − (2/(3π))ℏ_q² | fitted D¹ / D⁻¹ | 125.2299 | 125.2086 | +0.024 % |
| 1 − (2/(3π))ℏ_q² | derived D⁴ / D² | 127.2880 | 127.2663 | +1.668 % (≈ 19σ) |
| none | fitted D¹ / D⁻¹ | 125.4913 | 125.4699 | +0.233 % |
| none | derived D⁴ / D² | 127.5537 | 127.5320 | +1.880 % |

The first row reproduces the block's 125.230 / 125.208 GeV. Two consequences, scope (a):

- **The W–Z anchor agreement survives the derived dressing** (the two anchors keep the same relative gap, 170 ppm in this recomputation), because
  H/W and H/Z both move by D³. The agreement tests the W → Z step, which was already derived (D²), not the Higgs exponent.
- **The derived exponent alone overshoots m_H by +1.67 %.** The match to the PDG window rests on the fitted exponent 1.
  This constrains the remaining factors (6/5, C_loop, the P-ratio) and does not exclude the T(2,8) carrier: a missing
  factor of D⁻³ (or an equivalent) would restore it, and none is derived.

- **The C_loop question no longer discriminates.** The three C_loop candidates span 125.03–125.23 GeV under the
  fitted exponent ([2026-12-13-higgs-braided-properties.md](2026-12-13-higgs-braided-properties.md)); times D³ they
  span 127.08–127.29 GeV, all at least +1.50 % from PDG. The `6/5 = dim H₃ / dim Z(H₄)` reading
  ([2026-11-28 audit](2026-11-28-higgs-algebraic-invariants-oqsu2-audit.md)) is unchanged by this; it is the product
  of 6/5, C_loop and D⁴ that misses.

- **The sewing rule alone gives 106.29 GeV.** Preregistered (project folder `mh-sewing-rule/`) before computing:
  dropping both underived factors, m_H = m_W (P₄/P₂) D⁴ = 106.295 GeV and m_H = m_Z (P₄/P₃) D² = 106.277 GeV,
  −15.1 % (≈ −172σ). Keeping 6/5 without C_loop gives 127.554 GeV (+1.88 %). So 6/5 is load-bearing and is not
  supplied by the sewing rule, and with the derived exponent no listed C_loop brings the product into the window.

No production number changes; nothing here is wired.

## 5. Is 6/5 a per-carrier rank factor? (follow-on, 2026-12-19 11:20Z)

The corpus reads 6/5 = dim H₃ / dim Z(H₄) = |S₃|/p(4) (`six_fifths_eq_S3_over_partitions4`). Preregistered
(project folder `mh-six-fifths-per-carrier/`) before computing: if 6/5 is the n = 4 value of a factor
r(n) = (n−1)!/p(n) carried by every carrier (W = T(2,4) → n = 2, Z = T(2,6) → n = 3, H = T(2,8) → n = 4), the
W → Z step must carry r(3)/r(2) = 4/3 as well. One map and one r were tested; no alternative was scored.

| Test | Value | vs PDG |
|---|---|---|
| m_Z/m_W = (P₃/P₂) D², no rank factor (corpus) | 1.1348070 | +170 ppm |
| m_Z/m_W with r(3)/r(2) = 4/3 | 1.5130760 | +33.4 % |
| m_H = m_W (P₄/P₂) D⁴ · 6/5 (H-only) | 127.554 GeV | +1.88 % |
| m_H = m_W (P₄/P₂) D⁴ · r(4)/r(2) = 12/5 | 255.107 GeV | +104 % |

Scope (a): 6/5 is not a per-carrier invariant on the slot ladder under this map. If it is categorical, it
acts only on the gauge → scalar step (spin 1 → spin 0), which is how `higgs-t28` uses it, and a derivation has
to come from that step. Nothing is wired.

## 6. Can 6/5 come from the gauge → scalar step? (follow-on, 2026-12-19 11:45Z)

Literature: at tree level m_W = g v/2 and m_H² = 2λv² (PDG electroweak review), so m_H/m_W carries the free
quartic λ and no rational spin-counting factor. Preregistered (project folder `mh-six-fifths-gauge-scalar/`):
on the 2-strand carrier the only object that separates spin 1 from spin 0 is the channel split of V⊗V in
H₂(q), symmetric (2) and antisymmetric (1,1). Each channel-weight ratio was scored in both orientations.

| Reading | ratio | inverse |
|---|---|---|
| S1 quantum dimension dim_q(1,1)/dim_q(2) = 1/[3] | 0.3285 (−73 %) | 3.044 (+154 %) |
| S2 Markov weight y_(1,1)/y_(2) at z_D | 0.3285 (−73 %) | 3.044 (+154 %) |
| S3 Molien weight (quick script; weights sum to 1.016, convention unverified) | 1.518 (+26 %) | 0.659 (−45 %) |

S1 and S2 coincide: at z_D the Markov weights on H₂ are the quantum dimensions. Scope (a): no spin-channel
weight of the 2-strand carrier is 6/5. The corpus's only proposed source, |S₃|/p(4), lives in the 3- and 4-strand
algebras, which T(2,2k) carriers do not reach. 6/5 stays underived. Nothing is wired.

## Files

Agent outputs (preregistrations, scripts, exact outputs) are in the project folder `ew-vev-attack-2026-12-18/{BETA,DBL,N12T}/`.
