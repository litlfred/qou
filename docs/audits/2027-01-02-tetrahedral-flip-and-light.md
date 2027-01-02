# The tetrahedral flip and light

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Owner, relayed by the swarm manager: "and need to be able to do tetrahedral flip in electricl network/lightning claculation"; "prove for general model in QOU, not just SM"; "which vacuum loops are allowed".

## 1. Rules, fixed before the checks

- **F1. Light.** One number (the phase) on each edge. The curvature `F` of a triangle is the sum around it. The action is `Σ w_σ F_σ²`, one weight for each triangle. An edge that is new and inner is removed by least action.
- **F2. Allowed.** A move is *allowed* if the action before and after agree as functions of the phases on the old edges, after a change of the weights of single outer triangles. The weights may be any elements of a commutative ring, so they may depend on `q`. No weight is chosen to make it work.
- **F3. Scope.** All moves `k → l` with `k + l = D + 2` in every dimension `D`. A "no" holds for F1 and F2 only. If a wider class of boundary terms changes the answer, this is said.
- **F4. Colours.** The sum over the new edge is the one on `prop:quantum-six-j-identities`. Colours of neighbours are left free. No colour is put in to get nine; if the sum gives `[n][n+1]`, the note says for which neighbours and what is still chosen.
- **F5. Limit.** The large-colour limit of the 6j network is taken from a source or a page, with its hypotheses. What is not in a source is marked as my reading.
- **F6. The book's operator.** `tr D⁴` of the twisted operator, to second order in the phases, with the two cell conventions of the earlier notes.

Not blind. Known before: the manager's negative result for the 2-3 move, the target `[9][10]`, the state-sum theorem `face_two_three`. My hand argument for F1 to F3 was sketched before this commit; the scripts and the Lean were not written.
