# Hyperbolic coordinate and braid relations as an algebra of invariants: what is forced, what is convention, and what it says about the open gaps

Date 2026-12-06. Scope (a): audit plus one exact probe. Nothing wired, no scorecard row changed, no Derived claim, no Conditional row (no Lean class written). No measured value enters any item below and nothing is compared with data. Preregistration: [`PREREGISTRATION.md`](../../computations/probes/fgl_invariance/PREREGISTRATION.md), written before the run. Probe: [`fgl_invariance_probe.py`](../../computations/probes/fgl_invariance/fgl_invariance_probe.py), output [`fgl_invariance_out.txt`](../../computations/probes/fgl_invariance/fgl_invariance_out.txt) (sympy, exact, 10/10 items pass after three preregistration errors were corrected, listed in section 5).

## Literature first
Corpus only, not re-fetched: the parent audit `2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md` (the four coordinates of one torus, T1 to T3), `computations/probes/fgl/T123_*`, `2026-12-05-chirality-audit-beta-binding-mass.md` (mirror, bar-odd factors vanish at q = 1), `2026-12-06-one-cell-edge-share-rule-class.md`, `2026-12-05-port-cap-is-the-valence-budget.md`, `2026-12-03-y3-four-routes.md`, `2026-12-03-np-em-unit-and-magnetic-sign.md`, `2026-12-05-np-current-loop-is-a-unit-change.md`, `2026-12-05-bond-length-cell-from-fixed-d.md`. Standard facts used and not re-verified from a held source: the Hecke algebra H_n(q) and its Markov (Ocneanu) trace, the bar involution sigma to sigma^-1 with q to 1/q (Kazhdan-Lusztig), Chebyshev/Lucas recurrences. No held paper states the results of section 2 in this form.

## 1. Invariant table
Symmetries: (a) bar, q to 1/q; (b) change of coordinate between q, hb = 1 - 1/q, o = tanh(ln q); (c) braid conjugation and Markov moves. "Even" means bar-invariant.

| Object | (a) bar | (b) coordinate change | (c) braid / Markov | Status |
|---|---|---|---|---|
| bar itself | **is the formal inverse [-1] of the torus** (o to -o; hb to -hb/(1-hb); P2) | intrinsic: phi [-1]_hb = [-1]_o phi | the algebra iso H(q) to H(1/q), sigma to sigma^-1 | forced |
| logarithm ln q, tangent at 0 | odd | **the invariant of (b)**: hb and o have the same logarithm; phi(hb) = o is a strict isomorphism (tangent 1, P1). tanh(2 ln q) is also an isomorphism but with tangent 2 | sigma^k has eigenvalue q^k: composes by adding ln q | forced |
| o, h | odd | o = h/[2]; the *formula* of the FGL (odd series for o, not odd for hb) is coordinate-dependent, the relation bar = [-1] is not | -- | forced |
| [n], [2]^k, o^2 = 1 - 4/[2]^2, h^2 = [2]^2 - 4 | even; the bar-even ring is Q([2]); every odd element is h times an even one | functions of cosh only: no addition law (hypergroup) | the weights y_lambda lie in this ring at every bar-covariant z (P6) | forced |
| hb = 1 - 1/q | neither: hb(1/q) = -q hb | -- | -- | forced |
| (1+o)^a, (1-o)^a | q^(+-a) times an even function (P7) | 1+o = 2q/[2] | single-handed: not even; (1+o)^a(1-o)^a even | forced |
| (1+o)/(1-o) | q^2 exactly: a character of weight 2 | the Q = q^2 weight enters only here | -- | forced |
| z_D = q^3/(q^2+1) | z_D = q^2/[2] = h/2 + even; z_D(q) z_D(1/q) = [2]^-2; z_D(q)/z_D(1/q) = q^4 | = q(1+o)/2 | Markov step weight | forced identities |
| Markov parameter z | **bar-covariant iff z(q) - z(1/q) = h, i.e. iff z - q is even** (P5, 7 words, exact) | -- | stabilisation weights z and z - h = z(1/q) | forced criterion |
| sigma^k = u_k sigma + v_k | u_k = (q^k - (-1/q)^k)/[2]: even for odd k, odd for even k | -- | Hecke relation | forced |

