import warnings; warnings.filterwarnings('ignore')
import snappy
from spherogram import Link
def reverse_component_pd(L, ci):
    pd=L.PD_code()
    comps=L.link_components
    # edge labels along component ci: collect labels via PD consistency: edges of component = labels used by its strands
    # spherogram PD labels: component k edges are consecutive integer ranges
    import itertools
    labels_per_comp=[]
    lab=L.labels if hasattr(L,'labels') else None
    # derive: walk component entry points; strand labels
    for comp in comps:
        labels_per_comp.append(sorted({cep.strand_label() for cep in comp}))
    E=labels_per_comp[ci]; a,b=min(E),max(E); assert E==list(range(a,b+1))
    f=lambda e: a+b-e if a<=e<=b else e
    new=[]
    for (i,j,k,l) in pd:
        if a<=i<=b: new.append((f(k),f(l),f(i),f(j)))
        else: new.append((f(i),f(j),f(k),f(l)))
    return Link(new)
if __name__=='__main__':
    L=Link(braid_closure=[1,1,2,2,1,-3,-2,-2,-2,-3])
    R=reverse_component_pd(L,1)
    print(L.PD_code()); print(R.PD_code())
    print([c.sign for c in L.crossings],[c.sign for c in R.crossings])
    print(L.exterior().identify(), R.exterior().identify(), R.linking_matrix())
    for comp in L.link_components: print([ (cep.crossing.label, cep.strand_label()) for cep in comp])
