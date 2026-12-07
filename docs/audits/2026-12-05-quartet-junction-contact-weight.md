# Route 1: the trace weight of a junction between two blocks that share no vertex (2026-12-05)

Beans `qou-h1e0`, `qou-brng`; parent issue #11836, audit PR #11840. Diagnostic: nothing is wired,
no AME value is used in any probe here, no proof is touched. Preregistration `55626c112`
(`computations/probes/quartet_junction_weight/PREREGISTRATION.md`), pushed before any value was computed.

## Literature (first)

Hafstad–Teller 1938 (binding of 4n nuclei = alphas plus a constant per alpha–alpha contact); Wigner 1937
(saturation against the 3 partners of a quartet); alpha-cluster models (Brink 1966; Bloch–Brink–Margenau):
the inter-alpha interaction is weak because each alpha is a closed SU(4) singlet. Corpus: the pair bond is
`b_pair = 2 M1(nucleon) − M1(two nucleons joined)` with junction word `(s2 s3⁻¹)³`
(`tetrahedral_3d_simplicial_binding.py`).

## What could be computed exactly

The exact engine finishes 12 strands in 3 s; a 15-strand run (sector dimension 1430) was started and had not finished when this was written. A quartet–quartet junction is a 24-strand word (sector dimension about 2.7e6 even for j = 0), so
the object asked for is **not computed**. What is computed is the same junction increment
`J(a,b) = M1(chain_a) + M1(chain_b) − M1(chain_{a+b})` for blocks of a and b nucleons, Arb-certified,
q = proton-pinned q₀, `J(1,1) = b1_k2_markov = 2.05537e−3` exactly the published pair bond.

| junction | strands | J | J / J(1,1) |
|---|---:|---:|---:|
| nucleon–nucleon J(1,1) | 6 | 0.00205537 | 1 |
| nucleon–dimer J(1,2) | 9 | 0.00203666 | 0.9909 |
| nucleon–trimer J(1,3) | 12 | 0.00201801 | 0.9818 |
| dimer–dimer J(2,2) | 12 | 0.00199930 | 0.9727 |

Reading, against the preregistered predictions:

- **P1 holds** (J(1,2) > J(2,2), monotone decrease), but the decrease is 1 % to 3 %.
- **P2 fails**: J(2,2)/J(1,1) = 0.973, not in [0.25, 0.45].
- **P3**: additivity is violated, at the 1–3 % level. The trace of a junction word is, to that accuracy,
  independent of the blocks it joins.

So the corpus trace gives a contact between two bonded blocks almost the full `b_pair`. It does **not**
supply a weight of 0.33 b_pair. It also does not supply the Wigner cap: the production capped weight per
bulk contact is 0.25 b_pair, so the trace and the cap disagree by a factor near 4 about what a contact
between saturated nucleons weighs. That is a finding about the production model, not only about the missing term.
(Block-size trend is a trend: 3 sizes, 12 strands at most. It is not extrapolated to quartets.)

## Unregistered follow-up (post hoc, reported because it was run, not scored)

Projecting each block to its SU(2) singlet sector (Markov weight replaced by δ_{j,0}, which is the spin
analogue of a Wigner-singlet block) for the dimer–dimer junction gives J₀(2,2) = 0.001126, i.e.
**0.548 of b_pair**, and 0.563 of the unprojected J(2,2). This was added after seeing the unprojected
numbers; no window was written for it. It is not 0.33. It lies near 1/2, which is also what the audit's
fit implies for the *total* effective weight per contact (capped 0.25 plus the measured 0.328 on inter
contacts averages to about 0.5 over the 6 contacts of a bulk nucleon). That coincidence is recorded and
**not used**: one projected junction of 6-strand singlets is not the 24-strand quartet junction, and a
near-miss to a fitted number is exactly the numerology the NO-FITTING ruling forbids reading as evidence.

## Verdict

Scope (a) negative for Route 1 at the sizes reachable: the junction trace between bonded blocks is
nearly additive and stays near `b_pair`; the preregistered window for 0.33 fails. The quartet–quartet
junction (24 strands) is untested, and no Lean class is added because no conditional row is proposed.

## What would settle it

1. A sector-restricted, sparse (not dense-matrix) engine for j = 0 on 24 strands (dimension 208 012),
   or a recoupling argument that factors a singlet–singlet junction through the quartet's own 6j data.
   That is a different engine from the one in `tetrahedral_3d_simplicial_binding.py`.
2. Comparing with the two sibling routes (octahedral cell weight, bond port count) on #11840: if they
   independently land near 0.5 b_pair total per contact, the three agree on the target and the open
   question is why the cap exists, not what the junction weighs.

## Files

`computations/probes/quartet_junction_weight/`: `PREREGISTRATION.md`, `junction_block_size_probe.py`
(+ `junction-block-size.witness.json`), `junction_singlet_probe.py` (+ `junction-singlet.witness.json`).

## Addendum (same day): 15-strand rows and the preregistered singlet reading

Preregistration `computations/probes/quartet_junction_weight/PREREGISTRATION-singlet.md` (`37ac723f3`),
pushed before the 18-strand value was computed. No AME value is used.

**15-strand full-trace rows** (`junction_block_size_m5_probe.py`, finished after PR #11857 merged):
nucleon–tetramer J(1,4)/b_pair = 0.9728, dimer–trimer J(2,3)/b_pair = 0.9546. The unprojected series is
1, 0.991, 0.982, 0.973, 0.973, 0.955: a slow drift near 1. The 0.33 window is not approached.

**Singlet sector (reading S), new column-wise engine** (`singlet_column_engine.py`, memory O(d), 4 processes,
validated against the dense engine at 12 strands to 1e-121):

| junction | strands | J0 / b_pair |
|---|---:|---:|
| dimer–dimer (2,2) | 12 | 0.5478 (the post-hoc value of the main audit, now the first trend point) |
| dimer–tetramer (2,4) | 18 | **0.2518** |

Against the preregistered predictions: **P1 holds** (0.252 <= 0.548). **P2 holds, marginally**
(0.2518 is inside [0.25, 0.45], 0.0018 above the lower edge; the 0.33 audit value is *not* hit, the
result sits 24 % below it). **P3**: J0(2,4)/J0(2,2) = 0.460 < 0.82, so the trend is a steep fall, not a
plateau, and the value for two 4-nucleon blocks is not inferable from it. A fall from 0.55 to 0.25 on
doubling one block means the singlet-projected junction is strongly size dependent, in contrast to the
flat unprojected series; one projected point at each of two sizes is not a derivation of anything.

**24 strands (J0(4,4)) is not reachable here.** The singlet sector has dimension 208 012. Measured scaling
of the column engine: 0.1 s (d=132), 61 s (d=4862); extrapolated to d=208 012 with 90 generators this is
about 43 h on 4 cores, and the engine's `op_mat` builds a dense d×d table (4e10 entries) so it would first
need a sparse constructor. Both are engineering, not mathematics; neither was done.

**What this changes.** The singlet-projected junction is not near the audit's 0.33 at either size reached
(0.55 then 0.25) and moves through that value; a crossing of a target by a steep trend between two sizes is
exactly the situation where reading a weight off it would be selection against the target, so none is read.
Route 1 remains: unprojected trace ≈ b_pair (scope a), singlet trace size dependent and unresolved at the
quartet size. Nothing wired; no Lean class.
