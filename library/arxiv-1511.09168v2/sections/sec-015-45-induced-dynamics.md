---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-015-45-induced-dynamics
section_title: "Induced dynamics"
section_number: 4.5
pages: 16-18
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
n-line process and n-TAZRP π : ⨁
x∈B(m) C|x⟩→ ⨁
σ ∈S(m) C|σ⟩ by linearity and π(|x⟩) =|π(x)⟩.
By the construction π is surjective. Recall that τ k
i is deﬁned around (2.4) and T k
a,i by (3.11) and
(3.12).
Proposition 4.6. For (i, a, k)∈ ZL× [1, n]× Z≥1, set ˜τ k
i,a = τ k
i for a = 1 and ˜τ k
i,a = 1 for
a∈ [2, n]. Then the following diagram is commutative:
B(m)
T k
i,a
−−−−→B(m)
π
↓
↓ π
S(m) −−−−→
˜τ k
i,a
S(m)
Proof. We invoke the induction on n. For n = 1 the claim is obvious. Assume the claim for
(n− 1)-TAZRP. We utilize the description of π by the TAZRP embedding rule explained in the
end of Section 4.4. Suppose T k
i,a : x1⊗ x≥2 ↦→y1⊗ y≥2 with x≥2, y≥2 ∈ Bℓ2⊗···⊗ Bℓn .
Then T k′
i,a′(x≥2) = y≥2 holds for ( n− 1)-TAZRP states for some a′ and k′. Set π(x≥2) + 1 =
4 This minor extra process can be avoided if the species a is replaced by n + 1 − a everywhere.
MULTISPECIES TAZRP I 17
(. . . , α1 . . . αr, β1 . . . βs, . . .), where “+1” stands for the uniform increment of the species by 1 , and
α1 . . . αr and β1 . . . βs are the resulting ( n−1)-TAZRP local states (with species from [2 , n]) at the i-
th and the ( i + 1)-th site, respectively. In particular 2 ≤ β1≤···≤ βs≤ n. Set x1 = (. . . , u, v, . . .)
similarly exhibiting the i-th and the ( i + 1)-th components. By the induction assumption we know
π(y≥2) + 1 = ( . . . , α1 . . . αrβ1 . . . βt, βt+1 . . . βs, . . .) for some t∈ [0, s]. From the deﬁnition of T k
i,a
it follows that y1 = ( . . . , u + w, v− w, . . .) for some w∈ [0, v]. Now the part of the diagram (V)
in Section 4.4 corresponding to the i-th and the ( i + 1)-th columns looks as follows.
(n − 1)-TAZRP
x1 y1
n-TAZRP
i i + 1
α 1 . . . α r β 1 . . . β s
u
/bracehtipdownleft/bracehtipupright/bracehtipupleft /bracehtipdownright•···•
v
/bracehtipdownleft/bracehtipupright/bracehtipupleft /bracehtipdownright•·····•
γ1 . . . γu δ1 . . . δv
T k
i,a
↦−→
i i + 1
α 1 . . . α r
β 1 . . . β t
β t+1 . . . β s
u
/bracehtipdownleft/bracehtipupright/bracehtipupleft /bracehtipdownright•···•
w
/bracehtipdownleft/bracehtipupright/bracehtipupleft/bracehtipdownright•··•
v−w
/bracehtipdownleft/bracehtipupright/bracehtipupleft/bracehtipdownright•··•
γ′
1 . . . γ′
u+w δ′
w+1 . . . δ′
v
We assume 2 ≤ δ1≤···≤ δv≤ n. We are to draw H-lines from the particles in the top row to
some dot in the bottom according to the TAZRP embedding rule in Sect ion 4.4. To clarify the
argument below, we assume that the H-line from a particle in the top row ﬁrst goes down vertically,
make 90◦ right turn in the box underneath and proceeds horizontally to the le ft periodically until it
captures a yet unconnected dot in the bottom row. Thus in the bot tom row of the above diagram,
there are H-lines coming from the right of the ( i + 1)-th box seeking the target dots and also the
outgoing ones to the left of the i-th box. The new n-TAZRP particles γ′
j and δ′
j can be related
to the previous ones γj and δj by inspecting the inﬂuence of the changes of the diagram on the
H-lines. There are three cases to consider.
Case 1. t≥ 1 and w = 0. From (3.10) this happens only if a = 2 and u≤ s− t with k = t.
In the left diagram, the H-lines from βs−u+1, . . . , βs are captured by the u dots in the bottom left
box. The other H-lines from β1, . . . , βs−u are outgoing to the left of it. This situation is the same
as the right diagram, showing that the relocation of the particles β1, . . . , βt causes no change in
the result of the TAZRP embedding rule. Thus we ﬁnd γ′
j = γj and δ′
j = δj in agreement with
˜τ k
i,2 = 1.
Case 2. t = 0 and w≥ 1. This happens only if a = 1 and u≥ s with k = w. In the both
diagram, the s H -lines from β1, . . . , βs are all captured by the dots in the bottom left box. Thus
the H-lines outgoing to the left of the i-th box is the same. It implies that the H-lines coming
from the right of the ( i + 1)-th box are also unchanged. Since the particles with larger spec ies have
priority to ﬁnd the partner dots in the TAZRP embedding rule, we hav e δ′
j = δj for j∈ [w + 1, v]
and{γ′
j} ={γj}∪{ δ1, . . . , δw}. This agrees with (2.4) for τ k
i = ˜τ k
i,a=1.
Case 3. t≥ 1 and w≥ 1. This happens only if a = 1 and s− t = u with k = w. In the both
diagram, the u H -lines from βt+1, . . . , βs are absorbed into the dots in the bottom left box, and the
other ones from β1, . . . , βt are outgoing to the left of the i-th box. Then the rest of the argument
is the same as Case 2. □
Example 4.7. Consider the maps in Example 3.5. According to the deﬁnition (3.11), w e have
T 1
1,1(x), . . . , T1
3,1(x)∈ B(2, 1, 2, 1) for x given in Example 3.2. Their image by π are given by
π(T 1
1,1(x)) =|33,∅, 1124⟩, π (T 1
2,1(x)) =|3, 13, 124⟩, π (T 2
2,1(x)) =|3, 113, 24⟩,
π(T 3
2,1(x)) =|3, 1123, 4⟩, π (T 4
2,1(x)) =|3, 11234,∅⟩, π (T 1
2,2(x)) =|3, 3, 1124⟩,
π(T 1
3,1(x)) =|∅, 3, 11234⟩.
18 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
By the result of Example 4.3 on the same x, the claim of Proposition 4.6 is rephrased as
τ 1
1|3, 3, 1124⟩ =|33,∅, 1124⟩, τ 1
2|3, 3, 1124⟩ =|3, 13, 124⟩, τ 2
2|3, 3, 1124⟩ =|3, 113, 24⟩,
τ 3
2|3, 3, 1124⟩ =|3, 1123, 4⟩, τ 4
2|3, 3, 1124⟩ =|3, 11234,∅⟩, 1|3, 3, 1124⟩ =|3, 3, 1124⟩,
τ 1
3|3, 3, 1124⟩ =|∅, 3, 11234⟩.
These relations agree with the deﬁnition (2.4).
Proposition 4.6 tells that the dynamics of n-TAZRP is exactly the one that is induced from
n-line process via the map π. Now we state the ﬁrst main result of the article.
Theorem 4.8 (Steady state of n-TAZRP). The steady state | ¯PL(m)⟩ of n-TAZRP in the sector
S(m) is the image of the n-line process steady state |Ω( m)⟩ in Corollary 3.7 by π. Namely,
| ¯PL(m)⟩ = π|Ω( m)⟩ =
∑
x∈B(m)
|π(x)⟩.
Proof. By Proposition 4.6, the Markov matrix of n-TAZRP (2.7) is expressed as
HTAZRP = ∑
i∈ZL
∑ n
a=1
∑
k≥1(˜τ k
i,a− 1). Moreover the intertwining relation
πHLP = HTAZRP π
holds, where HLP is the Markov matrix of n-line process (3.13). Thus we have HTAZRP| ¯PL(m)⟩ = 0
from Corollary 3.7. This proves the claim thanks to the uniqueness of the steady state. □
Theorem 4.8 is an analogue of the combinatorial construction of the n-TASEP steady state [8]
whose quantum group theoretical origin was uncovered in [17].
Before closing the section we note a simple consequence of Theorem 4.8. Consider the most
localized conﬁguration of the n-TAZRP (∅, . . . ,∅, all) and its cyclic permutations which have the
same probability. Here all means the assembly of all the ℓ1 particles in the sector S(m). See (3.1)
for ℓa. It is easy to see
π−1(∅, . . . ,∅, all) = (0 , . . . ,0, ℓ1)⊗ Bℓ2⊗···⊗ Bℓn.
Therefore we get
P(∅, . . . ,∅, all) =
n∏
a=2
(L− 1 + ℓa
ℓa
)
(4.11)
in agreement with Example 2.1. This is the largest probability in the sector. Similarly we ﬁnd
P(∗,
d
/bracehtipdownleft/bracehtipupright/bracehtipupleft /bracehtipdownright
∅, . . . ,∅, σd+1, . . . , σL) =
(d + ℓ2
ℓ2
) n∏
a=3
(L− 1 + ℓa
ℓa
)
if σd+1⁄=∅ and σd+1, . . . , σL contain particle of species 1 only with ∗ being the rest.
