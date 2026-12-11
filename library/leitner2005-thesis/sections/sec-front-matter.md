---
doc_id: leitner2005-thesis
doc_title: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-7
source_pdf: leitner2005-thesis.pdf
source_sha256: 26365162cfb7f939
toc_source: inferred
doc_brief: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic — 22 sections: Front matter; Abstract; Introduction"
---
Deformation Theory of Non-Commutative
Formal Groups in Positive Characteristic
Item Type
text; Electronic Dissertation
Authors
Leitner, Frederick Carl
Publisher
The University of Arizona.
Rights
Copyright © is held by the author. Digital access to this material
is made possible by the University Libraries, University of Arizona.
Further transmission, reproduction or presentation (such as
public display or performance) of protected items is prohibited
except with permission of the author.
Download date
20/03/2026 12:06:15
Link to Item
http://hdl.handle.net/10150/193802
Deformation Theory of Non-Commutative
Formal Groups in Positive Characteristic
by
Frederick Leitner
A Dissertation Submitted to the Faculty of the
Department of Mathematics
In Partial Fulﬁllment of the Requirements
For the Degree of
Doctor of Philosophy
In the Graduate College
The University of Arizona
2 0 0 5
THE UNIVERSITY OF ARIZONA
GRADUATE COLLEGE
As members of the Dissertation Committee, we certify that we have read the dissertation 
prepared by Frederick Carl Leitner entitled Deformation Theory of Non-Commutative 
Formal Groups in Positive Characteristic and recommend that it be accepted as fulfilling 
the dissertation requirement for the Degree of Doctor of Philosophy.
_______________________________________________________________________ Date: May 10, 2005
Minhyong Kim
_______________________________________________________________________ Date: May 10, 2005
Douglas Ulmer
   
_______________________________________________________________________ Date: May 10, 2005
Paul Bressler
_______________________________________________________________________ Date: May 10, 2005
Klaus Lux
_______________________________________________________________________ Date: May 10, 2005
Adrian Vasiu
Final approval and acceptance of this dissertation is contingent upon the candidate’s 
submission of the final copies of the dissertation to the Graduate College.  
I hereby certify that I have read this dissertation prepared under my direction and 
recommend that it be accepted as fulfilling the dissertation requirement.
________________________________________________ Date: May 10, 2005
Dissertation Director: Minhyong Kim 
2
Statement By Author
This dissertation has been submitted in partial fulﬁllment of requirements for an
advanced degree at the University of Arizona and is deposited in the University
Library to be made available to borrowers under rules of the Library. Brief quotations
from this dissertation are allowable without special permission, provided that accurate
acknowledgment of source is made. Requests for permission for extended quotation
from or reproduction of this manuscript in whole or in part may be granted by the
head of the major department or the Dean of the Graduate College when in his or
her judgment the proposed use of the material is in the interests of scholarship. In
all other instances, however, permission must be obtained from the author.
3
SIGNED: Frederick Carl Leitner
     3
Acknowledgments
First, I would like to thank the University of Arizona and the National Science
Foundation’s VIGRE program for their generous support during the preparation of
this Thesis. Without the unique mix of mathematicians at the University of Arizona
this thesis would not have been possible.
In particular, I would like to thank Dr. Minhyong Kim for his continued support
and patience through this project, as well as his encouragement for initial explo-
rations.
I would like to thank Dr. Adrian Vasiu for his careful attention to an earlier draft
of this work. In particular, I need to thank him for pointing out a mistake and giving
suggestions on how to overcome this diﬃculty.
I would like to thank Dr. Paul Bressler for his initial suggestion that deforma-
tion theory should be the “correct” language in which to phrase results on Poisson
geometry.
I would like to thank Dr. Klaus Lux for introducing me to Gr¨obner-Shirshov basis
theory as well as pointing out Gr¨obner-Shirshov basis proof for the PBW-Theorem
for the universal enveloping algebra of a Lie algebra.
I would like to thank Dr. Douglas Ulmer for input and suggestion on a very early
draft of this work.
I would like to thank Dr. Philip Foth for introducing me to Poisson geometry.
And ﬁnally to Ofri, without whom none of this would be possible.
4
4
5
Table of Contents
Abstract
. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
6
1.
Introduction
. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
7
2.
Deformation Theory
. . . . . . . . . . . . . . . . . . . . . . . . . . .
14
2.1. Generalities . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
14
2.2. Deformation of Sg . . . . . . . . . . . . . . . . . . . . . . . . .
17
3.
Gr¨obner-Shirshov Bases . . . . . . . . . . . . . . . . . . . . . . . . .
20
3.1. Generalities . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
20
3.2. PBW for Ug
. . . . . . . . . . . . . . . . . . . . . . . . . . . .
23
4.
Formal Groups . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
29
4.1. Formal Group Laws
. . . . . . . . . . . . . . . . . . . . . . . .
29
4.2. Bialgebras of Formal Groups . . . . . . . . . . . . . . . . . . . .
34
5.
Deformations and Gn
a . . . . . . . . . . . . . . . . . . . . . . . . . . .
40
5.1. Multiplicative Basis
. . . . . . . . . . . . . . . . . . . . . . . .
40
5.2. Dist(G) as a Quotient . . . . . . . . . . . . . . . . . . . . . . .
43
6.
Commutative Approximation
. . . . . . . . . . . . . . . . . . . . . .
47
6.1. The Categories . . . . . . . . . . . . . . . . . . . . . . . . . . .
47
6.2. Constructing Formal Groups . . . . . . . . . . . . . . . . . . . .
51
6.3. Morphisms
. . . . . . . . . . . . . . . . . . . . . . . . . . . . .
61
6.4. Special Linear Group . . . . . . . . . . . . . . . . . . . . . . . .
66
7.
Concluding Remarks . . . . . . . . . . . . . . . . . . . . . . . . . . .
69
References . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
71
