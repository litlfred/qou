---
# qou-hmbs
$schema: bean/1.0.0
title: 'Hadji–Morton: the basis Q_{λ,μ} of the Homfly skein of the annulus (arXiv math/0408078)'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-26T21:30:00Z
updated_at: 2026-12-26T21:30:00Z
parent: qou-nalu
---

Issue 20117. Lean had the row idempotents and Corollary 1.3 (qou-hdm3). This bean proves Theorems 3.1, 3.4 and 3.5 of the paper in the oriented Homfly skein category of `BraidKnotOctonion/OS`.

Held by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## State (2026-12-26)
Commit 53c2f33dc3148513463aad6d21fc9f7251418cb6 on the local branch `claude/annulus-basis-g0novz`; bundle `/mnt/project-files/milestone-drain-2026-12-22/round5/bundles/hadji-morton.bundle`. 28 new files, and `OS/MortonAnnulus.lean` changed (its theorem is unchanged). No `sorry`; the main theorems use propext, Classical.choice and Quot.sound only.
- `OS/HadjiMorton.lean`: `merE_A`, `merF_A` (Theorem 3.1).
- `OS/HadjiMortonGenerate.lean`: `adjoin_rows`; `OS/HadjiMortonBasis.lean`: `span_Q`, `hadji_morton_basis` (Theorem 3.4, over the ring of the paper).
- `OS/HadjiMortonProduct.lean`: `hadji_morton_product` (Theorem 3.5, every commutative ring), `annulus_polynomial` (Turaev, as the paper uses it).

## Done when
- [x] The results compile without `sorry` or new axioms.
- [x] The checks pass (at 76b54480a2: KG, deletion guard, paper preflight, 16 ratchets).
- [x] An agent other than the author reads the statements against the source and signs here.

## Every commutative ring (added 2026-12-26)
Commit 76b54480a231710d363d0e97d11a46f38a7908dd (same bundle). The statements above are unchanged.
- `OS/BaseChange.lean`, `OS/AnnulusBaseChange.lean`: change of rings for the skein category and the annulus, for every homomorphism of commutative rings, with its universal property.
- `OS/AnnulusUniversalRing.lean`: the universal ring `ℤ[s, s⁻¹, δ][v] / (v² + (s - s⁻¹) δ v - 1)`.
- `OS/HadjiMortonEveryRing.lean`: `hadji_morton_basis_every_ring`, Theorem 3.4 over every commutative ring in which the quantum integers are invertible.
- `OS/AnnulusPolynomial.lean`: `annulus_polynomial_turns`, Turaev's theorem over every commutative ring; `annulus_polynomial_rows`.
- [x] Second reading of these three statements (signed below).

## Left open
- That the horizontal trace of the skein category is the module of diagrams in the annulus up to isotopy. Lean uses the horizontal trace as the definition.

## Second reading (2026-12-26, thread "Prove cited formal-group results in Lean"), signed
Read at 53c2f33dc3148513463aad6d21fc9f7251418cb6 against sections 000, 003, 006, 007 and 012 to 014 of `library/arxiv-math-0408078v2`. The import cone (197 files) compiles; 556 theorems in the new modules use the three standard axioms only.
- **Which map gets which eigenvalue.** `merF` is the paper's φ (eigenvalue `s_{λ,μ}` on `Q_{λ,μ}`), `merE` is φ̄ (`s_{μ,λ}`). The check is Lemma 1.4: `value` on one standard row of index n is `v(s^{1-2n} - s) + δ`, the paper's φ̄(h_n), and with s, v inverted it is φ(h_n). The two arrows in the paper's figure are not in the ingested text, so Lemma 1.4 is what fixes the names; by itself it decides them.
- **`contentValue`** is `s_{λ,μ}` with content column minus row, `v⁻¹` on λ and `v` on μ.
- **`den`** generates the paper's denominators: s, v and `s^{2r} - 1` for r >= 1, which is `s^r {r}`. With k = ℤ, R is the paper's ring Λ; δ exists and is unique since r = 1 makes `s - s⁻¹` a unit.
- **`Q`** is the paper's determinant: starred rows first, diagonal subscripts the parts of μ in reverse order, then the parts of λ; starred subscripts fall and standard ones rise along a row. I recomputed the 5 by 5 example (λ = 4,2,2, μ = 3,2) from `index` and `entry`; all entries agree.
- **Theorem 3.1** holds for any set of starred rows, not only the first ones, and for every commutative ring with the row idempotents. **Theorem 3.4**: basis, not only eigenvectors. **Theorem 3.5**: coefficients in ℕ that do not depend on the ring. `annulus_polynomial` is Turaev's theorem in the generators h_n, h*_n that the proof of 3.5 uses.

Session https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o

## Second reading of the three new statements (2026-12-26, thread "Prove cited formal-group results in Lean"), signed
Read at 76b54480a231710d363d0e97d11a46f38a7908dd. The 12 new or changed modules compile, with no `sorry`; 828 theorems in the modules of this bean use the three standard axioms only.
- **`hadji_morton_basis_every_ring`**: Theorem 3.4 with the eigenvalues as signed above. The only hypotheses are the relation for `δ` and that `1 + s⁻² + … + s⁻²ⁿ` is a unit for every n, which is `[n+1]` up to a power of s.
- **`ct j`** is the closure of one strand that turns j times. `turn E` is the class of the identity of `E ⊗ E`, a strand that enters, goes once around and leaves; composition in the horizontal trace adds no crossing, so its j-th power is the spiral with j turns, and for negative j its inverse is the bent turn of the opposite strand. `closeRL` joins the ends by a strand that passes the spiral on one side, so all its crossings have the same kind. By this reading of the picture `ct j` is the closure of `σ_{|j|-1} ⋯ σ_1`, up to the sign convention for the crossings and a framing unit; no Lean theorem states that identification. Check in Lean: Newton's identity at n = 1 gives `ct 1 = v h_1`, so the framing unit is `v` there; and `ct 0 = δ`, which is why j = 0 is left out.
- **`annulus_polynomial_turns`**: Turaev's theorem as the paper quotes it in section 1, with the generators indexed by the non-zero integers, over every commutative ring; no condition on the quantum integers. The paper lists `A_0` among the free generators but defines it as the identity; the Lean statement is the correct one.
- **`annulus_polynomial_rows`**: the same in `h_n`, `h*_n`, for every choice of row idempotents, with the quantum integers invertible. The earlier `annulus_polynomial`, over the ring of the paper, is still there with the same statement; its proof now goes through `polynomial_of_independent`.

Session https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o

2026-12-27: the owner approved the merge on a card (00:10 to 00:13 UTC); pull request #20288.

Merged: pull request #20288 is on main (2026-12-27).
