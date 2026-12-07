---
doc_id: arxiv-1703.10007v5
doc_title: "A Course in Interacting Particle Systems"
section_id: sec-015-lyapunov-functions
section_title: "Lyapunov functions"
section_number: null
pages: 41-43
source_pdf: arxiv-1703.10007v5.pdf
source_sha256: c2548d17b24c9c5f
toc_source: outline
doc_brief: "A Course in Interacting Particle Systems — 64 sections: Front matter; Preface; Introduction"
---
We claim that𝑢(𝑛)
𝑡 (𝑥)≤𝑢 𝑡(𝑥)(𝑛≥0, 𝑡≥0). The proof is by induction. Clearly𝑢 (0)
𝑡 (𝑥)=
0≤𝑢 𝑡(𝑥)(𝑡≥0). Assuming that the statement holds for𝑛, we have
𝑢𝑡(𝑥)≥𝑢 0(𝑥)e−𝑐(𝑥)𝑡 +
∫ 𝑡
0
d𝑠e−𝑐(𝑥)𝑠 ∑︁
𝑦:𝑦≠𝑥
𝐺(𝑥,𝑦)𝑢 𝑡−𝑠(𝑦)
≥𝑢 0(𝑥)e−𝑐(𝑥)𝑡 +
∫ 𝑡
0
d𝑠e−𝑐(𝑥)𝑠 ∑︁
𝑦:𝑦≠𝑥
𝐺(𝑥,𝑦)𝑢 (𝑛)
𝑡−𝑠(𝑦)=𝑢 (𝑛+1)
𝑡 (𝑥).
Letting𝑛→∞we obtain𝑢 𝑡(𝑥)≥𝑃 𝑡(𝑥).
Proof of Theorem 2.7By Lemmas 2.8 and 2.9,𝑢solves the Kolmogorov backward equation
(2.14) with initial condition𝑓. If𝑢 ′ is another solution, then Lemma 2.10 implies that𝑢≤𝑢 ′,
showing that𝑢is minimal.
We conclude this section with the following observation.
Proposition 2.11(Uniqueness of solutions)The Kolmogorov backward equation (2.14) has
a unique bounded solution𝑢with initial condition𝑢 0=𝑓for each bounded function𝑓:𝑆→
[0,∞)if and only if the continuous-time Markov chain with generator𝐺is nonexplosive.
ProofFor each𝑟∈R, let𝑟 :𝑆→Rdenote the function that is constantly equal to𝑟. If
𝐺is explosive, then𝑢 𝑡 :=𝑃 𝑡1 and𝑢 ′
𝑡 :=1 (𝑡≥0)are two different bounded solutions of
the Kolmogorov backward equation (2.14) with initial condition𝑢 0 =𝑢 ′
0 =1 , proving that
solutions are not unique.
On the other hand, assume that𝐺is nonexplosive and that𝑢is a bounded solution with
initial condition𝑢 0 =𝑓. Since𝑢is bounded, there exist an𝑟≥0 such that𝑢 𝑡≤𝑟 (𝑡≥0).
Lemma 2.10 tells us that𝑃 𝑡𝑓≤𝑢 𝑡 (𝑡≥0). Also, since𝑟 −𝑢solves (2.14) with initial
condition𝑟 −𝑓, Lemma 2.10 tells us that𝑟 −𝑢 𝑡≥𝑃 𝑡(𝑟−𝑓)=𝑟 −𝑃 𝑡𝑓(𝑡≥0)where in
the last step we have used that𝐺is nonexplosive. Combining these inequalities, we see that
𝑢𝑡 =𝑃 𝑡𝑓(𝑡≥0).
2.4 Lyapunov functions
It is tempting to think of explosive continuous-time Markov chains as pathological, but
there exist very natural chains that are explosive. In fact, each transient chain can with a
suitable random time transformation be transformed into an explosive chain, so from this
point of view the distinction between transient and recurrent chains would appear to be more
fundamental than the distinction between explosive and nonexplosive chains. Nevertheless,
it is useful to have at our disposal a technique for proving that a given chain is nonexplosive.
In the present section, we will show how nonexplosiveness can be proved with the help of
Lyapunov functions. Below is the main result of this section. The term “Lyapunov function”
originates in the stability theory of ordinary differential equations but is sometimes also
used for certain functions occurring in Foster’s theorem, that gives necessary and sufficient
conditions for positive recurrence of a Markov chain. The role of the function𝐿in the
following theorem is similar, so using the term in a general sense, we may call it a Lyapunov
function too. Note that𝐺𝐿in condition (ii) below is well-defined by (2.13).
32Continuous-time Markov chains
Theorem 2.12(Sufficient conditions for nonexplosiveness)Let𝐺be the generator of a
continuous-time Markov chain with countable state space𝑆and let𝑐(𝑥):=−𝐺(𝑥,𝑥)(𝑥∈𝑆).
Assume that there exists a function𝐿:𝑆→[0,∞)and constant𝜆∈Rsuch that:
(i) sup{𝑐(𝑥):𝑥∈𝑆, 𝐿(𝑥)<𝐶}is finite for all𝐶 <∞,
(ii)𝐺𝐿≤𝜆𝐿.
Then the continuous-time Markov chain(𝑋 𝑡)𝑡≥0 with generator𝐺is nonexplosive and
E𝑥
𝐿(𝑋𝑡)