Conventions, not forced: the coordinate (q, hb, o); which bar-covariant z is used (section 2); the normalisation by the bar-even weight in a vertex factor (P versus R below); whether an exponent is counted in q or in Q = q^2.

## 2. What the algebra forces

**F1. bar is the group inverse, in every coordinate (P2).** "Bar-even" therefore means "function on G_m modulo inversion", which carries the Chebyshev product but no addition law (parent audit finding 3). The parity classification is coordinate-free.

**F2. The Markov parameter is bar-covariant iff z - q is even (P5).** Derivation: tr(sigma^-1 x) = (z - h) tr(x), and z(1/q) = z - h is exactly the covariance condition. Checked word by word on seven closed-braid words (trefoil, Hopf, electron s0 s1 s0, figure-eight, Borromean V^3, two chiral words), exact. Members: z = q, z = z_D = q - 1/[2], z = h/2, z = q + [2]^-2. Non-members: z = 1 (the retired Q_beta base), z = z_C = sqrt(q)/(q+1), z = q/[2], z = h, z = 0. So z = 1 and convention C are not bar-covariant, while z_D and z = q are. This is about which parameters respect the Hecke bar involution, not about which one the decay channel uses.

**F3. Framing family (P6).** Bar covariance plus a monomial stabilisation ratio z(q)/z(1/q) = q^k gives exactly z_k = h q^k/(q^k - 1); z_2 = q (augmentation), z_4 = z_D. Among z_1..z_6, y_(1^3) vanishes at exactly k = 2 and 4 (y_(1^3) = q^2 (q - z)(q^3 - q^2 z - z) / ((q^2+1)(q^2-q+1)(q^2+q+1))). **Bar covariance plus the three-row annulment is satisfied by both roots and does not choose between them.** The positive-to-negative stabilisation ratio is q^4 for z_D and q^2 for z = q.

**F4. The weights y_lambda are bar-even at every bar-covariant z (P6).** Each irrep is mapped to itself by the bar iso. At z_D: y_(1^3) = 0, y_(21) = q^2/(q^2+1)^2 = [2]^-2 = (1+o)(1-o)/4, y_(3) = (q^4+1)/(q^2+1)^2. The (2,1) weight is the product of the two handed weights over 4.

**F5. Vertex factors are a character times a bar-even weight (P7).** (1 +- o)^a = q^(+-a) times an even function. The two readings of k vertices, P(k) = (1+o)^k and R(k) = 1 + o(q^k), have the same group-like part q^k and differ by the bar-even factor 2^(k-1)(q^k + q^-k)/[2]^k, equal to 1 at q = 1 (exact, k = 1..5). The Hecke relation fixes the q^k and **does not fix the even normalisation**: choosing P or R is a convention about a bar-even weight (parent T3 difference at k = 2: 2 q^4 (q^2-1)^2/((q^2+1)^2 (q^4+1))).

**F6. The jump from the bulk share 1/2 to z_D has an odd part (P8 ii).** z_D - 1/2 = (q-1)(2q^2+q+1)/(2(q^2+1)), odd part h/2 exactly, even part (q-1)^2(q^2+q+1)/(2q(q^2+1)). A rule whose step is bar-even cannot equal it.

## 3. What it leaves free
- The coordinate (q, hb, o) and the Q = q^2 versus q bookkeeping: a uniform factor 2 on all exponents, invisible to ratios of exponents.
- The choice among bar-covariant z, in particular z_D (k = 4) versus z = q (k = 2) versus any z = q + even. The algebra does not select the decay-channel Markov point (bean qou-99qc stays an owner call).
- The bar-even normalisation of a vertex factor (P versus R).
- Everything geometric: d, c(A), cell counts, valence 3, the clamp min(1, 2/t). These lie outside the torus/Hecke algebra.

