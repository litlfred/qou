# Averaging over cable/braid levels instead of one selected level: preregistration (issue 13793, PR 13794)

Owner 14:19Z: braid averaging over cables was done elsewhere in the corpus and may be missing here; with no single interaction selected at sub-Planck scales, average. Written and committed before scoring. Scope (a); nothing wired.

## (a) Corpus results found (read, not extended)
- `2026-12-06-vertex-average-strong-em-and-consumers.md`: vertex-average rule (handed factor 1/(1+tanh(w ln q)); unhanded vertices factor 1; Gibbs reading, composition multiplies).
- `2026-12-06-edge-share-gibbs-level-average.md`: handed edge as a Gibbs LEVEL average E[z_D^K], K uniform on the levels the trace admits (reason for the two-cell switch).
- `2026-12-05-braided-averaging-connected-channel.md`: relabelling average over A! labellings, weights mu(v) = q^{2 l(v)} / [A]_{q^2}! (primary), uniform arm.
- `2026-12-07-colour-k-cable-symmetriser.md` (+ Lean): cable symmetriser Sym absorbs the cable algebra; q-weights q^j.
- `2026-12-12-n15-average-is-k0-additivity.md`: the only mean linear on K0 is the arithmetic mean.
Literature (title level, `2026-12-06-braided-averaging-characters-lit-review.md`): Markov traces and Hecke averaging; not re-fetched.

## (b) Where the diatomic work selected one interaction
1. Shell depth: p-bar = (p1+p2)/2 picks ONE level (the mean period) and applies one step factor. A level average would average the step factor over the levels K = 1..p of each atom, then over the two atoms.
2. Bond order n: single selected ansatz (N2 3, CO 3, O2 2, halogens 1, NO 2.5 which is already a resonance average). Not used in the r_e rule; not changed here.
3. Bond length itself: one |Q| step per shell, not an average over cabled strands.

## (c) Averaged maps (fixed now)
r_e / a0 = (|Q|/alpha) * Fbar(p1,p2), Fbar = mean over the two atoms of E_mu[1 + c * l], l = 0..p-1 the level index (l = K-1), with weights
- U: mu uniform; Q+: mu(l) proportional to q^{2l} (corpus primary weight); Q-: mu(l) proportional to q^{-2l}.
c in {1/r, 1/2, 1/q, 1, q, r}, r^2 = q+1+1/q. 3 x 6 = 18 maps. Control A0: current rule 1 + (1/r)(p-bar-1).
Molecules: the 10 in-sample plus HBr, HI, ICl, Li2, Na2 (15). Report passes (15%) on 15 and on the 13 non-alkali. alpha is only the unit conversion.

## Contamination
All molecules seen; the c list is QOU constants. The control already passes 13 of 13 non-alkali, so an averaged map can only match or lose on them; the question is whether averaging gives a corpus-consistent form with the same quality.

## Predictions fixed now
P1: U with c = 1/r undershoots (levels average to (p-1)/2: halves the step); it passes at most 7 of 13 non-alkali. U passes best with c about 2/r = 1.15 (c = q or 1 nearest), at most the control's 13.
P2: Q+ raises the mean level above (p-1)/2 only slightly (q^2 = 1.232), so Q+ behaves like U shifted by under 10%; Q- lower.
P3: no averaged map beats the control; if one ties it with a corpus constant, that is recorded as an equivalent reading, not a gain.
P4: the alkali dimers still fail under every averaged map (mean period is not their problem).
