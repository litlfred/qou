---
doc_id: arxiv-1703.10007v5
doc_title: "A Course in Interacting Particle Systems"
section_id: sec-024-analysis-of-the-mean-field-model
section_title: "Analysis of the mean-field model"
section_number: null
pages: 65-67
source_pdf: arxiv-1703.10007v5.pdf
source_sha256: c2548d17b24c9c5f
toc_source: outline
doc_brief: "A Course in Interacting Particle Systems — 64 sections: Front matter; Preface; Introduction"
---
we expect( 𝑋𝑡)𝑡≥0 to converge in distribution, as𝑁→∞, to a solution of the differential
equation
𝜕
𝜕𝑡𝑋𝑡 =𝑔 𝛽(𝑋𝑡) (𝑡≥0).(3.4)
3.3 Analysis of the mean-field model
Assuming the correctness of (3.4) for the moment, we can study the behavior of the mean-
field Ising model 𝑋in the limit that we first send𝑁→∞, and then𝑡→∞. A simple
analysis of the function𝑔 𝛽 (see Figure 3.2) reveals that the differential equation (3.4) has a
single fixed point for𝛽≤2, and three fixed points for𝛽 >2. Here, with afixed pointof the
differential equation, we mean a point𝑧such that 𝑥0=𝑧implies 𝑥𝑡 =𝑧for all𝑡≥0, that is,
this is a point such that𝑔 𝛽(𝑧)=0.
𝑔𝛽 (𝑥)
𝑥
𝛽 = 1.8
-1 -0.5 0 0.5 1
-0.3
-0.2
-0.1
0
0.1
0.2
0.3 𝑔𝛽 (𝑥)
𝑥
𝛽 = 2
-1 -0.5 0 0.5 1
-0.3
-0.2
-0.1
0
0.1
0.2
0.3
𝑔𝛽 (𝑥)
𝑥
𝛽 = 2.1
-1 -0.5 0 0.5 1
-0.3
-0.2
-0.1
0
0.1
0.2
0.3 𝑔𝛽 (𝑥)
𝑥
𝛽 = 2.3
-1 -0.5 0 0.5 1
-0.3
-0.2
-0.1
0
0.1
0.2
0.3
Figure 3.2The drift function𝑔 𝛽 for𝛽=1.8, 2, 2.1, and 2.3, respectively. For
𝛽>2, the fixed point 𝑥=0 becomes unstable and two new fixed points appear.
Indeed, using the facts that tanh is an odd function that is concave on[0,∞)and satisfies
𝜕
𝜕𝑥 tanh(𝑥)| 𝑥=0 =1, we see that:
•For𝛽≤2, the equation𝑔 𝛽(𝑥)=0 has the unique solution𝑥=0.
•For𝛽>2, the equation𝑔 𝛽(𝑥)=0 has three solutions𝑥 − <0<𝑥 +.
For𝛽≤2, solutions to the differential equation (3.4) converge to the unique fixed point
𝑥=0 as time tends to infinity. On the other hand, for𝛽 >2, the fixed point𝑥=0 becomes
unstable. Solutions 𝑋to the differential equation (3.4) starting in 𝑋0 >0 converge to𝑥 +,
while solutions starting in𝑋0<0 converge to𝑥 −.
56The mean-field limit
𝑥upp (𝛽)𝑥
𝛽
1 2 3 4 5
-0.8
-0.4
0
0.4
0.8
Figure 3.3Fixed points of the mean-field Ising model as a function of𝛽, with their
domains of attraction. The upper fixed point as a function of𝛽is indicated with a
bold line.
In Figure 3.3, we have plotted the three fixed points𝑥 − <0< 𝑥+ as a function of𝛽, and
indicated their domains of attraction. The function
𝑥upp(𝛽):=
(
0 if𝛽≤2,
the unique positive solution of tanh( 1
2𝛽𝑥)=𝑥if𝛽>2
(3.5)
plays a similar role as the spontaneous magnetization𝑚 ∗(𝛽)for the Ising model onZ 𝑑 (see
formula (1.15)). More precisely, for mean-field processes started in initial states𝑋0>0, the
quantity𝑥 upp describes the double limit
lim
𝑡→∞
lim
𝑁→∞
𝑋𝑡 =𝑥 upp.(3.6)
We see from (3.5) that the mean-field Ising model (as formulated in (3.1)) exhibits a
second-order (that is, continuous) phase transition at the critical point𝛽 c=2. Since
𝑥upp(𝛽)∝(𝛽−𝛽 c)1/2 as𝛽↓𝛽 c,
themean-field critical exponentassociated with the magnetization 1 is𝑐=1/2, which is the
same as for the Ising model onZ𝑑 in dimensions𝑑≥4 (see Section 1.5). Understanding why
the mean-field model correctly predicts the critical exponent in sufficiently high dimensions
goes beyond the scope of the present chapter.
To conclude the present section, we note that the two limits in (3.6) cannot be interchanged.
Indeed, for each fixed𝑁, the Markov process 𝑋is irreducible, and hence, by Theorem 2.4,
has a unique equilibrium law that is the long-time limit of the law at time𝑡, started from
an arbitrary initial state. In view of the symmetry of the problem, the magnetization in
equilibrium must be zero, so regardless of the initial state, we have, for each fixed𝑁,
lim
𝑡→∞
E[𝑋𝑡]=0.
The reason why this can be true while at the same time (3.6) also holds is that the speed of
convergence to equilibrium of the Markov process𝑋becomes very slow as𝑁→∞.
1 In general, for a given second-order phase transition, there are several quantities of interest that all show
power-law behavior near the critical point, and hence there are also several critical exponents associated with
a given phase transition.