## 4. Gap verdicts (algebraic content only; none is a derivation)

| Gap | Verdict | What the algebra says |
|---|---|---|
| **n-p strong unit x2** | **silent** (constrains the form) | A constant 2 can come from 2, [2] or 1/z_D. [2] - 2 = (q-1)^2/q is even and O((q-1)^2); 1/z_D - 2 = -(q-1)(2q^2+q+1)/q^3 is neither parity and O(q-1) (P8 i). If the factor multiplies a bar-even quantity and must not introduce handedness, 1/z_D is excluded and 2 or [2] remain, undecided. The weight-2 character q^2 is q-dependent and cannot be a constant 2. No data used, so no candidate is promoted. |
| **y3 for the Q_beta epsilon** | **constrains** | y_(1^3) is bar-even at every bar-covariant z and vanishes exactly at z in {q, z_D} within the framing family. Bar cannot be the reason for a positivity gap and cannot distinguish the two roots. At z_D the weight is exactly zero, so y3 = 0 is a statement about the choice of z. The missing classical factor of the Q_beta row is a q = 1 quantity and every bar-odd correction vanishes there (chirality audit), so this algebra offers no source for it. |
| **edge-share exponent** | **constrains weakly** | z_D^t = q^(2t)/[2]^t: the group-like part q^(2t) composes by braid powers, the bar-even part [2]^-t is a normalisation convention (F5). The jump 1/2 to z_D carries the odd part h/2 (F6), so an even-symmetrised rule is a different rule. The exponent itself (cells counted, cap at 2) is silent. |
| **d versus c(A)** | **silent** | c = q^2 is a weight-2 character ((1+o)/(1-o) = q^2), the only handle on c(3). d and the interpolation c(A) are geometric. |
| **Pauli cap** | **constrains** | The three-row cap y_(1^3) = 0 is bar-covariant for both roots (P8 iii): it cannot depend on handedness. The number 3 in cap = min(1, 3/deg) is not derived from it; the algebra gives a two-row cap on shapes, not a strand count per site. |
| **Q_beta vertex factors (1+o)^-2** | **forces the group-like part, leaves the even weight free** | (1+o)^-2 = q^-2 times an even function; a closed chain with a left and a right vertex is even. Product versus composed-rapidity readings differ only in the even weight. |

## 5. Errors and negatives
- Three preregistration errors, caught by the exact run and recorded in the probe source: (i) the P1 decoy tanh(2 ln q) is also an isomorphism of the hyperbolic law (tangent 2, non-strict), so it fails only strictness; (ii) z = h was listed as bar-covariant but z(q) - z(1/q) = 2h; (iii) z = h/2 was listed as non-covariant but h/2 - q = -[2]/2 is even, so it is covariant. None changes a verdict above.
- Negative: the algebra does **not** select z_D over z = q, does not fix an exponent, and gives no source for any classical (q = 1) factor.
- Tested only for H_3 (2-dim irrep and the two characters, exact). Higher n and the general Ocneanu weights are not tested.
- The earlier chirality audit's "bar-symmetric z" is not identified here with a specific z; F2 gives the precise criterion, to be compared before reuse.
- Not claimed: that z_D is the right parameter for the decay channel; that any gap is closed.

