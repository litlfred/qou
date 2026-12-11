---
doc_id: arxiv-1604.08304v4
doc_title: "STOCHASTIC R MATRIX FOR Uq(A(1) n )"
section_id: sec-006-32-discrete-time-markov-chain-with-particle-numb
section_title: "Discrete time Markov chain with particle number constraint"
section_number: 3.2
pages: 9-10
source_pdf: arxiv-1604.08304v4.pdf
source_sha256: cd1ce8a4348f752c
toc_source: outline
---
Markov processes by specializing the transfer matrix (32). First w e consider a system governed by the
evolution equation
|P (t + 1)⟩ =T (l,z |m1,...,mL
w1,...,wL
)|P (t)⟩ ∈Vm1 ⊗ · · · ⊗VmL. (38)
It admits an interpretation as the master equation of a Markov pro cess with the discrete time variable t
if T =T (l,z |m1,...,mL
w1,...,wL
) satisﬁes
(i) Non-negativity; all the elements (35) belong to R≥0,
(ii) Sum-to-unity property; ∑
α1,...,αLTα1,...,αL
β1,...,βL = 1 for any ( β1,...,β L) ∈Bm1 × · · · ×BmL .
6 W e warn that |α1, . . . , αL⟩ with αi = (αi, 1, . . . , αi,n +1) ∈ Bmi here is diﬀerent from the one in (2).
10 A. KUNIBA, V. V. MANGAZEEV, S. MARUYAMA, AND M. OKADO
The latter represents the total probability conservation. In ord er to satisfy them, we introduce the
specialization
T (l|m1,...,m L) := T (l,ql| m1,...,m L
qm1,...,qmL ) for l ∈ Z≥0, (39)
which still forms a commuting family [ T (l|m1,...,m L),T (l′|m1,...,m L)] = 0 as a consequence of (33).
Now we see that (39) satisﬁes the above conditions (i) and (ii) provid ed that l ≤ min{m1,...,m L} and
q ∈ R>0. In fact, l ≤ min{m1,...,m L} implies that all the relevant S matrices in (32) are reduced to
the form (23) from which (i) is obvious. To conﬁrm (ii), evaluate ∑
α1,...,αLTα1,...,αL
β1,...,βL by substituting (22)
into (32) or (35) as
∑
αi∈Bmi
∑
γ1,...,γL∈Bl
δα1+γ1
γL+β1
Φq2 (¯γ1| ¯β1;q−2l,q −2m1) · · ·δαL+γL
γL−1+βL
Φq2 (¯γL| ¯βL;q−2l,q −2mL )
=
∑
γ1,...,γL∈Bl
θ(γ1 ≤γL +β1)Φq2 (¯γ1| ¯β1;q−2l,q −2m1) · · ·θ(γL ≤γL−1 +βL)Φq2 (¯γL| ¯βL;q−2l,q −2mL ).
One may remove θ(γi ≤γi−1 +βi) for any i since Φ q2 (¯γi| ¯βi;q−2l,q −2mi ) = 0 unless ¯γi ≤ ¯βi. Note further
that γi = (γi,1,...,γ i,n+1) ∈ Bl is in one-to-one correspondence with ¯ γi = (γi,1,...,γ i,n) ∈ Zn
≥0 such
that |¯γi| ≤ l. Therefore the sum over γi ∈Bl may be replaced by ¯γi ∈ Zn
≥0 such that |¯γi| ≤ l. Then the
above sum is evaluated by applying (24) |q→q2 , yielding 1.
In this way we obtain a commuting family of evolution systems associat ed with (39) among which the
cases l ≤ min{m1,...,m L} can be regarded as discrete time Markov processes.
The diagram (35) is naturally interpreted in terms of n species of particles obeying stochastic dynamics
on the one-dimensional lattice. It is supplemented with an extra lane (auxiliary space) which particles
get on or get oﬀ when they leave or arrive at a site. The local situatio n at the i-th site from the left with
βi = (βi,1,...,β i,n+1) ∈Bmi and γi = (γi,1,...,γ i,n+1) ∈Bl is depicted as follows.
γi−1,n
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownrightn · · · ·n
❄
✲
γi,n
/bracehtipdownleft/bracehtipupright/bracehtipupleft/bracehtipdownrightn · · ·n
γi−1, 1
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
1 · · · · 1
❄
✲
γi, 1
/bracehtipdownleft/bracehtipupright/bracehtipupleft/bracehtipdownright
1 · · ·1
βi, 1
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
1 · · · · ·1
βi, 2
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
2 · · · · ·2 · · ·
βi,n
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownrightn · · · · ·n
βi,n +1
/bracehtipdownleft/bracehtipupright/bracehtipupleft/bracehtipdownright
✛ mi ✲
The site i can accommodate up to mi particles. The βi,a is the number of particles of species a for
a ∈ [1,n ] and the vacancy for a =n + 1. Among the βi,a particles of species a, γi,a (≤βi,a) of them are
moving out to the right while γi−1,a are moving in from the left. The former event contributes the fact or
Φq2 (¯γi| ¯βi;q−2l,q −2mi ) to the total rate. The number of particles on the extra lane is at m ost l at every
border of the adjacent sites. Such a dynamics is closely parallel with its deterministic counterpart, an
integrable cellular automaton known as box-ball system with capacity-l carrier and capacity- mi box at
site i. See [13] and references therein.
