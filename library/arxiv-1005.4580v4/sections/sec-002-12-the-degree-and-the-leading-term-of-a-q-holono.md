---
doc_id: arxiv-1005.4580v4
doc_title: "THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL"
section_id: sec-002-12-the-degree-and-the-leading-term-of-a-q-holono
section_title: "The degree and the leading term of a q-holonomic sequence"
section_number: 1.2
pages: 2-3
source_pdf: 1005.4580v4.pdf
source_sha256: 1005295c08740ce6
toc_source: outline
---
degree and the leading term of a q-holonomic sequence. To phrase it, we need to recall what is a q-holonomic
sequence, and what is a quasi-polynomial. A sequence ( fn(q)) of rational functions is q-holonomic if it
satisﬁes a recursion relation of the form
(1) ad(qn, q )fn+d(q) + · · · + a0(qn, q )fn(q) = 0
for all n where aj(u, v ) ∈ Q[u, v ] for j = 0, . . . , d and ad(u, v ) ⁄= 0.
Given a polynomial with rational coeﬃcients
f (q) =
M∑
m
ciqi ∈ Q[q]
that satisﬁes cmcM ⁄= 0, its degree (also known as the order in diﬀerent contexts) δ(f (q)) and its leading
term lt(f (q)) is given by m and cm respectively. In other words, the degree and the leading term of f (q) is
the order and the starting coeﬃcient in the Taylor series expansion of f (q) at q = 0. The degree and leading
term can be uniquely extended to the ﬁeld Q(q) of all rational functions, the ring Q[[q]] of formal power
series in q, the ﬁeld Q((q)) of all Laurent series in q and ﬁnally to the algebraically closed ﬁeld
(2) K = Q{{q}} = ∪∞
r=1Q((q1/r ))
of all Puiseux series in q with algebraic coeﬃcients (see [ Wal78]). The ﬁeld K is required in Theorems 1.2
and 1.3 below.
Recall that a quasi-polynomial p(n) is a function
p : N − →N, p (n) =
d∑
j=0
cj(n)nj
for some d ∈ N where cj(n) is a periodic fuction with integral period for j = 1 , . . . , d ; [ Sta97, BR07]. If
cj = 0 for j > 2, then we will say that p is a quadratic quasi-polynomial. We will say that a function is
eventually equal to a quasi-polynomial if they agree for all but ﬁnite ly many values.
THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL 3
Theorem 1.1. (a) The degree of a q-holonomic sequence is eventually a quadratic quasi-polynomial.
(b) The leading term of a q-holonomic sequence eventually satisﬁes a linear recursion with constant coeﬃ-
cients.
Theorem 1.1 follows from Theorems 1.2 and 1.4 below.
Remark 1.1. If fn(q) ∈ Z[q±1] is q-holonomic with degree δn and leading term lt n, it follows that fn(q) −
ltnqδn is also q-holonomic. Thus, Theorem 1.1 applies to each one of the terms of fn(q).
Remark 1.2. L. Di Vizio brought to our attention that results similar to part (a) o f Theorem 1.1 appear
in [ BB92, Thm.4.1] and also in [ DV08, Sec.1.1,Sec.1.3]. However, the statement and proof of Theorem 1.1
appear to be new.
Our next corollary to Theorem 1.1 characterizes which sequences of monomials are q-holonomic sequences.
In a sense, such sequences are building blocks of all q-holonomic sequences.
Corollary 1.3. If (an) and ( bn) are sequences of integers (with an ⁄= 0 for all n), then ( anqbn ) is q-holonomic
if and only if bn is holonomic and an is a quadratic quasi-polynomial for all but ﬁnitely many n.
