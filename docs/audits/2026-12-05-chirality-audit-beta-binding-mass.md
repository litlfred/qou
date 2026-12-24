# Where is chirality missing? Beta decay, binding, mass (2026-12-05)

Thread "Find missing chirality in beta, binding, mass". Scope (a): audit plus one exact probe. Nothing wired, no reading adopted,
no measured value in any proof. Preregistration: `computations/probes/chirality_audit/PREREGISTRATION.md`; probe and
witness beside it (exact sympy, runs in 9 s).

## Literature and corpus first
Corpus (not redone here): weak L/R is one convention bit (`2026-11-15-weak-chirality-doublet-singlet.md`, `ConePointChiralityBit.lean`,
`OneSidedWeakVertex.lean`); charge-symmetric chiral holonomy (`2026-12-03-chiral-holonomy-nuclear-cycles.md`); n-p sign label bit
(`2026-12-05-np-splitting-sign-is-one-label-bit.md`); crossing reversal is T, not the antiparticle (`2026-12-05-route-a-positron-mirror-sweep.md`,
`TwoTimeReversals.lean`); Q_beta row = bar-odd factor times bar-invariant `S(t)` (`2026-12-05-qbeta-d-frame-factor-above-one.md`);
forward-only orientation refuted (PR 12145); matter half = parity grading (`2026-12-05-matter-half-from-parity.md`).
Literature those audits cite and I did not re-fetch: Lee-Yang / Wu (parity violation), V-A (Feynman-Gell-Mann, Sudarshan-Marshak),
Connes-Chamseddine, Baez-Huerta, Furey, Gresnigt and Bilson-Thompson (braid chirality), Jones 1985 (the Jones polynomial separates the
trefoil from its mirror). Standard facts used: every character of S_n is rational-valued (g and g^-1 are conjugate), and the Borromean
rings and the figure-eight knot are amphichiral.

## New exact result (probe, 5 words, H_3, convention-D trace and a bar-symmetric control)
Markov-normalised trace f, mirror = all sigma to sigma^-1, same algebra and trace parameter.

| word (closure) | f = f(mirror) at z_D | at bar-symmetric z | f - f(mirror) at q = 1 |
|---|---|---|---|
| trefoil s0^3 s1 | no | no | 0 |
| Hopf s0^2 s1 | no | no | 0 |
| electron s0 s1 s0 (same value as Hopf) | no | no | 0 |
| figure-eight (s0 s1^-1)^2 | **yes** | yes | 0 |
| Borromean V^3 = (s0 s1^-1)^3 | **yes** | yes | 0 |

1. **The nucleon word V^3 is mirror-even.** Any observable that is only the Markov trace of V^3 cannot see chirality, at any q.
   Chirality can enter only through decorations on it (Cartan weights `K = q^(2T3)`, one-sided vertices, orientation of the Reeb term).
2. **The electron word is mirror-odd.** Its trace differs from its mirror's by a large amount (about -1.18 at q = 11/10, illustration
   only). So a mirror word cannot have the same mass as the electron: this supports Route A (mirror = T, positron = dual weight), which
   the model already adopted for other reasons. Caveat: f is the bare link invariant; the corpus mass adds framing and strand weights.
3. **Any mirror-odd term is odd in h = q - 1/q and vanishes at q = 1.** Checked on all five words. So chirality cannot touch a
   classical (q = 1) value. Of the Q_beta factor 2.236 (PR 12061 and the sqrt5 flag), 2.041 is classical and 1.095 is flow: chirality is
   structurally unable to supply the classical part and could at most move the flow part.
4. Falsified prediction P2: the non-bar-symmetric z_D does not by itself make an amphichiral closure odd.

## Table: where chirality is missing
Odd/even is about the observable. "Averaged" says whether the model treats both mirror images identically.

| Model | Observable odd or even | Both mirrors treated identically? | Test that inserts chirality (preregistered where run) | Gap it could address |
|---|---|---|---|---|
| Q_beta base, trace of V^3 at z_D | even (an energy) | yes, by amphichirality of V^3 (probe) | none useful: odd part is zero at q = 1 (probe, P3) | none of the x2.041 classical part; at most part of x1.095 flow |
| Q_beta scored row | even, but row = bar-odd `q/(2q-1)` times bar-even `S(t)` | the odd factor is the U-1 tower, already present | decompose any new factor into odd times even before wiring | flow only |
| Weak vertex (V-A) | the vertex is odd; Q is even | no one-sided vertex is used; L vs R is a convention bit (Lean) | insert `W_L = q^-1 J` vs `W_R = q J`: gives -83 % to +273 % by placement, so no test is available until a placement is derived | the missing parity-odd observables |
| g_A (axial/vector) | odd (axial = J insertion, sign = the L/R bit) | not computed as a J-inserted ratio | preregister `tr(J x)/tr(x)` on the nucleon word with J inserted at a derived vertex (not run: placement underived) | g_A, V_ud ledger |
| N=1 phase -0.596 rad (qou-pdix), cos factor | sign of a phase is odd under mirror | the cos(alpha - u/2) factor is capped by 1, so sign cannot lift it | none new; existing cap result stands | not the 1.76 shortfall |
| Y = 1/3, matter half | parity grading (even vs odd subsets) | which half is matter is a convention (P2 of that audit) | none distinguishes the two halves | none |
| n-p splitting sign | odd in the label bit o | single flip swaps p and n, sums unchanged | already proved; a derived dictionary K = q^(2T3) with u on e1 is the missing input | sign of m_n - m_p, Delta_pn |
| Weak braid parameter N30 | unstated | unknown | state the weak braid parameter, then rerun the mirror test on its closure | N30 |
| Binding, ground blocks (3H, 3He, 4He) | even | charge symmetric (no braid word separates T_z = +mu from -mu) | done, 7/7 held (PR 10967) | none: chirality cannot give CSB |
| Binding, higher-T blocks (G2 twist T(T+1)) | odd (full twist, right-hand rule) | present, mirror-odd, not wired (G5 open) | fix G5, then test sign against the right-hand rule | isospin gap size |
| Spin-orbit / shell gaps | parity-even (l.s); chirality is the Reeb orientation | averaging orientations gives 0 or l-dependent; forward-only refuted | nothing new; the factor 1/2 stays a reading choice | N=50, 82 shell gaps |
| Pairing, isospin split | even | charge-symmetric placement already | none | none |
| Hadron / lepton mass of a closure | odd for chiral words (electron, trefoil), even for V^3 and figure-eight | electron mass differs from its mirror's: asymmetry is real | rerun with strand weights and framing (mass, not bare f) | origin of the electron scale |
| Mass formula, hbar_q = 1 - 1/q | odd (not bar-symmetric) | this is where the one chirality bit is already chosen (q > 1) | none; it is a convention, not derived | none |
| Generation labels from S_5 characters | even by theorem: every character of S_n is rational, g and g^-1 conjugate | cannot see cycle direction | use a complex-valued weight (Cartan or U(1)) if direction is to matter | generation direction, Hurwitz cycle |

## Reading
- The corpus already contains chirality in four places (the q > 1 orientation, the Cartan label bit, the G2 twist, the electron word).
  What is missing is a model in which a chirality-odd observable is computed at all. Every wired target (Q_beta, B, m) is chirality-even,
  so a symmetric average cannot be what is hiding an error there.
- The structural check (P3) says the large gaps are classical, so chirality is not the lead for Q_beta or the order-one binding error.
- Highest-value open item: derive the placement of the weak vertex (one bit, then a position), then compute one parity-odd ratio
  (g_A as a J-inserted trace). Without a derived placement, any insertion is selection against the target.
