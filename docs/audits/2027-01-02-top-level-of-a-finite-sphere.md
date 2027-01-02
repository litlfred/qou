# Is 9 the top level of a finite quantum sphere?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text. The electron mass is used in one remark in section 5; otherwise no measured value.
It continues `2027-01-02-the-loop-as-spectral-operator.md`. Idea from the swarm manager.

A body of n weak strands in the symmetric state has n + 1 states, V_n. Its operators End(V_n) split into the levels 0, 1, ..., n, each once. This is a finite quantum sphere, and its top level is n. With 10 states the top level would be 9.

## 1. Rules, fixed before the checks

- **U1.** X_+ X_-, acting on End(V_n) by the adjoint action with the relations and the product rule of the book, has the levels q[k][k+1], k = 0, ..., n, each once.
- **U2.** The cup and cap number 1/([n][n+1]) is the value of the top level in some process.
- **U3.** A process measures the inverse of the top level, and this agrees with the owner's principle that the coupling is seen from a long distance.
- **U4.** The book has a free body whose state space counts as [10]. I look at what the book has, not for the value.

*Derived* needs all four. Known before this commit: the splitting of End(V_n), standard.

The rules were committed in 1091defd47.

## 2. Answer

**Selected, and in tension with the owner's principle.** U1 holds. U2 and U4 fail. U3 fails as a long-distance coupling.
The idea does give a clean meaning to "one level": the top one. But it replaces the question "why level 9" by "why a body with nine strands", and the book has none that is free.

## 3. U1 holds: the same operator, the same q

Take the relations of the corpus (`comm_rel` in `q_ns_spin_chain.lean`) and the same product rule, X(fg) = X(f) k(g) + f X(g). Then X(M) = (XM - MX) k^-1 on End(V_n).
On the operators of weight 0, X_+ X_- has exactly the levels q[k][k+1], k = 0, ..., n, each once (exact, n up to 10, q = 2 and 3/2). So the top level of the body with [n + 1] states is q[n][n+1], in the scale and order of the book's X_+ X_-. On other weights X_+ X_- is not constant on a level, unlike the Casimir.

*No by-product.* The relation X_+ X_- - q^2 X_- X_+ = (1 - k^2)/(1 - q^-2) has this form because X_+ and X_- have coefficient 1 on the generators. With another scale the right side changes by the same number. So it is the same choice written twice, and the book's Casimir C_q has [k][k+1] without q (earlier note, section 4). The factor q is not explained here. (Corrected after the independent reading.)

*The two labels.* The operator has n strands going in and n coming out, so 2n. That does explain why the same n is a spin for L and a number of strands for the body.

## 4. U2 fails: the cup and cap number belongs to another process

- The share of the top level in the average over a closed body is [2n+1]/[n+1]^2. This is not 1/([n][n+1]) (exact, n = 2 to 10).
- 1/([n][n+1]) joins a body of n strands to one of n - 1 strands. There the number of strands changes. Levels of End(V_n) keep it.

So two different processes give the same product, and nothing joins them yet.

## 5. U3: the top level is the short distance

On a sphere, level 1 is the slowest change with direction and the top level the fastest. An inverse of L at the top is the *smallest* term of the propagator. At long distance the term with level 1 is the largest, and 1/L_1 = 1/(q[2]).
The sum of all terms is [n]/(q[n+1]), and here too no single level is left.

So a coupling 1/L_n is a value at the finest resolution of the body. That is the opposite of a coupling that does not look inside. **This contradicts the owner's principle**, if the formula is the coupling at long distance.

*Which distance is "bare"? (swarm manager)* In physics 1/alpha changes with the scale Q by 2/(3 pi) ln(Q/m) when only the electron is light. The book adds exactly 2/(3 pi), from Bring's surface. That the two coefficients are equal was noted on 2026-12-04 (`2026-12-04-em-mass-conjecture-tests.md`). Read this way, the bare value belongs to a scale of 1.4 MeV, or 3.2 MeV with the usual threshold constant, which is about 140 or 60 fm. This is far outside a nucleon. Then the bare value is a long-distance value as far as confined quarks are concerned, and the top level (the shortest distance) is the reading in trouble. The same audit notes that the next term of the book is not the next term of QED, so the formula as a whole is not "one step of running". It is an observation about one number. "One unit of logarithm" has no reason yet, and nothing may be chosen by it.

*Another way out, with a price.* The book calls 1/(q [9][10]) the *bare* value and adds a long-distance term from the zero modes. A bare value may belong to the short distance. But then the formula is no longer protected by the principle that excluded the quarks. And in physics the coupling changes between short and long distance by the charged particles in the vacuum, which would have to be shown to be small here. I do not choose this way. It is a question for the owner.

## 6. U4: no free body with [10] states

- The body of nine quark doublets has [10] weak states, but it is confined and excluded.
- Three quarks in the symmetric colour state have ten states. Their natural count is [4][5]/[2] = [7] + [3], and not [10] (exact). They are confined too.
- The ten pairs of zero modes count as [3][3] + 1.
- The free bodies of the book have n = 1, 2, 3.

So there is no candidate. I looked only at bodies already in the notes.

## 7. What is left

The pair [n][n+1] is the top of the spectrum of one operator on one body. Open are the body with n = 9, the factor q (a choice of scale and order), and the meaning as a coupling.

## 8. Limits

Script: `scripts/top_level_check.py`, exact. Not in Lean for End(V_n). The remark on distances is the usual reading of levels on a sphere, by hand. q-fuzzy spheres: Grosse, Madore, Steinacker, hep-th/0005273, named in an earlier audit and not read here.
