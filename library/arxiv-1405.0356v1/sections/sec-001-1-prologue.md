---
doc_id: arxiv-1405.0356v1
doc_title: "Introduction to 1 -summability and resurgence"
section_id: sec-001-1-prologue
section_title: "Prologue"
section_number: 1
pages: 4-5
source_pdf: 1405.0356v1.pdf
source_sha256: 7b317d0f45080113
toc_source: outline
doc_brief: "Introduction to 1 -summability and resurgence — This text is about the mathematical use of certain divergent power series. The ﬁrst part is an introduction to 1-summability."
---
Prologue
1.1 At the beginning of the second volume of his New methods of celestial mechanics [Po94],
H. Poincar´e dedicates two pages to elucidating “a kind of misunderstanding between geometers
and astronomers about the meaning of the word convergence”. He proposes a simple example,
namely the two series
X 1000n
n!
and
X
n!
1000n .
(1)
He says that, for geometers (i.e. mathematicians), the ﬁrst one is convergent because the term
for n = 1.000.000 is much smaller than the term for n = 999.999, whereas the second one
is divergent because the general term is unbounded (indeed, the (n + 1)-th term is obtained
from the nth one by multiplying either by 1000/n or by n/1000). On the contrary, according
to Poincar´e, astronomers will consider the ﬁrst series as divergent because the general term is
an increasing function of n for n ≤1000, and they will consider the second one as convergent
because the ﬁrst 1000 terms decrease rapidly.
He then proposes to reconcile both points of view by clarifying the role that divergent series
(in the sense of geometers) can play in the approximation of certain functions. He mentions the
example of the classical Stirling series, for which the absolute value of the general term is ﬁrst
a decreasing function of n and then an increasing function; this is a divergent series and still,
Poincar´e says, “when stopping at the least term one gets a representation of Euler’s gamma
function, with greater accuracy if the argument is larger”. This is the origin of the modern
theory of asymptotic expansions.1
1.2 In this text we shall focus on formal series given as power series expansions, like the Stirling
series for instance, rather than on numerical series. Thus, we would rather present Poincar´e’s
simple example (1) in the form of two formal series
X
n≥0
1000n
n!
tn
and
X
n≥0
n!
1000n tn,
(2)
1In fact, Poincar´e’s observations go even beyond this, in direction of least term summation for Gevrey series,
but we shall not discuss the details of all this in the present article; the interested reader may consult [Ra93],
[Ra12a], [Ra12b].
4
the ﬁrst of which has inﬁnite radius of convergence, while the second has zero radius of con-
vergence. For us, divergent series will usually mean a formal power series with zero radius of
convergence.
Our ﬁrst aim in this text is to discuss the Borel-Laplace summation process as a way of
obtaining a function from a (possibly divergent) formal series, the relation between the original
formal series and this function being a particular case of asymptotic expansion of Gevrey type.
For instance, this will be illustrated on Euler’s gamma function and the Stirling series (see
Section 11). But we shall also describe in this example and others the phenomenon for which
J. ´Ecalle coined the name resurgence at the beginning of the 1980s and give a brief introduction
to this beautiful theory.
