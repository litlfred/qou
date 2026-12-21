# Colour (N34) versus convention D: which premises clash (2026-12-12)

Probe `computations/probes/colour_vs_convention_d/` (preregistration committed before the run, output `probe.out.txt`;
the output file also contains the printed output of the imported PR 12113 probe, which has no `__main__` guard).
Exact `Fraction` at the proton-pin q0. Scope (a), except the vanishing criterion (scope (b), Lean
`ocneanuWeight_conventionD_eq_zero_of_three_rows` is the N=2 case). Conditional only; nothing wired, nothing Derived.

## Literature first
Jones 1987 and Wenzl 1988: Markov traces on H_n(q) are the HOMFLY specialisations; the one for U_q(gl_N) is supported on
shapes with at most N rows (quantum Schur-Weyl duality, Jimbo; Kirillov-Reshetikhin). Ocneanu: tr_M = sum y_lambda chi_lambda.
So a trace killing three-row shapes is the sl_2 (Jones / Temperley-Lieb) trace, not a colour trace.

## Result
The Ocneanu weight y_lambda(z) has the cell factor q^(2i)(q^2-1-qz)+q^(2j+1)z. Its first cell of row N+1 vanishes iff
**z = z_N = q^(2N-1)(q^2-1)/(q^(2N)-1)**. N=2 gives q^3/(q^2+1) = z_D exactly. N=3 gives q^5/(q^4+q^2+1).
Probe (A=1..4, n=3A): P1-P6 all held. z_N kills exactly the shapes with more than N rows, normalises, and at z_3 is positive on
every shape with at most 3 rows, with the colour singlet (A,A,A) weight positive (0.0355, 0.00629, 0.00187, 0.000731 for A=1..4).
At z_3 the weight on <=2-row shapes is 0.965, 0.693, 0.398, 0.201 (at z_D it is 1): D hides the whole three-row sector, colour included.
The port cap 3/4 is not matched by any ratio computed here (singlet share of three-row mass 1, 0.020, 0.0031, 0.00091); no relation found (negative).

## Premises, by status
| Premise | Status |
|---|---|
| N34: Lambda^3 W = 1, dim_q W = [3]_q, colour singlet is the (A,A,A) block | definition (named choice) |
| Convention D: z = q^3/(q^2+1), kills >=3-row shapes | a choice of Markov parameter (ruled, weak channel); equals the N=2 member of z_N |
| Colour lives in the tower of H_{3A} acting on W^(x)3A | choice (structural reading of N34) |
| One trace tr_M serves colour and weak/mass channels | **unstated assumption; this is the clash** |
| Port cap min(1,3/deg) stands in for the singlet weight | production heuristic, not shown equal to a weight |

N34 and D do not contradict as definitions. They clash only through the assumption that a single Markov trace serves both
rank-3 colour and the rank-2 weak/TL channel. Distinct z_2 != z_3 (P6), so no single z gives a nonzero singlet and the TL truncation.

## Minimal consistent resolutions (all Conditional, none adopted)
- R1: D is the weak-channel trace (rank-2 doublet, z_2); colour uses z_3 on the same H_{3A}. Cost: the production mass/binding
  pairing, built on D, would need a colour-channel weight z_3 added; D-computed numbers are unchanged for the weak channel.
- R2: keep D everywhere; colour enters only through the port cap (current production). Cost: the singlet has weight 0, so
  the cap is a count with no weight behind it; "colour singlet" is not an observable operator in D's pairing.
- R3: a second pairing (not another z on H_n) combining z_2 and z_3 channels. Cost: new structure, nothing derives it yet.
Tests not done: whether tr_{z_3} replaces the cap in any binding cell (would need compute and a Lean class first); the Q_beta and g channels.

