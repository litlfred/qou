import snappy
import spherogram, warnings; warnings.filterwarnings("ignore")
from simple import *
for name,comps in [("Hopf T(2,2)",torus_link_2n(2)),("T(2,4)",torus_link_2n(4)),("4_1",figure_eight())]:
    X=crossings(comps); PD=pd_code(comps,X); sg=[x["sign"] for x in X]
    L=spherogram.Link(PD)
    print(name,"crossings",len(X),"signs",sg,"comps",len(L.link_components),"linking",L.linking_matrix(),"jones",jones_from_pd(PD,sg))
    try: print("   identify",L.exterior().identify()[:3])
    except Exception as e: print("   ",e)
