# Bridge number of the nucleon-block closures L9a21 and L11a252

Scripts (same directory): `bridge_check.py` (main), `validate_form.py` and
`validate_even.py` (checks of the method), `alexander.py`. Outputs:
`bridge_out.txt`, `validate_out.txt`. Exact arithmetic throughout (sympy
integers and rationals; Laurent polynomials in A; evaluation at A = e^{iπ/4}
is done symbolically). No float64, nothing fitted.

## Verdict

| block | braid (a=σ₁, b=σ₂, capital = inverse) | det | 2-bridge? | b |
|---|---|---|---|---|
| proton, σ⁻¹ branch ("L9a21") | `aBaBaBaABaa` | 50 | **no** | **3** |
| neutron, σ branch ("L11a252") | `aBaBaBaaBaa` | 124 | **no** | **3** |

b ≤ 3 because both are closures of 3-braids. b ≥ 3 because neither is a
2-bridge link (and neither is trivial or split, since det ≠ 0 and the
Kauffman bracket is not that of a 1-bridge link).

## Method

A 2-bridge link is S(p,q) with p = det, gcd(p,q)=1. It has two components iff
p is even (then q is odd). S(p,q) ≅ S(p,q') (unoriented, mirrors allowed) iff
q' ≡ ±q^{±1} mod p. So there are 6 classes for p = 50 and 16 for p = 124. For
each class, the rational tangle with continued fraction cont_frac(p,q) is built
with the bracket tangle algebra (f⟨0⟩ + g⟨∞⟩, sum and product rules). Its
fraction is computed independently as F = i·f/g at A = e^{iπ/4}
(Goldman–Kauffman). The closure whose determinant is p is taken, and the script
checks that its q is in the expected class. So the twist-sign convention is
checked by the code, not assumed.

Invariants of the braid closure, compared with each candidate:

1. **Kauffman bracket up to ±A^k and mirror A ↔ A⁻¹.** This is an unoriented
   link invariant, so no orientation or mirror convention enters. It is
   computed by a state sum over the PD code of the closed braid.
2. **|lk|.** Computed from the braid, and for S(p,q) from the Schubert form
   Σ_{i=1}^{p/2} (−1)^{⌊(2i−1)q/p⌋}.
3. **Linking form of the double branched cover.** Take the Goeritz matrix G of
   the closed-braid diagram. The shaded regions are the region inside strand 1
   and the regions between strands 2 and 3. Then H₁ = coker G, and
   λ(g,g) = G⁻¹ᵢᵢ mod 1 on a basis vector that generates H₁. For a 2-bridge
   link the cover is L(p,q), whose form is ±q/p up to squares (with q and
   q⁻¹ in the same square class). So the braid's class a·(units)² must contain
   ±q.

Internal checks: |det G| = |⟨L⟩(e^{iπ/4})| = 50 and 124. The Smith form of G is
(1,1,1,p), so H₁ is cyclic. Both closures have 2 components.

## Candidate table, p = 50 (proton; a = 13, so the form class is the non-squares mod 50; braid |lk| = 1)

Unit squares mod 50: {1,9,11,19,21,29,31,39,41,49}. Since −1 = 49 is a square,
the sign does not help.

| q | cont. frac | \|lk\| | form matches | bracket matches |
|---|---|---|---|---|
| 1 | [50] | 25 | no | no |
| 3 | [16,1,2] | 7 | yes | no |
| 7 | [7,7] | 7 | yes | no |
| 9 | [5,1,1,4] | 1 | no | no |
| 13 | [3,1,5,2] | 1 | yes | no |
| 19 (~21) | [2,1,1,1,2,2] | 1 | **no** | **yes** |

No candidate passes both tests. The one bracket match, S(50,19), also matches
|lk| = 1. But its double cover has linking form 19/50, a square class, while the
braid closure has 13/50, a non-square class. So the two double branched covers
are not homeomorphic, and the closure is not S(50,19). It is also not a Conway
mutant of S(50,19), since mutants have homeomorphic double branched covers. So
this is a Jones-polynomial coincidence between a 2-bridge link and a link that
is not 2-bridge.

## Candidate table, p = 124 (neutron; a = 29; braid |lk| = 2)

Of the 16 classes, the bracket matches **none**. Form matches: q ∈ {7, 13, 17,
21, 29, 35, 37, 61}. |lk| = 2 matches q ∈ {13, 15, 21, 23, 29, 35, 37, 43, 61}.
The bracket alone excludes every candidate.

## Brackets and Alexander polynomials (for the record)

- proton: ⟨L⟩ = (A⁸+1)(A²⁸−3A²⁴+4A²⁰−4A¹⁶+5A¹²−4A⁸+3A⁴−1)/A¹⁹;
  Δ(t) ≐ (t−1)(t³−2t²+t−1)(t³−t²+2t−1) (Burau, braid orientation).
- neutron: ⟨L⟩ = (A⁴⁴−4A⁴⁰+8A³⁶−12A³²+17A²⁸−19A²⁴+20A²⁰−17A¹⁶+13A¹²−8A⁸+4A⁴−1)/A²⁵;
  Δ(t) ≐ (t−1)(t⁸−4t⁷+8t⁶−12t⁵+12t⁴−12t³+8t²−4t+1).

Convention for ⟨ ⟩: an A-smoothing joins (a,b) and (c,d) of X[a,b,c,d]. Only
classes up to ±A^k and A ↔ A⁻¹ are compared, so the convention does not affect
the verdict.

## Validation of the method

- Known 2-bridge 3-braid closures are recognised with agreeing linking form:
  4₁ = (aB)² → S(5,2), where the form test discriminates because 2 is a
  non-square mod 5; 6₂ variants → S(11,3); 6₃ variants → S(13,5), also
  discriminating.
- Sweep over all cyclically distinct 3-braid words of length 5–8 with cyclic
  H₁: **522** closures whose bracket matches some S(p,q), and **0** where the
  linking form disagrees (`validate_out.txt`).
- Sweep over lengths 5–9, restricted to determinants where the form test can
  discriminate (`validate_even.py`): **1634** bracket matches, 1148 of them
  with even p. It flagged 34 "disagreements" (`check_disagreements.py`
  re-examines them):
  - 8 with p = 12. These are tool failures: the 3-braid routine found no basis
    vector that generates H₁. The general routine finds a generator and the
    forms **agree** with S(12,5).
  - 4 with p = 50, all in the **same bracket class as the proton closure**,
    and 2 with p = 34. These are genuine: the bracket equals that of S(50,19)
    (resp. S(34,9)), but the form is in the other square class. The four p = 50
    words (AAAbAbAbb, AAAbbAbAb, AAbAbAbbb, AAbbbAbAb) are 9-crossing
    alternating 3-braids that share the proton's bracket and its non-square form
    class. So they are most likely the same link as the proton closure. So the
    sweep found the same Jones coincidence again, not a fault in the method.
- **Check that does not use the lens-space formula** (`independent_form.py`):
  1. A general routine (PD → faces, with Euler check F = n+2 → checkerboard →
     Goeritz) computes the linking form directly from an actual diagram of
     S(p,q): the 4-plat closure of σ₂^{a₁}σ₁^{−a₂}σ₂^{a₃}⋯. The diagram is
     identified as S(p,q) because its bracket equals the rational-tangle
     bracket and its determinant is p.
  2. Results for S(50,19), S(50,3), S(50,13), S(34,9), S(124,29), S(5,2),
     S(13,5): each diagram's form agrees with ±q mod squares.
  3. On the braid diagrams the same routine gives a = 43 for the proton
     (non-square class mod 50, consistent with 13), against a = 11 (a square)
     for the S(50,19) diagram. So two different diagrams and one general
     routine give non-isometric linking forms, with no lens-space formula
     involved. For the neutron it gives a = 87 ≡ 29·(square) (form-compatible
     with q = 29), but the bracket excludes every p = 124 candidate anyway.

## What remains uncertain / not checked

- **The link-table names were not verified.** Nothing under `library/`
  mentions L9a21 or L11a252, and there was no network access to LinkInfo.
  Everything here is about the braid closures themselves. The verdict
  "b = 3" holds for these braids whatever their table names are.
- The proton verdict rests on one standard theorem: the Goeritz matrix of any
  diagram presents H₁ of the double branched cover, with linking form ±G⁻¹
  (Gordon–Litherland). The comparison with S(50,19) was done diagram-to-diagram
  with a single routine, so it does not depend on the lens-space formula. The
  neutron verdict rests only on the bracket being a link invariant.
- No orientation-sensitive invariant (for example the multivariable Alexander
  polynomial) was compared with the 2-bridge candidates. It is not needed for
  the verdict, but it would be a third independent confirmation for the proton.
- The Goeritz construction is written specifically for closed 3-braids. It
  agrees in determinant with the independent bracket computation, and a wrong
  relative sign between σ₁ and σ₂ would change the determinant (for example
  4₁ → 3).

## Cyclic branched covers: a bridge lower bound without bridge additivity (2027-01-01)

Script: `computations/probes/bridge/nucleon_links_cyclic_cover_rank.py`, output
`nucleon_links_cyclic_cover_rank.out.txt`. Exact integers only (sympy Smith
normal form over ZZ). Bean `qou-72du`.

**Goal.** Bound b(N_0 # ... # N_{A-1}) from below without Schubert/Doll
additivity, using two standard facts:
(i) if b(L) = b, the n-fold cyclic cover Σ_n(L) branched over L (every meridian
↦ 1 ∈ Z/n) has a Heegaard splitting of genus (n−1)(b−1) (Birman–Hilden,
*Heegaard splittings of branched coverings of S³*, Trans. AMS 213, 1975; not in
`library/` and not in `folio/references/`), so dim_{F_p} H₁(Σ_n; F_p) ≤ (n−1)(b−1);
(ii) Σ_n(L₁ # L₂) = Σ_n(L₁) # Σ_n(L₂), so F_p-dimensions add. This needs the
connected sum to respect the braid orientation of both summands, which holds for
the chain decomposition of a closed braid; it was not re-checked here.

So if every piece had dim_{F_p} H₁(Σ_n) = 2(n−1) at one common (n,p), the sum
would have b ≥ 2A+1.

**Method.** Artin presentation π = ⟨x₁,x₂,x₃ | β(x_i)x_i⁻¹⟩, Fox Jacobian in the
regular representation of Z/n, H₁(Σ_n) = ker ∂₁ / (im ∂₂ + ⟨N e_i⟩), where
N = Σ_g g is the lift of the meridian power x_iⁿ killed by the branching.

**Validation (all pass).** Trefoil Σ₂ = Z/3, Σ₃ = (Z/2)², Σ₆ = Z²; figure-eight
Σ₂ = Z/5, Σ₃ = (Z/4)²; Hopf link Σ_n = Z/n (n = 2,3,4); T(2,4) Σ₂ = Z/4; the
Markov-stabilised trefoil agrees. For six 3-braid knots and n = 2..6,
|H₁(Σ_n)| equals |Res(Δ, 1+t+…+t^{n−1})| with Δ from a separate Fox determinant
(30/30). For each nucleon piece, H₁ is unchanged under Markov stabilisation (both
signs) and conjugation, and at n = 2 it is Z/det with det = 28, 124, 50, 24, as in
the earlier probes.

**Results** (words: a = σ₁, b = σ₂, capital = inverse; names unverified):

| piece | word | Σ₂ | Σ₃ | Σ₄ | Σ₅ | Σ₆ |
|---|---|---|---|---|---|---|
| proton σ ("L9n10") | aBaBaBaabaa | Z/28 | Z/7⊕Z/21 | (Z/2)²⊕Z/56 | Z/5 | (Z/7)²⊕Z/84 |
| neutron σ ("L11a252") | aBaBaBaaBaa | Z/124 | Z/7⊕Z/21 | (Z/2)²⊕Z/248 | Z/41⊕Z/205 | Z/7⊕Z/2604 |
| proton σ⁻¹ ("L9a21") | aBaBaBaABaa | Z/50 | Z/7⊕Z/21 | Z/100 | Z/11⊕Z/55 | Z/7⊕Z/1050 |
| neutron σ⁻¹ ("L11n202") | aBaBaBAABaa | Z/24 | Z² | (Z/2)²⊕Z/48 | (Z/5)³ | Z⁴⊕Z/8 |

Over n ≤ 6 and p ∈ {2,3,5,7,11,13}, the largest value of dim_{F_p}/(n−1) is
**exactly 1 for every piece** (e.g. (n,p) = (4,2) gives 3/3 on the σ pieces,
(6,2) gives 5/5 on the neutron σ⁻¹ piece). The 3-bridge cap 2(n−1) is never
reached, so no common (n,p) attains it. **The route to 2A+1 fails in this range.**

**What it does prove.** At (n,p) = (3,7), every one of the four pieces has
dim_{F_7} H₁(Σ₃) = 2 = n−1 (at (2,2), each has dimension 1, which gives the same
bound). So for any connected sum L of A pieces drawn from these four, in any
flavour sequence and on either uniform branch (or mixing these four pieces),
dim_{F_7} H₁(Σ₃(L)) = 2A ≤ 2(b(L)−1), hence

  **b(L) ≥ A + 1**, using only (i) and (ii), without bridge additivity.

Together with the elementary upper bound b(L) ≤ 2A+1, this leaves the gap
A+1 ≤ b ≤ 2A+1. This gap is open on this route. The σ-branch meridian count
(proof Step 1) is a separate argument and is not affected.

**Not established.** That no (n,p) outside the measured range attains 2(n−1).
Reaching it would need the presentation of H₁(Σ_n) over F_p[t]/(1+…+t^{n−1}) to
vanish identically, i.e. the 2-dimensional (reduced Burau-type) module to be free
of rank 2 mod p. That is a strong condition and was not searched beyond n = 6,
p = 13.