## Update 2026-12-19: R1 identification and the R2, R3 backups
Preregistration `PREREGISTRATION_BACKUPS.md`, probe `colour_vs_convention_d_backups_probe.py`, output `probe_backups.out.txt`. Scope (a), Conditional only.
- **R1 is already half-formalised.** PR 15694 (`slN_param_deck`, `sl3_param_deck`) states the sl_N Markov parameter as z*[N] = q^N; B1 held: this is exactly z_N above for N=2,3,4, so D is `slN` at N=2 and colour is `sl3`. What is not in Lean is the vanishing/positivity statement for z_3. PR 15731 shows the nucleon colour-k trace is Habiro's Borromean formula (Askey-Wilson type), a colour-label trace distinct from the Hecke-shape weight; whether it coincides with the z_3 singlet weight is not tested here.
- **R2 (cap is the colour):** B2 held as a negative: the 3/4 cap is not the z_3 singlet share (1, 0.020, 0.0031, 0.00091). The cap stays an unexplained count under D.
- **R3 (second pairing):** B3 held: tr_w = w*tr_{z2} + (1-w)*tr_{z3} is normalised and positive for 0<=w<=1, with singlet weight (1-w)*s_A. It adds a free parameter w that nothing in the corpus fixes; choosing it to match a measurement would be a fit, so R3 is not usable until w is derived. A first harness bug (B2 label inverted) was fixed before the reported run.

## Update 2026-12-19 (later): Habiro's colour-k trace is the D trace, not the z_3 trace
Preregistration `PREREGISTRATION_HABIRO.md`, probe `habiro_vs_z3_probe.py`, output `probe_habiro.out.txt`. Exact, scope (a), Conditional only.
On H_3(q) with explicit 2-dimensional (2,1) matrices (braid relation asserted), G = (s0 s1^-1)^3 (writhe 0):
**J_1(G) = [2]^3 * tr_{z_D}(G) exactly** (H1 held; both 8.1197844141611463...), while [2]^3 tr_{z_3}(G) = 8.1176198133... differs (H2, H3 held).
So the nucleon "colour-k" trace of PR 15731 is the Jones (sl_2) coloured trace, i.e. the D-family trace with k an sl_2 representation label.
It does not test the sl_3 trace and gives the QCD colour singlet no weight. The word "colour" in that block names a label of the D trace, not the
rank-3 colour channel of N34. Consequence for R1: the Habiro result neither supports nor refutes z_3; the z_3 singlet weight still has no
independent check. The k=1 case is checked only on 3 strands (H_3); k>1 not tested against z_N.

## Update 2026-12-19 (step 1 of the weight-to-cap plan): the cap is a strand count, not a weight
Read from `QOU/Nuclear/ProductionBindingHypotheses.lean` (docstring and class statement; the derivation file
`ThreeStrandPortCapDerivation` itself was not read in this pass). `ThreeStrandPortCap` states share d = min(1, 3/d), and an instance is
derived from three placement premises (one strand pair per bond, saturation, permutation invariance). The 3 is the number of
quark strands of a nucleon, i.e. the rank of W, which PR 15582 now derives from the colour vacuum ring. So the cap is a **counting**
statement about strand placement; it contains no Markov trace and no Ocneanu weight, hence nothing that convention D can zero out.
Reading (scope (a), not a proof): colour enters production binding through the strand count 3, and D never touches it. The earlier
worry that the cap "is the dropped singlet weight" (PR 12113 reading 2) is not supported: there is no weight-to-cap map to derive, because the cap is
not a weight. What remains open is the converse: whether a z_3 colour trace adds anything beyond the count. That would be a new
term, not a replacement of the cap, and has no test yet. Not checked: the derivation file's premises (they carry no instance).

## Update 2026-12-19 (added-term size): the z_3 term is tiny on the nucleon word, large on other words
Preregistration `PREREGISTRATION_ADDED_TERM.md`, probe `added_term_probe.py`, output `probe_added_term.out.txt`. Exact, scope (a), 3 strands only.
Delta = tr_{z_3} - tr_{z_D} on H_3(q): relative size -2.7e-4 for the production nucleon word G = (s0 s1^-1)^3 (A1 held), -1.1e-3 for G^2,
but -27 %, -46 %, -29 % for s0, s0 s1, s0 s1 s0. A3 held (nonzero everywhere). **A2 FAILED**: the (1^3) block share is negative for s0 and s0 s1 s0
(-7 %, -5 %) and 14 % for s0 s1, not a small positive part; I had predicted positive and below 4 %. Only on G and G^2 is it 3.6 % positive.
Reading: on the balanced nucleon word the colour term is about 3e-4 of the D value, so as a per-nucleon correction it is far below the
percent-level binding error and cannot by itself close an accuracy gap; its size depends strongly on the word, so no general bound is claimed.
Multi-nucleon words on H_{3A} (A>=2), where inter-nucleon braiding is not balanced, were not tested and are where a larger term could appear.

