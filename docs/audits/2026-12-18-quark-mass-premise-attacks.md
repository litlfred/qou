# Quark-mass premise attacks (2026-12-18): results of rounds 1–3

Thread "Attack the quark mass conditionals". The quark masses of Standard-Model ledger rows 25/26 are
Conditional on seven premises P1–P7. Twelve agents attacked them in three rounds. Each wrote one
report in the project files of that thread; the reports are named below and are not copied into the
repo. No measured value was used in any derivation, and nothing was chosen by its closeness to a
measurement.

Owner card 2026-12-18 ("Fixes, citations and restatements") approved the repo changes listed at the
end. The row is in `docs/coordination/owner-rulings.md`.

## The premises as they stood

- P1 top boundary $y_t(M_R) = g_U(q_0)$, $M_R = M_Z(q_0^2-1)^{-14}$.
- P2 $y_b = y_\tau$ at a Pati–Salam scale $M_{4C}$.
- P3 Georgi–Jarlskog $y_\mu = 3y_s$, $y_d = 3y_e$.
- P4 charm lock $y_b^2 y_c = c_{10}\, y_s^2 y_t$ with $c_{10} = [3]_{q_0}^2$.
- P5 thresholds $M_{4C} = M_Z(q_0^2-1)^{-k}$, $k \in [6,8]$, shown at $k = 7$.
- P6 Standard-Model perturbative running and pole conversion.
- P7 chiral ellipse with $\varepsilon_{\mathrm{EM}} = [2]_{q_0}$ and $2m_s = 3[3]_q^2(m_u + m_d)$.

## Round 1 (T1–T6)

- **T1-qclebsch (P3, P4).** Negative with scope: within diagonal Cartan Clebsches on
  $\Lambda^{\mathrm{even}}K^5$ (ordinary, Levi and full pivotal traces, q-Cartan, Casimirs) no single trace
  gives both the factor 3 of P3 and $c_{10} = [3]_q^2$ of P4. The ledger pair mixes a classical trace
  (P3) with a quantum one (P4). Positive identity: with one Clebsch $g$ in both places ($y_\mu = g y_s$,
  $c_{10} = g^2$), P2 turns P4 into the $g$-free lepton-square lock $L$: $y_\tau^2 y_c = y_\mu^2 y_t$. The
  mixed ledger is $L$ plus a defect of size $(q - q^{-1})^2([3]_q + 3)$.
- **T2-reduction (P1).** Negative with scope: P1 is an extra input, not a reduction-of-couplings
  solution. The unique power-series solution of the one-loop system is the Pendleton–Ross line
  $9Y_t = 2G_3$ plus gauge corrections. Found the item-2 labelling error: the "twelvefold-cleared"
  balance $108Y_t = 24G_3 + 27G_2 + 17G_Y$ halves the electroweak weights; the frozen-electroweak
  one-loop balance is $54Y_t = 12G_3 + 27G_2 + 17G_Y$. Also noted that the shipped arm imposes a
  $\Lambda_{\mathrm{EWB}}$ gauge coupling at $M_R$.
- **T3-schur (P2).** Negative with scope: under the Standard-Model Levi symmetry the $b$ and $\tau$
  Yukawa entries sit in different irreducible summands ($\dim\mathrm{Hom} = 2$), so $y_b$ and $y_\tau$ are
  independent. P2 follows only from a symmetry mixing a colour strand with an isospin strand
  ($U_q(\mathfrak{sl}_5)$, or minimally $U_q(\mathfrak{gl}_4)$ with Weyl group $\mathrm{Stab}_{S_5}(4) \cong S_4$),
  which the paper does not derive for the Yukawa map.
- **T4-thresholds (P5).** Negative with scope: an exhaustive integer program over every structural
  constraint in the repo leaves at least 100 $(k_{4C}, k_R)$ pairs, so nothing forces $k_R = 14$,
  $k_{4C} = 7$ or the window $[6,8]$; $(7,14)$ needs exactly the two fields of
  `Row31SweedlerRungPremise`. Found that ACCURACY tagged these rows "closest" while the probes write
  `selected = none`, and that the heavy-quark witness gated `allPassed` on PDG closeness. Found the
  breaking-chain tension: a gauge $\mathrm{SU}(4)_C$ below $M_R$ contradicts the Left–Right running above
  $M_R$.
