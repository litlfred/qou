# E4: indexing vertex operators by H1 of Bring's curve (issue #14215)

Sub-gap E4 of the structural-gaps synthesis (PR #14200, §6 and §11), labelled
SPECULATION there. The question: do Alvarez-Gaumé–Moore–Vafa theta functions with
characteristics supply the map from loops on Bring's curve X to the braid word group
that synthesis §6 says nothing supplies?

**Verdict.** For any target read through its abelianization, **no** (scope (b), with
the invariant named below). AGMV does supply S5-compatible sector labels, but only
into a momentum lattice that carries the sign-twisted standard representation of S5.
A non-abelian map π1(X) → B_n is not excluded and stays open.

## 0. Preregistration

Committed before any computation: `computations/probes/bring_theta_vertex_e4/PREREGISTRATION.md`
(commit `ba0c69282`). Four predictions; all four held. One result was not predicted
(the Z/5 below).

## 1. Literature first

- **AGMV 1986** (held: `library/alvarez-gaume-moore-vafa-1986-theta-functions-modular-invari`).
  On a genus-g surface the sectors of a chiral boson with momentum lattice Λ are
  labelled by H1(X; ℤ) ⊗ Λ (loop momenta and windings); the lattice sum is a theta
  function with characteristics; the characteristics are spin structures; chiral
  fermions are bosonized on the SO(2n) weight lattice and the spin-structure-α
  partition function is proportional to θ[α](0). So AGMV labels are **abelian**:
  points of H¹(X; Λ) = Hom(H1(X; ℤ), Λ) and theta characteristics. A labelling
  compatible with Bring's symmetry is a point of Hom_{S5}(H1(X; ℤ), Λ).
- **Braden–Disney-Hogg 2024** (held: `library/s40879-023-00706-0`) and the corpus
  Lean `BringThetaCharacteristicsSymplectic.lean`: S5-orbits on the 136 even
  characteristics [1, 5, 5, 5, 10, 10, 10, 30, 30, 30] and the 120 odd ones
  [20, 20, 20, 60]; exactly one S5-invariant characteristic, q0, and it is even.
- `BringQuadric.lean`: no even theta constant vanishes. So in AGMV terms the unique
  S5-invariant spin structure has a nonzero chiral-fermion partition function (no zero
  mode). This was already in the corpus; E4 adds nothing to it.
- PR #10930: H1(X; ℤ) is free of rank 8, rationally 2·(2,1³), and H1(X; ℤ)_{S5} = 0.

## 2. Results

Probe: `computations/probes/bring_theta_vertex_e4/bring_theta_vertex_e4_probe.py`
(exact integers and fractions; cell complex copied from the PR #10930 probe; output
`bring_theta_vertex_e4_probe.out.json`).

**T1 (Lean, sorry-free, generic target).** `MathlibExt/TwistedNormEquivariantVanishing.lean`,
`twisted_equivariant_eq_zero`: for a finite group G, a sign character χ and a target
with no |G|-torsion, if the χ-twisted norm Σ χ(g)·g kills M then every χ-equivariant
additive map M → A is zero. `invariant_eq_zero` is the χ = 1 case.

**T2 (exact).** On H1(X; ℤ):

| χ | twisted norm kills H1 | Hom_{S5}(H1, ℤ_χ) | coinvariants (H1 ⊗ χ)_{S5} |
|---|---|---|---|
| trivial | yes | 0 | 0 (reproduces #10930) |
| sign | yes | 0 | **ℤ/5** |

The ℤ/5 was not predicted (the preregistration left the torsion open). It matches the S5-coinvariants of the A4 weight lattice ℤ⁵/ℤ(1,…,1), which are also ℤ/5;
this is a consistency remark, not a derivation of the torsion.

**T3 (exact; two independent routes agree).** Rank of Hom_{S5}(H1(X; ℤ), Λ), by
Frobenius reciprocity on the cell complex (edge stabiliser ⟨A⟩ acts by −1, vertex
stabiliser ⟨S⟩) and by the character inner product with tr(g | H1) = 2 − Σ(−1)^k tr(g | C_k):

| Λ | rank | predicted |
|---|---|---|
| A4 root lattice (standard rep) | 0 | 0 |
| A4 ⊗ sign | 2 | 2 |
| ℤ⁵, permutation action (SO(10) weight coordinates) | 0 | 0 |
| ℤ⁵, signed permutation action | 2 | 2 |

H1 character by cycle type (1⁵, 2, 2², 3, 3·2, 4, 5): (8, −4, 0, 2, 2, 0, −2) = 2·(2,1³),
matching #10930.

**T4 (consequence of T1 + T2).** Let π1(X) → B_n be equivariant for some S5-action on
B_n by automorphisms. Any automorphism acts on B_n^ab = ℤ by ±1, so composing with the
exponent sum gives a χ-equivariant map H1(X; ℤ) → ℤ for χ trivial or sign. By T1 and T2
it is zero: **every loop maps to a word of exponent sum (writhe) zero.**

## 3. What this means

- **The word-group reading of E4 fails.** The invariant is that neither the trivial nor
  the sign character occurs in H1(X; ℚ) = 2·(2,1³) (equivalently X/S5 has genus 0).
  That is a scope-(b) exclusion for maps read through their abelianization, not for
  non-abelian maps.
- **One residue survives, mod 5.** Since (H1 ⊗ sgn)_{S5} = ℤ/5, there is a nonzero
  sign-equivariant label H1(X; ℤ) → ℤ/5, unique up to a unit. A word-group target
  whose abelianization were read mod 5 with the mirror acting by −1 could carry a
  writhe-mod-5 class. No such target is in the corpus; this is recorded, not proposed.
- **What an equivariant AGMV labelling needs.** A momentum lattice carrying the
  sign-twisted standard representation, for example the A4 root lattice or ℤ⁵ with
  signed permutations, each giving rank 2 (one per copy of (2,1³) in H1).
  *Speculation, not a claim:* A4 is the SU(5) root lattice and ℤ⁵ ⊂ D5* holds the
  SO(10) weights, the lattice AGMV use to bosonize five complex fermions. Whether that
  connects to the SU(5)-on-V+W* candidate is not tested here.
- **Writhe zero and the photon.** The photon's chiral vertex σ₀σ₁⁻¹ has writhe zero and
  the electron word σ₀σ₁σ₀ has writhe 3. T4 is consistent with loops on Bring producing
  the former and not the latter; that reading is speculation and is not used anywhere.

## 4. Open

- A non-abelian S5-equivariant map π1(X) → B_n, or the reason none exists.
- Whether the ℤ/5 sign-twisted class has a role.
