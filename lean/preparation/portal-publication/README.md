# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Infinite natural-basis quotient with finite automorphism group (Kaygorodov–Martín González–Viruel, Question 14, final part)

## Original statement

    Does there exist a field $k$ and a finite-dimensional non-degenerate evolution $k$-algebra $A$ such that the full automorphism group $\operatorname{Aut}_k(A)$ is finite and the set of natural bases of $A$, modulo permutations and independent nonzero scalar multiples of the basis vectors, is infinite?
    
    Equivalently, prove or disprove this existence assertion.

## Source or original work

    Ivan Kaygorodov, Cándido Martín González, Antonio Viruel, Evolution algebras: a survey of results and a list of open problems, arXiv:2610.22248v1 (2026), §2.2.2, Question 14 (Natural bases of non-perfect algebras), p. 22, final interrogative. The definitions and finite-dimensional convention are in §1.1, p. 3.

## Definitions and assumptions

    An evolution algebra is a vector space with a commutative bilinear multiplication (associativity is not required) and a vector-space basis $(e_i)_{i=1}^n$ satisfying $e_i e_j=0$ for $i\ne j$. Non-degeneracy means $\operatorname{Ann}(A)=\{x\in A:xy=0\text{ for every }y\in A\}=\{0\}$. The full automorphism group consists of all invertible $k$-linear maps preserving multiplication. Two natural bases $(e_i)$ and $(f_i)$ are equivalent precisely when there exist a permutation $\sigma$ and scalars $c_i\in k^\times$ such that $e_i=c_i f_{\sigma(i)}$ for every $i$. The quotient contains all natural bases under this equivalence. The field and finite dimension are existentially quantified.
