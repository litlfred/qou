# Three open parts of the foundations (2027-01-02)

Continues `2027-01-02-foundations-and-bring-conjectures.md`. No number in the accuracy table moves.

| Question | Verdict | Where |
|---|---|---|
| Is B_n → H_n(q) injective for n ≥ 5? | Open in the literature ("major open question", Bigelow 2005, Question 1). For n = 5 it is equivalent to faithfulness of one block of size 5. False over 𝔽₂ | `conj:groupoid-hecke-realization`; Lean `MathlibExt/NormalKernels.lean` |
| Peter–Weyl for a general universe | False as stated; the corrected statement is proved | `prop:categorical-fourier-peter-weyl`; Lean `MathlibExt/PeterWeylSchurFamily.lean`, `MathlibExt/PeterWeylCounterexample.lean` |
| Braid-group facts for thirty strands | (F1) is replaced by "no torsion", which follows from a left-invariant order with joins. (F2) and (F3) stay cited | `MathlibExt/PeriodicElements.lean` |

## 1. The map to the Hecke algebra

Long 1986, as quoted by Bigelow: a representation of B_n that is a finite direct sum is faithful only if one summand is. Lean proves this
for every group in which only central elements commute with a normal subgroup that is not central (`injective_iff_exists`). That braid groups on three or more
strands have this property is cited, not in Lean.

Blocks of H_5(q): (5), (4,1), (3,2), (3,1,1), (2,2,1), (2,1,1,1), (1⁵), of sizes 1, 4, 5, 6, 5, 4, 1. The hooks are exterior powers of the
reduced Burau block. If g is in the kernel of Burau, its determinant gives exponent sum 0, so g is in the kernel of every hook. Burau is not
faithful for n = 5 (Bigelow 1999) nor for larger n. The block (2,2,1) is g ↦ (−1)^{e(g)} ρ(g)^{−T} with ρ the block (3,2), because −(σ⁻¹)ᵀ satisfies the same quadratic
relation. By `ker_le_center_of_twist` both are faithful modulo the centre or neither is. The full twist acts on (3,2) by q⁴, the
sum of the contents being 2, so "modulo the centre" can be dropped.

A rectangular partition has one removable box. So its block restricts to one block of H_{n−1}(q), and the Jucys–Murphy braid σ_{n−1}⋯σ₁σ₁⋯σ_{n−1}
acts by q^{2c}, c the content of that box. For (3,3) this is q² and the full twist acts by q⁶, so A³Δ⁻² is in the kernel. For n = 6 this
leaves (4,2) and (3,2,1). The sum of the contents of (3,2,1) is 0, so the full twist acts trivially there.

Maria–Queffelec (arXiv:2512.06142, Theorem 22) give a braid in the kernel over 𝔽₂[q^{±1}] for n = 5. It was multiplied out again in the
standard basis of H_5: the product is 1 modulo 2 and is not 1 over the integers.

## 2. Peter–Weyl

The conjecture asked that the quantum integers are units. In a general universe they have nothing to do with the aether. The functions on the
group of two elements over 𝔽₂(q) are a counterexample: the integral is faithful, ∫ 1 = 0, and the convolution algebra has a nilpotent
element. Lean proves that this algebra is not a product of endomorphism rings; that functionals on functions with convolution are the group algebra is standard.

The corrected statement holds over every commutative ring, for a family of corepresentations that satisfies Schur's lemma, spans, and has invertible weights. The weights of O_q(SU(2)) are
where the quantum integers enter.

## 3. Periodic braids

The argument for thirty strands used that finite subgroups of B_n/Z are cyclic and are seen by the exponent sum. Both follow from two facts:
B_n has no torsion, and the exponent sum is injective on the centre. If x^m is central and e(x) = e(z) for a central z, then (xz⁻¹)^m is central with
exponent sum 0, so it is 1, so x = z. For five-torsion modulo the centre on three and four strands use that the full twist has exponent sum 6 and 12, prime to 5.

No torsion: if a group has a left-invariant order with joins and x^m = 1, the join of 1, x, …, x^{m−1} is fixed by x, so x = 1. Garside's order is of
this kind (Garside 1969; Dehornoy 2015). Its construction is not in Lean.

Still cited: the centraliser of a pseudo-Anosov braid (F2), canonical reduction systems (F3).

## 4. Independent check

A second agent read the pages, this note and the Lean statements without running Lean, and recomputed the braid of Maria and Queffelec. It found no
false theorem. It found that (3,3) drops out for six strands, that the Peter–Weyl page did not say that the Hopf algebra is an ordinary
one, and several sentences that were too broad or incomplete; all are corrected. The corrections were not reviewed again.
