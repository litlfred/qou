---
doc_id: arxiv-1703.10007v5
doc_title: "A Course in Interacting Particle Systems"
section_id: sec-014-generator-construction
section_title: "Generator construction"
section_number: null
pages: 38-41
source_pdf: arxiv-1703.10007v5.pdf
source_sha256: c2548d17b24c9c5f
toc_source: outline
doc_brief: "A Course in Interacting Particle Systems — 64 sections: Front matter; Preface; Introduction"
---
Let𝐺be the generator of a continuous-time Markov chain with countable state space
𝑆. Generalizing our earlier definition to countable state spaces, we call the collection of
subprobability kernels(𝑃 𝑡)𝑡≥0 defined in (2.12) theMarkov semigroupwith generator𝐺. In
this section we make a more direct link between(𝑃 𝑡)𝑡≥0 and𝐺.
We calculate with infinite matrices as in the finite case. We observe that if𝑓:𝑆→Ris
nonnegative, then all terms in the infinite sum𝐺𝑓(𝑥):= ˝
𝑦∈𝑆 𝐺(𝑥,𝑦)𝑓(𝑦)except one are
nonnegative so
𝐺𝑓:𝑆→(−∞,∞]is well-defined for all𝑓:𝑆→[0,∞).(2.13)
Let𝑢:𝑆×[0,∞)→[0,∞)be a function. We say that𝑢solves theKolmogorov backward
equation
𝜕
𝜕𝑡𝑢𝑡(𝑥)=
∑︁
𝑦
𝐺(𝑥,𝑦)𝑢 𝑡(𝑦) (𝑡≥0, 𝑥∈𝑆),(2.14)
if the function𝑡↦→𝑢 𝑡(𝑥)is continuously differentiable for each𝑥∈𝑆and (2.14) holds. By
(2.13), the right-hand side of (2.14) is well-defined, and the equality in (2.14) implies that it
must be finite. We say that𝑢is aminimalsolution to (2.14) if any other solution𝑢 ′ with the
same initial condition𝑢 ′
0 =𝑢 0 satisfies𝑢 𝑡(𝑥)≤𝑢 ′
𝑡(𝑥)for all𝑡≥0 and𝑥∈𝑆. Note that for
2.3 Generator construction29
a given initial condition, there can be at most one minimal solution to (2.14). The following
theorem is the main result of this section.
Theorem 2.7(Generator construction)Let𝐺be the generator of a continuous-time Markov
chain with countable state space𝑆and let(𝑃 𝑡)𝑡≥0 be the Markov semigroup with generator
𝐺. Then for each bounded function𝑓:𝑆→[0,∞), the function
𝑢𝑡(𝑥):=𝑃 𝑡𝑓(𝑥) (𝑡≥0, 𝑥∈𝑆)
is the minimal solution to the Kolmogorov backward equation (2.14) with initial condition𝑓.
To prepare for the proof of Theorem 2.7, as a first step, we set𝑐(𝑥):=−𝐺(𝑥,𝑥)(𝑥∈𝑆),
and we consider the equation
𝑢𝑡(𝑥)=𝑢 0(𝑥)e−𝑐(𝑥)𝑡 +
∫ 𝑡
0
d𝑠e−𝑐(𝑥)𝑠 ∑︁
𝑦:𝑦≠𝑥
𝐺(𝑥,𝑦)𝑢 𝑡−𝑠(𝑦).(2.15)
By definition, a solution to (2.15) is a function𝑢:𝑆×[0,∞)→[0,∞)such that𝑡↦→𝑢 𝑡(𝑥)is
measurable for all𝑥∈𝑆and (2.15) holds for all𝑡≥0 and𝑥∈𝑆. Note that since𝐺(𝑥,𝑦)≥0
for𝑥≠𝑦, the sum over𝑦and consequently also the integral over𝑠are well-defined, even
though a priori the outcome may be∞(a posteriori, of course, (2.15) implies that the outcome
must be finite).
Lemma 2.8(First jump decomposition)Under the assumptions of Theorem 2.7, the function
𝑢solves (2.15) with𝑢 0=𝑓.
ProofSince𝑓is bounded𝑢 𝑡(𝑥):=𝑃 𝑡𝑓(𝑥)<∞for all𝑡≥0 and𝑥∈𝑆. (This is the only place
in the proof where we use the boundedness of𝑓.) Let(𝑋 𝑥
𝑡)𝑡≥0 be the continuous-time Markov
chain with generator𝐺and initial state𝑥∈𝑆, constructed from the embedded discrete-time
Markov chain(𝑌 𝑥
𝑘)𝑘≥0 and i.i.d. standard exponential random variables(𝜎 𝑘)𝑘≥0 as in the
previous section. We extend𝑓to𝑆 ∞ by setting𝑓(∞):=0 so that𝑃 𝑡𝑓(𝑥)=E[𝑓(𝑋 𝑥
𝑡)]. Let
𝜏𝑘 denote the time when(𝑋 𝑥
𝑡)𝑡≥0 makes its𝑘-th jump. If𝑐(𝑥)=0, then𝜏 1 =∞a.s. and
𝑋𝑡 =𝑥a.s. for all𝑡≥0, which implies𝑢 𝑡(𝑥)=𝑃 𝑡𝑓(𝑥)=E[𝑓(𝑋 𝑡)]=𝑓(𝑥)(𝑡≥0), so (2.15)
is trivially satisfied with𝑢 0(𝑥)=𝑓(𝑥). We assume, therefore, from now on that𝑐(𝑥)>0.
In this case, conditional on𝜏 1=𝑠and𝑋 𝑥
𝜏1 =𝑦, the process(𝑋 𝑥
𝜏1+𝑡)𝑡≥0 is equally distributed
with(𝑋 𝑦
𝑡)𝑡≥0 , which allows us to write
E[𝑓(𝑋 𝑥
𝑡)]=𝑓(𝑥)P[𝜏 1>𝑡]+
∫ 𝑡
0
P[𝜏1∈d𝑡]
∑︁
𝑦:𝑦≠𝑥
P[𝑋 𝑥
𝜏1 =𝑦]P