- **T5-light (P7).** Exact elimination of the Dashen/GMOR system done. $\varepsilon_{\mathrm{EM}} = [2]_q$
  is not forced and is not a named choice (it was the closest of four arms); $2m_s = 3[3]_q^2(m_u+m_d)$ is
  postulated. Recommended main line: the baryon route through the $n$–$p$ thread, which avoids
  $\mathrm{Cal}_\pi$ and $\varepsilon_{\mathrm{EM}}$.
- **T6-lit.** Forty works triaged, 32 missing from the bibliography; BibTeX with verified fields only.

## Round 2 (R1–R4)

- **R1-stabiliser (P2, P3).** A $\mathrm{Stab}_{S_5}(\text{vev})$-equivariance hypothesis ($U_q(\mathfrak{gl}_4)$ at
  generic $q$) gives P2 and the Clebsch $g = -q^{\pm 4}[3]_q$, which is $-3$ at $q = 1$. It does not give
  P3 as an exact eigenvalue pair and says nothing about $L$. For P4 to be equivalent to $L$ one needs
  $c_{10} = g^2 = q^{\pm 8}[3]_q^2$, so the ledger's $[3]_q^2$ is off by $q^{\pm 8}$. New named hypothesis,
  not derived.
- **R2-qcg (P3).** The basis-free $\mathbf{45}$-type double ratio of $U_q(\mathfrak{gl}_5)$ is
  $g = -q^{\pm 4}[3]_q$, the sign of the exponent set by the tensor order ($\Delta$ or $\Delta^{\mathrm{op}}$);
  $g_\Delta g_{\Delta^{\mathrm{op}}} = [3]_q^2$. Neither 3 nor $[3]_q$ at real $q \neq 1$.
- **R3-gaugehiggs (P1).** P1 can be restated as gauge–Higgs unification at $\Lambda_{\mathrm{EWB}}$, but
  there it is an upper bound saturated at zero bulk mass, and the group factor from the paper's own
  matter module ($\Lambda^\bullet K^5 = \mathbf{32}$ of $\mathfrak{so}(11)$) is $\kappa = y_t/g = 1/2$, not 1.
  Restated, not derived.
- **R4-thresholds (P2, P5).** Enumerated breaking chains: with the Left–Right stage on
  $(M_R, \Lambda_{\mathrm{EWB}})$, a Pati–Salam scale below $M_R$ is excluded under any gauge reading.
  Recommended restatement: $y_b = y_\tau$ at $M_U = \Lambda_{\mathrm{EWB}}$, $k_R$ a free named integer
  (at most its parity is structural), displays with `selected = none`.

## Round 3 (R5, R6)

- **R5-dirac (P1).** The paper's own Dirac/Reeb operator preserves strand degree, so it gives
  $y_t/g = 0$ at tree level. A non-zero $\kappa$ needs an odd operator (Clifford multiplication by a vector
  in $V$), and then $\kappa \in \{1/2, 1/\sqrt2, 1/\sqrt6\}$ by normalisation; never 1. Negative with scope.
