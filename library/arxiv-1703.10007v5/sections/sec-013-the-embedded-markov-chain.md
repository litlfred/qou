---
doc_id: arxiv-1703.10007v5
doc_title: "A Course in Interacting Particle Systems"
section_id: sec-013-the-embedded-markov-chain
section_title: "The embedded Markov chain"
section_number: null
pages: 37-38
source_pdf: arxiv-1703.10007v5.pdf
source_sha256: c2548d17b24c9c5f
toc_source: outline
doc_brief: "A Course in Interacting Particle Systems — 64 sections: Front matter; Preface; Introduction"
---
2.2 The embedded Markov chain
Continuous-time Markov processes with countable state space (also known as continuous-
time Markov chains) can in many ways be treated in the same way as those with a finite
state space, but there are some complications. The first complication one has to deal with is
that such processes may explode. The second complication is that their long-time behavior
is more complicated than in the finite case: they may fail to have invariant laws, or have
invariant (in particular reversible) measures that are infinite. For this reason, they need to be
distinguished into positive recurrent, null recurrent, and transient processes. A good general
reference for this material is [Lig10, Chapter 2].
We calculate with matrices indexed by a countably infinite set𝑆in the same way as for finite
𝑆, provided the infinite sums are well-defined (that is, not of the form∞−∞). Generalizing
our earlier definition, we say that𝐾is asubprobability kernelif ˝
𝑦𝐾(𝑥,𝑦)≤1 for all𝑥∈𝑆.
Also when𝑆is infinite, we define generators as in (2.4). Note that
∑︁
𝑦∈𝑆
𝐺(𝑥,𝑦)=𝐺(𝑥,𝑥)+
∑︁
𝑦:𝑦≠𝑥
𝐺(𝑥,𝑦).
Since𝐺(𝑥,𝑦)≥0 for𝑥≠𝑦, the infinite sum on the right-hand side is always well-defined,
though a priori it may be infinite. The condition ˝
𝑦𝐺(𝑥,𝑦)=0 says that it must be finite
and equal to−𝐺(𝑥,𝑥), however. In the special context of continuous-time Markov chains, a
generator is traditionally called aQ-matrix(and denoted as𝑄) but we will stick to the term
generator.
It is well-known [Lig10, Section 2.5.2] that one can construct a continuous-time Markov
chain with generator𝐺from its associated embedded discrete Markov chain and independent,
exponentially distributed holding times. We now recall this construction. Let𝐺be a generator,
let𝑐(𝑥):=−𝐺(𝑥,𝑥)(𝑥∈𝑆), and let𝐾be the probability kernel on𝑆defined by
𝐾(𝑥,𝑦):=
 

𝑐(𝑥)−1𝐺(𝑥,𝑦)if𝑐(𝑥)>0, 𝑥≠𝑦,
1 if𝑐(𝑥)=0, 𝑥=𝑦,
0 otherwise.
For each𝑥∈𝑆, let(𝑌 𝑥
𝑘)𝑘≥0 be the discrete-time Markov chain with initial state𝑌 𝑥
0 =𝑥and
transition kernel𝐾. Set𝑁:=inf{𝑛≥0 :𝑐(𝑌 𝑥
𝑛)=0}, which may be infinite, and let(𝜎 𝑘)𝑘≥0
be i.i.d. exponentially distributed random variables with mean one, independent of(𝑌 𝑥
𝑘)𝑘≥0 .
We define(𝜏 𝑘)0≤𝑘≤𝑁+1 by
𝜏0 :=0, 𝜏 𝑛 :=
𝑛−1∑︁
𝑘=0
𝜎𝑘/𝑐(𝑌𝑥
𝑘) (1≤𝑛≤𝑁+1),
where we use the conventions that𝜎 𝑘/𝑐(𝑌𝑥
𝑘):=∞if𝑐(𝑌 𝑥
𝑘)=0 and𝑁+1 :=∞if𝑁=∞.
We set𝜏:=𝜏 𝑁+1. Note that𝜏=∞on the event that𝑁 <∞, but𝜏may be finite on the event
that𝑁=∞. We define a stochastic process(𝑋 𝑥
𝑡)𝑡≥0 with values in𝑆∞ :=𝑆∪{∞}by
𝑋𝑥
𝑡 :=
(
𝑌𝑥
𝑘 if𝑡∈[𝜏 𝑘,𝜏𝑘+1),0≤𝑘 <𝑁+1,
∞if𝑡≥𝜏.
We call𝜏theexplosion time. We set𝑋 ∞
𝑡 :=∞(𝑡≥0)and define probability kernels( 𝑃𝑡)𝑡≥0
28Continuous-time Markov chains
on𝑆∞ by
𝑃𝑡(𝑥,𝑦):=P

𝑋𝑥
𝑡 =𝑦

(𝑡≥0, 𝑥,𝑦∈𝑆 ∞).
We call(𝑋 𝑥
𝑡)𝑡≥0 thecontinuous-time Markov chainwith generator𝐺and we call(𝑌 𝑥
𝑘)𝑘≥0
its associatedembedded discrete-time Markov chain. It is well-known [Lig10, Section 2.5.2]
that(𝑋 𝑥
𝑡)𝑡≥0 is a Markov process (in the sense of (2.5) and (2.6)) with state space𝑆 ∞ and
transition kernels( 𝑃𝑡)𝑡≥0 . In Exercise 2.6 below, you will be be asked to prove this. An
alternative proof will be suggested in Exercise 2.23. The random times
𝜂𝑘 :=𝜎 𝑘/𝑐(𝑌𝑥
𝑘) (0≤𝑘 <𝑁)
are called theholding times. Note that conditional on the embedded chain(𝑌 𝑥
𝑘)𝑘≥0 , the
holding times(𝜂 𝑘)0≤𝑘<𝑁 are independent exponentially distributed such that𝜂 𝑘 has mean
1/𝑐(𝑌𝑥
𝑘). If𝜏=∞a.s. for each initial state𝑥∈𝑆, then we say that the continuous-time
Markov chain with generator𝐺isnonexplosive. In the opposite case, it isexplosive. We let
𝑃𝑡(𝑥,𝑦):= 𝑃𝑡(𝑥,𝑦) (𝑡≥0, 𝑥,𝑦∈𝑆)(2.12)
denote the restrictions of the transition kernels(𝑃𝑡)𝑡≥0 to𝑆. If𝐺is explosive, then these are
only subprobability kernels.
Exercise 2.6Show that(𝑋 𝑥
𝑡)𝑡≥0 is a Markov process in the sense of (2.5) with state space
𝑆∞ and transition kernels( 𝑃𝑡)𝑡≥0 .Hint:let𝑀be the number of jumps of the process
(𝑋𝑥
𝑠)0≤𝑠≤𝑡 , which may be infinite. Then after conditioning on(𝑋 𝑥
𝑠)0≤𝑠≤𝑡 , you know𝑀as well
as(𝑌 𝑥
𝑘)0≤𝑘<𝑀+1 and(𝜎 𝑘)0≤𝑘<𝑀 , plus in the case that𝑀 <∞you have the information that˝𝑀
𝑘=0𝜎𝑘/𝑐(𝑌𝑥
𝑘)>𝑡. Given all this information, what do you know about the process(𝑋 𝑥
𝑢)𝑢≥𝑡 ?