≤e 𝜆𝑡𝐿(𝑥) (𝑡≥0, 𝑥∈𝑆).
The proof of Theorem 2.12 depends on two lemmas.
Lemma 2.13(Exponential bound)Let(𝑋 𝑡)𝑡≥0 be a continuous-time Markov chain with
generator𝐺, started in𝑋 0 =𝑥. Assume that𝐿:𝑆→[0,∞)satisfies𝐺𝐿≤𝜆𝐿for some
𝜆∈R. Then
E𝑥
𝐿(𝑋𝑡)1{𝑡<𝜏}

≤e 𝜆𝑡𝐿(𝑥) (𝑡≥0),(2.16)
where𝜏denotes the explosion time of(𝑋 𝑡)𝑡≥0 .
ProofThe function𝑢 𝑡(𝑥):=𝐿(𝑥)𝑒 𝜆𝑡 satisfies 𝜕
𝜕𝑡𝑢𝑡≥𝐺𝑢 𝑡(𝑡≥0), so Lemma 2.10 tells us
that𝑃 𝑡𝑢0≤𝑢 𝑡(𝑡≥0), which is the same as (2.16).
Lemma 2.14(Bounded jump rates)Let𝐺be the generator of a continuous-time Markov
chain with countable state space𝑆and let𝑐(𝑥):=−𝐺(𝑥,𝑥) (𝑥∈𝑆). Assume that
sup𝑥∈𝑆 𝑐(𝑥)<∞. Then𝐺is nonexplosive.
ProofLet(𝑋 𝑥
𝑡)𝑡≥0 be the continuous-time Markov chain with generator𝐺and initial state
𝑥, constructed from its embedded discrete-time Markov chain(𝑌 𝑥
𝑘)𝑘≥0 and i.i.d. standard
exponential random variables(𝜎𝑘)𝑘≥0 as in Section 2.2. Let𝑁be the total number of jumps,
which may be finite or infinite, and let𝜏denote the explosion time. On the event that𝑁 <∞
we have𝜏=∞while on the event that𝑁=∞we have
𝜏=
∞∑︁
𝑘=0
𝜎𝑘/𝑐(𝑌𝑥
𝑘).
By our assumption that𝐶:=sup 𝑥∈𝑆 𝑐(𝑥)<∞we can estimate this from below by
𝜏≥𝐶 −1
∞∑︁
𝑘=1
𝜎𝑘
which is∞a.s. by the strong law of large numbers.
Proof of Theorem 2.12It suffices to prove that𝐺is nonexplosive, since the statement about
the expectation of𝐿(𝑋 𝑡)then follows from Lemma 2.13. We set
𝑆𝐶 :=

𝑥∈𝑆:𝐿(𝑥)<𝐶
	
and define a generator𝐺 𝐶 by
𝐺𝐶(𝑥,𝑦):=
(
𝐺(𝑥,𝑦)if𝑥∈𝑆 𝐶,
0 if𝑥∉𝑆 𝐶