- **R6-bringfamily (R1's hypothesis).** The $S_4$-equisymmetric family through Bring's curve allows the
  stabiliser hypothesis but does not force it, and at best gives the finite $S_4$ at $q = 1$ (P2 and the
  Georgi–Jarlskog $-3$), not $U_q(\mathfrak{gl}_4)$. Conflict found with the generation reading of
  `BringGenerationSplitAndCKMTexture`. Negative with scope, one structural positive (the family fixes the
  vev line canonically).

## Status after the three rounds

No premise is derived. P1–P5 and P7 each have a negative with stated scope; P6 is standard
perturbation theory. The useful restatements are: P2 at $M_U$; P3 as the $q$-Clebsch
$g = -q^{\pm 4}[3]_q$ (premise, $-3$ at $q = 1$); P4 as the lock $L$ when one Clebsch is used throughout;
P5 as free named integers with brackets.

## Changes made (owner card 2026-12-18)

1. Item 2 of `prop:heavy-quark-pendleton-ross-georgi-jarlskog`: the balance is now
   $6(9Y_t) = 6(2G_3) + 3(9G_2) + 17G_Y \iff 54Y_t = 12G_3 + 27G_2 + 17G_Y$ (statement, proof, block Lean,
   `pendleton_ross_electroweak_fixed_point_cleared`, probe's symbolic check).
2. ACCURACY.md quark rows show `selected = none` and the whole family of arms; the PDG-closeness checks
   no longer gate `allPassed` in `heavy-quark-unification-rg.witness.json`.
3. Restatements of P2, P3, P5 in the comparison remark, ledger rows 25/26 and named choices F2, F11, F19.
4. Verified prior art added to the bibliography and cited.

Not done: the re-run of the heavy-quark probe with the $b$–$\tau$ boundary at $M_U$ and Left–Right Yukawa
running (the window numbers stay a Clebsch-only display); a Lean carrier for the $q$-Clebsch premise; any
derivation of $L$, $\varepsilon_{\mathrm{EM}}$ or $2m_s = 3[3]_q^2(m_u+m_d)$.

## Literature

Added to the bibliography with verified fields and cited in the heavy-quark and Weinberg comparison
blocks: reduction of couplings and gauge–Yukawa unification (Zimmermann 1985; Kubo, Sibold and Zimmermann
1985; Kubo, Mondragón and Zoupanos 1994; Heinemeyer et al. 2019), infrared fixed points (Lanzagorta and Ross
1995), gauge–Higgs unification (Burdman and Nomura 2003; Gogoladze, Mimura and Nandi 2003; Scrucca, Serone
and Silvestrini 2003; Hosotani et al. 2008; Hosotani and Yamatsu 2015; Lim and Maru 2009), $b$–$\tau$
unification (Chanowitz, Ellis and Gaillard 1977; Buras, Ellis, Gaillard and Nanopoulos 1978), GUT Clebsch
ratios (Antusch and Spinrath 2009; Antusch, King and Spinrath 2013; Ross and Serna 2008), $q$-deformed mass
formulas (Gavrilik 1997), modular flavour (Novichkov, Penedo and Petcov 2021), Standard-Model running
(Buttazzo et al. 2013), light-quark ratios (Leutwyler 1996; Osipov 2024; Basak et al. 2019). Further T6
entries were added to the bibliography without a citation yet.

Not added, because their fields were not verified in the reports: Froggatt–Nielsen 1979 (title and DOI
unverified), the NPB 424 Kubo–Mondragón–Zoupanos paper (co-authors unverified), Donoghue–Holstein–Wyler
1993 (no verified record), Manton 1979, Fairlie 1979, Hosotani 1983/1989, Hatanaka–Inami–Lim 1998, the
Kähler–Dirac references of R5, and the prior-art lists of T3, R1, R4 and R6 (marked "verify before citing").

## Addendum (2026-12-18, later): the strange half of P7 is derived, the postulate retired

Owner card `cmsg_01CLiYvjTLE97k3bqmy2GDQM3fq3e2bqkVVRCW1C9RsUtG` (15:43Z), verbatim *"Replace with derived
m_s"*. Basis: the D4-ms report. Leading-order GMOR and the kaon–pion core N40 on the isospin-averaged kaon
give $B\bigl(2m_s - (2[3]_q[4]_q - 1)(m_u+m_d)\bigr) = 0$ over any commutative ring, so
$2m_s = (2[3]_q[4]_q - 1)(m_u+m_d)$ when $B$ is a non-zero-divisor. Read on the charged pair, the core
adds $m_d - m_u$. With the old postulate the same hypotheses give $B(m_u+m_d)(3[3]_q^2 - 2[3]_q[4]_q + 1) = 0$
($4$ at $q = 1$), so the two cannot both hold at leading order.

- New: `prop:strange-ratio-from-kaon-pion-core` (+ proof, block Lean); Lean
  `QOU/StandardModel/StrangeRatioFromKaonPionCore.lean` (`[CommRing R]`, no ½, `0` sorry, not built here).
- Conditional on N40 (Selected; relabelled a fit), LO GMOR (external) and the named identification
  "bare core = QCD mass ratio". The ratio is a leading-order meson-scheme $m_s/\hat m$; at NLO only $Q^2$
  is invariant (Kaplan–Manohar; Leutwyler 2009, arXiv:0911.1416).
- Producer `weinberg_dim5_rg_and_chiral_ckm_alpha_probe.py`: the ellipse arm's `s_nlo_qou` changed from
  `3 [3]^2` to `2 [3][4] - 1` (direct substitution). Scored values that move: ellipse-arm $m_u/m_d$
  $0.46103 \to 0.56818$ ($-0.23\sigma \to +1.68\sigma$), $m_s/m_d$ $20.30 \to 18.83$,
  $\overline m_u(2\,\mathrm{GeV})$ $1.869 \to 2.304$ MeV; the Georgi–Jarlskog + Kaplan–Manohar CKM arms
  ($|V_{ub}|$, $J_{\mathrm{CP}}$, $\alpha$) move with it. The headline $m_u/m_d$ value ($\varepsilon = [2]_{q_0}$
  arm) is unchanged. ACCURACY.md regenerated.
