---
doc_id: arxiv-1703.10007v5
doc_title: "A Course in Interacting Particle Systems"
section_id: sec-000-preface
section_title: "Preface"
section_number: null
pages: 7-11
source_pdf: arxiv-1703.10007v5.pdf
source_sha256: c2548d17b24c9c5f
toc_source: outline
doc_brief: "A Course in Interacting Particle Systems — 64 sections: Front matter; Preface; Introduction"
---
Interacting particle systems, in the sense we will be using the word in this book, are countable
systems of locally interacting Markov processes. Each interacting particle system is defined
on a lattice: a countable set with (usually) some concept of distance defined on it; the
canonical choice is the𝑑-dimensional integer latticeZ 𝑑. Situated on each point in this
lattice, there is a continuous-time Markov process with a finite state space (often even of
cardinality two) whose jump rates depend on the states of the Markov processes on near-by
sites. Interacting particle systems are often used as extremely simplified “toy models” for
stochastic phenomena that involve a spatial structure.
An attractive property of interacting particle systems is that they are easy to simulate on a
computer.1 Although the definition of an interacting particle system often looks very simple,
and problems of existence and uniqueness have long been settled, it is often surprisingly
difficult to prove anything nontrivial about its behavior. With a few exceptions, explicit
calculations tend not to be feasible, so one has to be satisfied with qualitative statements
and some explicit bounds. Despite intensive research over more than fifty years, some easy-
to-formulate problems still remain open while the solutions of others have required the
development of nontrivial and complicated techniques.
Luckily, as a reward for all this, it turns out that despite their simple rules, interacting
particle systems are often remarkably subtle models that capture the sort of phenomena
one is interested in much better than might initially be expected. Thus, while it may seem
outrageous to assume that “Plants of a certain type occupy points in the square latticeZ 2,
live for an exponential time with mean one, and place seeds on unoccupied neighboring sites
with rate𝜆” it turns out that making the model more realistic often does not change much in
its overall behavior. Indeed, there is a general philosophy in the field, that is still insufficiently
understood, that says that interacting particle systems come in “universality classes” with the
property that all models in one class have roughly the same behavior.
As a mathematical discipline, the subject of interacting particle systems is still relatively
young. It started around 1970 with the work of F. Spitzer [Spi70] and R.L. Dobrushin [Dob71],
with many other authors joining in during the next few years. By 1975, general existence
and uniqueness questions had been settled, four classical models had been introduced (the
exclusion process, the stochastic Ising model, the voter model and the contact process), and
elementary (and less elementary) properties of these models had been proved. In 1985, when
Liggett published his famous book [Lig85], the subject had established itself as a mature field
1 To get started doing this yourself, look at my simulation library that is available from
http://staff.utia.cas.cz/swart/simulate.html.
vii
viiiPreface
of study. Since then, it has continued to grow rapidly, to the point where it is impossible to
accurately capture the state of the art in a single book. Liggett’s second book [Lig99] focuses
on three of the four classical models only. Such is the sophistication of modern methods that
by now it would be possible to write a book on each of the four classical models alone.
While interacting particle systems, in the narrow sense we defined them above, have
apparently not been the subject of mathematical study before 1970, the subject has close
links to some problems that are considerably older. In particular, the Ising model (without
time evolution) has been studied since 1925 while both the Ising model and the contact
process have close connections to percolation, which has been studied since the late 1950-
ies. In recent years, more links between interacting particle systems and other, older subjects
of mathematical research have been established, and the field continues to receive new
impulses not only from the applied, but also from the more theoretical side. Until 1990
most of the work concentrated on the𝑑-dimensional integer lattice. Since then other lattices
such as trees have gained popularity. Interacting particle systems on random graphs are a
hot topic. Scaling limits, both deterministic (hydrodynamic limits) and random (SPDE’s,
super Brownian motion, the Brownian web) are an old subject that continues to see exciting
developments.
Apart from Liggett’s books [Lig85, Lig99], there exist a number of other books that treat
interacting particle systems in one way or another. Durrett’s lecture notes from 1988 [Dur88]
and his St. Flour lecture notes [Dur95] still make great reading. Both contain many pictures of
numerical simulations, discuss the mean field limit, and use percolation theory as a unifying
idea behind the proofs. While his 1988 book focuses mainly on the classical models, his St.
Flour lecture notes show how block arguments together with assumptions such as sufficiently
long range interaction or rapid stirring can be used to treat a plethora of models. Both books
focus on developing the great ideas and getting one’s hands dirty doing actual calculations,
as opposed to carefully developing the basic technical framework. The St. Flour lecture notes
are quite high level, so Master students and even beginning Ph.D. students may find it hard
to see that all the technical details can really be filled in.
Two books that don’t have interacting particle systems as their primary topic but never-
theless say something useful about them are Liggett’sContinuous time Markov processes
[Lig10] and Grimmett’sProbability on Graphs[Gri18]. Apart from giving a short intro-
duction to particle systems Liggett’s book is also a useful reference for the classical theory
of continuous-time Markov chains. Grimmett’s book contains a lot material on percolation
theory, which includes the contact process (as a form of oriented percolation) and the random
cluster model with its application to the Ising and Potts models. Recently, Lanchier [Lan24]
has made an impressive attempt to give a complete overview of the existing literature on
interacting particle systems in the life and social sciences, which he managed at the cost of
being only able to sketch the main proof ideas.
The present book grew out of lecture notes I wrote for courses I have been giving at
Charles University in Prague at regular intervals starting in 2009. Since the idea was that
it should be possible to cover most of the material in a one semester course, a lot of basic
material that can be found in Liggett’s classic book [Lig85] is omitted here. What is new in
the book has less to do with new results but more to do with how the material is presented.
The introductory chapter shows a wide variety of models that reflect the present state of the
subject. There is an informal discussion of phase transitions and of critical behavior, which
Prefaceix
is still poorly understood from a mathematical side but nevertheless important to get the
full picture. And there is a whole chapter devoted to the mean-field limit, which from the
mathematical techniques involved is a bit off topic but nevertheless essential to get a good
complete understanding.
One of the most fundamental novelties is how graphical representations are given a central
role in the construction of all kinds of interacting particle systems, instead of being viewed
as a tool for the study of certain specific models only. This reflects the modern state of the art
that indeed uses graphical representations all of the time. It also allows the basic existence
and uniqueness results (presented in Chapter 4) to be proved in a way that prepares for the
discussion of duality in Chapter 6. The basic existence and uniqueness result (Theorem 4.14)
is a pathwise result, that despite being based on well-known methods has not appeared in
print in this form before. Most of the duality in this book is pathwise duality (which is a
modern word for an old concept). Stochastic flows, both forward and backward in time, are
given a central place.
The material is meant to be presentable (with minor omissions here and there) during a one
semester course. As a preparation for the book, the students need a basic course in measure
theory and probability. It is also preferable if they have at least some prior experience with
continuous-time Markov chains, so that some of the more standard sections of Chapter 2 can
be skipped over quickly in favor of sections containing material that is less widely known.
I have tried to make the book reasonably self-contained, but not at all costs, so material
about differential equations or about Feller semigroups is cited without proof. Chapter 2 and
Sections 4.1–4.5 contain the core technical results that one needs in order to understand the
rest of the book. Chapters 3, 5, 6, and 7 have been written in such a way that they do not
depend too much on each other mutually.
People that I am indebted to for their comments and suggestions include Tibor Mach,
Aernout van Enter, Sam Olesker-Taylor, Jan Niklas Latz, Jim Fill, Cristina Toninelli, and I
am sure more people whom I am now forgetting. Work on this book was sponsored by GAˇCR
grant 25-16267S.
