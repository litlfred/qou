---
doc_id: arxiv-1703.10007v5
doc_title: "A Course in Interacting Particle Systems"
section_id: sec-023-the-mean-field-limit-of-the-ising-model
section_title: "The mean-field limit of the Ising model"
section_number: null
pages: 62-65
source_pdf: arxiv-1703.10007v5.pdf
source_sha256: c2548d17b24c9c5f
toc_source: outline
doc_brief: "A Course in Interacting Particle Systems — 64 sections: Front matter; Preface; Introduction"
---
In this section we study the mean-field Ising model, also known as theCurie–Weiss model,
with Glauber dynamics. We recall from formulas (1.11) and (1.12) in Chapter 1 that the
Ising model is an interacting particle system with local state space𝑆={−1,+1}, where each
site𝑖updates its spin value𝑥(𝑖)∈{−1,+1}at rate one. When a spin value is updated, the
probability that the new value is+1 respectively−1 is proportional to𝑒 𝛽𝑁𝑥,𝑖(+1) respectively
𝑒𝛽𝑁𝑥,𝑖(−1) , where𝑁 𝑥,𝑖(𝜎):= ˝
𝑗∈N𝑖 1{𝑥(𝑗)=𝜎} denotes the number of neighboring sites that
have the spin value𝜎.
52
3.2 The mean-field limit of the Ising model53
For the aim of taking the mean-field model, it will be convenient to formulate the model
slightly differently. We let
𝑁𝑥,𝑖 := 1
|N𝑖|
∑︁
𝑗∈N𝑖
1{𝑥(𝑗)=𝜎}
denote the fraction of neighbors that have the spin value𝜎, and consider the model where
(compare (1.12))
site𝑖flips to the value𝜎with rate 𝑒𝛽𝑁𝑥,𝑖(𝜎)
˝
𝜏∈{−1,+1} 𝑒𝛽𝑁𝑥,𝑖(𝜏)
.(3.1)
Assuming that|N𝑖|is just a constant that does not depend on𝑖∈Λ(as is the case for the model
onZ 𝑑 and more generally on any vertex transitive graph), this is just a reparametrization of
the original model where the parameter𝛽is replaced by𝛽/|N 𝑖|.
We now wish to construct the mean-field model, that is, the model on a complete graph
Λ𝑁 with|Λ 𝑁|=𝑁vertices (sites), where each site is a neighbor of each other site. For
mathematical simplicity, we even count a site as a neighbor of itself, that is, we set
N𝑖 :=Λ 𝑁 and|N 𝑖|=𝑁.
A consequence of this choice is that theaverage magnetization
𝑋𝑡 := 1
𝑁
∑︁
𝑖∈Λ𝑁
𝑋𝑡(𝑖) (𝑡≥0)
forms a Markov process𝑋=( 𝑋𝑡)𝑡≥0 . Indeed,𝑋𝑡 takes values in the space

−1,−1+ 2
𝑁,...,1− 2
𝑁,1
	
