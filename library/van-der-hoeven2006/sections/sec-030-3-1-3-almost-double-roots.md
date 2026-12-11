---
doc_id: van-der-hoeven2006
doc_title: "Transseries and Real Diﬀerential Algebra"
section_id: sec-030-3-1-3-almost-double-roots
section_title: "1 . 3 Almost double roots"
section_number: 3
pages: 72-73
source_pdf: van-der-hoeven2006.pdf
source_sha256: f0ed93e43258b9b2
toc_source: inferred
doc_brief: "Transseries and Real Diﬀerential Algebra — 53 sections: Front matter; Foreword; Orderings"
---
Usually the Newton degrees rapidly decreases during reﬁnements and we are
quickly left with only quasi-linear equations. However, in the presence of
almost multiple roots, the Newton degree may remain bigger than two for
quite a while. Consider for instance the equation

f −
1
1 −z
 2
= ε2
(3. 7)
over C[[ z; ε]] , with z ≺1 and ε ≺1 . This equation has Newton degree 2, and
after n steps of the ordinary Newton polygon method, we obtain the equation

f˜ −
zn
1 −z
 2
= ε2
( f˜ ≺zn −1),
which still has Newton degree 2. In order to enforce termination, an additional
trick is applied: consider the ﬁrst derivative
2 f −
2
1 −z = 0
72
3 The Newton polygon method
of the equation ( 3. 7) w. r. t. f. This derived equation is quasi-linear, so it
admits a unique solution
ϕ =
1
1 −z.
Now, instead of performing the usual reﬁnement f = 1 + f˜ ( f˜ ≺1 ) in the
original equation (3. 7), we perform reﬁnement
f = ϕ + f˜
( f˜ ≺1 ).
This yields the equation
f˜ 2 = ε2
( f˜ ≺1 ).
Applying one more step of the Newton polygon method yields the admissible
reﬁnements
f˜ = −ε + f˜˜
( f˜ ≺ε);
f˜ = ε + f˜˜
( f˜ ≺ε).
In both cases, we obtain a quasi-linear equation in f˜˜ :
−2 ε f˜˜ + f˜˜ 2 = 0
( f˜ ≺ε);
2 ε f˜˜ + f˜˜ 2
= 0
( f˜ ≺ε).
In section 3. 3. 2, we will show that this trick applies in general, and that the
resulting method always yields a complete description of the solution set after
a ﬁnite number of steps.
Remark 3. 2. The idea of using repeated diﬀerentiation in order to handle
almost multiple solutions is old [Smi75] and has been used in computer algebra
before [Chi86, Gri91 ]. Our contribution has been to incorporate it directly into
the Newton polygon process, as will be shown in more detail in section 3. 3. 2.
