---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-009
section_title: "Page 9"
section_number: null
pages: 9-9
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
if each of n, m, and l is less than or equal to the sum of the other two and if the sum of all three is even, and
dim Inv(Vi ⊗Vj ⊗Vk) = 0
otherwise. On the other hand, B(i, j, k) has at most one element:
i
j
k
y
z
x
This web exists when there are non-negative integers x, y, and z such that i = x+y, j = x+z, and k = y+z.
These two conditions on i, j, and k are equivalent.
Now suppose that |N| > 3 and express the multi-index N as JK, where J and K each have length at least
2. Since the Vn’s constitute all ﬁnite-dimensional irreducible representations, and since they are self-dual,
there is a decomposition
Inv(VJ ⊗VK) ∼=
M
ℓ
Inv(VJ ⊗Vℓ) ⊗Inv(Vℓ⊗VK),
where ℓis a single index rather than a multi-index. It suﬃces to establish a bijection
f : B(J, K) −→
[
ℓ
(B(J, ℓ) × B(ℓ, K)) ,
where the union is disjoint. The bijection f is very easy to deﬁne: A basis web of w ∈W(JK) has a minimal
cut path, where a cut path is a path whose endpoints separate J from K. A cut path is minimal if it crosses
as few strands as possible:
Let w1 and w2 be the two resulting webs. The cut path crosses some i strands, and since it is minimal, there
can be no U-turns among the i strands in either w1 or w2. Thus, the relation f(w) = (w1, w2) deﬁnes the
desired map f. It is routine to check that f is both injective and surjective.
Note that minimal cut paths are also useful in practice for generating the basis of a clasped web space.
Exercise 2.5. List the elements of B(2, 2, 2, 2, 2).
3. Precise definition of a spider
In this section, we give a precise deﬁnition of a spider. The main way in which the general notion of a
spider is more complicated than the example is that strands may be oriented and there may be more than
one type of strand. Indeed, even in the A1 case, we may consider n parallel strands as equivalent to one
strand labelled with n, as is already suggested by the notation.
A spider has a strand set S which is a unital semigroup with unit ∅. In most of the examples in the
paper, S is a free, non-abelian semigroup. The strand set has an anti-involution ∗: S →S called duality or
orientation reversal. For each s ∈S, there is a web space W(s), which may be just a set. For each a, there
is a distinguished web βa ∈W(aa∗), called a bare strand, and 1 = β∅is called the empty web. Finally, there
are three operations that exist for every a and b:
1. Join ✶a,b: W(a) × W(b) →W(ab).
2. Rotation ρa,b : W(ab) →W(ba).
3. Stitch σa,b : W(aa∗b) →W(b).
