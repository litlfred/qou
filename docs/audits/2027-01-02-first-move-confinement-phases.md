# The first move: for which values of q a particle stays bound

Draft, 2027-01-02. It shows what a cut looks like. Nothing is merged before the owner has seen it.

## What moves

Five pages leave the chapter *Nuclear Interactions and Binding* for a short new chapter in the speculations volume, "For Which Values of $q$ a Particle Stays Bound". I read each page in full.

| Page | What it says | What happens to the text |
|---|---|---|
| `prop:confinement-phase-stratification` | The set of values of $q$ at which a particle is bound is open, and what holds it together does not change along a connected piece of it | no word changed |
| its proof | half a page of topology, also in Lean | no word changed |
| `rem:confinement-phase-stratification-interpretation` | One connected piece is expected for a simple particle; not proved | first paragraph kept; second paragraph leaves the paper, see below |
| `conj:confinement-phase-boundaries` | What happens at the edge of that set | stays a conjecture, stays open; one reference corrected, see below |
| `rem:phase-scoped-applicability` | Which statements the conjecture would limit to one connected piece | no word changed |

Links got the name of their volume in front. The old addresses are recorded, in the field `renamedFrom`.

## Why it can move

No result, definition or example of the main volumes uses any of the five pages. I checked the declared dependencies and the links in the text. Only the opening of the section mentioned them, and one sentence in the opening of the part on selection.

## What the main volume says now

The opening of the section, before:

> The selection results so far hold at a fixed $q$. This subsection asks how they depend on $q$, states the macroscopic cluster chamber, and proves that the selected optimum is stable and strongly dual.
>
> The phase-stratification proposition proves that the confinement locus $\Omega(P)$ of a confined particle is open in $q > 1$ and that the active support is constant on a strictly complementary phase. A remark discusses the expected topology of $\Omega(P)$, the phase-boundary conjecture describes its walls, and a scope remark records that every confinement theorem holds on open strata only.

After:

> The selection results so far hold at a fixed $q$. This subsection states the macroscopic cluster chamber, and proves that the selected optimum is stable and strongly dual. How the selection depends on $q$ is not treated here.

In the opening of the part on selection, "The phase subsection shows that these results hold on open phases in $q$, states the macroscopic cluster chamber, and proves LP-dual stability" becomes "The chamber subsection states the macroscopic cluster chamber, and proves LP-dual stability".

The title of the section loses the words "Phase stratification". The list of definitions and results in Annex F loses two rows.

## The opening of the new chapter

> The confinement results of the monograph are stated at a fixed value of $q$. This chapter asks what happens to a bound particle when $q$ changes. It proves two things. The set of values at which the particle is bound is open, and the blocks that hold it together do not change along a connected piece of that set, as long as the optimum is strictly complementary. What happens at the edge of the set is a conjecture, and open. No result of the monograph depends on this chapter.

## What the full reading found

1. **The conjecture had no open work item.** Both beans it named are closed: `qou-50a7` and `qou-qynz`. The new bean `qou-cpb4` holds what is open: items 2, 4 and 5, and the condition in item 3.
2. **A wrong reference in the conjecture.** It took the stability index $\sigma_F$ from the proposition above, which does not define it. It now points to shell-closure stability, which does.
3. **A paragraph that does not belong.** The second paragraph of the interpretation counts 49 premises of the model and has nothing to do with this subject. It goes to the Recycle Bin when this is merged. Its record stays in `docs/audits/2026-12-30-vol1234-wave15-ntable-ftable-master.md`.
4. **Left as it is:** the interpretation says that the set "can be disconnected" for a composite particle. No example is given.

## Literature

No claim is new here. The sources of the proved parts are named at the proposition on semialgebraic loci in the foundations, to which the conjecture links.

## Before it can merge

- The owner's yes to this cut.
- A fresh reading of the proposition against its Lean, by someone other than me, because its page changed (links only).
- The copy of the paragraph in the Recycle Bin.
- No Lean file of the library changes; the small Lean file beside the proposition moves with it. No Lean build was run.
