# The second move: strand counts that do not split, and a phase for beta decay

Draft, 2027-01-02. Nothing is merged before the owner has seen it.

## What moves

The section "Algebraic primality and two-row Markov bar parity" leaves *Nuclear Interactions and Binding*. Nine pages go to a new chapter in the speculations volume, "Open Questions on Nuclei". Later moves from the nuclear chapter can add sections to it. I read each page in full.

| Page | What it says | What happens to the text |
|---|---|---|
| `def:algebraic-primality` and its remark | A number of strands is "prime" when its state does not come from smaller numbers; meant as a stand-in for magic numbers | no word changed |
| `prop:n-equals-1-vacuous-magic`, with proof | The number 1 is prime, for a trivial reason | no word changed |
| `prop:q-beta-cos-resummation`, with proof | If an operator has two opposite phases, half its trace is a cosine | no word changed |
| `prop:q-beta-eigenphase-hecke-obstruction`, with proof | No combination of braids on three strands, with coefficients rational in $q$, has these phases | one step of the proof corrected, see below |
| `conj:q-beta-transfer-eigenphase` | The model supplies another operator that does | stays a conjecture, stays open, work item `qou-pdix` (open) |
| the old opening of the section | | Recycle Bin |

Links got the name of their volume in front. The old addresses are recorded, in the field `renamedFrom`.

## Why it can move

Two pages outside the section used the cosine identity, and neither needs it:

- `rem:neutron-qvalue-comparison` cited it for the fact that a cosine is at most 1. The sentence stays, without the link.
- `conj:tau-M-asymptotic-rep-theory` lists it as a dependency. That conjecture is itself to move to the speculations; until then its dependency points there.

## What the main volume says now

In the opening on selection, "The four subsections" becomes "The three subsections", and this sentence goes:

> The primality subsection defines algebraic primality and records the bar-parity structure of the $\mathfrak{Q}_\beta$ ladder at the canonical Markov weight.

The list of definitions and results in Annex F loses five rows. The proposition on bar parity that the old opening also named is in the foundations, and stays there.

## The two openings of the new chapter

> It collects ideas on nuclei that no result of the monograph uses. The first concerns magic numbers, the counts at which a nucleus is unusually stable. The confinement program selects one state for each number of strands. A count is called algebraically prime when its state does not come from smaller counts. Whether the magic numbers are the prime ones is not known. Only the count $1$ is settled, and it is prime for a trivial reason: $1$ is not a sum of smaller positive numbers.

> The energy of beta decay could carry a correction by a cosine. This would follow if an operator for the decay had two opposite phases on the two-dimensional representation of three strands. Half its trace would then be the cosine. No combination of braids on three strands whose coefficients are rational functions of $q$ has these phases. That the model supplies some other operator that does is a conjecture, and open.

## What the full reading found

**One step of a proof did not follow as written.** In the proof that no such combination of braids exists, the bounds $z - 1 \ge q - 2$ and $h \ge 1$ were said to give $\alpha \ge q - 2$. Since $\alpha = (z-1)h/2$, they give $\alpha \ge (q-2)/2$. The page now says that. The argument needs only that $\alpha$ grows without bound, so the result is unchanged. Lean proves the stronger bound by a finer estimate.

## Literature

No claim is new here.

## Before it can merge

- #22744 merges first; this draft is built on it.
- The owner's yes to this cut.
- A fresh reading of the changed result pages against their Lean, by someone other than me.
- No Lean file of the library changes; two small Lean files beside the definition and the first proposition, and one beside the cosine identity, move with their pages. No Lean build was run.
