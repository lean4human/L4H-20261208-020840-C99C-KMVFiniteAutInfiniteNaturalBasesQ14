-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.QuadraticForms.EvolutionAlgebras.FiniteAutomorphismsInfiniteNaturalBases

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨μ, hdim, hcomm, hann, hb, hf, hi⟩ :=
    D5.S3.QuadraticForms.EvolutionAlgebras.FiniteAutomorphismsInfiniteNaturalBases.result
  refine ⟨ℂ, inferInstance, ℂ × ℂ, inferInstance, inferInstance, 2, μ,
    hdim, hcomm, hann, ?_, ?_, ?_⟩
  · exact hb
  · exact hf
  · exact hi
