-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Analytic.Convexity.BerezaMeasurementSimplexLift

theorem wishpool_solution : wishpool_target_prop := by
  intro H _ _ _ n S ψ c hm hIC hn
  have hm' : Bereza38446.Measurement S ψ c :=
    ⟨hm.compact, hm.convex, hm.zero_interior, hm.dual,
      hm.positive, hm.normalized, hm.closure⟩
  have h := Bereza38446.nonminimal_strictSTightIC_iff_simplexLift S ψ c hm' hIC hn
  change Bereza38446.StrictSTight ψ ↔ Nonempty (BerezaNonminimalSimplexLift ψ c)
  constructor
  · intro ht
    obtain ⟨L⟩ := h.mp ht
    exact ⟨{
      E := L.E
      normed := L.normed
      innerProduct := L.innerProduct
      finiteDimensional := L.finiteDimensional
      dimension := L.dimension
      R := L.R
      independent := L.independent
      p := L.p
      barycentric := ⟨L.barycentric.pos, L.barycentric.sum_one, L.barycentric.center⟩
      origin_interior := L.origin_interior
      gram := L.gram
      orthocentre := L.orthocentre
      acute := L.acute
      Q := L.Q
      coisometry := L.coisometry
      adjoint_isometry := L.adjoint_isometry
      projection := L.projection
      image := L.image }⟩
  · rintro ⟨L⟩
    apply h.mpr
    exact ⟨{
      E := L.E
      normed := L.normed
      innerProduct := L.innerProduct
      finiteDimensional := L.finiteDimensional
      dimension := L.dimension
      R := L.R
      independent := L.independent
      p := L.p
      barycentric := ⟨L.barycentric.1, L.barycentric.2.1, L.barycentric.2.2⟩
      origin_interior := L.origin_interior
      gram := L.gram
      orthocentre := L.orthocentre
      acute := L.acute
      Q := L.Q
      coisometry := L.coisometry
      adjoint_isometry := L.adjoint_isometry
      projection := L.projection
      image := L.image }⟩