## 6. Exact probe output
```
[PASS] P1 phi strict iso, tangent 1, phi(hb)=o; decoy is iso but tangent 2 (non-strict) (iso=True, tangent=True, phi(hb)=o:True, decoy_iso_with_tangent_2=True)
[PASS] P2 bar = formal inverse in both coordinates; decoy hb->-hb fails 
  parity table {'o': 'odd', 'h': 'odd', '[2]': 'even', '[3]': 'even', '[4]': 'even', 'hb': 'neither', 'zD': 'neither', 'z_D(1/q)z_D(q)': 'even'}
[PASS] P3 parity table, z_D = h/2 + even = q^2/[2], even subring Q([2]), o not in it (table=True, zD_split=True, zD=q^2/[2]&c=True, rec=True, o^2/h^2=True)
  z_D odd part (q**2 - 1)/(2*q) | even part (q**4 + 1)/(2*q*(q**2 + 1))
[PASS] P4 braid + Hecke relations, sigma^k = u_k sigma + v_k, parity of u_k alternates (rels=True, powers=True)
  weights (y_(3), y_(21), y_(111)) at generic z:
    y111 = q**2*(q - zz)*(q**3 - q**2*zz - zz)/((q**2 + 1)*(q**2 - q + 1)*(q**2 + q + 1))
    y21 = q*(q - zz)*(q*zz + 1)/((q**2 - q + 1)*(q**2 + q + 1))
    y3 = (q*zz + 1)*(q**3*zz + q*zz + 1)/((q**2 + 1)*(q**2 - q + 1)*(q**2 + q + 1))
  Markov consistency checks [True, True, True, True, True]
[PASS] P4b solved weights give a consistent Markov trace on H_3 
   pass-set q: word-test=True, criterion z-z(1/q)=h:True
   pass-set z_D: word-test=True, criterion z-z(1/q)=h:True
   pass-set q+1/[2]^2: word-test=True, criterion z-z(1/q)=h:True
   pass-set h/2 (PREREG ERROR: listed as fail; h/2 - q = -[2]/2 is even): word-test=True, criterion z-z(1/q)=h:True
   pass-set z_1: word-test=True, criterion z-z(1/q)=h:True
   pass-set z_3: word-test=True, criterion z-z(1/q)=h:True
   fail-set h (PREREG ERROR: listed as pass; z-z(1/q)=2h): word-test=False, criterion:False
   fail-set 1: word-test=False, criterion:False
   fail-set z_C: word-test=False, criterion:False
   fail-set q/[2]: word-test=False, criterion:False
   fail-set 0: word-test=False, criterion:False
[PASS] P5 bar covariance iff z(q)-z(1/q)=h (word-by-word, 7 words) 
  y_(1^3)(z) = q**2*(q - zz)*(q**3 - q**2*zz - zz)/((q**2 + 1)*(q**2 - q + 1)*(q**2 + q + 1))
  y_(1^3)(z_k)=0 ? {1: False, 2: True, 3: False, 4: True, 5: False, 6: False}
  fail-set has a non-even weight: {'h (PREREG ERROR: listed as pass; z-z(1/q)=2h)': True, '1': True, 'z_C': True, 'q/[2]': True, '0': True}
[PASS] P6 z_k = h q^k/(q^k-1) family; y even at bar-covariant z; y_(1^3)=0 only for k=2,4 (z2=q,z4=zD:True, ratio q^k:True, y even:True, zeros [2, 4])
  y(z=q) = {y111: 0, y21: 0, y3: 1}
  y(z=z_D) = {'y111': 0, 'y21': q**2/(q**2 + 1)**2, 'y3': (q**4 + 1)/(q**2 + 1)**2}
  tr P_- at z_D = q**2/(q**2 + 1)**2 = 1/[2]^2: True ; = (1+o)(1-o)/4: True
[PASS] P7 (1+-o)^a = q^(+-a) * even; P(k) vs R(k) differ by a bar-even factor equal to 1 at q=1 
  [2]-2 = (q - 1)**2/q | 1/z_D-2 = -(q - 1)*(2*q**2 + q + 1)/q**3 | parities: even neither
  jump z_D-1/2 = (q - 1)*(2*q**2 + q + 1)/(2*(q**2 + 1)) | odd part q/2 - 1/(2*q) | even part (q - 1)**2*(q**2 + q + 1)/(2*q*(q**2 + 1))
[PASS] P8 gap sub-claims (i) constants 2 (ii) jump parity (iii) 3-row cap bar-even (iv) Q=q^2 weight (True,True,True,True)
```
