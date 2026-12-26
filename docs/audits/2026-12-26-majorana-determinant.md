# Majorana or Dirac: what decides the neutrino's type

Bean `qou-8are`. Follows [`2026-12-18-lepton-number-cp-followon.md`](2026-12-18-lepton-number-cp-followon.md)
and the owner ruling of 2026-12-25 (*"Majorana: dualise the weights"*), which `prop:even-strand-generation`
carried as "a third input, not proved here". No measured value is used. On the owner's tap of 2026-12-26 the
Scope of that block now states the result below; the ruling itself stands.

## Question

The right-handed neutrino `ν^c` is the state with no strands in `Λ^even` of five strands (two of
type `V`, three of colour type). Is its type forced by data already on main, or is it a free choice?

## Answer

Below, a charge is *conserved* when the Yukawa couplings and the `SU(2)` anomaly vertex preserve it.

Write `v` and `w` for the charge of a `V` strand and a colour strand, and `n` for the charge of `ν^c`.

1. **The couplings leave it free.** The charges conserved by the four Yukawa couplings and the
   `SU(2)` anomaly vertex are exactly the assignments "`n` plus the sum over strands" with
   `2n + (2v + 3w) = 0`. They form a two-parameter family, spanned over ℚ by hypercharge and
   `B − L`, and all of them are anomaly free. `B − L` forbids the pair `ν^c ν^c`, so the Dirac
   branch is consistent. Lean: `conserved_iff`, `anomalies_vanish`, `dirac_not_excluded`.
2. **It is equivalent to one statement.** The pair `ν^c ν^c` carries the inverse of the charge of
   the five-strand determinant `Λ²V ⊗ Λ³W`. So a Majorana mass is allowed exactly when that
   determinant is neutral. In a group without 2-torsion this is the same as: charge adds over
   strands; or: the charge is a multiple of hypercharge. Lean: `majorana_pair`, `majorana_iff_det`,
   `majorana_tfae`.
3. **N34 decides it, for charges that are gradings of the strand category.** The joint volume form
   `Λ⁵ ≅ 𝟙` of N34 is a nonzero morphism from the determinant to `𝟙`, so the determinant is neutral
   and the Majorana pair is allowed. Lean: `majorana_of_volume_form`. For every flavoured quantum
   observable universe with `id_𝟙 ≠ 0`: `majorana_of_flavoured`.

So the ruling of 2026-12-25 need not be a separate input. It is replaced by the volume forms and one
premise: **only gradings of the strand category restrict mass terms.** The premise is a choice, not a
theorem. `B − L` is preserved by the couplings but is not a grading, because it is `−6 ≠ 0` on the
determinant in the units of `threeBL`. The Dirac branch is the choice that `B − L` restricts mass terms
all the same.

## How this fits the two dualisations

The December 18 audit left open whether dualising `(T₃, B, Y)` and taking the complement `S ↦ Sᶜ`
are the same map. For every conserved charge the complement negates the charge, `B − L` included
(`strandCharge_compl`). So the full state always has the charge of the antiparticle of `ν^c`. It has
the same charge as `ν^c` exactly when the determinant is neutral (`strandCharge_univ_eq_empty`). On
charges, then, the volume form removes the difference between the two maps. The strand parity still
separates the two states, and nothing here identifies them as states.

## Scope

- Result 3 says that the mass term is allowed. It does not say that its coefficient is nonzero, and
  it gives no scale. `M_R` stays a named premise.
- The strength of the axioms matters. The flavoured universe has two separate volume forms, which
  give `2v = 0` and `3w = 0` (`two_mul_charge_V`, `three_mul_charge_W`). An integer grading of it is
  then zero on `V` and `W`, hypercharge included. Only the joint form keeps hypercharge
  (`2v + 3w = 0`). Result 3 holds in both cases, and the joint form is the case of physical interest.
- The charge is the same on all generations. Charges such as `L_e − L_μ` are not covered.
- The `SU(2)` anomaly vertex is an input of result 1. Without it `B` and `L` are conserved
  separately and `B` is not a strand charge.
- `thm:bring-a4-seesaw-pmns-weinberg-lock` neutralises the pair with a `B − L = 2` condensate. With
  the joint volume form `B − L` is not a grading, so permission does not need the condensate. Its
  role as the source of the scale is not affected.
- In a group with 2-torsion a parity can survive on `ν^c` (`lepton_parity_survives`). This is the
  usual `(−1)^L`.

## Relation to the colour determinant

The same hypothesis settles the colour question of the same date (PR #19837): there `Λ³W` must be
invisible to crossings, here `Λ²V ⊗ Λ³W` must be neutral. Both are read off from volume forms in N34.

## Literature

- K. S. Babu, R. N. Mohapatra, *Is there a connection between quantization of electric charge and a
  Majorana neutrino?*, Phys. Rev. Lett. 63 (1989) 938, and *Quantization of electric charge from
  anomaly constraints and a Majorana neutrino*, Phys. Rev. D 41 (1990) 271. They relate a Majorana
  neutrino to the uniqueness of hypercharge. This is the prior art for the first and last clauses of
  `majorana_tfae`, and must be cited wherever they are stated. Titles were checked against the OSTI
  records; the full texts were not read.
- J. C. Baez, J. Huerta, *The algebra of grand unified theories*, Bull. AMS 47 (2010) 483: one
  generation as an exterior algebra on five strands.
- P. Minkowski, Phys. Lett. B 67 (1977) 421, and S. Weinberg, Phys. Rev. Lett. 43 (1979) 1566: the
  Majorana mass and the `ΔL = 2` operator. Cited from the December 18 audit, not rechecked.

The determinant clause and result 3 were not found in a short search. That search was two queries,
so no claim of novelty is made.
