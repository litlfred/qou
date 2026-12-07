---
doc_id: arxiv-1506.04490v3
doc_title: "MULTISPECIES TASEP AND COMBINATORIAL R"
section_id: sec-008-32-multiline-process
section_title: "Multiline process"
section_number: 3.2
pages: 8-10
source_pdf: arxiv-1506.04490v3.pdf
source_sha256: 7b609a820af97cbd
toc_source: outline
---
(m0, . . . , mn), we associate another system called multiline process. Deﬁne the integers l0, . . . , ln+1
by
li = mn−i+1 + · · · + mn−1 + mn (0 ≤ i ≤ n + 1). (3.6)
They satisfy 0 = l0 < l 1 < · · · < l n < l n+1 = L due to mi ≥ 1 for all i. Given L, the data ( mi)
and ( li) can be transformed to each other uniquely. Introduce the sets
B(m) = Bl1 ⊗ · · · ⊗ Bln = {b1 ⊗ · · · ⊗ bn | bj ∈ Blj }, (3.7)
B+(m) = {b1 ⊗ · · · ⊗ bn ∈ B (m) | b1 ≤ · · · ≤ bn} ⊂ B (m), (3.8)
7V (m) here should not be confused with the antisymmetric tensor r epresentation V m from (2.1).
MULTISPECIES TASEP 9
where ≤ is deﬁned after (2.12). The following bijection is elementary and will be utilized later:
ϕ : S(m) → B +(m); σ = (σ1, . . . , σL) ↦→ϕ1(σ ) ⊗ · · · ⊗ ϕn(σ ), (3.9)
ϕj (σ ) = ( θ(σ1 ≥ n+1 −j), . . . , θ(σL ≥ n+1 −j)) ∈ Blj , (3.10)
ϕ−1(b1 ⊗ · · · ⊗ bn) = b1 + · · · + bn, (3.11)
where θ is deﬁned in Example 2.1. Applying ϕ−1 to (3.9) and using (3.11) we see that
σ = ϕ1(σ ) + · · · + ϕn(σ ) (3.12)
holds identically. If (3.10) is given as ϕj(σ ) = ( γj, 1, . . . , γj,L ), it is also easy to see that
σk = i ⇒ (γ1,k , . . . , γn,k ) = (
n−i
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
0, . . . ,0,
i
/bracehtipdownleft /bracehtipupright/bracehtipupleft /bracehtipdownright
1, . . . ,1) (3.13)
for each k ∈ ZL. The sum in (3.11) as elements in ZL is not an operation usually performed in the
crystal base theory.
Example 3.2. Let n = 3 and take σ = (3, 0, 1, 2, 3, 0, 1) ∈ S(m) with m = (2, 2, 1, 2). The image
ϕ(σ ) = ϕ1(σ ) ⊗ ϕ2(σ ) ⊗ ϕ3(σ ) ∈ B +(m) ⊂ B2 ⊗ B3 ⊗ B5 is given by
σ 3 0 1 2 3 0 1 σk
ϕ3(σ ) 1 0 1 1 1 0 1 γ3,k
ϕ2(σ ) 1 0 0 1 1 0 0 γ2,k
ϕ1(σ ) 1 0 0 0 1 0 0 γ1,k
One can check ϕ1(σ ) ≤ ϕ2(σ ) ≤ ϕ3(σ ) (3.8), σ = ϕ1(σ ) + ϕ2(σ ) + ϕ3(σ ) (3.12) and (3.13).
The multiline process [11] is a stochastic process on the set B(m). To describe its dynamics we
ﬁrst introduce a deterministic map
T : B(m) ⊗ ZL → ZL ⊗ B(m); b1 ⊗ · · · ⊗ bn ⊗ k ↦→k′ ⊗ b′
1 ⊗ · · · ⊗ b′
n. (3.14)
It is deﬁned by sending ZL from the right to the left through Bl1 ⊗ · · · ⊗ Bln by successively
applying the following pairwise exchange rule:
Bl ⊗ ZL → ZL ⊗ Bl; ( x1, . . . , xL) ⊗ k ↦→k′ ⊗ (x′
1, . . . , x′
L),
k′ = k + xk − 1, x ′
i =



min(xk, xk+1) i = k,
max(xk, xk+1) i = k + 1,
xi otherwise.
(3.15)
The map T in (3.14) induces the “time evolutions” on B(m) by setting
Tk : B(m) → B (m); Tk(b1 ⊗ · · · ⊗ bn) = b′
1 ⊗ · · · ⊗ b′
n (k ∈ ZL), (3.16)
where the right hand side is the one appearing in (3.14).
Example 3.3. Take s = b1 ⊗ b2 ⊗ b3 = 000010 ⊗ 001010 ⊗001011 ∈ B1 ⊗ B2 ⊗ B3. Then T2(s) = s
and the other cases are given by
0 0 2 0 3 1
b3
b2
b1
• • •
• •
•
s
0 0 2 0 3 1
• • •
• •
•
T1(s)
0 0 0 2 3 1
• • •
• •
•
T3(s)
0 0 2 0 3 1
• • •
• •
•
T4(s)
0 0 2 0 1 3
• • •
• •
•
T5(s)
1 0 2 0 3 0
• • •
• •
•
T6(s)
Here the same tableaux as for the NY-rule are used. As an example, T3(s) has been obtained by
applying (3.15) successively as
s ⊗ 3 = 000010 ⊗ 001010 ⊗ 001011 ⊗ 3 ↦→000010 ⊗ 001010 ⊗ 3 ⊗ 000111
↦→000010 ⊗ 3 ⊗ 000110 ⊗ 000111 ↦→2 ⊗ 000010 ⊗ 000110 ⊗ 000111 = 2 ⊗ T3(s).
10 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
The sequences above the tableaux will be explained after (3.19).
Now we can deﬁne a stochastic dynamics on B(m) by declaring that each element of it undergoes
the L kinds of time evolutions T1, . . . , TL with an equal probability. The resulting system is called
multiline process [11]. We have not found a crystal theoretic interpr etation of Tk. See Section 5.2
for a further remark.
