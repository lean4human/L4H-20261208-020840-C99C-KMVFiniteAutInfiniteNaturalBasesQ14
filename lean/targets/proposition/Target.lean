import Mathlib.LinearAlgebra.Basis.Fin
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.BilinearMap

/-- All actual natural bases with n indices for a bilinear multiplication. -/
def KMVQuestion14.NaturalBasis {k V : Type} [Field k] [AddCommGroup V] [Module k V]
    (n : ℕ) (μ : V →ₗ[k] V →ₗ[k] V) :=
  {b : Module.Basis (Fin n) k V // ∀ i j, i ≠ j → μ (b i) (b j) = 0}

/-- Equivalence under every permutation and independent nonzero scalar multipliers. -/
def KMVQuestion14.basisSetoid {k V : Type} [Field k] [AddCommGroup V] [Module k V]
    (n : ℕ) (μ : V →ₗ[k] V →ₗ[k] V) : Setoid (KMVQuestion14.NaturalBasis n μ) where
  r b c := ∃ (σ : Equiv.Perm (Fin n)) (u : Fin n → kˣ),
    ∀ i, b.val i = (u i : k) • c.val (σ i)
  iseqv := {
    refl := by
      intro b
      exact ⟨Equiv.refl _, fun _ => 1, by simp⟩
    symm := by
      rintro b c ⟨σ, u, h⟩
      refine ⟨σ.symm, fun i => (u (σ.symm i))⁻¹, fun i => ?_⟩
      rw [h (σ.symm i)]
      simp [smul_smul]
    trans := by
      rintro b c d ⟨σ, u, h⟩ ⟨τ, v, k_eq⟩
      refine ⟨σ.trans τ, fun i => u i * v (σ i), fun i => ?_⟩
      rw [h i, k_eq (σ i)]
      simp [smul_smul] }

/-- The carrier of the full group of linear multiplication automorphisms. -/
def KMVQuestion14.Aut {k V : Type} [Field k] [AddCommGroup V] [Module k V]
    (μ : V →ₗ[k] V →ₗ[k] V) :=
  {f : V ≃ₗ[k] V // ∀ x y, f (μ x y) = μ (f x) (f y)}

/-- Question 14, final interrogative, arXiv:2610.22248v1, §2.2.2, p. 22. -/
def wishpool_target_prop : Prop :=
  ∃ (k : Type) (F : Field k), letI : Field k := F
    ∃ (V : Type) (G : AddCommGroup V), letI : AddCommGroup V := G
      ∃ (M : Module k V), letI : Module k V := M
        ∃ (n : ℕ) (μ : V →ₗ[k] V →ₗ[k] V),
          Module.finrank k V = n ∧
          (∀ x y, μ x y = μ y x) ∧
          (∀ x, (∀ y, μ x y = 0) → x = 0) ∧
          Nonempty (KMVQuestion14.NaturalBasis n μ) ∧
          Finite (KMVQuestion14.Aut μ) ∧
          Infinite (Quotient (KMVQuestion14.basisSetoid n μ))
