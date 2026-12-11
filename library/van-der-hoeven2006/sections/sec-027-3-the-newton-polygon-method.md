---
doc_id: van-der-hoeven2006
doc_title: "Transseries and Real Diﬀerential Algebra"
section_id: sec-027-3-the-newton-polygon-method
section_title: "The Newton polygon method"
section_number: 3
pages: 67-68
source_pdf: van-der-hoeven2006.pdf
source_sha256: f0ed93e43258b9b2
toc_source: inferred
doc_brief: "Transseries and Real Diﬀerential Algebra — 53 sections: Front matter; Foreword; Orderings"
---
The Newton polygon method
Almost all techniques for solving asymptotic systems of equations are explic-
itly or implicitly based on the Newton polygon method. In this section we
explain this technique in the elementary case of algebraic equations over grid-
based algebras C[[ M]] , where C is a constant ﬁeld of characteristic zero
and M a totally ordered monomial group with Q-powers. In later chapters of
this book, the method will be generalized to linear and non-linear diﬀerential
equations.
In section 3. 1 , we ﬁrst illustrate the Newton polygon method by some
examples.
One important feature of our exposition is that we systemat-
ically work with “asymptotic algebraic equations”, which are polynomial
equations P( f) = 0 over C[[ M]] together with asymptotic side-conditions,
like f ≺v. Asymptotic algebraic equations admit natural invariants, like
the “Newton degree”, which are useful in the termination proof of the method.
Another important ingredient is the consideration of equations P ′( f) = 0,
P′′( f) = 0, etc. in the case when P( f) = 0 admits almost multiple roots.
In section 3. 2, we prove a version of the implicit function theorem for
grid-based series. Our proof uses a syntactic technique which will be further
generalized in chapter 6. The implicit function theorem corresponds to the
resolution of asymptotic algebraic equations of Newton degree one. In sec-
tion 3. 3, we show how to compute the solutions to an asymptotic algebraic
equation using the Newton polygon method. We also prove that C[[ M]] is
algebraically closed or real closed, if this is the case for C.
The end of this chapter contains a digression on “Cartesian representa-
tions”, which allow for a ﬁner calculus on grid-based series. This calculus is
based on the observation that any grid-based series can be represented by
a multivariate Laurent series. By restricting these Laurent series to be of a
special form, it is possible to deﬁne special types of grid-based series, such as
convergent, algebraic or eﬀective grid-based series. In section 3. 5, we will show
that the Newton polygon method can again be applied to these more special
types of grid-based series.
Cartesian representations are essential for the development of eﬀective
asymptotics [vdH97], but they will only rarely occur later in this book (the
main exceptions being section 4. 5 and some of the exercises). Therefore, sec-
tions 3. 4 and 3. 5 may be skipped in a ﬁrst reading.