,
and jumps
𝑥↦→ 𝑥+ 2
𝑁 with rate𝑁 𝑥(−1) 𝑒𝛽𝑁𝑥(+1)/𝑁
𝑒𝛽𝑁𝑥(−1)/𝑁 +𝑒 𝛽𝑁𝑥(+1)/𝑁 ,
𝑥↦→ 𝑥− 2
𝑁 with rate𝑁 𝑥(+1) 𝑒𝛽𝑁𝑥(−1)/𝑁
𝑒𝛽𝑁𝑥(−1)/𝑁 +𝑒 𝛽𝑁𝑥(+1)/𝑁 ,
where𝑁 𝑥(𝜎):=𝑁 𝑥,𝑖(𝜎)= ˝
𝑗∈Λ𝑛 1{𝑥(𝑗)=𝜎} does not depend on𝑖∈Λ 𝑁. We observe that
𝑁𝑥(+1)/𝑁=(1+ 𝑥)/2 and𝑁 𝑥(−1)/𝑁=(1− 𝑥)/2.
In view of this, we can rewrite the jump rates of𝑋as
𝑥↦→ 𝑥+ 2
𝑁 with rate𝑁(1− 𝑥)/2 𝑒𝛽(1+𝑥)/2
𝑒𝛽(1−𝑥)/2+𝑒 𝛽(1+𝑥)/2,
𝑥↦→ 𝑥− 2
𝑁 with rate𝑁(1+ 𝑥)/2 𝑒𝛽(1−𝑥)/2
𝑒𝛽(1−𝑥)/2+𝑒 𝛽(1+𝑥)/2.
In particular, since these rates are a function of𝑥only (and do not depend on other functions
of𝑥=(𝑥(𝑖)) 𝑖∈Λ𝑁 ), we see that𝑋=( 𝑋𝑡)𝑡≥0 , on its own, is a Markov process. (This argument
54The mean-field limit
will be made rigorous in Section 3.4 below.) Canceling a common factor𝑒𝛽/2 in the nominator
and denominator of the rates, we can simplify our formulas a bit to
𝑥↦→ 𝑥+ 2
𝑁 with rate𝑟 𝑁
+(𝑥):=𝑁(1− 𝑥)/2 𝑒𝛽𝑥/2
𝑒−𝛽𝑥/2+𝑒 𝛽𝑥/2,
𝑥↦→ 𝑥− 2
𝑁 with rate𝑟 𝑁
−(𝑥):=𝑁(1+ 𝑥)/2 𝑒−𝛽𝑥/2
𝑒−𝛽𝑥/2+𝑒 𝛽𝑥/2.
(3.2)
𝑡
𝑋 𝑡
2 4 6 8 10-0.25
0
0.25
0.5
0.75
1
𝑡
𝑋 𝑡
2 4 6 8 10-0.25
0
0.25
0.5
0.75
1
𝑡
𝑋 𝑡
2 4 6 8 10-0.25
0
0.25
0.5
0.75
1
𝑡
𝑋 𝑡
2 4 6 8 10-0.25
0
0.25
0.5
0.75
1
Figure 3.1The mean-field Ising model on lattice with𝑁=10, 100, 1000, and
10,000 sites, respectively. In these simulations, the parameter is𝛽=3, and the
initial state is𝑋0=0.1, except in the first picture, where 𝑋0=0.2.
In Figure 3.1 we can see simulations of the Markov process in (3.2) on a lattice with
𝑁=10, 100, 1000, and 10,000 sites, respectively. It appears that in the limit𝑁→∞, the
process𝑋𝑡 is given by a smooth, deterministic function.
It is not hard to guess what this function is. Indeed, denoting the generator of the process
in (3.2) by𝐺𝑁,𝛽 , we see that
E𝑥[𝑋𝑡]= 𝑥+𝑡𝑔 𝛽(𝑥)+𝑂(𝑡 2)where𝑔 𝛽(𝑥):= 𝐺𝑁,𝛽 𝑓(𝑥)with𝑓( 𝑥):= 𝑥.
We call the function𝑔𝛽 thelocal driftof the process 𝑋. We calculate
𝑔𝛽(𝑥)=𝑟 𝑁
+(𝑥)· 2
𝑁−𝑟 𝑁
−(𝑥)· 2
𝑁 =(1− 𝑥)𝑒𝛽𝑥/2−(1+ 𝑥)𝑒−𝛽𝑥/2
𝑒𝛽𝑥/2+𝑒−𝛽𝑥/2
=𝑒𝛽𝑥/2−𝑒−𝛽𝑥/2
𝑒𝛽𝑥/2+𝑒−𝛽𝑥/2−𝑥=tanh( 1
2𝛽𝑥)− 𝑥.
(3.3)
Note that the constant𝑁cancels out of this formula. When𝑁is large, as long as the process
is near the point 𝑥, it locally behaves as a rescaled random walk with drift𝑔 𝛽(𝑥). In view
of this, by some law of large numbers (that will be made rigorous in Theorem 3.2 below),