𝑓(𝑋 𝑦
𝑡−𝑠)

=𝑓(𝑥)e −𝑐(𝑥)𝑡 +
∫ 𝑡
0
𝑐(𝑥)e−𝑐(𝑥)𝑠 d𝑠𝑐(𝑥) −1
∑︁
𝑦:𝑦≠𝑥
𝐺(𝑥,𝑦)𝑃 𝑡−𝑠 𝑓(𝑦),
which shows that𝑢𝑡 :=𝑃 𝑡𝑓solves (2.15) with𝑢 0=𝑓.
Lemma 2.9(The backward equation)If a function𝑢:𝑆×[0,∞)→[0,∞)solves (2.14),
then it solves (2.15). Conversely, each bounded solution to (2.15) also solves (2.14).
ProofIf𝑢solves (2.14), then
𝜕
𝜕𝑡𝑢𝑡(𝑥)+𝑐(𝑥)𝑢 𝑡(𝑥)=
∑︁
𝑦:𝑦≠𝑥
𝐺(𝑥,𝑦)𝑢 𝑡(𝑦),
30Continuous-time Markov chains
which implies
𝜕
𝜕𝑡

e𝑐(𝑥)𝑡𝑢𝑡(𝑥)

=e 𝑐(𝑥)𝑡 ∑︁
𝑦:𝑦≠𝑥
𝐺(𝑥,𝑦)𝑢 𝑡(𝑦) (𝑡≥0, 𝑥∈𝑆).
Integrating and then multiplying both sides of the equation by𝑒−𝑐(𝑥)𝑡 , we obtain
𝑢𝑡(𝑥)=𝑢 0(𝑥)e−𝑐(𝑥)𝑡 +
∫ 𝑡
0
d𝑠e−𝑐(𝑥)(𝑡−𝑠) ∑︁
𝑦:𝑦≠𝑥
𝐺(𝑥,𝑦)𝑢 𝑠(𝑦),
which after the substitution𝑠↦→𝑡−𝑠yields (2.15).
Conversely, if (2.15) holds and𝑢is bounded, then the right-hand side is continuous in𝑡
for each𝑥and hence so is the left-hand side. But then the right-hand side must actually be
continuously differentiable as a function of𝑡and the same must be true for the left-hand
side. We can then reverse the argument above (differentiating instead of integrating) to obtain
(2.14).
Lemma 2.10(Comparison principle)Let𝐺be the generator of a continuous-time Markov
chain with countable state space𝑆and let(𝑃 𝑡)𝑡≥0 be the Markov semigroup with generator
𝐺. Assume that𝑢:𝑆×[0,∞)→[0,∞)satisfies
𝜕
𝜕𝑡𝑢𝑡(𝑥)≥
∑︁
𝑦
𝐺(𝑥,𝑦)𝑢 𝑡(𝑦) (𝑡≥0, 𝑥∈𝑆),
where𝑡↦→𝑢 𝑡(𝑥)is continuously differentiable for each𝑥∈𝑆. Then
𝑃𝑡𝑢0(𝑥)≤𝑢 𝑡(𝑥) (𝑡≥0, 𝑥∈𝑆).
ProofLet(𝑋 𝑥
𝑡)𝑡≥0 be the continuous-time Markov chain with generator𝐺and initial state𝑥
and as in Section 2.2, let𝜏𝑘 denote the time of its𝑘-th jump, for 1≤𝑘≤𝑁, where𝑁denotes
the total number of jumps, which may be finite or infinite, and let𝜏denote the explosion
time. Then
𝑃𝑡𝑢0(𝑥)=E

𝑢0(𝑋𝑥
𝑡)1{𝑡<𝜏}

(𝑡≥0).
On the event that𝑁 <∞we set𝜏 𝑘 :=∞for𝑘 >𝑁and we define
𝑢(𝑛)
0 (𝑥)=E

𝑢0(𝑋𝑥
𝑡)1{𝑡<𝜏𝑛}

(𝑡≥0).
Then
𝑢(𝑛)
𝑡 (𝑥)−→
𝑛→∞
𝑃𝑡𝑢0(𝑥) (𝑡≥0).
Using the same argument as in the proof of Lemma 2.8, we see that
𝑢(𝑛+1)
𝑡 (𝑥)=𝑢 0(𝑥)e−𝑐(𝑥)𝑡 +
∫ 𝑡
0
d𝑠e−𝑐(𝑥)𝑠 ∑︁
𝑦:𝑦≠𝑥
𝐺(𝑥,𝑦)𝑢 (𝑛)
𝑡−𝑠(𝑦).
By the same argument as in the proof of Lemma 2.9, with all equalities replaced by inequal-
ities,
𝑢𝑡(𝑥)≥𝑢 0(𝑥)e−𝑐(𝑥)𝑡 +
∫ 𝑡
0
d𝑠e−𝑐(𝑥)𝑠 ∑︁
𝑦:𝑦≠𝑥
𝐺(𝑥,𝑦)𝑢 𝑡−𝑠(𝑦).
