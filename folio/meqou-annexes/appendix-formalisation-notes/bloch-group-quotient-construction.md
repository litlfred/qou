> *General Volume 0 foundation:* The concrete presentation of the pre-Bloch group $\mathcal{P}(F)$ by Suslin--Rogers pentagon generators and its universal property are proved in Volume 0 ([pre-Bloch pentagon quotient](#meqou-foundations:prop:pre-bloch-pentagon-quotient)); this annex entry retains the formalisation notes and structure table.

<!-- lean-terms: context -->

The pre-Bloch group $\mathcal{P}(F)$ of a field `F`, in Suslin's sense, admits a concrete Lean construction, named `BlochGroup F` in Lean, as the quotient

$$
  \mathcal{P}(F) \;:=\; \mathrm{FreeAbelianGroup}\bigl(\mathrm{PreBlochElement}\,F\bigr)
            \;\big/\; \mathrm{pentagonSubgroup},
$$

where `PreBlochElement F` carries the pre-Bloch elements (`val ≠ 0` and `val ≠ 1`) and `pentagonSubgroup` is the `AddSubgroup.closure` of the constrained five-term Suslin--Rogers pentagon generators (`validPentagonRelationGenerators`). The quotient inherits an `AddCommGroup` structure from `QuotientAddGroup` in Mathlib, carries the canonical additive projection `quot : PreBlochGroup F →+ BlochGroup F`, satisfies the quotient universal property (`quot_universal_property`), and annihilates every constrained Rogers generator (`quot_rogersGenerator_eq_zero`). The Bloch group $B(F)$ proper is the kernel of $\mathcal{P}(F) \to \Lambda^2 F^{\times}$, $[z] \mapsto z \wedge (1 - z)$ \cite{suslin1991}; this quotient is its ambient group, not $B(F)$ itself.

See [Table](#tbl:bloch-group-quotient-construction-table-data) for the Lean structure.

Restricting from arbitrary five-tuples (`PentagonShape F`) to `RogersPair F` ($(x, y) \in (F \setminus \{0, 1\})^2$ with $x \neq y$) enforces Suslin's five-term shape relations:

$$
  e_3 \;=\; y / x, \qquad
  e_4 \;=\; (1 - x^{-1})/(1 - y^{-1}), \qquad
  e_5 \;=\; (1 - x)/(1 - y),
$$

with domain-validity proofs (`RogersPair.shape₃`, `RogersPair.shape₄`, `RogersPair.shape₅`) establishing $e_i \notin \{0, 1\}$ over every `[Field F]`. Connecting `BlochGroup F` (that is, $\mathcal{P}(F)$) to the analytic class `HasBlochGroup ℝ` additionally couples `pentagonSubgroup` to the Bloch--Wigner regulator homomorphism $D \colon B(\mathbb{C}) \to \mathbb{R}$ and Borel--Suslin kernel torsion ([borel1974](#cite:borel1974), [suslin1991](#cite:suslin1991)).

**Archimedean specialisation.** The generic $\mathrm{BlochGroup}[\mathrm{Field}\ F]$ construction instantiates the pentagon and Bloch-group relation at $\mathbb{R}$.