## Update 2026-12-19 (multi-nucleon): the bond factor is where D versus z_3 would move binding
Preregistration `PREREGISTRATION_BOND_FACTOR.md` (with a disclosure that I knew the rough size of B1 beforehand), probe `bond_factor_probe.py`, output `probe_bond_factor.out.txt`.
The production words on H_{3A} are not plain braids (averaged letters, 11 per nucleon), so I did not build H_{3A} representations. Instead I used the Markov
property: for blocks on disjoint strands, tr(W1 (c s + d) W2) = (c z + d) tr(W1) tr(W2) for any Markov parameter z. So the z-dependence of the
inter-nucleon bond factor in the production ratio tr(W_atom)/tr(W_free) is exactly (c z + d) with the interface letter of `atom_braid_word_3A`.
Interface letters (c=1): pp d = 0; pn d = -0.10446; nn d = -0.20906. Bond factors (z_D -> z_3): pp 0.6127 -> 0.4493 (rho 0.733);
pn 0.5082 -> 0.3448 (rho 0.679); nn 0.4036 -> 0.2402 (rho 0.595). B1 held (30-40 % moves, far above the percent-level binding errors),
B2 held (all positive, logs defined), **B3 failed**: I assumed pp and nn letters coincide; they do not (d = 0, -0.209).
Reading (scope (a)): which trace governs the inter-nucleon bond is the one place where D versus z_3 would change a production number materially.
It is only a sensitivity. Nothing here says z_3 is right for the bond: choosing the trace because binding improves would be a fit, so the choice must
come from what the bond channel is (weak/isospin = D, colour = z_3), and that is not derived. The block traces tr(W1), tr(W2) also change with z and
cancel only in the ratio, so this is the bond-constant part only. The map from the bond factor to MeV is the production's own and was not re-derived.

## Update 2026-12-19 (derivation attempt): which channel is the bond?
Literature and corpus read first: Reshetikhin-Turaev / Jones (ribbon trace of a rank-N fundamental is z_N = q^N/[N]); N34 on main (each channel uses the
ribbon trace of its own fundamental; weak channel at z_2, colour channel at z_3; stated Conditional on "the colour-versus-two-row channel reconciliation");
the cup-cap ruling (bond word e = q - sigma, e/[2] projects onto the -q^-1 channel); port rule P1 (one strand pair per bond, valence rule makes the pair conjugate);
`ThreeStrandPortCap` (the 3 is the number of quark strands = rank W).
Derivation, each step with its premise:
1. (N34, + reading, 5 = W + V) A nucleon's three quark strands are colour strands; the two weak strands are isospin strands. Premise: the + reading, not the x reading.
2. (P1, valence rule) A bond joins one strand pair of two different nucleons, each a quark (colour) strand. So the bond is a cup-cap on two colour strands.
3. (N34 own-fundamental rule) The trace of a colour-strand word is the rank-3 ribbon trace z_3, not z_2.
4. Weight check (exact, checked here for z_N): the cup-cap projector has trace q - z_N = [N-1]/[N], so the bond channel carries dim_q(Lambda^2 W)/dim_q(W)^2 = [N-1]/([2][N]).
   At N=2 this is 1/[2]^2 (isospin-singlet pair); at N=3 it is 1/[3] (Lambda^2 W = W-bar, the colour channel). The identity q - z_N = [N-1]/[N] is the new fact; it ties D and z_3 to one formula.
Result (Conditional on the + reading and the own-fundamental premise): the bond is a colour-channel object and would be traced at z_3; D belongs to the weak/isospin strands (Q_beta, isospin g).
The production binding traces the nucleon word and its bond at z_D, which this derivation says is the wrong channel for the colour strands. Under the x reading
(strand = W x V) the trace would instead be the product parameter z_2 z_3 (PR 15694 `product_param_deck`), giving yet another bond factor; the corpus keeps both readings open.
Stuck point: which of + or x governs the nucleon word. It is a reading, not derivable from what is on main, and it decides between z_3 and z_2 z_3 for the bond.
Nothing here changes a production number; re-scoring at z_3 would contradict ruled convention D for the mass channel and is an owner decision.
